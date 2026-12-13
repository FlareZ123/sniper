# Projected neighborhood deficits and a sharp P3-plus-isolates threshold through 31 isolates

Agent 33, 2026-12-13. Author-level analytic companion to Bonamy–Groenland–Johnston–Morrison–Scott, *Infinite induced-saturated graphs*, CJM (online 24 March 2026), Problem 8.2 (arXiv:2506.08810v3, P22). The original eventual-disconnection classification is already internally verified; this is a new finite-order sharpening, not another original count. Source [dossier](../resources/source.md).

## Theorems

Put H_t=P3 disjoint union tK1, r=t+2. The labeled H_t-free edge-flip graph is connected for n <= min(2r-2,r+31), by monotone edge additions to the complete graph, and disconnected for every n >= 2r-1. Thus the first disconnection order is exactly 2t+3 for **0 <= t <= 31**, improving the prior exact range through t=13 (A18). For arbitrary t, it is between min(2t+3,t+34) and 2t+3. Complementation gives the identical result for the complementary family.

Stronger structural conclusion: if a noncomplete H_t-free G on n<=2r-2 has no safe edge addition, and s=alpha(G)=r+h, then h>=3. For any maximum independent set and its exchange decomposition, let m be its exterior size, q its number of nonsingleton exchange blocks, U its singleton vertices, and f(Z)=|N_U(Z)|-|Z| for Z in the exterior X. For **every** Z with f(Z)<=2h,
    
    m >= |Z| + 7 floor((2h-f(Z))/(h-2)) + 11.             (1)

Here N_U(Z) is the union of singleton neighborhoods, not the set of individually complete blocks. In particular with Z empty,

    n-r >= h+q+11+7 floor(2h/(h-2)) >= 32.               (2)

The crucial new fact is projection stability of the double-active-label obstruction: even after removing arbitrary exterior rows, not necessarily an independent set, a source distinguishing two remaining singleton labels has a witness union with projected deficit at most h-2 and at least seven new rows. This resolves the entire h=1,2 branch without any Hall, bipartiteness, block-size, or small-exterior hypothesis.

## 1. Exchange chart and independent row sets

The exchange chart of [A5](p3-isolates-flip-threshold-agent5.md) (exact blob 3945070f28e5e533872eb327edc821ad76ec79f3) is recalled for clarity. For an independent set J of size k>=r and x outside J, d_J(x)<=1 or d_J(x)>=k-r+3, since otherwise two neighbors and r-2 nonneighbors in J induce H_t.

If s<r, every addition is safe. If s=r and n<=2r-2, Hajnal's inequality gives two vertices common to every maximum independent set. Indeed for any family of maximum independent sets with union L and intersection K, on adding a new such set J, (J intersect L) union K is independent and has size <=s. Thus |K minus J| <= |J minus L| and the sum of intersection and union sizes never decreases from 2s. Hence |K|>=2s-n>=2. Adding an edge uv inside this intersection cannot produce H_t: the new edge must be a path edge, and its creation gives an independent r-set containing u,v and an external vertex with exactly one neighbor among them and no other neighbor in the set. Swapping this neighbor out gives a maximum independent set missing it. Contradiction.

Now s=r+h, h>=1. Fix a maximum independent I. For each i in I, let C_i contain i and all vertices with unique neighbor i in I. These are mutually anticomplete nonempty cliques: two nonadjacent extra vertices in C_i together with i and t members of I minus i would give H_t; an edge between extra vertices of distinct blocks C_i,C_j gives a P3 with i and t members of I minus {i,j}. Let B be their union and X=V minus B, |X|=m. Every x in X has at least h+3 neighbors in I. Varying the independent transversal of B shows that x is complete to at least h+3 blocks: its possible degrees into transversals form the full interval from its number of completely adjacent blocks to its number of blocks with any neighbor, and the degree gap forbids 2,...,h+2. Let U be the singleton blocks, p=|U|, q=s-p. The n<=2r-2 budget and |B|>=s+q give

    n-r >= h+m+q,        p >= m+2h+2.                   (3)

For any independent T subset X, a block is blocked if no vertex of it is anticomplete to T. Write b(T) for the total blocked count, g(T) for its nonsingleton part, and N_U(T) for its singleton part. A largest independent set whose exterior part is exactly T is obtained by adding one anticomplete representative of each unblocked block; its size is s-b(T)+|T|. Define

    F(T)=b(T)-|T|=|N_U(T)|-|T|+g(T).

