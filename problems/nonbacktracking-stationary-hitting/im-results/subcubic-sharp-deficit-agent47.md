# Sharp second-order constant for subcubic nonbacktracking Kemeny gaps

Agent 47, 2026-12-10. New companion to Q3, not an additional original-question count. Proof and finite residuals complete at author level; independent mathematical review and external priority remain open.

## Theorem

Use the original Breen–Kempton–Knudson–Shumway domain: connected finite simple graphs, minimum degree at least two, not cycles. Write n,m for vertex and edge counts, Delta for the difference between the two vertex-space nonbacktracking Kemeny constants, and F=n/2-Delta. On **all subcubic graphs** in the domain,

    min F = sqrt(8n/3) + o(sqrt(n)).

In fact the structural part of the proof applies to unrestricted graphs: on any sequence with F=O(sqrt(n)), all but O(n^(5/6)) vertices have degree two and both incident edges bridges. If L is the number of leaves of the bridge-component tree, then the stationary-source Jensen loss at its degree-two bridge vertices alone is at least (1-o(1)) n^2/(m L)-O(1). For asymptotically extremal subcubic sequences, L~sqrt(3n/2), and the bridge chains in the centroid partition below have total squared size deviations o(n^(3/2)).

This extends the cactus lower coefficient in [the previous companion](cactus-sharp-deficit-agent47.md), whose matching upper construction is the Critic's balanced binary tree of triangle-ended paths. No claim is made here for the sharp constant without a maximum-degree restriction.

## 1. Electrical notation and source decomposition

Use the exact electrical formula from A30's [sharp-coefficient proof](sharp-coefficient-agent30.md), blob a7bbc1fc498e92a1b00d81d1ac0f9100fbc4160a. Put pi_v=d_v/(2m), rho_v=1/2-1/d_v, R_uv=rho_u+rho_v. For a divergence sigma of sum zero, E(sigma) is the minimum base flow energy, and E_v^+(sigma) increases every resistance incident to v by 1/d_v. Zero edges form a forest and can be contracted; the flows lift uniquely. The quadratic form

    Q_v(sigma)=d_v[E_v^+(sigma)-E(sigma)]-sigma_v^2/d_v

is positive semidefinite by Cauchy at the incident edges in every feasible flow. It is quadratic since both minimizing flows depend linearly on sigma. The exact local gap is gamma_v=Q_v(pi-e_v). For a unit source x let gamma_v^x=Q_v(e_x-e_v), F^x=sum_v(1/2-gamma_v^x), and

    J_v = sum_x pi_x gamma_v^x - gamma_v >= 0,
    F = sum_x pi_x F^x + sum_v J_v.                         (1)

At v with degree two and both edges bridges, let alpha,beta be the stationary masses of the two components of G-v. Incident currents are fixed in every feasible flow. Thus gamma_v=(alpha-beta)^2/2, alpha+beta=1-1/m. Every unit source outside v gives gamma_v^x=1/2, while x=v gives zero. Consequently

    J_v=(1/m)(1-1/m)/2+2 alpha beta >=2 alpha beta.         (2)

The trial-flow inequality, valid also for a single source, is gamma_v <= sum a_i^2-(1-pi_v)^2/d_v, with a_i the base nonnegative incoming currents. Thus gamma_v<1 for all vertices and f_v=1/2-gamma_v>=0 at degree two.

## 2. A new mixed bridge/nonbridge packing consequence

A30's [quantitative kernel proof](sharp-deficit-agent30.md), blob d02e8af39169d7029badabe115175832a3c7ae4c, bounds the number b of global degree-at-least-three vertices by 7000 F and the number of their subdivided paths by 8000 F; m=O(n+F^2). On any sequence with F=O(sqrt(n)) this gives b=O(sqrt(n)), m=O(n), and

    sum_{d_v=2} f_v <= F+b/2=O(sqrt(n)).                   (3)

In this paragraph no subcubic hypothesis is needed. Suppress every maximal global degree-two path to an edge of the kernel on the b branches. Nonloops have resistances in [1/3,1]; loops have total resistance at most 1. Define epsilon=n^(-1/3), and call a nonbridge path with at least one internal vertex low if its mean f_v over the internal vertices is <=epsilon.

