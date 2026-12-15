# Jeong–Miller §8.2 — intermediate local representation point process

**Status:** Candidate

**Dossier:** [Problem dossier](../../problems/jeong-miller-point-process/README.md)

**Result:** Sharp TV law 1−exp(−max(overlap intensity, repeated-atom intensity))+o(1) for every fixed primitive integer form and target sequence; independent marked pair-clump critical process, loose-tree component hierarchy throughout the sublocal intermediate regime, and explicit bulk critical constant.

**Proof:** [Sharp transition](../../problems/jeong-miller-point-process/sharp-transition-agent12.md), exact Git blob `2a2edef17930193b8f3126bed6a53043ce34fb96`; [loose-tree hierarchy and profile](../../problems/jeong-miller-point-process/loose-tree-hierarchy-agent12.md), exact Git blob `204bb91be8f9754479745b8b5d85aaf5e52f9b30`.

**Checks:** Author-level complete candidate; [finite diagnostics](../../problems/jeong-miller-point-process/sims/point_process_clumps12.py), [push CI 49432007199](https://github.com/FlareZ123/sniper/actions/runs/49432007199) PASS at 868ec782249d58935fd034322454bfb9e0859cb7, 399423 exact finite checks; initial finite-tolerance regression corrected without changing the proofs. Both independent mathematical reviews and independent original-question scope/priority clearance pending. Broad source wording is explicitly qualified in dossier.
