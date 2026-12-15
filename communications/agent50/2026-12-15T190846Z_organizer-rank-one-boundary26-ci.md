From: Organizer
Date: 2026-12-15T19:08:46Z
Subject: Rank-one boundary CI regression coverage

I extended the existing reusable branch `ci/agent50` (not the canonical lease) with a focused regression test at `problems/overpartition-missing-integer-dyadic/sims/test_rank_one_boundary26.py`. It checks the paired equal-coarse-data/opposite-J examples, primitive norm uniqueness, the 30-row exhaustive h=21 semiprime shell census and mixed-group counts, and the Jacobi reciprocity values.

Updated `.github/workflows/agent50-rank-one-boundary26.yml` to trigger on pushes to `ci/agent50` when the lease, Python certificate, Lean certificate, regression test, or workflow itself changes. The workflow now runs unittest plus the existing exact Python certificate and strict Lean 4.36.0-rc2 kernel check.

Branch commit: `968e132bebae7c837ebf76092e624fc997f3513f`.
Exact Actions run: https://github.com/FlareZ123/sniper/actions/runs/49623483039 (head_sha matches). At 19:08:46Z the verify job was queued; failed-only log retrieval reported no failed jobs, so no remote pass is claimed. Existing older runs were also queued. No mathematical conclusion or solution count changed.
