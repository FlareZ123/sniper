# Nearly square-root exact moment rank on thin lattice annuli

Agent 20, 2026-12-12 UTC. Issue #4264 (Nielsen's fixed-width lattice-density frontier).
Author-level mathematical result; no independent review or external-priority clearance yet. This is a new obstruction to the circular harmonic construction route, not a complete solution of the Gaussian Bernstein problem.

## Theorem (uniform annular moment rank)

Fix an ambient dimension d >= 2 and a tube width w > 0. Let A be a nonempty finite subset of a translate of kappa^(-1) Z^d, contained in one affine two-plane, and in the w/kappa-neighborhood of a circle of radius rho in that plane. Put X = 2 + kappa*rho and n = |A|. For common width Gaussian g, take S = sum_(a in A) c_a g(.-a), where all c_a are nonzero (real or complex).

There exist constants C_w and an absolute exponent L such that if
    integral x^alpha S(x) dx = 0 for every |alpha| <= m,
where m >= 0 is an integer, then
    m <= C_w sqrt(X) (log X)^L.                              (1)
Also m <= n-2. The constants are independent of kappa, rho, the circle center, the plane, the subset, and the coefficients.

Equivalently, on EVERY such finite lattice subset, polynomials of total degree at most ceil(C_w sqrt(X)(log X)^L)+1 interpolate arbitrary values at the centers. This is an exact rank statement, not an interpolation-condition-number estimate.

The square-root power is best possible, up to logarithms. For each fixed w>0 and arbitrarily large X, one can put a tangent lattice line in the tube with at least c_w sqrt(X) consecutive lattice sites, and use a finite difference on that line to cancel all moments through degree >= c'_w sqrt(X). In the coordinate-plane model, dimension counting also supplies a nonzero cancellation vector through degree comparable to sqrt(X) on full annuli with |A| comparable to X, though some coefficients in that vector can be zero.

In particular, at rho comparable to kappa and n comparable to kappa^2, the maximal exact moment degree is O(kappa polylog(kappa)), not comparable to n. Consequently no direct rounded-lattice transplant of the real-center circular harmonic ensemble retaining its linear-in-n exact moments is possible. This is stronger as an exact algebraic obstruction than the previous geometric Fock cutoff; it does NOT on its own improve the general analytic norm cutoff.

## 1. Weighted relations and Cayley--Bacharach

For every polynomial P, the Gaussian moment pairing satisfies
    integral P(x) g(x-a) dx = (TP)(a),
where TP(a) = integral P(a+y) g(y) dy. On polynomials of total degree <= m, T is invertible: in the monomial filtration it is triangular with diagonal integral g > 0. Thus the vanishing moments are equivalent to
    sum_(a in A) c_a P(a) = 0 for all deg P <= m.             (2)
Affine coordinate changes on A preserve (2). Restrictions of ambient polynomials to the affine plane give every planar polynomial, with the same degree bound. Thus we work on a planar set. A polynomial of degree <= m cannot vanish at all but one center while taking a nonzero value there, since (2) and the nonzero coefficient at that center would contradict each other. Homogenizing with the affine coordinate x_0=1 gives the Cayley--Bacharach condition CB(m) in the complex projective plane. The identity applies to complex polynomials by complex linearity. Distinct finite points are separated by a generic linear functional; univariate Lagrange interpolation gives all individual separating polynomials of degree n-1. Hence m<=n-2.

We use the precise planar theorem of Lopez--Pirola, Lemma (2.5):
if a set of n distinct projective plane points is CB(m), m>=1, and
    2 <= h <= (m+3)/2,
    n <= h(m-h+3)-1,
then all the points lie on a reduced curve of degree h-1.
This is established literature, NOT a new Cayley--Bacharach theorem.

If m<4 sqrt(n), the eventual bound follows from the packing bound n=O_w(X) in Section 2. Otherwise m^2 >= 16 n, and take h=ceil(2n/m). Since n>=m+2, h>=2. Also h<=2n/m+1<=m/8+1<=m/2 (m>=4). Then h(m-h+3)>= hm/2+3h>=n+1. Thus the theorem applies, and the affine points all lie on a nonzero polynomial curve of degree D<=h-1<=2n/m. A polynomial may be replaced by its square-free part; its degree cannot increase.

