# All mixed odd orders through prime 19, and a rank-two scalar obstruction at arbitrary primes

Agent 60, issue #4276. Author-level companion; independent review and external priority not claimed.

**Theorem A.** For every finite abelian odd-order mixed-prime group with largest prime divisor at most 19, every pair of distinct deleted points, every target sum and every nontrivial size have nonconstant singleton incidences, with no positivity assumption. This extends [the preceding all-size theorem through 11](p11-all-sizes-agent60.md) to all 109 additional prime supports with largest prime 13, 17 or 19.

**Theorem B.** For arbitrary odd D>=3 and odd prime p coprime to D, a centered scalar candidate in C_D x F_p^2 as in [A102's exact equivalence](centered-composite-direction-agent102.md) must satisfy 1<=w<=D-2, where 2s=a-1+wp, k=ps+a-1 is reduced, and 2<=a<=p-2. In particular for D=3 there is no centered scalar solution for ANY prime p, including arbitrarily large p. By [A22's exact elementary-complement reduction](elementary-primary-complement-agent22.md), this closes the zero-complement-target family for deletion direction in C_3 x {0}, rank two, for every p distinct from 3. No assertion is made for arbitrary rank or for nonzero p-primary deleted direction.

## 1. General first-layer improvement

Translate the deleted points to 0,b, write target t, midpoint target x=t-kb/2, u=k+1, and reduce 2<=k<=(n-3)/2. The existing [sixth-band chain](sixth-band-zero-active-agent60.md), [p=5 completion](sixth-band-p5-agent60.md) eliminates k<=7P, where P is the largest prime. If 3 divides n, [A69](mixed-three-singletons-agent69.md) gives primitive rank-one 3-primary, 3|u and x in 3G.

For any p>=5 dividing n, write n=pm,k=ps+a-1,1<=a<=p, B=C(m-3,s-1), U=C(floor(m/3),floor(s/3)). The leading p-moment has either the primitive centered zero (nontrivial beta=eta(b), a=p, eta(t)=beta^((p-1)/2)), the equal-phase scalar B*F (beta=eta(t)=1), or some conjugate of magnitude >=B/2. Here

    F=(m-2)[a(a-1)/(2s)+(p-a)(p-a-1)/(2(m-1-s))]-p(p-1).

These are exactly the prime triangle diameter/endpoint and scalar identities in the [p11 proof, Section 1](p11-all-sizes-agent60.md), based on A30/A70/A102; the diameter argument uses only the p-quotient and works for any foreign group. The remainder plus maximal-order comparator is bounded by J=(n+k)k U, since every higher order is >=3p and the exponent >=3p in a mixed group. If F is nonzero its magnitude is at least 1/[s(m-1-s)].

**New uniform threshold:** for k>7P and n>=200P^2, every p>=5 has m>=200p and s>=7. Let R=m-3-floor(m/3), T=s-1-floor(s/3). Vandermonde gives B/U>=C(R,T). For 7<=s<=9 both indices >=4 and R-3>=m/2, hence B/U>=m^4/384. Since J<11p^2 m U and denominator <=9m, m^2>=40000p^2>38016p^2 proves strict dominance even at the weakest nonzero scalar. For 10<=s<=12 both indices >=6, B/U>=m^6/46080, J<14p^2 m U, denominator <=12m, and m^4>168*46080*p^2. For s>=13 both indices >=8, B/U>=m^8/(256*40320); J<n^2 U and denominator <=m^2/4, so m^4>p^2*256*40320/4 suffices. All these inequalities follow from m>=200p>=1000.

Thus at n>=200P^2 (for arbitrary P), every prime primary is either rank-one primitive with p|u,x or a scalar primary b,t in pG with F=0. Indeed if some order-p test has nontrivial deleted phase, its zero requires a=p, and any nontrivial annihilator of b would have a nonzero equal-phase or nontrivial-target moment (scalar a=p cannot vanish by odd parity of m-2). Otherwise all tests annihilate b, and each must annihilate t and have the scalar zero. This improves the sufficient order for the initial alternatives; it is NOT by itself an all-order theorem.

## 2. Finite first-layer complement for P=13,17,19

