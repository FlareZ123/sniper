# Exact induced-tree number of weighted Andrásfai blow-ups (WOWII 199)

Unleased research handoff, 2026-12-02; issue #2201. Author-level analytic partial result; independent review and external priority pending. No original-solution count increment. The normal-mode draw was 10; the invocation cannot complete the 70-minute lease lifecycle, so no persistent identity or issue claim is represented.

## Statement

For r >= 2 put n=3r-1. Let A_r have vertices Z/nZ and edges iff the cyclic difference belongs to [r,2r-1]. For positive integers w_i replace vertex i by an independent set of w_i vertices, and every edge by a complete bipartite graph. Call the resulting graph G(w). Put M=max_j sum_{h=0}^{r-1} w_{j+h}, with subscripts cyclic. Then

    t(G(w)) = M+2.

Moreover, t(G(w)) <= kappa(G(w))+2 holds if and only if all w_i are equal; in that case G(w) is Hamiltonian. This proves WOWII 199 on this entire subclass, not on all triangle-free graphs. It covers complete independent pentagon blow-ups at r=2.

## Proof of the exact formula

A. Every independent set of A_r is contained in r consecutive cyclic positions. Rotate one member to 0; all others have signed representatives in [-(r-1),r-1]. If the largest minus smallest representative is >=r, it is <=2r-2, so the extreme pair is adjacent. Thus the span is <=r-1. In particular alpha(A_r)=r. Neighborhoods are r consecutive positions, and are independent, so A_r is triangle-free.

B. Every induced tree in A_r has at most r+2 vertices. Here is a direct proof. A tree with <=2 vertices is trivial. Write its bipartition as X,Y. If either part has at most two vertices, A gives the bound. Otherwise rotate so X={x_1=0<...<x_s=p}, p<=r-1. Every y in Y has a neighbor in X, so it lies outside [0,p] and in the linear interval [r,p+2r-1] (in representatives 0,...,n-1). The difference of any two such y is at most 2r-2; independence implies b-a<=r-1 for a=min Y,b=max Y. Edges between X and Y are exactly r<=y-x<=2r-1.

Partition Y into L (y<r+p), C (r+p<=y<=2r-1), R (y>2r-1). Each L-neighborhood in X is a nonempty prefix, each R-neighborhood a nonempty suffix, and each C vertex sees all X. A tree cannot have two vertices with two common neighbors. Thus |C|<=1. If either fringe is empty, the Y-neighborhoods are nested. A connected bipartite graph with nested nonempty neighborhoods and no 4-cycle has at most one degree>=2 vertex in each part (the X-neighborhoods are nested too). Its leaves form an independent set, so it has at most r+2 vertices.

Suppose both fringes occur. Put l=a-r and q=b-(2r-1). The bound on b-a gives 1<=q<=l<=p-1. The neighborhoods of a and b cover X: a sees x<=l, b sees x>=q. If C is nonempty, each of a,b has at most one neighbor (otherwise it and a C vertex give a 4-cycle); then s<=2, contrary to our case. Hence C is empty.

Every L vertex except the largest has just one neighbor: if it had two, the largest L vertex shares both. Consequently its threshold y-r is <x_2. Similarly each R vertex except the smallest has threshold y-(2r-1)>x_(s-1). Thus

    |L|-1 <= max(0,x_2-l),
    |R|-1 <= max(0,q-x_(s-1)).

At most one of these two right-hand sides is positive, since q<=l and x_2<=x_(s-1). If neither is positive, s+|Y|=s+2<=r+2. If the first is positive, s<=p-x_2+2, and s+|Y|<=p+4-l<=r+2. If the second is positive, s<=x_(s-1)+2, and s+|Y|<=q+4<=p+3<=r+2. This exhausts all cases and proves B.

C. For any cyclic block I of r positions, rotate it to [0,r-1]. The adjacent centers r and 2r are outside I. Among I the first sees just 0, the second sees exactly 1,...,r-1. Thus the union of all fibers over I and one representative from each center induces a double star on sum_{i in I} w_i + 2 vertices. Taking a maximum block proves t>=M+2.

D. Conversely project any induced tree of G(w) to its support S in A_r. The support is connected and acyclic, since choosing one representative from each support fiber gives an induced subgraph of a tree. For support size 1 the tree has one vertex. For size 2 the selected complete bipartite graph must be a star, with order <=max_i w_i+1<=M+2. For size >=3, each nonleaf support vertex occurs just once, since two representatives and neighbors from two distinct adjacent support fibers form a 4-cycle. Let F be the support leaves. They are independent (a tree of order >=3 has no adjacent leaves), and by A fit in an r-position block I. The selected tree has order at most sum_{i in F}w_i + |S|-|F|. By B, |S|-|F|<=r+2-|F|. Every w_i>=1, so sum_{i in I minus F}w_i>=r-|F|. Therefore the order is <=sum_{i in I}w_i+2<=M+2. This proves the formula.

## Classification and Hamiltonicity

All neighborhood sizes in G(w) are exactly the cyclic r-window sums, so its minimum degree is their minimum m. Since kappa<=delta=m, t<=kappa+2 implies M<=m, hence all window sums coincide. Consecutive windows differ by w_{j+r}-w_j, so w_{j+r}=w_j for every j. Since gcd(r,3r-1)=1, all weights are the same integer d.

Conversely suppose w_i=d. Then delta=rd and |G|=(3r-1)d<3delta. In any triangle-free graph with n<=3delta and delta>=1, removing s<delta vertices cannot disconnect: no surviving component is isolated (every vertex had degree>=delta), so each contains an edge; the endpoints have disjoint open neighborhoods of combined size >=2delta, of which at least 2delta-s survive within their component. Two components would force n-s>=4delta-2s, or n>=4delta-s>3delta. Hence kappa=delta. This applies to G(w); the exact formula gives t=rd+2=kappa+2.

The step r generates Z/(3r-1)Z, so traversing the base in increments r is a Hamiltonian cycle. Traverse this sequence d times, using a distinct representative of each fiber on each lap. The complete edges between adjacent fibers give a Hamiltonian cycle through all vertices of G(w).

## Relation to the general conjecture

The canonical dossier is `problems/wowii-199-induced-tree-traceability/README.md`. This is a new bounded subclass argument, not a reconstruction of the bipartite or scattering theorems. In particular it requires complete inter-fiber edges and the Andrásfai quotient; it does not imply the conjecture for arbitrary subgraphs of blow-ups or arbitrary triangle-free graphs containing C5. The next useful question is whether the tree bound constrains incomplete blow-ups or forces an appropriate structural quotient. A scoped search for Andrásfai induced-tree/blow-up formulas did not locate this exact formula; priority is not certified. Base graph definition agrees with the Andrásfai circulant described in https://doi.org/10.1016/j.jctb.2024.12.010 . No Lean formalization or independent reviews yet.

## Reproduction

Run `python check.py` (standard library only). It exhausts all induced support trees for r=2,...,6, all weights 1,...,3 for r=2,3, 250 seeded vectors per r=4,5,6, and directly enumerates all induced subsets on 52 small blow-ups without using the support formula. Output: 20, 108, 495, 1953, 6834 support trees respectively; 7554 weighted-support checks and 52 direct enumerations PASS. Computation is corroboration, not part of the proof.
