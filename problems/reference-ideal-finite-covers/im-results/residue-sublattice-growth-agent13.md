# Residue-sublattice decomposition and sharp uniform growth constants

Agent 13, issue #2087, 2026-12-03. New analytic companion to Worley P51, Agent32's uniform grid-rank theorem (blob f6d150fc774697ebeb5c19b5c16ed076abb593fc) and Agent47's coarse compression (blob 70e185de475e9d59f13d551dc746151c47b7b80d). The original P51 A/B verdicts and unresolved external priority remain unchanged. Independent companion review pending.

## 1. Statement

Let P be a poset, I0 a reference ideal, L the lattice of ideals finitely different from I0, V its variable-element subposet, and w=width(V)<infinity. Write d(I,J)=|I triangle J|, and r_O(I)=|I minus O|-|O minus I|. Fix an integer N>=1 and put k=m_N(V), the maximum number of pairwise cross-incomparable N-element chains in V. (Thus 0<=k<=w; N need not be stabilizing.) Assume w>=1, the singleton case being immediate.

**Exact arithmetic decomposition.** Fix any partition of V into w chains C_i (empty chains allowed). Set x_i(I)=|C_i intersect (I minus I0)|-|C_i intersect (I0 minus I)|. For every residue vector a in (Z/NZ)^w let L_a be the ideals with x_i(I)=a_i mod N for every i. Each nonempty L_a is a sublattice. If k>=1, for each a and any O in L there is a partition of V into k sets and an associated signed-count map F_a:L -> Z^k with the following properties:
- F_a(O)=0, F_a is coordinatewise monotone and contracting, and sum_j F_a(I)_j=r_O(I) for every I in L.
- On L_a it is an exact lattice and metric embedding (for the original Hasse metric, not the number of coarse covers). Its image lies in a single translate of N Z^k.
- If k=0 each L_a has at most one element, so |L|<=N^w.

In particular L is a union of at most N^w exact k-dimensional lattice-metric pieces. Unlike the earlier O(sqrt(R)) single-map approximation, these are exact but use different maps on different pieces. No general bounded-additive *single* map is asserted.

**Sharp uniform leading constants.** For k>=1 and every integer R>=0,
   
    |B(O,R)| <= (2^k/k!) N^(w-k) (R+kN/2)^k.                    (1)
    |{I>=O : d(O,I)<=R}| <= N^w binom(floor(R/N)+k,k).          (2)
    |{I>=O : d(O,I)=R}| <= N^(w-1) binom(floor(R/N)+k-1,k-1). (3)

The last two also hold downward. For k>=2 and any integer s, define

    v_k = binom(2k-2,k-1)/(2^(k-1)(k-1)!).

Then, uniformly over O and s,

    |{I in B(O,R): r_O(I)=s}| <= N^(w-k) v_k (R+(k-1)N)^(k-1). (4)

For k=1 every rank layer globally has cardinality at most N^(w-1), with no ball restriction. The leading coefficients of (1)--(4), namely N^(w-k) times respectively 2^k/k!, 1/k!, 1/(k-1)!, v_k, are all sharp among posets of the prescribed w,N,k. For (4) use v_1=1. These assertions are uniform even when k is not yet the stabilized rank. The sharp upper bound N^w for k=0 is attained.

## 2. Chain coordinates and the exact residue sublattice

A finite-width V admits a partition into w chains. For an infinite poset this follows from finite Dilworth by compactness, applied to the finite subposets (or countable diagonal compactness here). Indeed L is connected by finite monotone removal/addition paths, and its Hasse graph is locally finite, since each set of possible immediate additions or removals is an antichain in V. Hence L and V are countable. On each C_i the restrictions of two ideals are nested initial segments; their finite signed coordinate difference is exactly the signed cardinality difference. Thus
     
    d(I,J)=sum_i |x_i(I)-x_i(J)|,
    x_i(I intersect J)=min(x_i(I),x_i(J)),
    x_i(I union J)=max(x_i(I),x_i(J)).

Min and max preserve a common residue, giving the sublattice assertion.

Fix a nonempty residue class M=L_a. Call an element M-variable if its membership is nonconstant over M. Partition the M-variable elements into blocks of equal membership support S(B)={I in M : B subset I}. Every block is finite: choose a pair of members of M with opposite membership, whose symmetric difference must contain the entire block. Distinct blocks have distinct nonempty proper supports. Order the blocks by reverse support inclusion, B<=C iff S(C) subset S(B). If B,C are incomparable in this order, two M-members realize opposite membership of the blocks. Idealhood then implies that every element of B is incomparable in P to every element of C.

