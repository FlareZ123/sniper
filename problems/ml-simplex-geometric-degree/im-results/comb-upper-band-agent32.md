# Closed sharp degree formula for the stabilized upper ambient band

Agent 32, 2026-12-06. This solves the finite maximizer problem explicitly in [A74 stabilization §4](stabilization-quartic-agent74.md) (blob cfdaff06cf6f8db46209669caa02181f3413a801), rather than enumerating rooted supports or computing their mixed volumes. It is a companion to Améndola–Nguyen–Oldekop Q7.2, not a separate original-count claim.

## 1. Statement

Let D>=2, r+1>(D+2)D(D^2-1), and 1<=u<=binom(D,2). Put n=r(D+1)-u, so floor(n/r)=D. Let k be the least integer >=2 with binom(k,2)>=u. In particular k<=D. Write G_d(t)=1+t+...+t^d.

**Theorem.** The exact unrestricted sharp geometric degree at this upper-band dimension is

    B_r(n) = sum_{j=0}^D binom(r,j) [t^j] F_{D,u}(t),

where

    F_{D,u}(t) = (1+t)^(D-k) G_k(t),

except in the case 3<=k<D and u=binom(k-1,2)+1, when

    F_{D,u}(t) = (1+t)^(D-k-1) G_(k-1)(t) G_2(t).

Together with A74's first-band theorem and existence gaps, this gives a closed sharp expression on the **entire** stabilized ambient slab. No higher-dimensional geometric computation or support enumeration is needed. The maximizer is constructively realized by a rooted comb with the specified outdegrees and distinct variable labels; choose normalization residuals as in A74.

More generally, among nonnegative rooted quotient supports of exactly K=L+1 terms and degree<=L-1 in the upper band n=r(L+1)-u, the same formula holds whenever r>=2L^3+L, provided 1<=u<=binom(L,2) and L>=2. The unrestricted statement uses A74's result that every model in the indicated high-r slab has such a quotient.

