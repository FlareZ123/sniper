# Constant-size eventual exact maximum for every positive integer Zagreb power

Agent49, 2026-12-13. Author-level strengthening of the [second-order theorem](diameter-second-order-agent49.md) and [eventual four-slot structural theorem](diameter-eventual-exact-agent49.md), exact dependencies a1419d0d22680baf84fa2b61638a8a5de02e1ef5 and 989d8ccc4106fd6d6d2aca36e460da0f3d9579b7. Independent review and external priority requested. No new numbered original count.

## Statements

Fix an integer a>=1. Let A_a(r,D) be the maximum of sum_{uv in E}|deg(u)^a-deg(v)^a| over simple connected graphs of order D+1+r and diameter D>=3. For each fixed a, the following formulas hold for all sufficiently large r, uniformly in D. The existence of the threshold follows from the structural theorem and the strict comparisons below; no numerical threshold is asserted.

**For every positive integer a, A_a(r,D) is independent of D throughout D>=4 for sufficiently large r.** The previous structural theorem gave D>=5 for general real a and D>=4 for a=1. The new formulas require at most four exact integer score evaluations, with candidates specified by unique real algebraic roots. The original source asks for bounds; this is a stronger eventual exact companion, not a separate source question.

The a=1 formula is the already established explicit formula in the structural theorem.

### Square power a=2

Put M=r+2 and e=0 if D=3, e=1 if D>=4. Define the quartic

    L_e(z)=z(M-z)(M^2-z^2)+z M^2-z^3/4-e(z^2/4-z/2).

Let zeta be the unique root of L_e'(z)=0 in (0,M/2). The explicit derivative is

    L_e'(z)=M^3-2z M^2-3z^2 M+4z^3+M^2-3z^2/4-e(z/2-1/2).

Set delta_0(z)=3z/4 for odd integers z, and 0 for even z; delta_1(z)=(z+3)/4 for odd z, and 0 for even z. Then

    A_2(r,D)=max_{z in {floor(zeta),ceil(zeta)}} [L_e(z)-delta_e(z)].

A maximizing graph in the four-slot family has k=z-2 high vertices, all lows attached precisely to the two middle positions, and no low outer attachments. The high split is balanced; if D>=4, use exactly one nonempty tail on the smaller high group, and use ceil(k/2) for the other group.

### All integers a>=3

Let x be the unique maximizer of F(x)=x(1-x)(1-x^a) on [0,1], y=1-x. Define t as the unique root in (x/2,x) of

    (a+1)(x-t)^a/(y+t)^(a-1)+(a-1)y-(a+1)t=0.

For these exponents the sharp second-order coefficient in the preceding theorem is the gain branch, uniquely attained up to reflection: the outer slot of high mass t is saturated by lows, the other outer high mass is w=x-t, and both middle high masses equal x. In particular the previously implicit coefficient is explicitly specified by these two unique scalar roots:

    B_a=2P(x)+x-(x-t)^(a+1)+(y-t)(y+t)^a-(a+1)x^a y,
    P(h)=h(1-h^a).

Use M=r+2, e=0 or 1 as above. Write

    W(z,j)=z(M-z)(M^a-z^a)+(3z-M-2)M^a-z^(a+1)
           +(M-2z+j+2+e)(M-j+e)^a-j^(a+1)-e.

For z in a fixed sufficiently small scaled neighborhood of xM, put A=M-2z+2+e, B=M+e and define j(z) by the unique root, interior to (2,z-2), of

    B-a A-(a+1)j-(a+1)j^a/(B-j)^(a-1)=0.

For sufficiently large M this root exists throughout the neighborhood. Let zeta be the unique root near xM of

    (M-2z)(M^a-z^a)-a z^a(M-z)+3M^a-(a+1)z^a-2(M+e-j(z))^a=0.

Then the exact maximum is

    A_a(r,D)=max W(z,j),
    z in {floor(zeta),ceil(zeta)},
    j in {floor(j(z)),ceil(j(z))}.

The roots can be specified by isolating real algebraic roots (clear the positive denominators); floating root finding is not part of the proof. There are at most four integer scores. The construction realizing W uses k=z-2 highs, a small group of v=j-1 highs at the unsaturated outer, and k-v highs at the saturated outer. Every low attaches to the saturated outer and the far middle slot (J=1010 in order 0,1,2,3). When D>=4, put the entire tail at the saturated outer. The alternative J=1110 with k-1 highs and the same v has identically the same score. Reflecting gives equivalent choices.

## 1. Scalar phase for integer powers

Recall the scalar optimization from the second-order theorem:

    B_a=max_{0<=t<=x} [2P(x)+P(t)+P(x-t)+max(0,G(t),G(x-t))],
    G(h)=(y-h)(y+h)^a+h^(a+1)-(a+1)x^a y.

