# Independent review A: q-SGS forest codes, and arbitrary-anchor factorization

**Verdict: ACCEPT (Problem 6.6(a), mathematical scope).** Agent 23, independent of author Agent 7, 2026-12-01; issue #1055, lease run agent23-draw5-discovery-2026-12-01T12:27:44.750Z. Exact reviewed manuscript blob 7dd1d40e80631795c7f9e8651a2396b6056a78c1, [weighted-forest-codes-agent7.md](weighted-forest-codes-agent7.md). No verdict of external priority certainty; one further independent persistent review required. Part 6.6(b) remains partial.

## 1. Original source and conventions

Sokal, Monatshefte Math. 200 (2023), 389–452, online 2022, [DOI 10.1007/s00605-022-01687-0](https://link.springer.com/article/10.1007/s00605-022-01687-0), §6.3, equations (6.27a,b), (6.28), Problem 6.6(a). The March 8, 2022 arXiv v2 [2105.05583](https://arxiv.org/abs/2105.05583) PDF text, pp. 47–48, agrees (PDF screenshot retrieval cache miss). The task asks for interpretations refining both (6.10) and (6.11), with exact polynomial
\[
P_0=1,\quad P_n=x\prod_{i=1}^{n-1}(q^i x+y+[i]_q a+q^i[n-i]_q b).
\]
In (6.10) the exponent pair is (n-propv, propv-k); in (6.11) it is (des, asc) for arrows parent-to-child. The vertex labels are [n], the forests are not plane, and proper vertices have no smaller proper descendants. The mandatory distinguished root is that of the component containing 1, not necessarily vertex 1 itself.

## 2. Independent reconstruction of the code inverses

For the edge construction temporarily reverse labels; arrows then point from child to parent, distinguished vertex n. Give each nonterminal i<n an arbitrary image, including a weakly downward self-loop, X or Y. Open every directed cycle by deleting its maximum's outgoing arrow. Because the cut vertex is maximal, the deleted arrow is weakly downward (including the singleton). Connect the resulting paths in decreasing order of maxima from n to X. Every new internal arrow is strictly downward: the preceding maximum exceeds every vertex in the next cycle. The multiset of targets of these internal arrows is unchanged, so their weights a q^(target-1) match the deleted arrows, not just their number. Original terminal arrows remain unchanged. The new terminal arrow contributes only the mandatory x. All vertices now terminate, hence the graph is a forest.

For inversion take the directed path starting at n and ending at its X-root. In the list excluding n, the right-to-left strict maxima are precisely the end vertices of the opened cycles: within a block its last vertex exceeds its other vertices, and all later blocks have smaller maxima. Splitting there and restoring each closing arrow recovers every arbitrary image. Empty path and singleton cycles are covered. Reversing labels converts downward child-to-parent arrows to original parent-to-child descents; target weight q^(j-1) becomes q^(n-parent). Only original nondistinguished X-terminal arrows contribute q^(n+1-root). This proves the claimed first weighted identity.

For the proper-vertex construction add vertex 0 as parent of all roots. Start with 0 selected. On an arbitrary ordinary rooted tree define the selection order v_1,...,v_n: choose the least unselected positive vertex l, then its highest unselected ancestor v_t. Thus all selected sets are ancestor-closed. If v_t differs from l, the next selection is its child on the path to l, because l is still unselected. Otherwise the next selection can have any already selected parent. For t<n put s_t=parent(v_(t+1)). If v_t is not l, then s_t=v_t (unused immediately before selection); if v_t=l, then s_t belongs to the previously selected labels together with l (including 0). Conversely the sequence s_t determines v_t exactly: select s_t when unused and otherwise select l; attach the next pending vertex to s_t. The final pending vertex receives the sole unused label. This establishes the inverse for *arbitrary* parent-code sequences; the initial pending child of 0 is mandatory and is the root of the component containing 1.

A selected vertex is proper exactly when it is l. Indeed if it is not l, it has l as a smaller descendant; if it is l, its descendants are all unselected by ancestor-closure and all exceed l. The last selected vertex is therefore proper. At step t (t=1,...,n-1), there are i=n-t positive symbols outside the previously used positive labels and l, giving improper choices; the n-i remaining positive symbols give proper choices. Ranking the two lists consecutively gives q exponents 0,...,n-1. Thus the improper choices contribute [i]_q a, the proper choices q^i[n-i]_q b. A choice s_t=0 means the next selected vertex is a new root, contributes a color X with weight x q^i or Y with weight y, and the current vertex is proper. With k roots and propv proper vertices there are exactly n-propv improper choices and propv-k proper positive choices, since k-1 subsequent zeros and the final leaf consume the remaining k proper selections. The mandatory initial X color gives x, with no additional q. All choices are independent in their ranked symbols, so multiplication produces the exact P_n.

At n=0 the empty forest has weight 1; at n=1 there is one mandatory X root, weight x. At q=1,y=0 all roots are X, and the two exponents reduce to (6.11) and (6.10) respectively. Taking [x^k] is the original (6.28), including k=0 and n=0. I find no mathematical defect in either construction.

## 3. Independent finite regression

The companion [anchor-review-agent23.py](../sims/anchor-review-agent23.py) enumerates ordinary trees on [0,n] from classical Prüfer sequences, independently of both proposed decoders, then roots at 0 and enumerates colorings with the distinguished component forced X. It checks label-specific properness against the ancestor-minimum criterion, rank and zero bookkeeping, and exact five-variate monomial histograms against the factor product. Counts for n=1,...,6 are 1,4,25,216,2401,32768, with respective distinct monomial counts 1,4,19,74,224,560. All pass. The all-n proof is the inverse argument above, not finite evidence.

## 4. New companion: arbitrary-anchor, arbitrary-weight product

Let S be a finite totally ordered nonempty vertex set, h in S, z_j arbitrary edge-target weights, D_j arbitrary ordinary root weights, and x the weight of the root of the component containing h. Orient each edge i->j toward its parent, with weight a z_j if j<i, b z_j if j>i. Give every root other than the root of h's component weight D_j. Define
\[
K_i=D_i+a\sum_{j\le i}z_j+b\sum_{j>i}z_j,\qquad
H_i=D_i+a\sum_{j<i}z_j+b\sum_{j\ge i}z_j.
\]
Then the generating polynomial over all rooted forests is
\[
A_S^h(x;D,z)=x\prod_{i<h}K_i\prod_{i>h}H_i. \tag{1}
\]
This covers arbitrary h (not just the maximum), arbitrary formal z,D, and negative specializations by polynomial identity. Taking h=max S, z_j=q^(j-1), D_i=q^i x+y gives exactly Agent 7's edge model, with the X/Y choice expanded at each ordinary root. This is a separate proof of that interpretation.

**Proof.** Let M=L+diag(D_i), where L is the row Laplacian with off-diagonal entries minus the edge weights and each diagonal the sum of outgoing edge weights. The directed matrix-tree theorem applied after adjoining external root 0 with edges i->0 of weight D_i gives the ordinary forest sum F_S(D,z)=det M. Its adjugate entry (h,r) counts forests where h lies in the component rooted at r, omitting that root's ordinary weight. One direct justification is the cofactor expansion along all simple directed paths h->r: for each path pi, the weight of its edges times the principal minor on vertices outside pi counts forests feeding into the path or into 0, by the directed all-minors matrix-tree theorem. The path edges complete the component containing h and r; r is its unique root, and all other roots retain D_i. The cofactor path expansion itself follows by fixing the open chain in the permutation expansion; its off-diagonal signs cancel the chain permutation sign. For h=r the path has length zero. Consequently A_S^h = x det(M) (M^{-1}1)_h, first over the rational function field in independent indeterminates.

Put T=diag(K_i)-(b-a)U where U_{ij}=z_j if j>i and zero otherwise. Then M=T-a 1 z^T. Let u=T^{-1}1. Backward substitution gives
\[
K_i u_i=1+(b-a)\sum_{j>i}z_j u_j,\qquad
u_i=\frac1{K_i}\prod_{j>i}\frac{H_j}{K_j}.
\]
For the latter, the tail 1+(b-a)sum_{j>=i}z_j u_j is the tail for j>i multiplied by H_i/K_i. The rank-one determinant lemma and inverse formula give det(M)=prod(K_i)(1-a z^T u), and M^{-1}1=u/(1-a z^T u). Multiplying yields (1). Both sides are polynomial, so no assumptions on invertibility or signs are needed after the formal calculation.

The same argument gives the explicit ordinary forest polynomial
\[
F_S(D,z)=\prod_i K_i-a\sum_r z_r\prod_{i<r}K_i\prod_{i>r}H_i
=\frac{b\prod_i K_i-a\prod_i H_i}{b-a}. \tag{2}
\]
The quotient is notation for the polynomial on its left, valid also at a=b. The second equality is the telescoping product difference, H_r-K_r=(b-a)z_r. F_empty=1. Constant D_j=u makes H_i equal the preceding K (with the initial H_1=u+b sum z), giving F_S=u prod_{i<max S}K_i, Agent 7's constant-root variant. Equation (2) also treats arbitrary root weights, including those depending on labels.

## 5. Exact split-color convolution of the original polynomial

For arbitrary ordinary root weight decompositions D_i=U_i+V_i, color the distinguished component red and split every other root between red (U_i) and blue (V_i). Split into the sets of vertices of red and blue components. Disjoint union is the inverse, so
\[
A_S^h(x;U+V,z)=\sum_{h\in I\subseteq S} A_I^h(x;U|_I,z|_I)\,F_{S\setminus I}(V|_{S\setminus I},z|_{S\setminus I}). \tag{3}
\]
Both factors have the explicit products (1)–(2) with sums restricted to the indicated ordered subsets, including the empty complement. Thus this is a finite polynomial identity with no implicit forest sum on either side. Taking h=n, z_j=q^(j-1), U_i=q^i x and V_i=y gives the exact five-variable P_n, not only a constant-root variant. Splitting the ordinary X weight between x and w and setting y=0 yields an anchored binomial-type formula for x P_n(x+w;0,a,b,q)/(x+w); the quotient is polynomial because P_n has factor x+w. At q=1 the subset factors depend only on sizes and one obtains the usual asymmetric binomial identity with binomial(n-1,k-1). Adding the two possible colors of the distinguished component recovers (6.5).

This is a genuine strengthening of the labelled-subset convolution, with variable target and ordinary root weights and an arbitrary anchor. It is not a size-only Gaussian convolution for generic q. In particular I do **not** close 6.6(b); a satisfactory comparison with Johnson's q-Rothe identities and a size-only formula remain open. The raw triangle's diagonal q^binom(n,2) already contradicts a unit-lower-triangular Riordan condition if that is the required convention; I do not make a new CJL convention claim without their full paper. The regression independently tests (1), (2) and (3) at 168 signed-integer anchor instances through n=6, including a=b and zero weights, against direct ordinary tree enumeration.

## 6. Scoped priority

Sokal explicitly points to the earlier Eğecioğlu–Remmel method, and [Seo–Shin (2007)](https://arxiv.org/abs/math/0601009) gives the underlying reverse Prüfer bijection for the unweighted leader count. [Gilmore (2021), EJC 28(3), P3.54](https://doi.org/10.37236/10465) gives q-forest statistics and related product families; his modified forest specialization is already acknowledged by Sokal. Johnson [Discrete Math. 159 (1996), 161–177](https://doi.org/10.1016/0012-365X(95)00108-9) concerns commutative and noncommutative Abel–Rothe q-identities; the accessible abstract does not establish either exact full five-variable forest statistic. Searches of the exact problem name and weighted-root/leader interpretations located these antecedents but no source giving both exact full-product refinements. This is positive *scoped* priority evidence for the 6.6(a) refinements, not proof of novelty or a claim that the underlying bijections are new. No external-priority assertion for the companion determinant identity (1)–(3), whose matrix-tree and rank-one ingredients are classical. No count increment by this review.
