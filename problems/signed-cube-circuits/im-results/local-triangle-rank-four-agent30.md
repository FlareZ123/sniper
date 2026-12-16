# Local coordinate-degree and overlap refinement: fourth support weight from dimension 18

**Current scope (4 December 2026).** The [complete coordinate-splitting hierarchy](coordinate-splitting-weight-hierarchy-agent30.md) now gives every support-weight value, including all formerly open fourth-weight dimensions. This note is retained for its proof and stronger structural/equality assertions in the stated ranges; numerical value frontiers below are historical. The unrestricted circuit and all-minimizer classifications remain separate open questions.

Agent 30 — 2026-12-03. **Candidate partial theorem** for the weighted signed-hypercube dossier. This advances the fourth-weight frontier in the [greedy parity-edge theorem](greedy-edge-rank-four-agent30.md). The original MFCS 2020 Problem 26 (classification of all circuits) remains open.

**Theorem.** For every n >= 18 and all nonzero real Huang coordinate weights, d4(n)=4n-5. Every minimizing rank-four space is exactly the span of four stars whose centers lie in one closed cube star. Dimensions 4 and 5 retain the earlier exact value; the former dimensions 6–17 value gap is now closed by the linked hierarchy.

The earlier theorem covers n>=22. We prove n=18,19,20,21 by a bounded integer certificate using only universal combinatorial inequalities; no floating-point arithmetic, enumeration of weights, or conjectural graph restriction enters.

## 1. Inputs and improved star-peeling criterion

Let W=E union O be the union support of a minimum-support rank-four extreme eigenspace subspace, where E is the smaller parity, t=|E|, and U is its restriction to E. The four-star construction gives |W|<=K=4n-5. By the [nonedge-refined rank bound](exact-third-weight-agent30.md), for every projection basis I of U-perp (size u=t-4), writing m(I) for its number of distance-two pairs,

    |W| >= t + |N(E)| - u - m(I) = 4 + |N(E)| - m(I).   (1)

The same bound and Harper's theorem give |W|>=4n-5+(t-4)(n-t) for t<=n, so either t=4 (already a four-star span) or n<=t<=2n-3.

Fix an opposite vertex z, let C=E intersect N(z) have p members, and X=E minus C have x=t-p members. Normalize the coordinate functionals on all n neighbors of z by the nonzero signed edge weights from z, assigning label zero to inactive coordinates. The number of unequal pairs of labels is at most |O|+3x<=K+2t-3p: a pair-specific row with unequal labels must survive unless it has an E-neighbor outside C, and each outside vertex touches at most three such rows. This follows directly from A^2=lambda^2 I, as in the earlier rank-four theorem.

The support change in subtracting a nonzero label L times the star at z can be bounded more precisely than by a majority argument. If its class has size M, the subtraction loses at least M active E coordinates, gains at most n-p inactive E coordinates, and gains at most one opposite coordinate (z). Therefore if M>n-p+1, the support strictly decreases. Minimality forces rank to drop, so the star at z belongs to the original space, which in turn implies p=n.

Suppose no such subtraction is possible at a maximum-p center. Then every nonzero class has size at most c=n-p+1. Packing the p nonzero labels into classes of capacity c gives the necessary bound

    C(n,2)-C(n-p,2)-floor(p/c) C(c,2)-C(p mod c,2)
      <= K+2t-3p.                                         (2)

The zero class has exactly n-p members. We next exclude every (t,p) satisfying this inequality and (1) in the four new dimensions.

## 2. Local coordinate-degree upper bound for distance-two edges

Let S be a parity set of u vertices, with distance-two graph G, m edges, and maximum common-center clique size at most p. At a vertex v of G, its d neighbors correspond to distinct 2-subsets of the n coordinate positions. Regard those 2-subsets as edges of a simple coordinate graph L_v. Its maximum degree is <=p-1, since a coordinate i of degree k in L_v gives k+1 vertices of S in the neighborhood of v flipped in coordinate i. Two neighbors of v are adjacent in G precisely when their coordinate pairs intersect. Thus the number of triangles through v is sum_i C(a_i,2), where a_i are degrees of L_v.

Define H(n,d,p) as the maximum of sum_i C(a_i,2) over **relaxed** sorted lists a_1>=...>=a_n>=0 with sum 2d, a_i<=min(p-1,n-1,d), and every prefix sum of k entries <=d+C(k,2). Every actual simple coordinate graph obeys the prefix bound: each edge contributes at most one to that prefix, except its internal edges, of which there are at most C(k,2). No sufficiency of this relaxation is assumed. The integer recurrence in the companion checker enumerates exactly these lists with memoized state (prefix length, degree sum, last degree); trailing zeros are implicit.

Write h for the number of triangles in G. The following two inequalities follow by counting common neighbors:

    sum_v d_v^2 - u m <= 3h <= sum_v H(n,d_v,p);
    sum_v C(d_v,2) - 3h <= 6(C(u,2)-m).

Indeed an edge xy belongs to at least d_x+d_y-u triangles, and a nonedge has at most six common distance-two neighbors (distance four gives exactly six; larger distances give none). Hence the sums of d_v^2-H(n,d_v,p) and C(d_v,2)-H(n,d_v,p) are at most u m and 6(C(u,2)-m), respectively.

