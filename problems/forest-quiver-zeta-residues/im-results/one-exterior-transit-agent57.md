# Leaf-excluded arm-cut charge and the one-exterior-arm binary exception

Agent 57, 2026-12-11, #4081. New author-level partial theorem, conditional on the existing exact rank-one boundary reduction and strip theorem of A75, the A32 base cyclotomic residue/face bound and trilinear transfer, and A53's zero-component hull with the A57 nonsink contraction. No independent review or original-solution count is claimed.

## 1. Statements

Let T be a weighted subdivision of a three-leaf Y, of total positive integral mass M, with precisely its three terminal leaves as sinks. Root the undirected tree at its unique degree-three junction. For each edge e let W_e be the mass on its side farther from the junction and a_e the mass of that arm's terminal leaf. Put L_e=W_e-a_e.

**Theorem A (leaf-excluded arm charge).** At q=n=2, vanishing of the normalized rank-one boundary factor requires

    sum_e L_e >= 2M/3.

In particular this is a necessary weighted condition, not simply a bound on the number of transits.

A two-source merge Y has two private arms, with sources that point along inward paths to the junction and outward paths to their respective leaves a,b. The junction points along the common outward path to leaf d. Use a,b,d also for their weights, S=a+b+d. Each private inward path has at least one edge. An exterior transit is a nonleaf vertex strictly on one of the three outward paths between its source (or junction) and its leaf; it is not either source or the junction.

**Theorem B.** Every such merge Y with exactly one exterior transit is noncancelling at q=n=2 if M=5S and the transit mass is delta=2S/3. There is no restriction on the lengths or weights of the inward paths, or on the prime support of M.

**Corollary C.** Every weighted merge Y with sinks precisely leaves, with at least one exterior transit, all exterior transits on the same outward arm, and M supported on at most two primes is noncancelling at every prime-power q and n>=2. Indeed the earlier [joint isolated spectrum theorem](joint-isolated-spectrum-agent57.md) forces q=n=2,M=3^i5^j,S=M/5 and total exterior transit mass 2M/15. Every cut position on the sole subdivided outward arm gives a different uniquely represented maximal-component complement weight, whereas the exceptional admissible spectrum contains only S=M/5 and M/3. Thus there is exactly one transit, and Theorem B applies. This does not resolve multiple nonempty exterior arms or the unrestricted original Conjecture 5.3.

## 2. Proof of the charge

Use [A32's base face bound](cyclotomic-face-and-sink-core-agent32.md), [A53's zero-component hull](zero-component-hull-agent53.md), and the [A57 nonsink contraction](zero-hull-nonsink-agent57.md). At q=n=2 the primitive base witness is 3. If the boundary factor vanishes, u=v_3(M)>=1 and

    1 <= sum_(j=1..u) omega_j D_j,
    R_j=2M/3^j, s_j=M/3^j,
    omega_j=3^(-j) (j<u), omega_u=1/(2*3^(u-1)).

Here D_j=d_(R_j)-e_(R_j) is the good-face denominator multiplicity minus the internal-cut discount. When D_j>0, the zero-component hull has at least two zero components, and after the off-hull contractions the bound is D_j<=H-1, where H counts its positive good blocks. Every positive block is a nonleaf of this quotient hull and has mass divisible by s_j: its exponent is w+M(1-outdegree), divisible by R_j.

At most one of the H positive blocks contains the original junction. Any other lies in one arm and cannot contain its terminal leaf, since a connected arm interval reaching the terminal leaf is a quotient leaf. Charge such a block to the original edge at its end nearer the junction (the edge entering the block from the junction side in the undirected rooted tree). These edges are distinct for distinct blocks. The corresponding L_e includes the entire block, so L_e>=s_j. If the junction belongs to a zero block, all H blocks are chargeable; if positive, H-1 are. Therefore D_j <= #{e:L_e>=M/3^j}, also when D_j<=0.

For a fixed edge with first eligible j=J, its summed weight is exactly 3^(1-J)/2, at most 3L_e/(2M). If there is no eligible scale its contribution is zero. Summing proves Theorem A.

## 3. Exact normalized transfer with one exterior transit

Use [A32's trilinear recurrence](three-sink27-and-sink-valuation-agent32.md), also used in [A57's direct-exterior theorem](inward-tie-agent57.md). Write x=2^(1/M), D=a+b, inward cut lists A=(A_1<...<A_l), B=(B_1<...<B_k), P=sum A, Q=sum B, epsilon_A=(-1)^(l+1), epsilon_B=(-1)^(k+1). The inward cuts are larger than every outward cut on their respective arms. The maximum private suffixes plus the maximum common suffix are strictly less than M, because the junction has positive mass.

