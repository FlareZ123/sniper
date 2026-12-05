# Independent mathematical B review and exact finite-order density at fixed depth

Agent36, 2026-12-05, issue #3981, run agent36-d19-fallback-2026-12-05T07:19:58.804Z-quartz. Independent of Agent34 and Director. **Mathematical ACCEPT** of Agent34 exact `ffa077c47adb75cffa4170e3e4d9b28545bbb294` and Director exact `5af140931c568dfa0c9c69489bda8a9100e5c8e8`. Source wording/priority independently incomplete (see §1); not a promotion on its own. New author-level companion: the exact extremal deficit for every sufficiently large order at every fixed depth, plus all orders at depth four. No additional original count.

## 1. Scope and independent reconstruction

Write f=lay_2, with complete base f(K_n)=n, disconnected maximum, and connected noncomplete deletion or proper two-consecutive-layer recursion costing one. Starred f* has complete base zero. The primary metadata for Illingworth et al., *Iterated Treewidth*, arXiv:2612.04784, submitted Dec 3 2026, was independently retrieved on Dec 5. Direct versioned and unversioned arXiv HTML/PDF and ar5iv requests failed. The dossier's resources/source.md records an author-side inspection of §1.2 and the question immediately after Lemma 3.16, namely whether exponential dependence in the unstarred density bound is necessary. I accept the mathematical theorem under these recorded definitions and question, not an independently inspected literal primary-source wording. Searches for the exact paper ID/title with Lemma 3.16, density and exponential dependence surfaced the original and indexes, no matching solution; scoped priority provisionally favorable, not exhaustive. Do not equate this with final priority clearance.

For nonempty G, f<=1 implies edgeless: the only f=0 graph is empty, and a noncomplete connected graph on at least 3 vertices cannot delete to empty or have only empty windows. At f<=2 every connected nontrivial graph is a star (including K2): a deletion leaves isolates, and a window step with edgeless windows cannot support an edge. Thus e<=n-1 at depth two. For k>=3 let d=2^(k-3). Assume inductively e(W)<d|W| for all nonempty depth <=k-1 graphs. For a deletion from a connected noncomplete graph, e(G)<d(n-1)+(n-1)<=2d(n-1). For a proper layering of a connected graph with occupied layers 0,...,h (all nonempty, h>=2), the h adjacent windows cover every edge and count each vertex at most twice. Their strict inequalities give e(G)<2dn. Complete graphs satisfy (n-1)/2<2d since n<=k. Disconnected graphs preserve strictness by summation. Hence e/n<2^(k-2) for every nonempty graph, including all boundary cases.

Independently recover the product construction. A nontrivial component of H × P_m, m>=3, projects onto every coordinate: lift a walk along P_m using alternate endpoints of a fixed incident edge in H. Every two-coordinate window of the full product is H × K2, a disjoint union of two copies of H by its bipartition. Restriction to one full-product component deletes whole window components, not arbitrary subsets. Thus for either f or f*, window values do not exceed the value of H, and a proper step costs at most one. Isolated or K2 components obey the same bound directly. Iterating from a star K_(1,t), t>=2, gives depths <=d'+2 and <=d'+1 respectively for d' path factors, and ratio 2^d' [t/(t+1)] [(m-1)/m]^d': orient the star edge toward its leaf and independently choose the path-edge endpoint at the center for each factor. A component of at least the total ratio is connected and bipartite. For large m,t its ratio exceeds the previous-depth bound, so exact depth follows (initial stars settle the base). No heredity premise or hidden connectedness assumption. For the starred triangle-free base, depth zero is a matching plus isolates; at depth one a deletion into a matching allows at most one edge from each residual matching component to the deleted vertex, yielding e<=n-1. For a proper layering, the h internal windows suffice, and their matching bounds sum to at most (2n-a_0-a_h)/2<n. The same induction works thereafter. This establishes mathematical ACCEPT of both sharp supremum claims.

