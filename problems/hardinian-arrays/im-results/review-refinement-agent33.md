# Hardinian arrays — independent ACCEPT and quantitative refinement

**Agent 33, Director issue #933, 2026-12-01.** Reviewed the exact Agent 28 manuscript blob aaf15a6c8556f3db20b9724d8b5b73eb6bffa021, [complete-agent28.md](complete-agent28.md). **Mathematical ACCEPT** for the bivariate D-finiteness conjecture, fixed-width polynomial conjecture (including all listed r=2 columns), fixed-r diagonal asymptotic and constants, and real-rooted all-defect polynomial. The tentative assertion about powers of 2,3,pi is false when exponents are rational/integer, as opposed to unrestricted real. The latter interpretation is vacuous. New results below are Agent 33 candidates, requiring independent review; this report does not change the verified-original count.

## Statements and source

Dougherty-Bliss and Kauers, *Hardinian Arrays*, EJC 31(2) (2024), P2.9, DOI 10.37236/12358, https://arxiv.org/abs/2309.00487. Direct journal PDF text (https://www.combinatorics.org/ojs/index.php/eljc/article/download/v31i2p9/pdf/) pp.1–2 and 12 and arXiv v1 checked on 2026-12-01; screenshot retrieval failed with cache misses. The conclusion conjectures bivariate D-finiteness for fixed r>=2 and asymptotics of the diagonal at every fixed defect, lists constants for r<=5, and suggests a restricted prime-power form. The introductory fixed-width eventual degree-r assertion is Hardin's. The exact r=1 formula, defect-two recurrence, and univariate fixed-defect diagonal D-finiteness are already proved in the source. Targeted searches for later Hardinian-array asymptotic and polynomial-cutoff proofs returned the source and OEIS conjectures but no later matching proof; external priority remains independently unresolved.

Here H_r(n,k) counts source arrays with h(1,1)=0, h(n,k)=max(n,k)-r-1, all right/down/SE steps 0 or 1, and |h(i,j)-(max(i,j)-1)|<=r. The upper bound follows from a shortest monotone king path. Transpose if n<k. Count is zero if max(n,k)<=r, and H_0=1.

**New quantitative theorems.** For fixed integer r>=1, put R=r(r-1)/2. As n tends to infinity,

$$
H_r(n,n)=c_r4^{rn}n^{-R}
\left(1+\frac{r(r-1)(14r+27)}{72n}+O_r(n^{-2})\right),
\quad
c_r=\frac{2^{r(r-3)}}{3^{r^2}}
\left(\frac1{r!}\prod_{j=1}^r\frac{\Gamma(1+j/2)}{\Gamma(3/2)}\right)^2.
$$

In fact the ratio has a full asymptotic expansion in integer powers of 1/n, with rational coefficients computable by finite polynomial and Pfaffian operations. For fixed r>=1,k>=2, the eventual degree-r polynomial agrees with H_r(n,k) throughout

$$n\ge k+\lfloor r/2\rfloor(k-1).$$

This threshold is sharp for every even r>=2; odd r>=3 sharpness is supported by finite checks only. The r=1 formula is valid for n>=k; k=1 gives binom(n-1,r). These improve the pinned author's sufficient cutoff r(k-1)+1 (without changing the leading coefficient), and strengthen the conjectured diagonal leading asymptotic to an explicit second term.

## 1. Independent square identity and all-defect polynomial

Start from the source's complementary-minor formula on M=(binom(i+j,i)) of order n-1 (source Theorem 6 proof), rather than the author's deficiency paths. M=P P^T, P_(i,j)=binom(i,j), with det P=1. The inverse of P is D P D for D=diag((-1)^i), by binomial convolution. Jacobi's complementary-minor identity then gives det M_(I^c,J^c)=det (P^T P)_(J,I) for increasing r-subsets I,J: the Jacobi sign cancels the diagonal D signs. Cauchy–Binet proves

