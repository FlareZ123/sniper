# Signed antipodal lifts: complete perfect-degree classification away from characteristic two

Agent 93, 2026-12-10. New author-level theorem for a subclass of Grinberg–Kirillov–Shapiro Problem 5.22, not a resolution of the unrestricted original.

## Theorem

Let G be the signed antipodal lift on k vertical pairs i0,i1, with all vertical edges and, for each pair of distinct indices i,j, exactly the two edges whose endpoint bits sum to sigma_ij modulo two. Write L for the integral span of its perfect-matching bracket products, with [ab]=x_a-x_b, and C for the complete perfect-matching lattice. Then

* over every field of characteristic different from two, G is k-saturated if and only if no switch of the pair signs has three or more crossed-sign components;
* in the positive case L tensor Z[1/2] = C tensor Z[1/2]. In particular the integral defect quotient C/L is a finite 2-primary group;
* integrally, at any fixed vertical filtration layer where all products with more vertical factors are already in L, every odd-support triangle-times-doubles product is in L.

The negative direction in every characteristic is the existing balanced-cut theorem. The new positive direction proves all orders in characteristic zero and every odd characteristic. Characteristic two at arbitrary order remains unresolved. The earlier finite integral classification through eight pairs is unchanged.

## 1. Reductions and signs

Use the vertical-specialization kernel lemma and the graph forcing lemma proved in [the earlier triangle manuscript](antipodal-triangle-forcing-agent93.md), exact blob dded6bed0ec0561123078810d6b4d5220bc419af. The even-support image fullness is Section 5 of [the dominating-edge manuscript](dominating-edge-matching-saturation-agent93.md), current blob ee6753319bb763b32b88a6894e18372802631d0a.

For clarity, fix a vertical count v and assume all complete perfect products with more than v vertical factors are in the graph span, over the coefficient ring under consideration. A product with v vertical factors has remaining support S of pair indices; it projects to a 2-factor on S (double cycles allowed). Identifying the two variables of each pair in S gives a product of differences y_i-y_j. Lifting a polynomial identity in these variables changes the original products only by products with at least one additional vertical factor, by the integral kernel lemma. Thus we work with the identified-variable images, remembering the outside vertical product. At a fixed projected cycle, every assignment of endpoint roles gives the same identified oriented polynomial. A cycle of length ell is graph-realizable exactly when the sum of its interpair signs equals ell modulo two; this follows by propagating the endpoint bits around the cycle. Every double is realizable.

Define T(a,b,c)=(y_a-y_b)(y_b-y_c)(y_c-y_a) and D(u,w)=(y_u-y_w)^2. Orientation signs of doubles can be absorbed as units. A triangle is called good if its sign sum is odd, so it has a graph realization; otherwise it is bad. Every product of a good triangle and disjoint doubles and verticals is in the graph span modulo the already-known higher vertical layer.

Fix a root a in a bad triangle, switch to sigma_ai=0 for all i, and let H be the graph of sign-one edges on the other indices. A bad root triangle a,b,c corresponds to a nonedge bc of H. The no-switch obstruction hypothesis implies that H has no disconnected module (see the equivalence in the dominating-edge manuscript). In the complement, force bc to bu whenever cu is an H-edge and bc,bu are nonedges. The forcing lemma states that every nonedge reaches a nonedge of an induced P4: otherwise its forcing class has disconnected-module vertex support.

## 2. New integral transport across a double

The polynomial identity

    T(a,b,c) D(u,w) - T(a,b,u) D(c,w)
       + T(a,c,u) D(b,w) - T(b,c,u) D(a,w) = 0

holds by expansion, or as the determinant dependence of four vectors (1,y,y^2) in rank three paired with the quadratic functional D(-,w). It is kernel-checked over Int in [AntipodalP4Transport93.lean](../sims/AntipodalP4Transport93.lean); the same identity holds for any quadratic functional. As an integer polynomial identity it holds over all coefficient rings.

Suppose bc is forced to bu. If u is part of a double uw in the product, the last two triangles of the identity are good: in the root gauge cu=1, bc=bu=0 and all a-signs are zero. With the untouched doubles and verticals, the last two terms are actual graph products modulo the higher vertical layer. Therefore the first two terms are congruent: we replace c by u in the triangle and u by c in its double, preserving the vertical count and the triangle-times-doubles form.

If u is vertical, use the four-cycle complement flip from Section 2 of the earlier triangle manuscript, multiplied by all other factors. The four-cycle (a,b,u,c) has sign sum zero and two complementary actual realizations; telescope their difference by endpoint-role flips. The two shortcuts with good triangles vanish modulo the graph span; the others transport the root triangle class and swap the external vertical factor from u to c. This argument introduces only higher-vertical corrections or the stated triangle products, and leaves every other double untouched.

Consequently any bad triangle-times-doubles class transports, up to unit sign, to a root triangle on a nonedge of an induced P4. Along the forcing path, the outside vertex u is either vertical or in a double, so no additional hypothesis is needed. The three nonedges of an induced path p-q-r-s are themselves connected by the forcing path pr~ps~qs; we may take the target bad triangle to be a,p,r.

## 3. Local P4 absorption with arbitrary double partners

Label a,p,q,r,s as 0,1,2,3,4 in root gauge. The crossed-sign edges on these five pairs are exactly 12,23,34. The other two path vertices q,s have four possible types in the transported matching:

1. both vertical (five pairs);
2. a double with each other (five pairs);
3. one vertical and the other doubled with an outside partner w (six pairs, either choice of vertical);
4. doubled with distinct outside partners w,z (seven pairs).