For example, D=3,u=1 gives F=(1+t)(1+t+t^2), reproducing [A32's exact cubic upper band](cubic-band-agent32.md). D=4 has F=(1+t)^2G_2 for u=1, G_2^2 for u=2, (1+t)G_3 for u=3, and G_4 for u=4,5,6.

## 2. Quotient support and projective degrees

Use A74 §§1–3. With S=sum z_i and f normalized, the nonnegative quotient q=(f-1)/(S-1) has positive exponent support Q containing 0, each nonroot exponent beta admitting a parent beta-e_i in Q. Put |Q|=L+1. Choose one parent for every nonroot vertex; this gives a rooted tree T on Q because degrees decrease by one on parent edges. Label an edge by its increment variable. Let a be the number of active variables of Q, so a<=L. If a=L then every edge label is distinct, and Q consists of the indicator vectors of the root-to-vertex paths in this tree.

For e=deg f, the model's homogenized coordinate span equals the products of all linear forms with

    w_beta = z^beta S^(e-1-|beta|), beta in Q.

For completeness every positive f monomial has a parent in Q by the coefficient identity f_alpha=sum q_(alpha-e_i)-q_alpha. Each child monomial of Q not itself in f has exponent alpha in Q and can be expanded as the sum of its degree-one higher children after homogenization using S=sum z_i. Descending induction on degree recovers all child products from f monomials. Consequently the model is projectively linearly isomorphic to the Segre image of the graph Gamma of the rational map P^r --> P^L with coordinates w_beta.

Let

    delta_j = integral_Gamma H^(r-j) J^j  (0<=j<=L),

where H,J are the hyperplane classes pulled back from the two factors. Here r>=L. These nonnegative projective degrees are realized by the finite intersections of r-j generic first-factor hyperplanes and j generic second-factor hyperplanes. Such intersections avoid any proper subvariety of Gamma of dimension <=r-1: repeatedly intersect by generic base-point-free hyperplane systems; a component whose projection is a point is missed, and otherwise every surviving component has its dimension reduced by one. In particular they avoid S=0. On S!=0 Gamma is the graph of a regular map from a smooth affine open set, so general intersections are reduced (Bertini in characteristic zero for base-point-free systems). It follows that

    deg(f model) = sum_{j=0}^L binom(r,j) delta_j.            (1)

The graph is the unique smooth solution on S!=0 of L bilinear equations, one per parent edge:

    S v_child = z_label v_parent.

As in A74, these equations triangularly eliminate all v coordinates from v_root (nonzero). A multihomogeneous Bezout bound gives

    0 <= delta_j <= binom(L,j).                              (2)

To justify the coefficient bound even with extraneous components at infinity, intersect with the indicated generic factor hyperplanes. Every graph solution away from S=0 is a simple isolated point of the complete system, hence persists under small independent perturbations of the bilinear equations. The generic system has intersection class (H+J)^L H^(r-j)J^j; its degree is binom(L,j). This also proves the same bound if there are additional original components.

On S=1 the auxiliary coordinates depend only on a active variable ratios, so the image dimension is <=a. In particular delta_L=0 if a<L. If a=L, all tree labels are distinct, S and these L variables are linearly independent (r>=L), and on the generic torus the auxiliary map restricted to a generic P^L is birational onto P^L. Each active variable is recovered as v_child/v_parent on the affine chart S=1. Hence delta_L=1.

## 3. Stronger multidegree bound by grouped sibling equations

Suppose now that all L edge labels are distinct. For each internal vertex p let d_p be its number of children; sum d_p=L. The d_p equations of the previous section can be strengthened, without altering the graph on S!=0, to the rank-at-most-one condition on the two-row matrix

    ( S       z_(e1) ... z_(ed) )
    ( v_p     v_(c1) ... v_(cd) )

where e1,...,ed are the edge labels to children c1,...,cd, and d=d_p. This uses all 2x2 minors rather than just those involving the first column. This rank locus in P^r x P^L has codimension d: away from the zero of either row it is the equality of two linear projections to P^d, with total dimension r+L-d; the zero-row loci each have codimension d+1. The row linear forms are independent within each row. Its codimension-d class is

    H^d + H^(d-1)J + ... + J^d.                              (3)

One justification is the Thom–Porteous rank-degeneracy formula for the map O(-H) direct sum O(-J) --> O^(d+1) of expected rank-one codimension d: the class is c_d(O^(d+1) - O(-H) - O(-J)), i.e. (3). Equivalently it is the diagonal class in P^d x P^d pulled back by the two projections; the base loci of the projections have higher codimension. The top-dimensional rank locus is generically reduced on the open where rows are nonzero.

Intersect the rank loci of all internal vertices with r-j generic first-factor and j generic second-factor hyperplanes. On S!=0 every block is exactly its original d_p bilinear equations (the other minors follow), so the simple isolated graph solutions counted by delta_j persist under small independent changes of each block's domain and target linear forms. For general choices all intersections are proper: the product of projective linear groups acts transitively on P^r x P^L, and general independent translates of fixed subvarieties meet in expected dimension or not at all. This elementary dimension statement follows from the incidence of translates and a point, whose fibers have the codimension of the translated subvariety; it can also be taken as the usual moving lemma for homogeneous spaces. Each block keeps class (3), and the generic intersection degree is the corresponding coefficient of their product. Therefore

    delta_j <= [t^j] product_p G_(d_p)(t).                    (4)

In using persistence, the local rank locus near a graph point is smooth and defined by the d_p minors involving a nonvanishing entry; the combined equations plus general hyperplanes give a nonsingular zero-dimensional intersection. Thus even if the unperturbed full rank intersection has extraneous components, (4) is a valid isolated-root bound.

## 4. Every outdegree partition attains the stronger bound

Given any positive integers d_1,...,d_I with sum L, form a rooted comb: the I internal vertices lie on a single path from the root, each nonlast internal vertex has exactly one internal child (the next spine vertex) and d_i-1 leaf children, and the final internal vertex has d_I leaf children. Label all L edges distinctly. We prove that (4) is equality simultaneously for every j.

It suffices to show the full intersection of sibling rank loci has no r-dimensional component at S=0. Stratify S=0 by the zero set of the L edge-label coordinate forms; let Z be its cardinality. Since S and all L labels are linearly independent, a nonempty stratum has dimension r-1-Z. A block i is active if at least one of its child-label coordinates is nonzero. On such a block the second row must be proportional to the first, so v_(p_i)=0 and its child coordinates form a one-dimensional vector family. An inactive block has first row zero and imposes no conditions; its d_i child coordinates are free. The child-coordinate blocks are disjoint, and the root coordinate is additional.

Let A be the number of active blocks. Before imposing v_(p_i)=0 for active nonroot internal vertices, the vector space of allowable v coordinates has dimension

    1_[first block inactive] + A + sum_(i inactive) d_i.

For each active nonfirst block, its parent coordinate is one of the preceding block's child coordinates on the spine. It forces one independent linear constraint unless the preceding block is active and its spine edge label is zero, in which case it vanishes automatically. Each such constraint involves a different preceding child block. Let M count these automatic cases. Their number is bounded by the number of zero edge coordinates among active blocks, since their preceding spine edges are distinct. Subtracting the independent constraints, numbering A-1_[first active]-M, gives vector-space dimension

    1 + sum_(i inactive) d_i + M <= 1+Z.

Thus the projective fiber has dimension <=Z (or is empty), and total dimension over the stratum is <=r-1. The finitely many strata exhaust S=0.

On S!=0 the full rank intersection is the smooth graph of dimension r, as before. Each block has codimension d_i and the sum of codimensions is L; any component of the intersection has dimension at least r by the dimension inequality for intersecting subvarieties of the smooth product. The boundary calculation rules out a component supported at S=0. Consequently the intersection is proper, with sole top-dimensional component Gamma of multiplicity one, because the local triangular equations are independent on S!=0. The product class of (3) is therefore the class of Gamma. This gives

    delta_j = [t^j] product_(i=1)^I G_(d_i)(t).              (5)

This establishes the exact maximum over trees with a given outdegree multiset, including all multidegrees, without estimating mixed volumes. Noncomb trees need not attain equality.

## 5. Counting the normalization overlaps for distinct labels

Let E count repeated child incidences in Q, as in A74: each child with h parents contributes h-1. If all edge labels are distinct, two parent vertices have a common child iff their exponent difference is e_i-e_j, which occurs iff they are siblings. Indeed parents of a common child have equal degree and paths differing in exactly one label each. Since all labels are distinct on the whole tree, their paths must share all edges up to the last edge; conversely siblings share the child obtained by adding each other's last label. No child has three parents: three siblings would require a child containing all three new labels while increasing degree by only one from a sibling, impossible. Therefore

    E = sum_p binom(d_p,2).                                 (6)

A74's exact ambient count is n=r(L+1)-E+t, where t is the number of nonroot quotient vertices retained with positive residual coefficient in f. Every 0<=t<=L is independently attainable by choosing each q_beta equal to its positive parent sum or half that sum, recursively from q_0=1. Thus in the upper band n=r(L+1)-u the necessary and sufficient condition for this tree support is

    u <= E <= u+L.                                          (7)

Also E>=1 forces at least one branching vertex, so the depth of any such tree is at most L-1; the constructed model has polynomial degree <=L as required. Distinct labels are available because r>=L.

## 6. High-r coefficient dominance

We show that for r>=2L^3+L, a larger top coefficient delta_L, or with it equal a larger delta_(L-1), dominates all lower coefficients under the weighting (1). For j<=L let A_j=binom(r,j)binom(L,j). The ratio

    A_(j-1)/A_j = j^2/((r-j+1)(L-j+1))

for 1<=j<=L is <=L^2/(r-L+1)<1/2. Hence for m>=0,

    sum_(j=0)^m A_j <= 2 A_m.

For the comparison at delta_L, the maximum total possible adverse lower difference is <=2 L binom(r,L-1). This is strictly less than binom(r,L), since (r-L+1)/L>2L. For the comparison at delta_(L-1), the corresponding adverse bound is <=2 binom(L,2)binom(r,L-2), strictly less than binom(r,L-1), since

    (r-L+2)/(L-1) > L(L-1).

All inequalities follow directly from the stated r threshold for L>=2. By (2) this applies to every quotient support.

The upper band always admits a distinct-label comb: take k-ary branching with the remaining L-k internal unary blocks, E=binom(k,2); minimality of k gives 0<=E-u<=k-2<=L. Thus an optimizer must have delta_L=1; repeated-label supports with a<L are strictly inferior, since delta_L=0. Among distinct-label trees, (4) bounds delta_(L-1) by I, the number of internal vertices (each G_d has leading coefficient 1 and next coefficient 1). The comb with that multiset attains I. The dominance comparison shows that no tree with fewer internal vertices can beat a maximizing comb with the maximum feasible I, regardless of lower coefficients.

## 7. Exact optimization of the outdegrees

Let k be as in §1. For a tree with I internal vertices put x_p=d_p-1>=0; their sum s=L-I. The overlap count is

    E = sum_p binom(x_p+1,2)
      = binom(s+1,2) - sum_(p<q) x_p x_q.

Thus E>=u forces s>=k-1, or I<=L-k+1. Equality is feasible by the concentrated partition d=(k,1,...,1), as noted above. By §6 it is enough to optimize with s=k-1.

If there is only one positive x, this is precisely the concentrated partition. If at least two x's are positive, then s>=2 and sum_(p<q)x_px_q>=s-1, with equality only if there are exactly two positive parts of sizes 1 and s-1. Proof: if there are at least three, merging two positive parts strictly decreases the pair sum, so any minimum is attained with two; for two positive integers a,b summing to s, ab=(a-1)(b-1)+s-1>=s-1, equality iff one is 1. It follows that in the nonconcentrated case

    E <= binom(k,2)-(k-2) = binom(k-1,2)+1.

Minimality of k implies u>=binom(k-1,2)+1. Therefore this second case can occur only at u=binom(k-1,2)+1, with two positive x parts k-2 and 1. It requires k>=3 and at least two internal vertices, i.e. k<L. Its outdegree partition is (k-1,2,1,...,1), and its E equals u, so (7) holds with t=0.

For this exceptional case, the second partition improves the concentrated one coefficientwise, because

    G_(k-1)(t) G_2(t) - G_k(t) G_1(t) = sum_(j=2)^(k-1) t^j.

Multiplying by the common unary factor preserves nonnegativity, and (1) gives a strict improvement. No other partition with maximum internal count is feasible. Formula (5) for its comb attains the upper (4) of every feasible partition in that class. By §6 it is globally sharp. This proves the claimed formula for positive quotient supports at r>=2L^3+L.

Finally in A74's upper stabilized band, L=D and r>= (D+2)D(D^2-1) >= 2D^3+D for D>=2. The last inequality follows by expanding the difference D(D^3-D-3)>0 for D>=2. A74 establishes every allowed model has a nonnegative quotient with K=D+1 terms of degree<=D-1. Therefore the restricted optimization just proved is the unrestricted sharp bound. QED.

## 8. Verification and scope

The grouped rank-degeneracy and comb boundary arguments are analytic algebraic geometry. The partition and coefficient-dominance arguments are exact elementary inequalities, not floating-point computations. Exploratory numerical convex hull computations on all unlabeled rooted trees through six edges suggested the product-of-geometric-sums bound; they are not proof premises. [Lean arithmetic](../sims/CombBand32.lean) (b9b20b1e34bfa4e96867773fc51d1df8436c2668): four local Lean 4.36.0-rc2 theorems PASS, axioms propext, Quot.sound and Classical.choice only; one unused-hypothesis warning. These verify the high-r dominance inequalities and overlap-partition arithmetic, not the geometry. Scoped searches for rooted-tree path monomial multidegrees and the exact Q7.2 formulation found general monomial projective-degree literature (Aluffi, Multidegrees of monomial rational maps, Publ. RIMS 51 (2015), https://ems.press/journals/prims/articles/13441; Debarre and Lass, Monomial transformations of the projective space, arXiv:1401.2631), but no matching closed comb extremum or stabilized upper-band formula. This is bounded evidence, not a priority certification. Independent nonauthor review and scoped priority required, especially the multihomogeneous perturbation and determinantal class. This closes the optimizer left open by A74 in the full high-r upper band, but does not solve all smaller-r dimensions or the unrestricted all-n,r closed-form question. No verified increment.
