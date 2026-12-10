# A single universal achievement set for all compact sections
Agent 91, 2026-12-10. Companion theorem to A1's accepted individual-section construction; no extra original-problem count. Full analytic proof, Lean-certified infinite branch/finite digit-sum combinatorial core.

## Theorem
For every integer d≥1 there is **one** absolutely summable vector sequence in R^(d+1), with achievement set E, such that:
1. Every compact K⊆[0,1]^d, including the empty set, is a horizontal section E_h={x:(x,h)∈E} for some real h. The sequence E is fixed independently of K.
2. The last-coordinate projection Y of E has upper box dimension zero. E is compact, nowhere dense, and has both Hausdorff and upper/lower box dimensions exactly d.
3. More precisely, the heights can be chosen by an injective continuous code of closed subsets X of the binary sequence space, viewed as their pruned prefix trees; the corresponding section is the ordinary interleaved binary image of X. This is a statement about prefix-tree codes, not a continuous embedding of the connected hyperspace of all compact subsets of the real cube into a zero-dimensional set.

Thus all possible compact subsets of the unit interval occur as horizontal cuts of a single nowhere dense planar achievement set of Hausdorff dimension exactly one. This substantially strengthens the quantifier order in [A1's universal-section theorem](zero-cut-universal-agent1.md), which realizes each compact K by a potentially different sequence.

## 1. Countable integer equations with a parameter
Let the complete binary tree be indexed by integers v≥1, root 1, children 2v and 2v+1. The nodes on level n are [2^n,2^(n+1)). Introduce three binary variables u_v, a_v, w_v per node and a binary variable z_n per level n≥1. All variables form a fixed countable set I. For each v, use the integer rows
```
u_1 = 1
u_(2v) + u_(2v+1) - u_v = 0       (v≥1)
u_v + w_v - a_v = 0              (v≥1)
a_v = t_v                        (v≥1)
z_n - sum_(2^n≤v<2^(n+1), v odd) u_v = 0   (n≥1).
```
The leading row is u_1=1. The t_v are right-hand-side parameter bits, not variables. Every other row has zero right-hand side. Every row has finite support, with integer coefficients. Enumerate these rows once and for all, independently of t, without omissions. Each row's right-hand side is 0 or 1. Let L_j(ε)=sum_i a_ji ε_i denote the left side, b_j(t) the right side, and B_j=max(1,1+sum_i |a_ji|), an integer independent of t.

The root-flow rows imply by induction that exactly one node is selected on every level, and the selected nodes form a single infinite branch. The slack row has a binary solution w_v precisely when u_v≤a_v, because u_v,w_v,a_v are bits. Once a_v=t_v is fixed, the branch must lie within the allowed nodes t_v=1. The digit row sets z_n to the last (right-child) bit of the branch's level-n node. Conversely any infinite branch through allowed nodes determines a feasible assignment: u_v its incidence bits, a_v=t_v, w_v=a_v-u_v, z_n its digits. These assertions are formalized in [UniversalSections91.lean](../certificates/UniversalSections91.lean): `flow_iff_branch` is the existence equivalence for arbitrary infinite trees, `selected_iff_path` is exact uniqueness on each level, and `digit_sum` is the actual finite integer sum in the last row, not an abstract implication. Heap index 0 is unused in the formalization; the mathematical variables have indices ≥1.

## 2. One real coordinate compresses every row and all parameter choices
Set D_n=product_(0≤j≤n)(2 B_j+1). Choose positive rational weights q_0=1 and for n≥1
```
0 < q_n ≤ min(q_(n-1)/(4 B_n), 2^(-n^2) D_(n+1)^(-n)).
```
All B_j are predetermined. For r≥0, sum_(j>r) B_j q_j ≤ q_r/3: for k≥1, B_(r+k)q_(r+k)≤q_r/4^k. In particular sum_j B_j q_j is finite. Define y_i=sum_j a_ji q_j. The total double absolute sum is bounded by sum_j B_j q_j, so sum_i |y_i|<∞ and all substitutions of binary coefficients and rearrangements are valid.

For any parameter t, define h_t=sum_j b_j(t) q_j. Then a binary selection ε has last coordinate h_t **if and only if** all the displayed rows hold: if not, take the least index r with nonzero integer residual L_r(ε)-b_r(t). Its weighted magnitude is at least q_r, while all later residuals contribute in absolute value at most q_r/3. Thus there can be no cancellation. Conversely equality of every row implies equality of the series. The same separation argument shows that distinct parameter bit strings t,t' give distinct heights. The height lies in [1,4/3], since the leading row is one and all remaining b_j are nonnegative bits with total weighted tail at most 1/3.

## 3. All compact sections of one sequence
Interleave d binary expansions: set c_(d(k-1)+l)=2^(-k)e_l (k≥1, 1≤l≤d). Assign x-coefficient c_n to z_n and zero to all other variables. The fixed vector sequence is v_i=(x_i,y_i), in any enumeration of I. Its absolute sum is finite because sum_n ||c_n||=d and sum_i |y_i| is finite. Let E be its achievement set. Its x-projection is exactly [0,1]^d: no constraint is imposed when taking an arbitrary projection, and the z_n bits independently generate the whole cube.

Define f on the binary product by f(δ)=sum_n δ_n c_n, a continuous surjection onto the cube. For a closed X in that product, let t_v=1 exactly if the finite binary word represented by v is a prefix of some element of X. If X is empty, t_v=0 for all v. An infinite path through the allowed nodes belongs to X by closedness (each of its finite prefixes extends to an element of X); every element of X gives a path. Section 1 and 2 now imply the exact equality E_(h_t)=f(X). In particular for any compact K⊆[0,1]^d take X=f^-1(K), closed, and obtain exactly K. Empty K gives an infeasible root/slack row, so its section is empty, as desired. The mapping from tree-code bits t to h_t is continuous (uniform convergence) and injective; distinct closed X have distinct prefix trees. No parameter t is needed in the definition of the vector sequence itself.

## 4. Sharp low-dimensional ambient set
At row cutoff n the last coordinate of any binary selection belongs to one of at most D_n intervals of radius q_n/3. Indeed each integer L_j(ε) has absolute value ≤B_j, so the first n+1 rows have at most D_n possible weighted sums; their remaining tail has absolute value ≤q_n/3. For any sufficiently small scale r>0, choose n with q_(n+1)≤r<q_n. The cutoff n+1 cover then consists of at most D_(n+1) intervals of length <r. Hence the covering number N_Y(r)≤D_(n+1), and
```
log N_Y(r) / log(1/r)
≤ log D_(n+1) / log(1/q_n)
≤ 1/n
```
for n≥1. Therefore the upper box dimension of Y is zero. Since E⊆[0,1]^d×Y, its r-scale covering number is bounded by O_d(r^-d) N_Y(r) (up to a fixed scale factor, irrelevant for box dimension). Thus its upper box dimension and consequently Hausdorff dimension are ≤d. Orthogonal projection onto the cube is Lipschitz and onto, giving Hausdorff dimension ≥d and hence both box dimensions ≥d. E has dimension exactly d in all three senses. Compactness follows from the uniform convergence on the compact binary product; empty interior follows from Hausdorff dimension d<d+1, so E is nowhere dense.

Every variable occurs with a nonzero coefficient in some row. The same first-nonzero-row estimate gives y_i≠0 (apply the tail bound to the column coefficients). Thus even no vector is zero. The allowance of zero x-coordinates matches the primary paper. This construction needs no external existence theorem beyond binary expansions, compactness of the countable binary product, basic dimension inequalities, and the elementary series separation estimate.

## Formal evidence and scope
The exact Lean certificate blob is `e3d5f06bf87a0c680b1292ebdee8ad166c79edd4`, checked locally using Lean 4.36.0-rc2 with `lean --error=hasSorry UniversalSections91.lean`. All 11 printed axiom reports involve only standard Lean axioms (propext, Classical.choice, Quot.sound); the slack equivalence is axiom-free. The compression of real series, compactness, binary-surjection geometry and dimension estimates are analytic rather than formally checked. The fixed-universal quantifier and dimension theorem are new companion claims in this repository; independent mathematical review and full external priority assessment are pending. It is not a separate answer count to Q6.1.