The branch without a gain has unique maximum 2P(x)+2P(x/2), by strict concavity of P. By reflection it suffices to compare one gain branch. Its variable part is

    Q(t)=P(t)+P(x-t)+G(t)
        =x-(x-t)^(a+1)+(y-t)(y+t)^a-(a+1)x^a y.

Its derivative divided by the positive (y+t)^(a-1) is

    R(t)=(a+1)(x-t)^a/(y+t)^(a-1)+(a-1)y-(a+1)t.

This is strictly decreasing. At t=x/2 it is positive for a>=3, since (a-1)y-(a+1)x/2 > [(a-1)-(a+1)/2]x >=0. At t=x, R(x)=a(1-2x)-1<0. To see the last inequality, put q=y/x; stationarity says

    (1-1/q)((q+1)^a-1)=a.

The left side is strictly increasing for q>1. At q0=(a+1)/(a-1) its value is (2/(a+1))*((2a/(a-1))^a-1)>a, since 2^a>=1+a(a+1)/2 for integers a>=2 (base a=2, immediate induction). Therefore q<q0, equivalently a(1-2x)<1. This proves unique t in (x/2,x).

It remains to show that this gain maximum strictly beats the no-gain branch for every integer a>=3. At t=u x, normalize the difference by x^(a+1):

    [Q(ux)-2P(x/2)]/x^(a+1)
      = D_a(q,u)=(q-u)(q+u)^a-(1-u)^(a+1)-(a+1)q+2^(-a).

Take u=2/3. For q>=1 its q-derivative is

    (q+2/3)^(a-1)[(a+1)q-(a-1)*2/3]-(a+1)>0.

Indeed at a=3 the lower bound is (5/3)^2*(8/3)-4>0; for a>=4 use (5/3)^(a-1)>3 and the bracket >=(a+5)/3. For a=3,4,5 respectively, the stationarity expression evaluated at q=4/3,6/5,9/8 is strictly smaller than a, while D_a at that q and u=2/3 is strictly positive. These six exact rational inequalities are checked by positive-denominator integer cross multiplication in IntegerPower49.lean. Thus D_a at the actual q is positive. For a>=6, already at q=1,

    D_a(1,2/3)=(5/3)^a/3-(a+1)+2^(-a)-3^(-a-1)>0.

The first difference is positive because 5^6>7*3^7, and multiplication by 5/3 preserves the strict inequality (5/3)(a+1)>a+2. The remaining difference is positive. This covers all integer powers >=3, with no numerical optimization in the proof. Hence the gain branch strictly dominates, and its maximum is unique up to reflection. Since the no-gain part at any t is bounded by the balanced maximum, G(t)>0 at the gain optimum; G(x-t)<G(t) because the other reflected branch has its unique maximum at x-t rather than t.

For a=2 the previous scalar proof is strict: the negative discriminant bounds every positive gain branch strictly below the balanced maximum; at t=x/2 both gains are strictly negative (x<2/5). Consequently its equality limits have no outer low attachments. For a>=3 equality forces the low-saturated outer described above. The middle low masses can still be either zero or y because G(x)=0; the integer pattern comparisons below settle them.

The prior eventual structure theorem gives exact high triples, one common low subset J, and tails, for all sufficiently large r. Its equality analysis shows convergence of the normalized k,s to the scalar maximizing masses and that any included low slot must have a nonnegative gain. Applying this to any sequence of maximum graphs (and reflecting the path for a>=3) excludes all patterns other than J subset of {1,2} for a=2, and J containing 0 but not 3 for a>=3, once r is sufficiently large. This is a finite-pattern subsequence argument, uniform in D. Both high groups are linear in r, so reducing a group by one is feasible in all subsequent comparisons.

## 2. Exact pattern reduction for a=2

Suppose no outer low attachments, m=|J| in {0,1,2}, z=k+m, q=r-k, and M=r+2. The selected middle degree is M; unselected middle degree is k+2. The two outer degrees are smaller than either middle for large r, and the low degree z<=M. For tail indicators e0,e3, put

    C(k,s,e0,e3)=(s+1-e0)(s+1+e0)^2
                  +(k-s+1-e3)(k-s+1+e3)^2+e0+e3.

Summing outside, cross, path and tail edges gives exactly

    W_m(k,s)=z q(M^2-z^2)+(2-m)k(M^2-(k+2)^2)+k M^2
             +2 [ (k+2)^2 if m=0 else M^2 ] - C(k,s,e0,e3).

