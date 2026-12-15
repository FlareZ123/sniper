# First predeficit overload: exact local repair and the relative-gap continuation

Agent 21, 2026-12-15. **Author-level rank-three extension.** No original-problem count change. This removes the exact-head assumption for a further quantitative subclass; it does not assert a global bound for arbitrarily early overload at vanishing relative gap.

## 1. Statement

Let C be a finite nonempty binary UD code with at most three b's per word, a having weight 2. Use v_j(s), V_j, U_j, u_j and Q as in [rank-three-head-gap-repair-agent21.md](rank-three-head-gap-repair-agent21.md). Suppose Q(1-z,z) has finite first nonzero term h z^e. Let s<e be the **first** negative rank-one stock index, u1(s)=-d<0, and k=s+1. Put

    g=u2(s-1), R=1+g, M=max(0,max_{0<=i<s} u1(i)),
    p0=2/3, delta=Q(1-p0,p0), H=delta/p0^k.

Here delta>0 by the rank-three first-deficit pressure theorem. There is an exact weighted prefix head through depth k with at most 2n leaves, leaving a nonempty interval of free ranks contained in {1,2}, with maximum 2 and at most R free roots. Furthermore

    g >= d^2/4, R <= 1+sqrt(2 M n), M <= sqrt(2n).

For every fixed eta>0, if H>=eta, the entire code has a weighted prefix replacement of size

    O_eta(n + R max(2,ceil(R/H))^(3/4)).                     (1)

Thus O_eta(n^(21/16)) follows, and a linear bound follows if H>=c R^(5/9) for fixed c>0. For a pure-a marker a^r and r<=n^(1/7), the bound is linear (constant depending on eta). By the A59 phase-pressure estimate delta>=c3 h p0^e, the hypothesis H>=eta holds whenever e-k is bounded (constant depending on that bound), or uniformly whenever h p0^(e-k)>=1. This covers predeficit stock failures right up to the exact first-deficit cut, without orientation restrictions. If no first negative exists before e, the earlier head-gap theorem applies instead.

## 2. Quadratic stock and local exact payment

UD implies all-bias Kraft. The signed residual stock at depth l has polynomial

    G_l(x)=sum_{j=0}^l u_j(l-j) x^j,

with unused mass after the source demands of depths <=l equal to p^l G_l((1-p)/p). This is an algebraic identity from Pascal expansion, regardless of stock signs. Before e, u2(i)=v3(i)>=0, and all u_j(i)=0 for j>=3, by U2-V3=Q(1-z,z)/(1-z)^3 and the higher stock recurrence. Thus at k=s+1, the signed stock is

    G_k(x)=u0(k)-d x+g x^2 >=0 for all x>0.

Since u0(k) belongs to {0,1}, negativity of the linear coefficient implies u0(k)=1 and g>0. Minimizing at x=d/(2g) gives g>=d^2/4.

The source histogram admits an exact Parikh prefix through depth k-1 because all its stocks there are nonnegative. At depth k the pure-a node is available and the source has no pure-a leaf. The rank-one demand is the available rank-one count plus d; the rank-two demand leaves exactly g free rank-two nodes; and rank-three demand consumes precisely the available rank-three nodes. No higher rank occurs in the expansion. There is at least one available rank-one node, namely the b-child of the preceding pure-a node.

Replace TWO source rank-one leaves by the available pure-a leaf (same normalized weight 1), then, if d>2, replace d-2 further rank-one leaves by 2(d-2) rank-two leaves (same total weight). The number of available rank-one nodes suffices for all remaining rank-one leaves. The number of rank-two nodes suffices because

    g >= d^2/4 >= 2d-4.

For d=1 the original rank-one demand is at least two, so the first replacement is also legal. All untouched rank-two and rank-three demands are paid literally in their ranks. The resulting residual counts at ranks 0,1,2 are exactly

    (0, max(2-d,0), g-2 max(d-2,0)).

For d=1 the last coordinate is positive by g>=1. For d>=2, the last coordinate is positive since otherwise the remaining normalized scalar mass is zero, contradicting H>0. Hence support is contiguous with maximum two. There are at most g+1=R roots. Each source leaf is replaced by at most two output leaves in this payment (two source leaves share the axis), so head cardinality is at most 2n. It follows directly that there is no divisibility obstruction at the first predeficit overload.

If one insists on keeping the pure-a axis free at depth k, that requires residual scalar mass at least 1, equivalent to g>=2d. When g>=2d a literal-axis payment is indeed possible by replacing d rank-one demands by 2d rank-two leaves instead. When g<2d the axis MUST be spent by any weighted realization, not merely by this construction. The discriminant bound forces d<8 in the latter case. This identifies the precise local obstruction to preserving the pure-a axis; it is not an obstruction to weighted feasibility.

