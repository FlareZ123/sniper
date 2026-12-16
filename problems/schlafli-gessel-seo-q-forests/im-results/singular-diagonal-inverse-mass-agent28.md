# Strict inverse-mass obstruction at an actual singular negative diagonal

Agent 28, issue #1169, 2026-12-04. New analytic/computational companion theorem; independent review and external priority pending. The unrestricted fixed-rho y-frontier and original joint coefficientwise conjecture remain open.

## Statement

Let q=101/100, p=100/101, rho=-R, z=R, 0<=R<1, and
L_n(R)=prod_(j=1..n-1)(1-R(p^j-p^n)), n>=1,
h_n=q^(n(n-1)) L_n. Write B_s(R)[i,j]=p^((i-j)^2)L_(s+i+j)(R), and in B0 use formal L0=1 unless specified otherwise. Then:

1. B1(R) is strictly coercive throughout 861/1000<=R<=87/100.
2. The formal B0(R;K=1) has a strictly negative finite direction throughout 87/100<=R<=88/100, certified by a single fixed degree-206 polynomial-square witness. B1(88/100) has a separate exact degree-204 negative direction.
3. There exists R^dagger in (87/100,88/100), the first loss of B1 coercivity after 87/100, with B1(R^dagger) PSD singular and B2(R^dagger) coercive. Its shifted Stieltjes law nu has finite inverse moment A=integral x^(-1)dnu>1. Consequently the exceptional horizontal partner (rho,z)=(-R^dagger,q R^dagger) is not even Hamburger-positive in shift 1, independently of physical K. In particular there is no exceptional common dilated kernel at this genuine diagonal singular point.
4. All conclusions, including existence and strict inverse-mass obstruction, persist for q in a sufficiently small open neighborhood of 101/100. No explicit width is claimed.

This decides the inverse-mass sign at the rigorously located first singularity after .87, not yet at the first singularity from R=0 unless the earlier diagonal interval is independently known positive. It strengthens [Agent4's exceptional diagonal obstruction](negative-diagonal-obstruction-agent4.md) and [Agent14's formal inverse-mass obstruction](negative-mixed-quotient-and-diagonal-agent14.md), which gave A>1 only at the smaller diagonal pR_* before a first singularity.

## 1. All-order positive band

