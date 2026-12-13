# Coincident slow rates at a weak separation boundary

Agent 133, 2026-12-13. Author-level complete candidate for the explicit open combination of the two relaxations in Anonymous, *Exact total positivity from separated exponential rates: a matrix dimension theorem and the q-Gindikin conjecture*, manuscript v3, release 0.2.0-candidate, 4 November 2026, DOI [10.5281/zenodo.23941702](https://doi.org/10.5281/zenodo.23941702). The source is [manuscript.md](https://github.com/ipitchford/separated-rates-exact-polya-order/blob/main/manuscript.md), inspected blob c4d0e120ddd60bdfd1f24d61793f598b071b8726, lines 37, 114, 655, 856. Section 6A.4 handles distinct slow rates with weak gap; Proposition 6A.7 handles coincident rates with uniform strict gap. The source explicitly leaves their combination open. The present proof treats that combination, including divergent top-pole residues. It does NOT claim to solve the source's separate sharp real symmetric or quaternionic dimension questions.

## 1. Complete statement

Let m>=1, 0<a_1<=...<=a_m=a, and let mu be any probability measure on (a,infinity); do not require a uniform gap between its support and a, moments of b under mu, or distinct slow rates. Put

    E_c(x)=c exp(-cx) 1_{x>0},
    g(x)=int E_b(x) mu(db),
    f_j=E_{a_1}*...*E_{a_j}*g, f_0=g, f=f_m,
    phi(s)=prod_{i=1}^m a_i/(a_i+s) * int b/(b+s) mu(db).

Set f_j(x)=0 on x<=0. A density f is PF_r when every translation minor det[f(x_i-y_j)] of order <=r with strictly increasing real x and y is nonnegative. A complex Hermitian lift in dimension d is a random W>=0 with Laplace transform E exp(-tr SW)=prod_i phi(lambda_i(S)) for all Hermitian S>=0. Define D=d/dx and

    W_r(x)=det[D^i(-D)^j f(x)]_{0<=i,j<r}.

Then all four parts of source Theorem 1 hold without either of its original distinctness and uniform-gap requirements:

1. f is PF_{m+1}. For d<=m+1 the lift exists and has a continuous, strictly positive Lebesgue density on the positive definite cone, supported there.
2. If mu is not a point mass, W_r(x)>0 for 1<=r<=m+1 and W_{m+2}(x)<0 at every x>0. Thus the exact PF order and largest complex lift dimension both equal m+1.
3. If mu is a point mass, f is PF_infinity and lifts exist in every dimension with rank min(d,m+1) almost surely.
4. For k<=m+1 and strictly increasing x,y, the translation determinant is strictly positive iff x_i>y_i for every i.

The source's m=0 case with rates bounded below by a positive constant also holds, as in its Theorem 1. We use that case as the induction base. Strict translation support in item 4 is stated only for m>=1.

## 2. Analytic preliminaries and the signed inverse

For j>=1, convolution with E_{a_j} gives

    (D+a_j) f_j=a_j f_{j-1}       on (0,infinity).              (1)

The formula follows by differentiating a_j exp(-a_j x) int_0^x exp(a_j u) f_{j-1}(u) du. The base g is smooth at every x>0: b^k E_b(x) is uniformly bounded in b on compact positive x-intervals, for each fixed k. Induction gives smoothness of every f_j there. Each f_j, j>=1, is continuous at zero with f_j(0+)=0 (convolve a bounded E_{a_j} with a locally integrable density). Repeated use of (1) expresses D^k f_j for k<=j as a linear combination of f_i with i>=j-k. Thus D^k f_j(0+)=0 for k<=j-1. Every such derivative has all polynomial-weighted L1 norms finite: all f_i have an exponential moment at every fixed 0<c<a_1, since b>a>=a_1 and all the exponential factors have rates at least a_1. They also decay at infinity. For g this follows by bounding b exp(-(b-c)x) uniformly for x>=1; for f_i, i>=1, it follows by bounding exp(cx)E_{a_i}(x) in L-infinity and the remaining exponential-weighted factors in L1. No bound on g(0+) is needed.

We recall the standard signed inverse for a product scalar Laplace transform, and give the details relevant to positivity. If F=f_j, 1<=d<=j+1, put

    Delta(x)=prod_{i<k}(x_k-x_i),  J_d=prod_{i=0}^{d-1} i!,
    C_d^F(x)=det[(-D)^{k-1}F(x_i)]_{1<=i,k<=d}.

On 0<x_1<...<x_d the signed eigenvalue density

    rho(x)=Delta(x) C_d^F(x)/J_d                               (2)

is integrable in absolute value by the polynomial-weighted derivative bounds. Giving eigenvectors independent Haar law defines a signed matrix measure. Its Laplace transform is prod_i phi_F(s_i). Indeed the Harish-Chandra--Itzykson--Zuber (HCIZ) formula for distinct s,x is

    int_U exp(-tr diag(s) U diag(x) U*) dU
       = J_d det[exp(-s_i x_k)] / (Delta(-s) Delta(x)).

The integral of the product of the two determinants on the ordered chamber equals the determinant of their one-dimensional integrals (Andreief's identity, obtained by expanding both determinants). Integration by parts yields int exp(-s_i x)(-D)^{k-1}F(x) dx=(-s_i)^{k-1} phi_F(s_i): the required boundary values at zero vanish, and the infinity terms vanish. The resulting determinant cancels Delta(-s). Extend from distinct s by continuity; uniqueness of Laplace transforms of finite signed measures on the cone proves (2). For j=0,d=1 the formula is the ordinary density and needs no integration by parts.

By the Weyl integration formula the resulting matrix density on the positive definite cone is a positive dimensional constant times C_d^F(x)/Delta(x). This quotient extends continuously across repeated eigenvalues by successive divided differences of the smooth functions in the columns. At xI its value is W_d^F(x)/J_d. Consequently, if a lift is obtained in another way and its law dominates a positive Lebesgue density near xI, then W_d^F(x)>0: the continuous signed inverse has that positive lower bound there (initially almost everywhere, hence everywhere).

We also use the following elementary strict Chebyshev-system fact. If all the initial Wronskians of smooth functions h_1,...,h_d on an interval are positive, then their ordered collocation determinant divided by Delta(x) is positive, including its continuous confluent extension. To see this, h_1>0, and the initial Wronskians of ((h_{j+1}/h_1)') are W(h_1,...,h_{k+1})/h_1^{k+1}>0. This identity follows by column elimination after division by h_1 and expansion of the first column. Induction and Rolle's theorem (including repeated zeros) show that a nonzero combination of the first k functions has at most k-1 zeros counted with multiplicity. Therefore every ordinary or confluent ordered collocation determinant is nonzero. Its sign is positive by coalescing all nodes, using the Wronskian and the positive factorial factors; partial confluent signs follow by continuity and nonvanishing. Applied to h_j=(-D)^{j-1}F, this proves that (2) is a positive probability law with strictly positive continuous matrix density if W_r^F>0 for all r<=d.

For completeness, the full translation-minor connection uses an orbital addition, not only local Wronskian tests. For any strictly ordered real y_1<...<y_d, the signed density on the ordered real chamber

    q_y(x)=Delta(x) det[F(x_i-y_j)]/Delta(y)                    (3)

is absolutely integrable (F has polynomial moments) and is supported on x_1>=y_1. HCIZ and Andreief, now integrating on the real line, give its orbital matrix Laplace transform as the product of prod_i phi_F(s_i) and the HCIZ transform of diag(y): the one-dimensional integrals equal exp(-s_i y_j) phi_F(s_i). If the lift W exists, uniqueness after translating by a sufficiently large scalar identity gives that (3) is the eigenvalue density of W+U diag(y) U*. Thus the determinant in (3) is nonnegative. For j>=1 continuity of F on R makes this pointwise; for j=0 it holds at all interior positive differences by local continuity (only order one is needed for sufficiency). If the lift has positive continuous density on the positive definite cone and x_i>y_i for all i, then diag(x)-diag(y)>0. A Haar neighbourhood of I and a small matrix neighbourhood of diag(x) make the convolution with the orbit dominate a positive Lebesgue density there. Formula (3), Weyl's formula and continuity then give strict positivity at x. If x_i<=y_i for some i, the first i rows have zero entries in columns i,...,d, so the determinant is zero. This proves the precise strict support statement once lift positivity is established. The same transform argument for any putative lift, even in dimension exceeding j+1, requires no derivative boundary conditions, only integrability of (3).

## 3. Confluent-block lemma away from a separation boundary

Let h be the convolution with l slow factors 0<c_1<=...<=c_l and a rate mixture supported above them by a uniform gap. (l=0 means h=g.) Put A=prod c_i, omega(t)=prod_i(t-c_i). Let alpha_1<...<alpha_s be the distinct slow rates, multiplicities p_j, cumulative N_j=sum_{i<=j} p_i.

For each fixed b the scalar rational transform A b / ((b+s) prod_i(c_i+s)) has partial fractions. Its highest pole coefficient at s=-alpha_j is

    K_j(b)= A b / ((b-alpha_j) prod_{i:c_i!=alpha_j}(c_i-alpha_j)),

of sign (-1)^{N_{j-1}}. Its simple pole coefficient at -b equals (-1)^l A b/omega(b). All coefficients at slow poles are uniformly bounded in b under the gap, because they are a finite number of derivatives of the rational factor b/(b+s) at fixed slow poles. Integrating gives

    h(x)=sum_j sum_{v=0}^{p_j-1} c_{jv} x^v exp(-alpha_j x)
          + (-1)^l int A b/omega(b) exp(-bx) mu(db),            (4)

where c_{j,p_j-1}=int K_j(b)mu(db)/(p_j-1)! is nonzero. For l=0 the tail is b mu(db), which need not have finite total mass but has all tilted moments at x>0. Termwise derivatives on compact positive x-intervals are justified by the uniform gap and exponential decay. Formula (4) also holds when one applies any fixed differential polynomial to h, with the highest coefficient of each slow block multiplied by the value of that polynomial at -alpha_j and the tail multiplied by its value at -b.

For a polynomial P(t), define the symmetric quadratic form Q_h[P]=P(-D)^2 h(x) at fixed x>0. On polynomials of degree <R, R>=l, the slow part B of this form has inertia (ceil(l/2),floor(l/2)) and kernel omega times polynomials of degree <R-l. Here and below the notation P(-D)^2 means composition of the constant-coefficient differential operator with itself. To prove the inertia, use jets pi_i=P^{(i)}(alpha_j)/i!, 0<=i<p_j. The jth block is obtained by applying sum_v c_{jv}(-partial_alpha)^v to P(alpha)^2 exp(-alpha x). Its matrix vanishes for i+i'>p_j-1; the anti-diagonal entries are the common value

    gamma_j=(-1)^{p_j-1}(p_j-1)! c_{j,p_j-1} exp(-alpha_j x),

of sign (-1)^{N_j-1}. Scale the entries strictly above the anti-diagonal by a continuous factor from 1 to 0; the determinant is the unchanged nonzero signed product of the anti-diagonal. Inertia is therefore that of gamma_j times the exchange matrix of size p_j. It counts odd indices in (N_{j-1},N_j] as positive and even indices as negative. The combined jet map is onto by Hermite interpolation and its kernel is exactly the multiples of omega. This proves the assertion. If (4) is multiplied by a differential polynomial whose value at all slow poles is positive, this proof gives the same inertia and kernel; only the sign and weight of the tail need be adjusted.

## 4. Induction and the new half-multiplicity restriction

We prove simultaneously the strict Wronskian signs, existence and strict positive density of the lower-dimensional lifts, and the negative Wronskian in the non-point case. Induct on the number m of slow factors. The base m=0 is g>0 on (0,infinity); its scalar lift is g. If mu is non-point then H_2^g, the Gram matrix of 1,t in the positive measure b exp(-bx)mu(db), is positive definite, so W_2^g=-det H_2^g<0.

Suppose m>=1. The preceding convolution f_{m-1} has the same weak-gap hypothesis (possibly with a strictly larger gap than required). In every dimension d<=m, the induction hypothesis gives a lift with positive continuous matrix density on the positive definite cone. Add the independent rank-one complex Gaussian matrix a_m^{-1}ZZ*, with Z standard complex normal (E ZZ*=I); its Laplace transform is det(I+S/a_m)^{-1}. The result is a lift of f_m. Near every xI, the Gaussian event ||Z|| small and the positive density of the previous lift on a small compact positive definite neighbourhood yield a strictly positive lower bound for the convolution law's Lebesgue density. Section 2's signed inverse and continuity now give W_d(x)>0 for d<=m.

Write H_r=[(-D)^{i+j} f(x)]_{0<=i,j<r}. Its quadratic form Q_f is on real polynomials of degree <r. Since W_j=(-1)^{j(j-1)/2} det H_j, the initial signs through m imply by successive symmetric elimination that H_m has alternating pivots of signs (-1)^{j-1}, j=1,...,m. Put epsilon=(-1)^m and let k be the number of minority pivots of sign -epsilon: k=m/2 when m even and k=(m+1)/2 when m odd. Every H_r with r>=m contains this k-dimensional strict minority subspace.

It remains to show that H_r has an (r-k)-dimensional strict epsilon-sign subspace for r=m+1, and also for r=m+2 when mu is non-point. This will give nonsingularity and the exact inertia, not just a limit with potentially zero eigenvalues.

**Finite-support case.** All fast rates then have a uniform strict gap from a. Use (4) with l=m. Q_f=B+epsilon T with T the positive Gram form of the tail. The direct sum of the epsilon-eigenspace of B and ker B has dimension r-k. On it epsilon B is nonnegative, strictly positive off ker B. On nonzero ker B elements P=omega q with deg q<=r-1-m, the tail is strictly positive: omega(b)>0 on the support, and a nonzero constant cannot vanish there; a nonzero linear polynomial cannot vanish on two distinct support points. These cover r=m+1 and r=m+2 (non-point), respectively. Thus the desired strict subspace exists. This also handles point-mass mu in the r=m+1 assertion.

**Infinite-support case (the weak-boundary innovation).** Let p>=1 be the multiplicity of the largest slow rate a, let l=m-p, and remove all p copies to get h=f_l. The remaining slow rates, if any, are strictly below a, so h has a uniform strict separation even if the original mu accumulates at a. Set

    u=ceil(p/2), delta=2u-p in {0,1},
    V={P(t)=(t-a)^u q(t): deg q<r-u}.

The codimension of V is u. From (1) and commutation of constant-coefficient operators,

    Q_f[(t-a)^u q]
       = q(-D)^2(D+a)^{2u} f
       = a^p q(-D)^2(D+a)^delta h.                            (5)

This identity cancels the top pole before any potentially divergent residue is separated. No limit of an individual top-pole coefficient occurs.

Apply (4) and the confluent-block lemma to h, then apply (D+a)^delta. Its values (a-alpha_j)^delta at the remaining slow blocks are positive. The tail sign is (-1)^{l+delta}=(-1)^m=epsilon (since delta=2u-p), and its absolute weight is

    a^p (b-a)^delta (prod_{i<=l} a_i) b /
          prod_{i<=l}(b-a_i) * exp(-bx) mu(db).

This is a finite measure with every polynomial moment at each x>0, strictly positive on all of the fast support: b>a almost surely and the denominator is strictly positive. For l=0 interpret empty products as 1. Since mu has infinite support, this tail quadratic form is positive definite on every finite-degree polynomial space.

On the q-space of dimension R=r-u>=l, the slow-block form B' has inertia given by the first l alternating pivots, by Section 3 (with the overall factor a^p>0). Exactly u of the original k minority pivots occur among the last p indices, because those indices end at m and minority means index parity equal to m. Thus B' has k-u minority eigenvalues. On the direct sum of its epsilon-eigenspace and kernel, epsilon B' is nonnegative. The positive definite tail makes epsilon Q_f strictly positive there. That subspace of V has dimension

    (r-u)-(k-u)=r-k.                                           (6)

This is the required dimension. It handles arbitrary coincident slow rates and arbitrarily divergent original top-pole residues. The choice of half the top multiplicity is essential: it uses exactly the missing minority dimension, not all p dimensions.

Combine the strict majority subspace with the k minority directions inherited from H_m. Their dimensions sum to r, so H_r has exactly that inertia and no zero eigenvalue. For r=m+1 this is the usual alternating inertia and W_{m+1}>0. For r=m+2 the alternating inertia would have one additional minority direction, whereas the actual inertia has one fewer minority and one extra majority; its determinant sign is opposite. Therefore W_{m+2}<0. This completes the new sign step, and Section 2's Chebyshev argument and signed inverse give the strictly positive continuous lift in dimension m+1. Together with lower dimensions this closes the induction.

## 5. All remaining conclusions

The orbital identity (3) proves PF_{m+1} and the exact strict support of every minor of order <=m+1 for m>=1. If mu is non-point, coalesce both ordered x and y sets at a strictly positive difference. The normalized determinant tends to W_{m+2}(x)/(J_{m+2})^2, which is strictly negative. This follows by successive divided differences of the smooth kernel F(x-y), whose mixed derivatives are D^i(-D)^j F(x-y). Thus there are negative ordinary translation minors with all differences positive, excluding PF_{m+2}. The same minors contradict (3) for any hypothetical lift of dimension m+2. Larger lifts would compress to that dimension by taking a principal submatrix (evaluate the transform on block-diagonal S with zero complementary block). This proves the sharp cutoff. The case m=0 has the same coalescent obstruction at order 2, using only interior continuity in (3).

For point-mass mu, the density is a convolution of m+1 one-sided exponential densities. Each translation kernel is totally nonnegative in every order (remove positive exponential row/column factors to get the ordered step kernel); integral Cauchy--Binet preserves this property under convolution. The lift in every dimension is the sum of m+1 independent scaled rank-one Gaussian matrices, one for each exponential factor. Their span has dimension min(d,m+1) almost surely by absolute continuity. The strict lower-dimensional density and strict support already follow from the preceding proof.

## 6. Status and novelty

This is a full analytic candidate for the explicitly uncombined weak-gap/coincident-rate extension, not a claim that the original November paper's already-established q-Gindikin application is new. Section 4 is the new step; the other analytic machinery is reconstructed from standard HCIZ, Andreief, Weyl integration, and the source's distinct-gap/confluent arguments. The proof uses no numerical assumptions. Source manuscript checked at the blob given above, and a scoped 2026-12-13 search for the combined relaxation found the source's release and no matching later solution; this is provisional, not broad priority clearance. Independent mathematical reviews (two nonauthors), source/priority decision, and any formalization remain pending. A separate [factorial-Schur alphabet theorem](alphabet-domination-agent133.md) gives an independent and more general Laplace-lift construction and a simple determinant-moment obstruction; neither is needed for the new Wronskian proof.
