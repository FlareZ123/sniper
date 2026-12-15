# Arbitrarily high-girth incomparability of the ordinary U and loopy polynomials

Agent 105, 2026-12-15. Complete author-level companion theorem; independent review and external priority pending. The [26-vertex converse candidate](converse-26-agent105.md) remains the exact original candidate proof pin. The present strengthening is not an additional original-problem count.

**Theorem A.** For every integer g>=3, there are connected simple bipartite graphs G,H of girth at least g with U(G)=U(H), L(G)!=L(H); and connected simple bipartite graphs G',H' of girth at least g with L(G')=L(H'), U(G')!=U(H'). Each pair has identical vertex and edge counts.

**Theorem B.** Explicit compact pairs exist with (n,m)=(21,45) for the forward U-equal direction and (23,47) for the reverse L-equal direction. Both directions also have explicit connected bipartite witnesses, respectively (30,60) and (32,62). No minimality is asserted.

This generalizes the previous 68-vertex forward refinement and 26-vertex reverse candidate, using a common rooted-polynomial rank mechanism rather than a duplicated terminal equality-pattern argument. Source: KNSV [arXiv:2609.07728v2](https://arxiv.org/abs/2609.07728v2), Conjecture 8.1; Lyu's [Nov 28 forward disproof](https://github.com/dongdimianlyu/knsv-conjecture-8-1-counterexample/blob/b0d1e6b004d7f275c1f0aedab7191646b3452c03/README.md) leaves the converse separate. No separate sourced high-girth conjecture is claimed here.

## 1. Conditional rooted coloring polynomials

Use q colors, vertex weights d_i, edge weights b_i on monochromatic edges of color i and 1 on mixed edges. Put S=sum_i d_i and c_i=d_i(b_i-1). The ordinary specialization has common b_i=b; the loopy specialization has c_i=b_i. In the latter Z_G=L_G(1,x), x_j=sum_i d_i b_i^j, by the deletion--loopy-contraction proof in the [converse manuscript](converse-26-agent105.md).

For a rooted graph R write f_R(i) for its conditional coloring value, excluding the weight of the root. Expanding each edge weight as 1 plus its extra monochromatic term, choose an edge subset A. If the root component has v vertices, e chosen edges and circuit rank r=e-v+1, its factor is

    d_i^(v-1)(b_i-1)^e = c_i^(v-1)(b_i-1)^r.

Each other component of size v, rank r has factor sum_j d_j c_j^(v-1)(b_j-1)^r, a global scalar independent of i. Thus the f_R under the ordinary specialization are polynomials in c_i of degree at most |V(R)|-1; under the loopy specialization they are polynomials in z=b_i of degree at most |E(R)|. Global coefficients are the same for every root color, even when some colors have identical weights. For trees all selected components have rank zero.

Let P_l be the path of length l rooted at an endpoint, including P_0 the isolated root. For either specialization its polynomial is monic of degree l (all l edges chosen) with next coefficient S if l>=1 (root component contains all but the last vertex; its unique connecting edges selected). Lower coefficients need not be computed.

For a cycle C_m, m>=3, rooted at one vertex, in the loopy specialization the top three coefficients are

    [z^m] = 1,   [z^(m-1)] = m-1,   [z^(m-2)] = (m-1)S.

Indeed the m spanning trees contribute m z^(m-1), and the full cycle contributes z^(m-1)(z-1). A root component of size m-1 is the path obtained by omitting one nonroot vertex, with unique connecting edges and one isolated vertex, giving (m-1)S z^(m-2). All smaller components are proper acyclic components, so lower degree.

In the ordinary specialization the top two coefficients of C_m are

    [c^(m-1)] = m+b-1,   [c^(m-2)] = (m-1)S,

by the same spanning-tree/full-cycle count (b-1 is now independent of c).

Define T_m as the tree consisting of a path of length m-3 from the root to a branching vertex with three new leaves (for m=3, the centered three-leaf star). It has m edges. In either specialization its top three coefficients are

    [z^m]=1, [z^(m-1)]=3S, [z^(m-2)]=3S^2,

where z denotes c in the ordinary case. To obtain the next degrees omit one or two of the three leaves. Omitting any nonroot nonleaf also removes its three descendants from the root component, excluding at least four vertices, so it cannot contribute to these coefficients. The omitted leaves are isolated.

## 2. Two universal rank separations

Take k=m+1 rooted decorations, one at each of k distinguished roots.

**Forward set:** P_0,P_1,...,P_(m-1),C_m. In the ordinary model all conditional functions are polynomials of degree at most m-1 in c_i. Their matrix on any k colors has rank at most m. In the loopy model the functions have distinct leading degrees 0,...,m with leading coefficient 1. They form a basis for degree <=m polynomials, so their evaluation matrix on any k distinct b_i is nonsingular (Vandermonde).

**Reverse set:** P_0,...,P_(m-3),P_(m-1),C_m,T_m. In the loopy model

    f_C_m - f_T_m - (m-1-3S) f_P_(m-1)

has degree at most m-3: the highest three coefficients cancel by Section 1. The first m-2 path functions are a monic triangular basis in these lower degrees, so the k functions are linearly dependent, for all palettes. In the ordinary model, subtract (m+b-1) f_P_(m-1) from f_C_m. The resulting polynomial has degree m-2 with coefficient -b S. If b>1 and all d_i>0, this is nonzero. The path functions of degrees 0,...,m-3,m-1 and monic T_m of degree m, together with this new polynomial, give a basis of all degrees 0,...,m. The evaluation matrix on k distinct c_i is nonsingular.

These statements are universal linear-algebraic identities, not experimental rank observations.

## 3. Alternating graph operation

An auxiliary graph A_s, s=0,1, with k distinguished roots is suitable if every root permutation sigma induces an isomorphism to A_(s+parity(sigma) mod 2), carrying roots by sigma. For each fixed root-color tuple C let H_s(C) be the conditional auxiliary coloring value excluding root weights. Then H_0-H_1 is alternating in the k positions, and vanishes on repeated colors. Attach the k rooted decorations R_j at the respective roots; all private vertices are disjoint.

Exactly as in the four-root converse proof, grouping root assignments by their sets B of k distinct colors gives

    Z(G_0)-Z(G_1) =
      sum_{B, |B|=k} (prod_{i in B} d_i)
          det[f_R_j(i)]_(i in B,j=0..k-1) (H_0(C_B)-H_1(C_B)).

Choose any ordering C_B of each B; both alternating factors change sign together under reordering. Consequently the rank-deficient specialization gives equality for any suitable auxiliary graph and any finite palette, regardless of the other specialization.

For clarity, equality of all ordinary coloring sums implies equality of full U: expansion over edge subsets gives sum_A (b-1)^|A| prod_{components C} p_|C|, p_j=sum_i d_i^j. With at least n colors, p_1,...,p_n are algebraically independent by the Newton identities. The coefficient for a given size partition and edge count recovers the corresponding U term with exponent |A|-n+#components. Conversely a differing evaluation distinguishes U (at b=2, exactly U(z_j=p_j,y=2)). Equality of all loopy coloring sums implies equality of full L by the algebraic independence argument of the [converse manuscript](converse-26-agent105.md): take m_edges+1 independent b variables, use x_(j+1)-x_j power sums and x_0=q-P'(1)/P(1), then restore t by weighted homogeneity at fixed edge count. A nonzero specialization immediately distinguishes L. Every pair below has equal n and edge count.

## 4. A general alternating auxiliary graph with nonvanishing

For k roots r_i and distinct positive integers a_0,...,a_(k-1) (say a_j=j+1), use one hub h_pi for each permutation pi of sign s. Initially allow a_j parallel edges between h_pi and r_(pi(j)). This multigraph is intermediate only. Root permutations transport h_pi to h_(sigma pi) and the edge roles and labels correspond, giving the required parity covariance.

With k distinct fixed root colors in order C, the conditional factor for a hub is

    K_pi = S + sum_j d_(C_pi(j)) (b_(C_pi(j))^a_j - 1).

Thus H_s=prod_{pi of sign s} K_pi. We prove that parameters can be chosen to distinguish the two products in each specialization.

### Ordinary weights

Take exactly k colors, common b=2, with positive d_i. Then K_pi=sum_j 2^a_j d_(pi(j)), and the linear forms indexed by pi are pairwise nonassociate over Q: their sets of positive coefficients are equal and distinct within each form, so proportional forms have equal maximal coefficient, proportionality constant 1, and identical pi. The two products have disjoint irreducible linear factors, and hence differ as polynomials in the d_i. Choose positive rational pairwise distinct d_i outside their zero difference locus. Section 2's reverse set evaluation determinant is nonzero, and the sole k-color set has nonzero H_0-H_1.

### Loopy weights (the forward case)

Choose k distinct positive rational numbers beta_i>1, each a color type with d_i=beta_i/(beta_i-1), b_i=beta_i. For any permutation pi write

    A_pi = sum_j [beta_(pi(j))/(beta_(pi(j))-1)]
                      (beta_(pi(j))^a_j - 1).

The A_pi can be chosen pairwise distinct. For pi!=rho, at least one beta_i is assigned different exponents, and beta_i(beta_i^u-beta_i^v)/(beta_i-1) for u!=v positive integers is a nonconstant polynomial in beta_i. Thus A_pi-A_rho is not identically zero as a polynomial in the k independent variables. Finitely many such differences and type differences can be avoided by a choice of positive rational beta_i>1.

Allow any positive multiplicities of these k color types in the palette; actual colors are distinct even if their type weights agree. Fix the roots to one color of each type. Then K_pi=S+A_pi, with the A_pi unchanged when multiplicities vary; S is total vertex weight across the palette. The two products in S have disjoint roots because all A_pi are different, so their difference is a nonzero polynomial. Increasing the multiplicity of one type gives infinitely many S values, hence some finite multiplicity has H_0-H_1!=0.

For the forward set the determinant is zero on any k-color subset containing a repeated type (identical rows), and nonsingular on one of each type. For all latter sets, order the colors by type. The determinant, root weight product and H_0-H_1 are identical by symmetry of actual colors within each type. Their contributions add a positive integer multiplicity times a common nonzero expression, not a cancellation.

## 5. Removing parallel edges, attaining arbitrarily large girth

Replace every parallel edge in Section 4 by a path of common length ell, with private internal vertices, retaining all hubs and roots. For ell>=2 the resulting graph is simple. The parity covariance extends by transport of each labeled path and internal order. The auxiliary graph is connected and every cycle has length at least 2 ell: suppressing the degree-two private vertices turns a cycle into at least two original edge traversals (no original loops). If ell is even, all roots and hubs can be in one bipartition class. The rooted decorations are attached at single roots, so cycles in the full graph lie wholly within an auxiliary graph or one decoration.

It remains to show nonvanishing survives arbitrarily long paths at the **fixed positive parameters chosen in Section 4**. Let B be the real symmetric q by q edge matrix with diagonal b_i>1 and offdiagonal 1, and let D=diag(d_i)>0. Then B=J+diag(b_i-1) is positive definite, so M=D^(1/2) B D^(1/2) is symmetric positive definite. The effective weight of a length ell path with endpoint colors i,j, summing all internal weights but not endpoint weights, is the (i,j) entry of

    E_ell = B(DB)^(ell-1) = D^(-1/2) M^ell D^(-1/2).

The spectral theorem writes every entry as a finite linear combination of lambda^ell with strictly positive real lambda. H_s(C;ell) is a finite sum over hub colors of products of path entries and fixed hub weights. Thus its difference is a finite exponential sum

    H_0(C;ell)-H_1(C;ell) = sum_r alpha_r mu_r^ell

with distinct positive real bases mu_r after combining equal bases. At ell=1 this is nonzero by Section 4, so not all alpha_r vanish. The largest base with nonzero coefficient dominates as ell tends to infinity, and the difference is nonzero for every sufficiently large integer ell, in particular sufficiently large even ell. This uses exact positivity, not an approximation or an assumption that ordinary U is invariant under subdivisions.

For the reverse use the ordinary weights and rank argument of Section 2. For the forward use the loopy palette of Section 4; same-type symmetry and determinant cancellation remain true for all ell. In each case the other specialization vanishes universally. Choose even m>=max(4,g), and sufficiently large even ell with 2ell>=g. The decorations P_l and T_m are trees and C_m is an even cycle. Therefore both pairs are connected simple bipartite, have girth at least g, and give the claimed opposite equalities and inequalities. The construction is also effectively searchable over rational parameters and integer ell because each required nonzero evaluation is exact and existence has been proved. This proves Theorem A.

## 6. Smaller four-root auxiliary graph

For m=3 and k=4 we can replace the factorial path gadget by a 16-vertex base (including roots), with no matching vertices. Let D be the six duads of I={0,1,2,3}. Use two copies P_d,T_d, both adjacent to the two roots in d. Add complementary-pair edges P_d--P_(I\d). Add P_d--T_e when d,e overlap in one point and the inversion parity of

    (the common point, the d-only point, the e-only point, the outside point)

is s. The sign flips under odd root permutations; the other relations are invariant. Every P_d has exactly two T neighbors, so there are 12 cross edges, 3 complement edges and 24 root edges, total 39. The base is simple and connected. The forward decorations have 5 private vertices and 6 edges, giving n=21,m_edges=45; reverse decorations have 7 private vertices and 8 edges, giving n=23,m_edges=47.

For direct evaluation, after fixing root colors the auxiliary graph separates into three components on four vertices each. Indeed complementary P pairs connect completely to one complementary T pair, a cyclic permutation of the three perfect matching types, with opposite cyclic direction for the two signs. Sum over the q^4 colorings of each component and multiply. The exact certificate below needs only this bounded computation.

## 7. Smaller five-root bipartite auxiliary graph

For m=4,k=5, take one P_d for each of the ten duads of I={0,1,2,3,4}, adjacent to its two roots. The undirected Hamilton cycles of K5 split into two classes by parity of their cyclic order: rotations are even permutations of five indices and reversal swaps two pairs, also even. There are 12 cycles, 6 in each class. For each of the six cycles of parity s use a hub h_C, adjacent to the five P_d corresponding to its edges. This is parity-covariant. Every duad belongs to three cycles of each class, since A5 is transitive on duads and there are 30 incidences in a class. The 21-vertex base has 20 root edges and 30 hub edges and is connected simple bipartite (roots and hubs in one class, duads in the other). The forward attachments give 30 vertices, 60 edges; reverse give 32 vertices, 62 edges. All four decorations sets used in this base are bipartite.

Fix distinct root colors C. Conditional on the six hub colors a_0,...,a_5, each duad vertex sees two fixed root colors and three hub colors. Its sum over its own color i is

    sum_i d_i b_i^(number of occurrences of i among these five neighbors).

Multiply the ten factors and six hub weights, sum over all q^6 hub assignments. This is an exact short certificate for H_s.

## 8. Explicit modular distinguishing certificates

Use p=1000003. For each forward row below take k colors b_i=2,3,...,k+1 and d_i=b_i/(b_i-1) modulo p; for each reverse row take d_i=1,2,...,k and common b=2. The determinant D and auxiliary evaluations H_s are from the fixed ordered distinct root colors 0,...,k-1. The final column is (prod_i d_i) D (H_0-H_1) modulo p; every entry is nonzero.

| Direction | n | edges | D | H_0 | H_1 | Z difference mod p |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| U equal, L unequal | 21 | 45 | 12 | 763870 | 328912 | 97402 |
| L equal, U unequal | 23 | 47 | 240 | 559737 | 583471 | 292571 |
| U equal, L unequal, bipartite | 30 | 60 | 288 | 853071 | 162813 | 762248 |
| L equal, U unequal, bipartite | 32 | 62 | 8640 | 401848 | 779476 | 464172 |

All values follow from the finite component sums in Sections 6--7 and direct enumeration of each rooted decoration. Finite field arithmetic is legitimate since the loopy recurrence specialization is algebraic and the selected b_i-1 are invertible. The determinant rank arguments in Sections 1--3 prove the full equality direction in characteristic zero; no modular equality is used to infer a polynomial identity. This proves Theorem B.

## 9. Reproduction and scope

[Exact Python checker](../sims/check_loopy_companions_agent105.py) independently constructs all four graph pairs, checks simplicity, connectivity, bipartiteness where claimed, and all parity transports for the two auxiliary bases (48 and 240 transports). It evaluates decorations by direct coloring enumeration, auxiliary bases by component elimination, and checks all exact residues above. It also independently enumerates edge subsets for cycles, paths and brooms for m=3..10 as a regression of the coefficient formulas. Local PASS.

[Lean 4.36.0-rc2 supporting kernels](../sims/LoopyAlgebra105.lean) check the original four-root dependence, general top-coefficient cancellation, ordinary next coefficient, affine-column determinant identity and three exact arithmetic declarations of the 26-vertex proof. Local kernel PASS for seven declarations (four use standard propext, Classical.choice, Quot.sound; three axiom-free). These are supporting algebraic kernels, not a formalization of the full graph/spectral/density theorem. CI push 642256012fbfdb73d83b4b37b56dfb1a913cf48d on ci/agent105. Independent nonauthor review needed. The spectral path nonvanishing theorem in Section 5 is a rigorous existence argument, not a claim that the displayed smaller pairs themselves have high girth beyond their obvious cycle sizes.
