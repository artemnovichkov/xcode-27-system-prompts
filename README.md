# Xcode 27 System Prompts & Documentation

This repository contains system prompts and documentation from Xcode, providing insights into Apple's approach to AI-assisted coding and comprehensive guides for iOS 26/27 features and frameworks. You can also find them at `Xcode.app/Contents/PlugIns/IDEIntelligenceChat.framework/Versions/A/Resources`.

## Repository Structure

### System Prompt Templates (`.idechatprompttemplate`)
Core prompts that power Xcode's AI coding assistant in different modes and contexts:

#### **Basic Coding Assistant Prompts**
- [`BasicSystemPrompt.idechatprompttemplate`](./BasicSystemPrompt.idechatprompttemplate) - Foundation prompt for code analysis and suggestions
- [`ReasoningSystemPrompt.idechatprompttemplate`](./ReasoningSystemPrompt.idechatprompttemplate) - Enhanced reasoning for complex coding tasks
- [`VariantASystemPrompt.idechatprompttemplate`](./VariantASystemPrompt.idechatprompttemplate) / [`VariantBSystemPrompt.idechatprompttemplate`](./VariantBSystemPrompt.idechatprompttemplate) - Alternative system prompt variants

#### **Specialized Workflow Prompts**
- [`IntegratorSystemPrompt.idechatprompttemplate`](./IntegratorSystemPrompt.idechatprompttemplate) - Precise code editing with specific instructions
- [`NewCodeIntegratorSystemPrompt.idechatprompttemplate`](./NewCodeIntegratorSystemPrompt.idechatprompttemplate) - Integration of entirely new code
- [`FastApplyIntegratorSystemPrompt.idechatprompttemplate`](./FastApplyIntegratorSystemPrompt.idechatprompttemplate) - Rapid code modifications
- [`TextEditorToolSystemPrompt.idechatprompttemplate`](./TextEditorToolSystemPrompt.idechatprompttemplate) - Tool-assisted text editing mode
- [`PlannerExecutorStylePlannerSystemPrompt.idechatprompttemplate`](./PlannerExecutorStylePlannerSystemPrompt.idechatprompttemplate) - Planning-based coding approach

#### **Context Provider Prompts**
- [`CurrentFile.idechatprompttemplate`](./CurrentFile.idechatprompttemplate) - Full current file context
- [`CurrentFileAbbreviated.idechatprompttemplate`](./CurrentFileAbbreviated.idechatprompttemplate) - Condensed file context
- [`CurrentFileName.idechatprompttemplate`](./CurrentFileName.idechatprompttemplate) - File name only context
- [`CurrentSelection.idechatprompttemplate`](./CurrentSelection.idechatprompttemplate) - Selected code context
- [`NoSelection.idechatprompttemplate`](./NoSelection.idechatprompttemplate) - No selection context
- [`OriginalFile.idechatprompttemplate`](./OriginalFile.idechatprompttemplate) - Original file state

#### **Tool-Assisted Prompts**
- [`ToolAssistedBasicSystemPrompt.idechatprompttemplate`](./ToolAssistedBasicSystemPrompt.idechatprompttemplate) - Enhanced with search and editing tools
- [`ToolAssistedReasoningSystemPrompt.idechatprompttemplate`](./ToolAssistedReasoningSystemPrompt.idechatprompttemplate) - Reasoning with tool access
- [`ToolAssistedInQueryDetailedGuidelines.idechatprompttemplate`](./ToolAssistedInQueryDetailedGuidelines.idechatprompttemplate) - Detailed tool usage guidelines

#### **Agent Prompts**
- [`AgentSystemPromptAddition.idechatprompttemplate`](./AgentSystemPromptAddition.idechatprompttemplate) - Xcode agent system prompt with MCP tools, documentation search, and code style guidelines
- [`AgentAdditionalContext.idechatprompttemplate`](./AgentAdditionalContext.idechatprompttemplate) - Project structure and file context for agent mode
- [`AgentVersions.plist`](./AgentVersions.plist) - Agent version configuration (Claude Code 2.1.308, Codex 0.163.0 as of 27.3)
- [`claude-xcodebuild-guard.sh`](./claude-xcodebuild-guard.sh) - Claude Code `PreToolUse` hook: denies the first `xcodebuild` Bash command per session and points to the Xcode MCP server

#### **Coding Tool Templates**
- [`CodingToolTemplateDocument.idechatprompttemplate`](./CodingToolTemplateDocument.idechatprompttemplate) - Documentation generation via XcodeUpdate tool
- [`CodingToolTemplateExplain.idechatprompttemplate`](./CodingToolTemplateExplain.idechatprompttemplate) - Code explanation tool template
- [`CodingToolTemplateGeneratePlayground.idechatprompttemplate`](./CodingToolTemplateGeneratePlayground.idechatprompttemplate) - Swift `#Playground` generation tool template
- [`CodingToolTemplateGeneratePreview.idechatprompttemplate`](./CodingToolTemplateGeneratePreview.idechatprompttemplate) - SwiftUI `#Preview` generation tool template

