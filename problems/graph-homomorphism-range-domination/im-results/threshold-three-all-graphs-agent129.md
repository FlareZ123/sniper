# All connected bipartite graphs at threshold three (A129)

**Author-level all-order partial theorem for the strong Benjamini–Häggström–Mossel conjecture.** This removes the cyclic-class restriction of A129's first manuscript and recovers A36's all-tree result by a self-contained alternative induction. Independent review and scoped external priority assessment are pending. It is not a solution of all thresholds.

## 1. Statement and normalization

For every finite nonempty connected simple bipartite graph G on n vertices, uniformly choose an integer graph homomorphism f with one vertex pinned at zero and absolute height difference one on each edge. Write R=max f-min f. Then

    Pr_G(R>=4) <= Pr_(P_n)(R>=4).

Equivalently C_3(G)/N(G)>=C_3(P_n)/2^(n-1), where N counts pinned maps and C_3 counts those with range at most 3. In particular this proves the strong conjecture at every threshold up to and including 4 (thresholds <=3 also follow from elementary known counts; see A78).

We prove a stronger inductive statement on arbitrary finite bipartite graphs with a specified proper bipartition A,B, including disconnected graphs and isolated vertices. Let p=|A|, q=|B|, n=p+q. Define

    W(G)=2 I(G)-2^p-2^q,
    r(G)=product over connected components J of N(J)/2^(|V(J)|-1),

where I counts independent sets including empty, and empty product is 1. Thus W is the weighted sum of independent sets with weight equal to the number of colors present. For connected G, W=C_3(G): translation classes of homomorphisms are pinned maps, and a class of range s contributes max(k+1-s,0) to homomorphisms into [0,k]. Subtract counts for k=3 and k=2. For [0,3], fix one of two parity orientations and mark vertices at height 0 or 3. Exactly the edge pair (0,3) is forbidden among the four even-odd label choices, giving I(G) for each orientation. For [0,2], the odd color is constantly 1, the even color chooses 0 or 2 freely, giving 2^p+2^q. The singleton also satisfies the formula.

Let c_0=0 and for n>=1 set

    c_n = C_3(P_n) = 2 F_(n+2) - S(n),
    S(n)=2^floor(n/2)+2^ceil(n/2),

where F_0=0,F_1=1,F_(j+2)=F_(j+1)+F_j. This uses the independent-set recurrence for a path. We prove

    W(G) >= c_n r(G).                                      (T)

For n>=2, let delta_n=2^(floor(n/2)-1). Directly from S(n) and the Fibonacci recurrence,

    c_n=c_(n-1)+c_(n-2)+delta_n,       c_0=0,c_1=1;
    delta_n+delta_(n-1)=S(n-3)        (n>=3).
    c_(n+1)<=2c_n                    (n>=1);
    c_(n+2)>=2c_n                    (n>=0).

The upper bound follows by restricting a path map to its first n vertices (at most two extensions); the lower bound follows from the recurrence and monotonicity of c. Also c_n<=2^(n-1) for n>=1. Among nonnegative integer a,b of given sum, 2^a+2^b is minimized when their difference is at most one, by moving one unit from larger to smaller if difference >=2.

**Normalization facts.** Choose any spanning forest and assign independent uniform signs to its edges. The probability all remaining graph edges are valid is r(G), since each forest component may be pinned separately. Thus 0<r(G)<=1, r=1 for forests, and r(G)<=r(H) for every subgraph H: extend a spanning forest of H to one of G, and all G edge constraints imply those of H. Adding an edge between components does not change r (one free sign between components). In particular deleting leaves does not change r. For a graph containing a cycle of length 2m>=4, r(G)<=r(C_(2m))=binom(2m,m)/2^(2m-1)<=3/4. The central binomial probability decreases at successive even lengths, since m_(2m+2)/m_(2m)=(2m+1)/(2m+2).

## 2. A noncut-vertex lemma

Let G be connected, v a noncut vertex in a color class of size a>=2, with opposite class size b, degree d>=2. Let H=G-v (connected), K=G-N[v], and Q be H with all d neighbors of v identified to a single vertex w (duplicate edges suppressed). Q is connected bipartite on n-d vertices and has color sizes a-1,b-d+1. Since Q has >=2 vertices, w has a neighbor z.

Pinned maps on H having all d neighbor heights equal are exactly pinned maps on Q. Every map on H extends to at most one height at v, except when all neighbors have equal height, in which case there are two. Hence

    N(G)<=N(H)+N(Q),     N(Q)<=N(H);
    r(G)<=r(H)/2+2^(-d) r(Q),
    r(H)>=2^(1-d) r(Q).                                  (1)

The independent-set recurrence at v gives W(G)=W(H)+2I(K)-2^(a-1). At w in Q it gives I(Q)=I(K)+I(K-N_Q(w)). The difference I(K)-I(K-N_Q(w)) counts at least the 2^(a-2) pure subsets of the a-1 remaining same-color vertices containing z. Substituting yields

    W(G)>=W(H)+W(Q)/2+2^(b-d).                           (2)

This lemma is valid without assumptions about color balance. It will be used twice, once on G and once on the deletion of a leaf.