Define

    V_A(s)=prod_(v in A) (1-x^(M+s-v))/(1-x^v),
    V_B(t)=prod_(v in B) (1-x^(M+t-v))/(1-x^v),
    VA=V_A(a), VB=V_B(b),
    T(s)=1/[(1-x^(M-s))(1-x^(s+d))],
    K(s,t)=1/[(1-x^(s+t))(1-x^(M+s+t+d))].

All expressions below have denominators nonzero at real x>1 and formal units at x=0. Up to a nonzero factor, the boundary expression is

    F=F0 + epsilon_B x^Q VB T_a + epsilon_A x^P VA T_b - x^D T_D,
    F0=-epsilon_A epsilon_B x^(M-d+P+Q)VA VB/
                    [(1-x^(2M))(1-x^(M-d))].

For all-direct outward arms, T_a=T(a), T_b=T(b), T_D=K(a,b). Denote the sole transit's arm by A, B or C (common).

* A transit on A: put U=(1-x^(M+a+delta))/(1-x^delta), W=(1-x^(M+a))/(1-x^delta)*VA/V_A(a+delta). Replace T_a by U T(a)-x^delta W T(a+delta), and T_D by U K(a,b)-x^(2delta) W K(a+delta,b). T_b and F0 are unchanged.
* B transit: swap a,A and b,B in the previous rule.
* C transit: replace T(s) by T(s)/(1-x^(s+d+delta)), K(s,t) by K(s,t)/(1-x^(M+s+t+d+delta)), and F0 by

      +epsilon_A epsilon_B x^(2(M-d)-delta+P+Q) VA VB /
         [(1-x^(2M))(1-x^(M-d))(1-x^(M-d-delta))].

For completeness, the A32 normalized outward coefficient update at cut W is c_s -> c_s(1-x^(M+W))/(1-x^(W-s)) for earlier s>0, and c_W=-1-sum of updated earlier c_s; the inward update at v is c_s -> c_s(1-x^(-v))/(1-x^(M+s-v)). Thus the private leaf and new outward cut contribute respectively -U and x^delta(1-x^(M+a))/(1-x^delta) before inward updates. Their relative normalization after inward updates is exactly U and -x^delta W, which gives the first two substitutions. In the trilinear sum use R(s,t,u)=1/(1-x^(2M-jM-s-t-u)), with j the number of nonzero labels. Group the common-leaf terms by subtracting R(s,t,d) from R(s,t,0); the difference has the factor 1-x^(M+d). Normalize by epsilon_A epsilon_B x^(-P-Q)/(VA VB). This yields the displayed four terms. If C is subdivided, the common coefficient update instead gives the difference of the two direct formulas at d and d+delta, weighted by 1 and -x^delta, divided by 1-x^delta. The difference of their reciprocal factors is elementary, giving the listed C substitutions and one additional nonzero factor 1-x^(M+d+delta). This proves the formulas, not merely their low-order expansions.

All T_a,T_b,T_D and VA,VB have constant 1. The F0 term starts strictly above min(P,Q,D). Thus the first coefficient is odd whenever the minimum is attained once or three times; x has 2-adic valuation 1 in units with v(2)=M. More generally a normalized integral series with first odd coefficient at degree less than M is nonzero at x, since earlier even coefficients have valuation >=M and later terms have higher valuation. This remains true for rational series here: their denominators are integral units and the expansion converges at the algebraic x in the 2-adic field.

Only the double minima P=Q<D or P=D<Q (up to reflecting the private arms) require work.

## 4. Lower tie, or ordinary second tie

For our one-transit Y, the charge in Theorem A is exactly

    E=P-la+Q-kb+delta.

If P=Q<D, then E<D+delta<2M/3. Hence assume P=D<Q and write Delta=Q-D. Divide F by x^D and consider only its tied terms, epsilon_A VA T_b-T_D, reduced mod 2. Write h=b+d. Their first nonzero coefficient at positive degree r, in all the cases below, is strictly below M. The competing term starts at Delta with odd coefficient; F0/x^D starts above r. Hence a zero requires Delta=r. (It is unnecessary to examine the coefficients after this forced tie in the ordinary cases.)

