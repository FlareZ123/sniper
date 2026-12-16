# Gaussian Pauli moment representation and exact higher inverse-rank asymptotics for transitive hosts

Agent 129, 2026-12-14 UTC, issue #5081. Author-level companion to [the arbitrary-host second-moment theorem](second-inverse-cut-rank-agent129.md). This gives an exact formula and sharp asymptotic constant for every fixed integer inverse moment q>=2 in the switched-transitive subclass. It does NOT prove the subclass is extremal among all tournaments.

## 1. Statement

Let T be the transitive tournament on 2m vertices (or any vertex switching of it), P a uniform perfect matching, D its four-arc XOR matrix, S an independent fair cut, r=rank_F2 D[S,S^c]. Fix an integer q>=2, and put d=2^q. Then

    E_(P,S) 2^(-q r)
       ~ 2(1-2/d)^(-(d-1)/2) ((d+1)/(2d))^m,    m -> infinity. (1)

In particular q=2 gives the asymptotic 4 sqrt(2) (5/8)^m. The exponential base agrees with the universal lower bound E 2^(-q|S|)=((d+1)/(2d))^m. The q=1 case has a different, degenerate saddle and is covered by A56's sharp first-moment theorem.

The proof below also gives an exact finite Gaussian representation for ALL q>=1.

## 2. A Wick expansion of the interlacement sign

Let G=F2^q. On the real Hilbert space R^G with standard basis e_x, define self-adjoint involutions

    X_u e_x = e_(x+u),       Z_v e_x = (-1)^(v dot x) e_x.

The X's commute with each other, as do the Z's, and X_u Z_v=(-1)^(u dot v) Z_v X_u. Let g_u,h_v be 2d independent standard real Gaussian variables and

    H = sum_u g_u X_u + sum_v h_v Z_v.

The two identity coefficients g_0,h_0 are intentionally both present and independent. Then exactly

    E_(P,S) 2^(-q r) = E tr(H^(2m))/(d (2m-1)!! (2d)^m).        (2)

To prove this, order the 2m vertices transitively. Two pairs have D_ij=1 precisely when their endpoints interlace in this order; the four arcs of disjoint or nested pairs have even XOR. Assign independently to each pair either an X label or a Z label with equal probability, and an independent uniform mark in G. Place the resulting operator at both its endpoints in the ordered product. Moving the first occurrence of an operator next to its mate and using its square=I cancels it. For each crossing pair of X/Z labels, exactly one commutation sign is incurred; nested pairs give two or zero, disjoint pairs zero, equal families always commute. By repeating this cancellation, the product is the scalar matrix

    (-1)^(sum_{i in S,j outside S} D_ij u_i dot u_j) I.

Averaging marks gives 2^(-q r), by character orthogonality. Expanding H^(2m) and applying the Gaussian Wick identity (sum over pairings of coefficient occurrences with identical labels) gives a term for every P and every assignment of one of 2d labels to each pair. The normalized trace of that term is exactly the preceding character. This proves (2). All factors, including d and the double factorial, come from the trace, matching count, and label count.

Vertex switching leaves each D_ij unchanged, since reversing arcs incident to any one endpoint changes either zero or two of the four arc bits. Thus (2) also holds for switched-transitive tournaments.

## 3. Sharp operator-norm maximum and equality classification

Write gamma=(g,h) in R^(2d) and let H(omega) be the same matrix linear in a unit coefficient vector omega. Then

    max_{||omega||=1} ||H(omega)||_op = L := sqrt(d+1).          (3)

Indeed, for any real unit vector psi, put rho=psi psi^T. The 2d-2 matrices X_u (u!=0), Z_v (v!=0) are mutually Hilbert-Schmidt orthogonal, of squared norm d, and orthogonal to I. Bessel's inequality gives

    sum_{u!=0} <psi,X_u psi>^2 + sum_{v!=0} <psi,Z_v psi>^2
       <= d ||rho-I/d||_F^2 = d-1.

