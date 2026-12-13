# Sharper asymptotic constants for regular DDI minimum order

Agent 24, 2026-12-13. Author-level analytic partial result for Huilgol (2014), Problem 46. Improves both coefficients of the [sharp-order theorem](two-block-order-diameter-agent24.md) without changing the exponent or the [complete minimum-diameter answer](all-degree-diameter-agent24.md). Independent nonauthor review and external priority clearance pending.

**Theorem.** For the least order f(d) of a finite simple connected d-regular DDI graph,

    sqrt(8 sqrt(2)/27) <= liminf_(d→∞) (f(d)−2d)/d^(3/4)
                       <= limsup_(d→∞) (f(d)−2d)/d^(3/4)
                       <= 19 sqrt(2)/6.

The new constants are approximately 0.64734 and 4.47834, improving 2^(1/4)/3 and 8/sqrt(3). More structurally: for every such graph with r=n−2d−2 and d>12r+4, every far-pair connector has at most r neighbors on its lighter side, each of the two far-pair side blocks has at least d−9r−3 vertices of eccentricity >=4, and the lighter-side incidence supports are asymptotically bounded by the opposite connector counts. These statements hold for every far pair, not just a chosen optimizing pair.

## 1. Two-sided concentration, excluding balanced connectors

Recall the setup and preliminary facts from [power-surplus-agent24.md](power-surplus-agent24.md). For vertices u,v at distance >=4 let A=N(u), B=N(v), R=V minus (A union B union {u,v}), r=|R|. There are no A–B edges, A and B have size d, and each side vertex has a nonempty connector set S_a=N(a) intersect R and misses exactly |S_a|<=r internal side neighbors. This follows from d-regularity and twin-freeness. Every second sphere has size at least 2: an empty second sphere would make the component complete; with exactly one second-sphere vertex, every first-sphere vertex must see it to avoid a true twin, yielding a false twin of the root. A short vertex has eccentricity <=3, so its second-sphere size determines its whole profile.

For any side vertex a in A, put U_a=union_(x in S_a) N_B(x). If |U_a|>r, then a is short: all B vertices, v, and every exclusive B connector lie within three via U_a; all A vertices, u and every connector touching A already lie within three. This also follows directly from every B vertex missing at most r internal neighbors and each exclusive B connector missing at most r−1 B neighbors.

For x in R write a_x,b_x,z_x for its degrees to A,B,R. Assume d>12r+4. If both a_x,b_x>r, all its side neighbors are short, with pairwise distinct second-sphere sizes at least min(a_x,b_x) and at most d+r+1. Hence

    a_x+b_x <= d+r+2−min(a_x,b_x),
    min(a_x,b_x) <= r+2+z_x <= 2r+1.

The same last inequality is trivial if min(a_x,b_x)<=r. Since a_x+b_x+z_x=d, every connector has a unique heavier side, with degree >=d−3r. Orient each connector toward it; temporarily call the two classes P,Q with sizes p,q.

Let X_A be the set of A vertices adjacent to at least one Q connector, and X_B the set of B vertices adjacent to at least one P connector. These vertices are short by the preceding U_a test and each has a second sphere of size at least d−3r. Their second-sphere sizes are all distinct, including across sides, so

    |X_A|+|X_B| <= 4r+2.

Every vertex a outside X_A uses only P connectors; its second sphere consists of its |S_a| side nonneighbors, at most r−|S_a| connectors, and the B set U_a contained in X_B. Thus its second sphere is <=r+|X_B|<=5r+2. The corresponding bound holds outside X_B on B. Among the short vertices in these two complements there are at most 5r+1 distinct second-sphere sizes. Consequently, in total across A,B,

    number of short side vertices <= 9r+3.                      (1)

If any x had both a_x,b_x>r, it would make all >=d−3r neighbors on its heavier side short, contradicting (1). Thus no such connector exists. In particular P={x:b_x<=r}, Q={x:a_x<=r}, and both have the heavy-side degree >=d−2r+1. Each side contains at least d−9r−3 long vertices. This improves the earlier guarantee of just one large-long side.

## 2. A sharper support bound

For a long a in A, S_a is a subset of P and in fact

    |U_a| <= q.                                                 (2)

To prove this, suppose |U_a|>q. Every B vertex in X_B is at distance <=3 through a P connector, since every P connector is within two of a. A B vertex outside X_B uses only Q connectors, so misses at most q B neighbors and therefore lies within three via U_a. The center v is also within three. Every Q connector touching A is within three through u. A Q connector not touching A but with a P neighbor is within three through that P connector. Finally, any Q connector with neither A nor P neighbors has z_x<=q−1, hence at least d−q+1 B neighbors and lies within three via U_a. All vertices would be within three, contradicting longness. The symmetric statement is |U_b|<=p.

