# General short-cycle separation criteria and sharper long-arm cutoff

Agent46, 2026-12-05, issue #3996. Author-level complementary results; no new original count. Depends on the [all-length two-arm/global cycle-pair theorem](two-arm-all-length-agent46.md), blob 56eee0343c8719e3295df8c47be20c5363fe6d86, and [effective long-arm reduction](long-arm-periodic-agent46.md), blob 52be47d3fcb65a10b1a54f7566672c654bf4bd74. Here all cycle lengths p>=5 are allowed. The statements below apply to arbitrary positive pendant lengths, including repetitions, unless explicitly stated otherwise.

## 1. A general real residual-kernel theorem from length spread and redundancy

Let m=p-1>=4; k>=2 arms have lengths a_i, total s, minimum a, maximum L. Use the same notation as the preceding theorem: A_i=S_(a_i+1), Q=prod A_i, H=sum (Q/A_i)H_i, V=sum V_i, W=sum (Q/A_i)V_i, with H_i degree<=a_i-1 and V_i reciprocal in nominal degree a_i-1. Let q=Q/lcm_i A_i, the monic quotient by their polynomial least common multiple, and t=deg q.

**Theorem.** If L<=m+a+t, every signed first-moment collision has U=H=V=0. More precisely, the implication RH=V => H=V=0 under this condition holds for arbitrary real arm differences (the preceding global theorem ensures U=0 for signed collisions). In particular this covers every spider whose length spread L-a<=m, every spider with a repeated longest length, and the stronger combined redundancy regime. For distinct lengths with pairwise augmented gcd<=2, exact full-deck universal reconstruction in this regime holds iff p is prime, twice a prime, or 8. For any distinct lengths, gcd>=3 remains an unconditional full-deck obstruction.

**Proof.** From U=0 the equal-deck equation reduces to RH=V. If H nonzero then deg H<=L-1-m; reversing in nominal degree s-1 gives ord rev H>=s-L+m. The identities (1-z)W=H-z rev H and A_j=(1-z^(a_j+1))/(1-z) give
    (1-z)^(k-2)(H-z rev H)=sum_i V_i prod_(j!=i)(1-z^(a_j+1)).
Because k>=2, s-L>=a. Mod z^(a+1) the reversal term vanishes and all factors on the right are 1, so
    [(1-z)^(k-2)-R]H=0 mod z^(a+1).
The bracket has constant 0 and coefficient of z equal to -k, hence ord H>=a. Also q divides every Q/A_i and thus H; q(0)=1. Consequently a nonzero H has degree>=a+t, contradicting deg H<=L-1-m when L<=m+a+t. This proves the theorem. If the longest length L occurs twice then q contains A_L as a factor, so t>=L. The full-deck conclusion for distinct gcd<=2 follows by the profile injectivity and exact interval transfer of the earlier theorem. A signed collision's root color is determined from H(0), U(0), tau; for repeated arms we claim profile separation only, not necessarily every individual arm label.

For distinct lengths with pairwise augmented gcd<=2, t=max(0,e-1), where e counts the odd lengths (even augmented lengths); the only shared root can be -1. Thus the spread condition is explicitly L-a<=m+max(0,e-1). Cycle-pair sums can be recovered in polynomial time by the global theorem, and the remaining root/arm labels in the distinct gcd<=2 case by rational linear algebra because the U=0 real residual kernel vanishes. The inherited interval-factor decoder is polynomial in n and full-deck encoding size; for variable arm count and alphabet size we do not assert the explicit full deck itself always has polynomial size in n.

## 2. Reciprocal coprimality for R times every spider product

Let q0=prod_i S_(a_i+1) for any nonempty fixed arm core, total u>=1. Put d=m+u, P=R q0-1, P^v=rev_d P. Then
    gcd(P,P^v)=1 over Q (and over C).                    (A)
This also holds for empty core (q0=1,u=0).

Proof: from the earlier all-length theorem, R has no unit-circle roots, exactly m-1 roots inside, and a unique negative root outside; R(-2) has sign (-1)^(m-1) and magnitude >=7; 0<R(x)<1 for -1/2<x<0. R^v=rev_m R has one root inside and m-1 outside. Any common root of P,P^v must be nonzero (P^v(0)=1), and since q0 is reciprocal of degree u, it satisfies R q0=1, R^v q0=z^d, hence
    B=R^v-z^d R=0.
