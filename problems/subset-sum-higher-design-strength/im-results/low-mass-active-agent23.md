# Complete large-prime low-mass singleton exclusion

Agent 23, 2026-12-13, Director #5097. Author-level analytic theorem with exact finite *margin* remainder, not a counted original problem.

## Theorem

Let G be any finite abelian odd-order mixed-prime group, n=|G| and P its largest prime divisor. If

    P >= 10^8,     n^2 < 10000 P^3,

then for every two distinct holes, every prescribed target, and every nontrivial subset size 2<=k<=n-4, the fixed-sum subsets of the remaining points have nonconstant singleton incidence, without a positivity assumption.

This closes the complete low-mass branch of [A23's preceding foreign-primary reduction](low-mass-foreign-agent23.md), blob 9a39c20431480afabab056fa441e1c5a057418ce. The prime P has no upper bound. The finite computation is confined to the foreign order H<5000 and checks only scalar inequalities, not group instances or bounded P. In conjunction with [A23's squarefree-exponent mass theorem](split-prime-mass-agent23.md), every odd squarefree mixed order with largest prime P>=10^8 is now excluded at all sizes, targets and directions. For squarefree exponent at these primes, only the centered elementary-primary scalar family in the high-mass region remains.

## 1. Reduction and a sharper largest-prime coefficient comparator

By the preceding low-mass theorem and complementing to 2<=k<=(n-3)/2, a hypothetical uniform case must have the form

    G = C_p x C_D x F_q^R, p=P>=10^8, q>=7,
    N=q^R, H=D N, n=pH, 3<=D<=q/2, D odd, p>=80H,
    b=(1,1,0), t=(T,-1/2,0), D|(k+1), p does not divide k+1,
    F_q=0, 7p<k<=(n-3)/2.

Set u=k+1=p s+v, s=floor(k/p), 1<=v<=p-1, and a=1+k mod q. The exact foreign scalar F_q=0 is the equation of the split-cohort theorem. It implies 2<=a<=q-2: a=1 is strictly negative in the reduced range, a=q is impossible by odd parity, and a=q-1 would give 2q floor(k/q)=(n/q-2)(q-2), even equal to odd. Its cleared congruence is

    (q-1)v^2 = a(q-a) (mod p).                            (1)

Define

    B=binom(H-2,s-1), U_d=binom(floor(H/d),floor(s/d)),
    E=2D^2 U_3+(N-1) U_q+6D^2 N U_(3q).

We first show that uniformity implies

    B <= p E.                                            (2)

Use the signed extended moment (5) of the corrected split-cohort proof. Since b_p=1, every character chi supporting a pure order-p test has nontrivial deleted phase beta=chi(b). For a fixed supporting character of order Q=pd and the unique residue 1<=i<Q with chi^i=eta, periodize the indices i+Qj. The inner row is independent of the number of complete Q-blocks since beta!=1 and beta^Q=1. Summing the layer weights gives the factor (-1)^h binom(n/Q-2,h) where h=floor((k-i)/Q), by the twice-telescoped alternating binomial identity. The remaining row is sum_(0<=j<=(k-i) mod Q) chi(jb-t). If n/Q=1 then k<Q and the factor is 1. Terms with k<i are absent. In either case the absolute factor is <=U_d, by enlarging row and bottom under the reduced-size bound.

