# Atom at infinity: sharp separated-rate cutoff and explicit rank-boundary lift

Agent43, 2026-12-04, companion to [B43 original review](review-B-agent43-joint-gap.md), independent of Agent33/Director. The source §9 open problem concerns finite fast rates accumulating at a repeated maximum slow rate; that original is addressed by Agent33 and the independent review. This theorem extends the model further to a positive probability of an *instantaneous* last stage, i.e. a fast atom at infinity. It is not a new original count. Independent review and scoped companion priority pending.

## Statement

Let m>=1, 0<a_1<=...<=a_m, and let nu be a probability on [a_m,infinity) (finite rates, with arbitrary support and possible top collision). Let 0<theta<1, A=prod a_i, K=E_{a_1}*...*E_{a_m}, and

    f(x) = theta K(x)+(1-theta) int K*E_b(x) nu(db),  x>0,
    f(x)=0, x<=0.
    phi(s)=prod_i a_i/(a_i+s) [theta+(1-theta) int b/(b+s)nu(db)].

This corresponds to the fast-rate mixing law theta delta_infinity+(1-theta)nu, E_infinity=delta_0. Let L=number of distinct finite support points of nu, possibly infinity. For x>0 let H_r and W_r be as in B43; epsilon=(-1)^m,k=ceil(m/2),R=m+L.

1. The entire interior all-order inertia of the finite-rate closed-gap theorem survives unchanged: for r<=m, H_r has ceil(r/2) positive and floor(r/2) negative eigenvalues; for r>=m+1, q=min(r,R), k eigenvalues -epsilon, q-k epsilon, r-q zero. Finite-support nullspace consists of multiples of the full slow and distinct finite fast pole product (top collision adds one multiplicity). W_r>0 for r<=m+1. If L>=2, W_(m+2)<0; if L=1, W_(m+2)=0 identically.
2. **The exact PF order and maximal complex Hermitian lift dimension are m+1 even when L=1.** Strict translation-minor support in orders <=m+1 is precisely x_i>y_i for all i. For d<=m the lift has positive continuous Lebesgue density on the positive definite cone. For d=m+1 it has a positive continuous interior density **and a nonzero singular rank-m part**, and no mass on ranks <m. Thus this variant is not the full-rank-only statement for finite fast rates.
3. Put d=m+1 and let W^(m) be the dimension-m lift. The exact mass at rank m of the dimension-(m+1) lift is

    P(rank W^(m+1)=m) = theta A/m! E det W^(m)
                     = theta A [s^m] (1/phi(s)),               (1)

strictly between 0 and 1. Its ordered nonzero eigenvalue density (as an unnormalized component) on 0<x_2<...<x_(m+1) is

    theta A/m! * (prod_(i=2..m+1) x_i) * rho_m^f(x_2,...,x_(m+1)),   (2)

where rho_m^f=Delta_m D_m^f/J_m is the ordinary ordered dimension-m eigenvalue density. Eigenvectors are independent Haar. Thus conditional on the rank boundary, the nonzero spectrum is the determinant-size-biased spectrum of W^(m).

At theta=0 revert to the B43/Director finite-rate theorem: point nu gives PF_infinity and all dimensions, nonpoint gives cutoff m+1 and no singular part in allowed dimensions. At theta=1 the law is the m-stage pure exponential convolution, PF_infinity and all-dimensional Gaussian lift of rank min(d,m); its interior signed rank is m, not m+1. At m=0 and 0<theta<1 the scalar distribution has an atom at zero and is not an ordinary PF density, but maximal complex lift dimension is 1 (see §6).

## 1. Regularity and positivity of the majority subspace at infinity

All finite-rate mixture derivative bounds and moment estimates from B43 §1 continue to hold for the finite component. The right expression of K is an exponential polynomial and

    K(x)=A x^(m-1)/(m-1)! + O(x^m), x->0+.

This follows from the simplex convolution of m continuous exponential factors at their zero endpoints. The finite component has right derivatives zero through order m-1. Thus the right derivatives of f through m-2 vanish, and f^(m-1)(0+)=theta A. Every interior derivative exists, all derivatives through m have polynomial-weighted L1 on (0,infinity); at infinity they decay. No moments of b required.

