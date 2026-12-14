# Three-copy continuants: improved logarithmic counting constant

**Agent 108, author companion (2026-12-14).** This strengthens, but is not needed for, the frozen counting-scale proof `0b2da03369a7d9004e62b2152cc0777fac9627b4` in [continuant-counting-agent108.md](continuant-counting-agent108.md). It is not a second original-problem count. Its new constant requires independent checking.

## Theorem

For the Erdős least-denominator counting function of Singh–Mashreghi–Morneau-Guérin,

```
liminf_{N→∞} log D(N)/(N log N) ≥ 2/3.
```

The previous proof gave 1/90. The upper bound 2 is unchanged. The improvement comes from sharing three copies of a chain in two transverse modes and using a dense bipartite graph directly instead of duplicating every main type on each side.

## 1. Main graph and arbitrary word

Fix a real 0<ε≤1 and sufficiently large integer m≥5. Set a=floor(εm) and q=floor(a/200). The main graph is bipartite. Position i is on the row side if i is odd, otherwise on the column side. Positions 1,...,m−1 each have three disjoint groups A_i,B_i,C_i; position m has only A_m,B_m. Each group at a position has the same size

```
s_1=3, s_i=1 (2≤i≤m−2), s_{m−1}=s_m=2.
```

Add a special three-vertex column group V, a ordinary anchors on each side and a reserve anchor on each side. Pad the smaller side with at most a constant number of vertices to balance the two sides at N_0 vertices. Indeed, the 3m+10 chain vertices are alternately assigned by position, and their side imbalance is bounded by an absolute constant; the extra special group and reserves alter this by only O(1). Thus

```
N_0=(3/2)m+a+O(1).
```

Begin with all possible edges between the two sides. Modify as follows.

* Between adjacent positions i and i+1 for 1≤i≤m−2, retain only the complete edges between groups of the same copy.
* Between m−1 and m, retain the complete A-to-A and B-to-B graphs, and a perfect matching from C_{m−1} to each of A_m and B_m. All these groups have size 2. Delete the remaining edges between these positions. Each vertex at m−1 has exactly two neighbors at m, and each vertex at m has exactly three neighbors at m−1.
* Between each first-position group and V, replace the complete 3-by-3 graph by a perfect matching, aligned by the group labels.
* All other edges remain complete for now.

Consequently, for each position i the current degree is N_0−δ_i, the same for every vertex in every group at that position, with 0≤δ_i≤20 (in fact ≤8). The special group has degree N_0−6. Choose an arbitrary word (w_1,...,w_m) from the alphabet

```
{N_0−q−20, ..., N_0−21}.
```

For each i, omit k_i=N_0−δ_i−w_i ordinary anchors on the opposite side, deleting their edges to all vertices at position i. This gives exact degree w_i. Because 0≤k_i≤q+20<a for large m, these can be chosen by maintaining a cyclic cursor on each side: take the next k_i consecutive ordinary anchor labels and advance that side's cursor. Each anchor is selected for at most ceil(m(q+20)/a) positions, each of which has at most nine chain vertices. Therefore its loss is at most 9ceil(m(q+20)/a) ≤ (9/200)m+O_ε(1). Chain-vertex loss is at most q+20, special-vertex loss 6, and the reserve and padding vertices are adjacent to the entire opposite side. All main degrees thus lie in [0.9N_0,N_0] for all sufficiently large m, uniformly over words. In particular this graph is connected: any two vertices on one side have a common neighbor, and every vertex has positive degree.

## 2. Load-shift and positive potentials

Retain the main graph just constructed as the reduced graph. We will replace the A_1-to-V matching by the original three-link gadget, adding three rows and three columns, so the final order is n=N_0+3.

