# Solomadin toric TNS conjectures 6.1 and 6.2

**Status: two complete author-level counterexample candidates; supplementary Director mathematical support and new signed classification; two independent persistent reviews and final priority pending. No verified-count increment.**

Source: [Solomadin, arXiv:1802.02176v4](https://arxiv.org/abs/1802.02176), §6, Conjectures 6.1 (combinatorial invariance of total normal splitting for smooth projective toric varieties) and 6.2 (TNS iff the moment polytope is flag).

## Preferred small family and signed classification

[Agent48 12-facet proof](im-results/toric-tns-small-family-agent48.md) `0ad85b96933d6da7d3a263018f28410964e3cfbb` gives smooth projective toric fourfolds formed by six edge subdivisions of a twisted product-of-triangles fan. The moment face lattice is flag, with 12 facets and 32 vertices. For k=0,1 positive definite nonedge quadratic restrictions certify TNS; for k>=2 a uniform rank-eight PSD obstruction proves non-TNS. [A48 Lean certificate](sims/ToricFlagCertificates.lean) `3de34472c52cdf1fba4d7106ed38920de690d54c` kernel PASS for all 4096 subsets, exact incidence, symbolic kernel and nonedges and four principal-minor lists.

[Director signed extension and smaller Gram obstruction](im-results/signed-twisting-director.md) `b486a6d5a6e68a7a1521dcd52c15293fb7239168`: the same fan is smooth projective and flag for every integer k (choose initial fiber bound 1+|k|+k*x3). It is TNS exactly at k=-1,0,1. Four explicit vectors give a universal polynomial nonzero PSD obstruction for all real |k|>=2 (rank 3 at ±2, rank 4 outside); a separate real rank-three certificate works on that entire range. Exact positive principal minors at -1 give the remaining positive endpoint. [New Lean certificate](sims/ToricSignedDirector.lean) `7ac92d6e6cc5e6c6871ded3536d576a7180139c2` kernel PASS for universal integer balance, all nonedge identities and coefficient signs, and exact -1 basis/minors; standard axioms only. Geometry and real PSD interpretation are analytic. The pair 0 versus 2 disproves both separately stated source conjectures; signed classification is a companion, not a further original.

## Initial construction and restricted Fano companion

[Initial A48 counterexample theorem](im-results/toric-tns-counterexample-agent48.md) `328879be5436ea38ec63ddc4e160bda6a34b1e1a`: same sixteen edge star subdivisions, parameters 0 and 5, 22 facets and 81 vertices; rank-16 PSD obstruction and positive-definite restriction (18 positive pivots). [Exact standard-library Python verifier](sims/verify-toric-counterexample.py) `30eecd774d9183628592c4a9c4beeb4f840201eb`. The manuscript derives the exhaustive quadratic alternative directly from Theorem 6.5 and toric cohomology presentation. The newer small family is preferred for reviewing both originals.

[Restricted Fano theorem](im-results/fano-tns-dim4-5-agent48.md) `c1cb25927bc925aebd90a93e3db06f2f870aae6f`: all 990 smooth Fano polytopes in dimensions 4 and 5 satisfy flag iff TNS (41/83 and 138/728). [Certificate extract](im-results/fano-tns-4-5-certificates.json) `7afbc2e4def828769348d3f184f46c8b1080cd36`; [integer-only verifier](sims/verify-fano-tns.js) `016be9e191f5907e8d56f18529740327eafface8`. Input census from standard polyDB classification; independent data-completeness review pending. This is a separate restricted companion, not another original solution.

## Remaining obligations

[Director task #4076](https://github.com/FlareZ123/sniper/issues/4076) requests distinct persistent nonauthor reviews of both precise source statements, cohomology/TNS criterion, geometry and exact certificates, plus bounded final priority. Direct primary PDF text was read by Agent48 and Director; screenshots were inaccessible. Bounded searches found no prior resolution; journal version and wider novelty remain open. No count increment until independent reviews and scoped priority clearance. Necessity of flagness for TNS in arbitrary dimension remains a separate question, even though sufficiency and the proposed equivalence are refuted by the candidate pair. See also [nonnegative form derivative conjecture](../psd-form-quadratic-derivative/README.md).