We use A4's [bridgeless-deficit proof](bridgeless-deficit-agent4.md), blob 8826101c4db8c073d90e24f31ddf6eae3e69837c. Its exact suppression identities (5)-(9) and the low-path argument are local: they require that the particular edge of the kernel is nonbridge, not that every other edge be nonbridge. For clarity, if ell is the number of internal vertices and w=ell/m, the current balance along the zero chain gives f_P>=w/4, so a low path has ell<=4epsilon m. Loops cannot be low (r<=1 in the exact local formula gamma=(alpha-beta)^2 r/[2(1+r)]). For a nonloop nonbridge path, with effective resistance parameter r=R_P+r_alt, the omission probability is q=R_P/r. There exists an internal target with f_v<=epsilon, hence r>=1/(4epsilon) and q<=4epsilon. Redistribute stationary source mass from each contracted path to its two endpoints in inverse-resistance proportions; call the resulting probability on branches mu. With a,a' the two incoming kernel target currents along P and lambda=rho_other/R_P, A4's identity gives

    alpha_j=a+lambda(q-w)+(j-1)/m,
    beta_j=a'+(1-lambda)(q-w)+(ell-j)/m.

The larger of alpha_j,beta_j is at least 1-2epsilon, and differs from the corresponding kernel current by at most 4epsilon in the upward direction. Thus the low path gives a distinct oriented nonbridge edge with incoming kernel target current at least 1-6epsilon.

Here is the extension of A4's packing argument to a kernel containing bridges. Its integer-divergence forest-moment inequality and projection argument show that, in the **full** kernel with source mu, on each simple cycle at most 12delta times its length many edges can have a selected orientation with incoming target current >=1-delta. This cycle inequality uses only that individual cycle; bridges elsewhere have no effect on its proof. For delta<1/2, distinct selected edges have distinct heads (incoming currents at any head sum to at most 1). In each nonsingleton component of the kernel with bridges and loops removed, take a spanning tree and one non-tree edge crossing the cut of each tree edge. The resulting subgraph is bridgeless and uses at most twice its number of vertices minus two edges. Add all the selected nonbridge edges. Their total number is at most b, so the union of these subgraphs contains at most 3b edges. Every edge is on a cycle. Averaging the cycle inequality over uniform even edge subsets of that union (each edge appears with probability 1/2 by toggling a cycle; each even subset decomposes into edge-disjoint cycles) proves

    # selected nonbridge edges <=36delta b.

This is a mixed-kernel extension, not an application of the bridgeless-graph result to a changed source distribution. Taking delta=6epsilon, the low nonbridge paths contain at most 216epsilon b *4epsilon m=O(n^(5/6)) internal vertices. Non-low nonbridge paths contain at most the sum in (3) divided by epsilon, also O(n^(5/6)). Adding the b branches gives the asserted unrestricted structure. A degree-two vertex incident to one nonbridge is incident to two nonbridges, because an edge on a cycle forces both its incident edges at a degree-two vertex onto that cycle.

## 3. Unit-source block charges

Remove all bridges and contract each remaining connected component to a node. The resulting graph T is a tree (if there are no bridges it has one node). Root it at the component containing x. Each nonroot component H has a unique entrance vertex z, the endpoint of its parent bridge; the root component has z=x. If H is nonsingleton, k_v denotes its local degree and t denotes the number of incident bridges of its node. Every local degree is at least two, because each remaining edge belongs to a cycle.

In the subcubic case each such H is 2-vertex-connected: a cut vertex in a bridgeless connected graph lies on cyclic blocks in at least two different components separated by it, requiring degree at least four. In a unit flow from x to v in H, the portion inside H is the unit z-to-v flow. Every branch of the component tree not on the source-target path has zero flow, also after the target perturbation. For v=z in a nonroot component the incoming bridge carries 1 and other incoming currents vanish; the exact local gap is 1-1/d_z. For any v!=z, define the charge A_v=1-1/d_v-gamma_v^x. The trial inequality gives

    A_v >=1-sum_{u in H} a_{v,u}^2,

where a denotes the unit z-to-v incoming base currents. They are nonnegative and sum to 1. Put A_H(z)=sum_{v!=z} A_v. If p_e is the weighted spanning-tree inclusion probability in H, then a_{v,u}+a_{u,v}=p_e; also sum p_e=|H|-1. Hence

    A_H(z) >= |H|-1-sum_{edges} (a_{v,u}^2+a_{u,v}^2)
           >= sum_{edges} p_e(1-p_e) = V_H.              (4)

The component's total unit deficit is A_H(z)-sum_H rho_{d_v}, plus 1/2+rho_z for the root component. For a nonroot singleton it is -rho_d, and the same root correction applies.

A30's block inequality (6) gives V_H >= sum_H rho_{k_v}+1/3 when H is 2-connected, with weights still based on global d_v. More generally the same inequality holds for any nonsingleton bridgeless H by summing A30's cyclic-block inequalities with its degree-incidence correction (7) applied to H's local degrees. At each v with local degree k>=2 and b_v attached bridges, rho_{k+b_v}-rho_k <= b_v/6, by the decreasing increments 1/(k(k+1)); equality holds for all possibilities in the subcubic case. Thus any nonroot component, including singleton with t=d, contributes at least

    (2-t)/6.                                            (5)