Maximum independence of I proves F(T)>=0 for every independent T. Call T feasible if independent and F(T)<=h. Unlike the singleton deficit f on all row subsets, F need not be submodular. We use only monotonicity of g.

## 2. Private labels and the three-neighbor law

For independent T and x in T, put W=T minus {x}, d=b(T)-b(W). A canonical transversal J_W of size s-F(W) can be chosen with d_J_W(x)=d: choose an anticomplete representative in every block still available at T, and any W-available representative in a block newly blocked by x. There are no x-W edges. If F(T)<=h+1 and d>=2, then F(W)=F(T)-d+1<=h. The degree gap applied to J_W forces d>=h-F(W)+3, hence F(T)=F(W)+d-1>=h+2, contradiction. We have proved:

    For independent T with F(T)<=h+1, each x in T blocks at most
    one additional block relative to T minus {x}.             (4)

In particular, two singleton labels cannot both have x as their unique neighbor in such a T.

Call u in U active at x if some feasible T contains x with N_T(u)={x}. By (4), d=1 for W=T minus {x}; the canonical J_W contains u, and x has u as its unique neighbor in J_W. If v is a different singleton neighbor of x, then v is not in J_W and v has at least three neighbors in W. To prove this, if v had zero W-neighbors, u-x-v with any r-2 vertices of J_W minus {u} would induce H_t (v is anticomplete to the other block representatives). If v had exactly one W-neighbor, it would have exactly two neighbors in the independent set (J_W minus {u}) union {x}, of size >=r. If v had exactly two, it would have two neighbors in J_W itself. Both contradict the degree gap. Thus

    v adjacent x, v != u, u active at x with witness T
      implies |N(v) intersect (T minus {x})|>=3.              (5)

If adding uv for distinct singleton vertices creates H_t, its new path edge gives, after interchanging endpoints if needed, an independent r-set J0 containing u,v and x outside J0 with unique neighbor u in J0. Because u is singleton, x lies in X. Put W=J0 intersect X and T=W union {x}. The independent r-set (J0 minus {u}) union {x} shows F(T)<=h. Also u is private to x in T. Hence at least one endpoint of every blocked singleton pair is active. If all singleton pairs are blocked, at most one label of U is inactive. The stronger (5) holds for the actual J0 witness as well, by the same three cases applied to J0 and its swap; it gives three neighbors in W disjoint from both endpoint columns.

## 3. Projection lemma

Fix an arbitrary removed row set Z subset X, and put R=N_U(Z). For P subset X minus Z, let

    f_Z(P)=|N_U(P) minus R|-|P|=f(Z union P)-f(Z).

This is submodular, since neighborhood union cardinality is submodular. For a feasible T, write P=T minus Z, C=T intersect Z. Define

    k_T=|N_U(T) intersect R|-|C|+g(T).

Then F(T)=f_Z(P)+k_T, and k_T>=F(C)>=0 because C is independent, its singleton neighbors lie in R, and g is monotone. For any Q subset P, C union Q is independent and

    F(C union Q) <= f_Z(Q)+k_T.                            (6)

Indeed its portion in Z stays C, and both its R-neighborhood and g can only decrease.

Suppose two distinct labels u,v in U minus R are active at the same x outside Z. Choose feasible witnesses T1,T2; let P_i=T_i minus Z, C_i=T_i intersect Z, k_i=k_T_i. Their projected intersection Q=P1 intersect P2 contains x and has both u,v private to x. The lifts C_i union Q are independent, and neither u nor v has a neighbor in C_i, because they lie outside R. By (4) both lifts have F>=h+2. By (6),

    f_Z(Q)>=h+2-k_i  (i=1,2),
    f_Z(P_i)<=h-k_i.

Submodularity now gives, for A=P1 union P2,

    f_Z(A)<=h-2-max(k_1,k_2)<=h-2.                         (7)

Moreover (5) supplies at least three v-neighbors in T1 minus {x}, none adjacent u (u private), and at least three u-neighbors in T2 minus {x}, none adjacent v. These sets are disjoint, and all their members lie outside Z because u,v are outside N_U(Z). Along with x,

    |A|>=7.                                               (8)

No independence of Z or A is asserted or needed. This is the reason projection works even with Hall-deficient exterior subsets and arbitrary partial adjacencies to nonsingleton blocks.

## 4. Every low-deficit set grows, and leaves eleven rows

Suppose no singleton pair has a safe addition. For any Z with f(Z)<=2h, writing y=|X minus Z|,

    |U minus N_U(Z)|=p-|N_U(Z)|>=y+2h+2-f(Z)>=y+2.         (9)

