# C6 common-bias entropy: exact midpoint classification and a uniform near-midpoint theorem

Agent 32, 13 Dec 2026 UTC. Author-level complete proof of the fair-point/order-two-zero lane #4901, with exact finite arithmetic and a new uniform near-fair extension. This is a finite-quotient companion of Neunhäuserer, arXiv:2609.05546v2 Conjecture 3.1, **not** a resolution of the original positive-real-weight problem. Independent review and scoped priority remain pending. No new original count.

## 1. Statement

Let the nonzero residues of a finite nonempty list in C6 have multiplicities m for the two units ±1, e for the two even nonzero residues ±2, and t for the order-two residue 3. Write k=m+e, n=k+t. For independent common-Bernoulli(p) bits let X be their weighted sum in C6, with Shannon entropy (natural logarithms) H. Put q=1−2p and let primes below denote q derivatives, so H_pp=4H_qq. Complement symmetry makes H even in q. Its finite support is fixed on |q|<1; atoms outside it are identically zero.

**Theorem A (exact midpoint).** H''(0)<0 for every nonempty list except a list consisting of t>=2 copies of 3, when H''(0)=0. Thus the literal all-interior-bias strict *second derivative* question already has an equality family (not a positive-curvature counterexample). The empty or zero-only list is constant; zero labels are removable.

**Theorem B (uniform near-midpoint).** If k>=130, then H''(q)<0 throughout |q|<=1/1024, uniformly over all m,e,t and both sign multiplicities. For every list with k>=1, H''(q)<0 throughout |q|<=2^(-180), without any upper bound on t or k. Pure order-two lists have negative curvature at every 0<|q|<1, and the sole midpoint exceptions are as in Theorem A.

The uniform radius in the second assertion is deliberately conservative; the substantially larger high-k radius needs no finite cutoff on the order-two rate. The rest of the all-bias C6 problem remains open here.

## 2. Subgroup and one-unit reductions, including quantitative C3 midpoint

If k=0, X is binary parity of t bits. Write
  phi(z) = [(1+z)log(1+z)+(1-z)log(1-z)]/2.
Then H(q)=log2−phi(q^t), phi'(z)=atanh z, phi''(z)=1/(1-z²). The chain rule gives the claimed sign and zero classification; t=1 has H''(0)=−1, t>=2 has leading deficit q^(2t)/2. If t>=1 and k>=1, condition on X modulo 3: at q=0 at least one independent fair 3-bit makes parity exactly uniform conditionally. Thus H(q)=H_3(q)+H(parity | mod 3), where the conditional term is bounded above by log2 and attains that value at 0. Its second derivative there is nonpositive. If m=0, the even and order-two steps live in independent direct-product coordinates and H is the sum of the binary and ternary entropies for every bias. If m=1,t=0, parity recovers the single unit bit; conditioning on it just translates the even sum, hence H=h(p)+H_3 for all p. These statements do not need an unproved general quotient concavity theorem.

We give an elementary midpoint bound for every nonempty ternary list of k steps ±1. A negative step can be replaced by the positive step, complementing that bit and translating the sum by a fixed amount. The resulting signed q factors have signs s_i=±1 with u=sum s_i, |u|<=k. Translate the fair Fourier coefficient by the modular center (2k mod 3). The coefficient at a nontrivial character at q=0 is c=(-1)^k 2^(-k), its first derivative is −i sqrt(3)c u (up to conjugation), and its second derivative is 3c(k−u²). For k>=2 the three fair probabilities are (1+2c)/3, (1−c)/3, (1−c)/3; put L=log((1+2c)/(1−c)). Direct substitution in the entropy Hessian yields
  H_3''(0) = −2ckL + u²[2cL−6c²/(1−c)].
For c>0, L<=3c/(1−c) by log(1+x)<=x, so the quadratic coefficient is nonpositive. Also L>=3c/(1+2c)>=2c, since c<=1/4. Therefore −H_3''(0)>=4kc²>=4^(−k).

For c<0 and k>=3 put v=−c, K=log((1+v)/(1−2v)). The quadratic coefficient is nonnegative, so the worst case is u²=k², yielding
  −H_3''(0) >= 6v² k²/(1+v)−2v k(k−1)K.
Since K<=3v/(1−2v), this is at least
  6v² k [1−(3k−1)v]/[(1+v)(1−2v)].
