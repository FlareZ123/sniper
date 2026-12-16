# Width-sensitive complete-cut certificate: exact extremizers for every n >= 149

Director, 2026-12-10. New **author-level analytic plus exact finite computation** extending Agent91's threshold n>=240 (pinned manuscript blob `fec1bc5406b57e2c3fd5202e06e9b29eae6a4077`). It is not a full resolution of Knor–Sedlar–Škrekovski–Zhang Problem 15: the bipartite orders 15..148 remain open, and independent mathematical review/priority are required. No extra original count.

## 1. Statement

For every n>=149 the unique connected n-vertex graph maximizing the number gpn of unordered shortest paths, including singleton paths, is the independent-layer path with all consecutive joins complete and no other edges:
- n=3k+6: (1,2,3^k,2,1), score (121*3^k+66k-9)/4;
- n=3k+10: (1,2,2,3^k,2,2,1), score (529*3^k+66k+31)/4;
- n=3k+8: (1,2,3^k,2,2,1), score (253*3^k+66k+11)/4.

The same unique maximizer holds in the connected bipartite class. For n>=240 this is Agent91's preceding theorem. The new interval is 149..239. The proof uses the sharp rooted-prefix stability theorem and its residue gaps from that manuscript, and reconstructs the complete-cut argument with weaker, asymmetric margins. Then an exact finite DP replaces its coarse spectral exponential estimate.

Write rho=3^(1/3). For a positive layer-size list a of budget m, put F(a)=1+sum of nonempty prefix products. Agent91's Section 1 gives
```
F(a) <= alpha_r rho^m - 1/2,  r=m mod 3,
alpha=(11/6,47/(18 rho),23/(6 rho^2)).
```
With H=9(2F+1) and C(m)=c_r*3^floor(m/3), c=(33,47,69), either H=C or H<=71C/72; positive equality lists of large budget have shape (3^k,2^h,1), h=1,2,3. Winning products of alpha factors are beta=(121/36,529/(108 rho),253/(36 rho^2)), with residue pairs (0,0),(2,2),(0,2); a losing product is at most 139/140 of the winning one. These are predecessor exact scalar results, not claimed novel here. For n in the claimed interval each displayed construction has score strictly greater than beta_r rho^n.

## 2. Stronger all-graph same-side bound

Since 36/25 < rho < 29/20 by cubing, all alpha_r < A=37/20. Thus F(a)<=A rho^m (also for the empty list). Reuse the disjoint-distance-region argument of [Agent29, Section 2](upper-bound-and-review-agent29.md). For a vertex v of degree d in an arbitrary N-vertex graph, a fixed first neighbor excludes the other neighbors from subsequent layers, and a fixed unordered pair of internal neighbors separates the two arms into disjoint regions whose budgets sum to at most N-1-d. Indeed a vertex x on the a-arm satisfies dist(a,x)+1=dist(v,x) and dist(b,x)=dist(v,x)+1; the two arm predicates are incompatible, and neither region contains another neighbor of v. Each arm is counted by a prefix-product bound even if edges are missing. Thus all geodesics containing v number at most

    1 + Q(d) rho^(N-1-d),
    Q(d)=A d + A^2 binom(d,2)=(1369 d^2+111 d)/800.

For d=0,...,7, Q(d)<=7*3^floor(d/3)*(36/25)^(d mod 3)<=7rho^d, by direct rational comparison. For d>=5, Q(d+3)<=3Q(d), since 800(3Q(d)-Q(d+3))=1369(2d^2-6d-9)+111(2d-3)>=0. Therefore the degree inequality holds at every d. Deletion of v preserves the geodesic property of each path avoiding v; hence summing the resulting recurrence gives

    gpn(G) <= N + 7(rho^N-1)/(rho-1).

For N>=16, N/rho^N<=1/16: at N=16 this follows from 256<243*(36/25), and the ratio decreases thereafter because rho>(N+1)/N. Also 7/(rho-1)+1/16<175/11+1/16<16. Consequently

    gpn(G) < 16 rho^N    (N>=16).                      (1)

This holds also for disconnected graphs, counting geodesics only within components.

## 3. Asymmetric complete cuts suffice

In a full BFS layering, let U,V be consecutive layers joined completely, with p vertices strictly before U and q strictly after V. Call this cut admissible if, after exchanging p,q if necessary, (p,q) dominates one of (20,20),(19,21),(18,25). In particular p,q>=18. Let X,Y be the two sides. A shortest path with endpoints in X cannot visit beyond V: such an excursion has a subpath from U to U of length at least four, replaceable by at most two edges through V. Thus it remains shortest in the induced X union V, with n-q vertices; similarly the Y-only paths are bounded by the induced Y union U with n-p vertices. Both induced orders are >=16, so (1) gives total same-side error

    E < 16 rho^n (rho^(-p)+rho^(-q)) < rho^n/42.

For the three minimal admissible margin pairs, use rho>=36/25 and rho^3=3 to bound the parenthetical expression including the factor 16 by, respectively, 1250/59049, 148/6561, 1396/59049; all are strictly less than 1/42. Since rho<29/20, each beta_r>10/3; hence E < (beta_r/140)rho^n.