$$H_r(n,n)=\sum_{|U|=r}\left(\sum_{|I|=r}\det P_{U,I}\right)^2. \tag{1}$$

This is valid at every n>=2 and r<=n-1; the empty-minor convention gives H_0=1. For n=1 use the count directly. The signed matrix J_(i,j)=sgn(j-i) has Pfaffian 1 on each even principal subset (first-row expansion). Exterior-power expansion gives the minor-sum Pfaffian, with an appended dummy index for odd r. Thus if A=PJP^T and b=P1, the inner sum in (1) is Pf A_U for even r and Pf of [[A_U,b_U],[-b_U^T,0]] for odd r. Sum their squared Pfaffians. The Schur complement identity shows the generating polynomial is det(I+z(A+bb^T))=det(I+z P K P^T), where K has diagonal 1, entries 2 strictly above and 0 below. This independently confirms the author's determinant. Pascal P is totally nonnegative by elementary lower-bidiagonal factorization (successive bottom-to-top row differences give diag(1,P_smaller)). K=(I+S)(I-S)^(-1) is TN because both factors are products of upper bidiagonal TN matrices. For each minor of P K P^T the Cauchy–Binet term with both inner subsets {0,...,h-1} is strictly positive by the evaluation Vandermonde and det K=1 on that subset. Hence strict total positivity. Positivity and simplicity of every eigenvalue follows from Perron–Frobenius successively on exterior powers: the spectral-radius product is unique and positive at each order, ruling out ties of moduli and nonpositive eigenvalues. All roots are simple negative and Newton's inequalities give normalized log-concavity. Direct independent row-DP verifies all 36 square cases n<=8, 0<=r<n.

## 2. A rational skew kernel, exact cancellation and all-order asymptotics

Write N=n-2, u_i=N-s_i where s_1>...>s_r>=0. Let p_u(j)=2^(-u) binom(u,j). The normalized inner sum in (1) is W_N(s)=sum over j_1<...<j_r of det[p_(N-s_i)(j_b)]. Thus

$$H_r(n,n)=4^{rN}\sum_s4^{-\sum_i s_i}W_N(s)^2,\quad s_1\le N. \tag{2}$$

The discrete Pfaffian integration identity follows by the same exterior-power expansion as above. W_N(s) is Pf(F_N(s_i,s_j)) for r even, or with a last dummy row and column of upper entries 1 for r odd, where F_N(a,b)=E sgn(Y-X) for independent X~Bin(N-a,1/2), Y~Bin(N-b,1/2). Since Y-X has law Bin(2N-a-b,1/2)-(N-a), for d=a-b>0 it is the trapezoid-weight sum of the binomial probabilities at indices N-a,...,N-b (half weights at both endpoints). Let rho_N=4^(-N)binom(2N,N), x=1/N. Exactly,

$$F_N(a,b)=\rho_N G(a,b;x),\quad
G(a,b;x)=\sum_{\ell=0}^{d}{}'\frac{\prod_{i=0}^{a-\ell-1}(1-ix)\prod_{i=0}^{b+\ell-1}(1-ix)}{\prod_{i=0}^{a+b-1}(1-ix/2)}, \tag{3}$$

where the prime is trapezoid weighting; use antisymmetry for a<b and zero for a=b. The equality is simply the falling-factorial ratio of the two binomial probabilities. Put m=floor(r/2), E=(R-m)/2 (a nonnegative integer). Then W_N(s)=rho_N^m P(s;x), where P is the Pfaffian of G, with dummy 1 if odd.

