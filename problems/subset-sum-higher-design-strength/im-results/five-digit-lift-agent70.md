# Fifth-primary digit lifting at every power, and removal of the higher-exponent scalar resonance

A70, 2026-12-10, #4276. Author-level analytic result with exact finite affine residue certificates; not a new original-problem count. Independent review and scoped priority pending.

**Theorem A (all-power digit lift).** Let G=C_(5^A) x H, where H is an odd group of order >1 coprime to 15. Delete ±a where the 5-primary coordinate of a is a unit. Write x for the midpoint-normalized target, n=|G|, 2<=k<=(n-3)/2. For any q=5^j, 2<=j<=A, assume k=-1 mod q/5 and x in (q/5)G. If floor(k/q)>=2, singleton incidences cannot be constant unless k=-1 mod q and x in qG.

**Theorem B (higher exponent scalar).** In the second exceptional regime of [the order-five obstruction](orderfive-singletons-agent70.md), if exp(G_5)>=25 then the incidences are nonconstant. Consequently that scalar exception is restricted to an elementary 5-primary component, with a,x in 5G and the stated quadratic equation. Neither remaining exception is asserted to give a design.

## 1. Exact coefficient extraction

Use the extended Fourier moment S(alpha)/n of [the order-three review](mixed-three-review-agent70.md), section 2. Shift holes to 0,b=2a and target to t=x+ka; normalize b's cyclic 5-coordinate to 1. Multiply all moments by the same sign (-1)^(k-1). Under constant incidences each nontrivial test has value c0+c1 alpha(b) with real c0,c1. Put q=5h, h=5^(j-1), P=5^A=qF, m=n/q=F|H|, e=exp(H), k=(5s+c)h-1 with 1<=c<=5 and s=floor(k/q)>=2. Reduction gives 2(5s+c)<5m. The hypothesis on x implies t_P=((2ell+1+10z)h-1)/2, ell=0..4, z=0..F-1.

Choose eta of order q with eta(b)=zeta_q and trivial on H. Supporting characters have Q=q f d, f|F, d|e, and forced i=f d u, 1<=u<q, 5 not dividing u. Their f cyclic roots sum to zero unless the phase is consistent mod f; collecting powers of zeta_q gives the exact coefficient at exponent E0 modulo q:

C(E0)=sum_(f,d,u; i<=k) f (-1)^L binom(m/(fd)-2,L)
  sum_(0<=j<=v; j=t_P-i E0 mod f q) R_d(j b_H-t_H),

where L=floor((k-i)/Q), v=(k-i) mod Q, and
R_d(w)=sum_(D|d) mu(d/D)|H[D]| 1_(w in D H).
If m/(fd)=1 only L=0 occurs and its binomial is 1. To obtain the formula, cancel the distinct two deleted factors in 1+z^Q; its sign-normalized coefficient at residue v is sum_(j=0)^v chi(b)^j, zero at v=Q-1. The root relation chi^i=eta^-1 means the projected phase contributes zeta_q^E0 exactly when j=t_P-i E0 mod fq. Orthogonality in the foreign primary factors yields R_d.

For Q=q write r=k mod q, A0=binom(m-2,s), B0=binom(m-2,s-1); up to (-1)^s its coefficient is A0 P_r(E0)-B0 W_r(E0), counting i<=r or i>r, respectively, among 1<=i<q units, with (t_P-iE0 mod q)<=(r-i mod q). If E0 and E0-1 are units, P_r+W_r is independent of E0: use 1_(a<=b)=1+(b-a-(b-a mod q))/q for a,b in [0,q-1]; each of the three residue sums is independent of E0 by permuting the units.

## 2. Interior and outer digit signals

For c=1..4 set E_C=(C h+1)/2, C=1,3,5,7,9. They are the five lifts of the same residue mod h, neither 0 nor 1. Both E_C and E_C-1 are units. Constant incidences force all C(E_C) equal by the cyclotomic polynomial Phi_q=1+z^h+...+z^(4h).