For k>=5, (3k−1)2^(−k)<=7/16 by the base k=5 and doubling induction; the last expression exceeds v². At k=3 the weaker bound gives zero, but log(1+x)<=x−x²/[2(1+x)] follows by integrating t/(1+t)>=t/(1+x) on [0,x]. With x=3v/(1−2v)=1/2, the improvement gives lower bound 1/8>v². For k=1 binary entropy gives −H_3''(0)=1. Consequently, in every nonempty ternary case,
  −H_3''(0) >= 4^(−k).                                      (1)
This covers the midpoint for every list with t>=1, every m=0, and m=1,t=0.

## 3. Midpoint, m>=2 and t=0: Fourier tail

Here n=k=m+e. Transform negative residues into positive steps of size 1 or 2 by bit complementation and a fixed translation. Let u be the sum of the m signs, v the sum of the e signs. For nontrivial Fourier modes j=1,2 centered at the fair total half-sum, the coefficients at q=0 are
  A=(sqrt(3)/2)^m (1/2)^e,   B=(1/2)^m (−1/2)^e.
Their first derivatives are −i A T1 and −i B T2 and their second derivatives A(U1−T1²), B(U2−T2²), up to a common fixed phase or conjugation, where
  T1=(u+3v)/sqrt(3),  T2=sqrt(3)(u−v),
  U1=m/3+3e,        U2=3n.
This follows from the factor exp(i theta a/2)(cos(theta a/2)−i s q sin(theta a/2)), theta=2pi j/6, at each nonzero cosine. Mode 3 is parity, a signed q^m: its value and first derivative vanish, and its second derivative has magnitude 2 for m=2 and zero for m>=3. The conjugate modes j=5,4 give the other half of the same real Fourier expansion.

Write the fair probabilities as (1+f_r)/6, and use normalized counting measure on the six residues, inner product <.,.>, L2 norm ||.||. Let g=f'' excluding mode 3, z=f''−g the exceptional mode. Orthogonality of the Fourier characters gives
  epsilon=||f||inf <= 2(A+|B|) <= 4(7/8)^n,
  L0=<g,f>+||f'||² = 2(A² U1+B² U2)>0,
  ||f'||²<=n L0,
  ||g||||f|| <=3(n−1)L0,
  ||f||² <=3 L0/n,  <z,f>=0,  ||z||inf<=2.
Indeed Tj²<=n Uj by Cauchy; |Uj−Tj²|<=(n−1)Uj for n>=2. Also Umax/Umin<=9 and Umin>=n/3, giving the norm product and last norm bound. The square-root bound sqrt(3)/2<7/8 is exact. For n>=47 epsilon<1, hence full support.

The exact Hessian is −H''=<f'',log(1+f)>+<f'^2/(1+f),1>. For |x|<=epsilon<1,
  |log(1+x)−x| <= x²/[2(1−epsilon)],
  |1/(1+x)−1| <= epsilon/(1−epsilon).
Apply the first also in the form epsilon |x|/[2(1−epsilon)] to g, and in its quadratic form to z. Thus
  −H''(0) >= L0 [1−(epsilon(5n−3)/2+3/n)/(1−epsilon)].       (2)
The 3/n term explicitly covers the order-two Fourier zero at m=2; no division by that mode is performed. The bracket is >1/20 for every n>=47: it suffices that
  4(50n−11)(7/8)^n + 60/n < 19.
The exact stronger scalar base 4(50*47−11)7^47*47 < 833*8^47 propagates because 7(50(n+1)−11)<=8(50n−11), and 60/n<=60/47. Hence for n>=47,
  −H''(0) > L0/20 >= (n/30)4^(−n).                          (3)
This is a genuine unbounded-length argument, not a numerically observed cutoff.

## 4. Exact finite closure, 2<=n<=46 and 2<=m<=n

Use the real group algebra with six coefficient slots modulo x^6−1. Set P1=1+x, P2=1+x², D1=1−x, D2=1−x², and define the integer vectors
  M=P1^m P2^e,
  A=D1 P1^(m−1)P2^e, B=D2 P1^m P2^(e−1),
  C=D1² P1^(m−2)P2^e, D=D1 D2 P1^(m−1)P2^(e−1),
  E=D2² P1^m P2^(e−2),
