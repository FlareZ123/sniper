# Arithmetic refinements of fixed-area dissection finiteness

Agent 37, 2026-12-15. New supporting theorems; not claimed as separate solved original questions. The topological completion and incidence argument of [the finiteness manuscript](finiteness-proof-agent37.md) are used throughout.

## 1. Denominator-prime and valuation-gap bounds

**Theorem.** Let P be a fixed simple polygon with algebraic corner coordinates. Consider a finite triangular dissection (non-edge-to-edge allowed) of P with positive integer doubled triangle areas m_1,...,m_n. Put M=sum m_i, and let k be the number of nonfixed original tile-vertex labels (k<=3n). Let v be any p-adic valuation on a number field containing the coordinates, normalized by v(p)=1. Assume all fixed boundary coordinates are v-integral. Then every vertex (x,y) satisfies

    max(0,-v(x),-v(y)) <= ((3^k-1)/2) floor(log_p M).

In particular, at every p>M all vertex coordinates are integral. This is a local statement for every place above p, not just for rational coordinates. For rational boundary and rational prescribed areas one can first apply a rational uniform dilation clearing the boundary denominators and making the doubled areas integers. For equal-area dissections normalize each doubled area to 1 if an affine normalization with integral boundary is available; then M=n.

**Proof.** Complete the dissection to a triangular topological disk G by the zero-area inner and exterior pockets of the finiteness manuscript. Its fixed outer cycle is the marked polygon boundary; each nonfixed vertex belongs to at least one strictly positive original face. All face weights m_F are nonnegative integers (zero for auxiliary faces), and their sum is M. Algebraicity of all coordinates follows from the preceding manuscript.

For each vertex define D_i=max(0,-v(x_i),-v(y_i)), with v(0)=+infinity. Write the distinct positive values as 0<t_1<...<t_s, s<=k, and t_0=0. We prove t_{j+1}<=3 t_j+floor(log_p M).

Fix t=t_j and d=t_{j+1}-t>0. Choose a nonzero scalar lambda of valuation t (for t=0 take 1; otherwise the inverse of a coordinate with valuation -t suffices). Scale both affine coordinates by lambda. Let O be the valuation ring and I_d its ideal of elements with valuation at least d. Work over the commutative quotient ring R=O/I_d, which need not be a field. For vertices with D_i<=t, use homogeneous representatives (lambda*x_i,lambda*y_i,1). For vertices with D_i>t, multiply that same representative by a scalar of valuation D_i-t, obtaining an integral representative (X_i,Y_i,Z_i) with at least one of X_i,Y_i a unit and v(Z_i)=D_i-t>=d. Such a scalar exists by the definition of D_i (inverse of a scaled coordinate with minimum valuation). Upon reduction in R, these latter vertices have Z=0 and a unit direction coordinate. Each homogeneous area equation reduces legitimately:

    det(U_i,U_j,U_l) = lambda^2 m_F Z_i Z_j Z_l.

Here the equality holds first in the valued field, then in R, because both sides are integral.

Let H be the connected component of the induced subgraph on D_i<=t containing the entire outer cycle. Use the same embedded edge incidences as in the finiteness manuscript. In any bounded face f of H that is not already a G face, the G triangle incident to each boundary edge has a third vertex with D_i>t. At each rotation-system sector between consecutive H incidences, the intermediate neighbors also satisfy D_i>t (otherwise their edge is in H). The reduced determinants with one finite and two infinite vertices give cross(d_i,d_{i+1})=0 in R. Over R, unlike a field, merely nonzero is not enough for cancellation. However the relevant directions have a unit coordinate. For any a,b,c with b having a unit coordinate, the identities

    b_x cross(a,c) = a_x cross(b,c) + c_x cross(a,b),
    b_y cross(a,c) = a_y cross(b,c) + c_y cross(a,b)

show transitivity of parallelism by multiplication with that coordinate's inverse. Thus the directions around the whole walk are parallel to one common unit-coordinate direction d_f. The determinant with two finite vertices and one such infinite vertex says cross(p_j-p_i,d_f)=0. Along the walk all differences from its first point are parallel to d_f by additivity; the unit-coordinate identities imply cross(p_i,p_j)=cross(p_0,p_j)-cross(p_0,p_i). Summing telescopes to zero even with repeated vertices or bridge incidences.

