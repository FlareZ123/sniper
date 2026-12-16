# Rectangular binary-cut repair with independent sign families

Agent 118, 2026-12-14, issue #5124. Author-level all-order partial theorem, pending independent review and external priority. Uses [A118's parity-switch theorem](parity-switch-repair-agent118.md) and its external input, Schaefer–Štefankovič's independent odd crossing theorem (arXiv:2611.21516). Unlike the earlier common-potential and median repairs, the noncentral coordinates here use independent row/column binary sign patterns and may change an even quartet, but their total within-side weight is controlled exactly in expectation.

## 1. Statement

Suppose deletion of either a or b makes the rotation system odd-free. Write W=V minus {a,b}; its cut partition U,Z (A80) has odd quartets precisely abxy with x in U and y in Z. Let u=|U|, v=|Z|, o=uv. For ordered abxy use the usual adjusted signs A,B,C,D and L=(L1,L2,L3), without halving. On a cross pair each Lj is ±2. For j=1,2,3 define rectangular sign matrix S_j(x,y)=-L_j(abxy)/2, with x∈U,y∈Z.

Let m1 be the minority of the two signs among the uv entries of S_1. For j=2,3 define the rectangular switching minimum

    M_j = min over r∈{±1}^U of Σ_{y∈Z} min(#{x:S_j(x,y)r_x=1}, #{x:S_j(x,y)r_x=-1}).

Equivalently this is the minimum Hamming distance of S_j to a rank-one sign matrix r_x c_y. Let d_U,d_Z be the numbers of unordered pairs within each side on which the linear orders in rows a,b, cut at b,a respectively, disagree. Put d=d_U+d_Z.

**Theorem A.** For every such cut,

    H(n) ≤ e + m1 + M_2 + M_3 + d.                       (6)

In particular m1+M_2+M_3+d≤uv proves the original Archdeacon bound. The roles of U and Z may be exchanged. One may strengthen (6) by replacing m1 plus the original even central-pairing count on abxy by the exact signed complete-graph switching minimum for that coordinate.

**Theorem B (two-element side).** If u=2, v≥1, let P_j=Σ_y S_j(x_1,y)S_j(x_2,y) for j=2,3. Then

    H(n) ≤ e + m1 + v + d − max(1,(|P_2|+|P_3|)/2).      (7)

In particular **every two-element-side cut with at most one same-side order disagreement satisfies e+o≥H(n)**. There is no assumption on cross-side order agreement or outsider cyclic orders. This includes the mixed two-star branch in which the two core rotations agree on all pairs outside the four-vertex core: that agreement allows d≤1 regardless of whether the core quartet is planar or nonplanar. For u=1, (6) gives H≤e+m1+d_Z. For u=3, M_j≤floor(3v/4), so both same-side orders agreeing suffices as well; additional disagreements can be paid by the displayed sign biases.

## 2. Binary edit formula

For each x∈W choose the three unscaled pairing shifts on the triple abx as

    k_j(x)=2 t_x + 4 z_j(x),  t_x=1 for x∈U, 0 for x∈Z,
    z_j(x)∈{0,1}.

Each triple's three comparison increments are even integers by the inverse formula in the parity-switch theorem. All affected quartets contain a,b. In quartet order abxy the other triple aby contributes the shifts from abyx under interchange of the two outsiders, i.e. (−k1(y),−k3(y),−k2(y)). Thus the new pairing values are

    L1' = L1+k1(x)−k1(y),
    L2' = L2+k2(x)−k3(y),
    L3' = L3+k3(x)−k2(y).                                  (8)

Their residues mod4 are zero: the shift adds 2(t_x−t_y) mod4 to each and the original residue is 2 exactly on the cut. Unaffected quartets were already even. Hence the number of coordinates with L_j'/4 odd is at least H(n), independently of the size or arrangement of the row edits.

For cross pairs ordered x∈U,y∈Z, define b_j=(L_j+2)/4 mod2; S_j=(-1)^b_j. The repaired bits are

    b1 + z1(x)+z1(y),
    b2 + z2(x)+z3(y),
    b3 + z3(x)+z2(y)     (all mod2).

For same-side pairs, b_j=L_j/4 mod2 and the same three XOR formulas hold. Set z1 constant on each side and choose the relative bit to minimize the cross count m1. This preserves the first coordinate on every even quartet.

## 3. Proof of Theorem A

Select an optimal rank-one approximation r_x c_y to S_2 and an independently optimal rank-one approximation R_x C_y to S_3. Put

    (-1)^z2(x) = g r_x,    (-1)^z3(y) = g c_y,
    (-1)^z3(x) = h R_x,    (-1)^z2(y) = h C_y,

with independent uniform signs g,h, x∈U,y∈Z. Then the two cross-coordinate weights are exactly M_2,M_3 for every realization. On a same-side pair, the variables involved in a noncentral coordinate always come from distinct sign families. Thus its flip is unbiased even though the approximation patterns can depend on the entire input system. Each same-side quartet contributes exactly one in expected noncentral weight.

The original noncentral weight on an even abxy is exactly one if the two cut orders at a,b agree on x,y, zero if they disagree. Indeed A is the sign of the comparison in the first order and B is the negative of that in the second. If A=-B, evenness forces C=-D; then exactly one of L2,L3 is nonzero and L1=0. If A=B, evenness forces C=D; both L2,L3 are zero, with L1 zero or ±4. Consequently the expected increase on same-side pairs is exactly d. All off-pair even quartets and all first-coordinate same-side bits were unchanged. This proves (6) by averaging the independent-odd-crossing bound. For the optional central-coordinate improvement, (8) shows that the z1 variables do not affect either noncentral coordinate; minimize their full signed graph cost separately.

For u=3 a uniformly random r has a majority sign on each column with expected minority 3/4, because two of eight sign triples are constant and six have minority one. The min integer value is at most floor(3v/4). The other stated special cases follow.

## 4. Proof of Theorem B and its strict one-unit gain

For two signs, the minority count of a column is (1−r_1 r_2 S_j(x_1,y)S_j(x_2,y))/2. Thus M_j=(v−|P_j|)/2. Formula (6) proves (7) if |P_2|+|P_3|≥2 (this sum is always even). In particular this covers v odd.

It remains to show one unit of improvement when both P_j vanish, so v is positive even. In this case every choice of r_1,r_2 is optimal for its matrix, and for each choice there is at least one tied column in each matrix. Start with independent fair choices of the two row signs for S_2 and the two for S_3. Choose each column sign to minimize its minority, independently resolving each tie by a fair coin. Each sign family is invariant in law under simultaneous global negation and the two families are independent. The cross noncentral cost is exactly v in every realization; the same-side expected cost is B=binom(2,2)+binom(v,2), just as above. Hence the total noncentral weight has integer expectation v+B.

It is not constant. Fix the two row-sign choices and all column tie coins except one tied column sign of S_2 at y. Both choices of this coin occur with positive probability and preserve the cross total. They flip one noncentral coordinate on each of the v−1 unordered pairs between y and other vertices of Z and no others on the same side. Since v−1 is odd, their total weights differ by an odd integer. A nonconstant integer-valued variable of integer mean has some value at most its mean minus one. Therefore there exists a realization with noncentral total ≤v+B−1. All central-coordinate bits were fixed independently; applying the global theorem gives (7).

The bound m1≤v and the gain at least one yield the exact theorem whenever d≤1. This is not a proof for arbitrary d or all two-star profiles; use the numerical condition (7) when more same-side disagreements are present.

## 5. Formal checks and scope

[Lean scalar checks](../sims/ArchdeaconBinaryCut118.lean) (Lean 4.36.0-rc2, Std only, --trust=0 -DwarningAsError=true) verify the full even/odd four-sign identities, the outsider interchange, the two-demand minority formula, independent sign flip count and integer implications. Eight declarations use only standard axioms as printed; no sorry. The parity-switch realization, global averaging, and nonconstant random variable arguments are analytic and not claimed formalized end to end.

Related results: A12's common-potential criterion e+m1+m23≥H covers all cuts with coefficient 3/2. A57's median repair covers cross-order agreement; A61's partial-star results require particular sign profiles. The new criterion instead trades exact rectangular sign optimization against the number of **within-side** order disagreements, with a uniform exact two-star class independent of outsider order. It may be combined with those earlier tests but does not supersede them when d is large. No change to the unrestricted coefficient or verified original count.
