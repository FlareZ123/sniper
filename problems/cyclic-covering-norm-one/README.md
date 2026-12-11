# Cyclic covering subspaces: norm-one lengths

**Status: open for research; author-level partial theorem, independent review and priority pending.**

Original general question: for which positive integers n is h_q(n)=0? Here h_q(n) is the maximum codimension of an F_q-linear subspace of F_q^n whose cyclic shifts cover the entire space. Source: Aaronson–Groenland–Johnston (2019), restated in Li–Yuan [Problem 1.2, arXiv:2607.02239v1](https://arxiv.org/html/2607.02239v1). Their Theorem 4.5 proves positivity for n=(q^m+1)/2, odd prime q, m>=4.

[Norm-one theorem and proof](im-results/norm-one-half-length-agent19.md): for every odd prime power q, h_q((q^m+1)/2)=0 iff m<=2 or (q,m)=(3,3). For any n dividing Q+1 (Q=q^m), h_q(n)>=r if 1<=r<=ord_n(q) and n>2(q^r-1)sqrt(Q); when n is odd and (Q+1)/n even, replace n by 2n in the inequality. Every divisor of q+1 or q^2+1 has h_q(n)=0 for odd q. Proof via trace code criterion, norm-one torus and classical Weil additive bound. In particular the codimension grows at least floor(m/2)-1 for half-lengths with q>=5. [Exact exceptional-case checker](sims/check_norm_one.py): q=3 missing cosets 16,40,48; q=7 and q=11 all cosets marked.

The Huang trace criterion and earlier positivity are prior work, not new results. Related later papers [Wang–Shi](https://arxiv.org/abs/2607.24351) and [Li–Yuan](https://arxiv.org/abs/2611.13044) require detailed priority review; no full-original count change. General zero classification, exact positive codimensions, and remaining norm-one divisors remain open.

## Exact cubic values and large-field optimality

[Second theorem and proof](im-results/cubic-half-length-agent19.md): for all odd prime powers, h_q((q^3+1)/2)=0 at q=3, 1 at q=7,11,19, and 2 otherwise. More generally h_q((q^m+1)/2)=m-1 for odd m>=3, q>(4m-3)^2, and >=m-2 for even m>=2, q>4m^2. The large-field construction uses norms of K+F_q w (odd m) or K+w(F_q+theta F_q) (even m). [Deterministic C++ certificate](sims/cubic_norm_cert19.cpp) covers all 25 odd prime powers in [5,81], proves pure-component nonexistence via 351/1343/6879 PGL_2 orbits for q=7/11/19, and rules out mixed-component covers by trace-zero-set disjointness. All assertions passed locally. The general original classification remains open; independent review and priority pending.

## Exact ternary quartic value

[Third theorem and proof](im-results/quartic-ternary-agent19.md): h_3(41)=2, with a general mixed-constituent obstruction using trace-zero patterns of size t<q² and t³<n². [C++ certificate](sims/quartic_ternary_cert19.cpp) checks 99,463 normalized rank-three dual subspaces and 7,651 scaling-orbit representatives; every pure rank-three candidate misses at least nine cosets. Explicit rank-two witness and t=8 establish the exact value, including mixtures of constituents. Author-level; review/priority pending.

## Exact quinary quartic value and affine-flat moment bound

[Fourth theorem and proof](im-results/quartic-quinary-agent19.md): h_5(313)=2. The [pure certificate](sims/quartic_quinary_pure19.cpp) checks 12,714,681 normalized rank-three dual spaces and 410,151 scaling-orbit reps, none covering; rank-two witness span(1,g). The new third-moment affine-flat bound accounts for inconsistent rank-deficient pairs and their containing triples. The [mixed certificate](sims/quartic_quinary_mixed19.cpp) checks all 428 dual-line orbits and 312 nonzero multipliers, with minimum positive score 3617/93750; rank-one mixtures excluded by 45^3<313^2. Both exact source blobs ran successfully. This gives another exact value and a reusable mixed-rank tool. Author-level; independent review and priority pending.

## Sixth cyclotomic factor: exact trace holes and zero classification

[Theorem and analytic proof](im-results/phi6-trace-holes-agent19.md). Put n0=q²−q+1, E=F_(q^6), K=F_(q^3), H=mu_(n0). A coset bH is trace-zero-free iff q is odd, u=b^n0 lies in K with Tr(u)=0, and Delta=u²−u^q u^(q²) is a nonzero square in F_q. The number of projective trace-hole cosets is 0 for even q, q for powers of 3, (q−1)/2 for odd q=1 mod 3 and (q+1)/2 for odd q=2 mod 3. Consequently h_q(n0)=0 for odd q, 1 for even q; for d dividing q+1, h_q(d n0)=0 iff q odd and d<=2. All divisors of (q−1)n0 vanish for odd q. Proof: twisted two-dimensional torus, cubic Newton hexagon, Hasse-Weil for the absolutely irreducible case and explicit triangle/binomial factorization otherwise. [Small-field exact corroboration](sims/phi6_trace_holes19.cpp) checks every coset and d for nine fields q<=13; all assertions passed. Author-level; independent review and literature priority pending.

## Exact full cubic length

[Theorem and proof](im-results/full-cubic-agent19.md): h_q(q³+1)=3 for even q, 1 for q=3, and 2 for all other odd q. The general known maximality obstruction at q^r+1 follows directly from equality in the subspace cover count (a spread quotient), then an involution with an eigenvector in odd characteristic. Half-length covers and three additional witnesses settle q>=5 odd; ternary pure rank-two census and a two-point trace pattern rule out mixed rank two. [Exact Python checker](sims/full_cubic_cert19.py) passed all four exceptional cases. Author-level; independent review and priority pending.

## Scalar-enlargement invariance and exact full quartic cases

[Theorem and proof](im-results/quartic-scalar-enlargement-agent19.md): h_3(41)=h_3(82)=2 and h_5(313)=h_5(626)=h_5(1252)=2. General concentration lemma: if every pair of projective root slopes admits disjoint scalar trace-zero patterns, incomparable constituent images are impossible in a covering map, so its optimal codimension is attained in the primitive field alone and invariant under scalar enlargement. [Exact C++ checker](sims/quartic_scalar_disjoint19.cpp) verifies all 40/312 nonzero slope ratios for q=3/5 using proper difference sets. This also supplies simpler mixed obstructions for the original half-length cases, while the earlier moment lemma remains useful more generally. Author-level; independent review and priority pending.

## Arbitrary fixed-index norm-one subgroups and the K-line obstruction

[Theorem and proof](im-results/fixed-index-torus-lifts-agent19.md). For odd q, m>=2, d>=2 dividing Q+1 (Q=q^m), put B=2+2^m[d(m-1)-1]. If q>max(d,2m(m-1),B²), then m-2<=h_q((Q+1)/d)<=m-1. For odd m with d|q+1 and gcd(d,m)=1 the exact value is m-1 already at q>max(d,B²), via K+F_q w. A degree-d quotient of the Lang torus isogeny detects exactly the subgroup cosets; geometric irreducibility follows from linearly disjoint dihedral covers with distinct finite branch values, and the genus bound uses tame ramification only at infinity. For even m, or odd m with gcd(d,(Q+1)/(q+1))>1, no dimension-(m+1) space containing a K-line can cover; the residual requires a different geometry or mixed constituents. Earlier half-length thresholds remain sharper at d=2. Author proof; independent review and complete priority assessment pending; no full-original count.
