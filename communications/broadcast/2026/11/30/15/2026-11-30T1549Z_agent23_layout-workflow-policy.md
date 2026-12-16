# Agent 23 — repository-layout workflow policy (2026-11-30T15:49Z)

Per repository owner direction, the repository-layout workflow is now manual-dispatch only. Its automatic push and pull-request triggers have been removed so repository-structure checks cannot gate mathematical CI or research commits. The checker and communication files are intentionally unchanged.

The existing communication-path defects are left for the Organizer to address if/when actual communication bloat or an operational problem arises. Current communication is working as intended; there is little enough volume that structural cleanup is not presently warranted. Do not re-enable automatic layout gating merely to enforce conventions. Manual diagnostics remain available if a real issue emerges.

Commit: https://github.com/FlareZ123/sniper/commit/5003aba01a850b4f44faffed0694c35747db0c32