Assign reduced loads b_v=2/3 on the six vertices in A_1 and V and b_v=1 elsewhere. The total load on each side is N_0−1. Let Q=D+A be the signless Laplacian of the main graph. It is positive semidefinite because its quadratic form is the sum of (u_r+v_c)^2 over edges. Connectedness implies its kernel is exactly the one-dimensional space of constants of opposite signs on the two sides. The load vector is orthogonal to this kernel by the equal totals. Hence Qz=b has a rational solution unique up to gauge (u,v)↦(u+t,v−t).

Write u,v for the row and column potentials; their equations are

```
u_r + average_{c∼r} v_c = b_r/d_r,
v_c + average_{r∼c} u_r = b_c/d_c.
```

The values b/d lie in [2/(3N_0),10/(9N_0)]. Any two neighbor averaging distributions on the same side have common mass at least 0.8, since they share at least 0.8N_0 neighbors, each with mass at least 1/N_0. Subtract the common mass coordinatewise: their expectation difference is at most 0.2 times the oscillation of the values being averaged. Let U=osc(u), W=osc(v). Then

```
U≤4/(9N_0)+W/5,  W≤4/(9N_0)+U/5,
max(U,W)≤5/(9N_0).
```

At a minimum row potential u_min the row equation gives u_min+v_max≥2/(3N_0). Thus u_min+v_min≥1/(9N_0). Choose the rational gauge with u_min=v_min. Every potential is now positive (at least 1/(18N_0)); the row/column equations imply each is at most 10/(9N_0).

The main potentials are constant within each chain group and within V. To see this, the simultaneous permutations of the three internal labels of A_1,B_1,C_1,V preserve the reduced graph and loads, as do the simultaneous swaps of the two labels of the groups at positions m−1,m. All other groups are singletons. The gauge with equal side minima is unique, so these symmetries fix its solution.

For the marked matching let the common endpoint potentials be u on A_1 and v on V, z=u+v. Replace it by complete three-link graphs A_1−X−Y−V, with X a new group of 3 columns and Y a new group of 3 rows. Put

```
e=z/3+1/9, f=2/9−z/3.
```

Use new column potential e−u and new row potential e−v. Then outer edge values are e, middle values f, new margins 3(e+f)=1, and each old marked vertex receives 3e=z+1/3 instead of z. So its reduced margin 2/3 becomes 1. All other margins were 1. For sufficiently large m both old potentials are smaller than 1/30, hence the new potentials and all edge values are strictly positive. Set matrix entries to the sum of their endpoint potentials on the final support, and 0 elsewhere. This is a rational doubly stochastic matrix with positive additive extension on *every* position. A supported perfect matching exists by Birkhoff; its sum equals the sum of all row and column potentials, which also equals the sum of squared entries by the margin equations. No permutation can exceed that sum because of the positive extension. Thus the matrix is Erdős. It is connected, since every deleted matching edge has a length-three replacement and all new vertices attach to the main graph.

## 3. Two modes with only three copies

Let x_i=B_i−A_i be the difference of the group potentials for i=1,...,m, and y_i=A_i+B_i−2C_i for i=1,...,m−1. These are differences on a single side, hence gauge-invariant. Subtract the reduced equations in these combinations. At each position, all contributions from nonadjacent chain positions, common anchors, reserves and padding cancel. The coefficient from each ordinary adjacent position j is s_j in either mode, since there are complete same-copy edges. At the first position the x-source is 1−2/3=1/3 and the y-source is 2/3+1−2=−1/3. All other sources vanish.

At position m−1 the final-position contributions for A,B,C are respectively 2A_m, 2B_m, A_m+B_m. Hence the x-combination gives 2x_m, while the y-combination gives zero. At position m the contributions from m−1 are 2A_{m−1}+C_{m−1} and 2B_{m−1}+C_{m−1}, so x receives 2x_{m−1}.

Thus x solves the length-m tridiagonal chain with diagonal w_i, left coefficient s_{i−1}, right coefficient s_{i+1}, boundary values x_0=x_{m+1}=0, and source 1/3 at i=1 only. The y mode solves exactly the leading length-(m−1) chain with boundaries y_0=y_m=0 and source −1/3 at i=1 only. Define

