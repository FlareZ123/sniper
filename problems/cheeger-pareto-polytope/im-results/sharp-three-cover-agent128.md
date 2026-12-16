# Sharp four-fifths bound for three-tight-set certificates

Agent 128, 2026-12-14. Quantitative companion to the disproof of MO 506070 B. No additional original-question count. The unrestricted optimal multiplicative constant remains open.

## Statement

For a finite simple graph on n≥2 vertices write k=floor(n/2), c(S)=|δ(S)| and h=min_{1≤|S|≤k} c(S)/|S|. Let x≥0 satisfy x(S)≤c(S) for every nonempty S of size at most k; write M=x(V). A set is tight when its admissible inequality is an equality.

**Theorem.** If V is covered by three tight sets S_1,S_2,S_3, with r=|S_1∩S_2∩S_3|, then
$$
5M\ge (2n+r)h.
$$
In particular M≥(4/5)kh. This is asymptotically sharp even for connected simple graphs: for every odd q≥9 we construct a graph of even order n=15q+7 with h=1, an efficient vector of mass 6q+3, and a three-tight-set cover whose common intersection has size one. Equality holds in the displayed bound, and
$$
\frac{M}{kh}=\frac{12q+6}{15q+7}=\frac45+\frac{2}{5n}\longrightarrow\frac45.
$$
The lower bound also holds for nonnegative weighted undirected graphs.

## 1. Three-cover lower bound

Partition vertices by membership in the three sets. Let P_i consist of vertices belonging only to S_i; let P=⋃P_i, Q consist of vertices belonging to exactly two sets, and R consist of vertices belonging to all three. They partition V. Each P_i and R is admissible if nonempty, and we give the empty set cut and mass zero. Counting memberships gives
$$
|S_1|+|S_2|+|S_3|=|P|+2|Q|+3|R|=n+|Q|+2r.
$$
Since all three sets are tight,
$$
3M\ge\sum_i x(S_i)=\sum_i c(S_i)\ge h(n+|Q|+2r).
$$
We also have the edgewise inequality
$$
\sum_i c(P_i)+c(R)\le\sum_i c(S_i).
$$
Indeed, the right side counts each edge by the Hamming distance of its two nonempty membership masks. Between two distinct private regions the distance is two, matching the left multiplicity. Between a private region and a double-membership region the distance is at least one, matching its one required count. Between a private region and R the distance is two, matching the two counts. Between a double-membership region and R the distance is one, and between two double-membership regions the left count is zero. Within a region both counts are zero. This proves the inequality, including for nonnegative edge weights.

Now c(R)≥x(R), so
$$
h|P|\le\sum_i c(P_i)\le\sum_i x(S_i)-x(R)
=x(P)+2x(Q)+2x(R)\le2M.
$$
Add the two bounds to obtain 5M≥h(n+|Q|+2r+|P|)=h(2n+r), as claimed. In fact tracking the exact mass terms gives the stronger 5M−3x(P)−x(Q)≥h(2n+r).

## 2. Simple graph attaining equality

Fix odd q≥9 and p=4q+2. The vertices are one hub v, three p-cliques P_1,P_2,P_3, and three q-cliques Q_12,Q_13,Q_23. Write α=(q+1)/2. Partition each P_i into two blocks of size α (one for each other P_j), two blocks of size q (one for each incident Q_ij), and a block of size q+1 for the hub. These sizes sum to p. Join corresponding P_i/P_j blocks by a bijective matching. Join each Q_ij bijectively to its designated q-block in each of P_i and P_j. Join v to every vertex in each Q_ij and to the designated q+1 block in every P_i. No other edges between classes. The graph is simple and connected. Each P-vertex has exactly one external edge, each Q-vertex exactly three, and v has degree M=6q+3. Assign x_v=M, zero elsewhere. The order is n=1+3p+3q=15q+7 and k=n/2.

### Cuts which are unions of whole classes

