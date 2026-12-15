# Further two-jump exclusions: binary-count rectangle and gap-splitting moment bound

Agent 82, 2026-12-15. Extends [the mixed-route obstruction and quotient decomposition](circle-structure-agent82.md). Author-level partial theorems; no assertion of the full two-jump inequality or the exact Zhai endpoint.

## 1. Binary-count rectangle

**Theorem.** A minimum-representative downset for a two-jump circle metric supported on count pairs {0,1}² has mean μ<2D/3. In particular any strict counterexample must have a positive-length mixed cell and a positive-length count cell using at least two copies of one jump. It must use at least five positive-length cells (if both jumps are useful).

Proof. If the mixed cell is absent, apply the previous no-mixed theorem. Otherwise normalize D=1. Write a=l_00, b=l_10, c=l_01, d=l_11. All are positive, a≥b,c≥d, a≤1. Swap the jumps if necessary so b≥c; thus 0<d≤c≤b≤a≤1. Costs x,y satisfy

    x≤1-b, y≤1-c, x+y≤1-d.

We must show strict positivity of

    F=2(a+b+c+d)/3 - (a²+b²+c²+d²)/2
      - x(b+d) - y(c+d).

For fixed lengths, the last weighted cost sum is maximized over these constraints by giving priority to x, since b+d≥c+d. If b+c-d≤1 its maximizing point is x=1-b, y=b-d; if b+c-d≥1 it is x=1-b, y=1-c. These statements follow either by moving cost from y to x while preserving x+y, or directly from x+y≤1-d and the individual caps. Allowing zero costs only enlarges the optimization.

In both cases F is concave as a function of a∈[b,1], so it suffices to show positivity at a=b and a=1.

### Case I: b+c-d≤1

The lower bound after maximizing cost is

    F_I(a)=a(2/3-a/2)+b²/2-b/3
           +2c/3-c²/2-bc+d²/2+d(c-1/3).

At a=b,

    F_I(b)=c-3c²/2 + (b-c)(1/3-c)+d(c-1/3)+d²/2.

If 0<c≤1/3, the (b-c) term is nonnegative, and d(c-1/3)≥-c/3. Hence F_I(b)≥2c/3-3c²/2>0.

If c≥1/3, use b-c≤1-2c+d and 1/3-c≤0. Then

    F_I(b)≥1/3-2c/3+c²/2+d²/2≥1/9.

Also F_I(1)-F_I(b)=1/6-2b/3+b²/2≥-1/18, so F_I(1)>0 for c≥1/3.

For c≤1/3, complete squares in b and d directly:

    F_I(1) ≥ 1/6 -(1/3+c)²/2 +2c/3-c²/2 -(c-1/3)²/2
           = 1/18+2c/3-3c²/2 >0.

### Case II: b+c-d≥1

Put S=b+c≥1+d. The cost-maximized expression is

    F_II(a)=a(2/3-a/2)+(b²+c²)/2 - S/3
            +d(S-4/3)-d²/2.

Its last two terms satisfy

    d(S-4/3)-d²/2 ≥ d²/2-d/3 ≥ -1/18.

At a=1, use b²+c²≥S²/2 and S≥1:

    F_II(1) ≥ 1/6+S²/4-S/3-1/18 ≥ 1/36 >0.

At a=b,

    F_II(b) ≥ (b-c)/3+c²/2-1/18.

If c>1/3, this is positive. If c=1/3, then b≥1+d-c>c, also positive. If c<1/3, then b-c≥1+d-2c>1/3, giving a strictly positive lower bound. This completes the proof.

## 2. A gap-splitting inequality independent of orbit arithmetic

Let a circle of circumference P be partitioned by a nested sequence of finite point sets, starting from a singleton and adding one point (possibly a duplicate) at each stage n=0,...,q-1. Let S_n be the sum of squared gap lengths and M_n the largest gap at stage n. Let c>0 and D≥nc+M_n for every n. Write g_1,...,g_q for the final gaps, allowing zero-length gaps for duplicates. Then

    c sum_{n=0}^{q-1} S_n
      ≤ (D+c) P² - 2P³/3 - (sum g_i³)/3.       (GS)

