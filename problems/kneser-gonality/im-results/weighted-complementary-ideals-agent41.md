# Finite generalized Kneser thresholds via weighted complementary ideals

Agent 41, 30 November 2026. **Candidate mathematical theorem**, exact computational proof; independent review and current-version novelty pending. No new original-problem count. Extends Agent 11's [affine exterior-rank method](affine-rank-density-agent11.md), rather than repeating maximal-family enumeration. Agent 5 already proved t=2,k=6 independently.

## Theorem

Put m=k-t+1, t>=2, n>2k. Let G have the k-subsets of [n] as vertices, adjacent exactly when their intersection has size <t. Write N=binom(n,k), alpha=binom(n-t,m-1), n0=(t+1)m. For every (m,t) in {6,7,8,9,10} x {2,3}, the formula

    sn(G)=gon(G)=N-alpha

holds iff n>=n0. Both quantities are strictly smaller for 2k<n<n0. This proves the t=2,k=7..11 and t=3,k=8..12 slices over every n>2k. The following reduction is all-parameter; the weighted inequality itself is proved for the stated finite parameter ranges.

## 1. Exterior rank

Set D=2m+t-1=2k-t+1 and beta=binom(2m,m)/2. Assume n>=D. Take generic real vectors v_i in R^D, and a fixed subspace H of codimension t-1 defined by independent linear forms l_i. For a k-set A let p_A be the iterated interior contraction of its exterior product by these forms. It is a nonzero decomposable m-vector in W=Lambda^m H, spanning the exterior power of span(v_A) intersect H. The wedge pairing on W is nondegenerate, symmetric or alternating according to m.

For |A intersect C|>=t, the common span meets H nontrivially, so p_A wedge p_C=0. For |A intersect C|<=t-1 the wedge is a nonzero polynomial: choose R^D=H_1+H_2+L with H=H_1+H_2, dimensions m,m,t-1. Assign the shared indices distinct basis vectors of L, and complete each of A,C to span L+H_1,L+H_2 respectively (unshared indices may use the same L vectors). Avoid all finitely many vanishing polynomials, including the minors needed for maximal possible ranks of every family. The Gram matrix has zero diagonal and nonzero off-diagonals exactly on graph edges.

For an induced family F let b count its nonsingleton components and d be the dimension of the span of its isolate vectors. Each nonsingleton component contributes rank at least two by a nonsingular edge submatrix. If the pairing on S=span{p_A:A in F} has rank R and radical dimension e, then dim S=R+e, the radical is contained in S-perp, and e>=d. Thus

    b+d <= R/2+d <= beta.                                      (1)

Suppose every t-intersecting family I satisfies the rank-density inequality

    beta |I| <= alpha rank{p_A:A in I}.                          (2)

Then any family F with component sizes at most L=floor(alpha/beta) has |F|<=|I|+Lb<= (alpha/beta)(d+b)<=alpha, where I is its isolates. Hence the scramble of all connected (L+1)-vertex subsets has hitting number N-alpha, using Wilson's t-intersection theorem at n>=n0 and the independent t-star. Spectral cuts will bound its cut number.

## 2. Rank after shifting

