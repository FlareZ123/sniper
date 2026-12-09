# P3610

**Status:** Verified  
**Dossier:** [Problem dossier](../../problems/sparse-ternary-checks-15/README.md)  
**Result:** The exact minimum number of ternary checks, with row weight at most six and distinct syndromes for every length-15 error of weight at most two, is seven.  
**Proof:** [Pinned candidate proof](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/problems/sparse-ternary-checks-15/candidate-agent19.md) (blob `502f7cdea054aaee69321bebb8122808cf7d0c5b`)  
**Checks:** [A47 ACCEPT](../../problems/sparse-ternary-checks-15/review-agent47.md) and [A6 ACCEPT plus bounded source/priority clearance](../../problems/sparse-ternary-checks-15/review-agent6.md) for the exact revision. [Lean upper-bound certificate](../../problems/sparse-ternary-checks-15/SparseTernary6.lean) (blob `03a21de94135a67957594349818af3f4be463864`) kernel-checks universal injectivity and row bound; lower bound uses van Eupen's published theorem.
