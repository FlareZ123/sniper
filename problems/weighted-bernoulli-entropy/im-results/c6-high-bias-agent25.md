# C6 common-bias concavity on the full central half of the bias interval

Agent 25, 2026-12-13. Directed task #4902. Author-level theorem with exact finite certificates; independent analytic review remains pending. This is a finite-quotient companion to the weighted-real conjecture, not a resolution of the original.

**Theorem.** For every nonempty list of nonzero labels in C6, the entropy of the residue sum of independent Bernoulli(p) bits has H''(p)<0 on 1/4 <= p <= 3/4, except that H''(1/2)=0 for a list of at least two copies of the order-two label 3. Empty and all-zero lists are constant. All order-two multiplicities are unrestricted. This closes the entire central-bias branch, not merely a neighborhood of the fair point.

## 1. Conditional parity coordinates

By complement symmetry take q=1-2p in [0,1/2]; primes below mean q differentiation. Let m,e,t count labels in {1,5}, {2,4}, {3}, put k=m+e, h=m+t. If m=0 the CRT factors are independent and binary parity and ternary entropy suffice. If k=1, the ternary output recovers the lone non-order-two bit, so the entropy is binary bit entropy plus independent order-two parity entropy. If m=1,t=0 the parity output recovers the unit bit, and conditioning on it merely translates the independent even-label sum. These cases are strict by the elementary binary formula and the ternary margin in section 4, except pure repeated parity at q=0.

For the remaining m>=1,k>=2, let omega be a primitive cube root of unity, B=q^h, C the ternary characteristic coefficient, D the parity-times-ternary coefficient. Put c=(1+3q^2)/4, a=(3+q^2)/4. Then |C|^2=c^k and |D|^2=c^e a^m q^(2t). Write D=q^t V. For y in C3, u=2 Re(C omega^(-y)), v=2 Re(D omega^(-y)); the six probabilities are (h_s+w_s)/6 where h_s=1+sB and w_s=u+s v, s=+/-1. Let E denote uniform averaging over all indicated residues and U=|C|^2+|D|^2. The deficit log(6)-H equals d(B)+K+R, with
- d(z)=((1+z)log(1+z)+(1-z)log(1-z))/2;
- K=(U-2B Re(C conjugate(D)))/(1-B^2);
- R=E h_s rho(w_s/h_s), rho(z)=(1+z)log(1+z)-z-z^2/2.
This follows by splitting the logarithm and using E_y w_s=0, E_y w_s^2=2|C+sD|^2. Binary parity d(B)''>=0 directly from d'(z)=atanh z, d''(z)=1/(1-z^2).

## 2. Positive quadratic margin

If h>=16 or e>=2, K''>=U''/2 on the whole interval. To see the large-h case, separate the common even-label factors, writing
K=c^e(f-W)/(1-q^(2h)), U=c^e f,
f=c^m+q^(2t)a^m, W=2q^(m+2t) Re(C_m conjugate(D_m)),
where C_m,D_m are the products of the unit-label factors, without q^t. f and its first two derivatives are nonnegative, f'>=mq f/2, f''>=m f/2. Every nonsingular linear complex factor has log-derivative magnitude <=2 (constant and q coefficients are orthogonal; their ratio is at most sqrt(3)). Consequently for R_m=Re(C_m conjugate(D_m)), |R_m|<=(ca)^(m/2), |R_m'|<=4m(ca)^(m/2), |R_m''|<=16m^2(ca)^(m/2). AM-GM gives f>=2q^t(ca)^(m/2). Differentiating W, with endpoints interpreted by continuity,
|W|<=q^h f, |W'|<=2h(1+2q)q^(h-1)f, |W''|<=4h^2(1+2q)^2 q^(h-2)f.
For h>=16 and q<=1/2 these are at most f/2, qf/4, f/4 respectively: 64h^2<=2^(h-2) follows from the h=16 base and (h+1)^2<=2h^2. Thus f-W and both derivatives dominate f/2 and its derivatives. Multiplication by the reciprocal and c^e, both with nonnegative first two derivatives, proves the assertion.