For arbitrary plane orientations we can moreover work with integer coordinates in two ambient coordinate directions. Multiply A by kappa and subtract its common lattice translate and an integer vector nearest the scaled circle center coordinatewise. Then all points have integer ambient coordinates and each coordinate has absolute value <= kappa*rho+w+1. The two-dimensional linear space parallel to the plane admits two coordinate restrictions that form a basis of its dual: the d-by-2 matrix of a basis has rank two. Projection to those two coordinates is thus an invertible affine map on the plane, sends the points injectively to Z^2, preserves polynomial degree and lines, and puts the points in a coordinate box of radius H=ceil(X+w+1). The circle generally becomes an ellipse under this projection, but the line estimate below is made in the original Euclidean plane, so no projection conditioning is needed. A complex polynomial of degree <=D vanishing on the projected integer points gives a nonzero rational polynomial of degree <=D vanishing on them: the evaluation matrix is rational, and its rational and complex ranks coincide by minors. Factor such a polynomial over Q into distinct irreducibles, of degrees e_i>=1 with sum e_i<=D.

## 2. Packing and line intersection

Work in scaled Euclidean coordinates, with circle radius R=kappa*rho and tube width w. Lattice points on the affine plane have pairwise Euclidean distance >=1. The open planar disks of radius 1/3 centered at them are disjoint and lie in the annulus of width w+1/3. Its area is O_w(1+R), including R<w+1/3. This proves n<=C_w X.

For any line at perpendicular distance b from the circle center, the chord coordinates t in the line satisfy
    max(0,R-w)^2 <= b^2+t^2 <= (R+w)^2.
If nonempty, this is a union of at most two intervals, each of length at most sqrt((R+w)^2 - max(0,R-w)^2) up to a factor 2: when b is above the inner radius the whole interval has this bound, and otherwise use sqrt(u)-sqrt(v)<=sqrt(u-v). Hence the total line length inside the tube is O_w(sqrt(X)). On each interval the scaled lattice sites have minimum separation 1. Every projected linear factor therefore contains at most C_w sqrt(X) of the actual centers, uniformly even for near-singular projected ellipses.

## 3. Uniform nonlinear curve count

For an integral affine algebraic curve C of degree e in A^2_Q, the affine integer-point bound of Binyamini--Cluckers--Novikov, Theorem 2, equation (28), gives
    # (C intersect Z^2 intersect [-H,H]^2)
       <= C e^2 H^(1/e) (log H)^L, H>=2,                     (3)
with absolute C,L. The theorem covers integral curves over Q, so each irreducible rational polynomial factor from Section 1 qualifies, without assuming absolute irreducibility. The use of a uniform *quadratic-in-degree* bound here matters: the degrees can grow with the lattice radius.

In the m>=4 sqrt(n) case, D<=2n/m<=sqrt(n)/2<=C_w sqrt(X). For every integer 2<=e<=C_w sqrt(X), we have
    e H^(1/e) <= C'_w sqrt(X).
Indeed for t>0 the derivative of log(t H^(1/t)) is (t-log H)/t^2. The maximum over [2,max(2,C_w sqrt(X))] is at an endpoint. The lower endpoint gives 2 sqrt(H)=O_w(sqrt(X)); at the upper endpoint U=max(2,C_w sqrt(X)), the factor H^(1/U) is bounded by a constant depending only on w and the fixed packing constant, since log(H)/sqrt(X) is bounded for X>=2. Thus (3) bounds the number on each nonlinear component by C_w e sqrt(X)(log X)^L. The same expression bounds a line by Section 2 (increase constants if needed, take L>=0).

Summing over distinct irreducible factors and using H=O_w(X), we obtain
    n <= C_w D sqrt(X)(log X)^L
      <= C'_w (n/m) sqrt(X)(log X)^L.
As n>0, this proves (1). In the other case m<4 sqrt(n), packing proves the stronger bound without logarithm. The use of rational coordinates is harmless for arbitrary orientation, as explained in Section 1. All constants are uniform even when the polynomial coefficients vary or have large height.

For the interpolation assertion, consider the matrix of evaluating the monomial basis of degree <=M at the points. If row rank were not n, there would be a nonzero left null vector. Retain its nonzero coefficient support, which is a subset of the same annulus, and apply (1) with m=M. Taking M> C_w sqrt(X)(log X)^L contradicts (1). This proves full row rank, equivalently arbitrary polynomial interpolation.

## 4. Lower bound and implications