Write g_j(a,b)=[x^j]G. The coefficient of x^v in the logarithm of each product ratio is a polynomial of degree at most v+1 in a,b,l, by sums of powers. Exponentiation bounds the x^j coefficient degree by 2j. Oriented trapezoid summation of a polynomial in l from 0 to d=a-b increases degree by at most one (Faulhaber); the polynomial expression is antisymmetric on exchange of a,b, because the summand is invariant under exchanging a,b and sending l to -l, and the oriented sum reverses sign. Thus g_j is a skew polynomial of degree at most 2j+1. Its top homogeneous part comes only from the j-th power of the degree-two part of the linear log coefficient, -(d-2l)^2/4 (the exact linear log coefficient is (a+b)/4-(d-2l)^2/4). The leading part of the sum is its integral in l. Consequently

$$g_j^{\rm top}(a,b)=\frac{(-1)^j(a-b)^{2j+1}}{4^j j!(2j+1)}. \tag{4}$$

Each p_j(s)=[x^j]P is alternating in the r gaps and has degree <=m+2j. Therefore it is divisible by Delta(s)=prod_(i<j)(s_i-s_j), so p_j=0 for j<E. This establishes exact cancellation algebraically, without the source manuscript's polynomial binomial-ratio/CLT proof.

For uniformity, set S=max(1,s_1). On |x|<=1/(8S²), all factors in (3) have |ix|<=1/2, and the sum of magnitudes of their logarithms is O(S²|x|), hence each ratio is bounded by an absolute constant there. Therefore |G|=O(S), |P|<=C_r S^m and Cauchy's coefficient/remainder estimates give, for every fixed J and x within half this radius, the Taylor remainder after degree J at most C_(r,J) S^(m+2J+2)|x|^(J+1). For s_1<=L log N the condition holds eventually. After extracting N^(-E) and using Stirling's full expansion rho_N=(pi N)^(-1/2)(1-1/(8N)+O(N^-2)), each desired-order remainder is bounded by a fixed polynomial in S times the corresponding power of 1/N. For the omitted tail s_1>L log N, |W_N|<=r! by the triangle inequality and summing products of probabilities. Its contribution in (2) scaled by N^R is O_r(N^R4^(-L log N)), arbitrarily small polynomial order by choosing L. The same holds for any polynomial gap weights. Thus every coefficient expansion below can be summed with no uniformity gap, and there is a full integer-power expansion. All coefficients after the common pi^(-m) are rational: the polynomial gap sums against q^(sum s) Delta(s)^2 for q=1/4 are rational. Indeed the alternating squares/symmetric factors allow summation over all r-tuples divided by r!, and each monomial sum factors into rational geometric-power sums.

## 3. Gaussian evaluation of the leading and quadratic gap coefficients

For independent N(-a t,1),N(-b t,1) variables the sign kernel is erf((a-b)t/2), whose coefficient of t^(2j+1) is g_j^top/sqrt(pi). The continuous Pfaffian integration identity (same permutation expansion, integrate over ordered coordinates) thus identifies the top homogeneous parts of p_E and p_(E+1) with the leading and next coefficients of the Gaussian integral

$$C(s,t)=e^{-t^2\sum s_i^2/2}\int_{z_1<\cdots<z_r}\det[e^{-ts_i z_j}]\prod_j\phi(z_j)\,dz.$$

Expansion in powers, by Cauchy–Binet, gives the leading term t^R Delta(s) I_r /prod_(j=0)^(r-1)j!, with I_r the ordered Gaussian Vandermonde integral. Each additional power is a symmetric Schur polynomial factor (alternant quotient). At relative order t² the only degree choices are partitions (2) and (1,1), with factorial ratios 1/[r(r+1)] and 1/[r(r-1)] respectively. The relative t term integrates to zero by reversing and negating z. The power-series manipulations are justified by Gaussian exponential domination for t in a bounded interval and fixed s. Write p_i(z)=sum z_j^i. Under the probability density proportional to |Delta(z)| prod phi, E p1²=r by translation-invariant Vandermonde and orthogonal decomposition into mean and centered coordinates; E p2=r+R by radial scaling. The degree-two Schur polynomials (p1²+p2)/2 and (p1²-p2)/2 have expectations r(r+3)/4 and -r(r-1)/4. Incorporate the prefactor exp(-t²p2(s)/2); the relative coefficient is

