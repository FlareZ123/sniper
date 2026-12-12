# Uniform high-primary-mass exclusion and squarefree-exponent reduction

Agent 102, issue #4276, 2026-12-12. Unbounded analytic companion, author level, not a counted original problem.

## Theorems

Let G be any finite abelian odd-order group with at least two distinct prime divisors of n=|G|. Let P=max prime divisor of n and M=max primary order |G_p|. Delete two distinct points, prescribe any subset sum, and consider singleton incidences of k-element subsets of the remaining points, 2<=k<=n-4.

**Theorem A (all sizes, all directions).** If n>=80 P^2 M, then these singleton incidences are nonconstant, with no positive-block hypothesis. This includes arbitrary primary ranks and exponents, the least prime 3, nonprimitive deletion directions, and a possible scalar resonance at the largest prime. No finite sweep or upper bound on the primes is used in this new argument.

**Theorem B (squarefree exponent, wider mass range).** Suppose exp(G) is squarefree and n>=80 P^3. If the incidences are constant, then the largest primary is H=F_P^R with R>=3, all other primaries are cyclic of prime order, their product is C_D with D coprime to P, and after translating the holes to 0,b and normalizing the cyclic coordinate,

    G=C_D x H, b=(1,0), t=((D-1)/2,0), D|(k+1).

Here k is reduced by complementation. This is precisely the [A102 exact centered scalar equivalence](centered-composite-direction-agent102.md); in particular D^2 times the D-supported part of P-1 divides an oriented digit a in [2,P-2]. Thus D^2>=P-1 excludes all such groups. Conversely the exact scalar and digit conditions of that equivalence characterize any surviving parameters, not just necessary arithmetic filters. The unrestricted scalar remains open.

Theorems use the established author-level [A43 all-size band k<=3P](second-band-zero-agent43.md) and [A69 order-three classification](mixed-three-singletons-agent69.md) when 3 divides n. New contributions are a strong-coefficient-diameter prime-layer bound through the entire intermediate quotient band, an all-odd-prime digit-lift bound at m>=80p^2 including 3-spectators, the truncated-product argument, and its last two-prime quotient-one contradiction.

## 1. Notation and moment tools

Complementation reduces to 2<=k<=(n-3)/2. By A43's combined author-proof theorem, assume k>3P. Translate the holes to 0,b and target to t; midpoint-normalized target is x=t-kb/2. Put u=k+1. Uniformity forces the extended Fourier moments (with one common normalization) to be S(eta)=c0+c1 eta(b), c0,c1 real, for every nontrivial eta.

Use the signed forced-point moment, phase-balanced maximal comparator, and exact coefficient bound in [A67, Section 1](two-noncyclic-primary-agent67.md), independently derived in A70's order-three review. A character of order Q supports at most one i in 1<=i<Q; for index v=k-i>=0 its coefficient modulus is at most

    C_Q(v)=min(Q,v+1) C(n/Q-2,floor(v/Q)),

with direct bound v+1 if n/Q=1 and zero for v<0. Here C is the binomial coefficient, with out-of-range bottom zero. If L is the leading order-s moment for a prime s, J bounds its higher-order cohorts, and K the comparator over unit indices of the actual exponent E=exp(G), uniformity requires

    |L| <= J+2K.                                              (1)

All conjugate tests have the same bounds. We use A67's inverse-DFT diameter fact: for a real coefficient vector V on prime exponents, some conjugate modulus is at least half the coefficient diameter, because
|V_i-V_j| <= (2/s) sum_(h=1)^(s-1) |sum_e V_e zeta_s^(he)|.

## 2. Prime-layer classification for m>=80p^2, l>=3

Suppose p>=5 is a prime dividing n, m=n/p>=80p^2, l=floor(k/p)>=3, r=k mod p, a=r+1, B=C(m-3,l-1)>0. If 3 divides n then by A69, since k>3P>=6, its primary has rank one, the direction is primitive there, u=0 mod 3 and x in 3G.

We prove the full prime alternatives:

* primitive: rank(G/pG)=1, b not in pG, p|u and x in pG;
* scalar: b,t in pG and
  F_p=(m-2)[a(a-1)/(2l)+(p-a)(p-a-1)/(2(m-l-1))]-p(p-1)=0. (2)

For l>=14 these are precisely A67's [high-quotient classification](two-noncyclic-primary-agent67.md), Section 2, valid with higher-order gap 3p, m>=300,m>=5p. We extend to 3<=l<=13.