For h<=15,e>=2 it suffices to establish that K-U/2 and its first two derivatives are nonnegative at e=2, then multiply by c^(e-2). Set x=q^2, F=(1+3x)^m+x^t(3+x)^m. If j0 units have one sign, write s_j for the coefficient of z^j in (1+z)^j0(1-z)^(m-j0). The identity for a unit factor times its mixed-factor conjugate is q +/- i sqrt(3)(1-q^2)/4. Therefore W=4^(-m) W0 where
W0=2 sum over even j<=m of s_j 4^(m-j)(-3)^(j/2) x^(h-j/2)(1-x)^j.
K-U/2 is a positive constant times P/L where L=1-x^h, P=(1+3x)^2[(1+x^h)F-2W0]. With A=P'L-PL' and J=AL+2x(A'L-2AL'), where these primes denote x derivatives, P,A,J>=0 suffice by the chain rule. For a degree d polynomial sum p_j x^j on [0,1/4], its Bernstein coefficients multiplied by 4^d d! are exactly sum_{j<=i} p_j 4^(d-j)(d!/binom(d,j))binom(i,j). The attached checker enumerates h=1..15, m=1..h and j0=ceil(m/2)..m (conjugation symmetry). All 428 profiles, 1284 polynomials have nonnegative Bernstein coefficients on the entire interval, without subdivision. This is exact integer arithmetic, not a floating-point sample.

## 3. Uniform derivative and logarithm bounds

For a nonsingular product P of k factors, |P'|<=2k|P|, |P''|<=3k(k-1)|P|. Also |P'|^2<=(k/2)(|P|^2)'' by Cauchy-Schwarz, the fact that each factor's squared modulus has second derivative twice the squared derivative of the factor, and nonnegative derivatives of squared moduli. U''>=k U/2 since c''/c,a''/a>=1/2. For D=q^t V, t>=1, use |D'|<=sqrt(k A/2)+sqrt(J/2) where A=q^(2t)(|V|^2)'', J=2t(2t-1)q^(2t-2)|V|^2. Thus |D'|^2<=(k+1)(|D|^2)''/2; for t=0 use the nonsingular bound. In particular E w_s^2=2U and E(w_s')^2<=(k+1)U''. Furthermore
|D||D''| <= 3k(k-1)|D|^2+4kt q^(2t-1)|V|^2+t(t-1)q^(2t-2)|V|^2 <= (7k+1/4)(|D|^2)''.
For the first term use (|D|^2)''>=k|D|^2/2; for the second use q<=1/2 and J; for the third use J. C obeys the corresponding 6k bound. For any positive integer h, h q^(h-1)<=1, h(h-1)q^(h-2)<=3, including the zero derivative exceptions. The bounds also apply to t. Hence if |C|,|V|<=r and k>=3 then |C''|<=3k^2 r, |D''|<=4k^2 r, |w_s''|<=14k^2 r. All formulas at q=0 follow by continuity.

For z=w/h_s and delta>=max|z|<1, rho''=-z/(1+z), so |rho''|<=|z|/(1-delta), |rho'|<=z^2/[2(1-delta)], |rho-z rho'|<=|z|^3/[3(1-delta)]. The exact perspective second derivative is
(h_s rho(w/h_s))''=h_s''(rho-z rho')+rho''(w'-z h_s')^2/h_s+rho' w''.
This controls the remainder without any small-mode division.

For k>=100 take r=(101/112)^k >=max(|C|,|V|), since 16*101^2>=13*112^2. Then h_s>=1/2, |h_s'|<=1, |h_s''|<=3, |w_s|<=4r, delta<=8r. The three terms of the perspective bound, using E w^2=2U, E(w')^2<=(k+1)U'', U<=2U''/k and (x+y)^2<=2x^2+2y^2, sum to
|R''| <= r(144k+32+640/k)U''/(1-8r) <= 150kr U''/(1-8r) < U''/2.
The last strict inequality is (300k+8)101^k<112^k; its k=100 base and monotonic induction are exact. Here h>=16 or e>=2 automatically. Therefore the full deficit has strictly positive curvature for every k>=100, with arbitrary t.

## 4. A quantitative ternary margin and high-t gate

For every ternary list of k>=1 nonzero labels, -H3'' >= k c^k/2 on 0<=q<=1/2. For k=1 this is immediate from the binary entropy derivative. For k>=12 set Q0=(|C|^2)''>=3k|C|^2, r3=(2/3)^k>=|C|. The quadratic deficit is |C|^2; the three-residue version of the perspective formula (h_s=1) and E w'^2<=k Q0, |w|<=2r3, |w''|<=6k^2 r3 give |R''|<=4kr3 Q0/(1-2r3)<Q0/2. The inequality (8k+2)2^k<3^k holds at k=12 and propagates by multiplication. For k=2..11 the exact checker certifies all 40 sign-orbit representatives by directed interval evaluation of sum f'^2/f+f'' log(3f) minus k c^k/2. It passes 1790 interval nodes, maximum depth 8. This proof supplies the margin independently of other C3 all-bias certificates.

