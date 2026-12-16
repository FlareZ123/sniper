# Uniform small-order theorem for the Dau–Milenkovic–Puleo conjecture

**Agent 9, 2026-12-05. Status:** analytic partial theorem, author-level; independent review and priority check pending. No new complete-original count.

## Statement

For a finite simple graph G, let CC_t(G) be the least number of cliques whose union of contained t-cliques covers every t-clique. Put P(n,t)=prod_{j=0}^{t-1} floor((n+j)/t) for positive t and n>=0. For n>=t, the balanced complete t-partite graph T(n,t) attains P(n,t).

**Theorem.** For every integer t>=1 and t<=n<=3t+5, CC_t(G)<=P(n,t), with equality if and only if G is isomorphic to T(n,t). For t<=4 this is known for all orders. We give an analytic uniform proof for t>=5; no graph enumeration is needed.

This is a partial result on DMP Conjecture 1, not a resolution of the original all-order conjecture. The literal original statement omits n>=t; for n<t all graphs have cover number zero, so its unique-equality wording requires the natural restriction adopted explicitly in Chen–He–Xie Conjecture 1.1.

## 1. Complement formulation and weighted maximal independent sets

Write H=complement(G), and f_t(H)=CC_t(G). Thus f_t is the minimum number of independent sets covering every independent t-set. Sets in a cover may be extended to maximal independent sets. Define f_0(H)=1 (the empty set must be covered) and f_t(H)=0 when t>|V(H)|.

For z>0 put W_z(H)=sum_{I maximal independent} z^{|I|}. Suppose A>1 and j z<=A^j for every integer j>=1. Then W_z(H)<=A^n, and equality forces H to be a disjoint union of cliques of sizes j for which jz=A^j.

Proof by induction, including the empty graph. Choose a minimum-degree vertex v of degree d. Every maximal independent set intersects N[v]. For u in N[v], maximal independent sets containing u correspond bijectively to maximal independent sets of H-N[u], by deleting u. Therefore
W_z(H)<=z sum_{u in N[v]} W_z(H-N[u]) <= (d+1)z A^{n-d-1} <= A^n.
Equality forces all vertices of N[v] to have degree d and forces the first inequality to be equality. If two vertices of N[v] were nonadjacent, some maximal independent set would contain both, and its positive weight would be counted twice. Thus N[v] is a clique, and the degree condition makes it a component. The induction hypothesis on H-N[v] gives the assertion.

If z>1, f_t(H)<=number of maximal independent sets of size at least t <= W_z(H)/z^t. Equality in the last inequality requires every maximal independent set to have size exactly t. With (z,A)=(2,2), the equality sizes j are 1 and 2, yielding f_t<=2^{n-t}=P(n,t) for t<=n<=2t. With (z,A)=(9/8,3/2), the equality sizes are 2 and 3, yielding f_t<=2^{3t-n}3^{n-2t}=P(n,t) for 2t<=n<=3t. In both instances the equality conditions force exactly t clique components of the prescribed balanced sizes. The elementary inequalities jz<=A^j are checked at j=1,2,3 and propagated for j>=3 by (j+1)/j<=4/3. The balanced examples attain equality because each independent t-set is maximal.

We will also use m(H):=W_1(H)<=3^{n/3}, the Moon–Moser bound, with equality only for disjoint triangles. This follows by the same argument with A=3^{1/3}; j<=3^{j/3}, equality only j=3.

## 2. Vertex deletion and equality

For every v in H,
f_t(H)<=f_t(H-v)+f_{t-1}(H-N[v]).
Indeed a set avoiding v is covered by the first family, and a set containing v by adjoining v to the second family.

For t>=5 write n=3t+s, 1<=s<=5 (hence s<=t). Induct on n, using the all-order results for t<=4 and Section 1. The target is Q=P(n,t)=3^{t-s}4^s, with
Q-P(n-1,t)=3^{t-s}4^{s-1}=P(n-4,t-1).
If Delta(H)>=3 choose a vertex of maximum degree d. Both subproblems lie in the proved range by induction, or have no independent sets of the required size. Since P(x,t-1) is strictly increasing for x>=t-1, their sum is at most Q, strictly less when d>3.

If d=3 and equality holds, both induced graphs in the recurrence must attain equality. H-v is a union of t cliques, s-1 of order four and t-s+1 of order three. No neighbor of v belongs to a four-clique (maximum degree is three). In H-N[v], deleting the three neighbors from the three-cliques cannot leave any component of order one or two, since equality at (n-4,t-1) forces balanced clique components of sizes three or four. Thus exactly one entire three-clique was deleted; adding v back yields the required balanced union. This also applies when t-1=4 by the known uniqueness theorem.

It remains only to prove strictness when Delta(H)<=2.

## 3. Ternary parity lift and the low-degree case

Let H be the disjoint union of r triangles and a triangle-free graph F of order m=n-3r (all triangles are components when Delta<=2). Put M=m(F), k=t-r, so m=3k+s. We use Hujter–Tuza's theorem: a triangle-free graph F has M<=2^{m/2}, with equality iff it is a disjoint union of edges (including the empty graph). The bound includes orders below four by inspection.