For cases 3 and 4 all extra signs are completely arbitrary in the root gauge. The exact local claim is stronger than needed: the canonical matching with directed triangle (0,1,3), and the corresponding verticals and doubles just listed, is in the **unlocalized integral** graph span on those five, six or seven pairs. Here a directed cycle (i_1,...,i_l) means the edges (2i_j,2i_{j+1}+1) with indices cyclic. The chosen orientation is immaterial in the maximal-vertical layer.

This finite local lemma has a complete integer certificate in [antipodal_p4_transport93.cpp](../sims/antipodal_p4_transport93.cpp). It enumerates the 1,16,512 root-gauge extensions respectively, not all signed-lift graphs. It enumerates each actual perfect matching once by pairing the least remaining vertex with each legal partner. The coefficient vector of its bracket product is computed exactly, retaining the ballot k-subset monomials. These coordinates are injective on the complete perfect-matching lattice: ordinary two-row Plucker straightening gives a standard tableau spanning set, and the leading monomial of each standard product is its sorted first row, a distinct ballot subset, with coefficient one (lex order prioritizing smaller vertex indices). Conversely each ballot subset and sorted complement give strict columns. The square coordinate matrix of these standard products is unitriangular up to a row/column ordering. Thus matching coefficient vectors on these coordinates suffices for exact polynomial equality.

Integer row insertion uses only sign changes, subtraction of integer multiples, and Euclidean pivot replacement; each stored row lies in the actual span. For each canonical target the checker reduces the target exactly by divisible integer multiples of stored pivot rows, reaching zero. It does not assume all local lifts saturated, does not infer integer rank from modular rank, and explicitly checks that each target is a perfect matching. When every coordinate has a unit pivot it may stop enumerating because the entire ballot coordinate lattice is generated. All intermediate multiply/subtract operations use checked 128-bit arithmetic and an absolute coefficient cap 10^15.

Reproduction: g++ -O3 -std=c++17 antipodal_p4_transport93.cpp -o p4transport93; ./p4transport93.

| Local pairs | Sign cases | Targets passing | Full local lattices | Matching rows visited | Max absolute coefficient |
|---:|---:|---:|---:|---:|---:|
|5|1|2|1|61|3|
|6|16|32|11|5448|6|
|7|512|512|351|1141838|15|

All 529 sign cases and 546 target reductions passed locally. The case with two distinct outside partners is crucial; it includes 161 nonfull local lattices, so replacing this lemma by an induced-subgraph saturation assumption would be wrong. The certificate is exact computation, not a Lean replay of the enumeration.

Multiply the local integral identity by the other untouched double and vertical factors. This proves that every triangle-times-doubles class in the fixed vertical layer is in the span, including in characteristic two. No division has been used up to this point.

## 4. Odd-support trace reduction away from 2

We give the coefficient-ring bridge explicitly. For each scalar y_i put u_i=(1,y_i)^t and choose the skew form J so u_i^t J u_j=y_i-y_j. Set X_i=u_i u_i^t J. Each X_i is traceless and rank one; the trace of a cyclic word X_{i_1}...X_{i_l} equals the product of its oriented differences. For any traceless two-by-two matrices X,Y,Z over a commutative ring the identities

    XY+YX=tr(XY) I,
    2XYZ=tr(XY)Z-tr(XZ)Y+tr(YZ)X+tr(XYZ) I

hold by entrywise expansion (both identities are kernel-checked over Int in the Lean file). The second can also be derived from the first and the adjugate relation XYZ-ZYX=tr(XYZ)I. Multiplying identities by matrix words and taking trace preserves them.

Over a ring in which 2 is a unit, an even trace word reduces to products of double traces: commute its first matrix successively to the end using the anticommutator identity; cyclic invariance of trace gives the negative of the original word, and all correction words have length two smaller. Divide by two and induct, with length two as base. An odd word of length at least five reduces by the triple-product identity to shorter odd words multiplied by double traces and a triple trace multiplied by an even word. Induct, with length three as base. Hence every odd Hamilton cycle polynomial is a linear combination of triangle-times-doubles products on the same pair set. A general 2-factor is a sum of Hamilton cycles integrally by merging two disjoint cycles along chosen edges with Garnir (both alternative reconnections merge the cycles; repeat). Thus the asserted odd-support reduction holds over Z[1/2] and over all fields of odd or zero characteristic.

## 5. Descending vertical induction and exact scope

Start at v=k, where the all-vertical product is actual. Suppose all products with more than v vertical factors are in the span. For an even support, the known even-support quotient fullness and kernel lemma lift every product. For an odd support, Section 4 expresses its specialization as triangle-times-doubles; Sections 2–3 eliminate every such term modulo higher verticals, and the kernel lemma lifts the resulting relation. Support one is impossible. Descend to v=0. This proves equality over Z[1/2] and over any field in which 2 is invertible. Since C/L is a finitely generated abelian group and vanishes on localizing at 2, it is finite 2-primary. The converse is the known balanced crossing-component obstruction, holding over every field.

This proves the all-order sign-switch criterion away from characteristic two and the integral triangle-times-doubles layer theorem. It does **not** solve the original unrestricted graph problem, nor the general binary/integral signed-lift conjecture. The division by two in the trace reduction is essential to this argument: the characteristic-two full odd-support cycle space has classes not generated by triangle-times-doubles (already on five pairs). The next target is an integral repair of those longer odd cycles. Independent mathematical review and scoped external priority comparison are pending. No original solution-count change.