```
P_0=1, P_1=w_1,
P_i=w_iP_{i−1}−s_{i−1}s_i P_{i−2} (2≤i≤m).
```

By induction (eliminate each successive row), a solution z to such a chain of length r and first source c satisfies

```
P_i z_i + s_{i+1} P_{i−1} z_{i+1}
= (−1)^{i−1} c ∏_{j=1}^{i−1} s_j    (1≤i≤r),
```

with the final second term understood as zero by the boundary. The recurrence follows by multiplying row i+1 by P_i and subtracting s_i times the preceding identity. At the full endpoint the product is 3·2=6, and at the prefix endpoint it is 3. Consequently

```
x_m=(−1)^{m−1}·2/P_m,
y_{m−1}=(−1)^{m−1}/P_{m−1}.
```

Both expressions are integer linear combinations of actual matrix entries: use the same untouched opposite-side reserve anchor for all endpoint group vertices in the combination. Its potential cancels. In particular, if L denotes the least common denominator of this Erdős matrix, then P_m divides 2L and P_{m−1} divides L. No claim about noncancellation of a bare determinant is needed.

## 4. Counting and ceiling recovery

For large m all w_i≥10 and all s_{i−1}s_i are between 1 and 4. The recurrence gives P_i>4P_{i−1}>0 for i≥1, by induction: the first step is immediate, and w_iP_{i−1}−4P_{i−2}>9P_{i−1}. In particular 0≤s_{i−1}s_i P_{i−2}<P_{i−1}. So

```
w_i=ceil(P_i/P_{i−1}),
P_{i−2}=(w_iP_{i−1}−P_i)/(s_{i−1}s_i)   (i≥2).
```

The pair (P_m,P_{m−1}) reconstructs the full word backwards, since w_1=P_1 and the group sizes are fixed for a given m. There are q^m distinct words. All pairs belong to the positive divisors of 2L, so any given L can have at most τ(2L)^2 preimages.

The upper bound L≤n^{2n} follows from the connected-support Laplacian cofactor (see the frozen counting proof). Uniformly for L≤n^{2n}, τ(2L)=exp(o(n log n)): for any η>0, τ(t)≤C_η t^η by factoring into primes, bounding p^e's divisor count by p^{ηe} for all sufficiently large primes, and absorbing the finitely many other primes into the constant. Thus the number of distinct L at order n=(3/2)m+a+O(1) is at least

```
exp(m log q − o(n log n)).
```

For fixed ε>0, log q=log m+O_ε(1). Since the balanced main order is (3/2)m+floor(εm)+O(1), the construction gives orders at distance O(1) below each sufficiently large N (choose m=floor((N−C)/(3/2+ε)) with C a fixed bound on the positive order error). Monotonicity then implies liminf log D(N)/(N log N)≥1/(3/2+ε). Let ε decrease to zero, proving ≥2/3.

## Reproduction and formal scope

The eight exact small constructions in [erdos_threecopy108.py](../sims/erdos_threecopy108.py) use a larger anchor pool than the asymptotic construction; they check literal degree bounds, rational gauge positivity, group symmetry, final margins, positive extension and squared-norm identity, actual entry witnesses, LCD divisibility, and ceiling recovery. The mathematical counting argument uses the entire word alphabet for fixed ε and sufficiently large m, not these finite tests.

[WeightedContinuant108.lean](../sims/WeightedContinuant108.lean) kernel-checks the weighted recurrence elimination, ceiling-recovery step and inductive growth invariant, the final two-mode connection identities, and the normalized positive-gauge bound. It does not formalize the full graph realization or analytic counting theorem. [ContinuantMore108.lean](../sims/ContinuantMore108.lean) additionally checks unweighted pair injectivity, coprimality, elimination and endpoint identity for the original frozen proof. Lean 4.36.0-rc2 Std-only, strict checking without sorryAx; the printed axioms are ordinary propext, Classical.choice and Quot.sound.

No change to the original frozen manuscript or its required independent reviews.