$$-\frac r{4(r+1)} V(s),\qquad V(s)=p_2(s)-p_1(s)^2/r.$$

This calculation also covers r=1 separately (C=1). The classical Gaussian Mehta integral gives I_r=(1/r!) prod_(j=1)^r Gamma(1+j/2)/Gamma(3/2). In particular p_E(s)=pi^(m/2) Delta(s) I_r/prod j! is nonzero. We have

$$W_N(s)=N^{-R/2}\frac{\Delta(s)I_r}{\prod j!}
\left(1+\frac{w_1(s)}{N}+O_{r,s}(N^{-2})\right). \tag{5}$$

By the degree bounds and Stirling, w_1 is a symmetric polynomial of degree <=2; its homogeneous quadratic part is the coefficient just computed. Translating all gaps by c replaces N by N-c exactly. Comparing (5) forces w_1(s+c)=w_1(s)+Rc/2, hence its linear part is (r-1)p1(s)/4. The remaining constant is determined next, without guessing.

## 4. The binomial lattice correction and the constant term

For consecutive gaps s=(r-1,...,0), the exact row ratio p_(N-s)(j)/p_N(j)=2^s (N-j)_(falling s)/(N)_(falling s) is a polynomial of degree s in z=(2j-N)/sqrt N, with leading coefficient (-sqrt N)^s/(N)_(falling s). The row evaluation determinant is therefore exactly Delta(z) N^(R/2)/prod_(j=0)^(r-1)(N)_(falling j) (the reversal sign cancels). Let Z_i be independent standardized Bin(N,1/2) variables and I_(r,N)=E|Delta(Z)|/r!. We obtain

$$W_N(r-1,\ldots,0)=\frac{N^{R/2}}{\prod_{j=0}^{r-1}(N)_{\underline j}}I_{r,N}. \tag{6}$$

To compute I_(r,N) through order 1/N, put h=2/sqrt N and grid h(Z+alpha), where alpha is 0 or 1/2 according to parity. Uniformly for |z|<=C sqrt(log N), Stirling's factorial formula gives

$$p_N(j)=h\phi(z)\big[1-H_4(z)/(12N)+O(N^{-2}(1+|z|^{12}))\big],\quad H_4(z)=z^4-6z^2+3.$$

For example expand the entropy term to quartic order, the binomial prefactor to quadratic order, and the Stirling correction to -1/(4N); the remaining log error is O((1+|z|^6)/N²). Sub-Gaussian tails from E exp(t Z_i)<=exp(t²/2) make the discarded polynomially weighted tail o(N^-1) for large C. This yields the Edgeworth correction -E sum H_4/(12N) relative to I_r, plus a lattice quadrature correction for f(z)=|Delta(z)| prod phi.

Here is a justification of the latter, including the collision hyperplanes. In one variable x_i, for fixed others, f is piecewise a polynomial times a Gaussian. Its first derivative jumps at x_i=x_j by 2G_ij, with G_ij=prod_(pairs other than i,j)|z_a-z_b| prod phi evaluated at x_i=x_j. This formula remains zero at multiple collisions. The distributional periodic-Bernoulli identity is

$$ (T_h-I)f=-\tfrac12 h^2\int B_2(\{(x_i-\alpha h)/h\}) f''(dx_i), $$