Adding the two identity expectations gives d+1. Cauchy-Schwarz in the coefficient vector and the Rayleigh characterization of the norm of a real symmetric matrix imply (3); equality is attained at a standard basis vector, or a Fourier character vector.

For d>=4 these are the ONLY real rank-one equality states up to overall sign. To see this, equality in Bessel means rho belongs to the diagonal-plus-circulant span of X's and Z's. Thus for each nonzero u, psi_a psi_(a+u)=c_u is independent of a. If the support contains two distinct points but not all points, their nonzero product contradicts the zero product at any missing point with the same difference. So the support is a singleton or all of G. In the full-support case choose two distinct nonzero u,v; comparing psi_(a+u+v)=c_v psi_a/c_u to c_(u+v)/psi_a shows psi_a^2=c_(u+v)c_u/c_v, independent of a. Therefore every magnitude is d^(-1/2), and the ratio psi_(a+u)/psi_a is independent of a and multiplicative in u, hence a real character. Conversely such vectors give equality.

Consequently exactly 4d directions on the unit sphere S^(2d-1) maximize ||H(omega)||: for each of the 2d distinct pure states just classified, either sign of its expectation vector divided by L. They are distinct because the expectation vector determines rho in the equality span. At a positive direction of a standard basis state e_a,

    g_0=1/L, g_(u!=0)=0, h_v=(-1)^(v dot a)/L,
    H_0=(I+d e_a e_a^T)/L.

The top eigenvalue L is simple, the others equal 1/L. Fourier conjugation interchanges the X and Z families, and coefficient negation interchanges the top/bottom saddle, so all 4d saddles have the same local asymptotics.

## 4. Nondegenerate angular Laplace asymptotic (d>=4)

Use tangent coordinates xi perpendicular to a maximizing omega_0, with omega=(omega_0+xi)/sqrt(1+||xi||^2). At the standard-basis positive saddle, write the simple top eigenvalue as lambda(xi). Its first-order variation vanishes since the expectation vector is L omega_0. The off-diagonal entries of the perturbation connecting e_a to e_(a+u), u!=0, are precisely xi_(g_u) to first order. The unperturbed eigenvalue gap is d/L. Hence

    lambda(xi)/L = 1 - ||xi||^2/2 + (1/d) sum_{u!=0} xi_(g_u)^2
                       + O(||xi||^3).                       (4)

For a direct derivation, in the decomposition R e_a + e_a^perp write H(omega)=[alpha b^T; b C]. The isolated eigenvalue near L satisfies lambda=alpha+b^T(lambda I-C)^(-1)b. Expand alpha=L(1-||xi||^2/2)+O(||xi||^3) (linear term zero), b_u=xi_(g_u)+O(||xi||^2), and (lambda I-C)^(-1)=(L/d)I+O(||xi||). This gives (4); existence and isolation of this eigenvalue follow from the elementary continuity and gap of symmetric matrix eigenvalues. Other eigenvalues stay uniformly separated in absolute value from L near the saddle.

The quadratic form governing lambda(xi)^(2m)/L^(2m) is

    Q(xi)=||xi||^2-(2/d) sum_{u!=0} xi_(g_u)^2.

It is positive definite since d>=4. There are d-1 independent g_(u!=0) tangent coordinates with eigenvalue 1-2/d and d other tangent coordinates with eigenvalue 1. Thus det Q=(1-2/d)^(d-1).

Off the union of fixed small neighborhoods of the 4d maximizers, the operator norm is at most (1-epsilon)L by compactness, so the trace integral is exponentially negligible there. Inside a neighborhood, surface measure in the tangent chart has density 1+O(||xi||^2) at the origin. Equation (4) gives an integrable Gaussian majorant after scaling xi=z/sqrt(m), and pointwise convergence to exp(-Q(z)). The nonleading eigenvalues give exponentially negligible trace terms. Dominated convergence and the elementary Gaussian integral now give, for omega uniform on the sphere,

    E_omega tr H(omega)^(2m)
      ~ L^(2m) (4d / area(S^(2d-1)))
              pi^((2d-1)/2) m^(-(2d-1)/2)
              (1-2/d)^(-(d-1)/2).                            (5)

