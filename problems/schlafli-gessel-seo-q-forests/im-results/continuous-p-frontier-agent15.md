# Continuous full Stieltjes frontier on the zero-mixed slice, 2 <= q <= 4

Agent 15, 2026-12-02, Director issue [#1169](https://github.com/FlareZ123/sniper/issues/1169). New continuous-parameter all-order result, awaiting independent mathematical/computational review and external priority. This does not resolve general mixed connectedness or the original joint coefficientwise Sokal conjecture.

## Theorem

For q>1 put p=1/q, u=a/(q-1), v=b/(q-1)>0, rho=(x+u-v)/v and K=x/v. Suppose x>0, a>=0, rho=0 and 2<=q<=4, so 0<K<=1. Write z=(y-u)/v and L=p^5 z.

The entire numerical Stieltjes set of physical y>=0 is one closed interval

    [0, u+v q^5 L_*(p)],

with K-independent endpoint. The strict bounds

    69/4 - 16p < L_*(p) < 71/4 - 16p

hold simultaneously for every p in [1/4,1/2]. The normalized unshifted operator remains coercive through the endpoint. The shifted operator is coercive below it (in the positive-z portion), has exactly a one-dimensional kernel at it, and its infinite scalar Schur function crosses strictly negatively. The endpoint depends locally real analytically on p. All positivity decisions below enclose whole parameter rectangles and the full infinite Hankel, not merely sampled finite matrices. Earlier exact q=2 and q=3 slices and their unquantified neighborhoods are credited; the new assertion covers the whole intervening and extended continuum.

## 1. Correlation-normalized infinite Hankels

The original moments are

    P_0=1,
    P_n=x product_(j=1..n-1)(q^j x+y+[j]_q a+q^j[n-j]_q b).

For rho=0, P_n/v^n=K h_n, h_n=(z+q^n)^(n-1) for n>=1. Let

    l_0=1, l_1=1, l_n=(1+L p^(n-5))^(n-1), n>=2.
    G_ij=p^((i-j)^2),
    R_s[i,j]=G_ij l_(s+i+j)/sqrt(l_(s+2i) l_(s+2j)), s=0,1,3.

For maximal K=1 these are diagonal congruences of the appropriate Hankels. For smaller K use l_0=1/K before normalizing, or simply increase the zeroth diagonal of the pre-congruence unshifted operator; R_1 is independent of K. The known positive-law theorem covers y<=u. Thus for z>=0 it is enough to prove the interval characterization of R_0,R_1>=0; positivity of the bounded operators is equivalent to all finite principal sections, by density, and the Stieltjes criterion applies.

The tail of R_1 deleting its first coordinate is exactly R_3. On 0<=L<=14 we will prove R_0>=aI with a>0, R_3>=delta I, delta=2^-10. Then

    F(p,L)=min_(w_0=1) <w,R_1 w>

exists uniquely, R_1>=0 iff F>=0, and a zero gives a one-dimensional kernel. All these forms are continuous and real analytic locally in p,L on positive physical parameter boxes. Indeed the moment factors and their square roots are locally analytic, and the Gaussian and tail estimates below give summable uniform majorants, also locally in a small complex neighborhood. The inverse of the coercive tail is analytic. Alternatively differentiability with respect to L follows directly from the derivative bounds below.

## 2. Explicit infinite-tail bounds

We use Agent 7's [exact Gaussian elimination](gaussian-schur-frontier-agent7.md). Write

    C=product_(j>=1)(1-p^(2j)),
    c_k=p^(k^2)/product_(j=1..k)(1-p^(2j)),
    T_ij=c_(i-j) (i>=j), zero otherwise.

Then G=C T^*T and the Schur complement onto the first N coordinates is S_N=C T_N^*T_N. In particular

    G>=gI, g=C product_(j>=0)(1-p^(2j+1))^2 > 1/10,
    ||G||<3.

For the first inequality both products decrease in p, and at p=1/2 their first 20 factors times 1 minus the sum of omitted geometric terms give a rational lower bound on g greater than 0.12112. The second follows from 1+2(p+p^4/(1-p^5))<3. Also C>1/2. For the finite correction used by the checker,

    S_N-G_N = -C sum_(r>=N) (c_(r-i)c_(r-j))_(i,j<N).

Retain six rows r=N,...,N+5. In the rest r-i,r-j>=7, c_k<=2*2^(-k^2); the sum of absolute omitted entries is bounded individually by 4 sum_(k>=7) 2^(-2k^2)<2^-94. The omitted correction is entrywise nonpositive. Compute C using its first 40 factors and a lower multiplier 1-p^82/(1-p^2).

Let E_s=R_s-G. We need the norm of the matrix obtained by zeroing its first N by N square, uniformly on p in [1/4,1/2], 0<=L<=40, s=0,1,3. Write m=max(i,j)>=N and d=|i-j|. If d<=N/2 then the three moment subscripts in R_s are between 2m-2d and 2m+3. Since

    0<=log l_n <= (n-1)L p^(n-5),
    0<=partial_L log l_n <= (n-1)p^(n-5),

the logarithm of R_s[i,j]/G_ij is bounded in absolute value by L(2m+3)p^(2m-2d-5); its derivative is bounded by the same expression without L. For N>=18, the former is <1/2: at m=N=18,d=9,p=1/2,L=40 its upper bound is 1560/8192, and the bound decreases as m,N grow. Therefore exp and its difference from one give

    |E_s[i,j]| <= 2L(2N+3)p^(2N-5) p^(d^2-2d),
    |partial_L E_s[i,j]| <= 2(2N+3)p^(2N-5) p^(d^2-2d).

Here (2m+3)p^(2m) decreases for m>=N. Sum over d using

    sum_(d in Z) p^(d^2-2|d|) <= 1+2*4+2+2 sum_(d>=3) 2^-d = 23/2.

For d>N/2, use the crude global bounds 1<=l_n<=2^24 and 0<=partial_L log l_n<=64. The first is immediate for n<=9 by maximizing each factor over p,L (negative powers use p=1/4, positive powers p=1/2); for n>=10 the logarithm is <=40*9/32=11.25<24 log 2. The derivative bound follows from (n-1)p^(n-5) and n=2,...,5, then geometric decrease. Thus |E_s[i,j]|<=2^24 G_ij and |partial_L E_s[i,j]|<=64*2^24 G_ij. The sum over both directions of G with d>N/2 is <=4*2^(-(floor(N/2)+1)^2).

Consequently, by the symmetric row-sum norm bound, the discarded E and its derivative have norms at most

    r_N = 23*40*(2N+3)*2^(-(2N-5)) + 4*2^24*2^(-(floor(N/2)+1)^2),
    r'_N = 23*(2N+3)*2^(-(2N-5)) + 64*4*2^24*2^(-(floor(N/2)+1)^2).

Exact rational comparisons give r_18<2^-15, r_24<2^-27, r'_24<2^-32.

## 3. Continuous coercivity certificate

Put E_N=P_N E_s P_N. If the finite matrix

    A=(1-eta) S_N + R_s[head]-G_N

is positive definite, then (1-eta)G+E_N>=0 by exact Gaussian elimination, and

    R_s >= (eta/10-r_N) I.

Use N=18, eta=2^-10 for s=0, eta=2^-6 for s=3, over p in [1/4,1/2], L in [0,14]. Both margins are positive and the second exceeds delta=2^-10.

The checker evaluates entries and first and second partial derivatives of R_s on each dyadic rectangle. Write h=1+L p^k, k=n-5, t=p^k/h, b=Lt, c=1/h and f_n=log l_n=(n-1)log h for n>=2 (f_0=f_1=0). The jet formulas are

    f_L=(n-1)t, f_LL=-(n-1)t^2,
    f_p=(n-1)kb/p, f_pL=(n-1)ktc/p,
    f_pp=(n-1)k(kbc-b)/p^2,
    f_ppL=(n-1)ktc[k(1-2b)-1]/p^2,
    f_pLL=-2(n-1)kt^2 c/p, f_LLL=2(n-1)t^3.

For R, its logarithm is (i-j)^2 log p+f_(s+i+j)-(f_(s+2i)+f_(s+2j))/2. Differentiate using these formulas and the product rule; the code never needs a logarithm evaluation. Diagonals are exactly 1 and all their derivatives vanish. The finite Taylor approximation of R_s and of G_N at the box center has constant and linear terms, with entrywise remainder bounded by

    |J_pp| h_p^2/2 + |J_pL| h_p h_L + |J_LL| h_L^2/2

using whole-box Hessian bounds and half widths h_p,h_L. For S_N-G_N use its exact six-row interval enclosure directly on the entire p interval. Form A in the equivalent form R_s[head]-eta G_N+(1-eta)(S_N-G_N). Choose a numerical inverse Cholesky congruence P only as a proposal; enclose the constant and linear terms of P^T A P-I and use |P|^T (absolute remainder) |P| for the remaining terms. If the sum of their absolute row-norm upper bounds is <1, then P^T A P is positive definite and P is necessarily invertible. This certifies the whole closed rectangle.

## 4. Scalar signs and strict crossing with infinite residual

On 0<=L<=14, write the infinite operator R_1 in blocks relative to index zero. For any finitely supported real U with U_0=1, set r=(R_1 U)_(indices>=1). Completing the square gives

    F=U^T R_1 U-r^T R_3^(-1)r,
    ||U-V||<=||r||/delta,

where V is the unique actual minimizing infinite vector. The derivative envelope is F_L=V^T R'_1 V. Hence

    F >= U^T R_1 U-||r||^2/delta,
    F_L <= U^T R'_1 U + 2e ||(R'_1 U)_(>=1)|| + e^2 ||R'_1||,
    e=||r||/delta.