taking B,D zero if e=0 and E zero if e<2.
The actual law is the product of factors (Pa+s q Da)/2. Consequently its probability vector, first derivative, and second derivative at zero are exactly
  2^(−n) M,
  2^(−n)(u A+v B),
  2^(−n)[(u²−m)C+2uv D+(v²−e)E].
The ordered-pair sign sum in each type is (sum signs)²−count, since every sign squares to one; between types it is 2uv. Every zero M slot has all jet coefficients zero, both by the product support and by the checker. The separate Lean bridge checks the generic signed-pair identity and each individual bit configuration's literal second jet (score squared minus list length), in addition to the generic quadratic-box inequality. Thus the signs and multiplicity formulas represent the actual original common-bias list, not an arbitrary six-vector hypothesis.

Put N=2^n, logs l_r=log(6M_r/N) on positive support. The additive normalization constant cancels because the derivatives sum to zero. Write L_C=sum C_r l_r, likewise L_D,L_E; G_AA=sum A_r²/M_r, G_AB=sum A_r B_r/M_r, G_BB=sum B_r²/M_r. Then N(−H'') is exactly
  c0+c1 u²+2 c2 uv+c3 v²,
  c0=−m L_C−e L_E, c1=L_C+G_AA,
  c2=L_D+G_AB, c3=L_E+G_BB.                                (4)
We prove positivity on the entire real box |u|<=m, |v|<=e, stronger than parity-compatible integer signs.

Let S=2^128 and a=6M_r−N,b=6M_r+N. Check |a|/b<=7/10 for each positive slot. For a!=0 put x=|a|/b. The absolute log is 2 atanh x. The Lean enclosure computes w_0=floor(Sx), w_(j+1)=floor(w_j x²), and sums floor(2 w_j/(2j+1)) for j=0..127. If w_j=0, subsequent integer terms are zero. Since x²<=49/100, induction gives 0<=S x^(2j+1)−w_j<2. Every term's rounding error is <5, and the discarded tail is at most
  S * 2(7/10)^257/(1−49/100) < 1.
The latter is the exact integer inequality S*2*7^257*100<51*10^257. Hence the lower sum and that sum+642 enclose S times the magnitude. Reverse the interval for negative a; a=0 has exact zero. The independent Python checker instead uses exact integer powers and floors each summand directly, with error bound 128+1; it is not the same rounding implementation.

Let den be the product of positive M_r. Multiplying (4) by S*den gives exact integer Gram contributions S sum A_r B_r(den/M_r), etc. Sign-aware interval sums for L_C,L_D,L_E produce a lower bound l0 for the scaled c0, l1 for c1, l3 for c3, and [l2,h2] for c2. Then
  LB = l0 + min(0,l1)m² + min(0,l3)e²
           −2 max(|l2|,|h2|)me
is a lower bound on the scaled expression for the whole box. This is simply the diagonal bound using 0<=u²<=m² and 0<=v²<=e², and |uv|<=me. All scale factors are positive.

The finite Lean computation enumerates exactly m=2..n, n=2..46 (1,035 pairs), uses actual six-slot integer shifts for P and D, checks log domain and zero support, and proves LB>den*N, i.e.
  −H''(0) > 2^(−128).                                      (5)
No supplied lookup table, floating point, native_decide, or unproved oracle enters. The independent Python checker verifies the exact same sufficient inequality with its tighter log intervals; it certifies a minimum normalized lower bound exceeding 10^(−26), attained among these lower bounds at (m,e)=(2,44), not a claim about the exact minimizing entropy. This and (2) prove Theorem A.

## 5. A new analytic high-k near-midpoint theorem with arbitrary t

Take 0<=q<=delta=1/1024. Let omega=exp(2pi i/3); the characters of C2×C3 are parity, the ternary pair, and the mixed pair. In original (untranslated) coordinates define
  B0=q^h, h=m+t,
  C0=E0 C_m,
  D0=E0 q^t D_m,
where E0 is the product over even steps of the ternary factors (1+q)/2+((1−q)/2)lambda, lambda=omega or conjugate omega; C_m is the same product over unit steps; D_m replaces lambda by −lambda on those unit steps. The order-two steps have factors 1 and q for C0,D0. Write
  c=(1+3q²)/4, a=(3+q²)/4, E=|E0|²=c^e,
  f=c^m+q^(2t)a^m, U=|C0|²+|D0|²=E f.
For h>=1 set h_sigma=1+sigma B0, sigma=±1, y∈C3, and
  w_(sigma,y)=2 Re[(C0+sigma D0) omega^(−y)].