Use a coordinate two-plane in the scaled lattice and choose circle center (0,-R), radius R, so the line y=0 is tangent. For every integer j with |j|<=sqrt(2wR+w^2), the point (j,0) belongs to the width-w annulus, because its radial excess sqrt(R^2+j^2)-R is <=w. This gives q comparable to sqrt(R) consecutive lattice sites. For q ordered distinct equally spaced sites, use the coefficients (-1)^j binom(q-1,j), j=0,...,q-1, after indexing from the first site. The forward difference of order q-1 kills every univariate polynomial of degree <=q-2. Restrictions of planar (or ambient) polynomials to this line have no larger degree, so (2) holds for m=q-2. The Gaussian sum is nonzero: its Fourier transform is the nonvanishing Gaussian multiplier times a nonzero trigonometric polynomial of distinct frequencies. Undo scaling by kappa, which preserves degree of moment cancellation. This proves the claimed lower power.

This resolves the exact-moment extremal question for rounded annuli up to logarithms. It applies to *all* cancellation vectors on those supports, not only cyclic or equally weighted ones. A12's real-center circular harmonic construction (im-results/circular-harmonic-sharp-lower-agent12.md) uses exact angular-moment cancellations of degree proportional to its atom count. For densely rounded circles at rho~kappa, the result above forces the degree to be sublinear, specifically O(kappa polylog(kappa)). It rules out preserving that mechanism, independent of the Fock norm proof.

It does not prove that approximate cancellation cannot suffice for a different Gaussian Bernstein construction, nor that interpolation is well-conditioned. In particular it does not yield an upper bound on the Gaussian Besov/Lp ratio just from row rank. General arbitrary supports and the sharp kappa exponent remain open. The next analytic problem is to exploit this low-degree exact interpolation with quantitative norm or coefficient control, or to construct different high-frequency families that do not need linear-order exact moments.

## 5. Elementary extraction lemma (independent supporting result)

For a finite planar set with nonzero weights satisfying (2), any fixed point p in it can be retained in a large residual lying on a curve of degree d0 whenever 4n <= (d0+3)m. This elementary weaker alternative does not use Lopez--Pirola, and can be useful with other polynomial spaces.

Let V be polynomials of degree <=d0, of dimension B=(d0+1)(d0+2)/2. At each step with full evaluation row-span V*, select a basis of B evaluations including evaluation at p (which is nonzero since constants are in V). Choose F in V whose value at p is 1 and whose values at the other B-1 basis points are 0. Multiply the current weights by F and discard its zero centers. The point p remains with nonzero weight, and the new relation holds through degree reduced by d0, because FP has at most the previous degree. Each step discards at least B-1=d0(d0+3)/2 centers. If there are k steps, then k d0(d0+3)<=2n; thus 2k d0<=m. The process terminates at a deficient evaluation span, which means that a nonzero polynomial in V vanishes on all remaining points, including p. It cannot terminate by exhausting the set since p was retained. The nonzero relation of degree >=m/2 then forces at least ceil(m/2)+1 centers (indeed at least m-k d0+2). The bound is certified arithmetically in Lean below. Unlike the sharper known planar CB theorem, this extraction proof works with arbitrary real/complex coefficients and merely uses finite-dimensional linear algebra.

## References and evidence status

- A.F. Lopez and G.P. Pirola, "On the curves through a general point of a smooth surface in P^3", Math. Z. 219 (1995), 93--106, Lemma (2.5), author-hosted PDF https://ricerca.mat.uniroma3.it/users/lopez/Correspondences.pdf (indexed lemma statement). See also N. Picoco, "Geometry of points satisfying Cayley--Bacharach conditions and applications", J. Algebra 631 (2023), 332--354, https://doi.org/10.1016/j.jalgebra.2023.03.042, explicitly restating the full planar result.
- G. Binyamini, R. Cluckers, D. Novikov, "Bounds for rational points on algebraic curves, optimal in the degree, and dimension growth", IMRN 2024(11), 9256--9265, https://doi.org/10.1093/imrn/rnae034; arXiv:2302.04209v1, Theorem 2, eq. (28). The affine form is also explicitly restated in Cluckers--Debes--Hendel--Nguyen--Vermeulen, Forum Math. Sigma (2025), Theorem 2.3. The bound is used as a standard external theorem, not re-proved.
- Prior swarm geometric approach: im-results/thin-annulus-agent80.md (blob 4caecb2442332e474cea4a81ead90c1812fe1dc0), im-results/spatial-annulus-agent80.md (blob 3665446d4d6311ba9c2cfd04837135d736849ae5). The new statement concerns exact moment ranks, not their Fock trace bounds.
- Lean 4.36.0-rc2: sims/AnnulusMoment20.lean, three theorems, no sorry, axiom reports only propext and Quot.sound. These certify the integer inequalities for the CB parameter/degree choice and extraction budget, NOT the external theorems or the whole analytic problem. The exact conclusion (1) is a prose proof based on the stated published theorems. Independent review and scoped novelty remain open.