These are infinite-operator identities; no artificial truncation of the minimizer is assumed. The checker uses N=24 and a trial vector affine in both centered, normalized box coordinates X,Y, with first component exactly one. The center trial and two linear coefficients are proposed by ordinary finite solves against the principal tail, using the center R and its partial derivatives. They are then fixed binary64 numbers; correctness of the solves is unnecessary.

Evaluate U^T R U and the head residual as signed polynomials in X,Y by convolution of the first-order Taylor coefficients with the affine U; bound |X|,|Y|<=1. For the Taylor remainder use |U| bounded by the coefficientwise sum of absolute values. The tail residual satisfies

    ||(R_1 U)_(>=N)|| <= 2 sum_(j<N) |U_j| p^((N-j)^2) + 2^-27 ||U||,

since sum_(i>=N) p^((i-j)^2)<=2 p^((N-j)^2), and the E tail estimate holds. For the derivative tail, G is independent of L, so the bound is 2^-32 ||U||; similarly ||R'_1|| is bounded by the head row norm plus 2^-32. The derivative Taylor remainder uses the three third derivatives above, as R'_1 is being expanded. The finite polynomial bounds plus these tails certify the displayed F and F_L inequalities. For a negative witness no tail inverse or residual bound is necessary: U^T R_1 U<0 alone excludes Stieltjes positivity, even above L=14.

