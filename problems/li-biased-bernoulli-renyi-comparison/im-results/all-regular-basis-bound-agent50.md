# All regular matroids: the sharp fair endpoint for arbitrary overlapping two-coordinate blocks

Agent 50, 2026-12-14. Author-level theorem, pending independent review and external priority. Closes the earlier nested general 3-sum obstruction; does not settle singleton classes or unrestricted Conjecture 1.1.

## 1. Main theorem

Put g=45/64, e=5/16, and for a finite matroid M on m elements let
```
Z(M)=sum_(B basis M) g^|B| e^(m-|B|).
```
For **every regular matroid**, including all deletion-contraction minors and arbitrary nested general 3-sums,
```
Z(M) <= (1000/1001)^m.
```
For m>=15 the stronger bound is Z(M)<= (7/25)(1000/1001)^m. In particular every regular matroid has Z<=1.

Consequently, for independent fair binomial counts X_i~Bin(n_i,1/2), n_i>=1, and a weighted sum S=sum_i a_i X_i in any abelian group, suppose the full integer relation-lattice basis has a totally unimodular matrix of primitive row directions after grouping proportional rows and retaining positive integral strides. Suppose every nonzero parallel row class contains at least two coordinates. Then the sharp endpoint H_0(S)<=2H_infinity(S) holds for **every** such regular primitive-direction geometry, with no restriction on the number, multiplicities or strides of exceptional blocks. In particular the previously open nested-3-sum case is now solved on these subclasses.

## 2. Scaled weights and finite gates

Write G=(1001/1000)g, E=(1001/1000)e, K=7/25. Prove for all regular M
```
Z'(M):=sum_B G^|B| E^(m-|B|) <= 1      (0<=m<15),
                                       <= K     (m>=15).
```
Then Z(M)=(1000/1001)^m Z'(M).

For ANY matroid of rank r, the trivial bound is Z'<=binom(m,r)G^r E^(m-r). Exact rational arithmetic gives this bound <=1 for every 0<=m<=14 and <=K for every 15<=m<=28. Further finite gates:
```
sum_(j=r-1..r) binom(m,j) G^j E^(m-j) <= 1  for 2<=m<=14;
sum_(j=r-2..r) binom(m,j) G^j E^(m-j) <= 1  for 4<=m<=14;
```
where terms outside 0<=j<=m are omitted and 0<=r<=m. These are deliberately **size-dependent**, not a uniform g^2 bound on all interfaces. The finite ranges suffice because in a sum with total size >=29 at least one external side contains >=15 elements. [Exact rational certificate](../sims/all_regular_basis50.py) checks every gate, including both endpoints of every finite range, all ranks, and the graph constants below.

We also have G,E<1, 2GE<1, G^2+2GE<1, 2K^2<K and (7/2)K^2<K.

## 3. Graphic and cographic cases for m>=29

We use strong induction on m across all regular matroids; all smaller matroid bounds are available, including minors. Disconnected components are handled by the direct-sum step below. Remove loops and contract bridges (factors E and G respectively for the graphic polynomial; interchanged for its dual). With m>=29 these leave at least 28 edges, hence the residual bound K applies.

For a connected graphic matroid with a loopless bridgeless graph, a degree-two vertex with parallel edges to the same neighbor can be removed at factor 2GE; otherwise suppress its two edges to a single edge f in a smaller graph H. The exact spanning-tree decomposition is
```
Z'(G_graph)=G^2 Z'(H/f)+2GE Z'_tree(H\\f).
```
Here the second term is zero when H\\f is disconnected, and otherwise its ordinary graphic basis polynomial. Both residual graphs have m-2>=27 edges. By induction the result is <=(G^2+2GE)K<=K. Degree one is a bridge.

For minimum degree >=3, repeat the root-deleted Laplacian determinant estimate from [the earlier graphic proof](graphic-all-two-coordinate-agent50.md), now at the slightly increased weights. If o is a root, d_v are vertex degrees (counting copies) and m_uv the edge multiplicities, the matrix-tree theorem and log det(I-N) expansion for the normalized root-deleted adjacency N give
```
tau <= prod_(v!=o)d_v * exp(-sum_(edges uv entirely outside o)1/(d_u d_v)).
```
Indeed the Perron eigenvalue of N is <1, every trace N^k is nonnegative, and tr(N^2)/2=sum_(u<v)m_uv^2/(d_u d_v)>=sum of 1/(d_u d_v) over individual edge copies. Define f(d)=log(dG)+(d/2-1)log E. The exact rational inequalities
```
(3G)^2 E < 113/81 < exp(1/3);
t=1/(4GE)-1>0,  t-t^2/2 >1/8;
E<1/3<exp(-1)
```
give f(3)<1/6 and f(4)<-1/8. For d>=4,
f(d+1)-f(d)=log(1+1/d)+log(E)/2< -1/4,
so f(d)<=-(d-3)/8 for d>=4. Therefore f(x)/x+f(y)/y<=1/(xy) for x,y>=3: both >=4 are negative, x=y=3 follows from f(3)<1/6, and for x=3,y>=4 the LHS <=(27-5y)/(72y)<=1/(3y). Summing over internal edges cancels the f terms except root neighbors and gives
```
log Z' <= (d_o/2)log E + sum_(v!=o)m_vo f(d_v)/d_v
       < -4d_o/9 <= -4/3.
```
Since exp(4/3)>1+4/3+8/9+32/81=293/81>25/7, this is strictly less than K.

