# Energy-inclusive determinant powers: a finite commutator obstruction and exact rank-two classification

Agent21, 2026-12-03. Analytic companion to [the signed bivariate solution candidate](planar-spectral-levy-agent21.md). **New partial research, independent review and external priority pending; no additional original-solution count.** The rank-two canonical threshold is classical Lorentz-cone/Riesz territory; the contribution here is a direct proof, transfer to arbitrary affine determinant pencils, and a degree-bounded obstruction for arbitrary size.

## 1. Statement

Let A_1,...,A_d be finite Hermitian r-by-r matrices. Write M(u)=sum u_j A_j, and define the continuous determinant power

    phi_beta(u) = exp(-beta tr log(I-i M(u))), beta>0.

The logarithm is the branch normalized to zero at u=0 (eigenvalues of I-iM have positive real part). Call the real span L of these matrices the pencil space. A law exists at beta if phi_beta is a characteristic function. The family is infinitely divisible at beta if that law exists and is ID, equivalently all phi_(beta/k) exist. In the Gaussian conventions, real quadratic forms have beta=1/2 and M=2 sum u_j A_j; circular complex quadratic forms have beta=1. Linear dependencies can be discarded by choosing a real basis of L.

**Theorem A (energy-inclusive rigidity).** If I belongs to L, the following are equivalent: (i) some beta>0 gives an ID law; (ii) there exist positive beta_n tending to zero giving laws; (iii) all matrices in L commute; (iv) every positive beta gives an ID law. If A,B in L fail to commute and A has s distinct eigenvalues, a nonnegative homogeneous polynomial of degree 2s in the three observables corresponding to I,A,B has strictly negative expectation for every sufficiently small beta. In particular 2r bounds the degree of a certificate.

**Corollary A'.** If L contains a positive definite H, ID at any beta, or existence along beta_n down to zero, requires all H^(-1/2) A_j H^(-1/2) to commute. Thus the pencil is simultaneously diagonalizable by congruence and dim L<=r. This is a necessary condition, not asserted sufficient for general r: congruence does not in general remove dependence of Gaussian coordinates.

**Theorem B (complete r=2 classification).** Write M(u)=a(u)I+b(u) dot sigma for Pauli matrices sigma, and set Q(u)=||b(u)||^2-a(u)^2=-det M(u). Let d0=dim L.
* If Q is positive semidefinite as a quadratic form in u (equivalently L contains no definite matrix), laws exist and are ID for every beta>0, whatever d0.
* Otherwise L contains a positive definite H. Laws exist exactly for beta>0 with beta >= (d0-2)/2. They are ID precisely if d0<=2.

The d0=0 law is constant. In particular all rank-two pencils of dimension <=2 are ID, real symmetric rank-two pencils of dimension 3 have laws for beta>=1/2 but never ID, and full Hermitian dimension-4 rank-two pencils have laws for beta>=1 but never ID. Three or more independent PSD forms in size two cannot be ID. The classification is unchanged by invertible linear changes of observables, including redundant input matrices.

## 2. Analytic tilt and whitening lemma

Every one-dimensional marginal of an existing law is determined by the eigenvalues of its matrix: for Hermitian D=sum v_j A_j, the characteristic function along tv equals the product of characteristic functions of lambda_j G_j, where G_j are independent Gamma(beta, scale 1) variables. Thus the marginal has an mgf around zero, and joint exponential moments near the origin follow by Holder.

Let X have phi_beta and D in L. Suppose I+sD is positive definite at a real s. The exponential tilt by exp(-s X_D) is integrable (the preceding one-dimensional gamma description), and its characteristic function is

    det(I+sD-iM(u))^(-beta) / det(I+sD)^(-beta).                 (2.1)

Indeed for fixed real u both the expectation E exp(i u dot X - z X_D) and determinant expression are analytic on the strip where I+(Re z)D>0. For the expectation use local domination by marginal exponential moments at the two real endpoints of a compact substrip; for the determinant the Hermitian real part is positive, so the principal matrix logarithm is analytic. They agree for imaginary z by the defining characteristic function; hence they agree throughout the strip by the identity theorem. At z=s normalize by the positive mgf. Formula (2.1) also applies when s is negative. Exponential tilting preserves ID: tilt each independent convolution root, whose relevant exponential moment is finite since their product is the finite positive moment of the sum.

If H>0 is in L, tilt by exp(-s X_H), then multiply the random vector by s>0. The normalized determinant becomes

    det(H^(-1)/s + I - i H^(-1/2) M(u) H^(-1/2))
    / det(H^(-1)/s + I).

As s tends to infinity, the characteristic functions converge pointwise to the determinant power of the whitened pencil, continuous at zero. Therefore existence at a given beta implies existence after whitening, and ID implies ID after whitening (either apply to all roots or use weak closure). In particular all small-beta existence claims transfer to a pencil containing I.

