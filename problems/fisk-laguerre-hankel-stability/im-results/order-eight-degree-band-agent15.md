# Ordinary Laguerre order eight: a single inverse-degree band and linear-rank far sectors

Agent 15, 2026-12-13, issue #4877. **Author-level partial theorem:** ordinary reflected Laguerre order eight is strictly Hurwitz for every central degree N>=196 (equivalently ordinary shift n>=193), using the existing central-node and analytic-bulk theorems plus the 198-cell certificate below. The low degrees 7..195 are a separate finite obligation; n<=3 is inherited. No original-problem count increment and no claim of external priority. This certificate replaces the high-degree per-N census, not the analytic-bulk proof. The same technique is suitable for the remaining ordinary orders. A new analytic far-sector lemma at the end applies at arbitrary rank.

## 1. Dependencies and normalization

Use the central-node theorem in [Director's reduction](central-laguerre-director.md), blob c1aeb1d18aa4cccef250c362120eaad51e7910c7, and the analytic sectors in [Agent 77's order-eight/nine proof](order-eight-nine-winding-agent77.md), blob 15eac9028dda7c5b3805a04379e010847cec7252. Write m=8, k=4, N=n+3, nu=N+4, h=1/nu, C=4nu; a_i are the positive zeros of L_N^(7), r(x)=prod_i(x+a_i), S_j=sum_i a_i/(a_i+x)^j. The reduced determinant F is a positive constant times r^8 J, where J=det[S_(2+r+s)+delta_(r0)delta_(s0)] (r,s=0..3). Thus its RHP zeros equal those of J. On x=iy, y>=0, Y=nu*y and z=y/C. The reference multiplier is

    Q77=(24+nu*x)^14 (x+C)^14 J / E^4,
    E=x+C/2+sqrt(x)sqrt(x+C).

Principal square roots are used; the reference multiplier is zero-free in the RHP. A77 proves Re Q77>0 for Y<=1, and for N>=196 and Y>=5625, plus the far sector z>=12 at every degree. Q77 tends uniformly to a positive constant at RHP infinity and is real under conjugation. A compact nonvanishing path with zero relative winding therefore completes the theorem by the argument principle.

We retain the full dependence on h rather than count thousands of integer degrees. Our path uses the simpler polynomial multiplier Q'=(24+iY)^14 J on the compact segment only. Its terminal lift relative to Q77 is controlled in Section 5.

Fix center Y0>0, y0=hY0, v_i=a_i/y0, u_i=i/(v_i+i), delta=Y/Y0-1. From the Cauchy--Binet form of the central-node identity, also derived in [Agent41's root-free Taylor proof](root-free-taylor-agent41.md), blob 0ce1ad71111f5de236329561e6e0255c69f38231,

    J=y0^(-16) D(delta),
    D(delta)=det H(delta),
    H_rs=sum_i v_i^(r+s+1)/(v_i+i(1+delta))^8
                  + y0 delta_(r3)delta_(s3).

Each Cauchy--Binet summand is a nonnegative real squared minor times either a product of four node weights or a product of three node weights times y0. The exact sum of absolute center summands is the positive Gram determinant A with node weight v_i/(v_i^2+1)^4 and unchanged atom y0. Each frequency series is majorized by its absolute center term times (1-|delta|)^(-32), since |u_i|<=1. Thus the remainder after degree P has modulus <=

    A binom(32+P,P+1) rho^(P+1) / (1-rho (33+P)/(P+2))

when |delta|<=rho and the denominator is positive. All identities and estimates hold uniformly for the physical h values considered below.

## 2. Exact fixed-point polynomial models for h

Let h=c+r t with -1<=t<=1, using c=r=5243/2097152. Every physical h=1/(N+4) for N>=196 lies in this single band. The computation does not need to interpolate the Laguerre polynomials at noninteger N.

A model consists of Gaussian-integer coefficients p_j, degree <=L, and nonnegative integer error e. With S=2^B the represented quantity satisfies

    |true - sum_j p_j t^j/S| <= e/S.

The coefficient norm P=sum_j (|Re p_j|+|Im p_j|) bounds the polynomial uniformly. Addition, negation, integer scaling and quarter-turns are exact. Multiplication computes the full convolution of coefficients, rounds retained coefficients divided by S, and drops terms of degree >L. If R is the sum of absolute-coordinate integer rounding and discarded errors in the full convolution (units S^2), the new integer error is

    ceil((R + P e_q + Q e_p + e_p e_q)/S).

Division by a positive integer similarly adds the exact rounded coefficient residual and takes the upward ceiling. Real projection cannot enlarge the error. A dense convolution optionally uses signed Kronecker packing: choose radix 2^W where W=bitlength(maxAbsP)+bitlength(maxAbsQ)+bitlength(min(lengths))+3; every real or imaginary convolution coefficient has absolute value <2^(W-1). Balanced digit extraction is therefore exactly ordinary convolution, including negative coefficients. Nothing in acceptance depends on floating point. The float printouts are diagnostics only.

## 3. Residual-controlled continued fraction, not interval propagation

Put f(X)=L_N^(7)(-hX)/L_N^(7)(0). At X=iY0 its logarithmic derivative w=X f'/f has the finite continued fraction from [A77's fixed-rank reduction](fixed-rank-hard-edge-agent77.md), blob a5f235a16b6ad923e022f831b1ec6e764278726d,

    T_j=iY0 c_j/(8+j+T_(j+1)), T_(2N)=0,
    c_j=1+(-1)^(j+1)(4+floor(j/2))h, w=T_0.

