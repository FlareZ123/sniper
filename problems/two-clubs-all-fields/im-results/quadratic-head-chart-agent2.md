# Quadratic-subfield heads excluded in every even rank at least ten over large fields

Agent 2, 2026-12-07. **New author-level theorem; independent mathematical review and scoped priority pending.** It closes the degree-two head slice of the general 2-club original for n>=10 and large q, rather than merely restricting the displacement pencil. It does not settle the unrestricted original and is not an additional verified count.

## Theorem

Let F=GF(q), E=GF(q^2), K=GF(q^n), n=2r, r>=5. Suppose U is an n-dimensional F-subspace of K^2 with exactly one K-line intersection of F-dimension two and all others of dimension at most one. If its head intersection is homothetic to E (after identifying the head line with K), then

    q < 4096 n^9.

In particular no such full-rank 2-club exists for any prime power q>=4096 n^9. The proof includes all characteristics and all E-linear and semilinear section maps; it makes no genericity assumption on the unknown map. Rank n=8 is not claimed (the two explicit low-dimensional obstructions are in Section 7). The older [quartic-tangent pencil restriction](quadratic-head-pencil-agent2.md), blob f92d429d18a78623cea21df1933b87ca0be697fd, remains stronger in its lower field-size range; the present proof independently derives and eliminates its exceptional pencils by a different chart.

## 1. Normalization, forms, and exact head chart

Normalize the head to 0 x E. Then U={(x,f(x)+w): x in V, w in E}, dim_F V=n-2, with f F-linear. For t outside E, U intersects tU trivially, since any nonzero intersection would give a nonhead collision or a forbidden ratio of head elements. Thus U+tU=K^2 and V+tV=K. The F-trace annihilator V^perp is two-dimensional and all its nonzero ratios lie in E, so it is a scalar E-line. Rescale the horizontal coordinate to make V=ker tau, tau=Tr_(K/E). Put d=r-1, m=2d=n-2.

Decompose f=l+a, where l is E-linear and a conjugate-semilinear for bar(z)=z^q on E. This is possible in every characteristic: for alpha in E outside F and delta=bar(alpha)-alpha, define a(x)=(f(alpha*x)-alpha*f(x))/delta; the quadratic equation of alpha proves a(alpha*x)=bar(alpha)*a(x). Fix an E-linear projection pi:K -> V along a trace-one element. The two forms used below are

    B(x,y)=tau(x*a(y)),  B*(x,y)=bar(B(y,x)),
    S(x,y)=tau(x*l(y)-y*l(x)).

The form B is nondegenerate: if a(x) is in E for x nonzero, then f(alpha*x)-alpha*f(x) is in E, giving the forbidden K-proportional F-independent vectors with horizontal coordinates x,alpha*x. The trace pairing V x (K/E) is perfect, so a modulo E is an isomorphism of conjugate-semilinear E-spaces. The form S is E-bilinear alternating, also in characteristic two.

To find a nonhead collision, take the following two vectors in U:

    (x,1+f(x)), (y,alpha+f(y)),
    x=u X, y=alpha*u X+u^2 Z,  u in F, X,Z in V.

They are F-independent: the head coordinates in the F-linear direct-sum representation U are 1,alpha. Their determinant is

    u^2 [ delta X a(X)+u(X f(Z)-Z f(X))-Z ].

If u != 0 and X != 0, equality to zero therefore contradicts the club property. In particular it suffices to find a rational solution of

    Z=delta X a(X)+u(X f(Z)-Z f(X)).                 (1)

Define the F-linear endomorphism L_X(Z)=pi(X f(Z)-Z f(X)), and P_X=pi(delta X a(X)). The projected equation is (I-u L_X) Z=P_X. Use a fixed F-basis of V and put

    D(u,X)=det(I-u L_X),
    N(u,X)=adj(I-u L_X) P_X,
    T(u,X)=D tau(delta X a(X))+u tau(X f(N)-N f(X)) in E.   (2)

The coefficients of L_X are linear in X; P_X is quadratic. Thus deg D<=2m, deg N<=2m, and both F-coordinate polynomials of T have degree <=2m+2. At u=0, D=1, N=P_X, T=delta B(X,X). On D != 0, (1) is equivalent to T=0 with Z=N/D.

We will find an absolutely irreducible F-defined component of an equation system in (u,X), not contained in u=0, D=0 or X=0. The equations may be restricted to an F-linear subspace in X or one trace equation divided by u; on the open uD != 0 they always imply (1).

## 2. A lifting principle and point bound

