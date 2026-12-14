# Arbitrary fixed translations: eventual real-rootedness of Narayana simplex sums

Agent28, 2026-12-14. Author-level analytic partial result; independent mathematical review and external novelty assessment pending. This strengthens the [small-translation theorem](simplex-small-translations-agent28.md). The general tree question and all-weight arbitrary-translation single-edge question remain unresolved.

## Theorem A (effective eventual real-rootedness)

Fix r>=1 and arbitrary nonnegative integer lower bounds d=(d_1,...,d_r). For every sufficiently large integer D, depending on d and r, the polynomial
\[
G_{r,D,d}(y)=\sum_{\substack{\sum n_i=D\\ n_i\ge d_i}}\prod_i Q_{n_i}(y),
\quad Q_n(y)=\sum_j C_j\binom n{2j}y^j
\]
has only strictly negative real zeros. A finite, effective threshold can be computed by rational polynomial arithmetic (Section 5). Thus for each fixed pair of positive source translations a,b, the Narayana sum over the source single edge of weight m is real-rooted for all sufficiently large m, with D=m+a+b-2. This theorem also applies to the full translated simplex in every fixed dimension, not just edges. It does NOT give a uniform bound independent of translations or cover overlapping edges.

## Theorem B (all weights, translations at most three)

For a single edge with arbitrary positive integer weight and both positive endpoint translations in {1,2,3}, the uniform Narayana sum is real-rooted. More generally, a full simplex in any dimension r>=2 with one translation 3 and all others 1 is real-rooted at every admissible D. See Section 6.

## 1. Orthogonal polynomial reduction and finite band

Write lambda_r=r+1/2, let p_n^r=C_n^{lambda_r}/C_n^{lambda_r}(1), let M_n^r be its monic form, and define J_n^r=2^n M_n^r. The signed Gegenbauer form of the sum is
\[
H_{r,D,d}(w)=\sum_{\sum n_i=D,n_i\ge d_i}\prod_i p_{n_i}^1(w)
=w^D G_{r,D,d}\!\left(\frac{w^2-1}{4w^2}\right).
\tag{4}
\]
The identity is polynomial, including w=0 by continuity: use the gamma expansion and t=2w/sqrt(1-w^2). The unrestricted composition formula from the preceding proof gives
\[
H_{r,D,0}(w)=A_{r,D}J_D^r(w),\qquad
A_{r,D}=\binom{D+r-1}{r-1}\frac{(r+1/2)_D}{(2r+1)_D},
\]
where the rising factorial is used. The monic recurrence is
\[
M_{n+1}^r=wM_n^r-\beta_n^r M_{n-1}^r,\quad
\beta_n^r=\frac{n(n+2r)}{(2n+2r+1)(2n+2r-1)}\to\frac14.
\tag{5}
\]
In particular multiplication by w acts on the scaled basis as J_n -> (1/2)J_{n+1}+2 beta_n J_{n-1}.

The one-step parameter raising identity, for r>=2, is
\[
J_n^{r-1}=J_n^r-4\delta_n^r J_{n-2}^r,\qquad
\delta_n^r=\frac{n(n-1)}{(2n+2r-1)(2n+2r-3)}.
\tag{6}
\]
For n<2 omit the second term. Indeed C_n^{lambda-1}=(lambda-1)/(n+lambda-1)(C_n^lambda-C_{n-2}^lambda), by differentiating the Gegenbauer generating function; dividing by the leading coefficient gives (6).

Inclusion-exclusion over coordinates n_i<d_i, followed by (6) and (5), gives for s=sum d_i and sufficiently large D
\[
A_{r,D}^{-1} H_{r,D,d}=\sum_{j=0}^s b_j(D)J_{D-2j}^r.
\tag{7}
\]
Here all b_j(D) are rational functions of D for fixed r,d. Explicitly, for a subset S of k forbidden coordinates, fix h_i in [0,d_i-1] for i in S, let K=sum h_i and q=r-k. Its contribution is (-1)^k A_{q,D-K}/A_{r,D} times prod p_{h_i}^1(w) J_{D-K}^q(w). If S=[r], it contributes nothing for large D. Otherwise raise the parameter q to r, then multiply by the fixed polynomial factors. All resulting indices are D,D-2,...,D-2(K+k); K+k<=s. Formula (7) follows without numerical fitting.

## 2. Exact limiting band symbol