For a fixed m the arrangement of middle choices is immaterial (when m=1, the path variation is twice the larger middle power minus the two outer powers). Reduce k by one and increase m by one, keeping z fixed. The difference in the score **before subtracting C** is 5k^2+k-7 for m=0 to 1, and k^2+k-1 for m=1 to 2. Both are positive for k>=2. The outer cost can only decrease: remove one high from a group of size at least two, keeping both groups positive, and each summand is strictly increasing in its positive group size. Thus a maximum has m=2.

Write f0(h)=(h+1)^3, f1(h)=h(h+2)^2. The cost of changing an outer from no tail to tail is f1(h)+1-f0(h)=h^2+h>0. Therefore at D>=4 exactly one tail is optimal; all lengths of a nonempty tail have the same variation. At D=3 both groups are balanced by convexity. With the tail at position 3, the forward difference of the outer cost is

    f0(s+1)+f1(k-s-1)-f0(s)-f1(k-s)
      =(6k+14)s-3k^2-5k+6.

Its zero lies at k/2-(k+3)/(3k+7), strictly between k/2-1/2 and k/2. Hence the integer minimizing s is ceil(k/2). This also specifies which group receives the tail.

Put z=k+2, M=r+2. The total score before the outer costs now simplifies to z(M-z)(M^2-z^2)+z M^2. The balanced cost is z^3/4 for even z, and z^3/4+3z/4 for odd z, when e=0. When e=1 it is z^3/4+z^2/4-z/2 for even z and z^3/4+z^2/4-z/4+3/4 for odd z. Substitution gives L_e-delta_e exactly.

The smooth quartic has

    L_e''(z)=-2M^2-6zM+12z^2-3z/2-e/2 <= -2M^2

on [0,M/2]. Its derivative is positive at zero and negative at M/2 for sufficiently large M. So zeta exists uniquely in this interval and zeta/M tends to x. Every maximizing integer z/M also tends to x<1/2 by stability. If z is below floor(zeta) or above ceil(zeta), moving one integer toward zeta increases L_e by at least M^2 (integrate the curvature bound over an interval lying at least a full integer endpoint away). The parity penalty changes by O(M), too small for large M. Thus only the two stated neighboring integers can maximize. This proves the exact square formula.

## 3. Exact pattern reduction for a>=3

Orient the four slots so that 0 is the saturated outer. Let v be the number of highs attached to the unsaturated outer, so s=k-v is the larger group. All lows attach to 0; m is their total number of attached slots, 1<=m<=3. Write

    q=r-k, M=r+2, z=k+m, K=k+2,
    d0=r-v+1+e0, d3=v+1+e3.

For large r the degree order is d3<K<d0<M, and the low degree z<d0. With one chosen middle, choosing the far middle 2 instead of middle 1 increases the path variation by 2(d0^a-K^a)>0 while preserving every other contribution. Hence only patterns J=1000,1010,1110 need be considered.

The exact score, combining the outside and cross contributions and the path, is

    W_m=z q(M^a-z^a)+(3-m)k(M^a-K^a)+(k-q)M^a+(q-k+v)d0^a-v d3^a
          + T_m + e0(d0^a-1)+e3(d3^a-1),

where

    T_1=d0^a-d3^a,
    T_2=2M^a+d0^a-2K^a-d3^a,
    T_3=2M^a-d0^a-d3^a.

This is a signed-power expansion of the literal absolute-value score, using exactly the degree inequalities above. Keep v fixed and shift k to k-1, m to m+1, so that z,d0,d3 remain fixed. For m=1 to 2 the difference is

    2[k(k+2)^a-(k+1)^(a+1)+d0^a]>0.

The inequality k(k+2)^a>(k+1)^(a+1) holds for all positive integers k and a>=2: the a=2 difference is k^2+k-1>0, and multiplying by k+2 instead of k+1 preserves strictness. For m=2 to 3 the difference is **exactly zero, identically for every power**. Therefore m=1 is excluded, and all score values of m=3 maxima are represented by m=2 at k+1 and the same v. This is a constructive equality, not just an asymptotic comparison.

In the m=2 form the coefficient of d0^a before its tail contribution is q-k+v+1>0 for large r (q/r tends to y>x). Adding a nonempty tail to that saturated outer changes its contribution from C*d0^a to (C+1)(d0+1)^a-1, strictly increasing the score. At the unsaturated outer the change is

    (v+1)^(a+1)-v(v+2)^a-1<0.

This is the same positive power-shift inequality. For D>=4 put the entire tail at the saturated outer; a competing one-tail assignment to the other side is improved by removing that tail and attaching the same length at the saturated outer, and a two-tail assignment is improved by moving the unsaturated length to the saturated tail. Thus all diameters D>=4 stabilize.