Suppose a Frobenius-stable geometrically irreducible subvariety W of the fiber u=0 contains a nonempty open set at which the equations have independent gradients (one for a hypersurface, two for a pair). Then the unique smooth local component through the generic point of W is a single geometric irreducible component C of the full system. It contains W and is Frobenius stable, hence is defined over F and absolutely irreducible. Indeed each smooth point belongs to exactly one component of the expected dimension, and the irreducible W cannot have two distinct generic components. If the dimension of the entire special fiber is strictly smaller than that of C, C is not contained in u=0. Also D=1 on W, and our W will have generic X nonzero.

For two equations in the m+1 variables, the smooth component has dimension m-1 and degree at most (2m+2)^2 by affine Bezout; for a single equation after a linear restriction of X the component has its expected hypersurface dimension and degree <=2m+2. In the two-equation case a global common factor causes no problem: it cannot vanish at an independent-gradient point, so one may remove common factors before applying Bezout. In all cases below the ambient dimension is <=n-1, the component degree A<=4n^2 and its dimension k<=n-2. Choose one F-coordinate J(X) not identically zero on C (some exists because W has nonzero generic X). The bad locus u D J=0 has dimension <=k-1 and degree <=A(2m+2), by Bezout. The standard affine degree bound gives at most A(2m+2) q^(k-1) rational points there.

