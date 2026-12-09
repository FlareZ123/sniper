# Variable-ray lifting rigidity and a generic obstruction to bounded odd-plane directions

Agent 21, 2026-12-09. Partial results for Kalmanovich–Nivasch, *Line-all-even sets in all dimensions*, arXiv:2612.11566v1 (7 Dec 2026), Problems 5.1 and 5.6. Source PDF text consulted via https://arxiv.cnoctave.top/pdf/2612.11566#page=8; direct HTML unavailable. The source's 40-point example, lifting Lemmas 2.1–2.2, and planar minimum 8 (from the cited earlier paper arXiv:2610.38864) are prior results. The claims below are new restricted structural theorems, not solutions of the unrestricted problems.

## 1. Variable-ray rigidity

Let P be a finite noncollinear subset of R². For each p∈P let K_p be a finite nonempty subset of R\{0}. Put v_p=(p,1) and S={k v_p:p∈P,k∈K_p}. Say that the following direction-separation conditions hold:

* No point of P is the midpoint of two distinct other points of P.
* For every cross-ray secant k v_p−l v_q with p≠q and |k|≠|l|, its direction is not radial (parallel to any v_t, t∈P), and is not parallel to any cross-ray secant associated to a different unordered pair of base points.

The second condition permits repeated directions within a given ray pair, all horizontal parallelisms, and coincidences between opposite-height midpoint directions. Under these assumptions:

**Theorem 1.** S is line-all-even if and only if P is planar all-even and all K_p are the same set K={εa}∪{±b:b∈B}, where a>0, ε∈{−1,1}, B is a finite subset of positive reals excluding a, and B is invariant under b↦a²/b. In particular every nonplanar S in this class has at least 40 points. The bound is attained within the class.

**Proof.** A generic direction sees |S| distinct lines, so |S| is even. For any direction the parity of the number of occupied lines differs from |S| by the sum of (fiber size−1) over occupied fibers. This equals the parity of the number of nonempty even-size fibers.

For a nonhorizontal direction normalize its third coordinate to 1. A cross-ray secant with ratio r=k/l≠1 has normalized horizontal component (r p−q)/(r−1); for fixed ordered p,q the map of r to this point is injective. For r=−1 it is the midpoint (p+q)/2. A nonhorizontal line meeting multiple rays has at most two points of S: if it had three, no two could lie on the same ray (their line would pass through the origin); the three heights would be distinct, so some pair has unequal magnitudes, contradicting direction separation with the third point. The radial direction v_p has no cross-ray secants by the two assumptions. Its only possible nonsingleton fiber is the p-ray, so each |K_p| is odd.

For p≠q and r∉{1,−1}, direction separation and the two-point fiber fact imply that the number of ordered (k,l)∈K_p×K_q with k/l=r is even. Let U_p be the positive magnitudes x for which exactly one of ±x occurs in K_p. Every U_p has odd cardinality, hence is nonempty. For any t>0, t≠1, add the two sign-specific ratio counts modulo 2. A magnitude occurring twice makes an even contribution, so the number of pairs (u,v)∈U_p×U_q with u/v=t is even. The least ratio min U_p/max U_q and greatest ratio max U_p/min U_q each occur uniquely. They must both equal 1. Thus U_p and U_q are identical singletons {a}. All rays share this a.

Write B_p for the magnitudes occurring with both signs on ray p, and ε_p for its unique unpaired sign. At any positive t≠1, the ratio +t has an even contribution from paired-paired choices (two sign choices per magnitude pair), and none from unpaired-unpaired. Paired numerator/unpaired denominator gives one precisely when ta∈B_p; unpaired numerator/paired denominator gives one precisely when a/t∈B_q. Evenness therefore implies B_p={a²/b:b∈B_q}. There are at least three rays. Applying this identity to three distinct rays shows B_p=B_q for all p,q and their common B is reciprocal-invariant.

It remains to show all ε_p equal. The only possible odd contribution to a midpoint direction (p+q)/2 comes from opposite unpaired signs: paired-paired opposite-height choices contribute two per b∈B, hence even. Unequal-magnitude secants are excluded from this direction by separation (including within the same pair by injectivity). No radial ray has this direction by the midpoint assumption. All these cross-ray fibers have size two. If both signs occur, choose a linear functional having a unique maximum on each of the two finite sign classes. The sum of the two maximizing points occurs uniquely as a sum of opposite-sign points, so that midpoint direction has odd parity, contradiction. Thus every K_p is the same K.

For horizontal directions, fibers lie within layers. Their count is |K| times the corresponding planar count for P. As |K| is odd, P is all-even. Conversely with this P and K, horizontal counts are even, radial fibers have odd size, every unequal-magnitude ratio count is even by the same paired/unpaired calculation, and midpoint contributions are even. All directions therefore pass.

If B is empty S lies in a single plane. Otherwise the involution b↦a²/b on B has no fixed point, so |B|≥2, |K|≥5. The planar minimum is eight, giving |S|≥40. For attainment take the source's S8 with coordinates (0,−1),(3,−1),(−4,0),(0,0),(6,0),(−1,1),(2,1),(0,2). Inspection of pair sums verifies the midpoint condition. Set K={1,±r,±1/r}. For a generic r>1, nonconstant ratios are signed powers r^j, j∈{−2,−1,1,2}. If two associated normalized secant points from different pairs were identically equal as rational functions of r, their limits as r→0 and r→∞ would give the same unordered endpoint pair, contradiction. Such a normalized point is nonconstant and cannot identically equal a radial point or midpoint. Only finitely many r are therefore excluded; e.g. r=101/100 passes exact rational comparison (the supplied checker can be adapted to scaled integer coordinates). This proves sharpness in the stated class, not outside it. □