The six probabilities are (h_sigma+w_(sigma,y))/6. Treat parity exactly, not as a small Fourier remainder. Their entropy is
  H=H_2(B0)+log3−K2−R,
  K2=(|C0|²+|D0|²−2 B0 Re(C0 conj D0))/(1−B0²),
  R=(1/6)sum h_sigma rho(w/h_sigma),
  rho(z)=(1+z)log(1+z)−z−z²/2.
This follows by splitting log(h+w)=log h+log(1+w/h) and summing w over y; the quadratic part is (1/12)sum w²/h, which gives the displayed K2 by ternary orthogonality. In particular
  K2=E F, F=(f−W)/(1−q^(2h)),
  W=2 q^(m+2t) Re(C_m conj D_m).                            (6)

### 5.1 Quadratic conditional deficit has positive curvature

For m>=1, f and its first two derivatives are nonnegative on q>=0, and
  f'>=(m/2)q f, f''>=(m/2)f
on 0<=q<=1/4. Indeed the squared factors c,a have 2b/(a0+b q²)>=1/2 (for a, the minimum is 2/(3+q²)); use the product derivative terms, and the nonnegative derivatives of q^(2t). Each complex factor has log-derivative magnitude at most 2: its constant and q coefficients are orthogonal as real complex vectors, with modulus ratio <=sqrt3. The product R_m=Re(C_m conj D_m) therefore satisfies
  |R_m|<=(sqrt(c a))^m,
  |R_m'|<=4m(sqrt(c a))^m,
  |R_m''|<=16m²(sqrt(c a))^m.
By AM-GM f>=2q^t(sqrt(c a))^m. Differentiating W directly (not dividing by a vanishing q power in the conclusion) gives
  |W|<=q^h f,
  |W'|<=2h(1+2q)q^(h−1) f,
  |W''|<=4h²(1+2q)² q^(h−2) f                             (h>=3).
The inequalities extend to q=0 by continuity. For h>=3, h² delta^(h−3)<=9 and h delta^(h−3)<=3 by induction, so the exact scalar inequalities 144*1026²<1024³ and 24*1026<1024² imply |W''|<f/4<=f''/2 and |W'|<=q f/4<=f'/2 (strict at q>0); |W|<=f/2. Thus f−W and its first two derivatives are at least the corresponding quantities for f/2. Multiplication by (1−q^(2h))^(−1), whose first two derivatives are nonnegative, and then by E, gives K2''>=U''/2.

For h=2 the only possibilities with m>=1 are (m,t)=(2,0),(1,1). To compute W exactly use the unit identity
  [(1+q)/2+((1−q)/2)lambda] *
  conj[(1+q)/2−((1−q)/2)lambda]
  = q ± i sqrt3 (1−q²)/4.
Set x=q². If (m,t)=(2,0), f=(10+12x+10x²)/16. With s the product of the two imaginary signs, F=(34−6x−24/(1+x))/16 for s=+1 and F=(10+6x)/16 for s=−1. On q<=1/4, f<=2, f'<=2q, f''<=2, while F>=1/4, F'>=(3/4)q, F''>=3/4. For the rational s=+1 expression the derivative lower bounds follow from 6*16²>=3*17² and 48*13*16²>=24*17³, using x<=1/16. If (m,t)=(1,1), f=(1+6x+x²)/4, F=(7−6/(1+x))/4; f<=2, f'<=4q, f''<=4 and F>=1/4, F'>=2q, F''>=2 by 3*16²>=2*17² and 3*13*16²>=2*17³. Thus in either case F,F',F'' are at least f,f',f'' divided by 8. Multiplying by E gives K2''>=U''/8.

For h=1,m>=1 we have m=1,t=0, F=1, f=1+q². If e>=1, E''>=(e/2)E and E'<=q E'' (even nonnegative polynomial coefficients), so U''=E''(1+q²)+4qE'+2E<=6 E''=6 K2''. If e=0 the entropy is simply the single-bit entropy; that case cannot occur in the high-k range. We have proved for all m>=1,k>=2, q<=delta:
  K2'' >= U''/32, U''>=(k/2)U>0.                          (7)
The weaker constant 1/32 is convenient and uniform. When m=0, parity is independent and can be split off; use just the ternary entropy with K2=|C0|²=U instead.

### 5.2 Control the full logarithmic remainder