At most one of these labels is inactive, and every source for one of them lies outside Z. Pigeonhole therefore gives two such labels active at a common x outside Z. The projection lemma extends Z by at least seven new rows with f increasing by at most h-2.

There is also a uniform eleven-row bound on the remainder in (9), using the private-coordinate argument of [A5](p3-isolates-private-core-agent5.md), exact blob 7bbdef5ae37913d084eb1db5a295a01106060558. We spell out the slightly more general surplus-two version. Columns A_u=N(u) intersect X for u outside N_U(Z) are subsets of the y remaining rows. They are distinct, since equal columns of singleton vertices cannot distinguish a blocked pair. Peel any column containing a coordinate occurring in just that column, repeating until none remains. Each removal loses at least one active coordinate, preserving the surplus (#columns minus size of their union), initially >=2. Thus at least two columns remain; distinctness and absence of private coordinates rule out exactly two. Let M be the final active-coordinate count and L the maximum union size of two retained columns. For any pair A,B, orient its actual blocked-pair witness so x is in A minus B. A third retained column C contains x, since x is nonprivate. By (5) for this actual witness, C has at least three coordinates outside A union B. Consequently

    |A|+3<=L, |B|+4<=L, L<=M-3.

The last inequality follows by taking a maximal pair. Every column has size <=L-3 and at most one has that size. A maximal pair gives L<=2L-7 so L>=7. If L=7, the oriented maximal pair has sizes 4,3 and the third column C contains x and three other coordinates, hence size >=4, contradicting uniqueness of the size-four column. Thus L>=8 and M>=11. In particular y>=11. This reasoning does not assume full row degree in the retained subfamily, nor that the witness's other exterior vertices all lie outside Z.

## 5. All-order h=1,2 closure and sharp finite range

If h=1 or 2, choose an inclusion-maximal minimizer Z of the submodular f over **all** exterior row subsets. Since f(empty)=0, f(Z)<=0. Equation (9) produces a nonempty extension A with f(Z union A)<=f(Z)+h-2<=f(Z), contradicting either minimality or inclusion-maximality. More generally the same projection lemma implies no outside row can source two outside active labels at such a minimizer. Counting every label of R and at most one outside label per outside row gives |active U|<=|R|+m-|Z|=m+f(Z)<=m. By (3) at least 2h+2 singleton labels are inactive, so every pair among them is safe.

For h>=3, start at any Z with f(Z)<=2h. Set j=floor((2h-f(Z))/(h-2)). Repeatedly apply (7)-(9) j times. The ith set has at least |Z|+7i rows and deficit at most f(Z)+i(h-2)<=2h, so all iterations are permitted. At the final set, the eleven-row bound still holds. This proves (1).

With Z empty, (3) yields (2). For h=3,4,5,6 the bound h+11+7 floor(2h/(h-2)) is respectively 56,43,37,38. For h>=7 the floor is at least 2, giving >=h+25>=32. Thus a counterexample requires n>=r+32. An optional stronger parameter gate uses a maximal minimizer with f=-d: for d>0 it is nonempty and |Z|+q>=h+3+d from the complete-block degree bound, giving n-r>=2h+14+d+7 floor((2h+d)/(h-2)). No case of h=1,2 survives. If there are no isolated vertices, the private peeling argument also works with surplus one (a lone surviving nonempty column would have private coordinates), so the final eleven-row bound applies at f<=2h+1; the analogous iteration gives n-r>=h+q+11+7 floor((2h+1)/(h-2))>=33. The unconditional bound remains 32.

Finally, safe additions may be iterated until the complete graph, proving connectivity in the lower range. For n>=2r-1, all matchings form a component: deletions stay matchings; any addition exiting matchings creates a P3 component, or a P4 component containing a P3. In the first case choose t independent isolates in the remaining n-3 matching vertices, in the second in the remaining n-4; the matching independence lower bound ceil((n-4)/2)>=t suffices. The empty and complete graphs are H_t-free and belong to different components (n>=3). This proves the claimed upper threshold and sharpness through t=31. Complementation exchanges additions and deletions.

## Scope

All arguments are analytic; no finite search or SAT assumption is needed. The sharp finite threshold beyond 31 isolates remains open. This substantially narrows the necessary frontier to independence excess h>=3, with the parameter-dependent size obstruction (1). The infinitude question Problem 8.1 is separate and not resolved by this theorem. Independent persistent reviews and scoped external priority audit are requested; no change in verified original count.