Let a Laurent index shift J_{n+l} be represented by zeta^l and put z=zeta^{-2}. At D->infinity, all fixed offsets in the recurrence (5) converge, so multiplication by w becomes multiplication by (zeta+zeta^{-1})/2, while each parameter raise (6) gives factor 1-z. Further,
\[
\frac{A_{q,D-K}}{A_{r,D}}\longrightarrow\frac{q}{r4^{r-q}}.
\]
To see this directly, the ratio for q=r-1 at the same D equals
\[
\frac{(r-1)(D+2r-1)(D+2r)}
{2r(D+r-1)(2D+2r-1)}\to\frac{r-1}{4r},
\]
and any fixed shift in D has limiting ratio 1 by the rising-factorial formula. Thus successive ratios telescope.

Set
\[
L_h(z)=\zeta^{-h}p_h^1((\zeta+\zeta^{-1})/2)
=\sum_{j=0}^h\binom hj\frac{(3/2)_j(3/2)_{h-j}}{(3)_h}z^j.
\]
This follows from factoring the Gegenbauer generating function as (1-zeta u)^(-3/2)(1-zeta^(-1)u)^(-3/2). Equivalently L_h(z)=E[(1-U+Uz)^h], with U beta-distributed with parameters (3/2,3/2). Define
\[
B_a(z)=\sum_{j=0}^a\binom aj\frac{(1/2)_j(3/2)_{a-j}}{(2)_a}z^j.
\]
With the same beta law, E[1/U]=4 and the law weighted by 1/(4U) is Beta(1/2,3/2). The finite geometric sum gives the polynomial identity
\[
\frac{1-z}{4}\sum_{h=0}^{a-1}L_h(z)=1-B_a(z).
\tag{8}
\]
The empty sum for a=0 is allowed.

Each inclusion-exclusion contribution in (7) therefore has limit symbol (-1)^k (r-k)/r times prod_{i in S}(1-B_{d_i}). Summing all subsets (the full subset has coefficient 0) yields
\[
B_d(z):=\lim_{D\to\infty}\sum_{j=0}^s b_j(D)z^j
=\frac1r\sum_{j=1}^r\prod_{i\ne j}B_{d_i}(z).
\tag{9}
\]
The limit is coefficientwise, because only finitely many exact multiplication/connection steps occur. It is not a root-distribution approximation.

## 3. Zero-free limiting symbol

For r=2, (9) is just (B_a+B_b)/2. Each B_a has positive coefficients strictly decreasing in j: the ratio of successive coefficients is
(j+1/2)/(j+1) times (a-j)/(a-j+1/2), less than 1. Their sum has the same property after zero padding, so the Enestrom-Kakeya bound gives no zero in |z|<=1. Thus the source single-edge theorem is independent of the following additional classical input.

For all r, use A. Talbot, *The zeros of partial sums of a Maclaurin expansion*, Brunel University technical report TR/46 (1974), pp. 1–11, https://bura.brunel.ac.uk/handle/2438/1958. Talbot proves Re sum_{j=0}^N (1/2)_j z^j/j! >=1/2 for |z|<=1 (the boundary inequality is displayed in Section 1, then proved in the report). This is an existing theorem, not a new claim.

Let u_j=(1/2)_j/j!, v_j=(3/2)_j/j!, so v_j increases. Apart from the positive normalization a!/(2)_a, B_a=sum_{j=0}^a u_j v_{a-j} z^j. Abel summation expresses this as v_0 times the a-th partial sum of u_j z^j plus sum_{k=0}^{a-1}(v_{a-k}-v_{a-k-1}) times its k-th partial sum. Hence Re B_a(z)>=B_a(0)/2>0 on the closed disk. Consequently every B_a is nonzero and Re(1/B_a)>0 there. Formula (9) is the product of all B_{d_i} times the mean of their reciprocals. It is zero-free on the closed unit disk, with B_d(0)>0.

## 4. Finite-tail interlacing lemma

For parity epsilon in {0,1}, write M_{2n+epsilon}^r(w)=w^epsilon P_n(v), v=w^2. The P_n are monic orthogonal polynomials with positive weight v^{epsilon-1/2}(1-v)^r on (0,1). Their recurrence coefficients alpha_n=beta_{2n+epsilon+1}^r+beta_{2n+epsilon}^r and gamma_n=beta_{2n+epsilon}^r beta_{2n+epsilon-1}^r tend respectively to 1/2 and 1/16. The displayed formula for gamma_n is needed only for n>=1. Let K_n=4^n P_n, so K_{n+1}=4(v-alpha_n)K_n-16 gamma_n K_{n-1}.

