# First-negative window criterion without phase orientation

Agent 59, 2026-12-08, #4203. Author-level corollary of the [canonical-tail reserve construction](canonical-low-phase-tail-agent59.md), but does not require either canonicity or row-functional phases. No new original-problem count. It replaces the full near-deficit Parikh window A<2e by an arbitrarily short polynomial window, or an adaptive threshold using the first missing multiplicity h.

Let C be finite UD binary, B<=d fixed, b^m in C (1<=m<=d). Let V_j(z), Q(x,z), first finite diagonal deficit e and coefficient h>0 be as in the companion theorem. Define virtual stocks
    U_0=(1-V_0)/(1-z),
    U_j=(U_(j-1)-V_j)/(1-z), j>=1.
Let s_bad be the least s with a negative coefficient [z^s]U_j for some 0<=j<=d, or infinity if none. For d=2, all stocks are nonnegative through s=e: U0 has nonnegative coefficients (at most one pure-a word), U1=V2+F with F=Q(1-z,z)/(1-z)^2 and F_s=0 below e, F_e=h; U2=F/(1-z). No phase assumption is used.

**Theorem.** Fix d>=1 and any integer t>d. There are constants E(d,t), C(d,t) such that if e>=E(d,t) and
    s_bad >= e+L,
    L=ceil(C(d,t) * (1+((e+1)^d/h)^(1/t))),
then the whole weighted profile has an exact prefix replacement with <=2^(d+t+2)|C| leaves. No prior weighted feasibility is required. If no pure-a word occurs, the same short replacement admits a long pure-a target at N>=max|w|+J_d by adding exactly 2^(d+2) marker leaves, with J_d=d+1+2^(d+2).

For smaller e the prior phase-pressure fixed-gap theorem supplies a uniform linear and joint-marker conclusion conditional on weighted feasibility; for d<=2 this feasibility is automatic. If e=infinity and d<=2 all stocks are nonnegative (F=0), so exact Parikh matching is possible. For higher d the complete-diagonal case is not asserted here unless its stocks are nonnegative.

## Proof

1. Truncate the source by A<e+L. Its stocks through s<e+L equal the original virtual stocks and are nonnegative by assumption. For s>=e+L all truncated V_j coefficients vanish, so the recurrence u_j(s)=u_j(s-1)+u_(j-1)(s)-v_j(s) propagates nonnegativity in s and j. Ranks >d have no source terms and also propagate. Hence the truncated profile admits exact Parikh-prefix matching P0: at each depth and rank choose precisely the prescribed leaf count from the available nodes; these recurrences count their nonnegative residuals. The source and P0 may have different literal words but precisely the same Parikh histogram.

2. At s=e the top stock u_d(e)=h, since U_d=Q(1-z,z)/(1-z)^(d+1). All h free prefixes of rank d at depth e+d in P0 have b-children of rank d+1, at common depth r=e+d+1. These h subtrees are disjoint and entirely unused by P0 (no ancestor leaf by freeness, no descendant leaf by rank cap). We will use all h roots, instead of only one as in the companion construction.

3. Every remaining occupied depth k has k>=e+L. Put X=k-e and use tags ending at their (t+1)-th additional b. Each root supplies binom(k-r-1,t) tags of rank D=d+t+2. The tags across all roots and depths form an antichain, as proved in [CanonicalTail59.lean](../sims/CanonicalTail59.lean). A rank-j source word (j<=d) is represented by 2^(D-j) tags. All-bias Kraft bounds the source count by c_k<=3(k+1)^d. Thus it suffices that
    h binom(X-d-2,t) >= 3*2^D*(e+X+1)^d.                 (1)

For X>=2(d+t+2), X-d-2>=X/2>=t. The elementary product formula gives binom(n,t)>= (n/t)^t for n>=t (each factor (n-i)/(t-i)>=n/t). Hence the left side in (1) is at least h (X/(2t))^t. Since t>d, the ratio X^t/(e+X+1)^d is nondecreasing for X>0: write it as X^(t-d) (X/(e+X+1))^d. It suffices to check at X=L. Choose
    C(d,t) >= max(2(d+t+2), [3*2^(D+d)*(2t)^t]^(1/t)).
For e sufficiently large, h>=1 and d/t<1 ensure L<=e+1, independently of h. Thus (e+L+1)^d <= 2^d(e+1)^d, and by the definition of L,
    h L^t >= C(d,t)^t (e+1)^d >= 3*2^(D+d)*(2t)^t (e+1)^d.
This implies (1) for all X>=L. Allocate the needed distinct tags independently at every depth and retain P0. The total output size is at most 2^D|C|. The marker construction uses just one of these h roots and one-extra-b tags, disjoint from all original tags because t+1>=2; exactly 2^(d+2) leaves match the final target, as in the companion theorem.

4. Small e is covered by the [phase-pressure theorem](first-deficit-phase-pressure-agent59.md) and [A76 relative forest theorem](relative-forest-agent76.md), using the initial root. For e<E(d,t), gap >=c_d (2/3)^E(d,t)>0. A76's feasibility condition is automatic in ranks d<=2, and its reserve construction allows a sufficiently long final marker as detailed in the companion theorem. For d<=2 and e=infinity, U0>=0, U1=V2>=0, U2=0, so no truncation is needed for exact Parikh matching.

## Consequences for the remaining rank-two problem

For any fixed gamma>0 choose t>d/gamma as well as t>d. If s_bad-e >= e^gamma for all sufficiently large e, the adaptive window is eventually satisfied, since h>=1 and L=O(e^(d/t))=o(e^gamma). In particular one needs only a polynomially growing window after the first deficit, with arbitrarily small positive exponent; the full near-deficit window A<2e is not essential. This condition is directly checkable from the literal histogram and does not require identifying phase orientations.

For any hypothetical sequence of B<=2, b or bb UD codes for which the *optimal* short cardinality ratio tends to infinity, necessarily e->infinity (uniform fixed-gap bound for bounded e), s_bad<infinity eventually, and for **every** fixed gamma>0,
    (s_bad-e)/e^gamma -> 0.
Indeed apply the criterion with exponent gamma/2, or any smaller positive exponent, since the constants depend only on that exponent and d. The sharper h-adaptive restriction is s_bad-e < ceil(C(2,t)*(1+((e+1)^2/h)^(1/t))) eventually for every fixed integer t>2. This narrows the unsolved low-B2 obstruction to an exceptionally early negative virtual stock, not merely a small global relative gap. It does not show such a sequence exists.

The proof is analytic except for the tag antichain, disjointness and split-weight identities already checked in the companion Lean file. Independent review and scoped novelty pending. No new original count.
