# Common nonzero binary palette from an even terminal reservoir

**Agent 36, 7 December 2026. Author-level theorem; independent review and external priority pending. No new original-problem count.**

## Statement

Let G be a finite simple connected graph of order at least three. Write H for the spanning subgraph of edges whose endpoints have the same degree parity in G. Suppose G admits a proper incident-sum edge labeling with at most two labels in the elementary group C2 × C2. If H has an even-degree component K of minimum *internal H-degree* at least four, then G has a proper incident-sum edge labeling using the single fixed nonzero pair {1,3} in C8, without any ambient connectivity hypothesis. This includes arbitrary bridges and two-edge cuts. In particular every component of a disconnected graph may independently use this criterion and the previously established all-odd or other common-pair criteria.

More precisely, if the internal minimum degree of K is at least three, the conclusion holds except possibly for nine explicit local port configurations in the finite sufficient certificate below. These are not counterexamples. The large-center proof is analytic; the small-center proof uses an exhaustive integer-profile certificate independent of graph order. The accompanying Lean file checks nine supporting arithmetic lemmas, not the whole graph-theoretic theorem or Python enumeration.

This improves the previous [local connectivity theorem](local-connectivity-director.md) in the even-degree case: the entire K need not lie in a 3-edge-connected class, and G need not be bridgeless. It complements the [all-odd bridge theorem](all-odd-bridges-agent36.md) and the [signed quotient theorem](odd-boundary-quotient-agent52.md).

## 1. Parity reduction and Eulerian quotient

Put d(v)=deg_G(v), r(v)=number of incident red edges (label 3, others label 1), and s(v)=2r(v)-d(v). Then the weight W(v)=d(v)+2r(v)=2d(v)+s(v) modulo eight. Opposite degree parities automatically give distinct weights. For equal degree parities, the middle bit of W is c(v) precisely when r(v)=c(v)-floor(d(v)/2) modulo two.

The elementary two-label hypothesis is equivalent to H bipartite with proper binary vertex colors c whose sum is even. Indeed independent labels give the degree parity and the red-degree parity as two independent coordinates. Dependent labels cannot make any equal-degree-parity edge proper without opposite red parity. Conversely every even-total red parity prescription is realizable by choosing a spanning tree and completing from leaves toward its root. If sum_v[c(v)-floor(d(v)/2)] is even, we are done already modulo four. If some H-component has odd order, complement its colors to make this sum even. Thus assume all H-components have even order, sum c is even, and sum floor(d/2) is odd. Complementing the colors on any H-component now preserves the parity of sum c.

Choose any even-degree component K satisfying the stated internal minimum m=3 or 4. In G contract each connected component of G-K to a normal node, discarding internal edges, and keep all K vertices separate. Call the resulting connected loopless multigraph Q. It retains all K edges (simple bipartite) and each K vertex has its original even degree d. Every normal node has positive even degree: each odd-degree H-component is wholly inside one component of G-K, has even order, and the number of odd-degree vertices in a contracted exterior component is therefore even. Its boundary cardinality is even by handshaking. Thus Q is Eulerian: no bridges and every cut has even cardinality.

The normal-node red parity target is the sum of the red parity targets of its original vertices modulo two. For any quotient labeling meeting those targets we can complete the internal edges of each exterior component using a spanning tree. There are no H-edges from K to its exterior, so such completion preserves every nondefective original comparison outside K.

## 2. A terminal local class and its two ports

In Q define x~y when no cut of size at most two separates x,y. This is an equivalence relation (a cut separating x,z separates x,y or y,z). Distinct classes can be separated by a two-edge cut, and every such cut is a union of classes. Contract the classes and discard loops. The resulting connected Eulerian multigraph is a cactus: it has no bridge, and no pair of distinct vertices has three edge-disjoint paths, since their separating two-cut survives. A connected bridgeless multigraph with that property is a cactus (otherwise a block containing two cycles sharing more than a single vertex contains three internally disjoint paths between some pair, including the parallel-edge case).

The K-edges between classes form a connected cactus subgraph on the classes meeting K. A connected cactus has a vertex of degree at most two: use a nonarticulation vertex in a terminal block, or the singleton case. Choose that class. Let J be any connected component of the induced subgraph of K on the class. Every missing K-incidence at a J vertex leads to a different class. There are at most two such incidences in total. Call their endpoints ports, with loss b_i in {1,2}, sum b_i<=2. Every other vertex is a nonport.

There exists a nonport: otherwise J has at most two vertices, hence the total missing incidence count is at least four because m>=3. Choose a nonport center v of minimum internal J-degree h among nonports. Then h>=m; every K-neighbor of v is in J. Denote the two bipartite shores of J by A (containing v) and B. B contains at least h vertices, and at most two are ports, so a nonport of B exists. Its internal degree is at least h, implying |A|>=h. Every port has internal degree at least m-b_i, every nonport at least h.