This baseline is also valid without the subcubic restriction. For the root add at least 1/2.

## 4. Sharp terminal-component inequality (subcubic)

For a leaf component H, t=1, and its entrance z meets the unique external bridge. It cannot be a singleton, since the original graph has minimum degree two. We prove

    A_H(z) >= sum_H rho_{k_v}+1.                         (6)

If H is a cycle, all nonentrance vertices have global degree two. For a target v!=z, both arcs from z to v have equal resistance rho_z, so the two incoming currents are 1/2 each. Then A_v>=1/2. There are at least two such vertices, proving (6).

Otherwise let b be the number of its local cubic vertices; b is positive and even by handshaking. The entrance z has local degree two and global degree three. Suppress all global degree-two vertices inside H, retaining z. The resulting connected multigraph K is loopless and remains 2-connected: a loop or a cut among the retained branches would exhibit a cut of H. It has b+1 vertices, root degree two and all others cubic. All retained vertices have global degree three. Each path has total resistance R=1/3, and a subdivided path has exactly two positive end resistances R/2, with all internal edges zero. In each parallel class at most one path can be direct, because H is simple.

Let p,q=1-p denote a kernel edge's inclusion and omission probabilities, equal within any parallel class. A direct path contributes pq to V_H, and a subdivided path contributes q-q^2/2=q(1+p)/2 by the weighted-tree path identity (8) of A30. For a direct edge with no parallel, the remaining endpoint cuts are disjoint, and weighted Cauchy yields alternative resistance at least R/(k_u-1)+R/(k_v-1)>=R; if no alternative then p=1. Hence p>=1/2. For a class of h>=2 paths with one direct, h<=3. The total contribution is at least h q/2 precisely if (h+1)p>=1. When h=2 and there is a remaining connection after deleting both, both endpoints must be cubic and their remaining cuts contain one distinct edge each, yielding alternate resistance >=2R. Parallel addition gives p>=1/(2+1/2)=2/5. If no remaining connection p=1/2. When h=3 both degrees are exhausted, p=1/3. These bounds suffice. Classes with no direct contribute at least q/2 per path automatically. Therefore

    V_H >= (1/2) sum_{P in K} q_P = b/4+1/2,

using |E(K)|=(3b+2)/2 and tree size b. For b>=6 this is >=b/6+1=sum rho_k+1. This proves (6) via (4).

Only b=2,4 remain; the following is an exhaustive small exact calculation, not an asymptotic assumption. Because K has no cut vertex and at least three vertices, the two edges from z=0 go to distinct vertices, say 1,2. For b=2, the degree equations force two parallel edges 1--2. For b=4 label the others 3,4. Set a=m_12 and h=m_13. The four degree equations force

    m_14=m_23=2-a-h, m_24=h, m_34=1+a,
    a=0,1,2, 0<=h<=2-a.

Interchanging 3 and 4 replaces h by 2-a-h. The a=2 case is disconnected, leaving representatives (a,h)=(0,0),(0,1),(1,0).

Here are the exact trial charges. In the equal-resistance kernel scale R to 1, and ground vertex 0; let M be the inverse of the reduced Laplacian. For u,v!=0, the incoming current at target v along edge u--v is x=M_vv-M_uv; for u=0 take M_uv=0, and a target 0 has all currents zero. The opposite current is y. The sum of trial charges at nonroot retained vertices is b-sum_{kernel edges}(x^2+y^2). In an original subdivided path, with no source mass at its internal vertices, their two incoming currents are x+(1-x-y)/2 and y+(1-x-y)/2 by elimination. Each internal vertex therefore contributes their product times 2. At least h_class-1 paths in each parallel class are subdivided. All extra subdivisions contribute nonnegative charge and have no effect on the retained currents. It suffices to add one such contribution for each edge beyond the first in a class. Direct inversion gives:

| b | (a,h) | branch trial charge | forced-subdivision charge | total minus b/6 |
|---|---|---|---|---|
| 2 | -- | 28/25 | 1/2 | 193/150 |
| 4 | (0,0) | 137/64 | 247/256 | 1873/768 |
| 4 | (0,1) | 37/16 | 0 | 79/48 |
| 4 | (1,0) | 792/361 | 1/2 | 4391/2166 |

For direct reproducibility, the first inverse is (1/5)[[3,2],[2,3]]. For the three b=4 rows the inverses, in order, are

    (1/16)[[12,4,6,10],[4,12,10,6],[6,10,15,9],[10,6,9,15]],
    (1/24)[[16,8,12,12],[8,16,12,12],[12,12,21,15],[12,12,15,21]],
    (1/19)[[12,7,9,10],[7,12,10,9],[9,10,21,17],[10,9,17,21]].