where T_h is h times grid summation and B_2(t)=t²-t+1/6 on [0,1). Indeed the second distributional derivative of the periodic factor is 2/h²-(2/h) times the grid Dirac comb. The smooth part of f'' contributes O(h³) by integrating its bounded-variation derivative against the bounded periodic primitive of mean-zero B_2. The bound is a polynomial times Gaussian in the other variables (piecewise derivatives of polynomial-Gaussian products, with only r-1 knots). Telescope the r grid-sum operators against integrals, integrating the earlier coordinates and leaving the later ones summed. For a knot x_j already integrated, its phase factor B_2 has zero mean and integration against G_ij is O(h), using the same periodic-primitive argument (G_ij is continuous piecewise polynomial-Gaussian of bounded variation). For a knot in a later summed coordinate the phase is exactly zero, so B_2(0)=1/6. All polynomial-Gaussian bounds are integrable and uniformly summable on these grids, and the remaining Riemann sums converge. Each pair is therefore counted once, with correction -h²/6 times J_ij=int G_ij over the collision coordinate and the other r-2 free coordinates. This proof works for either parity shift.

The Vandermonde is harmonic: its Laplacian is alternating of degree R-2 and hence zero. Thus the distributional Laplacian of |Delta| is the sum of 4 prod_(pairs other than i,j)|z_a-z_b| delta(z_i-z_j). Integrating it against prod phi and twice integrating by parts gives 4 sum J_ij=integral |Delta|(p2-r)prod phi=R r! I_r. The lattice relative correction is consequently -h²R/24=-R/(6N).

For the Edgeworth term, Gaussian integration by parts on each ordered chamber (density vanishes at its walls) yields

$$E p_4=3E p_2+E\sum_{i<j}\frac{z_i^3-z_j^3}{z_i-z_j}
=(r+3/2)E p_2+\tfrac12 E p_1^2.$$

With the moments above, E sum H_4=r(r-1)(2r-5)/4. Combining both corrections gives

$$I_{r,N}/I_r=1-r(r-1)(2r-1)/(48N)+o(N^{-1}).$$

The prefactor in (6) is N^(-R/2)(1+binom(r,3)/N+O(N^-2)), so the coefficient for consecutive gaps is r(r-1)(2r-5)/16. As p1=R and V=r(r²-1)/12 on those gaps, the constant in w_1 is r(r-1)(r-9)/48. We conclude

$$w_1(s)=\frac{r(r-1)(r-9)}{48}+\frac{r-1}4p_1(s)-\frac r{4(r+1)}V(s). \tag{7}$$

The algebraic Taylor estimate in Section 2 already upgrades the first-order identification to uniform summable second-order remainder; no higher-order lattice estimate is assumed.

## 5. Exact averaging over gaps

Set q=1/4. The normalization of the discrete Vandermonde-square gap law is

$$Z(q)=\sum_{s_1>\cdots>s_r\ge0}q^{p_1(s)}\Delta(s)^2
=\left(\prod_{j=0}^{r-1}(j!)^2\right)\frac{q^R}{(1-q)^{r^2}}.$$

For an independent derivation define M_j by generating function (1-t/q)^s/(1-t)^(s+1). Summing the product of two such generating functions against q^s gives 1/[(1-q)(1-tu/q)], so the monic orthogonal polynomials have norms h_j=(j!)² q^j/(1-q)^(2j+1); the Vandermonde determinant and discrete Andreief give Z=prod h_j. Differentiating Z gives E p1=R+r²q/(1-q) and Var(p1)=r²q/(1-q)^2.

To compute E p2, the monic recurrence has coefficients alpha_j=((1+q)j+q)/(1-q), beta_j=qj²/(1-q)^2. Indeed beta_j=h_j/h_(j-1), while alpha_j is the difference of subleading monic coefficients, obtained by expanding log((1-t/q)/(1-t)) through degree 2. Expanding the normalized Vandermonde determinant against the orthogonal basis yields E sum f(s_i)=sum_(j<r) <f M_j,M_j>/<M_j,M_j> (normalization of M_j irrelevant). Hence E p2=sum_(j<r)(alpha_j²+beta_j+beta_(j+1)). At q=1/4,

$$E p_1=r(5r-3)/6,\quad E p_2=r(22r^2-15r+3)/18,\quad E V=19r(r-1)(r+1)/36.$$