## 3. Induction setup and small color classes

Induct simultaneously on n for all bipartite graphs with a specified proper bipartition. Empty graph satisfies W=c_0=0; singleton satisfies equality. At each order n it suffices to establish (T) for connected graphs, using all smaller orders: if both colors nonempty, connect the components by opposite-color bridges without changing r and without increasing I or W. Such connections are possible using any component containing an edge as a hub, or a spanning tree of the complete bipartite graph if all vertices isolated. If one color empty then G is edgeless and W=2^n-1>=c_n.

For connected graphs with a color class of size one, G is a star, all maps have range <=2 and W=N, proving (T). For a color class of size two, call its vertices b1,b2; the other p>=2 vertices consist of a adjacent only to b1, b adjacent only to b2, and c adjacent to both, c>=1 by connectedness. Pin b1=0. If b2=0, all 2^p maps have range <=2. If b2=±2, each common neighbor has forced height, the others have two choices, and range can exceed 3 only when both exclusive classes choose at least one outward extreme. Hence

    N=2^p+2^(a+b+1),
    (N-W)/N=2(1-2^(-a))(1-2^(-b))/(2^c+2).

The last expression increases when a or b increases or c decreases. Move c-1 common vertices to either exclusive class to obtain a tree on the same vertices, with no smaller upper-tail probability. For c=1 and a+b=p-1, the tree count W=2^p+2(2^a+2^b)-2 is minimized at balanced a,b. At p=2,3,4,5,6,7 these minima are 8,14,26,46,86,158; respective c_(p+2) values 8,14,26,44,78,130. At p>=8, c_(p+2)<=2^p by c_10=224<=256 and the factor-two growth bound. Thus (T) follows in the two-color-class case.

Henceforth both colors have size at least 3. Use a,b for the color sizes relative to a chosen vertex; later p>=q denote larger and smaller colors.

## 4. An available noncut vertex with a large opposite color

Suppose v is noncut and the opposite color size b>=floor(n/2). If v is a leaf with neighbor y, put H=G-v and K=G-{v,y}. Independent-set deletion yields the exact identity

    W(G)=W(H)+W(K)+2^(b-1).

Here r(H)=r(G)<=r(K), so induction gives W(G)>=(c_(n-1)+c_(n-2))r(G)+2^(b-1)>=c_n r(G), since 2^(b-1)>=delta_n and r<=1.

If d>=2, apply (1),(2) and induction to H,Q. Because c_n<=2c_(n-1) and r(H)>=2^(1-d) r(Q),

    W(G)-c_n r(G)
    >= (c_(n-1)-c_n/2)r(H)
       +(c_(n-d)/2-2^(-d)c_n)r(Q)+2^(b-d)
    >= 2^(1-d) [c_(n-1)+2^(d-2)c_(n-d)-c_n] r(Q)+2^(b-d).

The factor-two upper bound on c gives 2^(d-2)c_(n-d)>=c_(n-2). Thus the bracket is >=-delta_n. The last bound is nonnegative because multiplying the correction by 2^(d-1) gives 2^(b-1)>=delta_n>=delta_n r(Q). This completes this case.

Every connected graph with >=2 vertices has a noncut vertex (take a leaf of a spanning tree). If color sizes differ by at most one, any such vertex has a large enough opposite color. Otherwise write p>=q+2; any noncut vertex in the smaller color B has opposite size p and completes the case. The only remaining situation is therefore p>=q+2 and **all B vertices are cut vertices**.

## 5. Selecting a terminal minority articulation

Fix a root in A and choose y in B farthest from the root in graph distance. Since y is cut, at least one component of G-y does not contain the root. No such component can contain a B vertex: every path to it must pass through y, contradicting maximal distance. Each such component is consequently an isolated A vertex, a leaf of G adjacent to y. Let their number be k>=1. The root component is connected and nonempty. After deleting all k leaf children, y is noncut, and has at least one neighbor in the root component.

### 5a. One leaf child (k=1)

Let x be that leaf, H=G-x, K=G-{x,y}, so K connected. Let d=deg_H(y)>=1.

If d=1, G is K plus a pendant two-edge path z-y-x (z in K). Then I(G)=2I(K)+I(K-z) by whether y is selected. Hence

    W(G)=2W(K)+W(K-z)+2^(p-2)+2^(q-1).

Here r(G)=r(K)<=r(K-z). Induction and the path recurrence give

    W(G)-c_n r(G)
    >= 2^(p-2)+2^(q-1)-(delta_n+delta_(n-1))r(G)>=0,

because the two exponents sum to n-3 and their power sum is at least S(n-3).

If d>=2, apply the noncut lemma to H at y, with opposite size p-1. Let Q be K with the d neighbors of y identified (order n-1-d). Using the leaf identity and (2),

    W(G)>=2W(K)+W(Q)/2+2^(p-1-d)+2^(q-1).

