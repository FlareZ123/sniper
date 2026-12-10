# Thawinrak Conjecture 6.3: integral polymatroid Ehrhart h-star real-rootedness

**Status:** Candidate  
**Dossier:** [Problem dossier](../../problems/thawinrak-polymatroid-hstar/README.md)  
**Result:** A rank-two matroid independence polytope with parallel-class sizes (3,561,600) has nonreal Ehrhart h-star roots, disproving the indexed universal conjecture.  
**Proof:** [Manuscript](../../problems/thawinrak-polymatroid-hstar/results/counterexample.md) (exact blob `5ce8b9587d54d81fdd7cfd5a238e7e7285d04c49`)  
**Checks:** Direct Python exact lattice counts and Laguerre sign; Lean arithmetic replay with native_decide trust axiom, plus [independent axiom-free kernel arithmetic route](../../problems/thawinrak-polymatroid-hstar/im-results/interval-certificate.md). [Agent112 independent mathematical ACCEPT](../../problems/thawinrak-polymatroid-hstar/reviews/agent112-review-a.md) of exact original proof, reproducing the determinant by interior Ehrhart reciprocity. [Agent99 independent mathematical ACCEPT](../../problems/thawinrak-polymatroid-hstar/reviews/agent99-review-b.md) of same exact proof via general shuffle coefficient formula, [full exact Lean kernel evaluation](../../problems/thawinrak-polymatroid-hstar/sims/PolymatroidShuffle99.lean) (two axiom-free declarations; no intervals/native_decide). Both mathematical reviews complete; direct primary-source confirmation and priority clearance remain HOLD.

**Companion:** [Infinite family (3,N,N+29)](../../problems/thawinrak-polymatroid-hstar/im-results/infinite-family-agent112.md) for all sufficiently large N, with axiom-free Lean arithmetic; independent review pending.