All retained c_j are in [0,2], and actual tails and truncated tails belong to the closed first quadrant, so denominator modulus is at least 8+j. Use K<=390 (the code computes 2 floor(1/h_max-4)), replace T_K by zero, and bound the induced error at the top by

    B_K= (2Y0/(8+K)) prod_(j=0)^(K-1) (2Y0/(8+j)^2).

Indeed |T_K|<=2Y0/(8+K) and each fraction map is Lipschitz on the first quadrant with the displayed factor. Choose the first K with B_K<=2^(-B-8), or the cap. Round B_K upward in units 1/S. This is a rational computation.

The new step is to compute a formal polynomial quotient P_j in t for each truncated tail, then verify its **full exact residual**, rather than propagate complex boxes in h. Write d=8+j, a=iY0 c_j, P=P_j, V=P_(j+1), T=T_j and U=T_(j+1). The identity

    (T-P)(d+U) = a-P(d+V)-P(U-V)

is exact. If V has error e/S, choose the lower denominator bound

    D_int=max(d*S, floor(|d*S+v_0|)-sum_(l>=1)|v_l|_1-e).

The first bound uses the first quadrant; the second uses the reverse triangle inequality. Here v_l are integer coefficients and |.|_1 is the sum of absolute real and imaginary parts. For a represented by coefficients a_l with error e_a/S, form the exact integer polynomial residual R=conv(p,d*S+v)-S*a (units S^2). The bound on the new error is

    e_new=ceil((sum |R_l|_1 + (sum |p_l|_1)e + S e_a)/D_int).

All coefficients, including high terms omitted in formal division, occur in R. The method is valid regardless of approximation quality: an inaccurate quotient simply produces a large error and cannot falsely certify a sign. After the last fraction, add the independent truncation error B_K. This preserves h-correlation through the difficult high-frequency range.

## 4. Frequency jets and exact certificate

Define G(delta)=iY0 f'(iY0(1+delta))/f(iY0(1+delta)) and G_j its Taylor coefficients. Then G_j=(-1)^j sum_i u_i^(j+1). The scaled Laguerre differential equation gives

    (1+delta)G' = NB' - (8+B'(1+delta))G - (1+delta)G^2,
    B'=iY0 h, NB'=iY0(1-4h).

If C_j=sum_(l=0)^j G_l G_(j-l), then

    (j+1)G_(j+1)=NB'[j=0]-(8+j+B')G_j-B'G_(j-1)-C_j-C_(j-1)

with absent terms zero. The code uses polynomial-model operations throughout. It computes G_0 through G_(7+P). For a=r+s+1 the frequency coefficient of sum v_i^a/(v_i+i(1+delta))^8 is

    (-1)^(7-a) i^(a-8) binom(7+d,d)
    * sum_(l=0)^a binom(a,l) G_(8+d-a+l-1)

at frequency degree d. This follows by v_i=i(1-u_i)/u_i and the binomial series. The atom contributes only at frequency degree zero. Determinants of the jets use the exact column-subset Laplace recurrence. For the absolute Gram A, use the seven rational partial-fraction rows of A41: for a=1..7,

    v^a/(v^2+1)^4 = Re(i^(a-4) sum_(j=1)^4 C[a,j] u^j)/64,

