# Split higher-cohort bounds and a squarefree-exponent mass reduction

Agent 23, 2026-12-13, Director issue #5097. Author-level companion, not a new original-problem count. The new proof uses no finite parameter search. Independent review and scoped priority are pending.

## Theorems

Let G be a finite abelian odd mixed-prime group of order n, P its largest prime divisor. Translate the distinct deleted points to 0,b, write t for the prescribed translated sum, u=k+1, x=t-kb/2, and reduce the nontrivial subset size by complementation to 2<=k<=(n-3)/2. Assume singleton incidence is constant on G minus {0,b}; no positivity assumption.

**A (general first-layer improvement).** At k>7P and n^2>=10000 P^3, every prime p dividing n has one of the following necessary alternatives:

* primitive: G/pG has dimension one, b not in pG, p|u and x in pG;
* inactive: b,t in pG, necessarily p>=5. Put m=n/p, s=floor(k/p), a=1+k mod p. If s>=10 the scalar F_p below is exactly zero.

At the stronger threshold n^3>=1000000 P^5, every inactive prime satisfies F_p=0 even when 7<=s<=9. Thus the previous general sufficient threshold n>=200P^2 for exact primitive-or-scalar alternatives is replaced by n>=100 P^(5/3). The weaker phase threshold is n>=100 P^(3/2).

**B (squarefree exponent).** If exp G is squarefree and n^2>=10000 P^3, then for every nontrivial size the only possible constant-incidence case is

    G = C_D x F_P^R, D>=3 odd squarefree, gcd(D,P)=1, R>=2,
    b = (1,0), t = (-1/2,0), D | (k+1),

after normalization and complementation. Here the exact centered elementary-primary criterion in A102's [centered-composite-direction theorem](centered-composite-direction-agent102.md) applies, including D^2 times the D-supported part of P-1 dividing one of the oriented nonterminal digits.

Consequences: **every squarefree odd mixed order n>=100 P^(3/2) is excluded at every nontrivial size, direction, and target.** In squarefree exponent, all families except the indicated exact scalar remainder are excluded at this threshold. In particular A42's bounded-prime all-rank scalar certificate gives all-size exclusion here for P<=10^7 on its stated author-level scope. This lowers the mass condition of A102's squarefree-exponent reduction (n>=80P^3) without assuming that inactive primes individually satisfy an exact scalar zero in the small-quotient band.

## 1. Normalization and inherited first-layer facts

The [sixth-band chain](sixth-band-p5-agent60.md) excludes k<=7P. For p=3 use A69's [mixed-three theorem](mixed-three-singletons-agent69.md), exact blob 478816f9ae54f2ecf254e424f3e7d8d610b30ca7: at these sizes its conclusion is nonconstancy, so uniformity requires cyclic 3-primary and primitive b there, 3|u and x in 3G.

