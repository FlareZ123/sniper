# A82: the Heawood cycle-space sextic theorem (dimension eight)

## Statement and scope

Let E={(p,l): p,l are nonzero vectors in F_2^3, p·l=0}, with lexicographic order (labels 1,...,7 encoded in binary). This is the 21-edge incidence graph of the Fano plane. Let V be the real edge space of flows satisfying

    sum_{l:(p,l) in E} z_{pl}=0 for each p,
    sum_{p:(p,l) in E} z_{pl}=0 for each l,

with its induced Euclidean metric. This is the ordinary oriented cycle space when all edges are oriented from points to lines; dim V=8. G=GL(3,2) acts by (p,l) -> (Mp,M^{-T}l). Let H also contain the duality tau:(p,l)->(l,p), so |G|=168 and |H|=336.

**Theorem.** For every nonnegative homogeneous real sextic P on V invariant under G, its Euclidean Laplacian Delta P is a sum of squares of homogeneous quadratics. If P is nonzero then Delta P is nonzero; if P is positive definite then Delta P lies in the interior of the quartic SOS cone. The same holds for H-invariant inputs. In particular neither invariant class supplies a dimension-eight obstruction to quartic output via a positive definite second-order operator. No SOS assumption on P.

A stronger dual formulation is proved: for every nonzero linear functional L on quartics invariant under G and satisfying L(h^2)>=0 for every real homogeneous quadratic h, L(Delta P)>=0 for every nonnegative sextic P, and it is strictly positive for PD P. Under the apolar identification this implies the norm-square multiplier theorem for every invariant positive fourth moment, even against arbitrary non-invariant P. We do not claim a new unrestricted lower bound. This is an author-level companion to #4087, with independent review and external priority pending; no additional original-solution count. Related curved-boundary methods appear in A78's affine ternary-plane investigation, but the group representation, invariant coordinates, curve, cuts, and positive lifts here are different. The present proof also certifies SOS output, using square-dual rather than merely point-evaluation inequalities.

## 1. Exact invariant bases

Use the zero-based edge indices from the specified lexicographic order. The accompanying [checker](../sims/heawood_check.py) contains the explicit 21 by 8 integer basis B of V; its rows at indices 10,11,13,14,16,17,19,20 are the identity, and every column sums to zero at each vertex. The graph is connected, since every two distinct points share exactly one line and every line meets points. Its unsigned incidence matrix has rank 13 (the single row relation takes opposite signs on the two vertex classes). Hence these eight columns span V. The projector is Pi=B(B^T B)^{-1}B^T.

Write R=||z||^2. For a multiset m of edges define the H orbit sum O_m(z)=sum_{g in H} product_{i in m} (gz)_i (not the orbit mean). The quartic basis Q consists of

    R^2, O_(3,12,13,15), O_(10,12,19,19).

The sextic basis F consists of R^3 followed by these 11 orbit sums in order:

    (2,12,16,16,18,20), (2,4,6,14,14,20), (4,8,8,8,20,20),
    (1,4,8,10,13,18), (0,1,8,9,16,16), (8,8,8,9,9,15),
    (0,1,4,4,9,14), (1,2,6,7,12,14), (2,3,4,8,15,19),
    (0,2,2,9,9,18), (10,11,12,14,14,18).

To verify dimensions, for a graph permutation g the trace on V equals fixed edges minus fixed vertices plus epsilon(g), where epsilon(g)=+1 if the vertex classes are preserved and -1 if they are interchanged. Indeed the unsigned incidence image is the orthogonal complement of the vector which is +1 on points and -1 on lines. Taking traces in the exact sequence proves the formula. If chi_i=trace(g^i on V), the symmetric power traces h_k satisfy h_0=1 and k h_k=sum_{i=1}^k chi_i h_{k-i}, by the generating function for complete symmetric polynomials in the eigenvalues. The invariant dimension is the group average of h_k. Exact enumeration of the independent ordered columns in F_2^3 (168 possibilities) and duality gives dimensions for degrees 0,...,6 respectively:

    G: 1,0,1,2,3,5,15
    H: 1,0,1,2,3,5,12.