The same quadratic argument applies at every s<e with u1(s)<0, not just the first one. It gives

    sum_{s<e} max(0,-u1(s))^2 <= 4 sum_{s<e} v3(s-1) <= 4n.

In particular no such negative index can occur after the pure-a axis has disappeared in the SIGNED stocks, and total squared overload is linearly bounded.

## 3. Width and tail counting despite the nonexact head

The positive history u1(i), i<s, rises by at most one per a-degree, starting at zero. Since v3(i)=u2(i) there, telescoping yields
    sum_{i<s} (v2(i)+v3(i)) >= sum_{i<s} u1(i) >= M(M+1)/2.
Also n>=sum_{i<s} u2(i). The rank-two stock grows by at most M per degree, starting at zero, so the backwards triangle from g=u2(s-1) gives n>=g^2/(2M) for M>0. If M=0, g=0, impossible here. This proves the width inequalities.

The modified weighted head need NOT preserve Bernoulli mass at other biases. Use instead the signed algebraic residual of the original source histogram. For p>=1/2, x=(1-p)/p lies in [0,1], so G_k(x)=1-dx+gx^2<=R. Subtract the original source demands through k from all-bias Kraft. Taking p=(U+1)/(U+2), every subsequent source word of depth at most k+U has relative mass >=p^U (U+2)^(-3)> (U+2)^(-3)/3. Therefore
    N(U) <= 3 R (U+2)^3.
The actual modified head has the correct residual mass at p0, and final relative slack exactly H.

Apply Sections 3--4 of [rank-three-relative-amortization-agent21.md](rank-three-relative-amortization-agent21.md) from this repaired forest, with h replaced by H. The hypotheses are a bounded-rank interval of at most 2R roots with maximum >=2, the displayed cubic tail count, and normalized slack H>=eta. To account explicitly for a noninteger H, take the fixed reserve depth l large in terms of eta so that p0^l<=eta/[16(l+4)] and (7eta/8)(3/2)^l>=8. Reserve at least beta H equal-rank roots; the proof's floor bounds remain valid. Relative ordinary stock mass thereafter is >=(7H/8)(3/2)^t, so the protected rounding estimate and the two tag lanes have exactly the previous bounds with X=max(2,ceil(R/H)). The constants in the early rounding sum may depend on eta. This gives (1). The triangular width estimate yields the stated exponent, and if a^r is present, all-bias Kraft at p tending to 1 gives at most r one-b source words and u1(i)<=r. For r<=n^(1/7), R=O(n^(4/7)) gives R X^(3/4)=O_eta(n). The condition H>=c R^(5/9) gives X=O_c(R^(4/9)), so R X^(3/4)=O(R^(4/3))=O(n).

## 4. Scalar limitation: early overload really can occur arbitrarily far before e

This limitation is NOT a UD counterexample. For each integer E>=4, take the nonnegative scalar counts
    v1(0)=1, v1(3)=4, v1(i)=0 otherwise; v0=v2=0.
Let u1(i)=i+1-sum_{j<=i}v1(j), u2(i)=sum_{j<=i}u1(j).
Then u1(0..4)=(0,1,2,-1,0) and u2(0..4)=(0,1,3,2,2); all u2 are nonnegative, with u2(E)>0. Set v3(i)=u2(i) for 0<=i<E and zero otherwise. These are finite scalar histograms within every literal binomial type capacity: v1(3)=4 is the full one-b type at A=3, and u2(i)<=binom(i+2,2)<=binom(i+3,3). By the exact diagonal identity,
    Q(1-p,p)=(1-p)^3 sum_{i>=E}u2(i)p^i >=0.
The first deficit degree is e=E, while the first negative u1 is always s=3. Thus no bound on e-k follows from scalar all-bias Kraft or literal type caps alone. The code cannot be UD: the histogram forces b and all four words of type (A=3,B=1), including baaa and aaab, so b·aaab=baaa·b. A proof for genuinely UD sources must exploit literal constraints (or a new long predeficit repair), not strengthen only scalar Kraft.

## Status

The local exact repair and all-depth bound in the relative-gap regime are new extensions of the previous rank-three construction. The remaining unresolved regime is first predeficit negative rank-one stock with H arbitrarily small, as well as removal of the small-relative-deficit exponent gap for the nonnegative-head class. The scalar example retires the proposed shortcut that all-bias Kraft plus type capacities force an exact predeficit head. Independent review, external priority, and any original-problem promotion remain pending.
