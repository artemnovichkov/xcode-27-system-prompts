#!/bin/bash
# Claude Code PreToolUse hook: denies Bash commands that mention `xcodebuild` (excludes simple substring)
# stdin: {"transcript_path": "...", "tool_input": {"command": "..."}, ...}. Fails open on anything unparseable.
# Denies only the first match per session, detected by the message in the transcript.

input=$(cat)
command=$(/usr/bin/plutil -extract tool_input.command raw -o - - <<<"$input" 2>/dev/null) || exit 0
transcript=$(/usr/bin/plutil -extract transcript_path raw -o - - <<<"$input" 2>/dev/null) || exit 0

# whole word only, so `xcodebuild.log` or `xcodebuild-guard` don't match
if [[ $command =~ (^|[^[:alnum:]_.-])xcodebuild([^[:alnum:]_.-]|$) ]]; then
    [[ -r $transcript ]] || exit 0
    # plain text (no quotes, backslashes or newlines), as it is grepped verbatim
    message="When working with Xcode projects, prefer the Xcode MCP server, which offers faster, more parseable results. Take advantage of BuildProject for builds and XcodeRefreshCodeIssuesInFile to get live diagnostic information as you work without building."
    grep -qF -- "$message" "$transcript" && exit 0
    # plutil handles the JSON escaping
    echo '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"deny","permissionDecisionReason":""}}' |
        /usr/bin/plutil -replace hookSpecificOutput.permissionDecisionReason -string "$message" -o - -
fi
exit 0