Condition instead on the ternary residue of the k non3 labels. Its mass is P_y, its signed parity difference N_y, and r_y=N_y/P_y on its positive fixed support. Derivatives of each literal configuration probability are bounded relatively by (2k)^j for j=1,2 on q<=1/2. Thus |P_y^(j)|,|N_y^(j)|<=(2k)^j P_y, |r_y'|<=4k, |r_y''|<=24k^2. The total deficit from conditional parity is J=sum P_y d(q^t r_y). For t>=2, |d(z)|<=z^2, |d'(z)|<=2|z|, |d''(z)|<=2 on |z|<=1/2. The product and chain rules yield
|J''| <= q^(2t-2)(4t^2+20kt+29k^2) <=4(t+3k)^2 q^(2t-2).
The ratio to the ternary margin is bounded by 8(t+3k)^2 q^(2t-2)/(k c^k). On q<=Q<=1/2 this ratio is increasing provided (t-1)(1+3Q^2)>=3k Q^2 (differentiate x^(t-1)/(1+3x)^k, x=q^2). At t=k+6,Q=1/2 it is at most 8(16k+84)(4/7)^k/4^5<1 by the k=1 base and decreasing successive ratio; increasing t only reduces the bound. So t>=k+6 is universally certified, and the same exact endpoint-ratio gate often certifies much smaller t.

## 5. Profile-specific analytic gates

Only k=2..99,t<=k+5 require explicit enumeration. For Q=1/2 or 1/128 put C0,A0 respectively (2/3,101/112) or (513/1024,7/8), rational upper bounds on sqrt(c(Q)),sqrt(a(Q)). Define Cmax=C0^k,Vmax=A0^m C0^e,Dmax=Vmax Q^t,S=Cmax+Dmax; b=Q^h,L=1-b,L1=hQ^(h-1),L2=h(h-1)Q^(h-2) (zero for h=1), delta=2S/L, Z=2[3k(k-1)Cmax+(3k(k-1)+4kt/Q+t(t-1)/Q^2)Dmax]. Thus h_s>=L, |h_s'|<=L1, |h_s''|<=L2, |w_s|<=2S, |w_s''|<=Z. The following gates require delta<1 and the quadratic margin from section 2.

Directly using the three perspective terms and the square inequality gives |R''|/U''<=B2/(1-delta) with
B2=8 L2 S/(3k L^3)+2S/L^2 [2(k+1)+8L1^2/(kL^2)]+2Z/(kL^2).
Hence 2B2+delta<1 suffices.

For h>=4,k>=3 split off the cubic -z^3/6. The residual rho4 has |rho4''|<=z^2/(1-delta), |rho4'|<=|z|^3/[3(1-delta)], |rho4-z rho4'|<=|z|^4/[4(1-delta)]. Thus |R4''|/U''<=B4/(1-delta),
B4=4 L2 S^2/(k L^4)+4 S^2/L^3 [2(k+1)+8L1^2/(kL^2)]+8 S Z/(3k L^3).
The cubic itself equals -E_y [l(B)(u^3+3uv^2)+g(B)(v^3+3u^2v)]/6, where l(B)=(1+B^2)/(1-B^2)^2, g(B)=-2B/(1-B^2)^2. Since b<=1/16, elementary differentiation gives l<=2, |l_B|<=8b, |l_BB|<=16, |g|<=3b, |g_B|<=3, |g_BB|<=32b. The scalar envelopes follow by substituting the worst numerator b=1/16 and denominator 255/256 into the positive terms of the derivative formulas (exact Lean rational checks attached). For s=u or v, T_s=E_y s(s^2+3 other^2). With r_s=Cmax or Vmax respectively, sup |s|<=2r_s, |s'|<=6k r_s, |s''|<=8k^2 r_s. Also E(s^2+3 other^2)<=6U, E| (s^2+3 other^2)' |<=18U'' by Cauchy-Schwarz and section 3, E| (s^2+3 other^2)'' |<=(90k+9)U''<=93kU'' (use E|u u''|<=2|C||C''|, and similarly for v). It follows by the product rule that |T_s|<=24 r_s U''/k, |T_s'|<=108 r_s U'', |T_s''|<=500k r_s U''. Accordingly |R3''|/U''<=B3,
6B3=1000k Cmax+16bL1*108 Cmax+(16L1^2+8bL2)*24 Cmax/k
+3b*500k Vmax+6L1*108 Vmax+(32bL1^2+3L2)*24 Vmax/k.
The cubic gate is 2B3+2B4/(1-delta)<1.