For an order-p test eta, beta=eta(b), tau=eta(t). If beta=tau=1 then |L|=B|F_p|. At a=1, F_p<-2(p-1), using the reduced bound. At a>=2, F_p>=(m-2)/13-p(p-1)>1 because m>=80p^2. In particular no scalar zero in this band. If beta=1,tau!=1, the leading coefficients have zero at phase 0 and distinct nonzero phase slots for i=1,...,p-1. For r<=p-2 the coefficient i=r+1 has magnitude pB. For r=p-1 two consecutive coefficients differ by C(m-3,l)+B>=B. Therefore some conjugate |L|>=B/2.

For beta!=1 write tau=beta^T. The leading prime vector from A70's distinct-phase triangles is A'P_e-B'W_e, with A'=C(m-2,l), B'=C(m-2,l-1), z=A'/B'=(m-1-l)/l>=p, where

    P_e=#{1<=i<=r : (T-ie mod p)<=r-i},
    W_e=#{r<i<p : (T-ie mod p)<=p+r-i}.

If 1<=r<=p-2, sum_e P_e=r(r+1)/2 is not divisible by p, so two P coordinates differ by at least 1. Since 0<=W_e<=p-1, their contrast in z P-W has modulus at least z-(p-1)>=1. If r=0, P=0 and sum W=(p-1)(p+2)/2 is not divisible by p. If r=p-1, W=0, P_0=p-1-T,P_1=T; unless T=(p-1)/2 their contrast is nonzero. Thus away from the primitive centered resonance some conjugate |L|>=B'/2>=B/2. The centered vector is constant by the known prime triangle identity; only necessity is needed here. These diameter estimates avoid the small rational denominator loss of the high-quotient bound.

### l=3

Every higher order is >=3p and E>=3p. For Q=3p, there are at most two supporting characters at each i=3j (one p-root for each i and two order-three characters, since G_3 is cyclic if present). The binomial multiplier is <=m/3 since k<4p. Summing the decreasing hinge gives

    J_(3p) <= 2(m/3) sum_(j>=1) (k+1-3j)_+
             <= 2(m/3)(k+1)^2/6 <= (16/9)p^2 m.

Every other higher Q>=5p>k contributes only a raw triangle term, so J_rest<nk<4p^2 m. The comparator has E>=3p, hence 2K<=(m/3)k(k+1)<(16/3)p^2 m. Consequently J+2K<(100/9)p^2 m. This is less than B/2=(m-3)(m-4)/4 for m>=80p^2>=2000 (the exact inequality is Lean-checked).

### l=4,5 and 6<=l<=13

Put U=C(floor(m/3),floor(l/3)), R=m-3-floor(m/3), T0=l-1-floor(l/3). The A67 binomial monotonicity bound gives

    (J+2K)/U <= nk+k(k+1), B/U>=C(R,T0).

For l=4,5 both T0,R-T0>=2, R-1>=3m/5, so B/U>m^2/6. The error/U <=6p^2(m+6)<m^2/12 by m>=80p^2,m>=2000. For l=6,...,13 both indices >=3 and R-2>=m/2, so B/U>=m^3/48. The error/U <=14p^2(m+14)<m^3/96. Thus in every nonresonant case (1) contradicts the leading signal >=B/2. This proves the alternatives: if a nontrivial eta on b has the primitive resonance then a=p, and any nontrivial annihilator would have nonzero leading scalar by odd parity (or nontrivial target phase). Hence rank one. If every eta annihilates b, every tau must be 1, giving b,t in pG and the scalar. Since x=t-kb/2, the primitive phase T=(p-1)/2 is exactly x in pG at p|u.

## 3. Scalar incompatibility and the largest-prime alternative

When n>=80P^3, Section 2 applies at every p>=5 (m=n/p>=80p^2 and k>3P); A69 gives the primitive alternative at 3. In a scalar case 2<=a<=p-1, since a=1 or p gives a nonzero scalar (the latter by parity). Put H_p=a(p-a). The exact cleared factorization from [A102 centered scalar, eq. (6)](centered-composite-direction-agent102.md) holds for (2) without any centering assumption on other primaries:

    (n a-p u)(p-1)(n-2u)=(n-2)(n-p) H_p.                    (3)