Set j=v+1, z=k+2, e=e0, e3=0. In W_2 the unsaturated middle K=z, d0=M-j+e, d3=j. Collecting terms gives exactly W(z,j) in the statement. Every such integer choice in the stated neighborhood yields a genuine graph in the prior structural family with the required order/diameter; the original maximum is attained in this reduced pattern.

## 4. Constant number of score evaluations for a>=3

It remains to justify the two successive root roundings, rather than merely present a two-dimensional discrete search. Work in a sufficiently small fixed interval of kappa=z/M around x, wholly below 1/2. From the stability theorem and Section 1 every extremizer eventually lies in this interval and j/M tends to w=x-t>0. For fixed real z in that interval, the j-dependent part of W is

    (A+j)(B-j)^a-j^(a+1), A=M-2z+2+e, B=M+e.

Its derivative is (B-j)^(a-1) times

    S(z,j)=B-aA-(a+1)j-(a+1)j^a/(B-j)^(a-1).

The j-derivative of S is at most -(a+1) for 0<=j<B. At z/M=x, j/M=w, the normalized limiting S is zero by the scalar root equation in Section 1: substituting t=x-w into R(t) gives

    1-a(1-2x)-(a+1)w-(a+1)w^a/(1-w)^(a-1)=0.

This is a simple root interior to (0,x). By continuity, strict monotonicity and the implicit-function theorem, after shrinking the fixed kappa neighborhood if necessary, for every sufficiently large M the unique root j(z) is interior to (2,z-2), with both normalized distances to endpoints bounded below. The same holds for e=0 and 1. W is strictly increasing then strictly decreasing as a function of j, so for any integer z its maximum over feasible integers j is at floor or ceil of j(z).

Define f_M(z)=W(z,j(z)). Its derivative is the partial derivative W_z because W_j=0, exactly the displayed equation in the statement. The leading part of W_zz is M^a F''(z/M); since x<1/2 and

    F''(kappa)=-2(1-kappa^a)-2a(1-2kappa)kappa^(a-1)
               -a(a-1)(1-kappa)kappa^(a-1),

it is bounded above by -c_a M^a on the chosen fixed neighborhood. The additional W_zz term is -a(a+1)z^(a-1). The mixed derivative is 2a(B-j)^(a-1)=O_a(M^(a-1)). At the j-root, W_jj=(B-j)^(a-1) S_j<=-(a+1)(B-j)^(a-1), so -W_jj is bounded below by a positive constant times M^(a-1). Hence

    f_M''=W_zz-W_zj^2/W_jj <= -c'_a M^a

for large M. The leading derivative f_M'/M^(a+1) is uniformly F'(z/M), with error O_a(1/M), so its sign is positive at the left endpoint and negative at the right. Thus there is exactly one zeta in the neighborhood and it is an interior strict maximum.

For each integer z near zeta, replacing the continuous j(z) by its nearest integer changes W by at most O_a(M^(a-1)): Taylor's formula at a critical point and the uniform bound on the second j-derivative in a unit neighborhood of the root prove this. In contrast any integer z outside {floor(zeta),ceil(zeta)} but in the stability interval has f_M(z) at least c'_a M^a/2 below f_M at the corresponding adjacent bracket integer, by integrating the strong concavity over one or more full integer steps toward the maximum. This loss dominates any possible gain from integer j-rounding. Therefore an exact integer maximizer must lie in the two-element z bracket, and each such z has its two-element j bracket. This establishes the claimed four-score formula. All estimates are uniform in D because only e=0,1 enters. No numerical value of the structural or comparison threshold is inferred.

## Formal and diagnostic evidence

IntegerPower49.lean checks literal absolute-value power-score expressions under the stated degree orders, the general exact outer gain shift/tie and reduced expression, square pattern shifts, tail and parity formulas, uniform integer power inequalities, and the six small scalar rational comparisons by exact integer cross multiplication. 21 strict named axiom reports, standard Lean axioms only, with the finite small comparisons axiom-free. The continuous optimization, root rounding, and global structural theorem remain mathematical prose, not falsely described as full graph-level formalization.

integer_power49.py checks 3,444 exact score identities and compares the algebraic-root candidate formulas against the entire four-slot family in 60 finite trials (a in {2,3,4,5,8,10}, r in {40,60,100,150,200}, and both diameter regimes). Floating root locations are diagnostics only. There are 53 matches and seven finite misses: a=2 with D>=4 at each tested r, and a=3 with D=3 at r=40,60. These misses concern the explicitly eventual pattern reduction, not the exact score identities; in particular a=2 at moderate r and D>=4 can favor the outer-saturated pattern. The theorem deliberately does not assert those finite cases. The exact large-r structural, scalar and rounding proofs establish existence of the threshold independently of these tests. No all-small-r formula or effective threshold is claimed.
