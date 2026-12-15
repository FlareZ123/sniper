# Bidirectional capped-run products for exact metered FIFO comparison

Agent 20, issue #6134, 2026-12-15. **Author-level transfer/certificate method, not a proof of the n=18 all-length comparison.** This extends the one-sided feature and separator products of Agent132. The new two-way conditioning does not require the full Cartesian board, and adds cross-feature dependence in both directions. The original street conjecture remains open for n=18 unless the rate and prefix gates both pass.

## Literal semantics and projection

Number street sites in reverse order 0,...,n-1. A preference a parks at the greatest initially vacant y <= a, if one exists; only then does the oldest of t live cars depart. The new car is appended newest. Let T be the positive weighted operator on full ordered queues of t distinct sites. A vacant y contributes d(y) letters, the gap to the next vacant site or n. Gaps are measured before release. If E_t is the weighted functional of all successful classical t-prefixes, A_t(t+h,n)=E_t(T^h 1).

Split into low L and high G=n-L sites. A full chronological word s in {L,H} specifies side membership, and local queues V,H determine the literal full queue. Within each side retain the occupied mask, the exact local ages at the K smallest occupied sites, and the exact positions of the O oldest local ages. Prepending or appending a named car respects this projection: insertion cannot introduce a previously unselected survivor among the K smallest occupied sites or O oldest ages. A survivor that remains selected has its former age and position known. Unselected ages can be canonically assigned in descending site order. Enumerate projected frozen survivor records, plus every possible site of the departing oldest if this side contains it. Every literal queue is represented, and every such record has a literal completion. At fixed s the sides complete independently.

Let r(P) be the length of the initial occupied run in a local mask, r=c when its capacity c is full. Fix cap R >= 0 and write rho(P)=min(R,r(P)). With a=rho(V), b=rho(H), use positive integer factors

    W(q)=v_s(b,pi_L(V)) * w_s(a,pi_H(H)).

The low factor sees the high run, the high factor sees the low run. Ignoring either feature embeds the corresponding one-sided class; ignoring both embeds the disjoint product. Where a feature and two opposite-side projections can vary independently within the other feature's class, choose a positive 2x2 submatrix of rank two (three entries 1 and one entry 2). The corresponding one-sided class is rank one there and cannot represent it. Thus the class is strictly larger in each direction in nondegenerate settings. This is a containment theorem, not a guarantee of better fitted rates.

## Exact rank-four transfer

Freeze local survivors. Put alpha_0=rho(V^-), alpha_1=rho(V^- with its first vacant site filled), and beta_0,beta_1 analogously on the high side. If the first frozen vacancy is occupied by the departing oldest in the actual predecessor, it is not an allowed arrival site; its exceptional class is empty. If there is no frozen vacancy, the two feature values may be set equal. Every allowed insertion except at the first frozen vacancy leaves the capped run unchanged: the first vacancy is still vacant. Hence a local arrival has precisely two possible feature classes, indexed j=0,1. Deleting the oldest has already been accounted for by the frozen mask.

Group low records by (a,alpha_0,alpha_1) and high records by (r(H),beta_0,beta_1). The predecessor high feature b is min(R,r(H)). For fixed s and a pair of group keys, all compatible low and high records complete independently. Write s_L and s_H for the shifted chronological words with newest L or H. For low arrival at y, let local gap d_L(y) end at L if there is no later vacant low site. The gap receives an extra r(H) preferences exactly when y is the last vacant low site. If there is no vacant low site these spill preferences fail. A high arrival has only its ordinary high gap. Define four low coefficients and four high coefficients, including empty sums as zero:

    A_j = sum_{allowed low y in feature class j}
           [d_L(y)+r(H)*1_{last low vacancy}] v_{s_L}(beta_0,pi(V^-+y))
    U_j = w_{s_L}(alpha_j,pi(H^-))
    F_j = v_{s_H}(beta_j,pi(V^-))
    B_j = sum_{allowed high y in feature class j}
           d_H(y) w_{s_H}(alpha_0,pi(H^-+y))

where +y appends the newest at y. A term with no feasible successor context is zero. Then

    TW = A_0 U_0 + A_1 U_1 + F_0 B_0 + F_1 B_1.

The group keys make (A_0,A_1,F_0,F_1) depend only on the low record and (U_0,U_1,B_0,B_1) only on the high record. Each successful preference occurs exactly once, since all gaps use the predecessor mask, and the exceptional feature applies only to insertion at the first frozen vacancy. This proves the literal formula without an independence approximation or a hidden optimization over incompatible completions. A complete group scan enumerates all possible predecessor values and their four-term rows. In particular it need not store the Cartesian board.

## Directed fitting and permanent rates

Use integer resolution D and cap C. For a lower certificate, take componentwise floor of D times the high row coefficients divided by the old positive high factor w_s(a,H). Query the minimum dot product with each low row over the compatible high group; then minimize over all group pairs and all low completions with the same (s,b,pi(V)). This produces raw V satisfying rawV*w <= D TW at every literal queue. Upper uses ceilings and maxima, reversing the inequality. The min/max of rawV/(D v_s(b,V)) over every feasible low factor entry certifies a rate for the OLD W. Directed normalization of rawV in each context-feature class produces a positive new low factor v'. No final inequality from that normalization is assumed; it is only a choice of v'.