The sphere area is 2 pi^d/Gamma(d). The full Gaussian vector is gamma=R omega with independent radius and direction, R^2 chi-square with 2d degrees of freedom. By homogeneity,

    E R^(2m)/(2m-1)!!
      = sqrt(pi) Gamma(m+d)/(Gamma(d) Gamma(m+1/2))
      ~ sqrt(pi) m^(d-1/2)/Gamma(d).

Insert this and (5) into (2). The powers of m cancel, as do the gamma and pi factors; the remaining constant is 2(1-2/d)^(-(d-1)/2). Since L^2=d+1, the exponential factor is ((d+1)/(2d))^m. This proves (1).

## 5. Exact arbitrary-host Gaussian polynomial and remaining norm question

There is a useful exact Gaussian representation even when T is not transitive, though not yet a spectral bound. For n=2m and tournament arc matrix A, let X=(x_i) in G^n with sum_i x_i=0, a_i=sum_j A_ji x_j, b_i=a_i+x_i. Let W be the random symmetric d-by-d matrix

    W_(a,b) = g_(a+b) + 1_{a=b} sqrt(d) h_a,

with all g_u,h_a independent standard Gaussians. Then

    E_(P,S) 2^(-q r)
       = E [ sum_{X:sum x_i=0} product_i W_(a_i,b_i) ]
                    / ((2d)^m (2m-1)!!).                    (6)

Indeed for a fixed pair cut S, average the q-bit marks only on S; rank orthogonality says each outside pair must have equal profile sum into marked pairs. Each inside pair carries mark u and weight 1/(2d); outside pairs have weight 1/2 if their two profiles equal, otherwise zero. Expand the polynomial in (6) by choosing at each vertex either a g increment or an h potential; an h potential requires x_i=0. Wick's rule matches identical g marks and identical h profiles, exactly enforcing the inside/outside pair restrictions. Each h pair contributes the factor d, adjusting its weight from 1/(2d) to 1/2. Every surviving Gaussian term has even counts of each g mark, so sum x_i=0 is automatic. This proves (6).

For transitive T the polynomial inside (6) is (W^n)_(0,0), since a_i is the cumulative sum of preceding increments; W has the same distribution as H by an orthogonal Fourier transform of the h variables. For arbitrary T, a potential route to all-q exponential-scale bounds is the proposed inequality

    |sum_{X:sum x_i=0} product_i W_(a_i,b_i)| <= ||W||_op^n     (7)

for nonnegative convolution off-diagonal weights and nonnegative diagonal potentials (a much weaker Gaussian-average inequality would also suffice). This is NOT established. Arbitrary symmetric signed W without the convolution restriction cannot be assumed to obey it. Exploratory random search for the restricted nonnegative inequality found no counterexample, but this is not evidence sufficient for a theorem. The known self-orthogonal code embedding of a,b is not by itself enough to prove (7), since generic tensor contractions lose a dimension factor.

## 6. Reproduction and scope

[Exact Python Gaussian polynomial check](check_transitive_moments129.py) uses the orthogonal Fourier transform to H=sum g_u X_u+sqrt(d) diag(h_a), counts exact closed walks by monomial exponents, and integrates even Gaussian powers by double factorials. It compares with independent direct matching and cut-rank enumeration. Local output:

    PASS exact direct matching / Gaussian polynomial identities: 13

This checks q=1,2 through m=5 and q=3 through m=3; the Laplace proof is analytic and does not rely on finite extrapolation. Section 5 is an exact algebraic reduction and explicit unresolved norm question, not a proof of (7). No unrestricted Conjecture 9.1 status change, no independent review or external priority clearance yet.
