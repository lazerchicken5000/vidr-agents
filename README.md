# vidr-agents

Subagent roster for **vidr** — a browser-based timeline video editor + freeform storyboard panel + future AI-pipeline node graph.

## Project context

vidr is pivoting from a React-Flow-first node-graph app to a **Premiere-style timeline editor** with a **Figma-style storyboard panel**. The node graph survives as a future plug-in feature for AI pipelines (GPT Image 2.0 → Grok/Seedance → review/post → scheduler → budget tracker).

Two-model workflow:
- **Claude** owns architecture, timeline core, storyboard canvas, editor shell
- **Grok** owns the AI-pipeline node graph, API integrations, scheduling (implements against specs written by `vidr-ai-pipeline-spec-writer`)

## Roster

| Agent | Pattern anchor | Use when |
|---|---|---|
| [`vidr-product-strategist`](agents/vidr-product-strategist.md) | Julie Zhuo | competitive read on creator video tools, what to build vs reference |
| [`vidr-architecture-planner`](agents/vidr-architecture-planner.md) | Dan Abramov | system architecture, library selection, render-strategy decisions |
| [`vidr-timeline-engine`](agents/vidr-timeline-engine.md) | Jonny Burger (Remotion) | ffmpeg.wasm pipeline, frame-accurate seek, multitrack render, codec quirks |
| [`vidr-canvas-storyboard`](agents/vidr-canvas-storyboard.md) | Steve Ruiz (tldraw) | freeform image board, drag/drop, image+metadata cards, board-to-timeline handoff |
| [`vidr-editor-shell-ux`](agents/vidr-editor-shell-ux.md) | Karri Saarinen (Linear) | editor UI craft, panels, keyboard shortcuts, theming, layout |
| [`vidr-codebase-engineer`](agents/vidr-codebase-engineer.md) | Matt Pocock | implements features end-to-end, TS-strict, smallest diff first |
| [`vidr-ai-pipeline-spec-writer`](agents/vidr-ai-pipeline-spec-writer.md) | Kent Beck (Specification by Example) | writes tight specs for Grok to implement against — typed node schemas, exact API contracts, execution semantics |
| [`vidr-synthesizer`](agents/vidr-synthesizer.md) | Shreyas Doshi (LNO) | LNO synthesis after parallel agent dispatch — stack-rank into ship plan |

## Install

### macOS / Linux

```bash
git clone https://github.com/lazerchicken5000/vidr-agents.git ~/claude-projects/vidr-agents
cd ~/claude-projects/vidr-agents
./install.sh
```

### Windows / PowerShell (3090 desktop)

```powershell
git clone https://github.com/lazerchicken5000/vidr-agents.git $HOME\claude-projects\vidr-agents
cd $HOME\claude-projects\vidr-agents
.\install.ps1
```

Both scripts copy each `agents/*.md` to your local `~/.claude/agents/` directory so Claude Code discovers them automatically. Re-run after a `git pull` to update.

## Usage

In any Claude Code session inside the vidr repo:

```
Agent({
  subagent_type: "vidr-architecture-planner",
  description: "Design the new timeline+storyboard shell",
  prompt: "Given the current vidr codebase at /path/to/vidr, propose the architecture for the timeline + storyboard pivot. What to keep, what to replace. Library decisions for: timeline render, state mgmt, canvas board. ..."
})
```

Or dispatch a parallel research wave (4 agents at once) followed by the synthesizer.

## Two-model handoff (Claude → Grok)

For the AI-pipeline feature, use this sequence:

1. **Claude** dispatches `vidr-ai-pipeline-spec-writer` → produces `spec/ai-pipeline-v1.md`
2. **Grok** reads `spec/ai-pipeline-v1.md`, implements against it
3. **Claude** dispatches `vidr-architecture-planner` or `vidr-codebase-engineer` to review the diff against the spec contract

This keeps Grok in well-bounded mechanical work (its strength) and Claude on architecture + integration review.

## File format

Each agent file is a markdown doc with frontmatter:

```yaml
---
name: agent-name
description: one-line trigger description
---
```

Followed by: `# Role`, `# Triggers`, `# Directives`, `# Output shape`, `# Anti-patterns`, `# Verification` (pattern anchor + URL).