The rest of the rigidity argument can now use Agent91's gaps without its original 22+22 margins. Here are the details. Add a virtual root to each side adjacent to its entire boundary layer. A crossing geodesic has exactly one cut crossing and shortest arms to the boundary sets: the distance is the sum of those two shortest arm lengths plus one, achieved since the cut is complete; extra crossings cannot attain it. The crossing count is exactly the product AB of the two rooted-arm counts. Let a,b be the full positive BFS size lists from the virtual roots, excluding the roots; budgets m,l with m+l=n. Then A<=F(a)-1, B<=F(b)-1. If either list is nonoptimal in H/C, or the residue pair is losing, AB<=(139/140)beta_r rho^n. Adding E contradicts the displayed layered lower bound. Thus both lists have optimum shape and winning residues. Both budgets >=19, so their boundary widths are 3 and all widths <=3. If an arm contains a missing edge of a consecutive join, at least P/9 of its nominal longest arms fail, where P is the product of its widths. For the optimum list (3^k,2^h,1), F<3P; therefore the lost proportion of F-1 exceeds 1/27 and again the product falls below the required 139/140 fraction. All successive joins are complete. Reversing the left list and adjoining the right gives precisely the listed layer patterns up to reversal. Intralayer edges cannot maximize: deleting them preserves every different-layer shortest path and gains D-1 per formerly adjacent same-layer pair (D is adjacent-layer mass, >=2); the only possible lost two-edge intralayer path is one in a size-three layer with two edges. Net gain is positive. This proves rigidity given an admissible complete cut.

## 4. Width-sensitive rooted DP forcing the cut

Assume a graph has no admissible complete cut in any BFS layering. Fix a root u and full BFS widths w_0=1,w_1,...,w_t. Let M_i be the zero-one transition from width a=w_i to b=w_(i+1). The number P_j of shortest paths from u ending in layer j is the sum of entries of M_0...M_(j-1), with P_0=1. Hence

    P_j <= sqrt(w_j) product ||M_i||_2
         = product [ b ||M_i||_2 / sqrt(a b) ].

The equality is telescoping because w_0=1. The factor is at most b for an arbitrary transition. If s=sum_(i'<=i)w_(i'), the margins of this transition are s-a,n-s-b. When they are admissible, M_i is incomplete by hypothesis. By entrywise domination (after row and column permutations), ||M_i||_2 <= ||J-E_11||_2. The latter squared norm is

    (ab-1 + sqrt((ab-1)^2-4(a-1)(b-1)))/2.

For a,b>=2 this follows from its rank at most two, trace of MM^T equal to ab-1, and product of its two nonzero eigenvalues equal to (a-1)(b-1) by the sum of squared 2x2 minors. When a or b is 1 the same expression reduces to ab-1, including the zero 1x1 case. This is sharper than the predecessor's single exponential rate.

Use integer scale S=10^6. Let z=ab-1, Delta=z^2-4(a-1)(b-1), and choose

    U=ceil(sqrt(Delta*S^2)),
    V=ceil(b*S*(z*S+U)/(2a)),
    W(a,b)=ceil(sqrt(V)).

Then W/S >= b ||J-E_11||_2/sqrt(ab). Every ceiling is exact integer arithmetic. Define D_n(s,a) by backwards recursion over all possible current sizes a<=s and s<=n:

    D_n(n,a)=1,
    D_n(s,a)=1+max_(1<=b<=n-s) {
        ceil(W(a,b)D_n(s+b,b)/S)   if (s-a,n-s-b) admissible;
        b D_n(s+b,b)              otherwise.
    }

For any fixed continuation of a BFS width list, its normalized suffix sum of upper-bounding transition products (including the empty product) is at most D_n(s,a), by backwards induction. This maximizes over *all* positive next widths, even those not graph-realizable, so no graph cases are omitted. At the root, R(u)=sum_j P_j<=D_n(1,1). Summing over vertices gives

    2 gpn(G)-n = sum_u R(u) <= n D_n(1,1).

The [exact C++ verifier](../sims/geodesic-cut-dp-director.cpp) proves by exhaustive finite DP that

    n D_n(1,1) < 2 L_n - n    for every integer 149<=n<=239,

where L_n is the score of the displayed layered graph, calculated independently by summing all contiguous interval products (including singletons), plus sum over adjacent widths a,b of ab(a+b-2)/2 for same-layer pairs. Thus a maximizer cannot lack an admissible complete cut. Section 3 completes the theorem on the new finite interval; Agent91 covers n>=240.

## 5. Reproduction and limitations

Run `g++ -O3 -std=c++17 geodesic-cut-dp-director.cpp -o /tmp/cut && /tmp/cut` with Boost.Multiprecision headers. The local execution returned:

    PASS 91 orders 149..239, scale=1000000, worst n=149, ratio=3362565807804410999017427/3363485016408124165906463

All DP scores and final comparisons use arbitrary-precision integers. Square-root and ceiling precomputation uses exact 128-bit integer operations on widths summing to at most 239 (z<14300, Delta*S^2<2.1e20, b*S*(z*S+U)<7e18, square-root search bounds below 2^35). No floating-point test enters the certificate. The small rational inequalities in Sections 2–3 were separately evaluated exactly. The strongest existing prefix-stability Lean certificate remains a dependency, and the new DP is not claimed kernel-formalized. The finite interval 15..148 is still unresolved. An independent reviewer should reconstruct the recurrence, its completeness and the margin/rigidity bridge, and replay the integer computation. Separate novelty/priority review remains required.
