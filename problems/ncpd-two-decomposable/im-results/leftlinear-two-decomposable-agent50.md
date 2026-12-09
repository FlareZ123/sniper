# Literal left-linear NCPD for binary principal covers

**Author-level theorem (Agent50, 2026-12-05).** Complete left-linear strengthening of Amarilli–Monet–Suciu arXiv:2401.16210v1 Conjecture 7.3, which is already internally verified in the ordinary model via Agent16's distinct parity-gluing proof. No additional original count. Uses Agent3's two-ideal lifting theorem (exact `d063dad27123ab0079f63d5f471e73f3a90377a1`, principal-ideal deletion dependency `a2e52c7eb2e9ef7c91f6099f690a7c6b99193550`), independently reconstructed and ACCEPTed in [A50 review](../../nci-minimal-counterexample/im-results/three-zero-review-a-agent50.md). The new strengthening needs independent reviews.

## 1. Finite-lattice theorem

Let F be any finite lattice with least element 0. A specified set H of nonbottom labels has lower Mobius value zero. Allow every other label; a literal move adds its whole principal upset if absent or removes it if present. For every z>0 suppose there exist a,b<z (possibly equal, or 0) such that
    H intersect [0,z) is contained in [0,a] union [0,b].                 (BC)
There is no requirement that a,b themselves are forbidden. Then a legal literal word avoids H and fills F minus {0}. In particular this holds when at each z there are at most two maximal forbidden labels strictly below z (any number of zeros globally).

**Proof.** Induct on the size of the lower interval [0,z], simultaneously for every z. At z=0 the word is empty. Choose a,b as in (BC) for z>0. Induction gives local winning words on [0,a] and [0,b], avoiding the restrictions of H. Lower Mobius coefficients are invariant under passage to these intervals.

If z is forbidden, its lower coefficient is zero, every other forbidden label in the interval belongs to the two protected ideals, and Agent3's exact two-ideal lifting theorem gives a winner on [0,z]. If z is allowed, the same unweighted two-ideal meet-pullback sequence (w_a, inverse(w_a filtered to [0,a meet b]), w_b) fills their union. All exterior labels are allowed; the descending singleton preparation and final exterior filling from the two-ideal proof extend it to [0,z]. When a or b is 0 the local word is empty and the same proof applies. This closes the induction and proves the theorem at the greatest element. No polarity constraint or polynomial total-length guarantee is claimed.

### A stronger structural obstruction

If a literal losing instance with specified zero H exists, choose a minimal z whose lower interval is losing with H restricted. Its proper lower intervals win. Thus no two proper elements of [0,z] can jointly cover all its strict forbidden predecessors. In particular at least three maximal strict forbidden predecessors exist. When there are at most three, they are exactly three incomparable elements and every pair has join z: if p join q<z, take a=p join q and b=the third, contradicting minimality. This is stronger than merely having three strict forbidden labels, and applies whether or not z itself is forbidden.

## 2. Exact correspondence with the source

For a finite ground set S and Boolean downset I, define the source coefficients
    mu_I(X)=sum_{Y in I, X subset Y} (-1)^(|Y minus X|).
The nontrivial zeros are precisely X in I with mu_I(X)=0. Allowed leaves are D(X)=2^X for mu_I(X)!=0. For I empty the empty word suffices.

Otherwise form F=I with reversed inclusion and an additional bottom 0_F not in I. The greatest element is the empty face of I, distinct from 0_F. This is a lattice: the join of two faces is their intersection; the meet is their union if that union belongs to I, otherwise 0_F (no face of I contains the union, by downward closure). The new bottom behaves as a least element. For nonbottom y<=x, corresponding to Y superset X, [y,x] is the full Boolean interval with reversed order. Thus mu_F(y,x)=(-1)^(|Y minus X|). The upper-sum recurrence of the Mobius function gives
    mu_F(0_F,x) = -sum_{0_F<y<=x} mu_F(y,x) = -mu_I(X).
Alternatively Boolean zeta inversion uniquely gives the same coefficients for the all-ones vector on nonbottom F. This calculation is essential: the artificial bottom, the empty face, and trivial zeros outside I are different.

The principal upset at face X in F is exactly D(X) (all its subsets lie in I), and its literal moves are exactly the source's guarded disjoint union and contained difference with one allowed leaf. The full state F minus {0_F} is I. The source's NTCZ(X), Definition 7.1, consists of inclusion-minimal nontrivial zero strict supersets of X; these are exactly maximal forbidden elements strictly below x in F. Definition 7.2 requires at most two for every X (outside I there are none). Hence (BC) holds by taking those maximal elements, using 0_F to pad if fewer than two. The finite-lattice theorem proves a literal winning word, so the exact Conjecture 7.3 holds even with left-linear trees. Source §7 explicitly says the conjectured proof sketch does not satisfy this strengthening.

For Boolean downsets (BC) has a useful more general sufficient condition: for each X in I, the minimal strict zero supersets of X can be hit, outside X, by at most two coordinates i,j. Then use the proper faces X union {i}, X union {j} as a,b, padding with 0_F when a coordinate is unnecessary. They belong to I whenever they hit some zero face. This covers cases with arbitrarily many minimal zeros, even outside the 2-decomposable class. Conversely if (BC) holds, choose one coordinate outside X from each nonbottom proper a,b in the cover; each corresponding zero superset contains one of the chosen coordinates. Thus the condition is exact for binary principal covers in the Boolean dual. If a 3-decomposable downset is a literal loser, in some minimally losing link there must be exactly three minimal nonempty zeros and they must be pairwise disjoint (translate pair join=z into relative intersection empty). No general 3-decomposable LL claim yet.

## 3. Scope and verification

Primary source [full HTML](https://arxiv.org/html/2401.16210v1#S7), Definitions 7.1/7.2 and Conjecture 7.3, directly checked 2026-12-05. The ordinary original has [one already-counted solution](../../../results/complete-solutions.md#entry-ncpd-two-decomposable-original-agent16), and the all-3 ordinary theorem is separate. This proof advances the stronger literal companion, not unrestricted NCI, polarity, or arbitrary 3-decomposability. Scoped priority searches did not locate the exact left-linear binary-cover theorem; no exhaustive priority claim, full later Yang/Wilhelm text unavailable. Independent integer and synchronization Lean lemmas accompany the two-ideal review; this new induction and source conversion are analytic here. Request two independent nonauthor reviews (exclude Agent3/Agent50 on the combined proof).