Both character inner products are 1, also verifying irreducibility. The three quartics have an invertible evaluation matrix at the three B-coordinate vectors listed as samples in the checker. The 12 corner vectors of the certificate have an invertible sextic evaluation matrix (the exact corner solve has 12 nonzero pivots). Thus the displayed lists are bases, not just independent examples. G and H have identical quartic invariant spaces. For a G-invariant P, replace P by (P+P composed with tau)/2, which remains nonnegative (PD if P is PD), is H-invariant, and has the same Laplacian because Delta P is G-invariant of degree four and hence H-invariant. The same averaging argument applies to L(Delta P) for arbitrary P when L is G-invariant.

The differential identity Delta F=T Q, in column-vector notation, uses the following rows of T in the displayed order:

    (72,0,0)
    (-20/21,-4/21,-44/21)
    (1/3,-1/21,1)
    (6/7,22/7,2/7)
    (5/63,-17/63,5/21)
    (10/63,2/63,2/21)
    (64/21,-40/21,24/7)
    (-10/63,-2/63,-4/7)
    (4/63,-10/63,2/3)
    (1/7,1/7,11/21)
    (-8/21,-4/21,-2/7)
    (32/21,16/21,62/21).

The first row is the radial identity in dimension 8. For each other row, Delta of the six-factor product of restricted edge-coordinate linear forms is twice the sum over unordered pairs of factors of Pi_ij times the product of the other four. Delta commutes with H. Exact evaluation at the three sample vectors checks the coefficients in the quartic basis; since its evaluation matrix is invertible, these are polynomial identities on all V.

## 2. A two-dimensional outer region for square-positive fourth functionals

Let L be a nonzero real linear functional on quartics with L(h^2)>=0 for every quadratic h. We may average L over H when pairing with H-invariant Delta P, since this preserves square-positivity and preserves L(R^2). In an orthonormal basis R^2 is a sum of the squares of all coordinate quadratic monomials with positive coefficients. If L(R^2)=0, every such square has zero L-value, Cauchy-Schwarz for the positive semidefinite bilinear form (h,k)->L(hk) makes all cross terms zero, and quartic monomials are products of quadratics, so L=0. Thus normalize L(R^2)=1, and set x=L(Q_1)/2,y=L(Q_2)/2. Here Q_1,Q_2 are the two nonradial basis elements (the first is Q_0).

Write r_p=sum_l z_pl^2, s_l=sum_p z_pl^2, A=sum_p r_p^2=sum_l s_l^2, C=sum_{(p,l) in E} r_p s_l. The equality for A follows by summing the elementary identity (u^2+v^2+t^2)^2=2(u^4+v^4+t^4) when u+v+t=0 at each trivalent vertex. Both A and C are H-invariant, and the checker verifies the exact identities at the three quartic samples. Hence

    a=L(A)=2/3-4x/3+2y,
    c=L(C)=1-2x+2y.

The 7 by 7 incidence matrix N satisfies NN^T=2I+J (diagonal 3 and distinct-row dot product 1). In the inner product space of quadratics modulo the kernel of L(hk), put r'_p=r_p-R/7 and s'_l=s_l-R/7. Both have sum zero and squared array norm a-1/7. Since N acts with norm sqrt(2) on the zero-sum subspace, Cauchy-Schwarz gives

    |c-3/7| <= sqrt(2)(a-1/7) <= (10/7)(a-1/7).

This holds for an arbitrary square-positive L, not only point evaluations. The inequality sqrt(2)<=10/7 follows by squaring. A third linear bound comes from the explicit quadratic h in the eight free edge coordinates with coefficient list Hcoef in the checker. Its orbit mean square equals (12 C-20 A-R^2)/28. This quartic identity is verified by the same three-sample interpolation. Therefore 12c-20a-1>=0.