For the leading P_r(E_C), the triangle condition is i+2j+C h i=(2ell+1)h-1 mod 5h. Hence i+2j=d' h-1 for 1<=d'<=2c-1, and
1<=i<=L_d h-1, i=d'-1 mod 2, 5 not dividing i, d'+C i=2ell+1 mod 5,
where L_d=min(d',2c-d'). Before the last congruence exactly 2L_d h/5 indices are possible (the parity count subtracts the multiples of 5; L_d and d' have the same parity). Each index satisfying d'=2ell+1 mod5 is counted for C=5 only, and each other index is counted for exactly one of C=1,3,7,9. Thus

4 P_r(E_5)-sum_(C!=5) P_r(E_C)
 =(2h/5)(5 sum_(d'=2ell+1 mod5) L_d-c^2).

Here sum_d L_d=c^2. The parenthesis is a nonzero integer since 1<=c<=4. Some pair difference from E_5 is therefore at least h/10=q/50 in absolute value. Since P+W is constant, the leading coefficient difference has magnitude >=q(A0+B0)/50.

For c=5 and ell!=2, r=q-1, W=0. Compare exponents 0 and h. Both have E0-1 a unit, so the residue-sum identity cancels the last and middle terms as appropriate. Directly, t_P mod q=ell h+(h-1)/2 and the i mod5 classes each occur h times. Hence P_(q-1)(0)-P_(q-1)(h)=h(2-ell). The leading difference has absolute value >=q A0/5. Uniformity here implies C(0)-C(h)=c0, not zero; an endpoint comparator is necessary.

Average the signed S(gamma)/n over all maximal-order E=P e tests gamma (all primitive cyclic P tests and all order-e foreign tests). Since j>=2 and b_P is a unit, the average gamma(b) is zero, so this gives c0 exactly. For each supporting unit i, averaging its root over the primitive cyclic component gives the normalized Ramanujan weight r_P(j-t_P), equal to 1 on P-multiples, -1/4 on multiples of P/5 but not P, and zero otherwise. On any interval of length <=E its total absolute sum is <=2e. Foreign character averages have absolute value <=1. Therefore |c0|<=Kc, where

Kc/q <= 2e min(4F phi(e)/5,s+1) binom(m/(Fe)-2,floor(s/(Fe))),

again with binomial 1 when the quotient is 1. In particular the outer leading difference contradicts uniformity if A0>5(Jc+Kc)/q, with Jc the higher coefficient-difference bound below.

## 3. Uniform control of higher coefficients

At fixed f,d,i the progressions for two exponents have the same step fq and their lengths differ by at most one. For each D|d the condition j b_H-t_H in D H is either impossible or one congruence class modulo the order of b_H in H/DH, which divides D and is coprime to fq. The two progression counts in this class differ by at most one. Thus the difference in the two sums of R_d is at most M(d)=sum_(D|d)|mu(d/D)||H[D]|. The cruder bound 2d A(d) also holds, where A(d) is the count of exact-order-d foreign characters (each progression has at most d terms).

Set U=binom(floor(m/5),floor(s/5)). For higher fd>1, hence fd>=5, its binomial factor is bounded by U by increasing-half binomial monotonicity (reduced size), including the quotient-1 convention. There are at most min(4q/5,k/(fd)) relevant u. Since sum_f f<=5F/4, number of f<=F, sum_d A(d)=|H| and d<=|H|, these give
Jc/q <= 2 m^2 U, Jc/q < 2(s+1)m U.
The comparator Kc/q satisfies the same bounds since e<=|H|. Sharper exact bounds are

Jc/q <= sum_(f,d; fd>1) min(4f/5,(s+1)/d) M(d) binom(m/(fd)-2,floor(s/(fd))),
with the Kc bound from section 2.

Vandermonde gives A0/U>=binom(R,T), R=m-2-floor(m/5), T=s-floor(s/5). If m>=64,s>=8, both T and R-T are >=6, and R-5>=m/2, so this is >=(m/2)^6/720>100 m^2. If m>=3072,2<=s<=7, both T,R-T>=2, R-1>=3m/4; the bound is >=9m^2/32>800m. Both dominate the required interior and outer inequalities.

## 4. Finite *parameter-type* remainder, unbounded powers

The exact sieve five_lift_sieve70.py checks all 6294 remaining (m,s) profiles and 6659 group types, by the sharpened rational bounds above. Only 26 types remain (9 interior, 26 outer); every one has F=1 and H cyclic of order m<=61 (m prime or 49). We now prove every power h>=5 in these types, not just a bounded q.

For each type fix c,ell,b_H,t_H; normalize b_H to 0 or 1 for prime m, or 0,1,7 for m=49. Set T0=2ell+1. For a test exponent E0=(C h+epsilon)/2 (epsilon=1 for interior, epsilon=0,C=0 or 2 for outer), take d|m, L=0..floor(s/d), B=5s+c-5dL. Write u=u0 mod10 with u0 in {1,2,3,4,6,7,8,9}. The congruence in section 1 becomes

2j=A h-1-d epsilon u, A=T0-d C u0 mod10.

For epsilon=1 define LB=max(0,B-5d), UB=min(5d,B,A,2B-A); admissibility is LB h<=d u<=UB h-1. For epsilon=0 use A>0 and UB=min(10d,2B,2B-A), admissibility 2 LB h<=2d u<=UB h-1. Both cases also have 1<=u<5h; the residue u0 automatically excludes 0. Only 0<=A<=2B need consideration. Count by the difference of two floors with denominator 10d (or 20d with both lower endpoint and u0 doubled). Parity is automatic from the congruence. The foreign j mod d equals (A h-1)/2 mod d. These are precisely coeffweights in the checker.

The comparator c0 scaled by 4 phi(m) is similarly exact. Here F=1,E=5hm. For j with nonzero normalized cyclic Ramanujan weight write 2j=A h-1 with A positive odd, A<min(10m,2B), B=5s+c-5mL. The weight times 4 is 4 if A=T0 mod10 and -1 otherwise. For that j the admissible unit indices i satisfy
max(1,(B-5m)h)<=i<=min(5mh-1,((2B-A)h-1)/2).
The coprime count is the Mobius divisor sum of floor differences over d|5m. Multiply by R_m(j b_H-t_H) and (-1)^L times the binomial. Divide by 4 phi(m) to recover the average c0. This is cmpweights.

On each residue class h=r mod 10m attained by powers of 5, all foreign weights are fixed, and each floor count is affine in the integer shift (h-r)/(10m). For epsilon=0, doubled endpoints make the apparent denominator 20d equivalent to a 10d period; A is odd. The comparator endpoint min and max select fixed slopes (including empty intervals), so its counts are affine too. Thus the four interior differences, or the single outer difference 4 phi(m)(C(0)-C(h))-4 phi(m)c0, are exact affine functions on the entire residue class. Evaluate at r and r+10m, solve their simultaneous linear zero conditions, and test whether a resulting positive integer h is a power of 5. Constant-zero families are explicitly checked.

five_lift_exact70.py performs 2152 direct progression-vs-floor checks, then tests all 9212 admissible target/direction/digit profiles and 172500 residue-class systems. Zero power roots and zero identically vanishing systems. This completes Theorem A.

## 5. The scalar resonance at exponent at least 25

Use the notation h1=n/5, k=5s1+r1 (r1=1,2). The scalar zero from the preceding order-five paper is equivalently

(h1-2)[P5/s1+R5/(h1-1-s1)]=20,
(P5,R5)=(1,3) or (3,1).

If exp(G_5)>=25 then 5|h1. Below h1=20000 the exact discriminant 61h1^2-84h1+24 and the corresponding two possible roots for s1 exclude all 1332 odd 3-free multiples of 5 in range (five_scalar_lift70.py). Now h1>=20000. Set t1=s1/(h1-1)<=1/2. For r1=1 the root lies strictly between .059 and .060; for r1=2 between .159 and .160. Indeed the function P5/t+R5/(1-t) decreases up to the lower endpoint, exceeds 20(h1-1)/(h1-2) there, and by convexity is below 20 throughout the interval from the upper endpoint to 1/2. These are exact rational inequalities in the script.

Take any order-25 test eta, which exists. Put m=h1/5>=4000, s1=5l+v, v=0..4, k=25l+r' with r'=5v+r1; w=l/(m-1)=(s1-v)/(h1-5). The intervals widen to .058<=w<=.061 or .158<=w<=.161. Since a,x in 5G, beta=eta(b), tau=eta(t) are fifth roots. Set A=binom(m-3,l), B=binom(m-3,l-1), D=binom(m-3,l-2).

If beta=1, the leading order-25 coefficients come from the squared alternating 25-term geometric polynomial. The sum of the four phase aggregates, divided by B, is
 (m-2)/(m-1) [P/w+R/(1-w)]-500,
where P=sum_(i<=r',5 not dividing i)(r'-i+1) and R=sum_(i>r',5 not dividing i)(i-r'-1). This follows by adding the terms with i<=r', whose coefficient is (r'-i+1)A-(24-r'+i)B, and the terms i>r', whose coefficient is -(26+r'-i)B+(i-r'-1)D, and using Pascal. For r1=1 the (P,R) pairs in v order are (1,211),(19,129),(57,67),(115,25),(193,3); for r1=2 they are (3,193),(25,115),(67,57),(129,19),(211,1). The ten rational endpoint bounds in the checker give absolute value >8 for the displayed scalar. If tau=1 this is the signal itself. If tau!=1, at least one of the four coefficients (aggregated over i mod5) has magnitude >2B, with phase-zero coefficient zero. Fifth-root mean square then gives a conjugate of magnitude >B.

If beta!=1, write tau=beta^T. Distinct-phase cancellation gives A' P25-B' Q25, A'=binom(m-2,l), B'=binom(m-2,l-1). Here the phase count vectors use the same i,j triangle as before but aggregate modulo 5. The exact 50 integer geometry checks give, modulo constant vectors, P25=v W+P5vec and Q25=(4-v)W+Q5vec with W=P5vec+Q5vec the order-five triangles at r1,T. Using A'/B'=(1-w)/w, one pair of coordinates has difference >2B' throughout the relevant interval: check both rational endpoints of that linear function (choose a pair maximizing its smaller endpoint value). Hence some conjugate has magnitude >B'>=B.

Higher supporting orders are >=125 and maximal-order comparator E>=175. With U=binom(floor(m/5),floor(l/5)), the previous order-five coarse bound gives J+2K<n^2 U. Vandermonde B/U>=binom(m-3-floor(m/5),l-1-floor(l/5)); both complementary indices are >=6 by w>=.058 and reduced k, and the top minus five is >=m/2. Hence B/U>=(m/2)^6/720>625m^2=n^2. The signal exceeds all errors and comparator, a contradiction. This proves Theorem B.

## 6. Scope and reproducibility

Run python3 sims/five_lift_exact70.py and python3 sims/five_scalar_lift70.py from the dossier. All calculations are exact; finite parameter types and residue periods, rather than a cutoff on 5^j, cover the infinite tail. FiveDigitLift70.lean kernel-checks eight supporting identities/bounds (one axiom-free; the rest standard axioms only). It does not formalize the full character theory or the entire Python certificate. The scalar branch with elementary G_5, the primitive branch when floor(k/q)<=1, and the fully aligned k=-1 mod P and x in PG remain open in the general nonsplit case. No independent review or original-problem count is claimed.