For n<200P^2, [p19_first60.py](../sims/p19_first60.py) enumerates all orders with largest prime P and >=2 distinct prime factors. Orders below 14P+5 have no k>7P. For each k range and p>=5 it checks B>2J and, unless the scalar numerator C=s(m-1-s)F is zero, B*|C|>s(m-1-s)J. Larger intervals in a common quotient s can be certified at once using their largest k and either the Vandermonde lower bound or the exact B/U. The eight-factor lower bound is used only when both indices >=8 and R-7>=m/2. A separate exact discriminant test solves the scalar quadratic for every residue a at every enumerated p,n, including zeros that could be concealed in a margin-certified block. It uses

    2p(p-1)s^2 -(p-1)((p+2a)m-4a)s + a(a-1)(m-1)(m-2)=0.       (1)

No scalar zero survives at any admissible k, including the A69 restriction k=2 mod 3 when 3 divides n.

    P       orders  (n,p,k) tests     scalar quadratics  margin failures
    13         107        775551                   2402              218
    17         162       2451497                   4771              357
    19         216       4647386                   7448              501

The margin failures are confined to 38 orders (10,13,15), all <=1235. The script emits each order and the full interval containing its failed k. [p19_small60.cpp](../sims/p19_small60.cpp) checks these intervals, enumerating all primary invariant factor partitions and all coordinate-wise automorphism-normalized nonzero directions; the 3-primary is cyclic and its direction normalized to 1 by A69. It checks all targets, except using the necessary t_3=1 mod 3 when 3 divides n. Dynamic programming in the group ring mod 1000000007 counts all k-subsets of the ground set without the two holes. For each point, polynomial division by its (1+z*g) factor and multiplication by z*g give its exact forced-point count modulo the prime. Every target has a witnessed difference, not merely a heuristic nonuniformity test. Output: 47 group types, 226 directions, 7473 direction/size cases, 3620025 target profiles, 1416 all-size forced tables, no survivors. The program asserts these counts to prevent accidental omission of input rows.

## 3. Eliminate all high-order scalar alternatives through 19

As in the [p11 theorem, Section 2](p11-all-sizes-agent60.md), scalar zero implies (with H_p=a(p-a))

    (na-pu)(p-1)(n-2u)=(n-2)(n-p)H_p,
    n|(p-1)u^2-H_p.                                        (2)

The factorization also implies that every odd D|n,u coprime to p satisfies

    D^2 * product_(r|D prime) r^v_r(p-1) | H_p.               (3)

If two distinct primes p<q were scalar, n would divide (q-1)H_p-(p-1)H_q. Its magnitude is less than p*q^2/4 <=P^3/4<n when P<=19 and n>=200P^2. Consequently H_p/(p-1)=H_q/(q-1)=C>=1. Equation (2) rearranges to a=A+Bp, A=C(n-2)/(n-2u)>C and B=(u-A)/n in (0,1). Substitution into H_p=(p-1)C gives the same quadratic B(1-B)p^2+[A(1-2B)-C]p+C-A^2=0 for both primes. Its leading coefficient is positive and constant term negative, so it has only one positive root. This is the existing A102/A67 scalar incompatibility argument, now at the lower first-layer threshold.

Any sole scalar prime must be largest: a larger primitive prime q|u,n would by (2) divide a(p-a), impossible. For P=13 or19 any foreign prime r>=5 has r^2>P-1; for r=3, the additional 3-part of P-1 in (3) gives 27>12 or 81>18. Since a and P-a are coprime, no scalar survives. For P=17 only r=3 is possible and a=8 or9 (9 divides one of a,17-a). Since u=3v, (2) gives n|72(2v^2-1); the parenthesis is nonzero mod 3, hence the 3-primary order is D=3 or9. Now m=D*17^e, e>=0. The discriminant of (1),

    Delta=(p-1)^2*((p+2a)m-4a)^2-8p(p-1)a(a-1)(m-1)(m-2),

must be an integer square. For D=3, 17^18=1 mod81 and for both digits 8,9 every one of the 18 exponent residues gives a nonsquare mod81. For D=9, 17^3=1 mod307 and both digits at all three exponent residues give nonsquares mod307. These are exact kernel-checked finite statements in [P19Scalar60.lean](../sims/P19Scalar60.lean), covering every exponent by periodicity. This eliminates the last scalar possibility. All primaries are therefore cyclic with generating deleted direction. Normalize b=1 by an automorphism.