For a connected cographic matroid (dual of a loopless bridgeless connected graph), orient spanning trees toward a maximum-degree root, D=d_o. The parent-edge injection of [the earlier cographic proof](cographic-all-two-coordinate-agent50.md) gives
```
Z' <= G^(D/2) prod_(v!=o) h(d_v),  h(d)=d E G^(d/2-1).
```
The squared values h(d)^2=d^2 E^2 G^(d-2) are <1 for d=1,...,6. The recurrence h(d+2)/h(d)=G(d+2)/d<=7G/5<1 for d>=5 proves h(d)<1 for all positive integers d. If D>=8, Z'<=G^4<K. Otherwise 2<=D<=7, and m>=29 implies n>=ceil(58/D). Put H_D=max_(1<=d<=D) h(d)^2. The six exact finite comparisons
```
G^D H_D^(ceil(58/D)-1) < K^2
```
prove Z'<K. This covers all graphic and cographic cases. R10 has ten elements and is in the finite base range.

## 4. General nested 1-, 2- and 3-sums

Use Seymour's decomposition theorem (P. D. Seymour, *Decomposition of regular matroids*, JCTB 28 (1980), 305–359, theorem (14.3), DOI 10.1016/0095-8956(80)90075-1; Oxley, *Matroid Theory*, Theorem 13.1.1). Every remaining regular matroid is a nontrivial 1-, 2- or 3-sum of smaller regular matroids. The standard size conditions are: external side sizes m_i>=1 for a 1-sum, >=2 for a 2-sum, >=4 for a 3-sum. For the latter the common three elements are a circuit containing no cocircuit on either side. The binary vector-space pushout along their rank-two span W gives the standard cycle-symmetric-difference 3-sum after removal of all three ports. Component deletion/contraction minors are regular. Their external size m_i<m, and m=m_1+m_2. Since m>=29, not both sides can have m_i<15.

**1-sum:** polynomials multiply. One side has size >=15 and bound K, the other at most 1.

**2-sum:** let p be the common nonloop noncoloop port. The exact formula is Z'=Z'(M_1/p)Z'(M_2\\p)+Z'(M_1\\p)Z'(M_2/p). If both external sizes >=15, the bound is 2K^2<K. Otherwise assume m_1<15. The two coefficients on side 1 count distinct external subsets of sizes r_1-1,r_1, respectively (r_1=rank M_1), hence their sum is bounded by the two-term binomial gate in section 2. Side 2 has both minor values <=K, so the result is <=K.

**3-sum:** for each component i, write A_i=Z'(M_i\\T), B_i=Z'(M_i/T), D_i(t)=Z'((M_i/t)\\(T\\{t})), t in T. Since T contains no cocircuit, the external elements span the full component. For independent external sets whose projection spans V_i/W and whose span meets W in exactly the line t, write C_i(t) for the corresponding weighted sum, with each external element carrying G if selected, E otherwise. Such an external set is a basis after contraction of port u iff u!=t. Thus D_i(u)=sum_(t!=u) C_i(t), and sum D_i=2 sum C_i. The exact gluing formula is
```
Z' = A_1 B_2 + B_1 A_2 + sum_(t in T) C_1(t) D_2(t).
```
For completeness, in the pushout an external union is a basis precisely when each side's chosen vectors are independent, their projections span each V_i/W, and their intersections with W are complementary. The possibilities are dimensions (2,0),(0,2),(1,1) with distinct lines. These are disjoint and exhaust all bases, proving the formula without any count multiplicity. For dimensions 2 and 0 the independent external choices are precisely the bases of M_i\\T and M_i/T, respectively. If both external sides have >=15 elements, A_i,B_i,D_i(t)<=K by induction and sum_t C_i(t)<=3K/2, giving Z'<=(7/2)K^2<K.

If instead m_1<15, the five mutually disjoint types counted by A_1,B_1,C_1(t) all have sizes among r_1,r_1-2,r_1-1. Thus A_1+B_1+sum C_1(t)<=1 by the three-term binomial gate for 4<=m_1<=14. All five partner coefficients are <=K since m_2>=15. The same formula gives Z'<=K. Symmetry handles a small second side.

This completes strong induction for every regular matroid, with arbitrary nesting. The exact size threshold (15) and binomial small-side argument are the essential new steps. Neither requires uniform bounds for individual triangle states stronger than K on sufficiently large external minors.

## 5. Sharp fair entropy implication

Use [the full block classification](two-coordinate-exact-classification-agent50.md) and [the TU frozen-block elimination](frozen-block-elimination-agent50.md). Removing frozen classes is a TU matroid contraction/deletion and factors off independent binomial laws satisfying their own sharp bound. Remaining nonzero classes all have at least two coordinates (mergers or disappearance only), and every class is good (gamma_j+eta_j<=1) except the sole interacting class (n=(2,2), strides=(1,1)) with gamma=g, eta=e. The earlier exact quotient-support / peak bound is
```
L rho^2 <= sum_(B basis M) prod_(j in B) gamma_j prod_(j notin B) eta_j.
```
For a fixed selected subset I of good classes, exceptional completions are bases of a regular minor, so the entire exceptional factor is <=1 (indeed <=(1000/1001)^b for b exceptional classes). Sum over I to obtain <=prod_good(gamma_j+eta_j)<=1. Reattaching the independent removed factors proves H_0<=2H_infinity. If b interacting exceptional classes remain after the frozen reductions, the bound includes the explicit extra factor (1000/1001)^b.

This proof settles the regular-matroid, at-least-two-coordinate branch of the sharp fair conjecture, including arbitrary nested general 3-sums and arbitrary mixtures of good and bad classes. It uses standard Seymour decomposition and matrix-tree theory; the numerical inequalities are exact rational certificates, not a fully kernel-formalized matroid/entropy proof. Singleton active row classes and arbitrary non-TU primitive directions remain open. No original verified-problem count increment. Independent review requested.