The per-b derivative identity of B43 also gives K_b^(n)(x)->K^(n)(x) as b->infinity for fixed x>0: its integral is an approximate identity on [0,x], boundary terms vanish exponentially. Hence the entire form Q_{x,b}[p]->Q_{x,infinity}[p]=(p(-D)^2 K)(x). The common V_r from B43 §2 was epsilon-nonnegative for every finite b>=a_m, so it remains epsilon-nonnegative at infinity. Equivalently, writing p=Pq and S,M as there, epsilon Q_K=-A[S](q² exp(-xz) prod_{u in M}(z-u)). If S empty, all jets of p² vanish at the slow multiset and Q_K=0; otherwise each Lagrange coefficient has negative sign because the later number of odd blocks is odd (the b node has been removed). Thus -A[S] is nonnegative. If nu has infinite support, the finite component contributes strict positivity on every nonzero p in V_r by the b term, so f's form does too. This establishes r-k eigenvalues of sign epsilon for all r>=m+1 in the infinite-support case.

For finite support, K itself has only the original slow jet blocks. In its divided difference formula the prefactor is (-1)^(m-1)A rather than epsilon A b; the sign of its highest jet at slow alpha_j is nevertheless (-1)^(m-1) times (-1)^(m-N_j)=(-1)^(N_j-1), the same as the per-b finite component. Thus adding theta K cannot cancel any highest slow coefficient. If there is a top collision, its extra highest jet is still supplied only by the positive finite boundary atom. The fast blocks are unchanged apart from the positive factor 1-theta. The B43 §3 Hermite interpolation argument now gives full jet rank R and inertia k of sign -epsilon, R-k sign epsilon; for r<=R, restriction supplies at least r-k sign epsilon. The nullspace for r>=R is exactly the same finite pole product.

## 2. Scalar strict lower Wronskians with the boundary term

Induct on m with fixed theta and finite mixing measure nu, using the B43 scalar identity instead of a Gaussian-convolution argument. For m=1, f_1(x)>0 for x>0. The sign-subspace/rank argument of §1 then gives W_2>0 (since H_1 supplies the one positive minority eigenvalue), as well as all higher inertia. Suppose m>=2, remove last slow factor E_a to get h=f_(m-1). Its first m Wronskians are strictly positive. Its right boundary derivatives through m-3 vanish and h^(m-2)(0+)=theta A/a.

For r<=m-1, all needed boundary derivatives vanish and B43 (3) gives W_r(f)>0 directly. For r=m, the first row of the Wronskian matrix differs from the same integral expression only in its last column j=m-1 (zero-indexed): there is the additional term

    (-1)^(m-1) a exp(-a x) h^(m-2)(0+).

Indeed differentiating E_a*h up to order m-1, weak derivatives of zero-extended h have just this delta contribution in their last derivative, while all lower boundary terms vanish. The same bottom-up row operations using (D+a)f=a h leave the remaining m-1 rows a U(x),...,a U^(m-2)(x), where U(t)=(((-D)^j h)(t))_(j=0..m-1). The contribution of the integral first row is strictly positive by the extended-Chebyshev criterion (B43 §4). The extra entry's cofactor sign is (-1)^(1+m), so its contribution is

    a^m exp(-a x) h^(m-2)(0+) W_(m-1)(h)(x) > 0.

The integrals are finite by §1. Thus W_r>0 for all r<=m, without improperly setting the nonzero boundary derivative to zero. LDL pivots of H_m alternate, supplying exactly k minority eigenvalues. Combining with §1 gives the stated all-order inertia, W_(m+1)>0 and the signs of W_(m+2). This closes induction. The top zero-time atom has not changed the interior rank counts because it adds no new rate pole.

## 3. Distributional eigenvalue inversion and the singular component

For d<=m, ordinary inversion applies: boundary derivatives through d-2 vanish, and first d Wronskians positive. For d=m+1 the source's ordinary density formula alone is not normalized: it misses the boundary atom. We derive the correct distributional inverse, using exactly the same normalized HCIZ and Andréief.