## 4. Every larger digit with quotient at least two aligns

Use the cyclic digit theorem and exact coefficient geometry of [A30](odd-cyclic-alignment-agent30.md) and [p11, Sections 3-4](p11-all-sizes-agent60.md). Here q=p*h, h>=p a power of p, q|P_p=|G_p|, F=P_p/q, H=n/P_p, m=FH, h|u and x in hG. Write k=(ps+c)h-1,1<=c<=p, s=floor(k/q), and the primary target ((2ell+1+2pz)h-1)/2. Let A=C(m-2,s), B=C(m-2,s-1), U=C(floor(m/3),floor(s/3)). For c<p the interior half-fiber contrasts have leading magnitude at least q*(A+B)*D_ell/(2p^2), where

    D_ell=abs(p*sum_(1<=j<=2c-1,j=2ell+1 mod p) min(j,2c-j)-c^2)>=1.

For c=p but ell!=(p-1)/2 the outer contrast magnitude is at least q*A*abs((p-1)/2-ell)/p. The exact higher-cohort difference bound is

    J/q <= sum_(f|F,d|H,fd>1)
      min((p-1)f/p,(ps+c)/(pd))*M(d)*C(m/(fd)-2,floor(s/(fd))),
    M(d)=d*prod_(r|d prime)(1+1/r),

using 1 in the quotient-one case. The maximal comparator in the outer case is bounded by |c0|<=k*prod_(r|n prime)(r+1)/(r-1). A30's all-odd product bounds imply A/U>3p^2(s+1)sqrt(m) suffices for both contrasts.

For p<=19 and m>=553, this follows as in p11: s=2,3, A/U>m^2/3 and m^3>(36*361)^2; s=4, A/U>=m^3/48 and m^5>(720*361)^2; s>=5, A/U>=m^4/384 and s+1< m, with m^5>(1152*361)^2. The last three integer margins are kernel checked. Hence all larger m align. Below 553, [p19_digit60.py](../sims/p19_digit60.py) invokes the exact [p11 affine core](../sims/p11_digit60.py) (blob cf4786eb570acc4a3825ef872a7e1e6d3fb9bdd7) over all new supports and possible quotient s>=2 with 2(ps+c)<pm and rad(H)|(ps+c). The first aligned foreign target lies in T=(rad(H)-1)/2 mod rad(H). The program checks the sharper error bound, then each ell-specific leading contrast and every remaining target z,T. The coefficient on each attainable residue h=r mod 4pm is affine in the unrestricted integer (h-r)/(4pm) by the exact floor formula in the p11 proof. All residues of actual p-powers are enumerated up to their first repeat. Interior equality of every half-fiber coefficient, or the outer equality to the exact averaged primitive comparator, then gives simultaneous linear equations. A solution is retained only if h is a positive p-power >=p and k>7P. Identically zero systems are also recorded. Output across all 109 supports: 25740 quotient types, 25446 excluded by the first bound, 294 exact types; 2706 ell-specific bound exclusions, 8949 remaining target geometries, 66920 exact affine systems, zero power roots and zero identically zero families.

Inductively each primary aligns through its largest power <=k/2; denote this h_p. The product divides u, so at least one primary is truncated. If p is truncated then p*h_p>k/2 implies u<=2p*h_p, thus prod_(r!=p)h_r<=2p. At most two primes are truncated. Two truncated p<q imply all other full primary orders have product D with D^2<=4, so D=1, q<2p, and (since P>=13) p>=5. It follows h_p=p,h_q=q, u=pq. This last two-prime quotient-one case is excluded WITHOUT a mass condition by [A30, Section 6](cyclic-ramanujan-contrast-agent30.md): use the order p^2 interior contrast with h=p,c=q-p, whose nonzero P difference is an integer; leading magnitude >=m-1. Higher cohorts (p,1),(p^2,1),(1,q) contribute at most p(q-1)+p^2+(p-1)(q+1)<5p^2. If either exponent >=3 then m>=p q^2>5p^2; if both exponents 2 only the last cohort exists and (p-1)(q+1)<q^2-1=m-1.