**Every block is an actual one-block difference of M-members.** Choose two M-members differing on B, and let H be their intersection and K their union. Both are in M, and Q=K minus H is a finite union of whole blocks. For every I in M, clamping to (I union H) intersect K leaves membership of all elements of Q unchanged, and gives an M-member in [H,K]. Consequently distinct block supports in Q remain distinct on M intersect [H,K], and their implication order is exactly the restriction of the global block order. For any block C in Q, intersect the members of M intersect [H,K] containing C. There are finitely many distinct members, and at least K contains C. The resulting ideal differs from H precisely by the blocks <=C in Q. Unions of these ideals realize every lower set of the finite block order on Q, including the empty lower set via H. In particular the principal lower set of B and that lower set with B deleted are both realized, giving a pair of M-members differing exactly by B.

The coordinates of that pair have equal residues in each original chain. Hence |B intersect C_i| is divisible by N for every i. A nonempty block therefore contains an N-element chain and has cardinality divisible by N. An antichain of k+1 such blocks would give k+1 mutually cross-incomparable N-element chains in V, contradicting m_N(V)=k. Thus the global block poset has width at most k.

If k=0 there are no M-variable elements, so M is a singleton. Otherwise apply Dilworth and compactness again to partition its blocks into k block-chains, allowing empty chains. Let A_j consist of the elements in the blocks of the j-th block-chain; assign all M-frozen elements of V to A_1. Define on all of L

    F_a(I)_j=|A_j intersect (I minus O)|-|A_j intersect (O minus I)|.

This is monotone, contracting in l1, rank-preserving and zero at O, by partitioning the finite changes. For I,J in M there is no contribution from frozen elements. In each block-chain, the included blocks of an M-member form an initial segment (by the implication order), and two such initial segments are nested. Consequently there is no cancellation between additions and deletions in the corresponding coordinate: its absolute difference is exactly the number of changed elements in that block-chain. Summing proves the exact isometry. The same nesting gives coordinatewise min/max for intersections and unions. Every coordinate difference is divisible by N because every changed block has weight divisible by N. This proves the exact arithmetic decomposition, including infinite L and blocks whose weights are unbounded.

## 3. Ball counts and directed counts

Fix O; use F_a with this common origin separately for each residue class. Every I in its intersection with B(O,R) maps injectively into the l1 ball of radius R about 0, on a translate of N Z^k. Place disjoint half-open axis-aligned cubes of side N centered at those image points. Their union has volume N^k times the point count and lies in the l1 ball of radius R+kN/2. The latter volume is 2^k(R+kN/2)^k/k!. Summing over at most N^w residue vectors gives (1).

For I>=O, F_a(I) is nonnegative and its coordinate sum equals d(O,I). Write its coordinates as t_j+N u_j, where the coset residue representatives t_j lie in {0,...,N-1}, and u_j>=0 are integers. The count with coordinate sum <=R is at most the number of nonnegative k-tuples summing to at most floor(R/N), namely binom(floor(R/N)+k,k). This gives (2). For exact directed radius R, the original w-chain coordinate sum is fixed modulo N, so there are at most N^(w-1) original residue vectors. In each image coset the u_j have one fixed nonnegative total <=floor(R/N), giving at most binom(floor(R/N)+k-1,k-1) points. This proves (3). For downward counts replace F_a by -F_a.

## 4. Rank slices and the central-section constant

For the rank slice r_O(I)=s, again only N^(w-1) original residue vectors are possible. Within each residue class the image points lie in the affine hyperplane H_s={z: sum z_i=s}, on a translate of N Z^k. When k=1 there is at most one image point in a given class, giving the global exact layer bound.

For k>=2, project H_s onto its first k-1 coordinates (the last is determined). Put disjoint cubes of side N around the projected lattice points. Lifting each cube to H_s changes the l1 distance by at most (k-1)N: the sum of absolute changes in the first k-1 coordinates is at most (k-1)N/2 and the last absolute change is no larger. Hence these cubes lie in the projection of H_s intersect B_l1(0,R+(k-1)N).