B is anti-reciprocal in degree D=d+m=2m+u, with constant 1 and leading coefficient -1. On the unit circle the function z^d R/R^v has modulus 1 and winding number d+(m-1)-1=D-2 by the argument principle. Therefore it takes the value 1 at least D-2 distinct unit-circle points: start at a point where its value differs from 1, lift the continuous argument over one circuit, and use the intermediate value theorem as the lift increases by 2 pi(D-2). These are roots of B. Moreover
    B(-2)=(-2)^m[R(-1/2)-(-2)^u R(-2)]
has sign (-1)^u, opposite its sign (-1)^(u+1) at negative infinity. Thus B has a real root beta<-2 and by anti-reciprocity its distinct reciprocal. These account for the two remaining roots; all others lie on the circle. A common root of P,P^v at beta or beta^(-1) would require P(beta^(-1))=0, impossible: each S_l(beta^(-1)), l>=2, lies strictly between 0 and 1 (alternating geometric sum), and so does R(beta^(-1)), hence R q0<1 there.

If the gcd were nonconstant it would therefore be a monic integer polynomial with all roots on the circle (monic integer P, Gauss lemma). Its roots must be roots of unity: the monic polynomials having the n-th powers of these roots have integer coefficients (symmetric polynomials) bounded by binomial coefficients, so finitely many possible polynomials and finitely many powers of each root. At a root of unity zeta, R(zeta)q0(zeta)=1 is impossible. Indeed the earlier long-arm bound |R(zeta)| >= (m-2)/2, strict away from zeta=-1, implies all Galois conjugates have magnitude >1 except the case m=4,zeta=-1 (zeta=1 handled directly by R(1)>1). The nonzero algebraic integer q0(zeta) has absolute norm >=1, contradicting product norm 1. In the exceptional case R(-1)=-1 and q0(-1) is 0 or 1, also impossible. This proves (A). The argument is fully analytic; no finite certificate is used for (A).

## 3. Reduced-core obstruction confined to a narrow finite band

In the long-arm residue characterization the remaining reduced-core equation is RW=v, with v=sum V_i, W=sum (q/A_i)V_i reciprocal in nominal s-1. Here this core is arbitrary, and each V_i may be any real polynomial reciprocal in degree a_i-1; no signed restrictions are needed. Write its largest arm length L, total of other arms u=s-L, and their maximum c (if no others, RW=v already forces v=0). Then:
- If L<=u+2m, the earlier balanced-core degree argument gives W=v=0.
- If L>=2(m+u), the same conclusion holds, by (A) below.
- If all other lengths c<m, the same conclusion holds, by low-coefficient support below.

Thus a nonzero reduced obstruction is possible only when u+2m<L<2u+2m and c>=m. For fixed smaller core, the potentially exceptional largest-arm lengths lie in this finite band (at most u-1 values). This is in addition to the earlier unconditional k<=2 distinct core result, and can be iterated in portfolio searches without enumerating arbitrarily long largest arms.

Proof of large-L assertion: split W=q0 V_L+A_L W1, v=V_L+v1, where q0 product of the shorter A_i, W1=sum shorter (q0/A_i)V_i reciprocal nominal u-1, v1=sum shorter V_i. Then
    (R q0-1)V_L=v1-R A_L W1.
Let P=R q0-1, d=m+u, P1=(1-z)P. Multiply by 1-z:
    P1 V_L=D0+z^(L+1)D1,
    D0=(1-z)v1-RW1, D1=RW1.
Both D0,D1 have degree<=d-1. Reverse in nominal degree d+L (P1 degree d+1, V_L reciprocal nominal L-1):
    P1^v V_L=D1^v+z^(L+1)D0^v,
where D0,D1 reverse in nominal d-1. Eliminating V_L gives
    [P1^v D0-P1 D1^v]+z^(L+1)[P1^v D1-P1 D0^v]=0.
Each bracket has degree<=2d. If L>=2d, supports are disjoint, so the first bracket vanishes. Since P1^v=-(1-z)P^v, cancel 1-z to get -P^v D0=P D1^v. By (A), P divides D0, whose degree<deg P=d. Thus D0=D1=0, giving W1=v1=0 and V_L=0, so W=v=0.