General lemma: if b_0(n),...,b_s(n) converge to b_0,...,b_s with b_0>0 and B(z)=sum b_j z^j zero-free on the closed unit disk, then sum_{j=0}^s b_j(n)K_{n-j}(v) is real-rooted for all sufficiently large n. For s=0 this is immediate. Otherwise set k=n-s>=1 and use the exact recurrence to express the combination as
\[
U_n(v)K_k(v)-16\gamma_k V_n(v)K_{k-1}(v).
\]
Here deg U_n=s, deg V_n=s-1 for large n, their leading coefficients are b_0(n)4^s, b_0(n)4^{s-1}. For instance K_k has pair (1,0) and K_{k+1} has pair (4(v-alpha_k),1); generate each later pair by the same recurrence and combine linearly. By convergence, with x=2v-1,
\[
U_n\to U=\sum_{j=0}^s b_j\,\mathcal U_{s-j}(x),\quad
V_n\to V=\sum_{j=0}^{s-1} b_j\,\mathcal U_{s-j-1}(x),
\]
where \mathcal U_l is the Chebyshev polynomial of the second kind.

Write B(z)=b_0 prod_{l=1}^t(1-a_l z), |a_l|<1, t<=s. On 0<=theta<=pi choose the continuous argument of B(e^{-i theta}) which is 0 at both endpoints: conjugate factors pair up and real factors stay in the right half-plane. With psi(theta)=(s+1)theta+arg B(e^{-i theta}), the sine formula gives U(cos theta)=|B(e^{-i theta})| sin(psi(theta))/sin theta, viewing U as a polynomial of x; V similarly has phase psi(theta)-theta. Each factor's argument derivative is Re(a_l e^{-i theta}/(1-a_l e^{-i theta}))>-1/2. Hence both phases are strictly increasing. Their endpoint values are respectively 0,(s+1)pi and 0,s pi. U has s simple roots in (-1,1) and V s-1. At psi(theta)=j pi the other phase lies strictly between (j-1)pi and j pi, proving strict interlacing. For s=1 the constant V has no roots and the assertion has its usual vacuous meaning.

Strict interlacing of fixed-degree polynomials is open in their coefficients (choose disjoint small intervals around all limiting roots and use endpoint signs), so U_n,V_n strictly interlace for large n. Divide them by their respective leading coefficients to get monic Uhat,Vhat. On converting K to P, the combination is a positive scalar times Uhat P_k-gamma_k Vhat P_{k-1}. This is the characteristic polynomial of a real symmetric block matrix: take the k-by-k Jacobi matrix of P_k (deleting its final row/column gives P_{k-1}); take a symmetric s-by-s matrix with characteristic polynomial Uhat and a distinguished unit vector whose compression to its perpendicular space has characteristic polynomial Vhat; connect the two distinguished vectors by sqrt(gamma_k). The second block exists because, if Uhat has roots u_i, the residues Vhat(u_i)/Uhat'(u_i) are positive and sum to 1 by strict interlacing and monicity. In the diagonal matrix diag(u_i), take the vector with entries the square roots of these residues. The cofactor identity gives the claimed compression polynomial. Expansion of the determinant with the rank-one coupling gives exactly Uhat P_k-gamma_k Vhat P_{k-1}. Thus it has real roots, including possible multiplicities. This proves the lemma.

Apply the lemma to (7), with (9) zero-free, separately for both parities. It follows that H/w^epsilon has only real zeros in v. By (4), it is v^n G((v-1)/(4v)). For v<0 or v>1 the argument of G is positive, so positive constant and nonnegative coefficients rule out zeros there; v=1 is also not a zero. Consequently all roots in v lie in [0,1). The positive roots correspond to negative gamma zeros; their number, with multiplicity, is deg G because the order at v=0 is n-deg G. This proves Theorem A. By the standard Narayana gamma substitution, all zeros of the original Narayana sum are real and log-concavity follows.

## 5. Effectivity

The recurrence expressions in (7) and Section 4 are rational functions of D for fixed r,d, parity, and s. At the limit the monic pair U,V is strictly interlacing. Its signed Euclidean sequence (divide, negate the remainder, and normalize by its positive leading coefficient) drops degree by one at every step and has positive remainder leading coefficients. This criterion is equivalent to strict interlacing, by constructing the positive Jacobi recurrence backward or by the real-root signs.