For an l1 ball of radius T, the projected (k-1)-dimensional volume of H_s's section is at most that of H_0's section: if A is the projected section at s, then -A is the projected section at -s; by convexity (A+(-A))/2 lies in the central projected section. Brunn--Minkowski in R^(k-1) gives vol((A+(-A))/2)>=vol(A), including the zero-volume cases. The central projected volume is v_k T^(k-1).

To calculate v_k, split H_0's unit l1 ball by sign patterns with p positive and q=k-p negative coordinates (p,q>=1). Their positive and negative sums both equal t<=1/2. Omit one negative coordinate in the projection; the different choices of omitted coordinate have determinant +/-1 relative to each other on H_0. Integrating the p-dimensional positive simplex layers and the (q-1)-dimensional negative simplex gives volume for that sign pattern

    integral_0^(1/2) t^(p-1)t^(q-1)/((p-1)!(q-1)!) dt
    = 2^(-(k-1))/((k-1)(p-1)!(q-1)!).

Summing binom(k,p) sign patterns and using Vandermonde's identity
    sum_{p=1}^{k-1} binom(k,p) binom(k-2,p-1)=binom(2k-2,k-1)
gives the stated v_k. Boundaries between sign patterns have measure zero. Dividing by N^(k-1) for the cubes in each class and summing the N^(w-1) classes proves (4).

## 5. Sharpness

Take V=P to be a disjoint union of k copies of the integer chain Z and w-k finite chains of length N-1; choose I0 with cut 0 in each infinite chain and no finite-chain elements. For N=1 interpret the zero-length chains as absent; if width exactly w and N=1 then necessarily k=w. For k=0 take just the w finite chains (N>=2 if w>=1). For k>=1 the finite-change lattice is

    Z^k x {0,...,N-1}^(w-k)

with l1 metric and coordinate sum rank. Each N-chain lies in one original chain, so m_N=k, and width is w. Fix the finite-coordinate vector u, with c=sum u_i. In the full ball the infinite-coordinate l1 radius is R-c, so the grid ball has leading term (2^k/k!) R^k, uniformly over the finitely many u. The directed ball analog is the nonnegative integer simplex of sum <=R-c; the exact directed sphere is its layer of sum R-c. Their leading terms are R^k/k! and R^(k-1)/(k-1)! respectively. Summing the N^(w-k) choices of u gives equality in the leading coefficients.

For the rank-zero slice in the full ball, require sum x_i=-c and ||x||_1<=R-c. Translation by (-c,0,...,0) identifies this slice between the central integer sections at radii R-2c and R. Central integer section counts have leading term v_k R^(k-1), by the same cube-volume comparison and nearest-integer rounding of the first k-1 projected coordinates (lifting costs at most k-1 in l1). This proves sharpness of (4), with exact N^(w-1) layer cardinality for k=1 once R is large enough. The k=0 finite product has N^w ideals.

## 6. Reproduction, scope and priority

The standard-library [exact diagnostic](../sims/residue_growth_agent13.py) enumerates ideals from chain coordinates, independently computes m_N by packing arbitrary N-element chains, groups equal membership supports, partitions their implication poset by matching, and checks divisibility, actual single-block differences, exact lattice/metric embeddings, contraction outside the class, and all displayed ball and layer bounds using exact integer/rational arithmetic. Local run: PASS 720 poset/modulus cases, 16,506 ideals, 5,131 residue classes, 5,920 blocks and 395,263 same-class ordered-pair checks. The analytic proofs use no computational premise.

Classical background: Dilworth's embedding theorem for finite distributive lattices (see W.T. Trotter, *A note on Dilworth's embedding theorem*, Proc. AMS 52 (1975), DOI 10.1090/S0002-9939-1975-0373988-0), and Brunn--Minkowski for convex sections. The exact uniform exponent and prior O(sqrt R) global-on-balls count maps are credited above. A.A. Ladjali, *Polynomial Growth of Coarse Intervals in Coarse Median Spaces*, Southampton PhD thesis (2025), Chapter 6, https://eprints.soton.ac.uk/500707/, uses coarse edge-maximal points and chain coordinates to prove polynomial growth for more general coarse intervals. Our arithmetic residue decomposition is a different argument for finite-width ideal lattices, with exact metrics on each piece and sharp leading constants. Scoped searches for coarse Dilworth/product-chain embeddings and this growth setting did not locate the residue argument or sharp constants; full external priority is not asserted. The general bounded-additive single-map question remains open. This new companion does not count as another resolved original problem.