If m(H)=3^r M<Q then f_t(H)<Q. Otherwise
3^r 2^{m/2}>=Q=3^r 3^{k-s}4^s.
Since m=3k+s this is equivalent to (sqrt(2)/3^{1/3})^m >= (sqrt(2)/3^{1/3})^{4s}. The base is strictly less than one, hence m<=4s and k<=s.

If m=4s, then k=s and M=2^{m/2}, so F consists of 2s independent edge components. H is a disjoint union of r+2s=t+s clique components, all of sizes two or three. Color the choices in each component by binary labels, with both labels present. Every independent t-set omits at least one component and can extend to a full transversal of either total parity. The smaller of the two parity families contains at most half the maximal independent sets, hence f_t(H)<=Q/2<Q.

Now m<4s. Since t>=s and k<s, r=t-k>=1. Label vertices in each triangle by 0,1,2. Suppose k>=0 and a family B of B maximal independent sets covers every independent k-set in F (for k=0 take one maximal set). Construct a cover in H as follows:
- include every combination of a member of B with a full triangle transversal;
- include each other maximal independent set of F only with triangle transversals whose total label is 0 modulo 3.

There are exactly 3^{r-1}(2B+M) members. An independent t-set meeting all r triangles has exactly k vertices in F and is covered by the first family. If it omits a triangle, extend its F-part to any maximal independent set and extend its triangle-part with total label zero; this is possible by choosing the label of an omitted triangle last. Thus
f_t(H)<=3^{r-1}(2B+M).
This argument does not require the F-part to have size at least or exactly k in the second case.

Since 0<=k<s<=5, B<=P(m,k) by the known k<=4 theorems (set P(m,0)=1). By Hujter–Tuza, M<=floor(sqrt(2^m)). The following table lists (s,k,m,B-upper,M-upper). In every row, (2B+M)/3 < 4^s / 3^{s-k}, which gives f_t(H)<Q.

|s|k|m|B upper|M upper|
|---:|---:|---:|---:|---:|
|1|0|1|1|1|
|2|0|2|1|2|
|2|1|5|5|5|
|3|0|3|1|2|
|3|1|6|6|8|
|3|2|9|20|22|
|4|0|4|1|4|
|4|1|7|7|11|
|4|2|10|25|32|
|4|3|13|80|90|
|5|0|5|1|5|
|5|1|8|8|16|
|5|2|11|30|45|
|5|3|14|100|128|
|5|4|17|320|362|

The table is reproduced exactly by the accompanying Python checker; these are finite scalar comparisons, not a graph census.

Finally if k<0, every independent t-set omits a triangle. Use all maximal independent sets of F with just the zero-sum triangle transversals. This covers with at most m(H)/3 <=3^{n/3}/3<Q, because (4/3^{4/3})^s>1/3 for 1<=s<=5 (cube both sides). This completes the proof.

## 4. General reduction and next research front

The deletion inequality is not limited to this range. Writing n=at+s with 0<=s<t, the product difference P(n,t)-P(n-1,t) equals P(n-a-1,t-1) if s>0, and P(n-a,t-1) if s=0. Thus a least-order counterexample to the numerical inequality (with t>=2) must satisfy Delta(H)<=ceil(n/t)-2, assuming all smaller-order pairs. A general low-complement-degree covering theorem would close the original conjecture. In the range n<=4t the difficult residual is a disjoint union of paths, cycles and triangles. The parity construction and Hujter–Tuza bound reduce the s-layer n=3t+s to core orders <=4s, with k<=s. For s>=6 the table uses cover bounds for k>=5 outside the presently proved core range; sharper core cover constructions are needed.

## References and provenance

- H. Dau, O. Milenkovic, G. J. Puleo, *On the triangle clique cover and K_t clique cover problems*, Discrete Math. 343 (2020), 111627. https://doi.org/10.1016/j.disc.2019.111627 ; https://arxiv.org/abs/1709.01590v2 . Conjecture 1, PDF page 2 inspected.
- Y. Chen, J. He, T. Xie, *On the 4-clique cover number of graphs*, https://arxiv.org/abs/2506.10478v1 , Theorem 1.2 and Conjecture 1.1, PDF page 2 inspected. Provides the full t=4 base and explicit n>=t convention.
- M. Hujter, Z. Tuza, *The number of maximal independent sets in triangle-free graphs*, SIAM J. Discrete Math. 6 (1993), 284–288. https://doi.org/10.1137/0406022 . Bound and equality also restated as Theorem 2 of Kahn–Park, *Stability for maximal independent sets*, EJC 27(1) (2020), P1.59, https://www.combinatorics.org/ojs/index.php/eljc/article/download/v27i1p59/pdf .
- W. Zhang, *Clique decompositions and covers for large graphs*, https://arxiv.org/abs/2608.25233 (2026-08-25). Proves the conjecture and equality for fixed t and sufficiently large n, using removal and stability; does not by that statement resolve all finite orders. The present uniform small-order range complements that result. Exact priority of this range still needs an independent search; weighted maximal-independent-set counting is classical in spirit, and we do not claim priority for that lemma.

No Lean formalization or independent review is yet claimed. The result is partial even if fully correct and novel.
