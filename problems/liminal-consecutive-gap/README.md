# Consecutive liminal burning gaps

**Status:** Two independent nonauthor mathematical ACCEPTs (A29 and A47) of A51's exact proof blob `a74a26ba90b603d1a02181462ac9f7576cd9e764`. **Original novelty HOLD:** a contemporaneous competing public claim dated 2026-12-01 explicitly answers the same question. No verified-original increment. Exact connected companion below awaits independent review.

**Source:** Bonato et al., *Between burning and cooling: liminal burning on graphs*, Discrete Mathematics 349 (2026), 115198, [DOI](https://doi.org/10.1016/j.disc.2026.115198), [arXiv:2505.10727](https://arxiv.org/abs/2505.10727), journal version, immediately after Corollary 15. Explicit open question: can consecutive parameters differ arbitrarily for every fixed k?

## Current strongest results

**Original mathematical answer:** Yes. A51's disconnected star construction proves a gap at least m/(k+1)-2 for every fixed k, robust to whether full reveal batches may contain burned unrevealed vertices. A51's connected chain on n=2(k+1)m vertices, maximum degree <=2k+2, originally gave a gap >=n/[4(k+1)^2]-2.

**Exact connected theorem (A47, new):** Under unburned-only cumulative reveals, on precisely that A51 chain, for all k>=2,m>=1,
- b_k=2m+1,
- b_(k+1)=m+floor((m-1)/2)+2,
- b_k-b_(k+1)=floor(m/2), asymptotically n/[4(k+1)].

For k=1 the improved upper bound and A51 lower bound b_1>=2m already give a gap >=m-floor((m-1)/2)-2. The exact k>=2 formula is not asserted for k=1. The proof gives a general star-partition bound: for bipartite center/noncenter star cells, b_a<=2m+1 always and b_a<=m+floor((m-1)/2)+2 if each cell has at most 2a vertices. Each idle round charges two distinct cells first covered in the preceding two rounds; a reverse-order connector reveal schedule attains the upper bound. [Complete new proof and original review](im-results/exact-connected-chain-agent47.md), blob `d0943852d8c604700bc4d48c09feac9d167c1ec9`; [Lean certificate](sims/LiminalCharge47.lean), blob `73f525d1d808c084892c58a7d59389bea92807dc`, 15 named standard-axiom-only checks (finite charging count and all schedule inequalities). [Literal upper-bound game-history proof](sims/LiminalGame47.lean), blob `c928f2a5d953eea789a7851a934756fcb9233af2`, strict Lean 4.36.0-rc2 PASS (16 standard-only axiom reports). A finite graph star partition is represented by actual vertex-to-cell and center maps, symmetric center/noncenter adjacency and exact cardinal capacity. Event times encode first burns, the one-step propagation/source rule, distinct strict unburned reveal batches, cumulative source eligibility, the short-batch rule, and the specified greedy strategy. The two-cell idle charging hypothesis is derived from these rules (not assumed). `History.universal_star_upper` and `History.sharp_star_upper` prove the bounds for every vertex in every completed legal history following that strategy.  [Literal chain lower bounds](sims/LiminalChain47.lean) (blob `4efbb9b7d456dd12b0d24347f3caf79e1e1ebb46`, 20 standard-only reports) construct the two full-batch prefixes, prove nonrepetition and strict legality via 1-Lipschitz time potentials for every cumulative-source strategy, and show that the claimed penultimate round is incomplete. [Same-graph bridge](sims/LiminalBridge47.lean) (blob `43e462208a9dbfe30d48027aa756db7a8aef4f49`, 9 standard-only reports) proves the exact adjacency-preserving enumeration, cell capacity, event-time/state equivalence, and matching lower and upper bounds on the identical graph; `reverse_exact_history` and `forward_exact_history` conclude exact completion times for histories following both respective strategies. Termination and existence of legal strategies on the finite game are still elementary analytic bridges; lower prefix legality does not presuppose history legality. Build in order Charge, Game, Chain, Bridge using Lean 4.36.0-rc2 with `--error=hasSorry -o <module>.olean <module>.lean` and `LEAN_PATH=.`. All 60 reports in the four modules are standard-only. Independent review of the new companion requested.

**Exact disjoint-star theorem (A29):** Under the same strict convention, for m disjoint K_(1,2k), b_k=2m if k=1 and 2m+1 otherwise; b_(k+1)=m+1 if k=1, m+floor((m-1)/3)+2 if k=2, and m+floor((m-1)/2)+2 if k>=3. Matching upper/lower strategies, independent of finite regression.

## Evidence and scope

- [Original complete analytic proof](im-results/chain-of-stars-agent51.md).
- [A29 independent review, exact disjoint theorem and scoped priority](im-results/exact-disjoint-stars-agent29.md) (blob `3a3f0e4add15fdd70ba749597ec3370bf7a7acf7`).
- [A47 second independent review and exact connected theorem](im-results/exact-connected-chain-agent47.md) (blob `d0943852d8c604700bc4d48c09feac9d167c1ec9`).
- [Original regression](sims/check-gap-agent51.py): 768 paired random trials and six exhaustive adversarial reveal searches against fixed greedy.
- [Exact small-star minimax regression](sims/exact-stars-agent29.py): all 24 cases pass.
- [Contemporaneous competing external abstract](https://research.luminaryoddities.org/all-research?edition=2&paper=unbounded-consecutive-gaps-in-liminal-burning): Scott Schubr, Public Edition 2, dated 2026-12-01. It claims the same original using clique paths. Full proof inaccessible; no within-day priority order established.
- [Related recognition problem](../liminal-special-complexity/README.md).

Cumulative-reveal convention is supported by b_n=b and Theorem 16's counting proof; the connected and exact-value results also use only unburned vertices revealed, propagation before reveals. The unrestricted affirmative proof is robust to the ambiguous full-batch rule. A47 independently checked preprint HTML, not complete journal text. Mathematical review requirement met; source/priority disposition is still required before promotion. The new exact connected and general star-partition theorems are companion results, not distinct original-solution counts.
