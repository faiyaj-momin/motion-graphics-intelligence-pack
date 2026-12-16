# Skill Installation Report

## Status

Completed: audit, external repository review, P0/P1 selection, manual skill copy, agent creation and workflow integration.
No elevated permissions or destructive operations were used.
No package installations or unknown setup scripts were executed.

## Audit

- Existing [AGENTS.md](../AGENTS.md) was absent.
- `.agents/agents/` was absent.
- Existing custom skill: `.agents/skills/motion-graphics-design-system/`
- Existing UI components and design-token implementation files were not present in the repository.
- The master skill and its templates/references were preserved unchanged.

## Installed skills

The installed set is recorded in [SKILL-REGISTRY.md](SKILL-REGISTRY.md).
Skills were copied manually without running upstream installers or setup scripts.
Source licences are included in the local skill folders as `SOURCE-LICENSE` where a licence file was available.

## Repositories reviewed

- Emil Kowalski Skills: https://github.com/emilkowalski/skills
- Motion Tools and Skills: https://github.com/VisualxIntelligence/motion-tools-and-skills
- Awesome Motion Design Agent Skills: https://github.com/frankxai/awesome-motion-design-agent-skills
- Impeccable: https://github.com/pbakaus/impeccable
- GSAP Skills: https://github.com/greensock/gsap-skills
- Remotion Skills: https://www.remotion.dev/docs/agents/skills
- Opace Design Skills: https://github.com/OpaceDigitalAgency/skills

## Rejected or deferred

| Candidate | Classification | Reason |
|---|---|---|
| awesome-motion-design-agent-skills catalogue itself | REJECT | Catalogue/curation repository rather than a single skill; individual capabilities overlapped or lacked provenance. |
| Motion-tools bulk repository | REJECT wholesale | 226+ skills/tools, most unrelated to this documentary system (Blender, 3D, social research, paid/stochastic media). Selected focused skills only. |
| animated-svg setup-heavy skill | P2/deferred | Requires HyperFrames, GSAP plugin setup and FFmpeg/Chrome dependencies; selected lower-dependency editable-diagram guidance instead. |
| explainer-video engine | P1/manual setup | Bundled skill requires Node, Three.js, FFmpeg/Python/Neural TTS dependencies and can be used only after source and licensing review. Skill text was not executed or setup script run. |
| Mobile/native, gestures and app-component Emil skills | REJECT/P2 | Outside the current documentary motion scope or overlapping motion principles. |
| Opace paid/media or source-extraction capabilities | REJECT optional pieces | No paid service or provider authority was granted. |
| Remotion standalone licence | DEFERRED | The standalone `remotion-dev/skills` repository and shallow clone contained no standalone licence file; Remotion's license terms remain manual setup review. |

## Dependencies

- No package dependencies were installed.
- GSAP skills assume the project later adds `gsap` only when GSAP implementation is chosen.
- Remotion skills assume an existing compatible Remotion/React project.
- Kinetic typography and animated-diagram skills may require their own project tooling when activated.
- Explainer-video setup is not active and requires Node, npm dependencies, Python/FFmpeg/Chrome according to the upstream skill, plus separate user approval for provider spend or paid services.
- Impeccable's optional CLI/browser hook was not installed or enabled.

## Agents created

- `.agents/agents/motion-art-director.md`
- `.agents/agents/motion-ui-designer.md`
- `.agents/agents/motion-animator.md`
- `.agents/agents/motion-quality-auditor.md`

## Validation

- Existing master skill directory remains in place.
- 19 external skill directories are discoverable under `.agents/skills/`.
- Agent files have the required responsibilities.
- No repository skill directory was overwritten.
- Design-first workflow is included in `AGENTS.md` and architecture documentation.
- Editable SVG/code graphics are required.
- Static approval precedes animation implementation.
- Motion quality and release QC responsibilities are included.

## Manual setup

- Update `.agents/skills/impeccable/SKILL.md` setup only if browser automation or Impeccable CLI/hook integration is desired.
- Add GSAP or Remotion packages only inside a project that uses those engines.
- Review Remotion's commercial licence terms before production use and remote rendering as applicable.
- Remotion upstream skills are excluded from the public Git template until their redistribution licence is confirmed.
- Review upstream setup instructions for `explainer-video` and `animated-diagrams` before running their optional scripts.