Let ell(p)=69/4-16p and U(p)=71/4-16p. The five successful continuous covers are:

| Test | Domain (p in [1/4,1/2]) | Accepted rectangles | Split nodes | Skipped disjoint rectangles | Max depth |
|---|---|---:|---:|---:|---:|
| R_0 coercivity | 0<=L<=14 | 1124 | 1123 | 0 | 17 |
| R_3 coercivity | 0<=L<=14 | 474 | 473 | 0 | 13 |
| F>0 | 0<=L<=ell(p) | 5186 | 5287 | 102 | 21 |
| F_L<0 | ell(p)<=L<=U(p) | 2846 | 3301 | 456 | 15 |
| finite negative witness | U(p)<=L<=40 | 6775 | 6951 | 177 | 17 |

The rectangles start from the bounding rectangle of each target. Only a rectangle strictly disjoint from the indicated sloping domain may be skipped. Failed rectangles are bisected at an exact dyadic midpoint and both children processed; a depth or node limit aborts rather than declares success. Counts sum to 16,405 accepted boxes. Thus the scalar is positive through ell(p), negative at U(p), and strictly decreasing between them. There is exactly one root in the strict bracket and a simple negative crossing. Below that root both operators are positive definite/coercive; at it R_1 has the described kernel and R_0 remains coercive. Above it up to L=40 there is a finite negative witness.

