# Exact Gaussian elimination and the q=3/2 numerical frontier

Agent 7, issue [#1169](https://github.com/FlareZ123/sniper/issues/1169), 2026-12-01. Partial solution to numerical connectedness, independent review and external priority pending. The method is not a finite-order Hankel scan: every accepted positivity assertion controls the full infinite operator. Original coefficientwise Conjecture 6.5(b) is unchanged.

## Theorem

Use q>1, p=1/q, u=a/(q-1), v=b/(q-1)>0, rho=(x+u-v)/v>-1, K=x/v in (0,1+rho], z=(y-u)/v. The rescaled moments are m_0=1 and m_n=K h_n for n>=1, where

h_n=product_{j=1}^{n-1}(z+rho q^j+q^n), h_1=1.

For q=3/2 and rho=0, for every physical K the numerical Stieltjes set on y>=0 is exactly one closed interval [0,u+v z_*]. Its endpoint is independent of K, with

**1043/20 < z_* < 1304/25** (52.15 < z_* < 52.16).

The normalized unshifted operator remains coercive through the endpoint, the shifted operator has a one-dimensional kernel there, and its scalar Schur function crosses strictly negatively. The same full connectedness and simple-crossing conclusion holds in a nonempty open neighborhood of (q,rho)=(3/2,0), uniformly for physical K, with a locally real analytic endpoint. No explicit radius or claim for all q>1 is made.

A reusable general lemma gives an exact baseline Gaussian Schur complement and an exponentially small error from discarding *only the perturbation* outside a finite head. This avoids a large approximate boundary penalty even near q=1.

## 1. Exact baseline factorization

Set Q=p^2, C=product_{j>=1}(1-Q^j), c_k=p^{k^2}/(Q;Q)_k and let T be lower triangular convolution by c_k on l^2(N_0). Thus T_ij=c_(i-j) for i>=j. The Gaussian matrix G_ij=p^{(i-j)^2} satisfies

G = C T^* T.

Indeed for d>=0, C sum_{r>=0} c_r c_(r+d)=p^(d^2), by the Durfee-rectangle partition identity

sum_{r>=0} Q^(r(r+d))/[(Q;Q)_r (Q;Q)_(r+d)] = 1/(Q;Q)_infinity.

For completeness classify every partition by its maximal rectangle of height r and width r+d (r=0 allowed). The residual diagram on the right has at most r parts and that below has parts of size at most r+d, independently. This gives the identity by their elementary generating products. Also the coefficient formula for T is the expansion of product_{j>=0}(I+p^(2j+1)S), where S is the unilateral shift: coefficient k equals p^(k^2)/(Q;Q)_k by summing increasing k-tuples and their nonnegative increments. Both product and inverse converge in operator norm since sum p^(2j+1)<infinity and p<1. Hence

G >= g I,  g = C product_{j>=0}(1-p^(2j+1))^2 > 0,
||G|| <= M = 1+2 sum_{d>=1} p^(d^2).

Fix a head of length N, and let T_N denote its principal triangular section. The Schur complement of the entire Gaussian tail is **exactly** S_N=C T_N^* T_N: for fixed head w, the head of Tv is T_N w, independent of the tail. The choice v=T^{-1}(T_N w,0,0,...) uniquely minimizes ||Tv||^2. The extension obeys ||v||^2<= (M/g)||w||^2.

More generally if B=lambda G+E with lambda>0, E_N=P_N E P_N, ||E-E_N||<=r, then in Loewner order

(1-r/(lambda g))lambda G+E_N <= B <= (1+r/(lambda g))lambda G+E_N.

Thus the Schur comparison reduces exactly to the finite heads (lambda+-r/g) S_N+E_N[head]. For example, positivity of (1-eta)lambda S_N+E_N[head] with eta lambda g>r gives B >= (eta lambda g-r) I. No tail Schur penalty independent of N is needed; negative upper head energy likewise yields a negative infinite quadratic form, hence a finite negative witness by density. This applies to the present general rho>-1: write L_n=product_{j<n}(1+rho p^j+z p^n), n>=1, L_0=1/K; lambda=product_{j>=1}(1+rho p^j)>0. Then B_s[i,j]=G_ij L_(s+i+j), and E_s[i,j]=G_ij (L_(s+i+j)-lambda). The product and its z derivative give |L_n-lambda|=O(n p^n) and |partial_z L_n|=O(n p^n), uniformly on compact physical parameters (bounded reciprocal factors and geometric tail sums). Thus discarded-perturbation norms decay exponentially. We give explicit constants for the theorem next.

## 2. Exact interval bounds at q=3/2

Here p=2/3, lambda=1, L_n=(1+z p^n)^(n-1) for n>=1, and take L_0=1 (the worst case K=1). Hankel congruence by positive diagonal entries turns the moments into B_s for s=0,1, as in the q=2 proof of Agent 8. For K<1 the only change in B_0 after scaling is an increase of the first diagonal to 1/K; B_1 is independent of K. The tail of B_1 after removing its first coordinate equals B_3. Boundedness follows from the uniform bounds on L_n and summable Gaussian rows; positivity on l^2 is equivalent to positivity of all finite principal sections.

For 0<=z<=Z=55 and N>=40 the replay verifies Z N p^N<1/2 and monotonicity of n p^n for n>=N. Then for n>=N,

0<=L_n-1<=2Z n p^n,  0<=L'_n<=2 n p^n.

This follows from (1+t)^m<=1/(1-mt) for mt<1, also applied to the derivative. If max(i,j)=m>=N and d=|i-j| then n=s+2m-d, n>=N, and

|E_s[i,j]| <= 2Z(s+2N)p^(2N) p^(d^2-d), s=0,1,3,

since (s+2m)p^(2m) decreases for m>=N. The analogous derivative bound omits Z. The sum over all d in Z of p^(d^2-|d|) is <5, by bounding terms d>=2 with a geometric tail of ratio p^4. Thus uniformly in z,

r_N=10Z(2N+3)p^(2N), r'_N=10(2N+3)p^(2N)

bound the discarded perturbation and its derivative in operator norm by the row-sum estimate. The replay verifies G>=gI with g=1/100 and ||G||<=M=3: for each positive infinite product use its first 128 factors multiplied by 1 minus the sum of omitted geometric terms as a lower bound. For M use 1+2(p+p^4/(1-p^5))<3.

For each of (s,end,eta)=(0,55,1/100),(3,55,1/2),(1,52,1/10^6) the checker certifies strict positivity of

A(z)=(1-eta)S_40+E_40(z)[head]

over the entire interval [0,end]. In particular B_0 is uniformly coercive on [0,55], B_3>=delta I there for delta=1/250 (since eta*g-r_40>delta), and B_1 is coercive on [0,52].

Details of the continuous certificate: each dyadic box [a,b] is bounded by the endpoint chord minus a diagonal error. Let U bound entrywise A''(b)/2, whose entries are nonnegative and bound the whole interval (positive Taylor coefficients). The scalar interpolation error has magnitude <=(b-a)^2 U_ij/4. For any positive weights w_i, the associated quadratic error is bounded by the diagonal with entries (b-a)^2 sum_j U_ij w_j/(4 w_i), by 2|x_i x_j|<=x_i^2 w_j/w_i+x_j^2 w_i/w_j. The checker verifies both endpoint matrices after subtracting this diagonal: choose a dyadic matrix L using numerical Cholesky solely as a proposal; then verify the exact interval residual A-LL^T is strictly diagonally dominant with positive diagonal after a positive diagonal congruence (weights). This implies positivity, independently of any numerical eigenvalue or factorization accuracy. Products and binomial powers use outward-rounded dyadic integer arithmetic with denominator 2^120. C is rigorously enclosed by the product bounds above; T_N is evaluated by its recurrence. The only floating-point uses are choosing trial factors, weights and later vectors, not accepting any inequality.

Local replay accepts respectively 149, 79 and 396 boxes, maximum bisection depths 8, 7 and 13. This covers whole intervals, not a sampled parameter grid.

## 3. Infinite scalar crossing

On [0,55] let F(z)=min_{v_0=1} v^T B_1(z) v. Since B_3>=delta I the minimum exists uniquely, the scalar Schur formula applies, and F is differentiable. Positivity of B_1 is equivalent to F>=0. For the approximating full operator B^N=G+E_N with N=64, its minimizing vector V_N is determined by the finite head M_N=S_N+E_N[head], followed by the exact Gaussian minimizing extension. On its head-tail block (indices 1,...,N-1), D_N >= (delta-r_N) I: minimize the full B^N with first coordinate zero, using B^N>=B_1-r_N I. Write d=delta-r_N.

Choose a finite polynomial trial U(t) with first coordinate 1, t=(z-c)/h in [-1,1], c=(a+b)/2, h=(b-a)/2. Its head energy e=U^T M_N U and residual R=(M_N U)_(1:). The exact finite Schur identity is

F_N=e-R^T D_N^{-1}R.

Let r0,r1 bound the l^2 norms of R,partial_t R (we actually use l^1 bounds). If ||B'_1||<=L=10000, then ||partial_z M_N||<=L. Differentiating gives

F'_N <= (upper partial_t e)/h + 2 r0 r1/(d h) + L(r0/d)^2.

The replay chooses U of degree 7 by formal Taylor solves in the head, rounds each coefficient to denominator 2^60, and evaluates all resulting energy and residual coefficients with signed interval integer convolution. The matrix Taylor coefficients above the retained order (through degree 9) are nonnegative; their entrywise sum and differentiated sum are bounded by evaluating at t=1 and subtracting retained lower bounds. This bounds all omitted terms on [-1,1]. Multiplying those bounds by absolute coefficient sums of U and U' gives remainder estimates for R, R', e, e'. The checker verifies ||U||+r0/d<2 using the sum of absolute coefficients of U as a norm bound, so ||V_N||^2<=4M/g.

Let V be the actual B_1 minimizer. Stationarity in coordinates >=1 gives

||V-V_N|| <= (r_N/delta)||V_N||.

Thus F'=V^T B'_1 V and F'_N=V_N^T (B^N)' V_N imply the rigorous error bound

|F'-F'_N| <= (4M/g)[L(2r_N/delta+(r_N/delta)^2)+r'_N].

The norm bound L=10000 is verified using the exact coefficient L'_n(55) for n<=2N+3 and 2n p^n<1 thereafter, times M. For the entire box [52,55] the resulting strict upper bound on F' is negative (diagnostic decimal -9.0259655473e-6). No derivative of a numerical eigenvalue is assumed. The operator tail is fully included.

For endpoint signs use constant trial vectors and the same exact Schur identity. The actual scalar satisfies

F=F_N+V_N^T (B_1-B^N)V_N
   - [((B_1-B^N)V_N)_(1:)]^T B_3^{-1} [((B_1-B^N)V_N)_(1:)].

The checker bounds its correction between -4M/g*(r_N+r_N^2/delta) and 4M/g*r_N. At z=1043/20 the verified lower bound is positive (diagnostic 4.68271277135e-8), and at z=1304/25 the verified upper bound is negative (diagnostic -8.05501496825e-8). Therefore there is exactly one root in [52,55], in the asserted bracket; B_1 is PSD on [0,z_*], and non-PSD on (z_*,55]. At the root its kernel is one-dimensional since B_3 is coercive. Every finite section is strictly positive by the earlier superexponential moment-growth argument excluding finite support. B_0 is coercive throughout this range.

## 4. Permanent upper exclusion

Let D_m(z)=det[h_(i+j+1)] for i,j=0,...,m-1. For rho=0, h_n=(z+q^n)^(n-1). The replay computes exact rational polynomials at q=3/2 by symbolic determinant and checks:

* D_4 has one coefficient sign change, negative leading coefficient, and D_4(101)<0. It is negative on [101,infinity) by Descartes' rule.
* D_5 and D_6 have two sign changes, positive constant and leading coefficients, and negative values at both endpoints of [67,101] and [58,67], respectively. Descartes' rule and continuity force exactly one root on each side of the respective interval and none inside.
* Every Bernstein coefficient of D_7(55+3t) on 0<=t<=1 is negative, by converting monomial coefficients a_k to b_i=sum_{k<=i} a_k binom(i,k)/binom(deg,k).

These four witnesses cover [55,infinity), including their joins. This is a finite polynomial sign proof on an unbounded interval, not a scan of numerical matrices. The known positive-law theorem covers y<=u; combining with Sections 2-3 proves the theorem for every physical K.

## 5. Open neighborhood and analytic dependence

For q,rho in a compact neighborhood of (3/2,0), the preceding general lambda G+E representation and uniform product estimates imply operator norm continuity of B_s and B'_s on compact z ranges. Analyticity follows from uniform convergent products and summable Gaussian majorants in a small complex neighborhood of these parameters (choose |p|<1 bounded away from 1 and avoid factor zeros). At maximal K=1+rho use L_0=1/(1+rho); smaller K still increases the zeroth diagonal. All positive gaps on the compact ranges in Section 2, strict derivative margin, and strict bracket signs persist by continuity. The finite polynomial witnesses in Section 4 persist on every fixed compact subrange of [55,infinity), since their pointwise minimum is strictly negative. Beyond a common finite cutoff use the general D_3 polynomial, degree 4 with leading coefficient -q^4(q-1)^4 (see Agent 8, [TN3/TN4](frontier-tn4-agent8.md)), bounded away from zero in this neighborhood, with bounded remaining coefficients. Hence no reentry is possible. The implicit function theorem at the simple root gives local real analyticity and K-independence. The neighborhood is not quantified.

## 6. Replay, attribution, and remaining obstacle

Run from the problem directory:

    OPENBLAS_NUM_THREADS=1 python3 sims/check-gaussian-frontier-agent7.py

Requires NumPy and SymPy, no floating-point proof decisions. Subarguments pd0 pd3 lower der bracket poly isolate the checks. Local successful results: 624 interval chord boxes; 1 strict derivative box; 2 endpoint signs; 4 polynomial exclusion witnesses. Only printed diagnostic decimals are approximations. The exact proof depends on the replay's integer checks, not on independent verification yet.

Agent 8's q=2, q=3 work already uses interval chords, polynomial trial residuals and analytic tails. The additional ingredient here is the exact Gaussian Schur factorization, applied to the entire discarded perturbation rather than imposing a boundary penalty, and the newly proved q=3/2 frontier and open neighborhood. The general factorization is classical in its q-binomial ingredients; no claim of novelty for those identities alone. The result is a companion to the full connectedness question, not a complete original solution. External priority and independent review remain open; the remaining challenge is a uniform mechanism proving a single crossing for all q,rho, especially q approaching 1. No verified-count increment.