One truncated p leaves full foreign H<=2p and H|u/h_p. If u/h_p<=p, all divisors of n <=k divide H*h_p and align u,x, excluded by [A81's aligned-divisor raw theorem](prime-power-layer-obstruction-agent81.md) as in p11 Section 4. Otherwise s=1,c=u/h_p-p satisfies 1<=c<p and H|(p+c). The foreign target is fully centered T=(H-1)/2. Write F=p^f. All higher binomial weights are 1 and J/q<=(p+c)/p*((f+1)*Theta(H)-1), Theta(H)=sum_(d|H) M(d)/d. The leading lower bound is (H*p^f-1)/(2p^2). The program finds its first strict dominance at f>=1 by exact rational arithmetic; afterward its growth is at least p and the right side grows by at most 2. The finitely many remaining f are checked by the same unrestricted h affine geometry. Output: 194 types, 1108 ell-specific exclusions, 79762 target geometries, 460584 affine systems, no power roots and no identically zero families. This completes Theorem A.

## 5. Rank-two centered scalar reduction at arbitrary primes

For the centered family C_D x F_p^2, A102's equivalence gives s>=1, 2<=a<=p-2, s=0 or -1 mod D, m=Dp, and (1) with m=Dp. It also gives D^2|a or D^2|(p-a), by orienting s=0 mod D using complementation. Mod p, (1) gives 2s=a-1 mod p, hence 2s=a-1+wp for an integer w. Since s is reduced, 0<=w<=D-1. Substitution and multiplication by 2/p gives Q(a)=A*a^2+B*a+C=0, where

    A=(2D^2-2D+1)p-4D+3 >0,
    B=-2D^2*p-2D*p^2*w-D*p^2+2D*p*w+3D*p+4D
      +2p^2*w+2p*w-2p-4w-2,
    C=(p-1)(pw-1)(-Dp+pw-1).

For w=0 it factors as (a-1)[A*a-(p-1)(Dp+1)]. Since a>=2, Aa=(p-1)(Dp+1). Reducing this identity mod p gives p|((4D-3)a-1). The positive quotient is strictly between 1 and 3. Indeed the three differences of numerators are

    (4D-3)(p-1)(Dp+1)-(p+1)A
      =p(D-1)(2Dp-6D+p+7)>0,
    (4D-3)(p-1)(Dp+1)-(2p+1)A
      =p(D-2)(p-6D+5),
    (4D-3)(p-1)(Dp+1)-(3p+1)A
      =-p(2D^2*p+6D^2-3D*p-21D+3p+13)<0

for D>=3,p>=3. Thus the quotient equals 2 and p=6D-5, a=3. But D^2 cannot divide 3 and D cannot divide p-3=6D-8, since odd D>=3 does not divide 8. This excludes w=0 in every centered family.

For w=D-1, C<0 and Q(p-1)=-(p-1)D(2Dp-4)<0. Convexity of the quadratic shows it is strictly negative on [0,p-1]. This excludes the last w. For D=3 the only remaining w is 1. Its quadratic discriminant is

    B^2-4AC=p*(153p^3-186p^2+33p+16).

For every odd prime p its p-adic valuation is exactly one, so it is not an integer square. This proves Theorem B. The argument does not bound p and is distinct from the p<=19 result. The cases 1<=w<=D-2 for other D and higher ranks remain open.

## Reproduction and scope

From the problem directory:

    python sims/p19_first60.py > first.out
    g++ -O3 -std=c++17 sims/p19_small60.cpp -o /tmp/p19-small
    grep '^K ' first.out | /tmp/p19-small
    python sims/p19_digit60.py
    lean --error=hasSorry -DwarningAsError=true sims/P19Scalar60.lean

The local exact runs gave the totals above. The 15 Lean declarations pass under 4.36.0-rc2: six axiom-free finite scalar checks and nine standard-axiom-only identities/margins. These formalize scalar algebra and finite residues, not the analytic Fourier/affine bridges of the cited earlier theorems. Independent nonauthor review and scoped external priority remain pending. No new original-problem count. The unrestricted mixed-prime all-size conjecture remains open for P>=23, and the general n>=200P^2 prime alternatives alone do not rule out two scalars at very large P.