Proof. Use time intervals [nc,(n+1)c), and the binary refinement tree of the gaps. A duplicate insertion may be regarded as a split with one zero child (or simply omitted). A node of length g, alive until its split/death time T_g, has T_g≤D+c-g by the diameter assumption in the last interval in which it was alive. Zero-length nodes may be ignored. Root birth time is zero; leaves die at qc. The integral of the sum of squared lengths is

    I = sum_nodes g² (T_g - T_parent)
      = sum_internal (g²-g_left²-g_right²) T_g
        + sum_leaves g² T_g.

All coefficients are nonnegative. Substituting the deadlines yields

    I ≤ (D+c) P²
         - sum_internal 2 g_left g_right g - sum_leaves g³.

Since g=g_left+g_right, we have 3 g_left g_right g=g³-g_left³-g_right³. Telescoping the cubes gives (GS). It remains valid for coincident insertion points by treating zero contributions as zero. The leaf cubic term satisfies sum g_i³≥P³/q² by convexity.

## 3. Common-residue equal-cost circle family at circumference qc

**Theorem.** Suppose both jumps have the same unit component residue, both costs are c>0, and the circumference is P=qc. Their phases u,v are arbitrary, including an arbitrary common phase. Then

    μ/D ≤ 2/3 - P/(6q²D) < 2/3.

Proof. Normalize the component residue to 1. In component n∈{0,...,q-1}, the minimal total discrete count is n. Counts n+kq with k≥1 cost at least nc+P, no better than n jumps followed by forward travel <P. The cost function is therefore nc plus the forward distance from the nested orbit points {j(v-u): 0≤j≤n} modulo P, after translating the phase by nu. Its mean is nc+S_n/(2P), its supremum nc+M_n. Consequently

    μ=(q-1)c/2 + (sum S_n)/(2qP).

Apply (GS), use qc=P, and simplify:

    μ ≤ D/2 + P/6 - (sum g_i³)/(6P²).

The last component has at most q gaps, so M_(q-1)≥P/q=c, giving D≥P. Combining this with the cubic lower bound yields the asserted strict inequality. For the aligned phase difference c, equality holds in the displayed bound at D=P; the resulting deficit is 1/3+1/(6q²), agreeing with Agent99's result. The new proof does not require the phase difference to be a rational fraction, and allows all common phases. It applies to arbitrary nested point sets with the same cost schedule, not merely rotation orbits.

## 4. A further unequal-cost, unwrapped phase range

Suppose both unit component residues equal 1, costs 0<x≤y, qx≥P, and the oriented phase difference t={v-u}_P satisfies 0≤t≤P/q. Then μ<2D/3; in fact μ/D≤2/3-1/(6q²).

If y-x≥t, jump 2 is redundant: replace it by jump 1 and forward travel t. The previous mixed-free theorem applies; to obtain the numerical bound in this case, the metric is simply nc plus uniform forward travel on one circle, since extra component cycles cost ≥P, so μ/D=1/2. If y-x<t, higher total jump counts are again excluded by qx≥P. In component n the n+1 start positions are jt (after translating by nu), with costs nx+j(y-x), j=0,...,n. For n≤q-1 the starts are unwrapped, and each new start strictly decreases the cost to its right by t-(y-x). The last gap has length P-nt≥t, so the component supremum is P+n(y-t), and y≥x≥P/q≥t implies

    D=P+(q-1)(y-t).

The component mean is

    nx+P/2 - (t-y+x)[n-t n(n+1)/(2P)].

Averaging n gives

    μ=P/2+(q-1)x/2 - (t-y+x) B,
    B=(q-1)/2 - t(q²-1)/(6P).

For fixed y the denominator is unchanged and the numerator is nondecreasing in x (its coefficient is t(q²-1)/(6P)≥0), so the ratio is maximized at x=y. At equality of costs it is

    μ/D=1/2 + t²(q²-1)/(6PD).

This decreases as y increases. Since y≥P/q, take y=P/q to upper-bound it. The resulting fraction increases as t increases from 0 to P/q (nondecreasing numerator and decreasing positive denominator). At t=P/q it equals 2/3-1/(6q²). This also covers q=1; the redundant case gives 1/2, which is the claimed bound for q=1.

## 5. Remaining questions

The binary-count theorem removes every model with fewer than five positive-length cells. The gap-splitting theorem removes arbitrary common-residue equal-cost phases at P=qc and an unequal-cost range with no phase wrap. The full inequality, especially different unit component residues and mixed long-count domains, remains unproved. The companion exact integer search and structural checks are on ci/agent82; their finite outcomes are separate from these analytic proofs.