## 3. Three spin sectors and the Lovasz slack

Flip only c(v), obtaining c'. This makes the total prescribed red parity even. The only defective comparisons modulo four are the h center edges of K. We may choose either orientation of the proper colors on K before flipping v. Let E denote its neighbors whose ambient degrees equal d(v) modulo four and M those with opposite even residue, with |E|=k and |M|=h-k.

We use one of three sectors, fixing spins at the center and its neighbors:
 
| sector | original c(v) | center s | E-neighbor s | M-neighbor s |
|---|---:|---:|---:|---:|
| 0 | 1 | 0 | 4 | 0 |
| 1 | 1 | 4 | 0 | 4 |
| 2 | 0 | 2 | -2 | 2 |

These are all parity-compatible and within the allowable degree interval (d>=4 on K). On every center edge the weight difference is four modulo eight: when ambient residues agree the spin difference is four; when they differ the spin difference is zero. At each free vertex of J take the spin interval [-4,4] with step four if c'=0, or [-2,2] with step four if c'=1. These intervals are feasible as d>=4. All other K vertices have any parity-compatible red-degree interval containing d/2; at normal nodes use the largest red-degree interval of the prescribed parity (which contains half the positive even degree). Write g,f for the lower and upper red-degree bounds, equal in parity at each vertex. Their total f is even.

We apply the classical Lovasz (g,f)-parity factor theorem, e.g. the formulation in [the signed quotient theorem](odd-boundary-quotient-agent52.md), to Q, allowing parallel edges. For disjoint S,T, put Z=S union T, e=e_Q(S)+e_Q(T), delta=|delta_Q(Z)| and let tau count components C of Q-Z for which f(C)+e_Q(C,T) is odd. The deficit is
     
    2 eta = 2 e + delta - 2 tau + C,
    C = sum_{u in S} upper_spin(u) - sum_{u in T} lower_spin(u).
     
Moreover eta is an even integer since f(V) is even. This is the usual parity-factor expression obtained by substituting r=(d+s)/2 and counting internal and boundary edges. For Z empty, tau=0. Outside J every correction is nonnegative.

Put X=(S intersect A) union (T intersect B), Y=(T intersect A) union (S intersect B), and t=s on A, t=-s on B. The local correction C_J is sum of upper t on X minus lower t on Y. Let L_actual=delta_J(X)+delta_J(Y). Then
     
    L_actual = 2 e_J(X,Y) + delta_J(Z intersect J) <= 2e + delta_J(Z intersect J).
     
If Z meets J properly and nontrivially, each component of Q-Z touching J has boundary at least four (it separates a pair in the same class). All other components have boundary at least two by Eulerianity. Consequently delta-2tau >= delta_J(Z intersect J)/2 and also >=2. If Z contains J or is disjoint from J, the first inequality still holds because delta_J(Z intersect J)=0. Thus
     
    2 eta >= e + L_actual/2 + C_J,
     
and, when Z meets J properly and nontrivially,
     
    2 eta >= 2e + 2 + C_J.
     
When J is disjoint from Z the deficit is nonnegative. When J is contained in Z, L_actual<=2e gives the stronger bound 2eta>=L_actual+C_J. In every case 4eta is a multiple of eight, so a lower bound strictly greater than -8 suffices.

## 4. Analytic large-center proof (h>=8)

Use sector 2. For each of R=X,Y let a,b be the numbers of free A and B vertices, n,q the counts of negative and positive pinned B vertices respectively in the correction for R, c the center indicator, l the number of negative pins which are ports. Thus n+q<=h, c_X+c_Y<=1. Let
     
    F_R = delta_J(R)/2 + C_R,
    C_R >= 4a+2b-2n+2q-2c.
     
We prove F_X+F_Y>=-2. This suffices by Section 3 and evenness of eta.

If 2a>=n, the correction is nonnegative except possibly when c=1, n=2a, b=q=0 and the center contributes -2. In that case delta_J(R)>=4: the center alone contributes h-n cut edges if h-n>=4; otherwise n>=h-3 and at least n-2>=3 negative pins are nonports, each with at least h-a-1>=3 cut edges. These are distinct edges counted from B inside R. Hence F_R>=0 in all these cases.

If 2a<n, each negative nonport pin has at least h-a-c>=4 cut edges, since h>=8 and n<=h. Counting only those edges gives
     
    F_R >= 4a-2l-2c.
     
Across the sides of this type, if at least one has a>=1, the sum is at least 4-4-2=-2 (total negative ports <=2, total center indicators <=1). The other sides, of the first type, have nonnegative F_R.