Also r(G)=r(H)<=r(K)/2+2^(-d)r(Q), and r(K)>=2^(1-d)r(Q). As c_n<=4c_(n-2), the first coefficient is nonnegative in the following calculation:

    W(G)-c_n r(G)
    >= (2c_(n-2)-c_n/2)r(K)
       +(c_(n-1-d)/2-2^(-d)c_n)r(Q)
       +2^(p-1-d)+2^(q-1)
    >= 2^(1-d)[2c_(n-2)+2^(d-2)c_(n-1-d)-c_n]r(Q)
       +2^(p-1-d)+2^(q-1).

By factor-two growth, 2^(d-2)c_(n-1-d)>=c_(n-3). The bracket is therefore >=-(delta_n+delta_(n-1)). Multiplying the corrections by 2^(d-1) gives

    2^(p-2)+2^(q+d-2) >= 2^(p-2)+2^(q-1)
                        >= S(n-3)=delta_n+delta_(n-1).

Together with r(Q)<=1, this proves nonnegativity. All exponents are nonnegative since d<=p-1 and p,q>=3.

### 5b. At least two leaf children (k>=2)

Delete two of them to form H, and put K=H-y (possibly disconnected). Since adding two leaves multiplies the independent-set choices by four exactly when y is absent, I(G)=I(H)+3I(K). Thus

    W(G)=W(H)+3W(K)+3*2^(q-1)
        >= (c_(n-2)+3c_(n-3))r(G)+3*2^(q-1).

Here r(H)=r(G)<=r(K). Define D_n=c_n-c_(n-2)-3c_(n-3) for n>=3. For n=3..12, respectively,

    D_n = 3,3,4,6,6,10,8,14,6,12.

For n>=5, recurrence gives D_n=-c_(n-5)+delta_n+delta_(n-1)+delta_(n-2)-delta_(n-3). For even n=2j this is -c_(n-5)+7*2^(j-3) (n>=6), and for odd n=2j+1 it is -c_(n-5)+2^j. At n=13 and 14 the values are -14,-18. Since c_(m+2)>=2c_m, D_n<=0 for every n>=13 by induction in each parity. In particular D_n<=14, with only n=10 exceeding 12.

If q>=4, the correction is >=24, more than sufficient. If q=3 and n!=10, correction 12 suffices. If q=3,n=10 and G contains a cycle, r(G)<=3/4, so D_n r(G)<=10.5<12. Only the tree with p=7,q=3,n=10 remains in this case.

For that tree, y has exactly one neighbor z in the root component, since a second would give a cycle. Delete y and all its k leaf children to obtain connected K_0 (order n-k-1). Counting independent sets by y selected or not gives I(G)=2^k I(K_0)+I(K_0-z). Therefore, using induction and r=1 for forests,

    W(G)>=2^k c_(10-k-1)+c_(10-k-2)
           +2^(7-k-1)+(2^k-1)*2^2.

For k=2,3,4,5,6 the right sides are respectively 230,258,296,386,511, all >=c_10=224. (There are at most six such leaves because z is another A vertex.) This closes the last finite scalar case.

The simultaneous induction is complete, including disconnected graphs. For connected G, divide (T) by N(G)=2^(n-1)r(G) to get the claimed threshold-three inequality. QED.

## 6. Scope and reproducibility

This is a full analytic proof of one nontrivial threshold of the original strong conjecture, not a proof of the all-threshold original. It is independent of the earlier all-tree manuscript and of the earlier long-ear comparison, although the corrected independent-set identity and A36's forest induction inspired it. The normalized quantity r(G) is the key additional invariant. The neighbor-identification lemma is exact enough that only small scalar cases, not exhaustive graph enumeration, enter the proof.

[Exact labelled diagnostic](../sims/threshold_three_all_graphs_agent129.cpp), compiled locally with g++ -O3 -std=c++17 and run with argument 9: checked 1,435,962 nonempty labelled bipartite adjacency matrices with n<=9, of which 798,720 were connected (one fixed labelled coloring, p>=q). For each connected graph, independently enumerated all spanning-tree sign assignments, verified W=C_3, and compared the exact normalized counts by cross multiplication. No failures. These are supplemental checks, not a premise of the proof.

Original source and partial literature: see [dossier](../README.md). Zhu arXiv:2609.19728 (17 Sep 2026) reports the expectation inequality, and the 2019 Berger–Ji–Metz paper resolves lazy trees and standard spiders. Current scoped searches for the threshold-three and cyclic stochastic problem found no earlier exact all-graph theorem; full Zhu PDF/HTML was inaccessible, so external priority remains pending. Higher thresholds remain open; the induction uses the special independent-set identity at threshold 3, and does not directly extend to arbitrary k. Independent mathematical review of the graph arguments requested. The scalar core has now been checked in Lean 4.36.0-rc2: [compressed source](../sims/ThresholdThreeAllGraphs129.lean.gz) (decompress and run `lean --error=hasSorry --error=warning ThresholdThreeAllGraphs129.lean`). All 20 printed axiom reports succeeded; only `propext` and `Quot.sound` occur. This proves the recurrence growth bounds, quotient-transfer inequality in integer-scaled form, balanced-power minimum, twin-leaf large-order and finite exceptional cases, small-color scalar comparisons, and auxiliary correction transfers. The graph-counting lemmas and global induction remain in prose. No verified-original count changes.