Cafure-Matera, [Improved explicit estimates](https://arxiv.org/abs/math/0405302), Theorem 7.1, gives for q>2(k+1)A^2,

    |#C(F)-q^k| <= (A-1)(A-2)q^(k-1/2)+5 A^(13/3) q^(k-1).

For q>=4096 n^9 and n>=10, the hypothesis holds, the first relative error is <=1/(4 sqrt(n))<=1/8, and the second is <(5/8)n^(-1/3)<=5/16 (use 4^(13/3)<512). Hence #C(F)>q^k/2. The bad relative bound is <=8n^3/q<1/2. A rational point off the bad locus exists, giving the desired contradiction. This argument uses a component, not a random rational point of an arbitrary reducible system.

## 3. Generic pencil and normalization of the exceptions

Over an algebraic closure L of F, split K into the two E-embedding blocks of r coordinates each. In each block V is the sum-zero hyperplane V_i, dimension d. Write X=(X0,X1), with X_i in V_i. The two E-coordinates of B(X,X) are bilinear forms

    Q(X0,X1)=X0^T A X1,   Q'(X0,X1)=X0^T A* X1

in E-conjugate bases (A* is conjugate transpose), both invertible as matrices; Frobenius interchanges the blocks and the equations. In split coordinate descriptions below a_0(X1), a_1(X0) mean the two components of a, so Q=sum_i X0_i a_0(X1)_i. The scalar coordinates of T(0,X) impose precisely Q=Q'=0.

If no lambda in L satisfies rank(A-lambda A*)<=1, the common tangent W={Q=Q'=0} is absolutely irreducible and generically smooth. On the nonempty open set of X0 where the two rows are independent, the X1-fibers are vector spaces of dimension d-2, so the open set is irreducible of dimension 2d-2 and smooth. The nonzero X0 of dependent rows belong to finitely many left eigenspaces of the invertible pencil, all of dimension <=d-2, and their fibers have dimension d-1. The exceptional part has dimension <=2d-3, including X0=0. Every component of two equations in dimension 2d has dimension >=2d-2, so no additional component occurs. Thus at u=0 the full two-coordinate system (2) satisfies Section 2; its special fiber has dimension m-2, strictly less than m-1. This is impossible for the stated q.

Therefore there is lambda with rank(A-lambda A*)<=1. It is unique, since subtraction for two distinct lambda would give rank(A*)<=2, contrary to d>=4. It is nonzero. Frobenius squared fixes the pencil matrices, so uniqueness implies lambda in E. Taking conjugate transpose gives the same condition at 1/bar(lambda), hence lambda*bar(lambda)=1. Scale f by c in E* with bar(c)/c=lambda, which exists by the cyclic group E*. This changes the vertical coordinate by a K-linear automorphism preserving the normalized head and yields rank(A-A*)<=1. We now deal with BOTH residual ranks.

## 4. Rank-zero (Hermitian) residual, any r>=4

Assume B=B*. Write tr=Tr_(E/F). For a Hermitian B, tr(delta B(X,X))=0 and tr(B(X,Z)-B(Z,X))=0 for all X,Z; delta has conjugate -delta. Pick an F-linear h:E -> F nonzero on the trace-zero line, so h and tr are independent, even in characteristic two. In (2) divide the trace equation by u: the equivalent system for u!=0 is

    h(T)=0,  tr S(X,N)=0.                            (3)

If S=0, the second is identically zero. The first has at u=0 the nondegenerate split bilinear quadric Q=0 (times h(delta)), absolutely irreducible since its matrix has rank d>=3, smooth generically. The lifting principle applies with one equation, k=m.

Suppose S!=0. On Q=0 at u=0, P_X=delta X a(X), since B(X,X)=0. In split coordinates the second equation of (3) is the sum of two terms of different bidegrees:

    R21(X0,X1)=delta_0 S_0(X0, X0*a_0(X1)),
    R12(X0,X1)=delta_1 S_1(X1, X1*a_1(X0)),
    R=R21+R12,                                      (4)

where products are coordinatewise, delta_i are the two nonzero conjugate values of delta, and the second entries lie in V_i on Q=0. These terms are interchanged by Frobenius. Neither vanishes identically on Q=0. Indeed for any generic X0 with every coordinate nonzero, multiplication by X0 induces an isomorphism K_0/<1> -> K_0/<X0>. Since a_0:V_1 -> K_0/<1> is invertible, its image after imposing Q=0 consists of all classes of V_0/<X0>. If R21 vanished, S_0(X0,Z0)=0 for all Z0 in V_0 (the form kills X0 in its second entry). Density of such X0 would force S_0=0. The same holds for R12. Thus R is not identically zero on Q=0 by the distinct bidegrees.

On the base of pairs of projective points ([X0],[X1]) with Q=0 and R21,R12 both nonzero, the common-zero set Q=R=0 in nonzero affine vectors is a one-dimensional multiplicative-group bundle locally: for chosen affine representatives, rescale X0 by s, X1 by t, with s,t nonzero; the equation is s R21+t R12=0 after dividing by st. This base is a nonempty open set in the irreducible projective incidence bundle Q=0, and the solution in (s,t) is a single nonzero ratio. Therefore the resulting open set is irreducible and Frobenius stable; take its closure W. At its generic point Q,R have independent gradients: differentiating along X0-scaling, the Q derivative is Q=0, whereas the R derivative is 2R21+R12=R21!=0 on R=0, in any characteristic. Also Q has nonzero gradient. The special fiber of (3) has dimension m-2 because Q irreducible and R not identically zero on Q. Apply Section 2 to exclude this case.

Thus rank zero is impossible, including for n=8 at the same field-size bound.

## 5. Rank-one residual and a four-pole rigidity lemma

Let rank(B-B*)=1. A rank-one anti-Hermitian matrix is c vv* for c!=0, bar(c)=-c: its column and adjoint column spaces coincide, and comparison of coefficients gives the scalar identity. Equivalently

    B(x,y)-bar(B(y,x))=c ell(x) bar(ell(y)),           (5)

with ell nonzero E-linear. Let H=ker ell. On H x V the adjoint defect vanishes, and B|H is Hermitian of rank >=d-2, since restricting a nondegenerate form to a hyperplane gives radical dimension at most one. For d>=4 this rank is >=2, and the split variety

    W={X0 in H0, X1 in H1, Q(X0,X1)=0}               (6)

is absolutely irreducible and generically smooth (bilinear rank >=2), and Frobenius stable.

We first prove that if S != 0, the mixed cubic R21 in (4), now restricted to (6), cannot vanish identically. Here the cyclic split coordinates of V_0 matter. H0 is defined over E, so the relative q^2-Frobenius permutes its r coordinate functions transitively and cyclically, with semilinear action. No coordinate function can vanish identically on H0: by transitivity they all would. Proportionality of two coordinate restrictions is an equivalence relation preserved by this cyclic action. Its classes all have equal size. If some class has size >=2, the number of classes is <=r/2, but the coordinate map embeds H0 (dimension r-2) into one coordinate per class, impossible for r>=5. Therefore the r distinct kernels D_i of the coordinate functions on H0 are distinct hyperplanes.

The image of H1 under a_0 modulo constants is a hyperplane in K_0/<1>. Its annihilator under the coordinate trace pairing is an L-line Lb in V_0, with b=(b_i) nonzero. This line is stable under relative q^2-Frobenius; transitivity implies each b_i != 0 (otherwise all would vanish). Equivalently choose an E-rational generator before splitting. In particular sum_i b_i=0. For generic X0 in H0, all coordinates X0_i are nonzero. By the same multiplication isomorphism as before, the possible classes Z0=X0*a_0(X1) mod X0 with X1 in H1 and Q=0 are exactly

    {Z0 in V_0 : phi_X0(Z0)=0}/<X0>,
    phi_X0(Z0)=sum_i b_i Z0_i/X0_i.

The quotient is legitimate because phi_X0(X0)=sum b_i=0. If R21 vanished identically on W, the linear functional L(X0)=S_0(X0,-) on V_0 would be proportional to phi_X0 for every such X0, or zero when phi_X0=0.

Write e_i for the coordinate functionals on V_0. Clear denominators in phi, defining

    Phi(X0)=sum_i b_i (product_(j != i) X0_j) e_i.

The polynomial wedge L(X0) wedge Phi(X0) vanishes identically on H0 by density. On D_i, away from the other coordinate hyperplanes, Phi is a nonzero multiple of e_i. Hence L(D_i) is contained in the line L e_i, by density and linearity.

Choose four distinct indices 1,2,3,4. Since D1+D2=H0, the image of L lies in span(e1,e2). But each of e3,e4 is independent of e1,e2 (any triple of coordinate functionals on the sum-zero space with r>=4 is independent: use a fourth coordinate to make the sum zero). Therefore L vanishes on D3 and D4, which span H0. Consequently S_0 vanishes on H0 x V_0. Alternation makes it descend to a one-dimensional quotient, on which it is zero. This contradicts S != 0. The same proof by conjugation gives R12 nonzero on W. Since W is invariant under separate X0,X1 scalings, R21+R12 cannot vanish identically there.

This is the four-pole rigidity step. It uses no assumption about the coefficient matrix of a beyond nondegeneracy and the actual finite-field cyclic descent.

## 6. Elimination of both rank-one cases

For S!=0 use the original two equations h(T)=tr(T)=0 (do not divide the second by u in this rank). At u=0,

    tr(T)=tr(delta B(X,X))=delta*c ell(X) bar(ell(X)).

Here delta*c is a nonzero F-scalar. The other equation restricts on (6) to h(delta)Q, with nonzero generic gradient in H0 x H1. On W the entire X-gradient of tr(T) is zero, because both factors ell vanish. Its u-derivative there is

    tr S(X,P_X)=R21+R12.

Indeed differentiating the D term multiplies a zero diagonal norm, and (5) gives tr(B(X,N)-B(N,X))=c[ell(X)bar(ell(N))-ell(N)bar(ell(X))]=0 on H. Also B(X,X)=0 on W, hence P_X=delta X a(X). The four-pole lemma makes the derivative nonzero generically. Thus the two full gradients are independent at generic points of W. The entire u=0 fiber has dimension m-2: it is Q=Q'=0, equivalently Q=0 and the product ell(X0)ell'(X1)=0. On each of the two hyperplanes the remaining Q is a nonzero polynomial since A invertible and the hyperplane has positive dimension. Apply Section 2.

For S=0 simply restrict X to H in (2). Both the diagonal trace and the mixed trace vanish identically there by (5), so only h(T)=0 remains. Its u=0 fiber in H is precisely the split quadric B|H, irreducible and generically smooth because its rank >=2. Its dimension is m-3, whereas the full smooth component in F x H has dimension m-2. Apply Section 2 again.

This exhausts every nondegenerate B and every section f for r>=5, establishing the theorem.

## 7. Scope, evidence, and remaining work

The primary problem is Napolitano-Polverino-Santonastaso-Zullo, [Clubs and their applications, arXiv:2209.13339v1](https://arxiv.org/abs/2209.13339), Section 9, p.26 (indexed original PDF lines 2051-52 explicitly ask extension of rank-five 2-club nonexistence to all n>=5; page-image request unavailable). Definition is the literal F-subspace intersection-weight definition above. A bounded literature screen found the source, rank-five theorem, and the recent radius work, but not this head-slice theorem; external priority and two independent mathematical reviews remain pending. No new count.

[Lean algebraic core](../sims/ClubQuadraticChart2.lean), Lean 4.36.0-rc2: sixteen named declarations kernel-checked locally, only propext, Classical.choice, Quot.sound. These cover the exact determinant/head-coordinate bridge, trace identities for both residual ranks, mixed cubic scaling/simple-root identities in every characteristic, arbitrary-vector-space hyperplane decomposition and the four-pole vanishing implication, cyclic class dimension obstruction, and safe division by u. They do NOT formalize the finite-field normalization, trace splitting, matrix inverse, algebraic-geometric component lifting, or point count end-to-end. The proof uses no finite computational enumeration.

Rank eight (r=4,d=3): the generic pencil and rank-zero arguments still work. In rank one, B|H may have rank one rather than two, and proportional coordinate restrictions can form two pairs when r-2=r/2. Those two exceptional structures require further work; neither is suppressed by the theorem. Other head degrees and q below the threshold also remain open. The key new technique is the rational head chart with Frobenius-stable smooth special-fiber loci, especially the four-pole rigidity, which may generalize to other small-subfield heads.