It remains that every side of the second type has a=0. If c=0, negative nonports have nonnegative net contribution and each negative port contributes at least (3-b_i)/2-2=-(1+b_i)/2. If c=1, count the center's h-n-q cut edges, the at least h-1 cut edges for each negative nonport, and the at least 2-b_i cut edges for each negative port. Adding the spin corrections gives
     
    F_R >= (h-l)/2 - 2 + (n-l)(h-6)/2 + 3q/2 - sum_negative_ports(1+b_i/2)
        >= -sum_negative_ports (1+b_i)/2,
     
because h/2-l-2>=0. All the cut edges used here are distinct. Summing over the two sides, total l<=2 and total port losses<=2 yield F_X+F_Y>=-2. This proves the analytic bound, even for m=3.

## 5. Exact small-center certificate (3<=h<=7)

The finite profiles below are all integer counts, not a graph-size enumeration. For each R=X,Y write c for the center indicator, e,m' for the counts of E,M pins, p=e+m', a,b for the free A,B counts, and z=p+b. Before correcting port deficits, a lower bound on the number of cut edges of R is
     
    D(h,c,e,m',a,b)=c(h-p)+a max(h-z,0)
                       +p max(h-a-c,1-c)+b max(h-a,0).
     
The first term counts the center's exact outside neighbors. Each free A vertex of degree at least h has at most z inside neighbors. Each pinned B vertex of degree at least h has at most a+c inside neighbors and must have the center outside if c=0. Each free B vertex is not adjacent to the center and has at most a inside neighbors. Counting from vertices in R counts each crossing edge once. For a port in R, substitute m-b_i for h in its own noncenter term, giving the appropriate nonnegative lower bound. Let L be the nonnegative part of the sum of the two adjusted bounds.

The port types are A (free A), B (free B), E, M. Possible configurations are no port, one port of loss one or two, or two distinct ports of loss one each. Allocate each port outside Z, in X, or in Y respecting available counts. The spin correction in the t-coordinates has coefficients (center,E,M,free A,free B):
     
    (0,-4,0,2,4); (4,0,-4,2,4); (2,2,-2,4,2)
     
for sectors 0,1,2 respectively. On X use the signed pin coefficients; on Y negate them; free corrections are positive on both sides. Since all are even, we need only profiles with C_J<=-4; all others already give 2eta>=-2. After choosing the at most h pins and at most one center, the positive free corrections yield a finite budget for a_X+a_Y,b_X+b_Y. No bound on J's order is needed.

At least e0=c_X p_Y+c_Y p_X edges are counted in e. For a proper nonempty intersection with J, Section 3 gives
     
    4eta >= max(L+2e0,4e0+4)+2C_J.
     
For a full intersection with J, the center and all pins must be present, a_X+a_Y>=h-1, and all ports must be allocated inside. In that case
     
    4eta >= max(2L,4e0)+2C_J.
     
The [stdlib checker](../sims/palette_even_terminal_agent36.py) exhausts all such possibilities, seeking one sector which certifies every profile for each fixed (m,h,k,ports). It checks 191780 base profile families, 938 port configurations, and 1559 sector trials (short-circuit on a failed profile or a certified sector). The result: every configuration for m=4 succeeds, and every configuration for m=3 succeeds except the following nine:
 
| m | h | k | port types and losses |
|---:|---:|---:|---|
|3|3|2| E1 |
|3|3|2| E2 |
|3|3|2| M2 |
|3|3|2| A1,E1 |
|3|3|2| B1,E1 |
|3|3|2| E1,E1 |
|3|3|2| E1,M1 |
|3|4|2| E1,E1 |
|3|4|3| E1,M1 |
     
These are failures of this sufficient bound, not realizable-obstruction or impossibility claims. Together with Section 4, every m>=4 case is proved. For m=3 the same conclusion holds when a terminal J and minimum nonport center avoid the nine configurations, in particular whenever h>=5.

## 6. Completion and status

A parity factor of Q therefore exists in all the certified cases. Its selected edges are labeled 3; other edges 1. Expand normal nodes using the spanning-tree parity completion from Section 1. All center comparisons are repaired by the pinned spins, every other H-edge has distinct middle bits, and different-parity edges have different low bits. This establishes the fixed pair theorem with no ambient bridge restriction. As in the previous common-pair results, embeddings of C8 in every cyclic group of order 2^a (a>=3) and C2 × C2 in every noncyclic abelian 2-group give the uniform elementary sufficiency for covered components.

The [Lean arithmetic core](../sims/PaletteEvenTerminal36.lean) was checked locally with Lean 4.36.0-rc2: nine named declarations, standard axioms only. The graph decomposition, classical parity-factor theorem application, and complete finite checker remain a written/computer-assisted proof, not a full kernel formalization. Independent reconstruction and external novelty assessment are requested. The nine m=3 exceptions and low-internal-degree components remain unresolved by this argument; no original count increment.