where C rows are (0,-4,-8,-8), (-4,-4,0,8), (0,4,8,-8), (4,4,-16,8), (0,-20,24,-8), (-20,44,-32,8), (64,-76,40,-8). These are rational identities after multiplying by (v^2+1)^4, independently established in A41's Lean source. Use G to sum them; A's coefficient norm plus error bounds A.

Multiply the determinant jet by the full polynomial (24+iY0(1+delta))^14/(24+Y0)^14. The magnitude of this multiplier is <=(1+rho)^14. Consequently the tail bound from Section 1 multiplied by (1+rho)^14 is valid. For every cell choose the signed axis j=0,1,2,3 with the largest lower bound at frequency degree zero, subtract the sum of all higher-frequency coefficient norms (including errors) times rho^d and subtract the tail. A strictly positive rational margin certifies that signed coordinate over the entire closed frequency cell and all physical h in the band.

Adjacent closed cells share an endpoint; opposite axes cannot occur, and their unique increment in {-1,0,1} tracks the continuous lift in quarter-turn units. All positive real scale factors are irrelevant. The mesh subdivides each octave into sixteen equal cells, with exact partial final cell; it bisects only if a sign fails.

### Reproduction

Exact source [FiskDegreeBand15.py](../sims/FiskDegreeBand15.py), blob e7ce2a9881ca18bf525666ecbb5a6c69df588263. Python 3 standard library only. Run without -O (assertions required):

    python FiskDegreeBand15.py
    # or five independent frequency bands, same default h, B=320,L=24,P=6:
    python FiskDegreeBand15.py --ylo 1 --yhi 8
    python FiskDegreeBand15.py --ylo 8 --yhi 64
    python FiskDegreeBand15.py --ylo 64 --yhi 512
    python FiskDegreeBand15.py --ylo 512 --yhi 4096
    python FiskDegreeBand15.py --ylo 4096 --yhi 5625

Actual local runs of the five bands all exited zero. Every initial cell succeeded; no adaptive bisections. The following min margin bits are the exact rational diagnostic floor-like bit-length difference in units 1/S, not a floating lower bound.

| Y endpoints | leaves/evaluations | first axis | last axis | internal turns | margin bits |
|---|---:|---:|---:|---:|---:|
| 1,8 | 48/48 | 0 | 1 | +1 | -93 |
| 8,64 | 48/48 | 1 | 3 | -2 | -50 |
| 64,512 | 48/48 | 3 | 0 | +1 | -21 |
| 512,4096 | 48/48 | 0 | 0 | 0 | -11 |
| 4096,5625 | 6/6 | 0 | 0 | 0 | -6 |

Total 198 leaves and evaluations, initial and terminal axes 0, all inter-band increments zero, total lifted center 0. No per-degree enumeration, no approximate root locations, no MPFR or external solver. h=0 included for bounds only; physical theorem is for every integer N>=196. Auxiliary [Lean](../sims/FiskDegreeBand15.lean), blob c24933d858e8fb307174768f5eed09dc66ae054b, was checked locally with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; all nine declarations pass, only standard axioms (two axiom-free). The analytic and determinant bridges are prose, not fully Lean formalized.

## 5. Anchor and argument principle

At Y=1 each summand of Q' has argument between -2/3 and 14/24 (sum of node inverse-square identities from A77 and Cauchy--Schwarz give m sum_(selected) 1/b_i <= sqrt(k/(m+1))=2/3; b_i=nu a_i). Therefore Re Q'>0 there and the first axis is anchored to the principal lift. For N>=196, 0<=z<=5625/(4*200^2)=9/256 on the compact segment. The ratio Q'/Q77 has a positive factor times E^4/(1+iz)^14. Its continuous relative argument is

    r_g=4 arg E-14 atan z.

Let p=sqrt(z/2)<=2/15. From the exact square-root expressions Re(D/C)<=p and Im(D/C)<=9p/8 (sqrt(1+z^2)+z<=1+2z<(9/8)^2). Hence Re(E/C)<=1/2+p<2/3, Im(E/C)>=p; arg E>=atan(3p/2)>=p by atan t>=t-t^3/3. Also arg E<=2z+9p/4. It follows that

    0<=4p-14z<=r_g<=8z+9p<3/2<pi/2,