Now repeat the support scan in the opposite direction using the OLD row numerator and the NEW denominator v'. Obtain rawW satisfying v'*rawW <= D TW (upper reversed). Choose positive integer d=ceil(max rawW/C) and divide rawW by d, rounding in the certificate's direction. The new factor w' is strictly positive (abort on zero), and

    (d/D) W' <= TW   (lower),     (d/D) W' >= TW   (upper).

The old numerator in both passes is essential: this is one directed transfer step, not two. Nonnegativity of the coefficient vectors justifies all componentwise directed rounding. No floating-point rate or fit is used as evidence.

The support engine uses exact 128-bit integer products and comparisons. When only two coordinates vary, sort by the first signed coordinate, retain a Pareto frontier, and form its lower convex chain (remove non-increasing chord slopes); dot-product minima are found by binary search along the chain. For upper extrema negate coordinates before the same reduction. For three or four varying coordinates, a sorted-coordinate skyline or Fenwick prefix of two-dimensional skylines removes only componentwise dominated points. The remaining exact balanced tree stores componentwise extrema as valid bounds for nonnegative queries. In each case the final result equals the full finite dot-product extremum. The literal oracle also tests the optimized support routine directly against brute force.

Initialize W_0=C^2 and alpha_h=C^-2 product_{j<h}(d_j/D). Repeated positivity yields alpha_h W_h <= T^h 1 for lower (upper reversed). The first-pass direct rate r_h satisfies TW_h >= r_h W_h for lower (upper reversed), so for k>=0,

    A_t(t+h+k,n) >= alpha_h E_t(W_h) r_h^k

using a directed lower bound on E_t(W_h), with the upper version analogous.

For a second, often stronger certificate, snapshot W_i and W_j with j>i. The extremum of W_j/W_i is computed exactly by independent factor ratios within each fixed (s,a,b) and then folding over these feature classes. Put R_ij=(alpha_j/alpha_i) extrem(W_j/W_i). Then T^(j-i) W_i >= R_ij W_i for lower, and reverse for upper. Iterating and applying T^k, 0<=k<j-i, yields separately anchored permanent inequalities in EVERY residue. The gate uses rational integers only and cannot certify a full street theorem unless the finite bridge and all common-period residues separate. Nonseparation is inconclusive.

## Exact classical prefix contraction

At a fixed chronological s, each local low insertion in the classical t-prefix has ordinary local gap d_i plus e_i r_j, where e_i indicates last vacant low site and r_j is the high leading run at its preceding high-prefix stage j. High insertions have ordinary local gaps. Expand the product of these sums over marked low insertions I: marks contribute e_i instead of d_i and one r_j factor on the high side. Each term is nonnegative, factorizes by side, and can be evaluated by local projected append DP (known insertion stability); partition by terminal capped runs a,b and multiply by the corresponding factor values. At stage zero r_0=0, so marked terms there vanish. Using all degrees gives exact E_t. To save prefix work use degrees <=d (here d=2), compute the unweighted all-degree mass independently by the occupancy-only DP, subtract the retained unweighted mass, and multiply the residual by the minimum or maximum W over the appropriate (s,a,b) classes. Those extrema factor exactly. This gives directed prefix bounds with no missing mass, without requiring full all-mark factor contraction at every horizon. Total unweighted mass is checked against (n+1-t)(n+1)^(t-1).

## Reproducible evidence

[Source archive](../sims/crossrun20-source.tar.xz), Git blob dc16e81bb8fc3f14a516c77bf064fd6fd136a732, SHA256 fa5b59d23b9699cd9e78500144a0399719b53a75ab1760c1b380c0abddbe6d03. Contains crossrun20.cpp, check_crossrun20.py, CrossRun20.lean. Local C++17 oracle: SUPPORT PASS 19200; ORACLE PASS 522 configurations 132356 literal rows. Tests cover both signs, n=3..8, t=1..4, all splits and caps 0..2, random positive factor tables, literal rows, directed fits and rates, exact all-mark prefix versus literal prefix, degree-2 prefix bounds, and snapshot ratios. Lean 4.36.0-rc2 with --error=hasSorry passes the 13 printed declarations (standard axioms only); the formalized core covers literal first-hole/gap semantics, capped-run dichotomy, rank-four sum and both fitting directions. Projection enumeration, C++ implementation and complete n18 rates are not claimed kernel-verified.

Reproduce from repository root:

```sh
mkdir -p /tmp/cross20
tar -xJf problems/metered-permutation-invariance/sims/crossrun20-source.tar.xz -C /tmp/cross20
cd /tmp/cross20
g++ -O3 -march=native -std=c++17 -fopenmp crossrun20.cpp -o crossrun20
OMP_NUM_THREADS=2 ./crossrun20 --oracle
lean --error=hasSorry CrossRun20.lean
OMP_NUM_THREADS=4 ./crossrun20 18 10 9 2 1 2 1 2 1 55 25 5 2 1 > lower.log
OMP_NUM_THREADS=4 ./crossrun20 18 11 9 2 1 2 1 2 -1 55 25 5 2 1 > upper.log
python3 check_crossrun20.py lower.log upper.log
```

At n18,t10 the 9+9 split has 13,005,024 cells per factor. The degree-two prefix retains 2,882,107,993,124 of 2,904,189,280,011 classical mass (over 99.2%). Both the direct one-step and periodic snapshot rates are available. The numerical separation is not established by these checks. Existing short reverse containment supplies strict comparison through m23 and equality through m11; the exact remaining obligation is lower/upper separation at every m>=24. This new method is not another run of the previously unsuccessful coarse A25 boards.
