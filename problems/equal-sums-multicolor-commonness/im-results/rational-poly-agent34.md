# Exact weighted commonness at the noninteger ratio 11/2

Agent 34, 2026-11-30. Candidate theorem; independent review and novelty assessment pending.

**Theorem.** For the equation 2x+11y=2z+11w, every positive integer n with floor(n/11)>=176 and every weight f:[n]->[0,1] satisfy the literal exact weighted commonness inequality T(f)+T(1-f)>=T(1)/8. This goes well below the earlier general rational threshold 14.539. The proof covers *every* sufficiently large length, not only an aligned subsequence. It uses a two-modulus consistency constraint and a polynomial spectral Young bound; the method applies to other coprime ratios as a sufficient test.

## 1. Two-modulus lower form

Use the notation and symmetric/antisymmetric decomposition of [exact-rational-ratios-agent34.md](exact-rational-ratios-agent34.md). For coprime a<b, n=bM+r, write eta_i and theta_j for the sums of g=f-1/2 over the b- and a-residue classes. Let mu=sum eta=sum theta. Interleave the centered b-residue prefixes in P[0..n+b-1] and the centered a-residue prefixes in R[0..n+a-1], using the convention P[bk+i]=p_(b,i)(k)-eta_i/2 and R[ak+j]=p_(a,j)(k)-theta_j/2. For all 0<=h<=n the two moving sums agree:

    U_h = sum_(i=h)^(h+b-1) P_i = sum_(j=h)^(h+a-1) R_j = F_h-mu/2.

Here F_h=sum_(v<h)g(v). This equality follows by splitting the prefix at h into its residue classes, including one more entry in the classes before h mod d. In particular U_0=-mu/2 and U_n=mu/2. Also R_j=-theta_j/2 for 0<=j<a, and R_j=theta_(j mod a)/2 for n<=j<n+a. These are exact constraints. We only need the symmetric sector of the quadratic form Q, since the antisymmetric sector is nonnegative.

The two-modulus identity, with the mean estimate proved in Section 1 of the earlier rational theorem (valid here since M>=2 and b/a>=2), gives

    Q >= a A_b + (5-a/(2b)) M mu^2
       + (b-r) D_M + r D_(M+1)
       + 8 sum_(k=1)^M (F_(bk)-mu) F_(ak).

Here A_b is the sum of P_i^2 with weights 1 on the first and last b positions and 2 elsewhere, and D_m=sum_(j=0)^(a-1) D_m(p_(a,j)). The latter can be written exactly as three interleaved sums:

    D_m = sum_(i=0)^(n+a-1-am) w_i (R_(i+am)-R_i)^2
        + sum_(i=0)^(am+a-1) w_i (R_i+theta_(i mod a)/2)^2
        + sum_(i=n-am)^(n+a-1) w_i (R_i-theta_(i mod a)/2)^2.

In each displayed sum w_i=1/2 on its first and last a positions and 1 elsewhere. This is simply the trapezoidal endpoint split of each residue prefix difference: for a prefix p of length l, differences at k=0 and k=l-m are half in the internal interval and half in the corresponding edge interval. The outside constants are 0 and theta_j, so these halves sum to the original squared difference. All relevant intervals here have at least 2a entries.

For the Young bound below define q_k=F_(ak), s_k=F_(bk)-mu, 0<=k<=M. Let W=diag(1/2,1,...,1,1/2) on this path. Reflection gives F_(n-h)=mu-F_h. Hence we may average the q penalty with the reversed sample vector (F_(n-ak)-mu) and the s penalty with (F_(n-bk)), as their negatives agree on genuine prefixes. In the actual quadratic cross term the k=0 term is zero and k=M has full weight; weighted Young bounds the half-endpoint sum 8 s^T W q. The missing half at M is -4 F_r F_(aM) because F_(bM)-mu=-F_r. It vanishes when r=0.

For the certificate, relax P,R,theta to independent real variables. Add the following terms, each identically zero on genuine prefixes:

    100 sum_(h=0)^n (sum P_(h..h+b-1)-sum R_(h..h+a-1))^2
    +100 sum_(j=0)^(a-1) (R_j+theta_j/2)^2
    +100 sum_(j=n)^(n+a-1) (R_j-theta_(j mod a)/2)^2
    +100 (U_0+mu/2)^2+100 (U_n-mu/2)^2,

where the last line uses the P moving sums. All other terms use the moving sums indicated above; q and the exceptional correction use R, s uses P. This relaxed lower form is sufficient: on actual prefixes the added terms are zero, and proving positivity on the larger independent space proves the desired inequality. No assumption of equal residue means is needed.

## 2. Spectral Young bound

Let L be the weighted path Laplacian: L=W^(-1) D^T D, where (Dx)_k=x_(k+1)-x_k. It is self-adjoint in the W-inner product and 0<=L<=4I, since ||Dx||^2<=4||x||_W^2. Put B=b0 I+b1 L, b0>0,b1>=0, H=b0+4b1. For a positive integer d define

    C_d = (16/H) sum_(j=0)^(d-1) (I-B/H)^j
          + (16/b0)(I-B/H)^d.

For every eigenvalue lambda of L, 0<=1-(b0+b1 lambda)/H<1, and the geometric-series tail formula implies C_d>=16 B^(-1). Therefore, completing the square with B,

    8 <s,q>_W >= -<q,Bq>_W - <s,C_d s>_W.