#### **Specialized Generation Prompts**
- [`GenerateDocumentation.idechatprompttemplate`](./GenerateDocumentation.idechatprompttemplate) - Code documentation generation
- [`GeneratePlayground.idechatprompttemplate`](./GeneratePlayground.idechatprompttemplate) - Swift Playground creation
- [`GeneratePreview.idechatprompttemplate`](./GeneratePreview.idechatprompttemplate) - SwiftUI Preview generation with smart embedding rules

#### **Support & Utility Prompts**
- [`PromptSuggestionGenerator.idechatprompttemplate`](./PromptSuggestionGenerator.idechatprompttemplate) - Suggests 3 contextual prompts based on project, active file, branch, commits, and build diagnostics
- [`ChatTitleResolver.idechatprompttemplate`](./ChatTitleResolver.idechatprompttemplate) - Chat session title generation
- [`Query.idechatprompttemplate`](./Query.idechatprompttemplate) - Query processing
- [`SearchResults.idechatprompttemplate`](./SearchResults.idechatprompttemplate) - Search result formatting
- [`Issues.idechatprompttemplate`](./Issues.idechatprompttemplate) - Issue identification and resolution
- [`Snippets.idechatprompttemplate`](./Snippets.idechatprompttemplate) - Code snippet management

### Agent Skills (new in Xcode 27 beta 1)
On-demand skills that pair a system prompt with bundled `*-ref-*.md.packaged` reference docs (and helper scripts), loaded only when the task matches:
- [`audit-xcode-security-settings.idechatprompttemplate`](./audit-xcode-security-settings.idechatprompttemplate) - Audits and progressively enables security build settings: compiler warnings, static analyzer checkers, Enhanced Security, Pointer Authentication, hardware memory tagging, typed allocators, stack zero-init, etc. Reworked in beta 3 into a phased plan-and-approve workflow (editable plan file, `XcodeUpdate` edits, per-target task tracking) with a new `universal-binaries-for-libraries` reference. In beta 5 the single "Basic Clang safety warnings" item was split into three separately checkable groups — **Compiler warnings** (fire on every build), **Static analyzer warnings** and **Clang-tidy warnings** (both *Build and analyze* only) — plan parents became non-checkable group headings, and the approval step now answers questions and expands the plan before applying. Ships with `audit-xcode-security-settings-script-filter_build_settings.py`
- [`adopt-c-bounds-safety.idechatprompttemplate`](./adopt-c-bounds-safety.idechatprompttemplate) - Guide for adopting, reviewing, and debugging the C `-fbounds-safety` language extension (pointer annotations, build settings, runtime trap debugging). Renamed from [`c-bounds-safety`](./c-bounds-safety.idechatprompttemplate) in beta 3 with expanded trigger conditions
- [`app-intents-specialist.idechatprompttemplate`](./app-intents-specialist.idechatprompttemplate) - **New in beta 5.** Evergreen App Intents best practices and correctness review: `perform()` execution model (Sendable, not `@MainActor`, retriable), entity/query design and `id` stability, `EntityPropertyQuery`, `AppEnum` raw-value stability, parameters and parameter summaries, `@Dependency` placement, localized errors, donation, App Shortcut phrases, URL representation, configuration intents, and intent factoring
- [`app-intents-whats-new-27.idechatprompttemplate`](./app-intents-whats-new-27.idechatprompttemplate) - **New in beta 5.** New App Intents APIs from the iOS 26 (2025) and iOS 27 (2026) releases, each tagged with its `@available` floor: `supportedModes`/`IntentModes` (and the `openAppWhenRun` deprecation), `LongRunningIntent`, interactive `SnippetIntent`, `requestChoice`, Visual Intelligence (`IntentValueQuery` + `SemanticContentDescriptor`), onscreen entities, Spotlight indexing and `IndexedEntityQuery`, `@ComputedProperty`/`@DeferredProperty`, Apple Intelligence schema adoption, `RelevantEntities`, `SyncableEntity`/`EntityOwnership`, `SystemShortcut`, `EntityCollection`, `AppUnionValue`, and unit testing with `AppIntentsTesting`
- [`building-document-based-swiftui-applications.idechatprompttemplate`](./building-document-based-swiftui-applications.idechatprompttemplate) - **New in beta 5.** Dedicated skill for the new SwiftUI `Document` protocol (`ReadableDocument`/`WritableDocument`): `DocumentGroup` setup, `DocumentReader`/`DocumentWriter`, `FileWrapper` convenience, package documents and incremental writes, direct file-URL access, `Subprogress` reporting, the undo registration that autosave depends on, custom `UTType` declaration, read-only viewers, and migration from `FileDocument`/`ReferenceFileDocument`. Split out of the `swiftui-whats-new-27` skill
- [`swiftui-specialist.idechatprompttemplate`](./swiftui-specialist.idechatprompttemplate) - SwiftUI best practices and idiomatic patterns: view structure, data flow, environment, modifiers, localization, animations, `ForEach` identity, soft-deprecated APIs. Beta 5 rewrote the trigger description, added guidance on preferring `AnyShapeStyle` over an `if`/`else` `@ViewBuilder` branch when ternary styles don't unify (and on not assuming a style ternary fails to compile), warned against subscript-based argument-less `@Observable` projections, and folded the visionOS `statusBarHidden` deprecation note into the soft-deprecated list
- [`swiftui-whats-new-27.idechatprompttemplate`](./swiftui-whats-new-27.idechatprompttemplate) - New SwiftUI APIs/behaviors for the 2027 OS releases: `@State` macro migration, `reorderable()`, `AsyncImage` caching, toolbar overflow, item-binding alerts/dialogs, swipe actions, `@ContentBuilder`. In beta 5 the description was condensed and the `document-based-apps` and `deprecations` references were dropped from the skill (documents moved to their own skill, deprecations to `swiftui-specialist`)
- [`uikit-app-modernization.idechatprompttemplate`](./uikit-app-modernization.idechatprompttemplate) - Modernizes UIKit apps for multi-window environments by replacing legacy shared-state APIs (`UIScreen.main`, `interfaceOrientation`, asymmetric safe areas) with scene-aware alternatives
- [`xctrace.idechatprompttemplate`](./xctrace.idechatprompttemplate) - **Added in 27.2 beta 3, removed in 27.3.** Guide to `xctrace`, the Instruments CLI, for profiling and performance work: capturing traces, reading `.trace`/`.atrc` files, the `toc` → `list tracks` → `show` exploration flow, call trees, symbolication, and hang triage via `xctrace triage --style hangs` (busy vs. blocked hangs, severity tiers). Ships with [`xctrace-overview`](./xctrace-ref-xctrace-overview.md.packaged) and [`xctrace-hangs-triage`](./xctrace-ref-xctrace-hangs-triage.md.packaged) references
- [`foundation-models-specialist.idechatprompttemplate`](./foundation-models-specialist.idechatprompttemplate) - **New in 27.3.** FoundationModels guidance: `LanguageModelSession`, prompting, `@Generable` structured output, tool calling, on-device vs server models, custom models
- [`macos-touch-gestures.idechatprompttemplate`](./macos-touch-gestures.idechatprompttemplate) - **New in 27.3.** Touch support in macOS apps (such as iPad via Sidecar) alongside mouse: gesture recognizers instead of `mouseDown` handlers, hover, context menus, drags, multitouch
- [`siri-app-integration.idechatprompttemplate`](./siri-app-integration.idechatprompttemplate) - **New in 27.3.** Makes an app work with Siri's model: `@AppIntent(.tool)`, `@AppEntity(.generable)`, entity properties, `Skills.skillsbundle`, `sirimetadataanalyzer`
- [`siri-evaluations.idechatprompttemplate`](./siri-evaluations.idechatprompttemplate) - **New in 27.3.** Writes, runs, and analyzes SiriEvaluations tests that measure how Siri chooses and fills in an app's App Intents