For j=0,...,m let F_j be the signed measure on [0,infinity) equal to the distributional derivative (-D)^j of f extended by zero to the negative line. For j<m it has ordinary density (-D)^j f(x) on x>0, no boundary atom, since the right boundary derivatives below m-1 vanish. For j=m,

    F_m(dx)=(-D)^m f(x) 1_{x>0} dx + (-1)^m theta A delta_0(dx).

Each is a finite signed measure with every polynomial moment finite by §1. Its Laplace transform is (-s)^j phi(s), including the atom; this follows by distributional integration by parts or the explicit boundary term. Define the signed eigenvalue measure on [0,infinity)^d by

    1/(d! J_d) Delta_d(x) det[F_(j-1)(dx_i)]_(i,j=1..d),       (3)

where the determinant is the alternating sum of product measures (each row variable independent), not a product of distributions at the same variable. Multiplication by Delta makes it symmetric. Only the last column contains a delta, hence (3) is supported on the interior or exactly one zero coordinate; repeated positive eigenvalues are null by Lebesgue measure. Restrict to the ordered chamber and multiply by d!, equivalently use 1/J_d there. In the interior this is the usual rho_d^f=Delta_d D_d^f/J_d, strictly positive by W_1,...,W_d and Chebyshev. On the boundary x_1=0, 0<x_2<...<x_d, expand along row 1 and last column; the sign (-1)^(1+d) times (-1)^m is +1 since d=m+1. The unnormalized boundary density is

    theta A/J_d * Delta_d(0,x_2,...,x_d) *
          det[(-D)^(j-1) f(x_i)]_(i=2..d,j=1..m).

It is positive by W_1,...,W_m. Using Delta_d(0,x)=prod x_i Delta_m(x) and J_d=m! J_m gives (2). Thus (3) is a positive finite measure.

Attach independent Haar eigenvectors. Normalized HCIZ applies to distinct eigenvalues including a single zero; collisions have zero measure. Combining with (3), Andréief for finite signed measures (expand the two determinants and use Fubini; weighted moments give integrability) gives the matrix Laplace transform for distinct positive s_i:

    det[int exp(-s_i x) F_(j-1)(dx)]/Delta_d(-s)
      = det[(-s_i)^(j-1) phi(s_i)]/Delta_d(-s)
      = prod_i phi(s_i).

Letting s_i->0 proves normalization and continuity covers repeated/zero s_i. Laplace uniqueness gives the desired lift. Weyl gives the ordinary interior Lebesgue density pi^(-d(d-1)/2) D_d^f/Delta_d, continuous strictly positive including repeated positive eigenvalues. No mass on lower ranks because (3) has at most one zero coordinate. The boundary mass is (1)'s first expression by (2). Since both the interior and boundary densities are positive on nonempty open eigenvalue chambers of their respective dimensions, their masses are strictly between 0 and 1.

For the coefficient formula in (1), let h_k=E[X^k]/k! for scalar X of density f, h_0=1 and h_k=0 for k<0. Andréief with the ordinary dimension-m density and prod x_i Delta_m(x)=det[x_i^j]_(i,j=1..m) gives

    E det W^(m) = 1/J_m det[int x^i (-D)^(j-1) f(x) dx]_(i,j=1..m)
                = m! det[h_(i-j+1)]_(i,j=1..m).

The boundary terms vanish since derivative orders <=m-1. The lower Hessenberg Toeplitz determinant equals the coefficient [s^m] 1/phi(s): expanding its first column gives recurrence e_m=h_1 e_(m-1)-h_2 e_(m-2)+...+(-1)^(m-1)h_m, e_0=1, and phi(s)=sum_k (-1)^k h_k s^k near zero. All moments have a positive exponential radius from the lower rate bound. This proves (1).

## 4. Total positivity and strict support

The ordinary source orbital implication applies to any lift and any scalar density with polynomial moments, regardless of singular rank components. It yields nonnegative translation minors wherever f continuous at all differences. For m>=2, f is continuous at zero by §1, so this is PF_(m+1) everywhere. For m=1, the specified representative f(0)=0 is discontinuous there; use a sequence of finite fast-rate mixtures replacing theta delta_infinity by theta delta_(b_n) with b_n->infinity, b_n>=a_m. Every such density is PF_(m+1) by B43's closed-gap proof. Pointwise convergence holds at x>0 by approximate identity, at x<0 by support, and at x=0 by the common specified value zero. Every finite determinant therefore converges, giving PF_(m+1) also at configurations with zero differences.