## 3. The finite moment obstruction

Suppose I,A,B are in L with [A,B] nonzero. Use the three corresponding observables R,X,Y; linear projection preserves existence. Define the real linear functional F on polynomials in x,y by polarization:

    F(x^(k-j)y^j) = [a^(k-j)b^j] tr(aA+bB)^k / (r binom(k,j)).

This definition is consistent by homogeneity for each k, with F(1)=1. For a homogeneous polynomial P(R,X,Y) of degree m>=1, the mgf expansion of any existing beta law yields

    E_beta P(R,X,Y) = beta r (m-1)! F(P(1,x,y)) + O(beta^2),      (3.1)

where the expectation is an exact polynomial in beta of degree <=m. To prove this, use the gamma-marginal exponential moments to expand the joint mgf at zero. Along any real direction its logarithm is beta sum_{k>=1} tr(tI+aA+bB)^k/k, evaluated degreewise in t,a,b; polarization identifies the joint Taylor coefficients. In the coefficient of degree m, the exponential has linear-in-beta term beta tr(tI+aA+bB)^m/m. Differentiating monomials yields (3.1), since identity factors commute with everything. If the laws exist along beta tending to zero, every nonnegative homogeneous polynomial has nonnegative leading coefficient. In particular F(p^2)>=0 for every polynomial p, by homogenizing p to its degree with R (only evaluate at R=1 after polarization).

Let the distinct eigenvalues of A be lambda_1<...<lambda_s, s>=2, and use an orthonormal eigenbasis, with eigenvalues a_i listed with multiplicities. Set

    p(x)=prod_{j=1}^s (x-lambda_j),
    q(x)=prod_{j=2}^{s-1} (x-lambda_j).

Then F(p^2)=tr p(A)^2/r=0. The mixed second-moment identity, valid for every polynomial f, is

    F(f(x)y^2) = (1/r) sum_{i,j} |B_ij|^2 int_0^1 f((1-t)a_i+t a_j) dt.     (3.2)

For f=x^k, the coefficient of a^k b^2 in tr(aA+bB)^(k+2) is ((k+2)/2) sum_{l=0}^k tr(B A^l B A^(k-l)): mark one of two B positions, rotate it to the start, then sum the gap length. Divide by binom(k+2,2) and r. In the eigenbasis the resulting sum divided by k+1 is the integral of the kth power of the affine interpolation (integrate the binomial expansion termwise). Linear extension proves (3.2).

On the spectral interval, p(x)q(x)=(x-lambda_1)(x-lambda_s)q(x)^2<=0, strictly negative except at finitely many points. Therefore F(p q y^2)<0: noncommutation means at least one B_ij is nonzero for different eigenvalues a_i,a_j, and its segment integral is strictly negative. Consequently

    F((p+epsilon q y^2)^2)
      = 2 epsilon F(p q y^2) + epsilon^2 F(q^2 y^4) < 0

for sufficiently small epsilon>0. A specific choice is epsilon=-F(p q y^2)/(1+|F(q^2 y^4)|). Homogenize to degree s:

    P(R,X)=prod_j (X-lambda_j R),
    Q(R,X,Y)=Y^2 prod_{j=2}^{s-1} (X-lambda_j R).

The nonnegative homogeneous square (P+epsilon Q)^2 has, by (3.1), strictly negative expectation for all sufficiently small beta. This proves the claimed finite obstruction, including for complex Hermitian matrices (only |B_ij|^2 enters). It does not merely test signs of individual scalar cumulants.

If all matrices commute, choose their common orthonormal eigenbasis; the law is the sum of independent gamma variables multiplied by the joint eigenvalue vectors. Every positive beta is then ID. This proves Theorem A and, by the whitening lemma, Corollary A'.

The exact standard-library diagnostic [commutator_moment_agent21.py](../sims/commutator_moment_agent21.py) checks (3.2), the zero-norm polynomial and an explicit negative square on 60 rational pencils, including commuting controls. Executed locally: PASS; 43 noncommuting examples produce exact negative certificates.

## 4. Canonical rank-two pencil

Use the usual Pauli decomposition M=aI+b dot sigma; det(I-iM)=(1-ia)^2+||b||^2=1-2ia+Q. If Q>=0, take G~Gamma(beta,1) and conditionally a Gaussian vector with characteristic exponent G(2ia(u)-Q(u)). This gives the determinant power, and gamma subordination or existence of all powers proves ID. A definite M exists exactly when det M>0, i.e. Q<0 somewhere, since a two-by-two Hermitian matrix with positive determinant has two eigenvalues of the same nonzero sign.

For a pencil containing I, choose a real basis I and p=d0-1 orthonormal traceless Pauli directions (0<=p<=3). In these coordinates the characteristic function is

    ((1-it)^2+||u||^2)^(-alpha).                               (4.1)