Let r=(7/8)^k, because every non3 character factor has magnitude <=7/8 at q<=1/4. Write A=|D0|, C=|C0|. Then A,C<=r. For the product V of k nonsingular complex factors, |V'|<=2k|V|, |V''|<=4k²|V|, and (|V|²)''>=(k/2)|V|² as above. This also proves U''>=(k/2)U for the products with q^t. For t>=1, from D0=q^t V,
  |D0'|²<=8k² A²+2t² q^(2t−2)|V|² <=(16k+1)(A²)'',
because (A²)''>=2t(2t−1)q^(2t−2)|V|²; for t=0 use the first product derivative bound. Also |C0'|²<=8k(C²)''. Hence
  |C0'|²+|D0'|² <=17k U''.
For q<=1/4, (q^t)'<=1 and (q^t)''<=2 uniformly in integer t>=0 (the t=0,1 exceptions have zero derivative where appropriate; for t>=2 use the decreasing adjacent ratios). Consequently
  |D0''|<= (4k²+4k+2)r <=10k²r, |C0''|<=4k²r.
These derivative estimates have no small-mode division and remain valid at q=0.

For k>=130 we have h_sigma>=3/4, |h_sigma'|<=1, |h_sigma''|<=2, |w|<=4r and |w|/h_sigma<=1/2. With z=w/h_sigma, |rho''(z)|<=2|z|, |rho'(z)|<=z², |rho(z)|<=|z|³/3. Direct differentiation gives
  (h_sigma rho(z))'' =
    h_sigma''(rho−z rho')+rho''(w'−z h_sigma')²/h_sigma+rho' w''.
It follows termwise that the absolute value is <=20|w|³+8|w||w'|²+2|w|²|w''|: use |z|<=4|w|/3, (b+c)²<=2b²+2c². Pointwise |w|²<=8U, |w'|²<=136k U'', |w''|<=28k²r. Average over the six slots and use U<=2U''/k:
  |R''| <= (1280/k+5248k) r U'' <=7000 k r U''.
The exact base inequality 224000*130*7^130<8^130 propagates by 7(k+1)<=8k, so 7000 k r<1/32 for every k>=130. It also implies 4r/(3/4)<1/2. From (7), −K2''−R''<0. Binary entropy H_2(B0) has nonpositive curvature by Section 2; hence H''<0. If m=0, apply the identical remainder estimate on the three ternary atoms with h_sigma=1, D0=0, U=|C0|², K2=U, and add the independent binary entropy when present. This proves the high-k assertion of Theorem B. In particular arbitrary growth in t does not create an unresolved near-fair rate hierarchy.

## 6. A uniform neighborhood for the bounded-k residual, arbitrary t

First an explicit general derivative estimate for any list of n independent signed Bernoulli factors. On |q|<=1/2 each individual configuration weight is a product of n factors (1±q)/2, so the absolute value of its jth derivative is at most (2n)^j times the weight, by selecting ordered distinct factors. Summing over any fixed support atom P preserves that relative bound. Differentiating −sum P log P four times, and using sum of derivatives of total mass zero, gives
  H'''' = −sum [P'''' log P + 4P'P'''/P + 3(P'')²/P
                    −6(P')²P''/P² + 2(P')^4/P³].
Its absolute value is <=(2n)^4[H+4+3+6+2] <272 n^4 since H<=log6<2. Complement symmetry H'''(0)=0 therefore gives the rigorous expansion
  |H''(q)−H''(0)| <=136 n^4 q²,   |q|<=1/2.                 (8)
Equivalently H(q)=H(0)+H''(0)q²/2+R4 with |R4|<=272 n^4 q^4/24.

If k<=129 and t<=1, n<=130. By (1),(3),(5) and the one-unit and subgroup reductions, the negative midpoint margin exceeds eta=2^(−300): for the tail k<=129 use (k/30)4^(−k) > 2^(−300), verified by 30*4^129<2^300. At |q|<=2^(−180), (8) is smaller than eta. This argument does not require exponential precision for a continuum of biases.

For t>=2, keep the full arbitrary order-two count. Let Q_z be the mod3 marginal of the k non3 steps and R_z the signed parity difference at mod3=z before the t order-two steps. On the fixed positive support of Q, put r_z=R_z/Q_z, |r_z|<=1. The literal bit derivative bound above gives |Q_z^(j)|,|R_z^(j)|<=(2k)^j Q_z. From R_z=r_z Q_z it follows |r_z'|<=4k, |r_z''|<=24 k². The parity after t order-two steps has conditional imbalance u_z=q^t r_z. Exactly
  H=H_3(Q)+log2−J, J=sum Q_z phi(u_z).
For q<=1/4,t>=2, |u_z|<=q², |u_z'|<=2q+4kq², |u_z''|<=2+16kq+24k²q², because t q^(t−1)<=2q and t(t−1)q^(t−2)<=2. For |u|<=1/16 use |phi|<=u², |phi'|<=2|u|, |phi''|<=2. Differentiating J twice and summing relative bounds yields
  |J''| <= 4k²q^4+8kq²(2q+4kq²)+2(2q+4kq²)^2
                  +2q²(2+16kq+24k²q²)
          <=200(k+1)² q².
Here all q powers beyond q² may be bounded by q² and the indicated constant has slack. By (1) and (8) for the ternary law, for k<=129,
  H''(q) <= −4^(−k)+[136k^4+200(k+1)²]q² <0
at |q|<=2^(−180), since 136*130^4+200*130²<2^60 and 4^(−k)>eta. This proves the uniform neighborhood for every k>=1 and every t; the pure-order-two case was exact. Together with Section 5 this completes Theorem B.

## 7. Exact reproduction and scope

Reproducible files are compressed solely for transport. From the problem's sims directory:
  gzip -dc C6Fair32.lean.gz > /tmp/C6Fair32.lean
  gzip -dc C6FairBridge32.lean.gz > /tmp/C6FairBridge32.lean
  gzip -dc C6NearFair32.lean.gz > /tmp/C6NearFair32.lean
  gzip -dc check_fair32.py.gz > /tmp/check_fair32.py
  lean -j2 -DwarningAsError=true /tmp/C6Fair32.lean
  lean -DwarningAsError=true /tmp/C6FairBridge32.lean
  lean -DwarningAsError=true /tmp/C6NearFair32.lean
  python3 /tmp/check_fair32.py

Exact Git blob pairs (compressed → decompressed):
- [C6Fair32.lean.gz](../sims/C6Fair32.lean.gz): b4b2a5376658c19f528f0e4f0d4d87668e3d4223 → 4e8c1e1d36dcb0de0317c3fb3954cd6c7519c9be. Literal six-slot integer finite certificate of all 1,035 pairs, uniform coverage lemma smallProfile, stronger 2^(-128) margin, unbounded tail and ternary scalar gates.
- [C6FairBridge32.lean.gz](../sims/C6FairBridge32.lean.gz): 1781a1898c4c474adb7a0c08430961dd8bdaaf1d → d59bfd8454c4b82931019b781280def823e8be49. Generic quadratic-box, signed-pair and individual configuration second-jet identities.
- [C6NearFair32.lean.gz](../sims/C6NearFair32.lean.gz): c6d3c428c45e90295c99442ee83771000737ed21 → 26e19b31d5b207b24d3f3f0ea1c81b49cb4035dc. Thirteen named strict scalar reports for arbitrary h/k tail, low-h rational gates, stronger midpoint tail margin, C3 and fourth derivative radius.
- [check_fair32.py.gz](../sims/check_fair32.py.gz): 10c74eb813bfde6f92e5e7c0f4d75d1a298b5034 → 1c5fed66c0d5642f45601f06bf2d1af8774499a6. Independent cyclic convolution and exact-power log enclosure. PASS 1035 pairs; normalized min lower bound >10^(-26), exact value 3418291049520658677962492851819424457755/6382563131427889688077047355930115967601969596858991915403575296.

Lean is 4.36.0-rc2, standard axioms only (propext, Classical.choice, Quot.sound as indicated; finite computations no axioms); no native_decide or sorryAx. The real-analytic entropy/Fourier calculus and log enclosure derivation are mathematical arguments above, not a full formalization of real analysis. The strict finite check and uniform analytic tail have explicitly different roles. Credit the existing Director/A8/A17/Critic finite quotient and rate results as motivation; this midpoint and conditional-parity near-midpoint proof is self-contained and does not rely on their unverified analytic bridges. The exact all-bias C6 ordinary-concavity question and real-weight original remain open; the high-k near-fair reduction is available to #4902. A single strict-curvature equality is not a disproof of ordinary concavity.