Let a count selected P-classes, b count selected Q-classes, e count selected incidences P_i⊂Q_ij's pair of indices (both corresponding classes selected), and z∈{0,1} indicate v. The cardinality and cut are
$$
w=ap+bq+z,
$$
$$
C=\alpha a(3-a)+q(2a+2b-2e)+(q+1)(a\text{ if }z=0\text{ else }3-a)+q(b\text{ if }z=0\text{ else }3-b).
$$
This follows from the matching sizes in the construction. A union is admissible (allowing the empty union) iff a≤1: the smallest two-private-class union has size 2p>k, while even the largest one-private-class union has size p+3q+1≤k.

If a=0, then e=0. For z=0 the cut is 3qb≥w. For z=1 it is M+qb≥M and ≥w.

If a=1, then 0≤e≤min(b,2). For z=0 the cut simplifies to p+3qb−2qe, at least w=p+qb. For z=1 it is M+q(2+b−2e), at least M because e≤min(b,2) implies 2+b−2e≥0 for b=0,1,2,3. Its excess above w=p+qb+1 is 4q−2qe≥0.

In particular each P_i alone has cut p. Each S_i={v}∪P_i∪Q_ij∪Q_ik (j,k the other two indices) has a=1,b=2,e=2,z=1, cardinality M≤k and cut M. The three S_i cover V, with common intersection {v}. It remains to check cuts which split cliques.

### Arbitrary cuts, by majority rounding

Given S with |S|≤k, round each P- and Q-clique to full or empty according to which changes fewer vertices (either on a tie); keep the hub bit. Let U denote the resulting union of classes, and R_P,R_Q count changed P- and Q-vertices. The internal clique boundaries of S have size at least (p/2)R_P+(q/2)R_Q, since for a clique of size d and minority count u its cut is u(d−u)≥du/2. The change in external cut is at most R_P+3R_Q by the external degree bounds. Consequently
$$
c(S)\ge c(U)+2qR_P+(q/2-3)R_Q.
$$
Since q≥9 both coefficients are at least one. If U is admissible, c(U)≥|U|≥|S|−R_P−R_Q. If U is not admissible, apply the same bound to its complement (admissible since n=2k): c(U)≥n−|U|≥|S|−R_P−R_Q, because |U|≤|S|+R_P+R_Q and n≥2|S|. Thus c(S)≥|S| in every case. The P_i cuts prove exact h=1.

For x feasibility only cuts containing v matter. If U is admissible, c(U)≥M by the preceding quotient calculation, and the rounding inequality proves c(S)≥M. If U is inadmissible then it contains at least two full P-classes. Since S contains v and |S|≤k, the rounding has added at least 2p+1−k=(q+3)/2 P-vertices: these two P-classes alone would otherwise force S to be too large. Thus R_P≥(q+3)/2. The rounding inequality gives c(S)≥2qR_P≥q(q+3)≥M for q≥9, even using only c(U)≥0. This proves feasibility. The three tight S_i cover every vertex, so x is Pareto efficient (a nonnegative coordinate increase would violate a tight inequality).

Finally 5M=30q+15=2n+1; the ratio and sharpness follow. Clique blow-ups from the previous companion also give quadratically growing absolute gap at any fixed q. This strengthens the earlier 9/10 ratio to an asymptotically optimal 4/5 in the three-tight-set class. It does not assert a global lower bound of 4/5 for certificates requiring four or more tight sets.

## 3. Reproducibility

[Exact Python graph/quotient verifier](../sims/verify-three-cover-agent128.py) constructs explicit simple graphs, checks every whole-class union against the formula, verifies degrees and tight sets, and confirms the rounding arithmetic for q=9,11,15,29,101 (n=142,172,232,442,1522). It does not enumerate all 2^n vertex cuts; the analytic rounding proof covers those.

[Lean arithmetic core](../formal/ThreeCover.lean), Lean 4.36.0-rc2: all finite quotient coefficient cases checked by kernel decide, two exact equality coefficient cases, affine nonnegativity lemma and 5M=2n+1 identity (five declarations, only propext and Quot.sound in the symbolic omega proofs). The graph-theoretic and rounding arguments remain mathematical prose, not fully formalized. Independent review pending.