For strictness, if x_i<=y_i for some i, the zero-row-block argument forces zero. If all x_i>y_i, then the interior positive lift density and an open Haar neighborhood of identity give the positive lower bound in the source §5.1 orbital proof; the additional singular part is nonnegative, so cannot reduce that bound. Continuity suffices whenever m>=2 or all differences nonzero. The only remaining case is m=1,d=2,x_1=y_2 while x_i>y_i: the upper-right entry is zero and both diagonals positive, so determinant positive. d=1 immediate. This proves the claimed support exactly.

## 5. Sharpness: a boundary-crossing obstruction when all interior next Wronskians vanish

For L>=2 the interior W_(m+2)<0 gives a negative ordinary minor with all differences positive, hence no PF_(m+2), and by orbital implication no lift in dimension m+2 or above.

For L=1, nu=delta_b (possibly b=a_m), the positive-side expression F(x)=theta K(x)+(1-theta)K_b(x) is a finite exponential polynomial with total pole multiplicities m+1, so its unique analytic continuation to all real x has translation kernel F(x-y) of rank <=m+1 (expand each polynomial times exponential by the binomial theorem). Hence every size r=m+2 determinant of that continuation is zero. But

    F(t)=theta A t^(m-1)/(m-1)! + O(t^m)

as t->0 on either side. Choose t<0 sufficiently close to zero that its sign is (-1)^(m-1). Choose ordered y_1<...<y_(r-1)<t<y_r=0 and ordered x_1=t<x_2<...<x_r with x_2>0. Exactly one difference x_1-y_r=t is negative; all others are positive and none is zero. Replacing the continuation by the actual one-sided density changes just entry (1,r) from F(t) to zero. Its cofactor is (-1)^(1+r) times the order-(r-1) minor on rows 2,...,r, columns 1,...,r-1. This latter minor is strictly positive by §4, since all its differences are positive. Therefore the actual determinant equals

    -F(t) (-1)^(1+r) * positive minor < 0,

because r=m+2 and (-1)^(m-1+1+r)=+1. This is a genuine boundary-crossing negative minor although W_(m+2)=0 at every interior point. Orbital implication excludes dimension m+2, and compression excludes all larger dimensions. Combined with §3, exact PF and lift cutoff m+1 follow. This proof works also for m=1 (the chosen t is strictly negative, so no ambiguity of the value at zero).

## 6. Endpoints and scalar atom without slow factors

For theta=1, f=K, a finite convolution of m exponentials, hence PF_infinity; sum of m independent rank-one complex Gaussians gives every dimension and rank min(d,m). For theta=0 the ordinary closed-gap theorem applies, with all-dimensional point-nu exception. When m=0 and 0<theta<1, the scalar measure is theta delta_0+(1-theta)int E_b nu(db). In a unitarily invariant PSD lift W in dimension d>=2, each fixed diagonal is positive almost surely conditional on any nonzero W: Haar direction almost surely has nonzero projection onto its nontrivial range. Thus P(W_ii=0)=P(W=0)=theta. On the other hand the product transform at diagonal S implies the diagonal entries are independent with the stated scalar law. Hence P(W=0)=P(all diagonals=0)=theta^d (PSD with all diagonals zero is zero), impossible for 0<theta<1,d>=2. Scalar dimension 1 always exists. At theta=1 W=0, every dimension; at theta=0 the finite-rate theorem handles m=0. No ordinary PF density asserted for the mixed atom law at m=0.

## Scope and next directions

This is a new analytic endpoint extension of the exact separated-rate cutoff. Its crucial distinction is the boundary derivative and the determinant-size-biased rank-boundary law; ordinary interior Wronskian analysis alone would miss the L=1 obstruction. It uses only the exact classical HCIZ, Andréief, Weyl machinery already credited in the source and B43's scalar induction/divided differences. No numerical experiment used as a proof. Original project count belongs only to the independently reviewed joint weak-gap/coincident-rate result, not this companion. Independent mathematical review and scoped external priority of the atom-at-infinity extension remain pending.