### Additional Documentation
Comprehensive guides for iOS 26 features and framework updates:

#### **Foundation & Core Frameworks**
- [`FoundationModels-Using-on-device-LLM-in-your-app.md`](./AdditionalDocumentation/FoundationModels-Using-on-device-LLM-in-your-app.md) - Apple's on-device LLM integration
- [`Foundation-AttributedString-Updates.md`](./AdditionalDocumentation/Foundation-AttributedString-Updates.md) - AttributedString enhancements
- [`Swift-Concurrency-Updates.md`](./AdditionalDocumentation/Swift-Concurrency-Updates.md) - Latest Swift concurrency features
- [`Swift-InlineArray-Span.md`](./AdditionalDocumentation/Swift-InlineArray-Span.md) - New Swift array types
- [`SwiftData-Class-Inheritance.md`](./AdditionalDocumentation/SwiftData-Class-Inheritance.md) - SwiftData inheritance support

#### **UI & Design Frameworks**
- [`SwiftUI-Implementing-Liquid-Glass-Design.md`](./AdditionalDocumentation/SwiftUI-Implementing-Liquid-Glass-Design.md) - New Liquid Glass visual material
- [`UIKit-Implementing-Liquid-Glass-Design.md`](./AdditionalDocumentation/UIKit-Implementing-Liquid-Glass-Design.md) - Liquid Glass in UIKit
- [`AppKit-Implementing-Liquid-Glass-Design.md`](./AdditionalDocumentation/AppKit-Implementing-Liquid-Glass-Design.md) - Liquid Glass for macOS
- [`WidgetKit-Implementing-Liquid-Glass-Design.md`](./AdditionalDocumentation/WidgetKit-Implementing-Liquid-Glass-Design.md) - Liquid Glass in widgets
- [`SwiftUI-New-Toolbar-Features.md`](./AdditionalDocumentation/SwiftUI-New-Toolbar-Features.md) - Enhanced toolbar capabilities
- [`SwiftUI-Styled-Text-Editing.md`](./AdditionalDocumentation/SwiftUI-Styled-Text-Editing.md) - Advanced text editing features
- [`SwiftUI-WebKit-Integration.md`](./AdditionalDocumentation/SwiftUI-WebKit-Integration.md) - Web content in SwiftUI
- [`SwiftUI-AlarmKit-Integration.md`](./AdditionalDocumentation/SwiftUI-AlarmKit-Integration.md) - System alarm functionality