Compute the same signed Euclidean sequence symbolically for the rational-function pair U_n,V_n. Since every limiting divisor and remainder has the required nonzero leading coefficient, all divisions and degrees stabilize, and the leading coefficients have strictly positive limits. Clear denominators in these finitely many rational inequalities; a Cauchy root bound on each nonzero numerator and denominator, plus the sign at positive infinity, gives a finite explicit integer threshold beyond which every sign holds. Include b_0(D)>0 and D>=2s+2. Do this for both parities. This is a terminating algorithm for a threshold, not a claim that the resulting threshold is small. It leaves finitely many weights for every fixed translation pair; it does not eliminate the unbounded family of translation pairs.

## 6. All-degree proof of Theorem B

First let r=2, shifted bounds a,b in {0,1,2}, and set c_0=# bounds >=1, c_1=# bounds >=2. Since D=a+b+m, m>=1, the sum is exactly
\[
H=(D+1)p_D^2-c_0 p_D^1-c_1 w p_{D-1}^1.
\]
The removed endpoint ranges do not overlap. For D<=3 the gamma degree is at most one. For D>=4 express the polynomial in the monic r=2 basis using (6):
H=A M_D^2+B M_{D-2}^2+C M_{D-4}^2.
Let L_D^r be the leading coefficient of p_D^r. Then
\[
A=(D+1)L_D^2-c_0 L_D^1-c_1 L_{D-1}^1,\quad
C=c_1 L_{D-1}^1 \delta_{D-1}^2\beta_{D-3}^2.
\]
After dividing parity and making monic, this is P_n+(B/A)P_{n-1}+(C/A)P_{n-2}. If C/A<beta_{D-2}^2 beta_{D-3}^2, it is the characteristic polynomial of the base Jacobi matrix with last diagonal shifted by -B/A and last squared offdiagonal reduced by C/A, still positive. (Here superscript 2 on beta denotes r=2, not a square.)

Set R=L_D^1/L_D^2=(D+3)(D+4)/(4(2D+3)) and S=L_{D-1}^1/L_D^2=R(D+2)/(2D+1). The condition reduces to
[(D+1)-c_0 R-c_1 S] beta_{D-2}^2-c_1 S delta_{D-1}^2>0.
For D>=5 it suffices to take c_0=c_1=2. Direct simplification gives
\[
\frac{(D-2)(D+2)(D^2-2D-9)}
{(2D-1)(2D+1)(2D+3)}>0.
\]
For D=4, c_0+c_1<=3, so c_0<=2,c_1<=1; at c_0=2,c_1=1 the difference is 52/231>0. These inequalities also show A>0. Thus the Jacobi modification is legitimate and yields real roots in v. The sign/variable-change argument of Section 4 proves the desired gamma real-rootedness at every weight.

For one shifted bound 2 and all others 0 in any dimension r>=2, replace (D+1),c_0,c_1 above by the unrestricted composition multiplicities binom(D+r-1,r-1), binom(D+r-2,r-2), binom(D+r-3,r-2), respectively, with parameter r-1 in the subtracted terms. The same calculation gives the two ratios
\[
R=\frac{(r-1)(D+2r-1)(D+2r)}{2r(D+r-1)(2D+2r-1)},\quad
S=R\frac{D(D+2r-2)}{(D+r-2)(2D+2r-3)}.
\]
Now the condition is 1-R-S>S delta_{D-1}^r/beta_{D-2}^r, and delta/beta=(D-1)/(D+2r-2). Its difference reduces to
\[
1-R(2D+r-2)/(D+r-2)
=\frac{D(D-1)(r+1)(2D+3r-2)}{2r(D+r-2)(D+r-1)(2D+2r-1)}>0.
\]
This proves the more general all-degree subclass, including small D by the same elementary degree argument.

## 7. Exact supporting computation and scope

The standard-library [checker](../sims/simplex-band-agent28.py) independently builds (7) by finite exact rational basis operations, compares its reconstructed polynomial with literal composition enumeration, computes (9), and checks strict interlacing of the finite tails at D=1000+2s using signed monic Euclidean remainders. Actual local result: 36 literal reconstructions and 36 exact finite-tail interlacing tests passed; the maximum coefficient L1 distance from the rational limit in this sample was less than 0.016. The sample is supplementary, not the proof of eventuality. The source's known unrestricted/constant-translation cases (including Proposition 7.3's uniform translation 2) are not claimed as new. The source single-edge cases with translations up to 3 and the fixed-translation eventual theorem are the contributions of this manuscript, subject to independent review and external novelty comparison. No original-solution count changes and no full Lean formalization is claimed.