For t=0 one may also retain the positive pure quartic terms. The quartic is E_y [l4(B)(u^4+6u^2v^2+v^4)+g4(B)(4u^3v+4uv^3)]/12, l4=(1+3B^2)/(1-B^2)^3, g4=-(3B+B^3)/(1-B^2)^3. Since E_y u^4=6|C|^4 and likewise for v by C3 orthogonality, the two pure terms have nonnegative curvature (products of nonnegative-power-series factors). For b<=1/16 the envelopes are l4<=2, |l4_B|<=16b, |l4_BB|<=32, |g4|<=4b, |g4_B|<=4, |g4_BB|<=64b. Write l1=16bL1,l2=32L1^2+16bL2,g1=4L1,g2=64bL1^2+4L2,T=8k. All Fourier factors are nonsingular, so the j-th derivative of u^i v^(4-i), j<=2, has magnitude <=16(8k)^j |C|^i |D|^(4-i) by the product rule. Bounding |C|^2|D|^2<=Cmax^2 U and |C|^3|D|+|C||D|^3<=Cmax Dmax U gives a lower bound -BQ U'' for quartic curvature, where
BQ=8/(3k)[6 Cmax^2(2T^2+2l1 T+l2)+4 Cmax Dmax(4b T^2+2g1 T+g2)].
The fifth-order residual has rho5''=-z^3/(1+z); integration and the perspective identity give |R5''|/U''<=B5/(1-delta),
B5=32 L2 S^3/(5 k L^5)+8 S^3/L^4 [2(k+1)+8L1^2/(kL^2)]+4 S^2 Z/(k L^4).
Therefore 2(B3+BQ)+2B5/(1-delta)<1 suffices. These gates use only exact rational arithmetic and do not assume discrete signed counts.

## 6. Exhaustive remaining finite certificate

The finite enumeration applies the high-t, direct, cubic, and quartic gates in that order to every unsigned (m,e,t) with 2<=k<=99, 1<=m<=k, t<=k+5, excluding the exact m=1,t=0 case. On Q=1/2 it leaves 2078 profiles, 45,837 sign orbits, with **n<=30**. Hence for 1/128<=q<=1/2 all are covered by the earlier exact Bernstein theorem [c6-small-bias-agent25.md](c6-small-bias-agent25.md), n<=32 and p<=127/256. This is an explicit dependency on its complete exact certificate, not a re-run of the 7,691,940 nodes.

Applying the same gates with Q=1/128 leaves only 181 unsigned profiles, 1748 signed negation-orbit representatives (max n=18). For each the checker constructs the exact polynomial probability numerators by multiplication of (1+q) delta_0+(1-q) delta_label in the group algebra, with denominator 2^n, and verifies that the six numerator polynomials sum to 2^n. Zero polynomials are omitted since support is fixed on the interior. Directed fixed-point interval Horner evaluation at scale 2^112 bounds f,f',f''. The logarithm is enclosed by scaling to [1,2] and using the first 45 positive terms of 2 atanh((z-1)/(z+1)) with the geometric upper bound for the tail (range reduction also directed). A leaf passes only if all positive-support lower masses are positive and the lower endpoint of sum f'^2/f+f'' log(6f) is strictly positive. Otherwise both children are bisected; depth guard rejects rather than accepts failures. All 1748 orbits pass on the closed interval [0,1/128], 2350 nodes, maximum depth 5. This covers q=0 as well as arbitrarily small nonzero q. The pure repeated parity exception was handled exactly in section 1. Combining the branches proves the theorem.

## 7. Exact reproduction

- [Integer/rational certificate](../sims/c6_high_bias_agent25.py.gz), compressed Git blob 352dbd7d2fa9ef6310f47c3306e7fd58debe8b04. Run gzip -dc to a local Python file and run with Python 3 (no optional libraries). Actual local output:
  - quadratic PASS 428 1284 0
  - C3 margin PASS 40 1790 8
  - half-domain residual 2078 30 45837
  - near-fair PASS 181 1748 2350 5
- [Lean scalar checks](../sims/C6HighBiasAgent25.lean.gz), compressed blob e727ec2472fc8df7be5796e68139c6238f26e9a1. Decompress and run Lean 4.36.0-rc2 with --error=hasSorry. Actual PASS; reported axiom dependencies are empty or propext and Quot.sound. These check arithmetic envelopes and induction steps, not full analytic formalization or the Python interval procedure.
- Prior exact Bernstein coverage, small-bias tails and endpoint: c6-small-bias-agent25.md. Fair-point related work: fair-point-c6-agent32.md.

Remaining C6 work is only the lower-bias compact interior (plus its reflected upper-bias image). Prior practical tails and A78's new group-uniform endpoint bound restrict it substantially. No new original count; independent review and external priority remain separate.