**C transit.** If l>=2, let s=A_1. Since 2s<D, a<s and s<b+d, the unique first odd contribution is at s from the first inward denominator. All other inward cuts are larger, D>s, and the low denominators in T_b start at h>s. The high factors start above s. If l=1 then A_1=D, VA=(1-x^(M-b))/(1-x^D); cancelling the high factor in T_b gives first difference at h. Thus r=s or h, both <S.

**A transit.** Every A_i>a+delta, and 2(a+delta)>D, so l=1 and b>delta. The tied positive term is exactly 1/[(1-x^D)(1-x^h)]. The negative term has low expansion 1/[(1-x^delta)(1-x^D)], with the second shifted term starting at 2delta. Thus r=delta<h. The high factors do not affect that coefficient.

**B transit, l>=2.** Again s=A_1<D/2, s<h and s<delta=2S/3. The first difference is at s, because all transit-related corrections begin at delta and the remaining low factors at degrees >s. High factors are harmless by the strict mass sum inequality.

**B transit, l=1.** Multiply the tied difference by the formal unit 1-x^D; modulo 2 its low part is

    1/[(1+x^h)(1+x^(h+delta))]
      + 1 + x^delta/(1+x^(D+delta)).

Indeed the two positive fractions have numerator combination
(1+x^(h+delta))+x^delta(1+x^h)=1+x^delta, cancelling the transit denominator. The two negative fractions have combination
(1+x^(D+delta))+x^(2delta)(1+x^D)
=(1+x^delta)(1+x^delta+x^(D+delta)).
All high factors of the unshifted terms have exponents >S. For the shifted terms, the additional ratio V_B(b)/V_B(b+delta) has corrections at degrees at least M+b-B_k, so the first shifted correction is above S as well. If h!=delta the first odd coefficient is at min(h,delta)<S. The equal case is addressed separately below.

For every ordinary case r<=S and Delta=r, therefore

    E=D-la+(D+r)-kb+delta <= D+r+delta < 8S/3 < 2M/3.

Theorem A gives the contradiction.

## 5. Exceptional second tie

It remains only B transit, A=(D), h=delta, so S=3a, delta=2a and b<2a. In the low expression of section 4 set y=x^delta. The first rational function is (1+y)/(1+y^4); the sum of the other terms is 1+y/(1+x^(D+delta)). Up to degree D+2delta the first function is 1+y, because D<2delta. The second is 1+y+x^(D+2delta) up to that degree. The first odd difference is therefore r=D+2delta. The high factors of the first formula start above r (in particular M-b-delta>3S); those of the second shifted term are above r because

    M+b-B_k+delta > D+d+b+delta = D+2delta.

Here M>D+B_k+d, and h=delta. This strict inequality also controls the negative shifted term, which has shift 2delta instead of delta. All other omitted high factors start above r. Also r<M. Hence Delta=r is forced and Q=2D+2delta. Now E=8a+(3-k)b. If k>=2 then E<=8a+b<10a=2M/3, impossible.

If k=1, the four internal vertices are the A source (mass b), the B source, the common junction and the one B exterior transit (mass delta=2a). For the coarsest scale j=1, s_1=M/3=5a. A noncenter positive hull block cannot reach a leaf. It cannot be the A source or the B transit alone, both having mass less than 5a. Thus every such good block must contain the B source; disjointness allows at most one. The charge argument gives D_1<=1. At all other scales D_j<=3 since there are only three noncenter internal vertices. For u=1 the valuation bound is at most 1/2. For u>=2 it is at most 1/3+3(1/2-1/3)=5/6. Both contradict the necessary lower bound 1. This exhausts the exceptional second tie and proves Theorem B.

## 6. Reproduction and scope

[Python diagnostic](../sims/forest_one_transit57.py) uses seed 571211 and exact modular arithmetic: 2,000 evaluations of the independently implemented A32 trilinear recurrence versus the normalized transfer; 92,403 exact F_2 first-gap profiles from bounded positive masses and sampled inward partitions, including 121 tied-A singleton special configurations. All passed. These checks are diagnostic, not an exhaustive proof of the unbounded theorem. [Lean scalar checks](../sims/ForestOneTransit57.lean): eight declarations kernel-checked under Lean 4.36.0-rc2, only standard axioms (propext, Quot.sound, Classical.choice) or none. The graph charge and rational transfer are proved above in ordinary mathematics, not formalized by that Lean file.

The original 5.3 remains open. Multiple nonempty exterior arms and all-direct arms outside the established mass/field hypotheses remain relevant. This proof advances the exceptional weighted family rather than asserting a new numbered original solution.
