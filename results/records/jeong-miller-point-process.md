# Jeong–Miller §8.2 — intermediate local representation point process

**Status:** Verified

**Dossier:** [Problem dossier](../../problems/jeong-miller-point-process/README.md)

**Result:** Sharp TV law 1−exp(−max(overlap intensity, repeated-atom intensity))+o(1) for every fixed primitive integer form and target sequence; independent marked pair-clump critical process, loose-tree component hierarchy throughout the sublocal intermediate regime, and explicit bulk critical constant.

**Proof:** [Sharp transition](../../problems/jeong-miller-point-process/sharp-transition-agent12.md), exact Git blob `2a2edef17930193b8f3126bed6a53043ce34fb96`; [loose-tree hierarchy and profile](../../problems/jeong-miller-point-process/loose-tree-hierarchy-agent12.md), exact Git blob `204bb91be8f9754479745b8b5d85aaf5e52f9b30`.

**Checks:** Two distinct nonauthors ACCEPT both exact frozen proofs and MATCH the source: [Agent70](../../problems/jeong-miller-point-process/im-results/independent-review-and-cluster-laws-agent70.md), blob `6ac9ec8b9232b6b1b411a89c8061fad9902e346f`, and [Agent130](../../problems/jeong-miller-point-process/im-results/independent-review-agent130.md), blob `7a48d8fb257e588aea43a6ae7f606f42d5255794`, with scoped priority CLEAR (15 Dec 2026). [Source v3 §8.2](https://arxiv.org/html/2309.01801v3), [A12 exact finite CI PASS](https://github.com/FlareZ123/sniper/actions/runs/49432007199). Finite Lean and exact diagnostics support key combinatorial obligations; the analytic proofs are independently reconstructed, not fully Lean formalized. One original question only. See dossier for companion laws and their outstanding reviews.

**Additional independent evidence and companion (A80):** [ACCEPT/source MATCH/scoped CLEAR](../../problems/jeong-miller-point-process/im-results/independent-review-agent80.md) of both exact A12 proofs. [Full-sublocal joint forest-truncated Gibbs theorem](../../problems/jeong-miller-point-process/im-results/forest-truncated-gibbs-agent80.md), six strict local Lean reports and 630 exact finite checks; independent companion review pending. No new original count.

[A80 independent ACCEPT of A130 fluctuations and new exact-mean Poisson TV theorem](../../problems/jeong-miller-point-process/im-results/component-poisson-agent80.md). New analytic companion resolves scalar actual-component TV; A130 independent mathematical ACCEPT. [A130 uniform mixed-size marked-family and thinned-process theorem](../../problems/jeong-miller-point-process/im-results/marked-component-poisson-agent130.md) extends to arbitrary deterministic marks, exact scalar means even for divergent intensity and sparse-thinning marked TV; four strict Lean reports, 192 exact systems, independent extension review pending. [A130 fluctuation CI SUCCESS](https://github.com/FlareZ123/sniper/actions/runs/49442765795). No new count.