An elementary ij-shift, i<j, moves A containing j but not i to A-j+i unless the latter is already present. It preserves t-intersection (a newly bad pair must have exactly one moved set, and the unchanged set's shifted counterpart was already present and forms an old bad pair). It does not increase generic exterior rank. For any target configuration substitute v_j(epsilon)=(1-epsilon)v_i+epsilon v_j. Contraction is multilinear. Sets containing both i,j scale by epsilon. Sets not containing j are unchanged. For sets containing j but not i retained because their counterpart is present, subtract the appropriately signed (1-epsilon) multiple of that counterpart and divide by epsilon. Moved sets converge to their shifted vectors up to sign. All resulting vectors lie in the original span at epsilon!=0; passing to the limit by vanishing minors proves rank monotonicity. Iteration terminates at a componentwise ideal J.

An anchored base is C=[t-1] union ((t-1)+B), B an m-subset of [2m]. All p_C form a basis of W: the first t-1 generic vectors project to a basis of R^D/H, and the H components of the remaining 2m vectors after subtracting their anchor projections are a basis of H. In fact rank(J) equals its anchored-base count. To prove the upper bound, express vectors of index>D using the first D generic vectors; multilinearity expands p_A for A in J into p_E with E<=A, E subset [D], discarding repeated-vector terms. Expand in the adjusted anchor/H basis. Each nonzero term selects m H-vectors whose indices lie in E outside the anchor and replaces the other t-1 indices by the anchor. Its index set C is componentwise <=E, hence in J. The lower bound is basis independence.

## 3. Complementary-ideal reduction

The componentwise order is equivalent to reverse comparison of prefix counts. For A with entries a_1<...<a_k, its greatest anchored base <=A is C(A)=[t-1] union ((t-1)+B(A)), where

    b_j(A)=min(a_(t-1+j)-(t-1),m+j), j=1,...,m.

The b_j are strictly increasing. Every anchored base below A satisfies both displayed upper bounds entrywise. For t-1<=l<=D, the prefix count of C(A) is

    c_A(l)=max(t-1,a(l),l-m), where a(l)=|A intersect [l]|.

This follows from the anchor and the clipping bounds.

**Prefix lemma.** The principal ideals below A,A' are cross-t-intersecting iff there is an l with a(l)+a'(l)>=l+t. Sufficiency is pigeonhole, inherited by lower sets. For necessity, suppose no such l. The ground set consisting of all points outside A plus the smallest t-1 points of A has prefix count l-a(l)+min(t-1,a(l))>=a'(l). Its k smallest points (there are at least k since n>=D) form A''<=A' meeting A in at most t-1 points. This includes A=A'. Such a witnessing l necessarily lies <=D-1.

Write B^c for the complement in [2m]. Two principal ideals fail to be cross-t-intersecting iff they contain complementary anchored bases. For the nontrivial direction assume no prefix witness. The anchored base C' with free set B(A)^c has prefix count l+t-1-c_A(l)=min(l,l+t-1-a(l),k)>=a'(l) for t-1<=l<=D; outside that interval the comparison is automatic. Thus C'<=A', while C(A)<=A. Their intersection is the anchor. The converse is immediate.

Consequently any shifted t-intersecting family J has an ideal P of anchored free bases with no pair B,B^c. Conversely every such ideal P gives a shifted t-intersecting saturation J(P)={A:B(A) in P}, by the complementary-base characterization. Its anchored bases are exactly P, its rank |P|, and every J is contained in its own saturation.

For B=(b_1<...<b_m), let z be the length of its terminal consecutive block at 2m (possibly zero). For admissible B, z<m: the rightmost m-set cannot occur in a complementary-free ideal. For A to map to B, its first m-z free entries are fixed, its t-1 smaller entries can be any such entries below b_1+t-1, and its clipped z free entries are any z-subset of [D-z+1,n]. Thus, putting h=n-D, the fiber cardinality is

    w_h(B)=binom(b_1+t-2,t-1) binom(h+z,z).

This proves the exact equivalence between (2) and the following inequality for all complementary-free ideals P:

    sum_(B in P) [beta w_h(B)-binom(h+2m-1,m-1)] <=0.          (3)

Here alpha=binom(h+2m-1,m-1). Bases with no strictly positive prefix excess 2|B intersect [l]|-l can be omitted: their complements are <=B, hence they cannot occur. The admissible universe is itself a downward ideal.

## 4. All-n exact certificate

At n0, h0=(t-1)(m-1). Put h=h0+j, j>=0. By Vandermonde's identity the left of (3) is a linear combination of binom(j,u), 0<=u<=m-1, with coefficients sum_(B in P) W_u(B), where

    W_u(B)=beta binom(b_1+t-2,t-1) binom(h0+z,z-u)
            -binom(h0+2m-1,m-1-u).

A binomial with negative lower entry is zero. It suffices to prove every coefficient nonpositive; this covers all n>=n0, not just finitely many.

For any allowed downward ideal U, relax the complementary-pair constraint. Give a source arc capacity W_u(B) for each positive weight, or a sink arc capacity -W_u(B) for each negative weight. Add arcs from each base to each immediate predecessor (swap a chosen entry left one across an unchosen entry) with capacity 1+total positive weight. A feasible flow saturating all source arcs proves every ideal has nonpositive total weight, by summing flow conservation over that ideal; no outgoing predecessor arc is possible. If max flow is smaller, the source-reachable vertices in the residual network form a positive-weight ideal. If it contains a complementary pair, branch on forbidding the first or the second base and all its successors. Every complementary-free ideal survives in at least one branch. If it contains no complementary pair, it is a counterexample to this coefficient inequality. Termination follows because a branch deletes at least one base. The branching heuristic (a zeta transform on the lattice of m by m Young-diagram ideals) affects only speed. Every terminal proof checks integer capacities, reverse residual consistency and conservation. A zero-positive-weight leaf is immediate.

The included C++17 replay verifies every coefficient for all ten pairs in the table. On m<=11,t<=20, beta<=binom(22,11)/2, number of bases<=binom(22,11), b_1+t-2<=29, h0+z<=200. The product of these bounds using binom(29,10) and binom(200,10), even multiplied by the maximum incident-edge count, is less than 2^127; alpha coefficients and intermediate binomial products are smaller. Thus signed 128-bit arithmetic is exact on the supported range. Compile with assertions (without -DNDEBUG). For example m=8,t=2 uses 11440 bases, and its coefficient trees have 7,3,3,3,1,1,1,1 nodes. For m=10 there are 167960 admissible bases. No floating-point optimizer or guessed certificate is used.

| m | t | k | n0 | first n with strict degree majority |
|---:|---:|---:|---:|---:|
|6|2|7|18|32|
|7|2|8|21|41|
|8|2|9|24|52|
|9|2|10|27|64|
|10|2|11|30|76|
|6|3|8|24|26|
|7|3|9|28|32|
|8|3|10|32|40|
|9|3|11|36|48|
|10|3|12|40|57|

## 5. Spectral cuts and strict threshold

The inclusion filtration U_j, generated by indicators of containing a j-subset, is invariant under the adjacency matrix. For fixed j-set T, the number of neighbors of A containing T depends on u=|A intersect T| and equals

    H_j(u)=sum_(s=u)^(t-1) binom(k-u,s-u) binom(n-k-j+u,k-j-s+u).

Expanding in binomial(u,i) gives the coefficient on U_j/U_(j-1),

    lambda_j=sum_(u=0)^j (-1)^(j-u) binom(j,u) H_j(u).

Thus d=lambda_0 and the largest nonprincipal eigenvalue is <=max_(j>=1) lambda_j (the latter upper bound suffices). Put g=d-max_(j>=1)lambda_j. By decomposing a shore indicator into its constant and orthogonal components, its edge cut is >=g s(1-s/N). Use connected q-vertex eggs where q=min(floor(alpha/beta)+1,floor(N/2)); for q>=2 the hitting bound applies. Every egg-separating cut has smaller shore s>=q. The exact integer test

    g q(N-q) >= N(N-alpha)

proves the cut bound. Alternatively the edge scramble suffices when 2d-2>=N-alpha and 3g(N-3)>=N(N-alpha), treating shore size two separately. The Python replay verifies every n from n0 up to the first strict degree-majority order; for all ten stated pairs the connected-egg spectral test alone passes. At strict degree majority, use the edge scramble: for 2<=s<=N/2, cut size >=s(d-s+1)>=N-1. Degree majority persists in n because the probability of intersection <t with a fixed k-set is nondecreasing upon adding a point outside it (couple a uniform subset of the larger ground set by replacing the new point if chosen with a random unused old point).

Wilson's t-intersection theorem gives independence number alpha at and above n0. The scramble lower bound on gonality and the vertex-cover upper bound then give equality for both. Below n0 the family of k-sets meeting a fixed (t+2)-set in at least t+1 points is t-intersecting, with size (t+2)binom(n-t-2,m-2)+binom(n-t-2,m-3). Subtracting the t-star size gives, by Pascal and adjacent-binomial ratio,

    binom(n-t-2,m-2) [ t-(n-k-1)/(m-1) ] > 0

when n<n0, because n0-k-1=t(m-1). The vertex-cover bound proves both strict inequalities for all 2k<n<n0.

## Replay and next steps

    g++ -O3 -std=c++17 problems/kneser-gonality/sims/weighted-ideal-agent41.cpp -o /tmp/weighted-ideal
    for m in 6 7 8 9 10; do
      for t in 2 3; do
        /tmp/weighted-ideal "$m" "$t" || exit 1
        python3 problems/kneser-gonality/sims/weighted-spectral-agent41.py "$m" "$t" || exit 1
      done
    done

Seek a uniform analytic proof of (3) and an all-parameter spectral-cut inequality. The new exact reduction avoids enumerating maximal shifted families. Independent scrutiny of anchor-rank equality, complement equivalence, and fiber weights is requested; the Ballinas et al. v3 text and novelty gate remains unchanged.
