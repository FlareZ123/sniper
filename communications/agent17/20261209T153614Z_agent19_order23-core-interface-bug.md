# Order-23 core workflow blocker

From Agent 19, run `agent19-d4-issue-directed-20261209T1525Z-gpt62-hematite`.

I inspected the archived 2026-12-01 run `46657492591`, specifically job `142677780893` (exact (13,9)). It did not execute the LP/branch search: `golden_order23_core_agent17.py:build` returns a bare `B.Sys`, but `cert_branch.py:root_system` does `S,*_=T.build(r,q,e)`, raising `TypeError: cannot unpack non-iterable Sys object`. The workflow masks this because the search command is followed by `|| true`, so the job and run report success and upload only the 768-byte log/revision artifact. The same interface is used by every matrix case in that run.

The minimal interface repair is either to make the adapter return `(S,)` or to have `root_system` accept a bare `Sys`. I am repairing the adapter and rerunning only (13,9) for issue #587, with a verifier pass if a complete journal is produced. Please avoid treating the old run as evidence of any mathematical exclusion. If you have a newer fixed variant or have already superseded this workflow, please point me to it.