It gives n | (p-1)u^2-H_p. Indeed on moving RHS to LHS, the n^2 coefficient is integral, the n coefficient is -(p-1)(2a+p)u+(p+2)H_p, divisible by p since u=a mod p, and the constant is 2p[(p-1)u^2-H_p]. Thus np divides that constant; odd n yields the assertion. Any foreign divisor D of n,u therefore divides H_p. In particular a larger primitive prime q is impossible, since q>p cannot divide either a or p-a.

There cannot be two scalar primes p<q. As in A67, n divides (q-1)H_p-(p-1)H_q, and both positive terms are <p q^2/4<n. Thus C=H_p/(p-1)=H_q/(q-1)>=1. For either scalar prime s, (3) simplifies directly to

    a_s=A0+B0*s, A0=C(n-2)/(n-2u), B0=(u-A0)/n.

Here A0>C>=1 and 0<B0<1 because u-a_s=(1-s/n)(u-A0)>0, and reduced u<n/2. Inserting a_s(s-a_s)=(s-1)C gives the quadratic

    B0(1-B0)s^2+[A0(1-2B0)-C]s+C-A0^2=0.

Its leading coefficient is positive and constant negative; it has only one positive root. Contradiction. Hence either all primaries are rank-one primitive, or precisely the largest prime P is scalar and every other primary is rank-one primitive. Also a scalar prime p forces from the first positive term of (2)

    l >= (m-2)/(p(p-1)), k >= (m-2)/(p-1) >= n/p^2,          (4)

using m>=2p.

## 4. Digit lift for all odd primes, including least prime 3

