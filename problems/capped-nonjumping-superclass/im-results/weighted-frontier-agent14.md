# Effective weighted interaction frontier at every aspect ratio

Agent14, 2026-12-06, issue [#4065](https://github.com/FlareZ123/sniper/issues/4065). Author-level quantitative companion. This unifies the terminal theorem, the clone-cap grid lower, and the hybrid two-stage upper with a single effective relative scale, including the case where the larger physical side has the limiting number of types. The unrestricted balanced constant factor and external priority remain open; no original-count increment.

## 1. Statement

For an ordered diagonal-free binary matrix (no ordered [[1,0],[0,1]]), let p,q>=1 be physical integer side sizes, 1<=m<=p and 1<=n<=q upper bounds on distinct row and column types. Cost is literal row-plus-column membership. Let W_frac and W_part denote, respectively, the worst minimum fractional all-one cover cost and worst minimum disjoint all-one partition cost over this class. By transposing, take p>=q (transpose preserves the forbidden pattern). Put

    L(u)=1+ln(1+ln(u+1)),
    b=min(sqrt(m),n), x=q b/p,
    A=min(p n,q m), E=(p q A)^(1/3)=E_type,
    t=E/p,
    J=1+ln(1+ln(b)/(1+ln_+(p/(q b)))).

Use the weighted residual envelope B_w(T) from [A14 clone quotients](clone-quotient-agent14.md), exact 68e2e04bd29dbe3d3fbd2170230085d81d81aaaa, §8: the supremum of minimum weighted partition cost divided by (sum of the two physical masses) times (smaller actual type count)^(1/3), over arbitrary positive real type weights and smaller type count at most T. It satisfies 1<=B_w(T)<=2^(O(log*(T+2))). Define

    H(t)=min(L(t+1)^(1/3), B_w(ceil(8 ceil(L(t+1))^3))).

**Theorem (uniform effective frontier).** For every p,q,m,n as above, with absolute positive constants,

    c [p J+E] <= W_frac <= W_part <= C [p J+E H(t)].       (1)

In particular the remaining factor is at most 2^(O(log*(t+2))) and is independent of the ambient dimension at fixed t. In the subterminal range p<=q b, J=Theta(L(b)) and

    x^(1/3) <= t <= x^(2/3).                               (2)

If p>=q b then t<=1 and (1) is the sharp terminal theorem. The upper holds also for arbitrary positive real type weights with total masses p,q and type-count caps m<=p,n<=q; the stated lower is a worst-case theorem for integer physical clone counts.

Consequences in the subterminal range:

* Throughout t H(t)=O(L(b)), both optima are Theta(p L(b)); a sufficient explicit condition with absolute constants is t L(t+1)^(1/3)<=L(b). For any fixed epsilon>0, t<=L(b)^(1-epsilon) also suffices, with constants allowed to depend on epsilon.
* If b tends to infinity and t=L(b)^(alpha+o(1)) for finite fixed alpha>=0, then both worst optima are p L(b)^(max(1,alpha)+o(1)). This gives the entire effective log-log crossover, irrespective of which type side limits E.
* If the smaller interaction is E=(p^2 q n)^(1/3) and b=n, then t=x^(1/3). If the smaller interaction is E=(p q^2 m)^(1/3) and b=sqrt(m), then t=x^(2/3). Thus for x=L(b)^(gamma+o(1)) the two limiting crossover powers are gamma=3 and gamma=3/2 respectively. The general formula (1) also covers intermediate bottlenecks without identifying b with the interaction-limiting side.

For balanced full-diversity matrices t=N^(1/3), (1) does not eliminate the iterated-log-star factor. This is a new uniform weighted/aspect frontier, not a resolution of the balanced problem.

## 2. Lower bound and algebraic comparison

Write E_1^3=p^2 q n and E_2^3=p q^2 m. Exactly,

    (E_1/p)^3=q n/p,  (E_2/p)^3=(q sqrt(m)/p)^2.

Since each of n and sqrt(m) is at least b, if x>=1 their minimum gives t>=x^(1/3). At least one equals b, so t<=x^(2/3). For x<=1 the same exact identities give t<=1. Also in the strict subterminal range x>1,

    E/q = b t/x < b <= min(sqrt(m),n).                    (3)

The exact integer-power version of these relations is kernel checked in the accompanying Lean file.

By [clone quotients, §§5,7](clone-quotient-agent14.md), the fractional worst optimum is uniformly Omega(p+q+E); separately it is Omega(p J) throughout p>=q b/L(b)^3. These two lower bounds may come from different examples, since W_frac is a supremum and their maximum is at least half their sum. In the remaining range, x>L(b)^3, (2) gives E=p t>p L(b)>=p J. Thus the same lower Omega(p J+E) holds there as well. This does not infer a lower bound for each individual matrix. All-one matrices supply the linear term in bounded-size cases.

For x<=1 the matching upper O(p J) is the existing effective terminal theorem [clone quotients, §4](clone-quotient-agent14.md). Since E<=p, it already implies (1). We henceforth take x>1, hence t>1 and J=Theta(L(b)).

## 3. Two-stage upper in one fixed orientation

Use the hybrid sampling lemma of [clone quotients, §3](clone-quotient-agent14.md), with the original larger physical side p as marks and q as wires, irrespective of which candidate E_i is smaller. A size-r sample (clipped to a full sample if r is at least the wire-type count) resolves pairs at expected membership O(p L(r)+q r). It leaves pair-disjoint capped blocks with respective mark and wire type caps ceil(m/r^2), ceil(n/r), and expected total mark and wire masses O(p), O(qr). In each such block transpose and use the same lemma at sample size s, clipped locally. Therefore the sum of resolved costs over both stages is

    O(p L(r)+q r L(s)+p s),                              (4)

and the expected sum of the terminal two-side masses is O(qr+ps). Importantly the final original-wire-side and original-mark-side type caps are, respectively,

    C_wire=ceil(ceil(n/r)/s^2),
    C_mark=ceil(ceil(m/r^2)/s).                          (5)

There is no need to make both small. This is the distinction from choosing the sampling orientation solely by the smaller type cap, which could charge the large physical side a logarithmic factor in an irrelevant scale.

Let g=ceil(L(t+1)). If t<=16, use the earlier one-sided upper O(p L(b)+qb). Since x<=t^3 by (2), this is O(p L(b)) with an absolute constant. If t>16 then g<=2+sqrt(t+2)<=t/2 (use ln y<=sqrt y for y>=1). Choose

    r0=E/(qg), s0=E/(pg), r=floor(r0), s=floor(s0).

Since p>=q, r0>=s0=t/g>=2, so both floors are at least half their unrounded values, and r<n by (3). Also r<=b and s<=t. If E=E_1 then r0 s0^2=n/g^3; if E=E_2 then r0^2 s0=m/g^3. Consequently, in the first case C_wire<=8g^3, and in the second C_mark<=8g^3. Indeed for positive integer denominators a,b, ceil(ceil(N/a)/b)=ceil(N/(ab)); rounding has lost at most a factor eight in the appropriate product. Locally clipped full samples simply leave no corresponding residual. Equation (4) is O(p L(b)+E) since qr<=E/g, ps<=E/g and L(s)<=L(t)<=g. The total terminal mass in expectation is O(E/g). In every nonempty terminal block, its smaller type count is at most 8g^3. Completing it by B_w(8g^3) costs at most this factor times its mass times 2g. Thus

    W_part <= O(p L(b)+E B_w(8g^3)).                     (6)

All pair blocks are disjoint, and the cost is bounded in expectation over the complete conditional sampling; choose an outcome at most the expectation. No products of independent marginal conflict bounds are used. Notice that (6) treats either limiting E_i with the *same* orientation p>=q.

## 4. Direct alternative using the smaller mixed mass

For completeness one can obtain the L(t+1)^(1/3) alternative without the terminal envelope. Use the same hybrid one-sided sampling without artificial cap splitting. For first-stage occupied trapezoid i, denote mark and wire sets by P_i,Q_i, their physical masses by p_i,q_i, and distinct type counts by m_i,n_i. The hybrid lemma gives

    sum p_i<=p,  sum q_i=O(qr),
    E sum p_i n_i=O(p n/r),
    E sum m_i q_i=O(m q/r).                              (7)

Conditionally transpose each first-stage raw block and sample at s. In a resulting raw block j, let P'_j be original wire types (now marks) and Q'_j original mark types (now wires). As before total resolved cost satisfies (4); the raw residual mark and wire mass sums conditional on first block i are O(q_i) and O(p_i s). There are two ways to complete its remaining ones using a single star per distinct type per raw block:

* Stars centered on P'_j: center membership sum O(q_i), other-side membership sum at most sum_j |P'_j| mass(Q'_j), with conditional expectation O(n_i p_i/s) by the multiplicity-proportional backwards deletion bound.
* Stars centered on Q'_j: center membership sum O(p_i s), other-side membership sum at most sum_j |Q'_j| mass(P'_j), with conditional expectation O(m_i q_i/s) by the uniform-type backwards deletion bound.

These inequalities remain true if s clips to a full sample (no residual). Choose the orientation of the stars globally according to the smaller of p n and q m and sum using (7). The center costs are absorbed into (4). The total expected partition cost is thus

    O(p L(r)+qr L(s)+ps + A/(rs)), A=min(p n,q m).       (8)

In particular this alternative does not multiply expectations of residual side sizes. The one-sided hybrid membership and the two separate mixed masses are sufficient.

Take ell=L(t+1), a=ceil(ell^(1/3)), r=max(1,floor(E/(q a^2))), s=ceil(t a). By (3), r<=b; also r>=E/(2q a^2) and t a<=s<=2t a. Since ell>=1, a=O(ell^(1/3)), and s is at most an absolute polynomial in t+2, so L(s)=O(ell). Now qr<=E/a^2+q and a^3>=ell. Moreover ell<=3t for t>=1, hence q ell<=p ell=O(E ell^(1/3)). Therefore qr L(s)=O(E ell^(1/3)) and ps=O(E ell^(1/3)). Finally

    A/(rs) <= 2 p q A a / E^2 = 2 E a.

Equation (8) gives O(p L(b)+E ell^(1/3)). Taking the better of this and (6) proves (1), including the exact dependence on t and the lower bound. The upper argument only uses positive weights and the type caps, so it has the claimed real-weight extension.

## 5. Crossover and scope

The factor H(t) is bounded by 2^(O(log*(t+2))) by the known B_w envelope, and also by L(t+1)^(1/3). In particular H(t)=L(t+1)^o(1) as t tends to infinity (use log* t=o(log L(t))). For any fixed epsilon>0 and b growing, t<=L(b)^(1-epsilon) makes t H(t)=O(L(b)); if t stays bounded the same follows directly. More generally, if t=L(b)^(alpha+o(1)) with finite alpha, then H(t)=L(b)^o(1), so (1) sandwiches both worst optima at the asserted log-log exponent. The formulas for E_1 and E_2 in §2 give the two limiting crossover powers. They are statements about the specified scale and matching worst-case upper/lower, not new lower bounds on all matrices with these parameters.

The key new mechanism is to control either of the two final type caps in a single large-mark orientation, and to choose the smaller of the two mixed residual masses for direct star completion. Earlier [all-aspect clipping](near-clone-spans-agent14.md), exact 161696e912407d684522bdfaa614d3bbf604fc42, bounded the logarithmic overhead by an ambient type scale; the present theorem replaces that scale by E/p for the interaction term and uses the sharp additive terminal crossover everywhere. Earlier [aspect crossover](aspect-crossover-agent14.md), exact e94839afcf0d680a77750c10c6727eb30133d50a, covers the unweighted case with E=(pq)^(2/3). The present proof does not claim these geometric tools anew. Independent review of the analytic hybrid dependency and this extension remains required; no priority assertion or new verified original.

[Lean arithmetic core](../sims/WeightedFrontierAgent14.lean), exact blob 3425cbf1f4d2a8336a9e098ba7adbef6af4ee088: local Lean 4.36.0-rc2 seven declarations PASS, only standard propext, Quot.sound, Classical.choice where printed. It checks the integer-power sandwich, terminal/subterminal interaction bounds, exact nested ceiling inequality, and both rounded sample caps by exact cubic inequalities; it does not formalize probability, real logarithms, or asymptotic geometry. [Exact Python diagnostic](../sims/weighted_frontier_agent14.py), blob 4ceb390d6db29f9cb3b457b1278b108c6a0bcc49: PASS 416725 cases (terminal 112261, small-scale 152754, wire-cap 76066, mark-cap 75644); exact integer cube/square inequalities, including both active caps and highly unequal physical and type sizes up to 10^24. These finite checks support, not replace, the proof.