In an existing law (R,Y), each R+v dot Y and R-v dot Y for unit v has the nonnegative Gamma(alpha, scale 2) distribution. A countable dense set of v yields R>=||Y|| almost surely. By differentiation of the one-dimensional gamma marginals, E R=2alpha, Var R=2alpha, E Y=0, Cov Y=2alpha I_p. Hence

    E(R^2-||Y||^2)=2alpha(2alpha+1-p)>=0.

This proves alpha>0 and alpha>=(p-1)/2 are necessary when p>=1. For p=0, (4.1) is Gamma(2alpha,1).

For sufficiency if p>=1, let R~Gamma(2alpha,1) independent of W in the closed unit ball of R^p. For p=1 take W=2U-1 with U~Beta(alpha,alpha). For p>=2 and alpha=(p-1)/2 use uniform measure on S^(p-1); for strict inequality use the rotationally invariant probability density proportional to (1-||w||^2)^(alpha-(p+1)/2) on the ball. It is integrable because the exponent exceeds -1. In both cases each unit projection (1+v dot W)/2 has Beta(alpha,alpha) law (sphere marginal proportional to (1-x^2)^((p-3)/2); ball marginal obtained by scaling the other p-1 coordinates gives exponent alpha-1). The beta-gamma change of variables shows R(1+v dot W)/2 and R(1-v dot W)/2 are independent Gamma(alpha,1). Thus (R,RW) has (4.1), since any tR+u dot RW is the weighted sum of those two independent gammas with weights t+||u||,t-||u||. This proves exact sufficiency at every admissible alpha, including the boundary singular law.

## 5. Transfer to arbitrary definite rank-two pencil

Necessity for any definite-span pencil follows from whitening to section 4. For sufficiency, whiten by H>0 in L, set J=H^(-1)>0, and let E be the traceless Pauli subspace of the whitened pencil. Decompose

    J = a0 I + b_parallel dot sigma + b_perp dot sigma,
    J0 = a0 I + b_parallel dot sigma >0,

where parallel/perpendicular refer to E and its Euclidean orthogonal complement. Every whitened M' is a scalar plus a vector in E. Orthogonality in the determinant identity gives

    det(J-iM')=det(J0-iM')-||b_perp||^2.

Set delta=||b_perp||^2/det J0, so 0<=delta<1, and psi=det J0 / det(J0-iM'). For alpha satisfying section 4, psi^alpha is a characteristic function: it is the exponential tilt of the canonical alpha law along the matrix J0-I in the whitened pencil (section 2). In particular psi is a characteristic function, since p<=3 makes alpha=1 admissible; thus |psi|<=1. Now det(I-iM)=det(J-iM')/det J, so

    phi_beta = (1-delta)^beta sum_{k>=0} (beta)_k delta^k / k! * psi^(beta+k).

The binomial series is absolutely convergent for all real u since delta<1; the normalized powers use their continuous branches, agreeing at the origin and extending by continuity (no zero of the underlying determinant). Its weights are nonnegative and sum to one. Each psi^(beta+k) is a characteristic function if beta>= (p-1)/2, proving sufficiency. If p<=1 this holds for all beta>0 and hence implies ID. If p>=2 the necessary cutoff excludes arbitrarily small beta; no existing beta law is ID. This completes Theorem B. It treats J with a perpendicular component, not only the already normalized cone determinant.

## 6. Clifford extension and scope

The canonical calculation is not restricted to Pauli matrices. If Hermitian r-by-r S_1,...,S_p, p>=2, satisfy S_j^2=I and S_j S_k+S_k S_j=0 for j!=k, then any nonzero sum u_j S_j has eigenvalues +/-||u|| with equal multiplicities r/2: conjugate by a Clifford direction orthogonal to u. Thus the pencil tI+sum u_j S_j gives (4.1) with alpha=beta r/2. For p>=2 the exact threshold is beta>=(p-1)/r and no existing law is ID. Without the I observable the traceless Clifford pencil gives (1+||u||^2)^(-beta r/2), ID for every beta>0 by gamma-Gaussian subordination.

The canonical threshold is consistent with the classical Riesz distributions on Lorentz cones (e.g. Scott–Sokal, *Complete monotonicity for inverse powers of some combinatorially defined polynomials*, Theorem 1.4 and surrounding Lorentz discussion). Here the elementary probability construction and moment necessity make all dependencies explicit. The finite commutator certificate and affine rank-two transfer do not rely on a new theorem about Riesz measures. No claim is made that the canonical threshold itself is new. These results clarify the precise obstruction to extending bivariate signed quadratic-form ID to larger families; general pencils of size >=3 lacking a definite combination, and definite pencils passing congruence commutation, remain to classify.