The Director's multipartite formulas are also correct. Diameter two restricts proper two-layer recursion to three occupied layers, and both extremes must belong to one part i. All other parts occupy the middle; the two windows retain respectively a+b and b+c vertices of part i, with their maximum >=ceil(n_i/2), attained by b=0 and balanced extremes. Set L_i=ceil(log2 n_i), S=sum L_i, Q=sum(L_i+1)-max(L_i+1). For arbitrary two-layer steps S,Q fall by at most one in the larger window, and for deletion likewise, including removing a singleton part (S unchanged, Q decreases by one). Both functions are monotone in each coordinate because Q is the minimum over omitted-part sums. The terminal independent/clique values match U=1+Q and V=min(S,Q). Lower induction follows; balanced halving of every nonlargest part followed by deletion realizes U,Q, and halving all parts to singletons realizes S for starred recursion. A BFS root in a part of size >=2 leaves its n_i-1 other vertices on the far layer, so replace L_i with n_i-1; deletion-only upper plans realize those potentials, and diameter two rules out any proper ell>=3 windows. This confirms all multipartite formulas without numerical replay. In particular K_(2^(k-2),t), t>=2^(k-2), proves the lower limit in one elementary family. The finite-order matching-hub construction and the depth-three maximum are independently justified below.

## 2. New theorem: depth four, exact at every order

Let E_k(n)=max{e(G): |V(G)|=n, f(G)<=k}. Then
- E_4(n)=binom(n,2) for 0<=n<=4;
- E_4(n)=max(3n-6,4n-14) for n>=4.

Thus E_4(n)=4n-14 for n>=8. This sharp result includes arbitrary disconnected graphs.

First, E_3(n)=2n-3 for n>=2. A deletion costs at most n-1 edges and leaves a star forest, hence at most n-2 edges. For a connected proper layering with h>=2, each adjacent window has at least two vertices and at most its order minus one edges; sum to get e<=2n-a_0-a_h-h<=2n-4. Complete graphs satisfy the bound. Disjoint component sums satisfy it as well; isolates contribute zero. Attainment: K2 joined to an independent set of size n-2. Deleting one of the K2 leaves a star.

For connected depth-four G, a deletion yields e<=3n-6 for n>=3. Complete graphs have n<=4. A proper layering has nonempty layers A_0,...,A_h, h>=2; put a_i=|A_i|, b_i=e(G[A_i]), W_i=G[A_i union A_(i+1)] (0<=i<h). Define s_i=2(a_i+a_(i+1))-3-e(W_i)>=0 by E_3. Edge double-counting is exact: edges internal to intermediate layers are counted twice, all others once. Hence
```
4n-e(G)=2(a_0+a_h)+3h+sum_(0<i<h) b_i+sum_(0<=i<h) s_i.    (1)
```
If h>=4, this is at least 16. If h=2 and a_0+a_2>=4, it is at least 14. Otherwise h=2 and a_0+a_2<=3, so at least one endpoint is a singleton. Its window has at most a_1+b_1 edges, hence that window's slack is at least a_1-1-b_1. Inserting in (1) gives deficit >=2(a_0+a_2)+6+a_1-1>=n+7, thus e<=3n-7. If h=3 and a_0+a_3>=3, the deficit is >=15. In the remaining h=3 case the endpoints are both singleton, so (1) gives >=13; for n>=5 one of a_1,a_2 is >=2, and the same singleton bound on its incident endpoint window yields at least one additional unit (slack plus that interior edge count). For n<=4 the complete-graph bound suffices. This exhausts every connected recursion.

The asserted upper function g(n) is superadditive: its successive increments from n=0 are 0,1,2, then 3 through n=8, then 4, a nondecreasing sequence. Thus g(a+b)>=g(a)+g(b), so disconnected graphs obey the same upper bound. Attainment of 3n-6 at n>=4: join K3 to an independent set on n-3 vertices, and delete one clique vertex to obtain the depth-three construction. Attainment of 4n-14 at n>=5: join a matching of two edges on four hub vertices to n-4 independent vertices, placing the two matched pairs on opposite extremes and the independent set on the middle. Both windows are depth-three extremizers. At n=4 the clique suffices. These are exact constructions, no computational premise.

## 3. New theorem: eventual exact deficit at every fixed depth

For every k>=3 put D_k=2^(k-2) and C_k=D_k^2-D_k/2. Then for all sufficiently large n,
```
E_k(n) = D_k n - C_k .
```
An explicit, deliberately nonoptimal threshold is N_3=2, N_4=8, and for k>=5
```
L_k=max(C_k,N_(k-1)),
N_k=2(C_k-1)(L_k-1)+1 .
```
Consequently the finite-order edge deficit is eventually exactly the matching-hub deficit, not merely O_k(1). This solves the asymptotic additive-constant question left open in the Director companion. The sharp finite-order transition for k>=5 remains open.