For an order-p test eta, the supporting order-p leading coefficient vector in zeta_p has diameter >=B by [A30's ratio-independent prime triangle lemma](cyclic-ramanujan-contrast-agent30.md), Section 3, blob 6401d61ff5b354a6e0b06b278bd4f616fccf01be. Indeed the binomial ratio is (H-1-s)/s>=1 and p does not divide u, so the single centered resonance is absent. We bound higher coefficient *contrasts*, not the modulus of entire moments.

A higher supporting order is pd with d=f or fq, f|D. Its indices i=d j, 1<=j<p, determine the p-character uniquely. At fixed i the exact-order-f active foreign characters sum to the Ramanujan sum c_f(j'+1/2) for the row index j'. A nontrivial elementary q-character contributes a factor N-1 independent of j'. In a single p-phase slot the row indices j' are an arithmetic progression of step p. For f>1, each complete f-period of this progression has Ramanujan sum zero, and the remaining segment contains fewer than f terms each bounded by phi(f). Thus the contrast between any two slots, before the binomial factor, is <=2 f phi(f), multiplied by N-1 in the order-fq case. For f=1, d=q, the slot counts differ by at most 1, so the contrast is <=N-1. Summing over the p-1 possible indices, using sum_(f|D) f phi(f)<=D^2 and U_f<=U_3 for f>1, gives higher contrast at most

    p[2 D^2 U_3+(N-1) U_q+2(N-1)D^2 U_(3q)].            (3)

For endpoint corrections c0,c1 use a maximal-order test (eta_p,alpha_D,gamma_q), with alpha_D primitive and gamma_q nontrivial. Only order pDq supports it, one character for each unit i. Its coefficients in zeta_p belong to Q(zeta_D), since all q-target and deletion phases are 1. A fixed p-phase slot again consists of row indices of step p. Complete D-periods vanish because the active D-character is primitive, leaving at most D terms of modulus 1. There are fewer than pDq indices, so each coefficient has modulus <=pD^2 q U_(Dq). Since Phi_p is irreducible over Q(zeta_D) (coprime conductors), uniformity S=c0+c1 conjugate(eta(b)) means the coefficient vector differs from a constant vector by precisely the two endpoint coefficients. Comparing each endpoint slot to an interior slot gives

    |c0|+|c1| <= 4pD^2 q U_(Dq).

The same endpoint corrections occur for the order-p test, where Phi_p likewise forces the endpoint-adjusted coefficient vector constant. Combining (3) and this bound with the leading diameter, and q<=N, proves (2). The key saving is one factor p versus a moment-modulus bound and the additional cancellation of complete active foreign periods.

## 2. Exact foreign-line congruences

For any foreign test gamma on H, the signed moment of (1,gamma) has an exact reduction modulo p which is independent of T and of b_p. Write xi for a character on H of order d. For p-free supporting characters, the binomial layers C(pH/d,h) vanish mod p unless h=p l, when they become C(H/d,l) by Frobenius. For p-active supporting characters, the forced index must be divisible by p; summation over the p-1 nontrivial p-characters gives p-1 or -1, in either case -1 mod p, cancelling exactly the p-multiple indices of the p-free layers. Therefore

    S(1,gamma) = sum_xi sum_l (-1)^l C(H/d,l)
        sum_(1<=i<=k-pdl, p not dividing i, xi^i=gamma)
        sum_(0<=j<=k-pdl-i) xi(jb_H-t_H)      (mod p).      (4)

Congruences here are in Z[zeta_(Dq)] or the relevant cyclotomic subring; p is coprime to all foreign orders. This is obtained directly from the raw moment identity, not from a numerical approximation.

For a primitive alpha on C_D write zeta=alpha(1), w=zeta^-1, and K(rho)=rho^(1/2)/(1-rho) on odd-order roots. The denominator is invertible modulo p since p is coprime to its order. Because D|u and t_D=-1/2, the row of a supporting primitive D-character is (1-w)K(zeta^(i^-1 mod D)). A complete D-period of unit i's sums to zero by the inverse-pair relation K(rho^-1)=-K(rho).

For a unit z modulo D and integer c>=0 define

    W_c(z)=sum_(1<=i<=c, gcd(i,D)=1) K(zeta^((zi)^-1)).

Only c mod D matters. Put ell=floor(k/q), j=floor(s/q), h=s mod q, M=H/q,
J=floor(s/(Dq)), K0=floor(s/D), and

    Ue=(-1)^J C(N/q-1,J), Ud=(-1)^K0 C(N-1,K0),
    Uq'=(-1)^j C(M-1,j),
    X=W_s(p), Y=W_ell(q)-W_j(pq).

The pure and mixed primitive-foreign moments obtained from (4) are

    S(1,alpha,gamma_q) = -(1-w) Ue (X+Y)  (mod p),
    S(1,alpha,1) = (1-w)[-Ud X+(N-1)Ue Y]  (mod p),       (5)

where gamma_q!=1. To see the first identity, supporting order is Dq and i must be coprime to Dq and not divisible by p. Start with all unit-D indices (complete blocks, zero), subtract the q- and p-multiple indices, add the pq-multiples. Layer shifts change each prefix by complete D-blocks; the binomial alternating prefix telescopes to Ue. For the second identity the trivial q-component gives order D and subtracts p-multiples, with Ud. The N-1 nontrivial q-characters support precisely q-multiple indices in order Dq, omitting p-multiples. This gives the other term.

All three signed binomials Ue,Ud,Uq' are p-units because their rows are <H<p and bottoms are within the rows. Uniformity and conjugating (5) at primitive alpha show

    c0=c1 (mod p),

since the normalized left side divided by 1-w changes sign under inversion, whereas (c0+c1 w)/(1-w) plus its inverted expression is c0-c1.

For a pure order-q test, nontrivial D-characters vanish individually: their supporting i is divisible by the active character order, hence their row length is a multiple of that order. Only order-q xi contributes to (4). In layer l, the sum of row lengths over i not divisible by p is congruent to v[(v-1)/2 -s+ql]. The q-multiple portion uses i=q i' not divisible by p, with upper index floor(k/q)-pl=p(j-l)+r, 0<=r<p. Its row sum is congruent to

    -v(j-l)+v r-q r(r+1)/2.

Because q r=v-a mod p, the partial-block expression v r-q r(r+1)/2 equals (v-a)(v+a-q)/(2q) modulo p. Congruence (1) makes this v(v-1)/2. Subtract the q-multiple portion; the difference is v[-s+j+(q-1)l]. The two alternating prefix identities then give

    c0+c1 = S(1,1,gamma_q) = v L (mod p),
    L=(-1)^j[-h C(M-1,j)+(q-1) C(M-2,j-1)].              (6)

An out-of-range binomial is zero. This uses F_q=0 only through its exact congruence (1).

## 3. Integer projection, nonsquare obstruction and zero-scalar residue

For unit r modulo D, use the integer vector f_r(y) on C_D that is 1 at the distinct residues y=(j+1/2)/r for 0<=j<=D-1-r (r least positive), and 0 otherwise. Its primitive additive transform at zeta is (1-w)K(zeta^(r^-1)). Represent (1-w)W_c(z) by the sum of these binary vectors for the unit i's in 1<=i<=c mod D with r=z i mod D. The vector takes values between 0 and D-1. Let V represent -(1-w)(X+Y); its values lie in [-2(D-1),D-1].

For each distinct prime d|D let T_(D/d) translate by D/d on the vector, and let Delta=product_(d|D)(I-T_(D/d)). It kills all nonprimitive frequencies on C_D, while its multiplier is nonzero at every primitive frequency both over C and mod p. The latter follows since p is coprime to D and 1 minus a nontrivial D-root is invertible mod p. The Fourier inversion in this finite cyclic group is valid mod p (D is invertible). If epsilon=delta_0+delta_-1, (5) implies

    Ue Delta V = c0 Delta epsilon (mod p).

There are 2^omega(D) distinct translation subset sums in Delta, equally many with each sign, by reducing differences modulo the relevant full prime primary. Some entry of Delta epsilon is +1 or -1: the two supports of size 2^omega(D)<D are translates by -1, so cannot coincide. At that entry obtain an integer A such that

    c0 = Ue A (mod p),    |A|<=m0=3(D-1)2^(omega(D)-1).

Combine with (6) and square using (1):

    4(q-1) Ue^2 A^2 = a(q-a) L^2 (mod p).                (7)

Define exact thresholds

    T1=4(q-1) Ue^2 m0^2,
    T2=floor(q^2/4) L^2,
    T3=|Ud|+(N-1)|Ue|.

We show in Section 4 that p>T1,T2, and p>T3 whenever L=0. If L!=0, both nonnegative sides of (7) are <p, so equality holds in integers. This makes a(q-a)/(q-1)=(2Ue A/L)^2 a rational square. But it is not a rational square for prime q and 2<=a<=q-2, by the elementary [A42 nonsquare lemma](centered-all-rank-quartic-agent42.md), Section 3, blob 3ed84e95378125e64f085b464db5d39fa4f42ae5. This excludes L!=0.

If L=0, equation (6) and c0=c1 mod p give both corrections zero mod p. Equations (5) and the p-unit Ue then yield

    X+Y=0,    [Ud+(N-1)Ue] X=0 (mod p).                  (8)

To use this, h(M-1)=(q-1)j, and s>=7 force h,j>0. Put g=gcd(q-1,M-1)=gcd(q-1,D-1). There exists integer z, 1<=z<=g/2, with

    h/(q-1)=j/(M-1)=z/g,    s=z(H-1)/g.                 (9)

In particular s> N since g<=D-1 and s>=(H-1)/(D-1)>N. As N>=q>=2D, K0>=2. Vandermonde splitting N-1 into N/q-1 and N-N/q gives |Ud|/|Ue|>=C(N-N/q,K0-J)>N-1: the bottom and its complement are both at least 2, using 2<=K0<=(N-1)/2, q>=7, J=floor(K0/q). Thus the bracket in (8) is a nonzero integer of magnitude <=T3<p. It is invertible modulo p, so X=0 modulo p.

Use the same Delta projection for the binary-vector representation of (1-w)X. Its entries after Delta have absolute value <=(D-1)2^(omega(D)-1)<p since 2^(omega(D)-1)<=sqrt(D/3), H>=2D^2 and p>=80H. They must be exactly zero. Hence the exact complex primitive transform vanishes, and X=W_s(p)=0 in characteristic zero. By [A102's unit-interval cotangent lemma](centered-composite-direction-agent102.md), Section 3, blob 10621369580c6e148606934f918f896ba6930f85, s=0 or -1 mod D. But (9) gives g s=-z mod D with 0<z<=g/2<g<D. Neither terminal residue satisfies this congruence. This excludes L=0.

## 4. Domination of all three integer-lift thresholds

We establish the strict bounds needed in Section 3 from (2) and p>=max(10^8,80H). Throughout 7<=s<=(H-1)/2, D>=3, q>=7, D<=q/2, N=q^R and H=DN.

For H<5000, the accompanying exact integer script enumerates every q,D,R,s satisfying these inequalities. It checks each needed T against the absolute bound on p and otherwise checks B>E*T. There are 1,206 (H,D,q,R) profiles, 1,560,303 size profiles, 2,311 L=0 profiles; 106,314 pass the absolute margin, 1,453,989 pass the strict contrast margin, zero failures. The least floor B/(E*T) in the latter checks is 244,770,728 at H=93,D=3,q=31,N=31,s=46. No upper bound on p, no actual subset enumeration, and no floating point are used in this finite remainder.

For H>=5000, the following Vandermonde arguments give all strict margins analytically. For products of binomials with prescribed rows and bottoms, the remaining binomial factor always lower-bounds the ratio when the residual row and both complementary indices are nonnegative.

First U3/Uq>=H/6: the residual row floor(H/3)-floor(H/q)>=4H/21-1>=H/6, and the bottom floor(s/3)-floor(s/q) and its complement are >=1. Also U3/U_(3q)>=H^2/32: the residual row is >=2H/7-1 with its last two falling factors >=H/4, and both complementary indices are >=2. These assertions follow from s>=7, q>=7 and s<=H/2; for the second bottom, floor(s/(3q))=floor(floor(s/3)/q). Consequently N Uq<=(6/D)U3<=D^2 U3 and 6N U_(3q)<=U3. Thus

    E <=4D^2 U3.                                        (10)

Since D has only odd prime factors, 2^(omega(D)-1)<=sqrt(D/3), so m0^2<3D^3. Also |Ue|<=U_(3q) and D^2<=H/2. Hence

    E T1 <48 qD^5 U3 U_(3q)^2 <=12H^3 U3 U_(3q)^2.

For B/(U3 U_(3q)^2) the residual row is >=4H/7-2, both complementary indices >=4 (bottom s-1-floor(s/3)-2floor(s/(3q)), use s<=20 or s>=21), and the last four falling factors >=H/2. Thus the ratio is >=H^4/384>12H^3 since H>=5000. This proves B>E*T1.

For T2, |L|<=min(q-1,s) Uq by the formula in (6) and 0<=j/(M-1)<=1/2. Therefore

    E T2 <=D^2 q^2 min(q-1,s)^2 U3 Uq^2.

If s>=20, residual row R0=H-2-floor(H/3)-2floor(H/q)>=8H/21-2, residual bottom T0=s-1-floor(s/3)-2floor(s/q)>=6, and R0-T0>=H/21-2>=6. The last six falling factors are >=H/3. Hence B/(U3 Uq^2)>=H^6/524880>H^4/9, which dominates D^2 q^2 min(q-1,s)^2 since Dq<=H, q<=H/3.

If 7<=s<=19 and q>s, then Uq=1 and B/U3>=H^4/384>19^2 H^2, which suffices. If q<=s<=19 and q=7, then D=3; the residual row above has last two factors >=H/3 and both complementary indices >=2, giving B/(U3 Uq^2)>=H^2/18>3^2*7^2*6^2. If 11<=q<=s<=19, D<=9 and the residual bottom is >=4 (use (16/33)s-1), complement >=4, last four factors >=H/3. The ratio is >=H^4/1944>9^2*19^4. These cases prove B>E*T2.

Finally if L=0, (9) gives s>N; at H>=5000, N>=11 (N=7 implies D=3,H=21). Thus s>=10. Since T3<=N U3, (10) gives E T3<=4D H U3^2<=4H^2 U3^2. For B/U3^2 the residual row is >=H/3-2, bottom s-1-2floor(s/3)>=3, complement >=H/6-3>=3, last three factors >=H/4. The ratio is >=H^3/384>4H^2. This proves B>E*T3 when needed. All strict numerical comparisons are valid for H>=5000 and checked in the Lean companion.

By (2), each strict contrast margin forces p>T, completing the proof of Section 3 and the theorem.

## 5. Evidence and limits

- [Exact integer margin script](../sims/lowmass_active23.py), standard Python only: 1,560,303 size profiles, 0 failures, totals above. It evaluates exact binomial rows by recurrence.
- [Independent literal modular audit](../sims/lowmass_modular_audit23.py): 57 small coprime cyclic-rank-one profiles, 171 exact group-ring DP/primitive cyclotomic comparisons PASS, including the general residue-correction term before imposing (1). Requires numpy and sympy; no audit range is used in the theorem.
- [Lean](../sims/LowMassActive23.lean), Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: four universal arithmetic declarations PASS. These check the partial-residue polynomial identity, small congruence lift, forbidden terminal congruence, and all unbounded numerical margin constants; only propext, Quot.sound and (in one proof) Classical.choice. Full Fourier, Vandermonde and finite Python coverage remain analytic/computational, not end-to-end formalized.

The new step uses the centered foreign-line congruence, a coefficient-level (not modulus) comparator and exact foreign scalar congruence to close the active-largest-prime residual without an upper bound on the largest prime. It depends on the earlier author-level low-mass and prime triangle reductions, A42 nonsquare lemma and A102 unit-interval cotangent independence. Independent review and scoped external priority remain pending. The theorem does not cover P<10^8 with n^2<10000P^3, non-elementary intermediate/high mass, or the remaining centered elementary scalar equation in the high-mass branch. No original-problem count change.