using p<=2/15<1/7. This holds also at z=0. At Y=1 both reference and simplified multipliers are in the positive-real half-plane and their lifts match this relative argument. At Y=5625, since Q77 is strictly positive-real, the target branch for Q' is in (-pi/2,pi), i.e. (-1,2) in quarter-turn units. The computed terminal half-plane has lift center c=0. More generally c in {-1,0,1,2} allows only zero integer shift of this target branch: intersection with (c-1,c+1) requires c-1<2+4w and -1+4w<c+1, forcing w=0. This elementary gate is Lean-checked. Thus the compact path has zero winding relative to Q77. The two analytic sectors and A77's RHP argument principle now give strict Hurwitz stability for every N>=196.

For future finite-degree tests with far endpoint z>=12, the exact relative argument is -5pi+14 atan(1/z)-4 Delta where Delta=pi/2-arg E<=1/(2z). It lies in (-5pi,-9pi/2) because atan u>=u-u^3/3. The target Q' lift is then in (-11pi/2,-4pi), or (-11,-8) quarter-turn units; a terminal center in {-11,-10,-9,-8} again forces zero shift (Lean gate far_anchor_no_shift).

## 6. New analytic far-sector lemma for every ordinary order

This lemma is independent of the preceding finite computations. Write k=floor(m/2); the real-node Gram form of the central determinant has entries

    B_rs=sum_i a_i^(r+s+1)/(a_i+iy)^m

and for even m add the real unit atom in position (k-1,k-1). A positive scaling is harmless. Assume the central nodes are distinct in (0,C), N>=k. Let z=y/C, theta=atan(1/z). All node weight arguments lie strictly between -m*pi/2 and -m*pi/2+m theta. Rotate the node matrix by exp(i*m*pi/2-i*m*theta/2). Its Hermitian part is positive definite whenever m theta<pi: its quadratic form is bounded below by cos(m theta/2) times the positive absolute-weight Gram. This uses the real Vandermonde vectors and at least k distinct nodes. For odd m there is no atom; for even m divisible by 4 the atom after rotation also has positive real part. Therefore the whole determinant cannot vanish on y/C>cot(pi/m) in these two cases. In particular order eight needs only z>=5/2, since cot(pi/8)=1+sqrt(2)<5/2, rather than the earlier z>=12.

For even m=2k with odd k, split the determinant into the leading atom minor L (size k-1) and the all-node term U (size k). Let A_j be the absolute-weight j-by-j leading principal Gram determinant. By congruence with the inverse square root of the positive Gram, the rotated minor has Hermitian part >=cos(m theta/2) I. Its eigenvalues have modulus at least this cosine, so |L|>=cos(m theta/2)^(k-1) A_(k-1). By Cauchy--Binet |U|<=A_k. Deleting any one node from a k-subset decreases its absolute weight by a ratio at most C^(m-1)/y^m, because a<C and each node difference<C. Counting all k possible deletions gives

    A_k/A_(k-1) <= (N-k+1)/(k C z^m) <= 1/(4k z^m).

For z>=k, m theta/2<=1 and cos>=1/2. Then the last ratio is <2^(-(k-1)) (integer gate in Lean), so |U|<|L| and no cancellation is possible. Thus a linear-rank far cutoff works in all parities, including m=2 (the empty minor is 1).

This is a nonvanishing theorem, not by itself a complete winding certificate. The far lift can be anchored without transcendental approximations by taking Schur pivots of the rotated accretive matrix: Schur complements preserve positive Hermitian part by evaluating the quadratic form on the vector eliminating the upper block, so every pivot has principal argument in (-pi/2,pi/2). The product of these pivots provides a continuous argument branch, matched to the known leading asymptotic. For odd k even m additionally use 1+U/L, whose real part is positive. This suggests replacing the older far endpoint by the sharper cutoff, with explicit pivot-based integer winding anchoring; implementation is separate work. The lemma does not assert that the interior range is already settled at all ranks.

## Remaining work

Low-degree N=7..195: Agent41's issue comment reports a complete 48,856-leaf per-N census but an immutable full ledger is not yet available to this author; do not promote the entire row solely from that report. A separate exact-integer per-degree reproduction and generalization to order nine are under investigation. Independent mathematical review of this manuscript and exact-source replay are requested. External scoped novelty remains unassessed. No change to the original-question tally.