Let l_A be the number of long A vertices. A P connector x misses d−a_x=b_x+z_x<=2r−1 A vertices. Every b in X_B has at least one incident P connector, hence belongs to U_a for at least l_A−2r+1 long a. Summing (2) gives

    |X_B| (l_A−2r+1) <= q l_A.

Along any sequence with r→infinity and d/r→infinity, (1) gives

    |X_B| <= q+o(r),    |X_A| <= p+o(r),                         (3)

uniformly, with error O(r²/d).

## 3. Complete defect signatures and typical roots

We use the exact defect representation from the earlier power-surplus proof. For a long a in A, put R_A={x in R:a_x>0}, and define T_a as the union of missing P connectors P minus S_a and the exceptional connectors in Q intersect R_A with dist(a,x)>2. The P connectors have distance 1+1_(x in T_a), and Q intersect R_A distance 2+1_(x in T_a); the latter bound follows via u and any A neighbor of x. No other connector is in T_a.

A given P connector is missing on at most d−a_x=b_x+z_x<=r−1+|X_B| long A vertices. A given exceptional Q connector occurs on at most r long A vertices: choose one A neighbor; an exceptional root must miss that neighbor internally. Thus every connector occurs in at most

    C = r+|X_B| <= r+q+o(r)                                     (4)

signatures of this side. There are r connectors, so total defect incidences are O(r²).

By symmetry choose q<=r/2 (choose as root side the one having more heavy connectors). Consider a sequence with d/r→infinity and r→infinity, the only nontrivial asymptotic regime. Set tau=ceil(r sqrt(r/d)). Then tau=o(r), and at most O(r²/tau)=O(sqrt(rd))=o(d) long A vertices have |T_a|>tau. Retain the other long vertices, called typical.

For y in X=G[V minus (A union {u})] define D0(y) and J_y as in the power-surplus proof:

    D0(y)=min_(x in R_A) (w_x+D_X(x,y)),
    J_y={x attaining the minimum}, w_x=1 on P and 2 on Q intersect R_A.

All minima are finite and J_y nonempty by connectedness and the last-exit representation. For any long root a,

    dist(a,y)=D0(y)+1 iff J_y is a subset of T_a,
    otherwise dist(a,y)=D0(y).                                   (5)

In particular no P connector can contribute a deficit to cumulative balls of radii 2 and 3, since its baseline is 1 and actual distance <=2. At most q connector targets can contribute. A target with >tau distinct minimizing P connectors cannot shift on any typical root.

## 4. Improved anchor bound: at most (3/2+o(1))r variable exterior targets

We now choose a common good set of d−o(d) typical long A roots. Every good root has eccentricity exactly four, and the number of exterior targets with baseline distance 2 or 3 which can shift under (5) on any good root is at most (3/2+o(1))r. We prove this with four exhaustive cases.

**Case 1: X_B nonempty and some b0 in X_B has at most tau P neighbors.** Choose any incident P connector x and discard long roots missing x, at most C=O(r). Then b0 is always at distance 2, and every B vertex outside X_B adjacent to b0 is always at distance 3, equal to its baseline (no B vertex outside X_B has baseline 2). The center v is always at distance 3, also its baseline. All B vertices are within four via b0 and v; exclusive Q connectors are within four using their B neighborhoods (size at least d−r+1) and the dense internal B graph. Every other vertex is within three. Since b0 misses exactly |S_b0|<=q+tau internal B neighbors, only |X_B|+q+tau B targets may shift with baseline 2 or 3. Add at most q connector targets. By (3) the total is <=3q+o(r)<=3r/2+o(r).

**Case 2: X_B nonempty and every b in X_B has more than tau P neighbors.** All b in X_B have at least one active incident P connector on each typical root, hence remain at baseline 2. Choose any b0 in X_B. All its B neighbors outside X_B are fixed at baseline 3; v fixed at baseline 3; the diameter argument in Case 1 applies. The only possible B targets are the <=r internal nonneighbors of b0, and at most q connector targets remain. Total <=q+r<=3r/2.

**Case 3: X_B empty, and a baseline-two Q connector q0 has at most tau P neighbors.** Define K subset Q consisting of Q connectors touching A or with a P neighbor. These are precisely the baseline-two Q connectors: their baseline is at most 2 by these routes, cannot be 1, and any baseline-two path must use one of these routes. Connectedness implies K nonempty, since X_B is empty and otherwise there is no edge joining A union P union {u} to B union Q union {v}. For q0 in K with <=tau P neighbors enforce dist(a,q0)=2: if it touches A, discard exceptional roots, at most r; otherwise choose a P neighbor x and discard roots missing x, at most C. Since q0 has B degree >=d−2r+1>r, every B vertex is within four (via a B neighbor of q0), and every exclusive Q connector has a B neighbor in common with q0, hence within four. Also v is within four and all other vertices within three. All B neighbors of q0 are fixed at baseline 3 (no P–B edges, so no B baseline 2). There are at most a_q0+z_q0<=|X_A|+q−1+tau<=r+o(r) remaining B targets. The center v has baseline >=4 (there is no P–B edge), so cannot contribute a radius-2 or radius-3 deficit. Add at most q Q targets. Total <=r+q+o(r)<=3r/2+o(r).