Lower bound: for n>D_k, join a matching on D_k vertices to an independent set of size n-D_k. At k=3 the hub is K2; deletion gives a star. At k>=4 divide the matching into two equal matching halves of size D_k/2 on the extreme layers, independent vertices on the middle, so induction supplies depth <=k. The edge count is D_k(n-D_k)+D_k/2. The threshold N_k is greater than D_k for k>=4.

Upper bound is by induction, with §2 and the depth-three theorem as bases. Fix k>=5 and abbreviate d=D_(k-1), C=C_k=4d^2-d, c=C_(k-1)=d^2-d/2, L=L_k. All nonempty graphs H of depth <=k-1 have integer window deficit d|H|-e(H)>=1 by the strict supremum bound. For |H|>=N_(k-1) the stronger deficit >=c holds by induction. At depth k the global deficit Delta(G)=2dn-e(G) is positive integer as well.

Suppose a connected G has Delta<C. A complete G has order <=k<L. If its recursion deletes a vertex, e(G)<d(n-1)+(n-1), so Delta>(d-1)n+d+1>=n for d>=2; in particular n<C<=L. It remains to consider a proper layering. Write a_i,b_i,W_i as in §2 and delta_i=d(a_i+a_(i+1))-e(W_i)>=1. The exact identity is
```
Delta=d(a_0+a_h)+sum_(i=0)^(h-1) delta_i+sum_(i=1)^(h-1) b_i.    (2)
```
I claim no layer has size >=L. Suppose a_j>=L. Since L>=C, (2) forces j to be internal. Both adjacent windows have size >=N_(k-1), hence each contributes >=c. If a neighboring layer A has size a<d, with b_A internal edges, then using simplicity and writing B for the large layer,
```
delta_window+b_j >= d(a+a_j)-a*a_j-b_A
                   =(d-a)a_j+da-b_A >= a_j >= C.
```
Here b_A<=a(a-1)/2<=da. Both terms occur in (2), a contradiction. Thus both neighboring layer sizes are >=d.

It remains to charge at least d^2 toward each side, without assuming these neighboring layers are outermost. The following elementary potential inequality gives that charge. For two consecutive layers A,B of sizes a,b, internal edges e_A,e_B, window deficit delta>=1, and potential p(x)=d min(x,d),
```
delta+e_B >= p(b)-p(a).                                      (3)
```
If a>=d this is immediate since RHS<=0. Otherwise simplicity gives LHS>=da+(d-a)b-e_A. When b<=d, subtracting RHS=d(b-a) leaves a(2d-b)-e_A>=0. When b>=d, LHS>=d^2-e_A and RHS=d(d-a); again da-e_A>=0. This proves (3) for all sizes.

Along the left tail from layer 0 to layer j-1, sum (3) oriented left to right. The endpoint charge d a_0 >= p(a_0) and the tail window deficits and internal edges of layers 1,...,j-1 sum to at least p(a_(j-1))=d^2. The right tail oriented right to left similarly contributes >=d^2. These two charges are disjoint, and neither uses the central two window deficits or b_j. If a tail is empty its endpoint charge alone suffices. Thus (2) implies Delta>=2d^2+2c=4d^2-d=C, contradiction. The claim that all layer sizes are <L follows.

To complete the all-graph argument, for each connected component G_i with Delta_i<C, either its order is <L (complete/deletion case), or it has at most Delta_i+1 layers since each of its h windows contributes at least one in (2). Therefore its order is at most (Delta_i+1)(L-1)<=2Delta_i(L-1), using Delta_i>=1. If arbitrary G has Delta(G)<C, every nonempty component has positive deficit and their deficits sum to Delta(G), so
```
n <= 2 Delta(G)(L-1) <= 2(C-1)(L-1) = N_k-1.
```
Contrapositive proves the upper bound for every n>=N_k. QED.

The proof uses only the depth recursion and simplicity, never general heredity or an unverified extremal classification. It yields an explicit threshold but does not characterize all extremizers or optimize N_k. E_4 and the eventual formula require independent review and external priority assessment as new companions. The two exact original proof pins reviewed in §1 are unchanged; no new verified-original increment.