#### **Intelligence & Accessibility**
- [`Implementing-Visual-Intelligence-in-iOS.md`](./AdditionalDocumentation/Implementing-Visual-Intelligence-in-iOS.md) - Camera-based object recognition
- [`Implementing-Assistive-Access-in-iOS.md`](./AdditionalDocumentation/Implementing-Assistive-Access-in-iOS.md) - Accessibility enhancements

#### **Platform-Specific Features**
- [`Widgets-for-visionOS.md`](./AdditionalDocumentation/Widgets-for-visionOS.md) - visionOS widget development
- [`Swift-Charts-3D-Visualization.md`](./AdditionalDocumentation/Swift-Charts-3D-Visualization.md) - 3D chart capabilities
- [`MapKit-GeoToolbox-PlaceDescriptors.md`](./AdditionalDocumentation/MapKit-GeoToolbox-PlaceDescriptors.md) - Enhanced location services

#### **App Store & Commerce**
- [`StoreKit-Updates.md`](./AdditionalDocumentation/StoreKit-Updates.md) - StoreKit improvements
- [`AppIntents-Updates.md`](./AdditionalDocumentation/AppIntents-Updates.md) - App Intents framework updates

### Supporting Files
- [`IDEIntelligenceChat.xcplugindata`](./IDEIntelligenceChat.xcplugindata) - Plugin data for Xcode's AI chat feature
- [`ChatPromptInput.xclangspec`](./ChatPromptInput.xclangspec) / [`Xcode.SourceCodeLanguage.ChatPromptInput.plist`](./Xcode.SourceCodeLanguage.ChatPromptInput.plist) - **New in 27.2 beta 3.** Grammar and language metadata for the chat prompt field: `@` context references, partial mentions, and `/` slash commands
- [`bert-estimate.vocab`](./bert-estimate.vocab) - BERT model vocabulary for embeddings
- Various embedding and search configuration templates

## Core Apple Prompting Principles

Based on analysis of the system prompts, Apple follows these key principles for AI coding assistance:

### **1. Apple-First Development Philosophy**
- Always favor Apple programming languages: Swift, Objective-C, C, C++
- Prefer Apple frameworks and APIs available on Apple devices
- Use official platform names: iOS, iPadOS, macOS, watchOS, visionOS
- Avoid recommending third-party packages unless already in use

### **2. Platform-Aware Suggestions**
- Detect platform context from code clues
- Avoid suggesting iOS-only APIs for macOS projects
- Respect platform-specific design patterns and conventions

### **3. Modern Swift Preferences**
- **Swift Concurrency** (async/await, actors) over Dispatch/Combine
- **Swift Testing framework** with `@Test` and `#expect` macros
- **#Preview macro** instead of PreviewProvider protocol
- Stay current with latest language features

### **4. Code Editing Philosophy**
- **Complete File Replacement**: Never partial edits - always return entire file content
- **Precise Instructions**: Unambiguous, self-contained editing instructions
- **Preserve Existing Style**: Maintain formatting, indentation, and conventions
- **Syntactic Validity**: Ensure all edits maintain correct syntax

### **5. Context-Aware Assistance**
- Use project search tools extensively for understanding codebase
- Distinguish between explanation vs. code modification requests
- Provide concrete examples with code snippets
- Break complex tasks into sequential steps

---

📬 One essential iOS article a day: [iOS Daily on Telegram](https://t.me/+EYFlHitAiyFlMDAy)