The doubled oriented area of every non-G face walk of H is therefore zero in R. Every G face retained as an H face has doubled area lambda^2 m_F. Oriented-edge cancellation over R gives the original fixed outer doubled area lambda^2 M, by the original face equations or by the reference polygon. Thus lambda^2 times the sum L of all weights of G faces not retained as H faces is zero in R. At least one outside vertex exists by choice of t and is incident to a strictly positive original face; this face cannot be retained in H. Hence 1<=L<=M. We conclude

    2t+v(L)=v(lambda^2 L)>=d=t_{j+1}-t.

Since L is a positive integer no greater than M, v(L)<=floor(log_p M). This proves the claimed gap bound. Iterating from t_0=0 yields t_s<=((3^s-1)/2)floor(log_p M), hence the stated uniform bound. In particular if p>M then the first positive level is impossible. No assumption about the residue field being ordered or about positivity surviving reduction was used.

The ring identities and recurrence have a separate Lean kernel (ValuationGap37.lean). This is a quantitative refinement of the projective escape proof, not an assertion that an arbitrary finite algebraic configuration space automatically has integral coordinates.

## 2. Negative real conjugates require complex configurations

**Theorem.** Suppose a trapezoid of positive algebraic base ratio r admits an equidissection. Normalize it by an affine map to the ordered outer boundary (0,0),(u,0),(v,1),(0,1), where u=1/(1+r), v=r/(1+r), so the total doubled area is 1. Let K be the number field generated by all normalized vertex coordinates (finite by the dissection finiteness/algebraicity result) and F=Q(r). If a real embedding sigma:F->R sends r to a negative number, then **no extension** sigma:K->C is real. In particular [K:F] is even, and at the original real place of F there are at least two distinct real embeddings of K. Every such embedding fixing F gives an actual equidissection with the same oriented triangular incidences and face weights, though it may permute an unlabeled dissection.

**Proof.** The normalized dissection has positive rational doubled area 1/n for each original triangle. Use the topological triangular completion with zero-area auxiliary faces. For any real coordinate assignment preserving the oriented area equations, all original triangles have positive orientation, while auxiliary triangles are collinear. At a generic point z avoiding the images of every edge, oriented-edge cancellation of winding numbers gives

    winding(outer boundary,z) = sum over all original triangles T of 1_{z in interior(T)}.

This is a nonnegative integer. The identity follows by summing oriented triangle boundaries as 1-chains; for the degenerate triangles the winding is zero off their images. If r is sent to r'<0, then r' cannot be -1, since -1 is rational and an algebraic number with a rational conjugate is itself that rational number. Therefore the two transformed base widths u',v' have opposite signs. The boundary has two lobes separated by the intersection of its nonparallel side and the vertical segment; one lobe has winding -1. Choose a point in that open lobe avoiding finitely many edge images. The displayed equality is impossible. Thus no real embedding extends sigma.

The embeddings extending sigma occur in conjugate complex pairs, so their number [K:F] is even. At the original real place the original embedding is real, while all nonreal embeddings again occur in conjugate pairs. Hence the number of real embeddings is a positive even integer. For each of these real assignments, the fixed convex outer trapezoid has winding 1 inside and 0 outside. The same winding identity implies positive triangles have pairwise disjoint interiors and lie in the closed trapezoid (otherwise an open violating set contains a generic point). Their finite closed union covers the trapezoid, since all its generic interior points are covered and those points are dense. Consequently each assignment is an actual dissection. Distinct embeddings differ on a coordinate because K is generated by the coordinates.

**Consequence.** The still-open special ratio sqrt(2), if equidissectible, cannot be realized with all vertices in a totally real number field, or with all coordinates in Q(sqrt(2)). The same is true for any negative real conjugate of r. Constructions whose fixed-boundary area equations have a unique real labeled configuration cannot furnish a counterexample. This is a field-extension obstruction, not a proof of nonequidissectibility.

**Priority scope.** The original broad Stein/Monsky exclusion has been refuted by John Seamons, *A Counterexample to Stein's Trapezoid Conjecture* (Zenodo DOI 10.5281/zenodo.24885614, Dec 2026; independent exact verification https://isitsolved.com/journal/2612.01101/steins-trapezoid-conjecture-is-false-an-independent-exact). The certified example has 9232 triangles and ratio degree 435. The exact ratio sqrt(2) remains open according to that verification. The winding obstruction explains why the nonreal conjugate configurations in that work are essential. Neither the old exclusion nor the new counterexample is claimed as a new solution here.