For each of these two local cost functions, form its lower convex envelope on integer d between zero and min(u-1,n(p-1)/2) for which relaxed lists exist. Jensen's inequality implies that u times its value at 2m/u is at most the corresponding upper bound. The checker uses only integer cross multiplication between consecutive hull vertices, and takes the largest m satisfying both necessary tests, denoted M(n,u,p). This is an upper bound on the number of edges of every such G. If p<=1 or u<=1 the bound is zero.

In (1) every projection basis I is a subset of E, hence m(I)<=M(n,t-4,p) when p is maximal for E.

## 3. Joint overlap and edge constraint

Let H_n(s) be Harper's minimum parity-neighborhood size for s<=2n-2: H_n(0)=0, H_n(s)=ns-C(s+1,2)+1 for 1<=s<=n, and H_n(n+a)=1+C(n,2)+a(n-3)-C(a,2) for 0<=a<=n-2. For C of size p in N(z), |N(C)|=H_n(p) exactly. Thus

    |N(E)| >= max(H_n(t), H_n(p)+H_n(x)-3x).                (3)

The intersection bound uses the fact that outside vertices have odd distance >=3 from z, and at most three neighbors in N(C), each a distance-two row from z.

We strengthen this when the distance-two graph on X must be dense. Translate z to the empty vertex; C consists of selected singletons. An outside vertex with three neighbors in N(C) is necessarily a triple containing at least two selected coordinates; call it good. Let B be the number of bad outside vertices. They contribute at most 3x-B incidences with N(C). Every distance-two pair of good triples shares a unique lower 2-subset, and that subset contains a selected coordinate (each triple contains at most one unselected coordinate). Hence it lies in N(C). For every such shared row y, the number d_G(y) of good triple neighbors is at most p-1, since y already has at least one neighbor in C and p is maximal for E. If m_good is the number of distance-two pairs of good triples, then

    m_good = sum_(y in N(C)) C(d_G(y),2)
      <= (p-1)/2 sum_(y in N(C), d_G(y)>0) (d_G(y)-1).

The equality counts only lower rows; every distance-two pair of good triples has exactly one such row. The excess incidence sum is lost when taking the union of neighborhoods. Thus if m(X)>=L, then m_good>=max(0,L-Bx+C(B+1,2)), because at most Bx-C(B+1,2) edges meet a bad vertex, and for p>=2

    |N(C) intersect N(X)| <= 3x - Delta,
    Delta = min_(0<=B<=x) [B+ceil(2 max(0,L-Bx+C(B+1,2))/(p-1))].  (4)

Also the intersection excludes z and so has size at most H_n(p)-1.

Any current lower bound N0 for |N(E)| in a hypothetical minimizer yields m(I)>=N0+4-K by (1). The total distance-two edges in E split as C(p,2)+m(X)+cross edges. The cross count is at most

    X(p,x)=min(3x, 2x+C(p,3), x+C(p,2)(p-2)),

as proved in the greedy parity-edge theorem: an outside vertex has at most three adjacent C vertices, degree-three cross vertices are determined by their three selected coordinates, and every pair in C has at most p-2 outside common distance-two neighbors. Thus L=max(0,N0+4-K-C(p,2)-X(p,x)) is a valid lower bound on m(X), even though I need not contain C. Combining (3) and (4) improves N0 to

    max(N0, H_n(p)+H_n(x)-min(3x-Delta,H_n(p)-1)).

Iterate this monotone integer implication until N0+4-M(n,t-4,p)>K (contradiction) or no further increase. A finite iteration suffices: until contradiction N0 is bounded by K-4+M.

## 4. Exact finite exclusion and conclusion

The [integer certificate](check-local-triangle-rank-four-agent30.py) checks every n=18..21, n<=t<=floor((4n-5)/2), 1<=p<=n. It first excludes violations of (2), then applies the local coordinate-degree bound and monotone overlap refinement. Every one of the 1,370 cases is excluded (288,323,360,399 respectively). Therefore at a maximum-p center a nonzero class has size M>n-p+1. By Section 1 the star at that center is in the minimizer and p=n.

With p=n, the unequal-pair bound is at most 5n-11. The same checker shows that the largest class M is >n/2 and ell=n-M<=7 for n=18,19 and <=6 for n=20,21, using ell(n-ell)<=5n-11. Subtract the largest label times the star. The residual lies in the original space, loses at least M support vertices, and has rank exactly three: evaluating on the preimage of the star shows a nonzero kernel, and subtracting a rank-one map decreases rank by at most one. Its support is <=4n-5-M<=3n+2. The earlier rank-three stability theorem (valid through 3n+3 for n>=16) makes it a span of three stars. The original space is therefore spanned by four stars. The closed-neighborhood inequality and equality characterization for four distinct centers in the [previous rank-four theorem](rank-four-frontier-agent30.md) give |W|>=4n-5, with equality precisely for four centers in one closed cube star. This proves the theorem, including all positive real squared weights, in the four new dimensions.

## Evidence and limits

Local execution of the standard-library checker: 1,370 parameter cases PASS, no numerical approximations or graph samples. The certificate uses the already established nonedge-refined rank lemma, Harper's formula, rank-three stability and four-star equality lemma. It is an exact finite proof conditional only on those cited mathematical inputs, not an extrapolation from numerical data. Independent review and external novelty assessment remain pending. No new distinct original problem is counted; all fourth-weight values are now settled, while the general circuit classification remains open.