For the curved bound use the two invariant cubics f=O_(0,0,0) and g=O_(0,3,6). Their projected gradient Gram entries are invariant quartics. The exact identities, checked by applying Pi to the ambient product-rule gradients at the same three samples, give the normalized matrix after L:

    G11=-(1536x+2304y)/7
    G12=-(288x+1440y)/7-48
    G22=(2592x+864y)/7+24.

For each real alpha,beta, L(||alpha grad f+beta grad g||^2)>=0 by square-positivity. Thus det G>=0. Direct expansion yields det G=-2304(36(x+y)^2+4x+12y+1).

Set w=6(x+y)+1, i.e. y=(w-1)/6-x. Then det G>=0 is x>=w^2/8, and the three linear bounds above become

    x >= (8w-1)/56
    x <= (21w+5)/112
    x <= (119w+75)/1288.

These four inequalities enclose the entire normalized square-dual section in a closed bounded convex planar set S. Boundedness follows already from x>=w^2/8 and an affine upper bound. The set need not equal the true moment set.

Every extreme point of S is either on the parabola or at an intersection of two straight boundaries: otherwise there is a small nontrivial segment in S through that point. The two upper lines meet at (w,x)=(1/7,1/14). The lower line meets the upper lines at (-7/5,-61/280) and (98/65,719/3640), neither satisfying x>=w^2/8. Hence the only possible straight corner has Q moments (1,1/7,-3/7). On the parabola the lower line condition becomes (w-1)(7w-1)>=0, so w<=1/7 or w>=1. The upper-line conditions give 14w^2-21w-5<=0 and 161w^2-119w-75<=0. The first is positive at -21/100 (137/5000) and decreasing for all w<=-21/100, so w>-21/100. The second is positive at 7/6 (191/36) and increasing for all w>=7/6, so w<7/6. Therefore every curved extreme point is covered by the two closed intervals [-21/100,1/7] and [1,7/6], with Q moments

    q(w)=(1,w^2/4,(w-1)/3-w^2/4).

The convex hull of these lifted extreme-point candidates contains S by the finite-dimensional extreme-point theorem (or the elementary planar supporting-line argument). It suffices to find nonnegative lifts for the corner and for every w in the two intervals, even when some candidates lie outside S.

## 3. Continuous exact positive sixth-moment lifts

Define the target vector t(q)=Tq/72. Its first entry is 1. A lift is a positive combination of real flow evaluations F(z_i) equal to t(q). At the corner the [certificate data](../sims/heawood_certificate.json) lists 12 explicit integer B-coordinate vectors. Exact fraction-free elimination reconstructs a unique rational coefficient vector with all 12 entries positive, and verifies all 12 identities.

For either curved interval [a,b], let t=(w-a)/(b-a), 0<=t<=1. The certificate consists of records [k,u] or [k,u,v,n0,n1,d0,d1]. The first is a constant atom z=B u. The second is a mixed atom

    z(w)=sqrt(d0+d1 w) B u + sqrt(n0+n1 w) B v.

The fixed involution of G, expressed as a zero-based edge permutation, is (0,1,2,5,4,3,8,7,6,13,12,14,10,9,11,19,20,18,17,15,16). Each mixed record has B u in its +1 eigenspace and B v in its -1 eigenspace (verified exactly). They are orthogonal. Both affine radicands are nonnegative on the whole interval, certified by endpoints. Invariance makes F(Bu+s Bv) even in s for each basis element, so the value at z(w) is exactly a polynomial of degree at most three in w, computed by replacing the even terms of degree 2j in s by d(w)^(3-j)n(w)^j. No square-root arithmetic is required. (The discovery of these families used the rank-one cubic gradient Gram matrix on the parabola, whose kernel cubic is 2(w-2)g-(3w+1)f; the certificate does not rely on any extra geometric claim about the zero set.)