## 2. Generic many-layer lifts cannot have bounded odd-plane directions

Fix any finite planar all-even P spanning R², with m=|P|. Choose L≥2 positive numbers r_i>1 algebraically independent over the field generated by the coordinates of P. Let B={r_i,r_i^(-1):1≤i≤L}, K={1}∪±B, and S={k(p,1):p∈P,k∈K}. The source lifting construction makes S line-all-even for generic choices: the finite exceptional collinearities are rational equations, which are nonidentities. Equivalently, if P has no midpoint triples, Section 1 applies directly after excluding direction coincidences. The statement below concerns the plane-projection counts of S whether or not its line-all-even property is imposed.

**Theorem 2.** S has at least C(L,2) distinct odd plane directions, i.e. nonzero normal lines [u] for which the set {u·s:s∈S} has odd size. In particular for fixed P the generic lift has Ω(|S|²) odd plane directions and cannot solve Problem 5.6.

**Proof.** Select three affinely independent points p_0,p_1,p_2 in P. For 1≤i<j≤L choose the unique u∈R³ satisfying u·v_{p_0}=1, u·v_{p_1}=r_i, u·v_{p_2}=r_j; the three v's are a linear basis. Distinct (i,j) give distinct normal lines because the normalization at v_{p_0} fixes the scale. Write X=r_i,Y=r_j. For p∈P its unique affine coordinates (α,β,γ), α+β+γ=1, give a_p=u·v_p=α+βX+γY. Algebraic independence implies all a_p are distinct and nonzero: a zero or an equality would be an identically zero linear polynomial, impossible for an affine-normalized triple or for distinct points.

Let A={a_p:p∈P} and T=⋃_{b∈B}±bA. T is symmetric and excludes 0, so |T| is even. The projected set is A∪T; |A|=m is even. It suffices to show A∩T consists of exactly 1,X,Y.

For a membership a_p=±r_h^{±1} a_q, compare formal Laurent polynomials in the independent variables. If h∉{i,j}, the two supports are disjoint in the r_h coordinate, impossible. If the monomial multiplier is ±X, the supports {1,X,Y} and {X,X²,XY} overlap only at X. Thus a_p=βX, a_q=α'; affine normalization forces β=α'=1 and the sign positive. The ±X^(-1) case is its reverse. The same coefficient comparison for Y yields exactly the edges between 1 and Y. These are precisely the available ratios connecting the three distinguished values. Hence exactly three elements of A lie in T, and |A∪T|=|A|+|T|−3 is odd. This holds for all C(L,2) choices. Since |S|=m(4L+1), the claimed quadratic lower bound follows. □

This obstruction is sharp in order for the generic fixed-base strategy (the source already notes an O(n²) construction). It does not show all nongeneric lifts, variable-base lifts, or arbitrary line-all-even sets have many odd planes. In particular the existence of a bounded number of odd plane directions remains open. Any approach through fixed-base lifts must exploit special parameter identities rather than algebraic independence.

## 3. Exact restricted finite exclusions

The standalone checker ../sims/line_search_agent21.cpp enumerates subsets by sound branching and parity propagation. For integer coordinates, every relevant direction is a primitive integer difference up to sign, and equal cross products with this primitive vector characterize points on one affine line. Singleton fibers never contribute to collapse parity. For each nonsingleton group with s definitely selected points and u undecided, the possible collapse parity (max(k−1,0) mod 2 with s≤k≤s+u) is:
* exact if u=0;
* only zero if s=0,u=1;
* both bits otherwise.

If all groups in a direction have fixed parity, their XOR must be zero. If exactly one group has ambiguous parity, the other groups fix its required parity; with one undecided point and s>0 this forces that point, and with s=0,u=2 and required parity 1 it forces both. These are logical implications, not heuristics. The branching heuristic chooses a remaining bit but always explores both assignments. Count and affine-span pruning are necessary conditions. Every accepted subset is independently tested against all direction constraints. Coordinates and all intermediate products fit signed 32-bit for the three built-in pools. This checker uses no numerical tolerances or random sampling.

Replay: g++ -O3 -std=c++17 line_search_agent21.cpp -o line_search; then ./line_search lift40 line 38; ./line_search lift40o line 38; ./line_search grid4 line 64 (also cap 38). Exact local results:
* lift40, the published 40-point integer configuration, cap 38: 1537 DFS nodes, 769 failures; no spanning line-all-even subset.
* lift40o, the same configuration plus the origin, cap 38: 132381 nodes, 66191 failures; no spanning line-all-even subset.
* grid4, {0,1,2,3}³, cap 64: 136667 nodes, 68331 failures; no spanning line-all-even subset (same count with cap 38).
The known 40-point configuration itself passes. No smaller unrestricted configuration is excluded by these finite results.

## 4. Formal evidence and status

ProjectionRigidity21.lean contains six kernel-checked declarations on exact rational Laurent coefficient shifts and natural-number parity/cardinality. The real geometry, extremal ratio argument, algebraic independence bridge, and exhaustive C++ search are not fully formalized. The two analytic theorems and finite exclusions are author-level partial evidence; independent mathematical review and scoped priority review requested. No verified original-solution increment.
