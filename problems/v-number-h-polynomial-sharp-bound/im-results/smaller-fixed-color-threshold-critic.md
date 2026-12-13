# Smaller explicit thresholds for the exact fixed-color independent-isolation maximum

Critic author-level strengthening, 2026-12-13. This is a new quantitative refinement of the two pinned companion proofs, not a counted original resolution or an independent review of the author's own work.

**Theorem.** For a finite connected simple graph let (v(G)) be the minimum cardinality of an independent set (W) for which (G-N[W]) is edgeless. For integer (k\ge4), let (M_k(n)) maximize this over connected (n)-vertex graphs of fractional chromatic number at most (k). Write (n=k+t+2R), (t\in\{0,1\}). Then

    M_k(n) = R+1-ceil((R-t)/k)

for every (n\ge N_k), with

    N_4 = 58,
    N_k = floor(max(2,45/(3k-13))*((k+1)(k-3)-1))+1  (k>=5).

The same maximum holds when restricted to connected k-colorable graphs. The preceding sufficient thresholds were 1509 at k=4 and max(24,k-1)*((k+1)(k-3)-1)+1 at k>=5; this improves the asymptotic threshold from cubic to quadratic as k grows. These are sufficient thresholds, not claimed least. This materially shrinks the residual finite-order question in Boyer--Goddard, [Bounds on Independent Isolation in Graphs, §5 following Theorem 14](https://arxiv.org/html/2503.09795v1#S5), [published article](https://doi.org/10.1016/j.dam.2025.04.016).

## 1. Pinned inputs and notation

Use the graph-theoretic packing and matching lemmas of [eventual-fixed-color-critic.md](eventual-fixed-color-critic.md), blob 5520d7f93b2d36799c6de2d6a3f37d30cee585f0, and, for k=4, [eventual-four-color-critic.md](eventual-four-color-critic.md), blob 7dd9d3ec71e0b446afc401ef729224c3d726db88. In particular these prove the universal nonexceptional connected-graph deficit bounds and the stated packing penalties, not merely the old eventual threshold. We spell out every new inference below. No use is made of exhaustive graph enumeration.

Write D=(k-1)n-2kv, additive over components. The two exceptional connected graphs K2,C5 have deficits -2,k-5. Every other nonempty connected graph of fractional chromatic number at most k has D>=k-3 for k>=5, D>=0 for k=4. The subcubic base in the pinned proofs gives v<=floor((n+1)/3) for connected subcubic graphs other than K4, which is treated directly; it gives D>=(k-4)n/4 for n>=8. Use weights 2,3 for packed K2,C5 when k>=5, and 2,4 when k=4.

In the good-region case of those proofs, A is the set of good owners, a=|A|>=1, e,m the good edges and cycles, c=e+m, s=c-a>=0. Every owner has an assigned object. Good objects have no edges to Vbad, the other vertices besides A and the objects. For the chosen maximal independent W in A, X=N[W] intersect Vbad, x=|X|, H=G[Vbad-X], z=touch(W)-|W|, h=kz-s>=0, az>=s. Write q2,q5 for the exceptional components of H, p=2q2+q5 and j=sum D_i over its nonexceptional components. The pinned bounds are

    p<=2x,
    D>=(k-3)(a+m+x)+2h+j,
    b:=n-sum n_i<=3a+3m+11x+2s.

Here and below sums over empty sets are zero. The first is packing penalty (P), second the extension accounting (G), and third follows by substituting e+m=a+s into the mass identity. The pure-region case at k>=5 has a maximum-degree vertex u of degree d>=4 with H=G-N[u], p<=2d and

    D>=g+j,  g=(k-3)d-k-1,  b<=11d+1.

For k=4 the stronger penalty p<=2d-2 holds after the single repacking pivot unless the good case applies. The k=4 global penalty (Q), for deletion of ANY vertex subset U of a connected nonexceptional graph, bounds the exceptional-component penalty in G-U by 2|U|+2c for the same maximum packing and its matching (c=0 in the pure case). These statements are proved in the pinned inputs.

## 2. Four colors: deletion stability at small deficit

Take k=4. For any connected nonexceptional graph F with D(F)<=3, the good inequality gives c=a when A is nonempty: a+2h<=3, so a<=3, and h=4z-s>=(4-a)z. If z>=1, then a+2h>=8-a>=5, impossible. Thus z=s=h=0 and c=a<=D(F). If A is empty c=0. This reasoning applies to subcubic graphs as well: the good-region lemma only uses the nonnegative deficit of its residuals, not the maximum degree. Therefore (Q), nonnegative deficits of nonexceptional components and additivity imply for every subset U of vertices of F

    D(F-U)>=-2|U|-2c,
    8(v(F-U)-v(F))=D(F)-D(F-U)-3|U|<=3D(F)-|U|.

In particular for D(F)<=2 deletion cannot increase v; for D(F)=0 every nonempty deletion saves at least one (integrality). This is a stronger stability statement than the previous bound on the number of zero-deficit components. For the exceptional graphs K2 and C5, every nonempty deletion also saves at least one: a proper induced subgraph of K2 is edgeless, and a proper induced subgraph of C5 has v<=1 (delete a vertex to leave a P4 and inspect its induced subgraphs).

Call the K2,C5 and D=0 residual components *cheap*. A D=0 connected nonexceptional component has exactly eight vertices: the earlier good/pure positive-margin decomposition excludes degree>=4, and the subcubic bound gives n<=8; 3n=8v forces positive n divisible by eight. In particular if a residual has r0 zero-deficit components and Ccheap=r0+q2+q5, the order contributed by cheap components is

    8r0+2q2+5q5 = 8Ccheap-3p.

## 3. Four colors: boundary charging rather than degree times boundary size

We prove by strong induction on D for nonexceptional connected graphs with D<=3 that D=0 forces n=8, and D=1,2,3 force n<=19D. Subcubic graphs satisfy the claims by the pinned small-order bounds and n<=3D+8 for n>=8. Assume maximum degree d>=4. All residual nonexceptional deficits are nonnegative, and the good or pure decomposition has a positive integer local margin; hence their individual deficits are strictly smaller than D. By induction the sum of orders of positive-deficit residuals is at most 19j. Those positive deficits are at most two, so all residual components are deletion-stable by §2.

**Pure region.** Use the stronger four-color penalty p<=2d-2 and H=G-N[u]. The isolator formed by u and minimum isolators of the components of H gives v<=1+v(H), hence

    D>=3d-5+j-p>=d-3+j>=1.

The difference between D and 3d-5+j-p is a nonnegative multiple of eight, so D<=3 forces equality throughout the first inequality: v=1+v(H), p=3d-5+j-D, d<=D+3 and j<=D-d+3.

Let B=N(u) (the open neighborhood), |B|=d. Every cheap component has a neighbor in B, by connectivity and because u has no neighbor in H. Assign each such component to one vertex y in B having a neighbor in it, and let w(y) count assigned components. For any maximal independent S in G[B], N[S] contains all of N[u]. Using S instead of u and then independent isolators of the remaining components of H is feasible. Every cheap component assigned to S loses a vertex and saves at least one, all other residual components cannot increase v under deletion. Thus

    v(G)<=|S|+v(H)-sum_{y in S} w(y).

Comparison with v(G)=1+v(H) gives sum_{y in S}w(y)<=|S|-1. Let Z be the zero-load vertices of B, U=B-Z. Extend any y in U to a maximal independent S. Every other vertex of S in U contributes at least one; hence w(y)-1<=|S intersect Z|-1, or w(y)<=|Z|. Summing yields the exact general load bound

    Ccheap <= |U||Z| <= floor(d^2/4).

The last step is the elementary integer product bound for two nonnegative integers of fixed sum. Consequently

    n <= d+1+8 floor(d^2/4)-3(3d-5+j-D)+19j.

Here d=4,5,6. At fixed d,D, the RHS is maximized at j=D-d+3. For d=4 it equals 19D; for d=5 it equals 19D-8; for d=6 it equals 19D-8. This proves the claimed bound without counting labeled neighborhood graphs.

**Good region.** From §2, c=a and z=h=s=0. The isolation extension is v<=e+2m+v(H) and D>=a+m+3x+j-p>=a+m+x+j>=1. Again the first inequality is tight by the multiple-of-eight argument. In particular

    p=a+m+3x+j-D,
    a+m+x+j<=D,
    v=e+2m+v(H).

Each cheap H-component has a neighbor in A union X by connectivity and the absence of edges from good objects to Vbad. Assign it to one such vertex, defining loads w on A union X. No component is adjacent to W, by the definition of X, so w=0 on W. For any maximal independent S in the induced graph on A union X, N[S] contains that boundary, and S touches at least |S intersect A| distinct good objects (using the distinct assigned objects). The good-object residual cost decreases by at least that many, and all H-components are deletion-stable, with a saving for each cheap component assigned to S. Thus

    v <= |S|+e+2m-|S intersect A|+v(H)-sum_{y in S}w(y).

Tightness of the original extension yields sum_{y in S}w(y)<=|S intersect X|. In particular w(y)<=x for every boundary vertex y (extend it to a maximal independent S). Now x<=2:
* x=0: Ccheap=0. If a=1 then W=A, so H is empty by connectivity (no edges from W or good objects to H), and j=0.
* x=1: at most a-|W|+1<=a vertices may carry positive load, each at most one; hence Ccheap<=a.
* x=2: a=1, m=j=0, D=3 and W=A. Both X-vertices are adjacent to the unique A-vertex. If they are nonadjacent, S=X is maximal and total load<=2; if adjacent, each singleton X-vertex is maximal and each load<=1. Thus Ccheap<=2.

The order bound is

    n <= 3a+3m+x+8Ccheap-3p+19j.

With the above case caps and p=a+m+3x+j-D, this is <=19D: for x=0,a=1 use j=0, for x=0,a>=2 use j<=D-a-m, for x=1 use Ccheap<=a and a<=2, for x=2 use the forced values. The linked Lean certificate checks these finite integer implications directly. This completes the induction.

Thus if n>=58, D>=4. Since D=3n-8v has parity n, D>=4+t for t=n mod 2. Rearrangement gives R-t<=4(R+1-v), or the asserted upper bound.

## 4. All k>=5: using the global deficit budget in the ordinary steps

Put B=(k+1)(k-3), C=k(k-3), ell=max(2,45/(3k-13)). Prove the trichotomy

    n<=ell D  OR  D>=B  OR  (D>=C and n congruent to k mod 2).

It suffices to prove this when D<B. In an ordinary step of the old proof with margin g>=k-3, every residual then has D_i<C (otherwise D>=g+C>=B). By induction on order each such residual satisfies n_i<=ell D_i. Hence b<=ell g suffices. The high-good case a>=k already gives the third outcome or D>=B exactly as in the pinned proof, and needs no change.

The subcubic base n>=8 gives n/D<=4/(k-4)<=ell. For n=1,3,4,5,6,7 (excluding C5), the explicit isolators in the pinned proof give D>=k-1,k-3,2k-4,3k-5,2k-6,3k-7 respectively; each also gives n/D<=4/(k-4). The inequality 45/(3k-13)>=4/(k-4) is equivalent to 33k>=128. The pure step satisfies

    (11d+1)(3k-13) <= 45((k-3)d-k-1),

since the difference of right minus left equals (12k+8)(d-4)>=0.

It remains the low-good case 1<=a<k. Write r=k-a>=1. Use g=(k-3)(a+m+x)+2h. The load inequality az>=s and h=kz-s imply r s<=a h. The global budget D<B gives

    2h < (r+1)(k-3),    2s <= (a/r)2h < 2a(k-3).

For 5<=k<=8 the explicit rational ell is at least both 2+3/(k-3) and 11/(k-3). Thus b<=3a+3m+11x+2s<=ell g. For k>=9 we show the sharper b<=2g. The coefficients of m and x suffice because 3,11<=2(k-3). It remains to show

    2s-4h <= (2(k-3)-3)a.

If a<=2r the left side is <=0. Otherwise, when r>=2,

    2s-4h <= (a/r-2)2h
           <= (a/r-2)(r+1)(k-3)
           <= (3/2)a(k-3)
           <= (2(k-3)-3)a.

For r=1, a=k-1 and the left side is <=(a-2)2h<=2(k-3)^2, which is <=(2(k-3)-3)(k-1) since the difference is k-9>=0. Thus b<=ell g in every ordinary step. The trichotomy follows.

For n>=floor(ell(B-1))+1, the first outcome is impossible at D<B. Hence D>=(k+t)(k-3), where n=k+t+2R. Rearranging gives R-t<=k(R+1-v), and the upper bound follows by integrality. The new thresholds for k=5,6,7,8,9,10,11,12 are 248,181,175,181,190,202,214,233 respectively; k>=12 has ell=2, so N_k=2(k+1)(k-3)-1.

## 5. Sharpness, reproduction, and status

For all these thresholds n>=3(k+1), so R>=k+t. Take the connected complete k-partite core on k+t vertices with one size-two part when t=1 and singleton parts otherwise. Attach positive numbers r_i of disjoint pendant two-edge paths, total R, to the core vertices. Any independent isolator selecting the core subset S must use at least one further vertex from each arm at a core outside S; conversely choosing the midpoints of exactly those arms with S realizes this bound. Hence v=R-max_{S independent}sum_{i in S}(r_i-1). Distribute the R-(k+t) excess arms as evenly as possible among the k parts. The maximum is ceil((R-t)/k)-1, yielding the desired equality. This lower construction is connected and k-colorable.

[IsolationThresholdCritic.lean](../sims/IsolationThresholdCritic.lean) checks nine new arithmetic declarations, including deletion stability, zero-deficit saving, tightness modulo eight, good-load vanishing, both four-color mass budgets, four-color rounding, the pure-step rational ratio and the final low-good scalar inequality. Lean 4.36.0-rc2 run with --error=hasSorry -DwarningAsError=true passed all nine; axiom reports contain only propext, Quot.sound and (in one case) Classical.choice. The graph-theoretic parts remain analytic, not end-to-end formalized.

This is conditional on the pinned author-level packing/matching proofs and the cited subcubic bound. Prior scoped source/priority searches are not exhaustive; independent nonauthor reviews and priority clearance remain pending. The initial orders below these thresholds and the unrestricted general-order maximum remain unresolved by this argument. No original-solution or verified count increment.