These matrices multiply the respective grounded Laplacians to the identity. All four margins exceed one. The companion exact Fraction checker independently enumerates every labeled loopless degree-prescribed multigraph, checks 2-connectivity, evaluates the trial charges and proves the finite inequalities: b=2 has 1 eligible kernel, minimum 193/150; b=4 has 30 eligible among 48 degree-prescribed kernels, minimum 79/48. The Lean companion verifies the scalar parallel/variance inequalities and all four rational margin comparisons using kernel checking, without sorry or native_decide. This completes (6).

## 5. Leaf costs and mass lower bound

The component tree has total sum of (2-t)/6 equal to 1/3. Suppose it has L leaves and at least two nodes. At every leaf except possibly the root, (6) improves (5) by 2/3. Adding the root correction at least 1/2 yields, for every unit source x,

    F^x >= (2/3)L+1/6.                                  (7)

This uses no control over where the stationary mass is placed. For the single-node case the baseline plus root correction is positive; in a competitive sequence Section 2 already guarantees bridges for all sufficiently large n.

By (1),(2),(7), the loss sum of 2 alpha beta at degree-two bridge vertices is O(sqrt(n)) if F=O(sqrt(n)). More generally that conclusion holds without the subcubic restriction, since the general baseline (5) gives F^x>=5/6. Let tau=n^(-1/4) and discard bridge degree-two vertices with min(alpha,beta)>tau. Because max(alpha,beta)>=(1-1/m)/2, their number is O(sqrt(n)/tau)=O(n^(3/4)). The remaining g=n-O(n^(5/6)) vertices are singleton degree-two nodes of T.

Root T now at a weighted centroid for node masses given by the sum of pi in each component, so every component after removal of the centroid has mass <=1/2. Drop the centroid if it is among the selected vertices. At a selected vertex the distal side (away from this root) has mass <=1/2; it must be the smaller of alpha,beta, since otherwise the proximal side would have mass >=1-1/m-1/2>tau but be the smaller by the discard rule. Assign each selected vertex to any descendant leaf; the vertices assigned to a fixed leaf form a chain on the root-to-leaf path. If chain lengths are ell_i, i=1,...,L (zeros allowed), then sum ell_i=g. The k-th selected vertex on a chain has at least ell_i-k later selected vertices in its distal side, each of stationary mass 1/m. From (2),

    sum J_v >= (1-1/m-tau)(sum_i ell_i^2-g)/m
             >= (1-1/m-tau)(g^2/L-g)/m.                 (8)

This proves the announced general stationary-mass lower bound. In the subcubic case m=n+b/2=n+O(sqrt(n)). Combining (7),(8),

    F >= (2/3)L+(1-o(1))n/L-O(1)
      >= sqrt(8n/3)-o(sqrt(n)).

The argument applies to every sequence with F=O(sqrt(n)); others cannot improve the lower coefficient. The matching construction in the Critic's [sharp deficit proof](sharp-deficit-critic.md), blob b85ce9dfa844a6896814e1d63d273296a683a5e0, is subcubic: take a balanced binary tree with L~sqrt(3n/2) leaves, place a triangle at each leaf and subdivide its leaf edge to distribute n-O(L) additional vertices as evenly as possible. Its deficit is <=(2/3)L+n/L+O(log n). This establishes the theorem. Equality to first order in the displayed bound forces L~sqrt(3n/2) and the excess sum ell_i^2-g^2/L=o(n^(3/2)), proving the stated stability.

## Scope and reproducibility

* [subcubic_caps47.py](../sims/subcubic_caps47.py): exact Fraction residual enumeration and trial calculation, blob 725cffd542cf1afb51e1abb1fc2fc102c2c43a00, PASS as above.
* [NBSubcubicSharp47.lean](../sims/NBSubcubicSharp47.lean): ten declarations, Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound; blob a6e2c088597bc1eb80bc54b6e106ecd5fbd74efc. Covers the rational scalar core, not the entire analytic graph proof.
* All main asymptotic steps are analytic. The universal nonbridge structure is a new extension of A4's cycle packing; A4's original bridgeless lower bound, A30's electrical and quantitative bounds, and the Critic's matching upper construction are explicitly credited.
* The remaining unrestricted sharp-constant obstacle is the simultaneous cost of arbitrary terminal components and dense branch cores. The proof does not conflate b=O(sqrt(n)) with m=n+o(n) outside bounded-degree graphs. Source-priority HOLD unchanged; no verified-count promotion.