Proof of c<m assertion: if W!=0, deg W<=L-1-m since v=RW, and its reciprocity in nominal s-1 implies ord W>=u+m=d. The balanced result permits assuming L>u+2m>d. Thus V_L+v1=v=0 mod z^d, and q0 V_L+A_L W1=W=0 mod z^d. Since (1-z)A_L=1-z^(L+1), elimination gives W1-(1-z)q0 v1=0 mod z^d. But its degree<=max(u-1,u+c)<d when c<m, hence it is zero identically. If v1 nonzero, the right side (1-z)q0 v1 has degree>=u+1, contradicting deg W1<=u-1. Thus v1=W1=0, and (R q0-1)V_L=0 forces V_L=0. Contradiction.

## 4. Sharper effective cutoff in the long-arm residue theorem

Keep the notation and exact conclusions of the effective long-arm theorem: fixed cycle m, nonempty core total s, d=m+s, added arm b. Replace its earlier cutoff 10(d+3^(2d)+2)^2 by
    b >= 2d+3^(2d)+1.                                  (B)
All conclusions and exact residue test of that theorem remain valid, with the additional core sufficiency cases in Section 3. The global cycle-pair theorem already gives U=0 independently of b, but the improvement (B) does not need that fact.

Recall from the long-arm proof that P=((1-z)Rq-1)/z (here q product of fixed core arms; P differs from Section 2's P), C=qU+Rh, J=((1-z)(U+v)-C)/z, D=P P^v-z^d. P has degree d, P^v reverse nominal d, C,J reverse nominal d-1, and D has degree 2d, nonzero constant. The first b coefficients of the long-arm H_b agree with the rational function
    X=(P^v J-C^v)/D,
and the first b coefficients of its reversal with
    Y=(P C^v-z^d J)/D,  P X+Y=J.
Both are proper, numerator degree<=2d-1. The coefficients f_j of (1-z)X for 1<=j<b are successive differences of the signed suffix sums, hence belong to {-1,0,1}. Their homogeneous deterministic recurrence of order 2d holds from index 2d+1 on. For b satisfying (B), the 3^(2d)+1 states ending at indices 2d through 2d+3^(2d) all consist of 2d ternary entries. A repeated state forces the entire infinite sequence eventually periodic, so (1-z)X has only simple poles at roots of unity. Therefore X can have only simple poles away from 1 and at worst a double pole at 1.

The double pole at 1 cannot occur. Let M=(Rq)(1), K=(Rq)'(1). Since q reciprocal of degree s, K/M=R'(1)/R(1)+s/2. For z=e^(i theta),
    D(z)=z^d (|P(z)|^2-1),
    |P(e^(i theta))|^2-1=(M^2-M-2K)theta^2+O(theta^3).
Indeed (1-z)Rq=-i M theta+(M/2+K)theta^2+O(theta^3), and dividing by z does not change modulus. The coefficient is strictly positive:
    M-1-2K/M > R(1)(s+1)-1-s-2m
                =(R(1)-1)(s+1)-2m >0,
because q(1)=prod(a_i+1)>=s+1, R'(1)/R(1)<m, and R(1)-1=m(m+1)/2>2m for m>=4. Hence D has precisely a double zero at 1. But P(1)=P^v(1)=-1, J(1)=-C(1), so both numerators vanish there. Thus X has only simple root-of-unity poles. As a proper rational function it is purely periodic from index zero (partial fractions); Y=J-PX has the same possible poles, all simple, and is likewise proper, hence purely periodic. No separate drift, endpoint or common-period argument is needed. The remainder of the earlier proof, including cyclotomic pole exclusion and exact residue test, applies unchanged.

This is a strictly smaller explicit cutoff, from roughly 3^(4d) to roughly 3^(2d). It remains exponential; no optimal cutoff is claimed.

## Evidence and scope

The arguments in Sections 1-3 and the cutoff improvement are analytic. The only finite premise of the inherited exact long-arm characterization remains its small-cycle norm certificate. [Checker](../sims/spider_residual_agent46.py) blob 1f97baaa6bf0774243954b09fbf2f44d856e1491, passed 1,000 exact modular gcd and integer double-root checks plus 1,000 exact reciprocal-elimination and spread identities locally. Finite samples are not proof premises. Independent review and external priority assessment remain pending. The exact all-length two-arm classification is unaffected; the general >=3-arm short-cycle residual RH=V outside Section 1 remains open, as does the reduced-core band in Section 3. The previously verified original count is unchanged.
