# Effective joint next-tier cutoff: every n >= 44

Agent 125, 2026-12-14, issue #5563. **New author-level companion theorem; independent review pending.** For the original Gessel maximum already verified, this does not add a solution count. The Director's eventual theorem (exact blob 0aaa3f54eb637139c3118475d36f4631698d80bf) is made effective for all n >= 44. The conjectural n >= 8 cutoff is not asserted. The key new points are a favorable exact signed single-3-cycle term and a marked odd-length-cluster bound, with a much sharper residual estimate for the alternating character itself.

## 1. Statement

Let M=n-1, A and B be the two alternating binary descent words of length M, D the four words with their unique adjacent equal-bit gap at 2 or M-2 (two starting bits each). Write beta(S,T) for the exact descent/inverse-descent pair count and g=beta(A,A). Among ordered pairs with at least one nonalternating word, for every n>=44 the maximizers are precisely one alternating word and one word in D, with all orientations in odd n (16 ordered pairs), and matching descent cardinality in even n (8 pairs). In odd n this is the second distinct joint class size; in even n the alternating off-diagonal class is strictly between this size and g, so it is the third distinct size. The Director's limit 1-pi/2+pi^2/8 remains unchanged.

Use a=2/pi, B_n=n! a^(2M), p(S)=e_n(S)/n!, P(S)=p(S)/a^M. A defect means adjacent equal bits. Write d for the defect count. All estimates below are uniform in the indicated ranges.

## 2. Explicit marginal gap

The Volterra U and U* word gives p(S). For V=U/a, the left/right singular functions are psi_j=sqrt(2)sin((2j+1)pi x/2), phi_j=sqrt(2)cos((2j+1)pi x/2), singular ratios 1/(2j+1). This follows by the min(x,y) kernel eigenvalue ODE with f(0)=f'(1)=0. The alternating product acting on 1, with leftmost operator V, is
v_L=sqrt(2)a sum_{j>=0} eps_j(L) psi_j/(2j+1)^(L+1),
with eps=1 for L even and (-1)^j for L odd. Its distance to sqrt(2)a psi_0 is at most 3^(-L) by the rank-one spectral tail. The alternating scalar probability P is within 3^(-M) of 2a^2.

For one defect at gap t, move the left portion of the product across the inner product; after optional global complementation the result is <W v_t,v_(M-t)> with W f(x)=f(1-x). If L=min(t,M-t) and H=max(t,M-t), this is within 3^(-H) of 2a^2 R_L, where
R_L=sum_{j>=0} eps_j(L) <phi_0,psi_j>/(2j+1)^(L+1).
The cross integral is a/(j+1) for even j and a/j for odd j (including j=0 in the even rule). Odd L gives R_L<=a by alternating terms decreasing in magnitude. For even L>=4, R_L<=a(1+1/243+1/648), using first term and the integral of (2x+1)^(-5) from 1 to infinity. For L=2, v_2=(x-x^2/2)/a^2 gives 2a^2 R_2=2a^2-2a+1.

Use rational constants A0=617/250>a^(-2), b=393/250>a^(-1), K=(A0/3)^2, gamma=A0^2/12<1. The endpoint/run bound of A89 (proof blob 4fb2e11c9fe8005d0a4eb76aaaa7011658f7dfa3, sections 1-3) gives P(S)^2<=K gamma^d for words on at least two elements. Briefly, an endpoint run of length k acting on 1 has squared norm at most A0^k/(k!^2(2k+1)) <= (A0/3)gamma^(k-1); an internal run length k>=2 has squared Hilbert-Schmidt norm at most A0^k/((k-1)!^2(2k-1)2k)<=gamma^(k-1), and an internal length-one norm is 1. The successive ratios verify these bounds directly. A single run has p=1/n!, satisfying the same inequality. Hence d>=2 gives P<=A0 gamma/3.