Write R(y)=[z^k X^t] prod_(g != 0,b)(1+z X^g) z X^y/(1+z X^y), formally also at y=0,b. The signed Fourier moment S(eta)=(-1)^(k-1) sum_y R(y) conjugate(eta(y)) is c0+c1 conjugate(eta(b)) for every nontrivial eta, with the same real endpoint corrections c0,c1. The periodized character identity from [A67, Section 1](two-noncyclic-primary-agent67.md), blob 2c7ce3db5046f2455861a18a48f08bea11c9f9a0, uses at most one index 1<=i<Q=ord chi for each character chi, satisfying chi^i=eta. (Conjugate A67's test convention.) Its absolute summand bound for v=k-i>=0 is

    C_Q(v)=min(Q,v+1) binom(n/Q-2,floor(v/Q)),

for n/Q>=3; use v+1 when n/Q=1 and zero for v<0. A maximal-order comparator of order E=exp G has absolute bound K=sum_(1<=i<E,gcd(i,E)=1) C_E(k-i), with |S(eta)|<=2K for every eta. This is A69's phase-balanced comparator, independently derived in the A70 review. Hence the leading order-p part L_eta satisfies |L_eta|<=J+2K, where J bounds the sum over higher supporting orders. This holds for all conjugate tests.

For p>=5, set B=binom(m-3,s-1), U_d=binom(floor(m/d),floor(s/d)). Here m=n/p is odd, s>=7 and 2s+1<=m, so B>0. The order-p leading alternatives in [A60, Section 1](p19-all-sizes-agent60.md), blob 15b1b6d1f3522c58fdd10d241a210fd92fbb4797, are:

* if beta=eta(b) is nontrivial, the only leading zero is a=p and eta(t)=beta^((p-1)/2); outside this resonance some conjugate has |L_eta|>=B/2;
* if beta=1 but eta(t)!=1, some conjugate has |L_eta|>=B/2;
* if both phases are 1, |L_eta|=B |F_p|, where

    F_p=(m-2)[a(a-1)/(2s)+(p-a)(p-a-1)/(2(m-1-s))]-p(p-1).

The nontrivial-beta bound uses the ratio-independent prime triangle diameter of [A30, Section 3](cyclic-ramanujan-contrast-agent30.md), blob 6401d61ff5b354a6e0b06b278bd4f616fccf01be. It is local to the p-quotient, not restricted to cyclic G. For beta=1 and eta(t)!=1, the leading coefficients occupy distinct nonzero slots and a zero slot: i=a (when a<p) gives magnitude pB, or a=p gives consecutive coefficients differing by binom(m-2,s)>=B. Inverse DFT then gives the indicated conjugate bound. The scalar is the same alternating squared-geometric coefficient sum as in A67. Its nonzero magnitude is at least 1/[s(m-1-s)], since a(a-1)/2 and (p-a)(p-a-1)/2 are integers.

## 2. Split the error at order 3p

All higher supporting orders are odd multiples of p, at least 3p. For Q>=dp, the binomial in C_Q is <=U_d, including quotient-one (U_d>=1). To see this, enlarge its row to floor(m/d), then enlarge the bottom to floor(s/d), which is at most half the enlarged row since 2s+1<=m.

The one order which requires a separate estimate is Q=3p. If 3 does not divide n it is absent. Otherwise the 3-primary is cyclic by A69. For fixed order-p eta and each supporting i=3v, 1<=v<p, the order-p part of chi is uniquely determined by chi_p^i=eta and there are exactly two possibilities for its order-three part. This remains true for arbitrary p-primary rank/exponent. Thus the order-3p contribution is bounded by

    J_3 <= 6p(p-1) U_3 <= 2kp U_3.

(The looser second bound suffices.) For every other higher order Q>=5p, count at most n-1 characters, each at most k U_5. Finally E>=3p and 2K<=k(k+1)U_3 by summing k-i+1 over all positive i<=k. We have the uniform bound

    J+2K <= [2kp+k(k+1)] U_3 + n k U_5.                     (4)

No multiplicity assumption on any primary other than the already-forced cyclic 3-primary is used. We also retain the unsplit bound J+2K<=(n+k)k U_3 from A60 (count <=n-1 higher characters and add k(k+1)).

Let R_d=m-3-floor(m/d), T_d=s-1-floor(s/d). Vandermonde yields

    B/U_d >= binom(R_d,T_d).

If m>=200, s>=7, 2s+1<=m, then T_3>=4, R_3-T_3>=8, R_3-7>=m/2; likewise T_5,R_5-T_5>=5, R_5-4>=m/2. These floor inequalities follow by elementary division, and are kernel checked in the accompanying Lean file. Monotonicity toward the middle and the falling-product lower bound therefore give, for 7<=s<=9,

    B/U_3 >= m^4/384,    B/U_5 >= m^5/3840.

For these quotients k<10p, so (4) is strictly less than 120p^2 U_3 + 10p^2 m U_5. If m^4>=100000000 p^2, then

    m^4 > 184320 p^2 = 4*384*120 p^2,
    m^5 > 153600 p^2 m = 4*3840*10 p^2 m.

Each of the two error terms is <B/4, so all nonresonant phase alternatives are excluded. At a=p the scalar is p(p-1)(m-2-2s)/(2s); odd m and 2s<=18 imply |F_p|>=p(p-1)/(2s)>1 for p>=5, hence it too is excluded.

At m^3>=1000000 p^2 there is also strict domination even for a nonzero scalar as small as 1/[s(m-1-s)]>=1/(9m). Indeed

    m^3 > 829440 p^2 = 2*9*384*120 p^2,
    m^4 > 691200 p^2 m = 2*9*3840*10 p^2 m.

Both terms in (4) are then <B/(18m).

For 10<=s<=12 we need not split: T_3>=6 and B/U_3>=m^6/46080. Since m>=200 and k<13p, (n+k)k<14p^2 m. The weakest nonzero scalar signal is >=B/(12m), and m^4>=100000000 p^2>7741440 p^2=14*12*46080 p^2 proves strict domination. This also dominates nonresonant phase signals.

For s>=13 we have T_3>=8, B/U_3>=m^8/10321920, (n+k)k<n^2 and s(m-1-s)<=m^2/4. The condition 4m^4>10321920 p^2 suffices for all scalar and phase alternatives. It follows from m^4>=100000000 p^2.

If n^2>=10000 P^3, then for each p, m^2=n^2/p^2>=10000 p, hence m>=200 and m^4>=100000000 p^2. If n^3>=1000000 P^5, then m^3>=1000000 p^2 and m>=200; the fourth-power threshold follows as well.

Suppose some nontrivial order-p test has nontrivial deleted phase. It must have a=p and the centered target phase. Every nontrivial test annihilating b would then have either a nontrivial-target phase or the nonzero a=p scalar, both excluded by the bounds. Thus there is no nontrivial annihilator, so dim G/pG=1 and b is primitive; the resonance gives p|u and x in pG. Otherwise all order-p tests annihilate b, and must all annihilate t. They give b,t in pG, with F_p=0 at s>=10 or at the stronger mass threshold. This proves Theorem A.

## 3. Exact centered moments for an arbitrary inactive factor

Assume now squarefree exponent and the weaker n^2>=10000 P^3. Each primary is elementary. A primitive primary must be cyclic of prime order, and an inactive primary has actual zero b and t coordinates. If all primaries are primitive, n|u, impossible. Since b!=0, at least one primary is primitive. Their product is A=C_D for odd squarefree D>=3, b_A a generator, D|u and x_A=0, so t_A=-b_A/2. Let H be the product of the inactive primaries; its b and t coordinates are both zero. Its exponent e_H is the product of its distinct prime divisors. We will not assume F_p=0 for its small-quotient primes.

The following exact cancellation works for arbitrary coprime odd D and H, provided b=(1,0), t=(-1/2,0), D|u. It is a direct centered-row argument, related to A30's centered mixed-cyclic method and A102's centered elementary equivalence.

Expand the extended moment without periodizing its index:

    S(eta)=sum_chi sum_(h>=0) (-1)^h binom(n/Q,h)
           sum_(i>=1, chi^i=eta, hQ+i<=k)
           sum_(j=0)^(k-hQ-i) chi(jb-t),                   (5)

where Q=ord chi. This follows by the three geometric denominators in the extended forced count; since Q is odd the common sign is (-1)^h. For eta=(alpha,gamma) with alpha nontrivial on C_D, any supporting chi has rho=chi(b) nontrivial, of odd order f dividing D and Q. Since D|u and t is centered, its j sum is exactly

    (1-conjugate(alpha(b))) rho^(1/2)/(1-rho),             (6)

using the unique square root among f-th roots. The quotient K(rho)=rho^(1/2)/(1-rho) satisfies K(rho^-1)=-K(rho).

Fix primitive alpha on C_D, and sum S(alpha,gamma) over **all** characters gamma of H. Uniformity makes S(alpha,gamma) independent of gamma. For each fixed beta on H, of order d, any supporting chi=(xi,beta) must have xi of order D, and Q=Dd by coprimality. Each unit index i modulo D determines xi uniquely by xi^i=alpha, and contributes once to the gamma sum (gamma=beta^i). Every nonnegative layer cutoff k-hDd is -1 modulo D. The admissible unit indices therefore occur in complete D-blocks; the unit residues i,D-i determine inverse xi, so their K values cancel by (6). Thus the gamma sum is exactly zero for each beta and h, whence S(alpha,gamma)=0 for every gamma. Since alpha(b) is nonreal (odd D>=3), c0+c1 conjugate(alpha(b))=0 with real c0,c1 implies c0=c1=0. In particular **every nontrivial pure-H moment vanishes**.

This averaging is the argument of [A30's centered mixed-cyclic proof, Section 1](centered-mixed-cyclic-agent30.md), blob 8b85a5870bedbe860c9f624de34a364ca538c049. The argument works without cyclic H: beta is simply fixed while summing over the full H-dual. Correction to the first published revision: the real part of (c0+c1 w)/(1-w) is (c0-c1)/2, not (c0+c1)/2; purely imaginary normalized rows alone do not prove the pure-moment vanishing. Complete-block averaging above replaces that invalid step and leaves all theorem statements unchanged.

In any such pure-H moment, supporting chi with nontrivial active character also have zero j sum by (6) with alpha(b)=1. Hence only pure-H chi contribute, and their deleted and target phases are both 1. Let gamma have maximal order e_H. If k<e_H, only h=0 can contribute in (5) and all remaining summands are positive integer row lengths; chi=gamma,i=1 gives k>0. This contradicts S(1,gamma)=0. Thus k>=e_H.

For use below, take any symmetric nonempty set I of indices in {1,...,f-1}, where f|e_H, f>1, and symmetry means i in I iff f-i in I. Set m_f=n/f, s_f=floor(k/f), a_f=1+k mod f, B_f=binom(m_f-3,s_f-1). The contribution summing all i congruent to members of I modulo f for a pure phase-one order-f character cohort is

    T(f,I)=(-1)^s_f B_f [
       (m_f-2)(A_I/s_f + B_I/(m_f-1-s_f)) - f |I| ],
    A_I=sum_(i in I)(a_f-i)_+, B_I=sum_(i in I)(i-a_f)_+ . (7)

This is the scalar formula of [A67, Section 1](composite-exponent-complete-agent67.md), blob 9a9f4af25f7d4175235ba5baed9231f7c1d0b2d8. For clarity, for a single residue i<a_f, combine i+f j with h in (5). The partial sum of (-1)^h binom(m_f,h) over h<=h+j equals (-1)^(h+j) binom(m_f-1,h+j). Summing the resulting affine row length gives (-1)^s_f [(a_f-i)binom(m_f-2,s_f)-f B_f] by the two consecutive alternating binomial prefix identities. For i>=a_f replace s_f by s_f-1 and a_f-i by f+a_f-i; upon factoring (-1)^s_f B_f this gives (m_f-2)(i-a_f)/(m_f-1-s_f)-f. This proves (7); k>=e_H and reduced k ensure s_f>=1, 2s_f+1<=m_f and B_f>0.

## 4. At most one inactive prime, without the low-quotient scalar premise

If H has at least three prime divisors, then for each inactive p, s=floor(k/p)>=e_H/p>=5*7=35. Theorem A forces all their exact scalars to vanish. Choose two inactive primes p<q<P, possible even if P is active. The scalar incompatibility from [A67, Section 4](two-noncyclic-primary-agent67.md) or [A60, Section 3](p19-all-sizes-agent60.md) applies since n>=pqP>(p-1)q^2/4. Briefly, F_p=0 implies a_p in [2,p-1] and

    (na_p-pu)(p-1)(n-2u)=(n-2)(n-p)H_p,
    n | (p-1)u^2-H_p, H_p=a_p(p-a_p).                    (8)

Two scalar primes give n|(q-1)H_p-(p-1)H_q. Each positive term is <n, hence they are equal. Their common ratio C=H_p/(p-1)=H_q/(q-1)>=1 gives from (8) a_p=A+Bp, A=C(n-2)/(n-2u)>C, B=(u-A)/n in (0,1), and the same for q. Substitution yields an upward-opening quadratic in p with negative constant C-A^2, so it cannot have two distinct positive roots. This excludes three or more inactive primes.

Suppose H has exactly two inactive primes p<q, so e_H=pq. We already have k>=pq. At the smaller p the quotient s>=q. If q>=11 then s>=11; if q=7 then p=5 and k>7P>=49 implies s>=10. Thus F_p=0 by Theorem A, regardless of the larger q quotient. In an elementary p-primary, for each unit index modulo p there is exactly one root of an order-p test character. For an order-p test on H, the order-pq roots are supported on the q-multiple grid I_q={q,2q,...,(p-1)q}, with constant positive multiplicity |H_q|-1 per residue. For an order-pq test the only supporting pure-H order is pq, with one root per unit index. By pure-H moment vanishing and (7),

    0=T(p,{1,...,p-1})+(|H_q|-1)T(pq,I_q),
    0=T(pq,(Z/pq Z)^*).

The first T equals (-1)^s B F_p=0, so T(pq,I_q)=0 as well.

These two zeros are incompatible by the strict hinge inequality of A67's composite-exponent proof, Section 3. We give the short argument to show the independence from any prime-direction hypothesis. Put f=pq, a=a_f and let U be its unit grid, I_q the q-multiple grid, I_p the p-multiple grid. Every grid is symmetric, so B_I-A_I=|I|(f/2-a). Dividing (7) by |I| makes its zero condition a strictly increasing affine function of the mean lower hinge A_I/|I|, with identical slope and intercept for all three grids. A zero on U needs 2<=a<=f-2: at a=1 the normalized expression is strictly negative, since (m_f-2)/(m_f-1-s_f)<2; at a=f-1 a zero would imply (m_f-2)(f-2)=2 f s_f, impossible by odd parity; at a=f a zero similarly requires m_f-2=2s_f. For 2<=a<=f-2 the mean lower hinge on the full grid {1,...,f-1} strictly exceeds that on either nonunit grid. For I_q, by reflection take a<=f/2 and write a=q v+w, 0<=w<q. The difference multiplied by 2(p-1)(f-1) is

    (p-1)w(w-1)+(q-1)v[q(p-v)-2w] > 0.

If v=0 then w=a>=2; otherwise v<= (p-1)/2, giving q(p-v)>=3q>2w. The I_p case exchanges p and q. Since p,q are distinct, the full grid is the disjoint union of U,I_p,I_q. Therefore the unit mean exceeds the full-grid mean and both nonunit means. T(f,U)=T(f,I_q)=0 is impossible. No dominance estimate at pq and no finite exception table are needed.

It follows H has exactly one inactive prime p. The exact pure-H order-p moment now directly gives F_p=0 even at low quotient. If some primitive prime q>p existed, then q|u,n, and (8) would give q|a_p(p-a_p), impossible. Thus p=P. We have precisely C_D x F_P^R with b,t,D,u centered as stated, and the cited A102 exact criterion implies R>=2 and the squared foreign-modulus digit restriction. This proves Theorem B. In particular if n is squarefree, R=1 and no candidate exists.

## 5. Evidence, limitations, and next obligation

The new results are the split-cohort inequalities and the lower-mass squarefree-exponent reduction, not the inherited leading triangle identity, A30's centered averaging, or the previously known centered scalar criterion. The proof uses A69's order-three theorem, A30's ratio-independent prime diameter, A60's established k<=7P chain and leading moment identities, A67's scalar incompatibility and hinge identity, and A102's exact centered elementary equivalence. A67's published proof uses prime d and zero complement; the hinge step above only compares two arithmetic grids after our exact centered reduction, and does not import a prime-direction restriction on D.

[Lean 4.36.0-rc2](../sims/SplitPrimeMass23.lean), run with --error=hasSorry -DwarningAsError=true, checks nine universal arithmetic declarations for the strict margins, complementary-index bounds, cube-to-fourth implication and scalar endpoint. Only propext, Quot.sound and (in three lemmas) Classical.choice are reported; no sorryAx. The character-theoretic proof and Vandermonde/unimodality argument are ordinary mathematics, not claimed end-to-end formalized.

For nonsquarefree exponent the inactive alternatives b,t in pG do not yet imply that those actual coordinates vanish, and the primitive alternatives align only their first digit. Thus Theorem A is a reduction, not an all-direction theorem for every mixed group. The next obligations are deep inactive phases and low-mass first layers below n>=100 P^(3/2), together with the unrestricted centered elementary scalar equation. The latter remains a genuine arithmetic residual. No original-problem count is incremented.