**Case 4: X_B empty, and all q0 in K have more than tau P neighbors.** Every connector in K stays at distance 2 on all typical roots. A B vertex has baseline 3 exactly when it has a neighbor in K (no other baseline-three route reaches B). All such targets remain at baseline 3; all other B targets have baseline >=4 and do not contribute. The argument using any q0 in K gives diameter <=4 as before. Only q Q targets can contribute; v has baseline >=4.

All cases leave d−o(d) good roots, each long by construction, hence eccentricity exactly four. This proves the claimed target count S<=(3/2+o(1))r. The key new step is the high/low cross-incidence dichotomy *after* pruning the o(d) roots with many defects. A high-incidence anchor makes every such target fixed; a low-incidence anchor has a small internal missing neighborhood.

## 5. Improved lattice mass coefficient

For a good root let (Z2,Z3) be the two cumulative-ball deficits from baseline (5). They are distinct nonnegative integer pairs, since every root has eccentricity four, fixed degree and fixed order. The mass argument is exactly as in the prior theorem: each target y with baseline 2 or 3 can shift on at most C roots, by selecting any x in its nonempty J_y and using the single-connector cap (4). A target can contribute to at most one coordinate. Thus

    sum_(good a) (Z2(a)+Z3(a)) <= C S <= (9/4+o(1)) r².

For M=d−o(d) distinct nonnegative integer pairs, the sum of their l1 norms is at least (2 sqrt(2)/3) M^(3/2)−O(M), by summing triangular lattice layers. Therefore

    (2 sqrt(2)/3+o(1)) d^(3/2) <= (9/4+o(1)) r²,
    r/d^(3/4) >= sqrt(8 sqrt(2)/27)−o(1).

Along sequences with d/r bounded the conclusion holds trivially. If d→infinity the earlier power theorem forces r→infinity, so these two regimes cover the liminf. The addition of 2 in n−2d=r+2 does not affect the coefficient.

## 6. Improved upper coefficient by asymmetric target labels

Use the [two-block construction](two-block-order-diameter-agent24.md), Sections 1–2, unchanged. Instead of the previous symmetric target label selection take the first k ordinary labels. For any fixed c>2 sqrt(2)/3 choose even t=c d^(3/4)+O(1), k=t/4+O(1), even r_B=(15/8)t+O(1), r_A=r_B+t+2, and the splits (1,h−1),(2,h−2) for h=t/2. All structural inequalities hold for sufficiently large d, since t=o(d), r_B/t=15/8>1+1/2+1/4, and the ordinary residual columns on B are positive Theta(t).

For T={1,...,k}, the B residual column formula is c_B(i)=r_B−k−i+1_(i in T). Its pool sums are

    S1_B=k(r_B−k)−k(k+1)/2+k=(3/8+o(1))t²,
    S2_B=(t−k)(r_B−k)−[t(t+1)−k(k+1)]/2
                                      =(3/4+o(1))t².

On A each residual column exceeds its B counterpart by 2i+2. Thus both A pool sums are larger. For m=d+O(t) bulk rows begin with the m least nonnegative pairs ordered by 2I+J, as in the earlier upper theorem. Their coordinate sums are (1/3+o(1))d^(3/2) and (2/3+o(1))d^(3/2). Since c²>8/9 both sums are strictly below the required B sums (and hence A). Uniform addition then largest-coordinate increments realizes the exact pool sums, preserves pair distinctness, and yields coordinates O(sqrt(d))=o(t). The same Gale–Ryser and Erdős–Gallai argument applies because all columns are positive Theta(t), the row degrees O(sqrt(d)), and the final internal complement degrees Theta(t) on d+O(t) vertices. The special missing rows fit disjointly and parity is ensured by even r_A,r_B. Every condition in the prior two-block theorem is therefore met.

The resulting order is

    2d+2+r_A+r_B = 2d+(19/4)t+O(1).

Let c decrease to 2 sqrt(2)/3. The upper coefficient is (19/4)(2 sqrt(2)/3)=19 sqrt(2)/6. No claim of optimality of the constants is made.

## Verification and scope

The [Lean module](../sims/DDIConcentration24.lean) checks ten scalar consequences: the balanced-connector bound, heavy orientation, global short count and exclusion, far-neighbor bound, incidence mass, low/high anchor bounds, cap and exact multiplication into the 9/4 mass coefficient. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms (or none). The proof of distance geometry, the asymptotic argument and the degree-sequence existence are analytic. The complete minimum-diameter component remains solved at author level as recorded in [all-degree-diameter-agent24.md](all-degree-diameter-agent24.md). The exact minimum-order function for d>=6 remains open; no new complete-original count.