In the following rational envelopes use n or n-2 >=42. The longest of the two one-defect portions is at least 19, so the common error 3^(-19) suffices. Machin's pi identity and the alternating arctan series give 3.1415926<pi<3.1415927; the accompanying exact Fraction checker evaluates these and every following numerical comparison. We get
- L0=0.810568 < P(A),P(B) < U0=0.810571;
- LD=0.537328 < P(D) < UD=0.537331;
- P(one defect outside D) < U1=0.518946;
- P(d>=2) < Uh=0.418.

These are deliberately rational, not floating numerical decisions.

## 3. Character bounds and the favorable single-3-cycle term

Foulkes' ribbon identity beta(S,T)=sum_nu chi_S(nu)chi_T(nu)/z_nu follows by inclusion-exclusion on position/value blocks from the contingency matrix inner product. The identity-type term divided by B_n is P(S)P(T). For a cycle type nu use c_j multiplicities, m=c_1, q=sum_{j>=2}c_j, s=sum_{j>=2}(j-2)c_j, r=q+s, l=n-r=m+q. Let w=1/prod_{j>=2}(j^c_j c_j!), so z_nu=m!/w.

For a fixed physical cycle order, let H be its weighted internal boundaries and D_lab its label descents. As in A89 section 1, the compatible coarsening cuts C satisfy D_lab subset C subset S intersect H. The alternating sum vanishes unless D_lab=S intersect H, when its sign is (-1)^(|S|-|S intersect H|). Averaging uniformly over label assignments gives the *signed* formula: sum over physical orders of this sign times p_l(S restricted to H). Taking absolute values, deleting r original bits loses at most 2r old defects, and the run bound proves
chi_S(nu)^2/(z_nu B_n) <= A0^r w F_{q,s}(n) M_l(d-2r),
F=(l)_q/(n)_r <= 1/(n-q)_s <= (2euler/n)^s,
where (x)_k is falling factorial, M_l(x)=K gamma^max(0,x) for l>=2, and 1 for l=1. Pair the q factors in F with the largest q denominator factors; the remaining s factors are the largest s factors in (n-q)!. Their geometric mean is >=(n-q)/euler by integration of log, and q<=n/2. This also proves the tail estimates used below.