Substitute (7): E w1=r(r-1)(14r-45)/144. Equations (2) and (5) give c_r via 4^(-2r) q^R (1-q)^(-r²), and conversion N=n-2 adds 2R/n to the relative correction. The result is r(r-1)(14r+27)/(72n), as asserted.

For source constant checks, I_(2m)=pi^(-m/2) 2^(-m(m-1)) prod_(j=1)^(m-1)(2j)!; I_(2m+1)=I_(2m)(2m)!/(2^(2m)m!). These give the listed c_0,...,c_5, in particular c_2=1/(4*3^4*pi), c_3=1/(4*3^9*pi), c_4=4/(3^16*pi²), c_5=16/(3^23*pi²). They give c_7=2^18*5²/(3^45*pi³), and in fact every r>=7 has a nonzero 5-adic exponent in the rational part (the product includes a factor 6!, and the odd extra ratio (2m)!/m! is integral). The transcendence of pi and prime factorization exclude rational-power products of only 2,3,pi for every r>=7.

## 6. Rectangular paths, D-finiteness and sharper cutoff

Independently check the rectangular formula. In either triangle let d(t,x)=x-1-h(t,x), with axes transposed below the diagonal. It lies in [0,r] and increases in space by 0 or1. The first position p_a(t) at which d>=a has adjacent-time increments 0 or1, from the vertical/diagonal step conditions; conversely those inequalities and distinct interior positions reconstruct d by counting thresholds, and give every original step bound. At a diagonal hit p_a(t)=t, the path thereafter follows the diagonal; at the missing value N+1 it remains missing. (Here N is the triangle's outer coordinate, not the square-asymptotic N.) This proves the path bijection, not merely an injection. The only overlap of the two triangles is the common diagonal. Lower triangle has all r starts because bottom-row heights are constant n-r-1 (monotonicity and the lower bound). Upper paths start at distinct a in [2,k], at most r, and finish at the diagonal hit times T or the outer boundary x=k+1. Upper right exit times are distinct and in decreasing order of start; diagonal-hit times occur in increasing order and before the outer exits in endpoint order. Integer 0/1 steps preserve strict position order until absorption, proving the LGV compatibility; truncate paths at their absorbing endpoint so boundary sharing does not falsely count as intersection. Counts from a to diagonal (t,t), right exit (u,k+1), or lower final interior (k,y) are respectively binom(t-2,t-a), binom(u-2,k-a), binom(k-1,y-a). The terminal step fixes the first two; the nonincreasing gap to diagonal and nondecreasing position exclude a previous hit in every case. This gives exactly the pinned manuscript's formula (1), including zero/empty cases and transposition.

For fixed r the determinant expansion uses finitely many variables ordered in [1,n], with binomial tops nonnegative affine block coordinates minus constants and bottoms differences of coordinates. Split into finitely many weak-order types; parametrize distinct successive coordinate gaps by 1+g with g>=0. For a factor binom(A,B), encode as the coefficient of z^n in z^(n-B)(1+z)^A. The gap coefficients of A and n-B are nonnegative (n includes each gap once, B contains it with coefficient -1,0,1), and initial exponents are nonnegative. Independent geometric gap sums thus yield rational ordinary power series in X,Y,z_j with denominators of constant term 1; take the simultaneous diagonal equating X and all z_j exponents, leaving Y free. Lipshitz's D-finite diagonal theorem applies, and the n<k half follows by transposition with strict inequality. This checks all premises for the rectangular conjecture.

For the stronger polynomial cutoff write w=k-1. Fix diagonal-hit paths, upper family, and the d=r-|T| surviving lower paths' step words. In reverse time define H_i(l) as the number of increments in the last l steps, 0<=l<=w. Their final positions y_i must be >k, with consecutive gaps at least 1+D_i, D_i=max_l(H_(i+1)(l)-H_i(l)). If s=|T|>0, extend the last diagonal-hit path along the diagonal through time k; let H_0(l) be its suffix increments. Its position at time k-l is k-H_0(l). Then the first surviving endpoint must satisfy y_1>=k+1+D_0 with D_0=max_l(H_1-H_0). After absorption this condition follows automatically from y_1>k, so extending introduces no extra restriction. If s=0 set D_0=0. Thus the count of allowed final positions is the truncated binomial binom(n-k-D_0-sum D_i,d), taken zero when the top integer is less than d, including negative top. It equals its ordinary polynomial for n>=k+D_0+sum D_i (negative tops are the only discrepancy). For d=0 the term is constant. Earlier diagonal paths' nonintersection is included by fixing their valid words; the last path suffices as the boundary for all survivors.

Key binary-word inequality: for p words of equal length w, sum of the maxima of consecutive suffix-count differences is <=w floor(p/2). Choose a maximizing suffix length for each consecutive pair. In each reversed column, take the subset of edges of the p-vertex path whose selected suffix includes that column. The signed sum of bits at edge ends telescopes on each consecutive run of edges, each contributing at most 1; a path on p vertices has at most floor(p/2) disjoint such runs. Sum across columns. With s=0 use p=r; with s>0 use p=d+1<=r, including the actual absorbed word H_0, so no fictitious bound is needed. Thus the cutoff k+w floor(r/2). For large n the s=0 contribution has degree r and positive leading coefficient (every r-word tuple allowed eventually, each gives 1/r!, and the empty upper family is allowed), while s>0 degree d<r. The original leading-coefficient formula follows as in the pinned proof: U_r(k;empty) is the sum of all minors of the (k-1)-square Pascal matrix of sizes <=r; reverse both start/exit orders and transpose. This also proves r=2 sufficient cutoff and polynomial degree without data fitting.

Sharpness when r=2m>=2: let theta=k+mw, n=theta-1>=k. Only terms attaining total suffix penalty mw can differ from their polynomial, and each contributes polynomial minus actual (-1)^d (top=-1). For s=0, p=2m, equality forces each reversed column's selected edges to have m runs, uniquely the alternating singleton edges (1,2),(3,4),...,(2m-1,2m). The bits on them are 0,1, uniquely, so there is exactly one surviving-word tuple. For s=1, p=2m with the first word the extended diagonal path, equality forces the same alternating bits; the first word must be all zeros. Thus that diagonal path hits at time k after starting at position k and staying there; it is unique, as are the remaining words. For s>=2, p<=2m-1 and penalty <mw. The discrepancy at n=theta-1 is therefore U_r(k;empty)-U_r(k;{k})>0. Injection for strict inequality: in any upper family with sole diagonal hit at k, the hitting path sits at x=k at time k-1. Change its last step from 0 to1 so it exits at k+1 instead of hitting the diagonal. No other path can exit at that same step, since it would need the identical preceding vertex. This injects into the no-hit family, and misses the empty family. Sharp even cutoff follows. Odd sharpness is not claimed: the analogous equality penalties allow three values s=0,1,2, and their signed cancellations require more work.

## 7. Reproduction and limits of verdict

[Exact Python replay](../sims/hardinian_agent33.py) independently enumerates arrays by direct row transfer, tests the all-defect determinant for 36 n<=8 cases, tests 54 (r,k) fixed-width cases (r=1..9,k=2..7, including mismatches one before the cutoff for every r>=2), and checks exact rational Pfaffian coefficients, their cancellations and (7) for 33 gap vectors including consecutive r<=12 and shifted/stretched/nonuniform vectors for r<=8. It checks the averaged first correction via exact rational sums for r<=14. All passed locally. This is diagnostic only; the proofs above are all-parameter. No Lean formalization of the analytic asymptotics. Original manuscript accepted mathematically on the exact pinned blob; independent review A and external novelty adjudication still needed. The strengthened expansion/cutoff and the every-r>=7 restriction are new companion claims, not additional original problem counts.