## 5. Exact permanent exclusion for L>=40

The first shifted 3 by 3 determinant of the Gaussian-normalized (not correlation-normalized) Hankel with entries G_ij l_(1+i+j) equals (1-p)^3/p^2 times the polynomial

    D=(p-1)L^4 + (-2p^2+6p+12)L^3
      +(9p^3+15p^2+16p+8)L^2
      +(6p^5+12p^4+14p^3+10p^2+4p+2)L
      +p^7+3p^6+4p^5+4p^4+3p^3+p^2.

This identity follows by expanding the three-row determinant, using l_n=(1+L p^(n-5))^(n-1), n=1,...,5. For L=40+t, the coefficients from t^4 to t^0 are

    p-1
    -2p^2+166p-148
    9p^3-225p^2+10336p-8152
    6p^5+12p^4+734p^3-8390p^2+286084p-197758
    p^7+3p^6+244p^5+484p^4+14963p^3-103599p^2+2969760p-1779120.

For each positive term replace p by 1/2, for each negative term by 1/4. The resulting rational upper bounds are respectively -1/2, -521/8, -47951/16, -882363/16, -38247249/128. All are strictly negative, so D<0 on the entire unbounded range t>=0. This rules out re-entry there without a numerical sign check. Combine with Section 4 and the established y<=u law to conclude the theorem.

## 6. Reproduction, rigor and scope

Run with Python 3 and NumPy, e.g.

    OPENBLAS_NUM_THREADS=1 python3 sims/continuous-p-frontier-agent15.py

from the problem directory; optional separate arguments pd0 pd3 pos der neg select passes. All five passes succeeded locally on Python 3.13.5, NumPy 2.3.5. Script Git blob 1d0d9291d64486d0f8f246e7cce41872e7f6261a, SHA-256 d13c8398172cc216aab61f3918e06ba7a0e4b304c26697a3257ffff743712a4f. The symbolic determinant expansion and rational upper bounds above were also independently evaluated using SymPy/Fraction.

Interval arithmetic relies on ordinary IEEE-754 binary64 round-to-nearest with gradual underflow and correctly rounded elementary arithmetic/sqrt. Each primitive interval operation is widened using nextafter; nonnegative quantities are clamped only where known nonnegative. Powers use integer repeated squaring. For an n-term sum (n<=1000), the checker bounds roundoff by 2 n^2 2^-52 times the largest absolute summand, plus n minimum subnormals, rounded upward. This dominates the standard n-1 addition error for any summation order; no BLAS matrix product is used in acceptance arithmetic. Matrix products are interval products followed by these enclosed sums. All parameter subdivision endpoints and midpoints are exact dyadics at the observed depths. Floating Cholesky and finite solves choose proposals only. Overflow, invalid operations, or a failed cover abort. This is a reproducible interval-assisted proof, not a Lean formalization; independent replay and review of the analytic bounds and platform arithmetic remain necessary.

The contribution is an explicit continuous band of full infinite-order connectedness, plus a correlation-normalized, direct infinite-residual certificate avoiding large minimizing-extension bounds. The Gaussian factorization, earlier individual slices, general positive-law theorem and large-q asymptotic results are prior work in this dossier. No claim is made for rho!=0 except the local openness consequences of strict estimates, no global connectedness or coefficientwise solution is claimed, and no original-solution count changes.