All coefficients of B are rational, and the verifier rounds *each monomial coefficient* of C_d in L upwards to a multiple of 10^-9. This only increases C_d, since every L^j is positive semidefinite in the W-inner product. Thus every constructed lower form is rigorous. Degree one is the two-point spectral bound, while degree three retains extra neighbor interactions and is essential in the two basic phases where the degree-one relaxed matrix fails.

## 3. Periodic strip certificate with vector means

Take a=2,b=11. For d=1 choose width W0=22; for d=3 choose W0=44. In each case W0 is a multiple of a and b and exceeds db+b-1. Write M=(K+2)W0+e, 0<=e<W0, K>=2. Arrange P and R by row floor(i/M) and column i mod M, with the last extra r+b and r+a coordinates in the seam. Put the first W0 columns and the last W0+e columns, together with the extra coordinates, in z. The K interior cells x_j each contain both prefixes on all b rows for W0 consecutive columns.

The quadratic form has the exact repeated structure

    z^T T z + sum_j x_j^T D x_j + 2 sum_(j<K) x_j^T E x_(j+1)
      + 2 z^T L0 x_1 + 2 z^T R0 x_K
      + 2 z^T g theta + 2 sum_j x_j^T h theta
      + theta^T (K alpha + beta) theta.

Here theta is the full a-vector of residue means. This is an identity of coefficient matrices, not an extrapolation from numerics. The prefix energy is diagonal. The difference terms of D_m shift by aM or aM+a, thus only by 0 or a columns in this arrangement. The consistency squares use windows of length at most b. The Young matrices have bandwidth d in sample index and act on moving windows, so the column span of any term is at most db+b-1<W0. The sample starts are periodic modulo a or b, which divide W0; the endpoint modifications of the Laplacian powers occur only within d samples of the ends, inside the seam. The exceptional product is also in the seam, as are all truncated residue edges. After translating the last seam to the end of each variable-length strip, all its local patterns are fixed by e and r. Consequently the interior blocks and the two seam couplings are constant under insertion of another cell. The mean-coordinate block increases by a fixed matrix per inserted cell, since every local coefficient pattern does so and the explicit mean term is affine in M. The code constructs K=3 and K=4 and checks these exact block identities as a consistency check.

The storage lemma from [periodic-strip-agent34.md](periodic-strip-agent34.md) extends directly to vector means. Choose a real matrix V and set x_j=y_j+V theta. Write

    hbar = h+(D+E+E^T)V,
    Gamma = alpha+V^T(D+E+E^T)V+V^T h+h^T V.

For any symmetric J the entire form is the sum of K-1 copies of the neighboring block quadratic with matrix

    [ J       E       hbar/2 ]
    [ E^T     D-J     hbar/2 ]
    [ hbar^T/2 hbar^T/2 Gamma ]

on (y_j,y_(j+1),theta), and one seam quadratic on (z,y_1,y_K,theta), with spatial block

    [ T      L0      R0 ]
    [ L0^T   D-J     0  ]
    [ R0^T   0       J  ],

mean column (g+(L0+R0)V, hbar/2-E^T V, hbar/2-E V), and mean block beta+Gamma-V^T(E+E^T)V. This follows by adding the forms: the storage terms telescope and the mean couplings are counted once at the ends. Positivity of the two fixed matrices proves positivity for every K>=2.

## 4. Exact checks

The accompanying [certificate](rational-poly-certificate-agent34.py) uses the following parameters:

* For every r=0..10 and e=0..21 other than (r,e)=(0,0),(0,11), use d=1, b0=5.92, b1=2.38, width 22.
* For r=0 and e=0,11,22,33 modulo 44, use d=3, b0=5.083, b1=3.239, width 44.

These cases cover all 242 basic phases, splitting the two exceptional phases into four refined ones. Thus there are 240+4=244 checks of both fixed matrices. M>=176 implies K>=2 even for width 44.

The matrix entries are constructed using integer sparse arithmetic with a common scale S=16*10^9*b and explicit bounds on intermediate products. A numerical solve and Riccati iteration propose V (rounded to denominator 10^5) and J (integer in the scaled coordinates). The shifted matrices are evaluated exactly with integer/rational arithmetic; the rounded mean columns/blocks have entry errors <=1/2, so subtracting the dimension from each diagonal produces a lower matrix. A sparse numerical LDL factorization then proposes an integer factor A for a 256-fold scaling H0 of the lower matrix. The only positivity verdict is the exact integer test that H0-AA^T is strictly diagonally dominant with positive diagonal. The maximum row squared norm of A bounds every partial sum of the Gram product by Cauchy; remaining integer arithmetic is guarded by explicit magnitude checks. Thus floating-point accuracy is not part of the proof; numerical proposals can fail but cannot produce a false pass. The final script checks all 244 cases with these fixed parameters.

Run with Python 3, NumPy and SciPy, assertions enabled:

    OPENBLAS_NUM_THREADS=1 python rational-poly-certificate-agent34.py

Exact residual output for the completed search: 240 degree-one phases, smallest pair margin 13021690914, smallest seam margin 2176851428774; four degree-three phases, smallest pair margin 2262636299, smallest seam margin 278967761652 (all positive, in the scaled integer units). This establishes the theorem without any extrapolation in n or tolerance-based decision. It does not settle the literal exact classification at other noninteger ratios or the full original Question 5.3.
