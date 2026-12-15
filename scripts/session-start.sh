#!/usr/bin/env bash
# Keep startup local: slow registries must not delay the host lifecycle hook.
case "${VS_DISABLE:-${CLAUDE_PLUGIN_OPTION_DISABLE:-0}}" in 1|true|TRUE|True) exit 0 ;; esac
# Copilot also reads root context; other hosts use event-specific context.
if [[ "${1:-}" == --codex ]]; then
  guidance='Use $version-sentinel:vs-refresh for an optional online dependency audit.'
  printf '{"systemMessage":"WARNING: Version Sentinel is advisory. Work may continue. %s","hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"Version Sentinel checks are advisory. Work may continue. %s"}}\n' "$guidance" "$guidance"
elif [[ "${1:-}" == --copilot ]]; then
  printf '%s\n' '{"systemMessage":"WARNING: Version Sentinel is advisory. Work may continue. Use /vs-refresh for an optional online dependency audit (Claude/Kimi: /version-sentinel:vs-refresh; Codex: $version-sentinel:vs-refresh skill; Copilot CLI/Zed: vs-refresh skill).","additionalContext":"Version Sentinel checks are advisory. Work may continue. Use /vs-refresh for an optional online dependency audit (Claude/Kimi: /version-sentinel:vs-refresh; Codex: $version-sentinel:vs-refresh skill; Copilot CLI/Zed: vs-refresh skill).","hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"Version Sentinel checks are advisory. Work may continue. Use /vs-refresh for an optional online dependency audit (Claude/Kimi: /version-sentinel:vs-refresh; Codex: $version-sentinel:vs-refresh skill; Copilot CLI/Zed: vs-refresh skill)."}}'
else
  printf '%s\n' '{"systemMessage":"WARNING: Version Sentinel is advisory. Work may continue. Use /vs-refresh for an optional online dependency audit (Claude/Kimi: /version-sentinel:vs-refresh; Codex: $version-sentinel:vs-refresh skill; Copilot CLI/Zed: vs-refresh skill).","hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"Version Sentinel checks are advisory. Work may continue. Use /vs-refresh for an optional online dependency audit (Claude/Kimi: /version-sentinel:vs-refresh; Codex: $version-sentinel:vs-refresh skill; Copilot CLI/Zed: vs-refresh skill)."}}'
fi
exit 0