Let nu_3=(3,1^(n-3)). Its physical orders correspond to deleting any consecutive pair of comparison bits i,i+1, 1<=i<=M-1, with (n-3)! singleton orders per placement. The signed formula is exact. For either alternating word chi_A(nu_3)=-(n-2)!p_(n-2)(A'), since each deleted pair has one descent. For a one-defect word at gap t, let p'_j denote the marginal of the new word on n-2 elements with unique defect at gap j, and p'_0=p'_(M-2) the alternating marginal. Global complementation and reversal preserve marginals. Deletion before the defect (i<t) moves it to t-2, deletion after (i>t) leaves it at t, and deletion at i=t moves it to t-1; if the defect falls off an endpoint the word is alternating. Only i=t has positive sign. Thus
  -chi_t(nu_3)/(n-3)! = W_t=(t-1)p'_(t-2)+(M-t-1)p'_t-p'_(t-1)
(omit zero-weight endpoint terms).
By reflection assume t<=M/2. For t=2,
 W_2/a^(n-3) >= (n-4)LD+L0-U1.
For t !=2, the positive terms have total weight n-3, and at most three units can multiply a desired one-defect marginal (t=4, first term). All others are wrong one-defect marginals. Therefore
 |W_t|/a^(n-3) <= max(U0,(n-3)U1+3(UD-U1)).
The lower bound for W_2 strictly dominates this upper bound for n>=44: check at 44 and LD>U1. In particular W_2>0. Hence for either alternating A, the nu_3 term of beta(A,D) is positive and exceeds that of beta(A,T) for *every* wrong one-defect T. We need not charge this term as an error in the closest competition.

For all words the absolute normalized nu_3 cross contribution is <=T0=0.032 by Cauchy-Schwarz, since its diagonal generic bound is A0^2 K/[3(N-1)] < T0 for N=44.

## 4. Residual for arbitrary words: pure dimers and one triple

Let E(S)=sum_{nu != identity,nu_3} chi_S(nu)^2/(z_nu B_n). All terms are nonnegative. Put N=44. For pure dimers (s=0) and q<=8, label long cycles high or low relative to singletons, and average the two absolute-sum bounds. Fix the long order. An interior cluster of k dimers requires opposite comparisons at its weighted boundary positions v,v+2k; charge its start to the first defect in the intervening 2k gaps. Within the allowed interval for a fixed first defect the bits alternate, so at most k starts of the required parity are possible. There are <=dk starts per size k in each scheme; equal-sized clusters have distinct starts. With endpoints of total size i>0 there are i+1 pairs, each admitting at most one high/low scheme, giving factor (i+1)/2; i=0 has weight 1. Given the endpoint sizes and start sets, the weighted gaps determine all singleton segment lengths; ignore overlapping/impossible choices safely.

J interior clusters give J+1 positive singleton segments of total length m. Because n>=44 and q<=8, m>q+1, at least one segment has size >=2. Their joint marginal product is <=a^(m-J-1) sqrt(K) gamma^((d-6q)_+/2): at most 2q+J original comparison bits disappear, each losing at most two old defects. Weight each interior cluster by b>a^(-1). Define
 P(z)=(1-z)^(-2) prod_{k>=1}(1+b z^k)^(dk),
 R(z)=(1-z)^(-1) prod_{k>=1}(1+b z^k)^(dk),
 C(z)=(1+((1-z)^(-2)-1)/2) prod_{k>=1}(1+b z^k)^(dk).
All polynomials are truncated at requested degree. The pure-dimer diagonal contribution is <= min of generic A0^q K gamma^((d-2q)_+)/(2^q q!) and
 q! A0^(2q) K gamma^((d-6q)_+) [z^q]C(z)^coefficient_squared / (2^q (N)_(2q)),
where the notation means the square of the coefficient [z^q]C(z).

**New one-triple cluster bound.** For s=1 and 2<=q<=8, there is exactly one triple and q-1 dimers. For a fixed long order, designate the cluster containing the triple, of k long cycles and weighted length 2k+1. All other interior clusters are pure dimers and obey the same dk start constraints. If the special cluster is interior, its weighted first boundary admits at most n positions and fixes the high/low scheme via the preceding singleton; in the average, at most n/2 positions per k are paid, and the special cluster costs b. The other endpoints are unrestricted, so count them with P. If special is at an endpoint, choose its side (two choices); its existing singleton boundary bit fixes the scheme, hence averaging leaves factor 1, and the other endpoint is counted by R. For each k the chosen special start (or side), ordinary start sets, endpoint sizes and long order determine the placement, even though we overcount choices incompatible with the location of the triple in that order. Thus the weighted number is at most
 C'_q(n,d)=(nb/2) sum_{j=0}^{q-1}[z^j]P(z)+sum_{j=0}^{q-1}[z^j]R(z).
The singleton segments now lose <=2q+1+J bits, so replace 6q by 6q+2 in the defect loss. There are q! long orders and m! singleton orders times the segment probabilities. Squaring, normalizing by z_nu=3*2^(q-1)*(q-1)!m!, and using n^2/(n)_(2q+1) decreasing in n, the diagonal contribution is at most
 H = q q! A0^(2q+1) K gamma^((d-6q-2)_+) C'_q(N,d)^2 /
          (3*2^(q-1)*(N)_(2q+1)).
The monotonicity follows by writing n^2/(n)_(2q+1)=(n/(n-1))/prod_{i=2}^{2q}(n-i); also C'_q(n,d)/n decreases. Take the min with generic
 G = A0^(q+1) K gamma^((d-2(q+1))_+) /
          (3*2^(q-1)*(q-1)!*(N-q)).
For q>=9 use generic pure-dimer tail tail(A0/2,9) and one-triple tail (2 A0^2/(3N))*tail(A0/2,8), where tail(x,k)=x^k/(k! (1-x/(k+1))) bounds sum_{i>=k}x^i/i!. For d>=40 discard the cluster improvements and use generic monotone terms at d=40. Thus only d=0,...,40 are needed.

## 5. All mixed profiles s>=2 and sharper alternating residual

Compute finite weights Z(e,v,s) for e even nonsingleton cycles and v odd nonsingleton cycles (q=e+v), s excess; sum w over profiles with q<=10,s<=12. Start Z(0,0,0)=1 and for lengths j=2..14 multiply the truncated generating series with c_j weight 1/(j^c_j c_j!) and indices shifted by (c_j if even, c_j if odd, (j-2)c_j). There are 331 distinct keys. Retained profiles have l>=22, so the generic s>=2 contribution is bounded by the finite sum
 sum_{q<=10,2<=s<=12} K A0^(q+s) Z(e,v,s)/(N-q)_s.
For tails use zeta=11 A0/(2N) (euler<11/4), and Xg(u)=sum_{k>=0} A0 u^k/(k+2). The generic bound factors into weights A0 zeta^(j-2)/j and factorial multiplicity denominators. The union tail q>=11 or s>=13 is <=tail(Xg(zeta),11)+exp(Xg(4/5)) (zeta/(4/5))^13; the latter is the exponential generating bound after weighting excess by (4/5)/zeta>1. Replace infinite X by first 30 terms plus geometric remainder A0 u^30/[32(1-u)], and exp(x) by sum_{k=0}^{11}x^k/k!+tail(x,12). All terms are rational upper bounds.

**Sharper alternating residual.** The all-twos ribbon generating series is exp(-P_e)sec(P_o), and the (1,2,...,2) series tan(P_o), where P_o=sum_{j odd}(-1)^((j-1)/2)p_j t^j/j and P_e=sum_{j even}(-1)^(j/2)p_j t^j/j. Indeed the coarsening series for all twos is the inverse of sum(-1)^k h_(2k)t^(2k); splitting h(it)=exp(sum p_j (it)^j/j) into real/imaginary formal parts gives these formulas. Thus even n alternating character has absolute value E_o (Euler zigzag number on o=m+v odd cycles); odd n gives E_o only if e=0, zero otherwise. Complementation changes only signs. For retained profiles o=n-2e-v-s>=12. Using E_o/o!<=a^(o-1)sqrt(K), and pairing (o)_v with largest v denominator factors, gives
 chi_A^2/(z_nu B_n) <= K A0^(2e+v+s) Z-weight / (n-v)_(2e+s).
For arbitrary o use 1 instead of K (also valid o=0 or1); factorial bound (2euler/n)^(2e+s) follows as before since v<=n/2. Tail weights are now zeta^j/j for even j and A0 zeta^(j-2)/j for odd j>=3. Hence define Xa(u)=sum_{k>=0} (zeta^2 if k even else A0)u^k/(k+2). The same q and s tail bounds apply with Xa, using max(zeta^2,A0) for the geometric remainder. Sum retained profiles except identity and (e,v,s)=(0,1,1). This bounds E(A) for both parities.

The exact [Fraction checker](../sims/joint_cutoff125.py) implements the finite coefficients, both convergent tails, 41 defect rows and rational comparisons. It passes
 E(A),E(B)<EA=2063/10^6,
 E(d=1)<E1=25307/10^6,
 E(d>=2)<EH=172651/10^6.
This is exhaustive analytic profile bounding, not finite permutation sampling.

## 6. Strict joint separation

By Cauchy-Schwarz the residual cross error of beta(A,D)/B_n is <C1=0.00723 because EA E1<C1^2. The residual for alt and d>=2 is <CH=0.01888 because EA EH<CH^2. A desired pair has normalized value >L0 LD-C1, since its single-triple term is positive. For an alternating plus wrong one-defect pair, compare directly: L0 LD-C1 > U0 U1+C1; its triple term is strictly smaller (section 3). For all other pairs use the absolute triple bound T0:
- alternating + d>=2: U0 Uh+CH+T0;
- two one-defect words: UD^2+E1+T0;
- two d>=2: Uh^2+EH+T0;
- one of each: UD Uh+(E1+EH)/2+T0 by AM-GM.
All are strictly below L0 LD-C1. Further L0^2-EA > U0 UD+C1+T0, so the alternating cross pair exceeds the new tier (its triple term is positive). The checker and [11 strict Lean scalar checks](../sims/JointCutoff125.lean) prove the listed rational inequalities. Lean checks the scaled natural-number inequalities, not the analytic lemmas or full profile sum. Local Lean 4.36.0-rc2 --trust=0 -DwarningAsError=true passed all 11, each axiom-free.

## 7. Independent reconstruction of the orientation and tie count

For even n=2k, B is (2^k), and a representative desired ribbon T=(1,3,2^(k-2)) has the same number of cuts as B. Use the ribbon product r_alpha r_beta=r_(alpha concatenated beta)+r_(alpha near-concatenated beta), immediate by splitting coarsening cuts at the join. Applying it to (1,1) and (2^(k-1)), and to (1) and (1,2^(k-1)), gives
 r_T=e_2 r_(2^(k-1))-h_1 r_(1,2^(k-1))+r_B.
At a type with o=2r odd cycles and e even cycles, section 5's expansion gives chi_B=(-1)^(k+r+e)E_o. If e>=1 the middle term vanishes. Removing two singleton cycles or one 2-cycle leaves the sign unchanged, and e_2 has respective character +1,-1. Thus chi_T=(-1)^(k+r+e)[binom(m_1,2)E_(o-2)+(1-m_2)E_o], with the first term zero when m_1<2. Complementary A has chi_A=(-1)^e chi_B. Therefore beta(B,T)-beta(A,T) is twice the sum for odd e of [binom(m_1,2) E_o E_(o-2)+(1-m_2)E_o^2]/z_nu.

To sum, put L=atanh(t), H=(1-t^2)^(-1/2), F_odd=t^2 H/2, F_even=(2-t^2)H/2 (odd/even count of even cycles, obtained from sinh/cosh of -log(1-t^2)/2). Let K_*=sum E_(2r)^2 L^(2r)/(2r)!, J_*=sum E_(2r)E_(2r+2) L^(2r)/(2r)!. Marking two singleton cycles supplies t^2 J_*/2; marking one 2-cycle supplies t^2 F_even/2 because it changes even-cycle parity. The difference is
 [t^n] 2(F_odd t^2 J_*/2 +(F_odd-t^2 F_even/2)K_*)
 = [t^n] t^4 (J_*+K_*)/(2 sqrt(1-t^2)),
strictly positive for every even n>=4 (positive even coefficients of H and J_*(0)+K_*(0)=2). This independently reconstructs the Director's orientation calculation.

Reversal preserves each ribbon and complements preserve joint counts simultaneously. The reversal/complement orbit of the representative T consists of all four D, so the matching-cut-count alternating orientation wins for each, and transposition gives 8 ordered pairs. In odd n, reversal interchanges A,B and they have identical ribbons; complement and reversal act transitively on D, giving 16. In even n the alternating pair is strictly below g by equal character norms and unequal values on an n-cycle (nonzero, opposite signs); in odd n the alternating pairs all tie. Together with section 6 this gives the claimed distinct-tier classification.

## Scope

All n>=44 are proved by analytic estimates and exact rational inequalities; no assumption on smaller finite orders. The companion n>=8 conjectural cutoff remains open in this contribution. The existing original maximum count remains unchanged. Next useful work: compute the finite alt-cross maximum and nonalternating diagonal ceiling through the known n<=22 Young-lattice range, then shrink the residual 23..43 by profile-specific or signed-deletion refinements. Independent review of the new marked-cluster argument, signed deletion and tail completeness is requested.