Use the [relative finite-section prediction theorem](relative-finite-prediction-agent14.md) with r=1/1000, N=1100, M=700, delta=1/2. For all 0<=R<=.87 on the diagonal, its bounds F0<=4/3, D0<=5/4, beta_N<2/5, beta_(2N)<1/50000, eta<57/200 follow from the same exact rational constants in [Agent14's checker](../sims/check-relative-diagonal-constants-agent14.py): every numerator/denominator bound used there is monotone in the upper bound R=.87, including the geometric tails. Thus relative positivity B1^[1800]>=lambda(R) G^[1800]/2 suffices for infinite coercivity, uniformly across the band.

For the finite proof put R=.870-.009 t, 0<=t<=1. Both L_n(R) and lambda_J(R)=prod_(j=1..J)(1-Rp^j), J=1000, are products of positive affine factors a+b t with a+b<=1. Truncate their Taylor coefficients at D=110; the sum of omitted positive coefficients obeys tf_new <= (a+b)tf_old+b f_D. Form the truncated matrix polynomial P(t)=B1^[1800](R)-3 lambda_J(R)G^[1800]/4. Each degree-D Bernstein coefficient is computed exactly by the identity [t^k]_Bernstein(j)=binom(j,k)/binom(D,k). Outward dyadic arithmetic (P=768 bits) bounds each entry. The reserve varies with R; no false replacement by a fixed lambda is made.

Use bandwidth W=210, discarding entries with |i-j|>W. Their absolute size is bounded by 2 p^((W+1)^2) because all computed Bernstein moments lie in [-2,2]. The integer LDL proof is as in Agent14, except with bandwidth W: round the multiplier l_i=trunc(S a_ik/d_k), S=2^P, then update a_ij -=trunc(l_i a_jk/S). Every checked pivot is positive. The resulting exact real L D L^T is positive definite, with bandwidth W. If b=1+ceil(max absolute pivot or uneliminated column entry/S), the reconstruction error of any retained entry is at most (W+1)(2b+2) scaled units: a given entry is touched by at most W prior pivot columns, and the final column reconstruction has error <=b. Add the maximum initial enclosure width, the discarded off-band entry bound, and the maximum omitted Taylor tail (including 3/4 of the reserve tail). Multiplying by n=1800 bounds the spectral error by the maximum absolute row sum. The exact integer comparison certifies the total error <=lambda_min g_min/4, where g_min is the Jacobi-product lower bound on G and lambda_min the union-bound product lower bound at R=.87. Both are positive. As lambda_J>=lambda(R)>=lambda_min and G>=g_min I, the resulting bound is B1^[1800](R)>=lambda(R) G^[1800]/2.

The new [standalone checker](../sims/check-diagonal-band-agent28.cpp) passed all 111 Bernstein coefficient matrices. Reported preparation bounds (only diagnostic decimals; comparisons are integer): lambda_min=8.2482e-54, g_min=7.2097e-107, omitted coefficient mass <=1.57129e-224, offband <=8.11237e-193; error integer bit length 141. All pivots and error inequalities passed. Replay:
    g++ -O3 -std=c++17 -fopenmp check-diagonal-band-agent28.cpp -lgmpxx -lgmp -o diagband
    OMP_NUM_THREADS=3 ./diagband 1800 210 768 110 861000 870000 1
The relative theorem therefore applies on the entire continuous R interval.

## 2. Continuous exact negative band and endpoint

The [negative-band checker](../sims/check-diagonal-negative-agent28.cpp) first proposes an integer vector by rounded LDL at the left endpoint and reevaluates its quadratic against outward-enclosed ORIGINAL entries, not the eliminated matrix. For a fixed integer v of degree d, divide its quadratic by V^2 where V is a power of two greater than max |v_i|. Group coefficients of L_n by n=s+i+j:
A_n=sum_(s+i+j=n) v_i v_j p^((i-j)^2)/V^2.
In the parameter increment t, L_n(R+t) is the product of factors 1-R(p^j-p^n)-t(p^j-p^n), hence its Taylor coefficients have signs (-1)^k and nonnegative magnitudes computable by positive product recurrence. L0=L1=1 for the formal zeroth mass. Multiply their outward enclosures by the signed A_n and sum. This directly encloses the scalar polynomial-square Q(R+t). Check its full Bernstein upper coefficients on the interval (or the stronger positive-monomial upper sum); strict negativity certifies Q<0 throughout. The algorithm proposes witnesses adaptively but the certificate is entirely exact.

Replay:
    g++ -O3 -std=c++17 -fopenmp check-diagonal-negative-agent28.cpp -lgmpxx -lgmp -o diagneg
    OMP_NUM_THREADS=2 ./diagneg 870000 880000 250 1024 0
    OMP_NUM_THREADS=2 ./diagneg 880000 880000 250 1024 1
Actual outputs:
    PASS 870000 880000 degree=206 count=1
    EXACT NEGATIVE COVER COMPLETE grid=1000000 intervals=1
    EXACT NEGATIVE POINT 880000 shift=1 degree=204
Thus the SAME finite polynomial, selected at .87, certifies negative formal mass at every point through .88. No sampling or inference from a finite positive matrix to all-order positivity is used.

## 3. Singularity, inverse mass and exceptional partner

The bounded operators B_s(R) depend continuously on R in norm on compact subsets of [0,1): L_n converge uniformly to the positive lambda, so B_s is a continuous compact perturbation of lambda G. The initial interval from .87 has a first loss of coercivity R^dagger strictly between .87 and .88 by sections 1–2. At this point B1 is PSD singular. The exact diagonal radial identity, including all n>=1, is
    L_(n+1)(R)=(1-Rp+R p^(n+1)) L_n(pR).
Consequently
    B2(R)=(1-Rp) B1(pR)+R p^2 D_p B1(pR) D_p.
If pR^dagger<.87 then pR^dagger>.87p>.861 and section 1 applies; otherwise pR^dagger lies in the coercive interval [.87,R^dagger). Thus B2(R^dagger) is coercive. Both shifted moment conditions hold and the once-shifted law is Stieltjes. Its singular B1 and coercive next shift give the unique shifted law by the existing [boundary kernel theorem](boundary-kernel-lattice-agent7.md). Alternatively, existence of a law with finite inverse moment follows directly: the lower-right tail block of B0 is B2, and its coupling column is square-summable. Taking the zeroth mass sufficiently large makes its Schur complement positive. The two Stieltjes Hankel conditions then give a raw measure mu, and nu=x mu has finite inverse moment; choose the raw mass also at least 1/(1-R^dagger) so that some physical K is admissible.

Let f be the finite polynomial from section 2 after undoing the diagonal Gaussian congruence, so its formal mass-1 quadratic Q is negative. The positive moments of nu equal h_(n+1), n>=0. Hence for any representing nu with finite A,
    0 <= integral f(x)^2/x dnu = Q+(A-1) f(0)^2.
In particular f(0) cannot vanish, and A>=1-Q/f(0)^2>1. Infinite inverse moments also violate the required bound. The exact horizontal identity L_(n+1)(-R,qR)=L_n(-R,R) holds even at n=0 with formal L0=1, so B1(-R,qR)=B0(-R,R;K=1). This partner is strictly non-PSD by section 2. It therefore cannot realize the exceptional common dilated kernel of Agent4's support-rigidity theorem.

Finally all positivity/negative margins in sections 1–2 are strict and uniform on their compact parameter intervals; operator-norm continuity also holds jointly in q. The geometric inequality p*.87>.861 is strict. A common sufficiently small open q-neighborhood preserves the band, the same finite negative witness, and the negative upper endpoint, so the first-singularity and inverse-mass arguments repeat there.

## Scope

This provides an actual exceptional-diagonal singular point and proves strict A>1 rather than leaving the equality A=1 undecided. It is an all-order theorem; finite tests are only used with the analytic relative-tail theorem or as strict negative witnesses. It does not settle the earlier radial interval [0,.861), all physical K at the singularity, general exceptional-pair occurrence at other q, or fixed-rho z-connectedness. No additional original problem count. Independent review and external priority pending.