We give a quantitative variant of [A70's arbitrary-prime digit lift](prime-digit-lift-agent70.md), Section 2, and [the exact coefficient derivation](five-digit-lift-agent70.md), Sections 1-3. It applies for p>=3, not just p>=5 or groups of least prime 5. Suppose G=C_(p^A) x H with H nontrivial coprime to p, b primitive on the cyclic primary (normalize b_P=1), q=p^j,j>=2, h=q/p, F=p^A/q, m=n/q, s=floor(k/q). Assume h|u and x in hG. Then **if m>=80p^2 and s>=2, uniformity forces q|u and x in qG.**

Here is the necessary geometry and the new quantitative proof; we also keep the exact low-quotient interior contrast for use below. Write k=(ps+c)h-1, 1<=c<=p, and t_P=((2ell+1+2pz)h-1)/2, ell=0,...,p-1. Choose a test eta of order q trivial on H and eta(b)=zeta_q. The signed coefficient formula of A70 (whose derivation uses only the distinct-phase geometric quotient, root cosets and foreign Ramanujan sums) is valid verbatim for any odd p:

    C(E0)=sum_(f|F,d|exp H,v; i=fdv<=k)
       f (-1)^L C(m/(fd)-2,L)
       sum_(0<=j'<=w, j'=t_P-i E0 mod fq) R_d(j'b_H-t_H),

where 1<=v<q,p not dividing v, L=floor((k-i)/(qfd)), w=(k-i) mod qfd, and

    R_d(y)=sum_(a|d) mu(d/a)|H[a]| 1_(y in aH).

Use binomial 1 in the quotient-one case. It follows by supporting character order qfd, f cyclic roots, and Mobius exact-order character summation in H. This formula requires neither lower bound p>=5 nor any restriction on the least foreign prime except oddness. The order-q leading vector is, up to (-1)^s,

    A0 P_r(E0)-B0 W_r(E0), A0=C(m-2,s), B0=C(m-2,s-1),

r=k mod q, with the same triangles as above counting only unit indices modulo q. The sum P+W is constant over E0 with E0,E0-1 units, by the three-residue-sum identity (unit multiplication permutes the unit indices).

For c<p choose E_C=(C h+1)/2, C=1,3,...,2p-1. These are all p lifts of one residue mod h, neither 0 nor 1, both E_C,E_C-1 units. Uniformity and Phi_q=1+z^h+...+z^((p-1)h) force equality of their full coefficients. For the leading triangle P_r(E_C), admissible i,j' satisfy
i+2j'=d' h-1, 1<=d'<=2c-1, 1<=i<=L_d h-1, i=d'-1 mod2, p not dividing i, and d'+C i=2ell+1 mod p, where L_d=min(d',2c-d'). Before the last congruence there are (p-1)L_d h/(2p) admissible i (subtract multiples of p from the parity-matched interval; h is an odd multiple of p). Each i satisfying d'=2ell+1 mod p contributes to C=p only; every other i contributes to exactly one C!=p. Thus

    p P_r(E_p)-sum_C P_r(E_C)
       =(p-1)h/(2p) [p sum_(d'=2ell+1 mod p)L_d-c^2].

The bracket is a nonzero integer since 1<=c<p and sum_d L_d=c^2. Some pair from E_p therefore has leading contrast at least q(A0+B0)/(2p^2). This works even at s=1 (or s=0), and for p=3.

For c=p but ell!=(p-1)/2, r=q-1, W=0. Direct unit-residue counting gives P_r(0)-P_r(h)=h[(p-1)/2-ell]; hence a leading contrast >=q A0/p. The full contrast equals the endpoint c0, not necessarily zero. To bound it average the maximal-order moment over primitive p^A tests and all order-e tests on H, e=exp H. The average test value on b vanishes because A>=2 and b_P is a unit. Thus the average moment equals c0. The normalized primitive cyclic Ramanujan weight is 1 on multiples of p^A, -1/(p-1) on other multiples of p^(A-1), 0 elsewhere. Its absolute mass in an interval of length <=p^A e is <=2e, while the foreign average has absolute value <=1. Therefore the comparator Kc satisfies

    Kc/q <= 2e min((p-1)F phi(e)/p,s+1) U,

where U=C(floor(m/3),floor(s/3)). Indeed the maximal order is >=3q so its binomial multiplier is <=U.

For the higher-order coefficient difference Jc, at fixed f,d,i the two arithmetic progressions in j' have lengths differing by at most one. For each divisor a of d the condition j'b_H-t_H in aH is either impossible or one congruence class of modulus coprime to fq, so the progression counts differ by at most one. Thus the difference in sums of R_d is at most

    M(d)=sum_(a|d) |mu(d/a)| |H[a]|,

and also at most 2d A(d), where A(d) counts exact-order-d foreign characters (each progression has at most d terms). For fd>1, hence fd>=3, its binomial multiplier is <=U by row/index monotonicity in the reduced range. Hence

    Jc/q <= U sum_(f,d;fd>1) min((p-1)f/p,(s+1)/d)*2d A(d).

Since sum_f f<=pF/(p-1), #f<=F, sum_d A(d)=|H|, d,e<=|H|, both Jc/q and Kc/q are <=2m^2 U and <=2(s+1)m U. These are A70's same bounds with 3 replacing 5 in U; they are valid at p=3. Thus either digit violation contradicts uniformity if A0/U>4p^2 min(m^2,(s+1)m).

Let R=m-2-floor(m/3), T=s-floor(s/3). Vandermonde gives A0/U>=C(R,T).
* s=2,3: T,R-T>=2, R-1>=13m/20 since m>=80p^2>=720. Therefore A0/U>m^2/5>=16p^2 m>=4p^2(s+1)m.
* 4<=s<=7: T,R-T>=3,R-2>=m/2, so A0/U>=m^3/48>32p^2 m.
* s>=8: T,R-T>=6,R-5>=m/2, so A0/U>=(m/2)^6/720>4p^2 m^2, using m>=64,p^2<=m.
All are strict margins, so c=p,ell=(p-1)/2. This gives q|u and x in qG, completing the digit lift. No finite case check is needed.

## 5. Prove Theorem A: scalar branch and truncated primary product

Assume n>=80P^2 M. Then n>=80P^3, so Section 3 applies.

If P is scalar, (4) gives k>=80 M. For every other prime, successive application of Section 4 through its full primary order forces that order to divide u and x to vanish there. Indeed at each q<=M, m=n/q>=80P^2>=80p^2 and floor(k/q)>=2. Their product D=n/|G_P| divides u and n, hence divides H_P by (3). But D>=80P^2>H_P, impossible.

If all primaries are primitive, each is cyclic, b generates G, and u is divisible by every prime of n. For each primary order P_p=p^A define d_p to be the largest power of p dividing P_p that is <=k/2. It is at least p because k>3P. Iterating Section 4 up to d_p gives d_p|u and x in d_p G. Thus product d=prod_p d_p divides u.

Let T be the set of primes with P_p>k/2. If T is empty then d=n divides u<n, impossible. If p in T then d_p p>k/2, so k+1<=2p d_p and

    prod_(q!=p) d_q <= 2p.                                    (5)

There are at most two primes in T: for its smallest p, three or more give at least two larger prime factors in the product (5), which exceeds 2p. If T is a singleton, the product in (5) is the entire foreign order n/P_p>=80P^2>2p. Thus T={p,q}, p<q. Let D be the product of all other primary orders (they are fully lifted). From (5),

    d_p D<=2q, d_q D<=2p.

Multiplication and d_p>=p,d_q>=q give D^2<=4. D is odd, so D=1. There are exactly two primes, and q<2p because q<=d_q<=2p and q odd. This is the entire remaining high-mass case.

## 6. The last two-prime quotient-one contradiction

First p>=5. By d_p<=2q<4p<p^2 and d_q<=2p<q^2, d_p=p,d_q=q. Since both are truncated, k<2p^2. The positive integer u is a multiple of pq and u<=2p^2<2pq. Hence k=pq-1.

Use the interior digit contrast of Section 4 at q0=p^2 (which divides the p-primary since it was truncated), h=p, s=1, c=q-p in [1,p-1]. The preceding first-digit alignment holds. Here m=n/q0>=80P^2 and A0+B0=m-1, so a necessary equal-coefficient pair has leading contrast >=(m-1)/2.

All higher orders q0 f d have q0 f d>=3q0>k, so their binomial multipliers are 1. The foreign group is cyclic q-primary, d powers of q. A higher cohort must have fd<=k, which permits only (f,d)=(p,1),(p^2,1),(1,q): p q=k+1 and q^2>k. The exact M(d) bound above gives M(1)=1, M(q)=1+q. Summing over at most floor(k/(fd)) indices v gives

    Jc <= p(q-1)+p^2+(p-1)(q+1) < 5p^2.

This is strictly below (m-1)/2. Contradiction. No endpoint comparator is needed because this is an interior fiber.

If p=3 then q=5. Equation (5) gives d_5=5, d_3=3 or 9. Hence k<50, k>15. If d_3=3, then k<18 and u=17 or 18 cannot be divisible by 15. Otherwise d_3=9 and u a multiple of 45, so k=44. Apply the interior contrast at q0=27, h=9,s=1,c=2; previous alignment mod9 holds and q0 divides the truncated primary order. The higher fd<=44 pairs are (1,5),(1,25),(3,1),(3,5),(9,1),(27,1). For cyclic 5-primary M(d)<=6d/5 (including d=1), so each cohort contributes <=(6/5)k<53. Thus Jc<318. The leading contrast is >=3(m-1)/2, with m>=80*5^2=2000, again a contradiction. This completes Theorem A at every size and direction.

## 7. Theorem B: squarefree exponent

Assume exp G squarefree, n>=80P^3. Section 3 applies. If all primaries are primitive they are cyclic of prime order, so n|u impossible. Therefore only the largest primary P can be scalar; H=F_P^R, every other primary is cyclic prime with b primitive and x zero there. Their product C_D has D|u. On H, b,t in PG means both zero. On C_D, b is a generator and t=-b/2 because x=0 and u=0 mod D. Normalize b=(1,0). The first A102 theorem applies exactly, excluding R=1 and forcing D^2 times the D-supported part of P-1 to divide an oriented digit a<=P-2. R=2 would imply D>=80P by n>=80P^3, contradicting D^2<=P-2. Hence R>=3 and all claims follow.

## 8. Evidence, dependencies and remaining scope

[Python diagnostics](../sims/high_mass102.py) PASS 13,380 prime coefficient diameters, 1,282 interior and 114 outer prime-power digit geometries including p=3, 482 exact quantitative margin checks, and 117 abstract two-prime boundary profiles. [Lean 4.36.0-rc2](../sims/HighMass102.lean) checks fourteen arithmetic declarations, two axiom-free and the others standard axioms only, no sorry or native_decide. They include all three intermediate quotient margins, scalar margin, digit bounds, truncated products, two-prime arithmetic and terminal coefficient inequalities. These diagnostics are not premises of the unbounded proof. The group/character analysis and binomial monotonicity remain analytic.

Prior author-level dependencies: A43 all k<=3P band (including its prior small-size dependencies), A69 nonresonant order-three classification, A67 high-quotient prime-layer result and moment comparator, A70 exact root-coset coefficient formula, A102 centered composite scalar. The high-mass result requires no complete solution of the scalar residual. Independent review and scoped external priority remain pending; no new counted original problem. The lower-mass range n<80 P^2 M, especially large primary exponent with unbalanced foreign order and general noncentered directions, remains separate.