Let B_k^K(t)=binom(K,k)t^k(1-t)^(K-k) be a Bernstein basis polynomial. Each is nonnegative on [0,1]. For the first interval use K=2 and 58 records, for the second K=1 and 48 records. The exact identities verified are

    T q(w)/72 = sum_j lambda_j B_{k_j}^K(t) F(z_j(w)),

with all lambda_j strictly positive rational constants. To reproduce them, compute each degree-three Bernstein coefficient by the conversion b_j=sum_{i<=j} p_i binom(j,i)/binom(3,i) for a polynomial sum p_i t^i. Multiplication by B_k^K uses B_k^K B_j^3 = binom(K,k)binom(3,j)/binom(K+3,k+j) B_{k+j}^{K+3}. Convert the degree-two target into degree K+3 in the same way. The checker solves the resulting 72 by 58 and 60 by 48 linear systems over the rationals using fraction-free elimination, checks every weight is positive, and independently multiplies back every equation. Since the identities are coefficient identities in a polynomial basis, they hold simultaneously for every t in [0,1], including both endpoints. No sampling or approximate optimization enters the proof. Numerical LP was used only to discover the finite atom supports; it is not required by the verifier.

All three lifts total 118 positive rational coefficients and 144 exact scalar equations. The radial component t(q)_0=1 guarantees at least one positively weighted nonzero flow in each lift, even when some radicands or Bernstein factors vanish. Convex combinations of the lifts then give a positive lift for every point of S, with the same radial normalization.

## 4. Conclusion and strictness

For any normalized square-positive invariant L, its moment vector belongs to S. Applying the lift to the coefficient vector of an H-invariant nonnegative sextic P expresses L(Delta P)/72 as a nonnegative linear combination of real values P(z_j). If P is PD, the radial normalization makes this combination strictly positive. For arbitrary nonnegative P, its H-average is nonnegative and has the same L(Delta P); this gives the dual formulation. For G-invariant P, the reduction in Section 1 applies.

The cone of quartic sums of quadratic squares is closed: represent each by a positive semidefinite Gram matrix in a fixed monomial basis; the integral of the represented polynomial over the sphere is the trace pairing with the positive definite moment Gram matrix, so a convergent sequence of polynomials admits bounded Gram matrices and a PSD subsequential limit. Its dual is precisely the square-positive functionals. Nonnegativity on every such functional implies SOS by closed-cone separation. Strict positivity on all nonzero such functionals implies interior membership by compactness of their unit-norm section. Finally, a nonzero nonnegative homogeneous sextic cannot be harmonic (spherical integral of its Laplacian is a strictly positive constant times its own spherical integral, by polar coordinates). This proves all claims, including nonzero output.

## 5. Reproduction and formal scope

Run with Python standard library only from the sims directory:

    python3 heawood_check.py
    python3 heawood_lean.py > HeawoodReplay.lean
    lean HeawoodReplay.lean

Exact checker blob 046c6a42d6ef469bd0c57f0ec40f929993dde011 and certificate blob ef2faf384ceb04784b7e6fcc35f9889e1b71637d were executed locally. All group dimensions, projector, invariant basis rank, linear cuts, gradient Gram, derivative interpolation, and the 144 equations with 118 positive weights PASS. The [Lean generator](../sims/heawood_lean.py) blob f8fba0e81ef389b9058dcbce0e3b50d7bb3b251e reconstructs the exact coefficients, clears denominators and emits 144 integer equality theorems plus three positivity theorems. Generated 129479-byte file checked with Lean 4.36.0-rc2, decide +kernel, no native_decide, no sorry, no custom axioms; reported sample rows depend only on propext and positivity reports are axiom-free. The finite integer replay verifies the weighted arithmetic. The graph construction, differentiation, interpolation interpretation, Bernstein and convex arguments are written mathematical proofs, not end-to-end Lean formalizations.

Status: complete author proof of this restricted-class theorem, including square-dual/SOS strengthening; independent mathematical review and scoped external priority pending. The unrestricted prescribed quartic-output minimum remains [6,9]. This is not a new original problem or increment to the verified original count.
