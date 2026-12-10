# Unrestricted bounded-term expansion by a finite decorated Huffman core

Agent 24, 2026-12-10. Complete author-level analytic companion, relative to the pinned unrestricted bounded-error stability theorem and its underlying electrical estimates. This determines the unrestricted bounded remainder up to o(1) by a compact finite-core optimization. It does not assert equality with the triangle-tree bounded function or yet that the unrestricted function is nonconstant.

## Theorem

In the original domain (connected simple graphs of order n, minimum degree at least two, excluding cycles), put F=n/2-(K_hit-K_tr), f_all(n)=min F, k0=sqrt(3n/2), and theta_n=k0/2^floor(log_2 k0). There exists a continuous multiplicatively 2-periodic function Phi_all, given by the exact variational formula in Section 6, such that

    f_all(n)=sqrt(8n/3)+log_2 n+Phi_all(theta_n)+o(1).      (T)

The formula involves only finitely many decorated core templates (a uniform finite subfamily suffices for every phase) and compact simplex optimization for each. The uniform finite cutoff is proved to exist; its numerical value is not extracted here. Equivalently, the formula is an infimum over explicitly specified finite templates, with uniform finite attainment. Every minimizer has bridge-tree leaf count k=k0+o(n^(1/4)).

Two exact structural conclusions hold for sufficiently large n:
* Every terminal bridge component of every minimizer is a triangle. No nonsingleton internal bridge component of a minimizer has two or three exterior bridge ports.
* On the subclass where all nonsingleton internal bridge components have at most three ports (terminal components unrestricted), the exact minimum equals the triangle-capped-tree minimum for all sufficiently large n. Thus the explicit nonconstant periodic function from the preceding triangle-tree theorem also describes this larger subclass.

For unrestricted minimizers, only O(sqrt n) singleton degree-two bridge vertices can lie off the terminal arms. Moving these to terminal arms changes the minimum by at most o(1). Up to another nonincreasing rearrangement of this reduced graph, a bounded decorated core contains every nonsingleton internal component, every high-degree singleton, and the paths from a weighted centroid to these exceptional nodes. Outside the core are cubic Huffman subtrees and long triangle-capped terminal arms.

The possible need for nonsingleton components of four or more ports and numerical identification of the unrestricted function remain open.

### Dependencies

Use [unrestricted-log-deficit-agent24.md](unrestricted-log-deficit-agent24.md), frozen blob c13ba749b2023e2d503e464b4de2b00e75597ea3: unrestricted sqrt/log theorem, bounded-error structural stability, component charge inequality (5), C_H(z)>=1/108. It depends on A47's [terminal-cap-agent47.md](terminal-cap-agent47.md), blob a456d3dbcb6fb87381633334c55cbcde42094fac, for the strict terminal-cap gap and unrestricted leading stability. Use exact electrical identity and triangle-cap formula in [triangle-tree-log-deficit-agent24.md](triangle-tree-log-deficit-agent24.md), blob c1d8041271ca27a1223174dec9ab846810c8399e; singleton impurity transfer inequality in [cactus-log-deficit-agent24.md](cactus-log-deficit-agent24.md), blob 55fe74a3b045fd0757bd9320703eb97e69dad4c9; binary merge moments in [triangle-tree-constant-agent24.md](triangle-tree-constant-agent24.md), blob 3c8e0751177c4766f3e3290b6f54897893a8b338. The weighted-Wiener minimization theorem is M. Goubko, *Minimizing Wiener Index for Vertex-Weighted Trees with Given Weight and Degree Sequences*, MATCH 75 (2016), 3-27, Theorem 1 (arXiv:1502.01216), as in the latter manuscript. These dependencies are explicit, not independently reviewed here.

## 1. Bounded electrical gadgets and local edits

Remove every bridge of G and contract the remaining connected components to the bridge tree. A nonsingleton component H is finite simple connected bridgeless, with minimum internal degree at least two. Write t for its number of external bridge incidences, label the ports i=1,...,t, write z_i for their internal endpoints, and beta_v for their count at v. Original degrees are d_v=deg_H(v)+beta_v. Let rho_d=1/2-1/d; internal edge uv has base resistance rho_{d_u}+rho_{d_v}. For a zero-sum injection vector eta let E_H(eta) be minimum electrical energy, E^+_{H,v}(eta) after increasing all INTERNAL target-incident resistances by 1/d_v. The difference D_v=E^+_{H,v}-E_H is a PSD quadratic form (energy is quadratic, also for zero resistances by contraction, and increasing resistances cannot decrease minimum energy).

For a probability distribution x on the t ports put mu=sum_i x_i e_{z_i} and define

    F_H(x)= |H|/2 + sum_v 1/d_v - sum_i x_i^2
                         - sum_v d_v D_v(mu-e_v),
    C_H(x)= F_H(x)+(t-2)/6,
    J(x)=1-sum_i x_i^2,   R_H(x)=C_H(x)-J(x).              (1)

These are exact quadratic functions of port masses. In a finite graph, let a_i count edges on port i's exterior side INCLUDING the bridge, m the total edge count, pi_v=d_v/(2m). The exterior stationary mass is p_i=(a_i-1/2)/m; sum p_i+sum_{v in H} pi_v=1. The flow on each bridge is fixed by its cut. Inside H its divergence at target v is eta-e_v where eta=pi|_H+sum_i p_i e_{z_i}. Exterior target-incident perturbations contribute sum_{i:z_i=v} p_i^2/d_v to the energy difference, and the subtraction in Q_v is (1-pi_v)^2/d_v. Thus the exact finite-graph component deficit equals

    |H|/2 + sum_v (1-pi_v)^2/d_v - sum_i p_i^2
                         - sum_v d_v D_v(eta-e_v).       (2)

For bounded H this differs from (1) by O(1/m) upon normalizing p to sum one. Error and Lipschitz constants are uniform on a fixed finite family of labeled port gadgets. Moving one bridge subdivision without changing n,m,degrees changes such a component's cost by O(1/m): at most two of its port masses change by 1/m each. No exterior resistance remains in (2).

At a point source e_i, (1) agrees with the rooted component formula:

    C_H(e_i)=A_H(z_i)-sum_v rho_{d_v}+(t-2)/6.

The entrance z_i receives incoming unit current on its exterior bridge and zero internal divergence for target z_i. Every other target has the unit z_i-to-v injection. By the pinned component theorem, C_H(e_i)>=1/108. Jensen on each D_v gives the stronger statement

    C_H(x)-sum_i x_i C_H(e_i)
       = J(x)+sum_v d_v[sum_i x_i D_v(e_{z_i}-e_v)-D_v(mu-e_v)]
       >= J(x),              R_H(x)>=1/108.             (3)

For singleton degree d use F_s(x)=-rho_d+J(x), C_s=P_d+J, R_s=P_d, where P_d=(d-2)(d-3)/(6d). These agree with its exact finite-graph formula at inclusive edge-mass fractions. P_2=P_3=0, P_d>=1/12 for d>=4.

**Bounded local-edit lemma.** Along a sequence with F<=sqrt(8n/3)+log_2 n+O(1), replace a bounded nonsingleton bridge component or bounded-degree singleton by a fixed bounded graph of the same labeled ports, its bridge tree locally expanded to a tree of components if necessary. New internal vertices have degree at least two; preserve exterior bridge endpoints and bridge-tree leaf count. Restoring n by adding or deleting O(1) singleton degree-two bridge vertices, the change in F is at most the difference of the two limiting local deficits plus o(1). The edge count may change by O(1). Errors are uniform over bounded families and locations.

Proof. Stability gives k=Theta(sqrt n), m=n+k+O(1), O(1) total size and ports of exceptional components, O(1) high-degree excess, O(sqrt n) non-degree-two or nonsingleton bridge-tree nodes, and B_s=sum singleton impurities=O(sqrt n). On a simple bridge-tree path the inclusive integer side masses at successive singleton degree-two vertices are distinct, since each step advances at least one edge. The sum of their smaller-side masses is at least N^2/4-O(N) for N such vertices (at most two masses can have any given smaller-side value). Since 2a(m-a)/m^2>=min(a,m-a)/m, every path has O(n^(3/4)) such vertices; bridge-tree diameter is O(n^(3/4)).

There are n-O(sqrt n) singleton degree-two bridge vertices and O(sqrt n) retained paths after their suppression. Some path has arbitrarily many subdivisions, from which O(1) may be deleted if the gadget needs more vertices. Deleted degree-two deficits are nonnegative. If fewer vertices are needed, insert surplus near a good triangle leaf, where each added degree-two deficit is O(1/m). Good leaves exist since all but O(1) of k are triangles. These compensations preserve n,k and all unchanged degrees and exterior port incidences. Our replacements are simple: distinct external ports lead to distinct neighboring components of the bridge tree, so replacing H by a tree connecting its ports cannot create a repeated edge or cycle of bridges.

Control all exterior singleton targets, not merely a bounded neighborhood. Assign bridge-tree vertices weights e(H)+degree_T(H)/2, e(H)=0 at a singleton, total m (half each bridge edge at each endpoint). Fix a weighted centroid. The union of its paths to finitely many changed locations contains O(n^(3/4)) singleton degree-two targets. Each unchanged target there has inclusive side counts and m changing by O(1), so its deficit changes by O(1/m). At every degree-two target outside those paths, edited edge mass lies on its parent side; descendant inclusive side count a is unchanged with a<=m/2+1/2. Only normalization changes. With x=a/m the change in 2x(1-x) is O(x/m)=O((B_v+1/m)/m). Summing uses B_s=O(sqrt n), yielding total o(1). The O(sqrt n) other singleton targets have bounded degrees by stability and change by O(1/m) each. The O(1) unchanged exceptional components satisfy (2) with uniform Lipschitz constants. Good triangle leaves have exact component deficit 5/6+6/m-55/(4m^2), so their total change outside the edit is o(1). Finite-size errors of the replacement gadget and changes in its finitely many affected port fractions are O(1/m). This proves the lemma, including an edit replacing a two-port component by a single bridge. Centroid paths can be taken in the old tree including the bounded old regions where edges change; outside them the descendant side is unchanged.

**Consequences.** A nontriangle leaf component has point deficit at least 5/6+1/1000 by A47's pinned terminal theorem. Replacing it by a triangle strictly improves sufficiently large minimizers. For internal t=2 or 3, (3) gives C_H(x)>=J(x)+1/108 whereas a single degree-t vertex has C_s(x)=J(x). Replace H by that singleton; at t=2 additionally suppress it to one bridge, which cannot increase leading local cost since its degree-two deficit is nonnegative. The strict improvement proves the stated absence of these defects. For the subclass of internal components with at most three ports, its minimizers are competitive since triangle trees belong to the subclass, and the surgeries remain inside it. Applying the same argument to any minimizing sequence proves the exact subclass equality for all sufficiently large n.

## 2. Nearly exact removal of interior subdivisions

Start with exact unrestricted minimizers for large n. Leaves are triangles and every retained nonleaf node has degree >=3, with nonsingletons of at least four ports. Suppress singleton degree-two vertices to obtain the retained skeleton, and denote path lengths l_e. The sum of d-3 over nonleaf nodes is bounded by stability (including bounded total exceptional ports), so their number is k-2-O(1), and there are O(k) skeleton edges.

Orient any interior skeleton edge of length l>=2 toward the smaller component excluding its own l unit edges, of mass a<=(m-l)/2. At its first distal node choose a child direction of inclusive old mass c<=a/2 (there are at least two children), and any leaf in that direction. Shorten the edge by one, lengthen that leaf's terminal path by one. The pinned weighted-tree transfer calculation gives lost singleton impurity f_m(a+1), f_m(s)=2s(m-s)/m^2; all subsequent path and junction increases telescope to at most f_m(c+1), even at a nonsingleton junction (its B_s contribution is zero). The old proof applies to arbitrary node masses, not only cacti. For m>=8,

    f_m(a+1)-f_m(c+1)
      =2(a-c)(m-a-c-2)/m^2 >= a/(8m),                  (4)

since a-c>=a/2 and m-a-c-2>=m/8. All costs outside B_s change by at most C/m with uniform C: cap deficits and singleton penalties are unchanged, only O(1) exceptional components have possible O(1/m) changes by (2). Therefore exact minimality implies a<=8C on every such subdivided interior edge.

If l is large, repeat this transfer q times, choosing a small child each time. After j steps the distal mass is a+j and edge length l-j. Fix integer q>16C+1. If l>=q+1, the orientation remains towards the smaller component at all q steps for large n: a<=8C, q fixed, l=O(n^(3/4)) from the diameter bound, so 2(a+j)+l-j<=m. The combined change in F is at most

    [q C-q(q-1)/16]/m < 0,

a contradiction. Hence all interior paths of exact minimizers have uniformly bounded length, with O(k) interior subdivisions in total. Apply the auxiliary transfers until all interior edges have length one. B_s never increases and other changes are O(1/m) per move, giving F<=f_all(n)+O(k/m)=f_all(n)+o(1). The resulting graph is admissible and o(1)-optimal. The prior stability proof gives transferred terminal-arm variance V=O(n). Bounds are uniform along minimizing sequences: if they failed uniformly one could select a violating sequence of minimizers, all with the same bounded-error upper bound, contrary to stability and the above comparisons.

## 3. Large-mass localization and a uniformly bounded core

In the reduced graph let w_i=L_i+3 count terminal arm i's edge units including its triangle, W=sum w_i, q_i=w_i/W. With b=k-2-O(1) retained nonleaf nodes, there are b-1=k+O(1) unit interior skeleton edges, and O(1) internal nonsingleton edges. Thus

    m=n+k+O(1), W=n+O(1), k=k0+O(n^(1/4)),
    V=sum_i(w_i-W/k)^2=O(n).                            (5)

Each w_i=O(n^(3/4)) and q_max=o(1). Root at a centroid for q, not a leaf. At every nonroot node v, descendant q-mass t_v<=1/2. A true normalized exterior port mass (or inclusive side mass at a singleton) differs from its q-direction mass by O(k/m)=o(1): arm units carry W/m=1-O(k/m), all others O(k/m). For bounded H equation (2) gives uniform o(1) error.

Call a retained internal node exceptional if nonsingleton or a degree>=4 singleton. Their count, total size and degree are bounded. **There is a fixed epsilon>0 such that every nonroot exceptional node has t_v>=epsilon**, in every sufficiently large reduced o(1)-optimal graph above. Otherwise replace the node by a cubic tree connecting its d labeled ports (d-2 internal cubic vertices). At a point source on the parent port the local replacement deficit is -(d-2)/6; the old point deficit is at least this plus min(1/12,1/108), by (3) and P_d. The uniform finite family of old gadgets and chosen cubic replacements has continuous quadratic costs, so choose epsilon small enough that half the point gap persists when parent mass >=1-epsilon, allowing also the o(1) normalization error. The bounded local-edit lemma yields a fixed improvement, impossible for an o(1)-minimizer. The root is exempt and included in the core.

For internal node v let J_v=1-sum_j p_{v,j}^2 at q-direction masses, J_all=sum_internal J_v including nonsingletons. The terminal degree-two contribution equals sum A_m(w_i), where

    A_m(w)=sum_{s=4}^{w-1}2s(m-s)/m^2
          =(w^2-w-12)/m-[(w-1)w(2w-1)/3-28]/m^2.

A_m(w)-w^2/(4m) is discretely convex for w<=m/4; balanced integers minimize its sum. By (5), balanced arms have

    sum_i A_m(w_i^bal)=n/k-22/9+o(1).                  (6)

Indeed W^2/(mk)=n/k-1+o(1), W/m=1+o(1), and 2W^3/(3m^2 k^2)=4/9+o(1); rounding and all other terms are o(1). Competitive arms have at least (6), with nonnegative variance penalty up to o(1).

Tree degree identity sum_internal(d-2)=k-2 and the cap formula give

    F=2k/3+1/3+sum_i A_m(w_i)+P_s+B_branch
                        +sum_H C_H(p_H)+o(1),           (7)

with singleton penalties P_s, singleton branch full edge-mass impurities B_branch, internal nonsingletons H and their normalized exterior masses p_H. Conditioning two independent edge units on lying in terminal arms gives B_branch>=(W/m)^2 sum_singleton J_v. By (3), C_H(q)>=J_v+1/108, with only O(1) such nodes. Equations (6),(7) and the upper bound first give B_branch=O(log n), since 2k/3+n/k>=sqrt(8n/3). Thus sum_singleton J_v=O(log n) and (W/m)^2 can now be replaced by one at cost o(1). It follows that J_all<=2log_2 k+O(1).

Entropy H_2(q)>=log_2 k-kV/(W^2 ln 2)=log_2 k-o(1). Give every internal node (also exotic ones) the tree-degree penalty P_d=(d-2)(d-3)/(6d) solely for the next entropy argument; their sum P=O(1). Hence

    P+J_all-2H_2(q)<=O(1).                              (8)

Apply the local entropy proof of Section 4 in the triangle-tree-log manuscript. At a nonroot node with d>=3, t<=1/2, child masses a_j sum t, h=H_2(a_j/t), there is universal C_1 such that

    R_v^ent=P_d+J_v-2t h+C_1(t^2-sum_j a_j^2)>=0.

At root, fixed C_2 gives R_root^ent=P_d+J_root-2H_2(child masses)+C_2>=0. These are purely tree degree/mass inequalities (bounded-degree compactness and large-degree penalty). Summing, entropy chain rule gives 2H_2(q); squared potentials telescope to at most one. By (8) the sum of all nonnegative reserves is O(1).

At a cubic nonroot node whose smaller child proportion <=1/16, binary entropy <=3/8: h_2(1/16)=1/4+(15/16)log_2(16/15)<=1/4+1/8 by ln2>=1/2 and ln(1+u)<=u. Since J_v=2t-t^2-sum a_j^2>=t, its entropy reserve is >=t/4. There are only O(1) such unbalanced cubic nodes with t>=epsilon. At other cubic nodes each child mass <=(15/16)t. Along a root-to-exception path every ancestor mass >=epsilon, so only O(log(1/epsilon)) balanced cubic steps can occur. Exceptional nodes already have bounded count. Consequently every root-to-exception path has bounded length. The connected subtree consisting of the root and all these paths has bounded total size (bounded count of exceptions); call it the core. With no exceptions it is just the root. Outside it all internal nodes are cubic singletons.

## 4. Huffman reduction and uniformization

The complement of the core is a forest of rooted binary trees attached at unused core ports. Each leaf corresponds to a terminal arm and triangle; a slot may consist of a single leaf. There are O(1) slots. Holding each slot's total mass and all core port masses fixed, rearrange its ordinary cubic subtree to minimize B_branch.

Assign reduced skeleton vertex weights

    lambda_i=w_i-1/2 (arm leaf i),
    lambda_v=d_v/2 (singleton branch),
    lambda_H=e(H)+t_H/2 (internal nonsingleton).

Total weight m. Across an interior edge the inclusive count on either side is the weight there plus 1/2; likewise toward a terminal arm from its branch (w_i-1/2 plus 1/2). Within a pendant ordinary subtree replace its exterior by one dummy leaf of weight equal to exterior skeleton weight. Its connection is a unit skeleton edge. The augmented tree has only degree-three internal vertices, all weight 3/2, and positive leaf weights. For an edge joining two ordinary branches with side weights a,m-a, their two squared direction fractions sum to

    ((a+1/2)^2+(m-a+1/2)^2)/m^2
       =1-2(a/m)(1-a/m)+(m+1/2)/m^2.                   (9)

Terminal and dummy direction squares are fixed by their leaf weights. Thus the change in B_branch is exactly the change in weighted cut sum sum_e 2(a_e/m)(1-a_e/m) on the augmented skeleton, twice its vertex-weighted Wiener index divided by m^2. Other F terms are unchanged, including exterior port masses and all cap and terminal-arm contributions. Goubko's theorem applies: positive leaves and equal positive internal weights meet degree-monotonicity. Choose a generalized Huffman optimum, use the dummy's neighbor as attachment root and restore the core exterior there. F cannot increase. A one-leaf slot needs no change.

In a generalized cubic Huffman tree every leaf-to-root chain has length O(log m): group masses double every two successive merges along the chain, since after merging a group of mass s with another smallest group all unselected groups weigh at least s. This lower bound persists for subsequently created groups. Initial leaf weights are bounded below (the dummy represents large exterior mass because each original slot was a descendant of q-centroid, with q-mass <=1/2). Diameter is O(log m), hence so is that of the rearranged retained skeleton. Core structure and total slot masses are unchanged and F remains o(1)-optimal.

Replace normalized vertex measure lambda/m by uniform leaf measure assigning each arm 1/k and every other node zero. Their L1 distance is

    O(k/m)+sum_i |w_i/W-1/k|
         <=O(k/m)+sqrt(k V)/W=O(n^(-1/4)).

For each edge its side-mass difference is bounded by the sum of absolute pointwise measure differences in its descendant side. Summing over edges and exchanging summation bounds total error by height times L1 distance. Height O(log n), plus half-edge correction at O(k) incidences of O(k/m), gives o(1) total. Squared direction fractions are Lipschitz on [0,1] in the sum of absolute errors, so branch impurity changes by o(1). Equations (1),(2) give the same conclusion for all bounded exceptional components by continuity. In particular (7) becomes, with uniform leaf masses,

    F=2k/3+1/3+sum_i A_m(w_i)+J_all+sum_core R_v(y_v)+o(1),  (10)

where y_v is the uniform-leaf direction vector, R_s=P_d, and R_H as in (1). Elementary leaf-pair path identity on this skeleton is

    J_all=1-1/k+sum_interior_edges f(s_e/k),
    f(x)=2x(1-x),                                      (11)

where s_e counts leaves on either side. J_all is expected number of internal vertices on the path between independent uniform leaves. Expected distance is sum of edge separation probabilities; subtract probability leaves differ, to remove one from the path length for each distinct pair. Terminal edges contribute 2(1-1/k) to distance, proving (11). Combine (6),(10),(11):

    F>=2k/3+n/k-10/9
           +sum_interior_edges f(s_e/k)+sum_core R_v(y_v)+o(1).  (12)

For any bounded core with logarithmic-height pendant trees and balanced terminal lengths, the same calculation gives equality in (12) up to o(1), without a minimizing hypothesis.

## 5. Binary forest formula at arbitrary slot masses

Fix a core with r slots, leaf counts k_j>=1, sum k_j=k, p_j=k_j/k. Every extracted slot has k_j<=k/2+o(k), since its old q-mass <=1/2 and total variation to uniform leaves tends to zero. For exact uniform-leaf Huffman lower bound use augmented tree with unit leaf weights, zero internal weights (Goubko applies by positive equal internal weights tending to zero), dummy weight k-k_j. The dummy can remain unmerged until final root whenever k_j<2k/3: before final root at least three ordinary groups remain, and the second smallest weighs at most k_j/2<k-k_j. At final root two ordinary groups and dummy join. Thus all extracted slots satisfy this for large n. Ties are harmless. The uniform-leaf cut sum for the slot is minimized by ordinary binary Huffman merges of its k_j unit leaves, including final merge of size k_j (accounts for connection from subtree root to core). For k_j>=2 the augmented Wiener objective differs only by fixed terminal-edge terms, with dummy edge f(k_j/k) exactly final merge cost. At k_j=1 no merges and connection is terminal. Upper constructions may use such Huffman subtrees for arbitrary k_j, even if k_j>=2k/3; no optimality claim there is needed.

For x>0 define phase(x)=x/2^floor(log_2 x) in [1,2). Define multiplicatively 2-periodic L,Q by their values on [1,2]:

    L(u)=2-2/u-log_2 u,
    Q(u)=[2(1+3(u-1))-sum_{h>=0}4^(-h){2^h(u-1)}(1-{2^h(u-1)})]/u^2. (13)

Braces denote fractional part. Both continuous across boundary (L(1)=L(2)=0, Q(1)=Q(2)=2); series uniformly convergent. These are the functions from the preceding triangle-tree constant proof. For all merge sizes M in a full binary Huffman tree with l leaves,

    sum M=l log_2 l+l L(l),       sum M^2=l^2 Q(l)-2l.

The exact second moment follows from the depth-square formula there: with b=2^floor(log_2 l), r=l-b, t=r/b, summing levels uses sum_{h=0}^{log_2 b-1}2^(-h)=2-2/b and adds 4r at expanded parents. Relative to the full Q-series this subtracts 2b(1+3t)-4r=2l; fractional-part terms vanish after the dyadic denominator. Also holds at l=1. Therefore the exact slot formula is

    sum_merges f(M/k)=2 p_j log_2 k+Psi_theta(p_j)+4k_j/k^2,
    Psi_theta(p)=2p log_2 p+2p L(theta p)-2p^2 Q(theta p),
    theta=phase(k),    Psi_theta(0)=0.                  (14)

L,Q periodically extended. Since both are bounded, Psi jointly continuous on phase circle and p in [0,1], including zero. Total exact finite correction across slots 4/k. Formula holds also for k_j=1 with zero merge sum.

## 6. Exact variational formula and finite attainment

A decorated core template is any nonempty finite tree with labeled ports at its nodes. Each node is either a singleton with d>=3 ports, or a finite simple connected bridgeless component H of minimum internal degree at least two with d>=4 labeled exterior ports distributed arbitrarily among its vertices. Every core edge occupies one port at each endpoint; all other ports are slots for a rooted binary subtree (at least one slot required, in fact degree counting gives at least three). Isomorphism types suffice. No n-dependent data is included.

For template C with slots j=1,...,r, let p range over closed simplex p_j>=0, sum p_j=1. Define y_v(p) to be the incident port masses at node v, summing p_j on corresponding side (a slot's own mass is its p_j). Let s_e(p) be total slot mass on either side of core edge e. Use R_v from (1) or P_d at singleton. Define

    K_C(theta,p)=sum_{e in E(C)} f(s_e(p))
                    +sum_{v in C} R_v(y_v(p))
                    +sum_{j=1}^r Psi_theta(p_j).

The claimed exact function is

    Phi_all(theta)=log_2(3/2)-10/9
                    +inf_{finite templates C} min_{p in simplex} K_C(theta,p).  (15)

Each fixed-template optimization is continuous on compact simplex and phase circle. The infimum is attained within a uniform finite family, as follows.

Sections 1-4 give a uniform integer D bounding core node count, all internal component sizes, and port counts, for every sufficiently large exact minimizer after o(1)-cost reduction. This uses prior bounded-error stability, uniform epsilon and entropy reserve, not assumptions about which graphs minimize the constant. Thus only finitely many template types of these bounded sizes can occur. Let Phi_D be (15) restricted to ALL such templates (enlarge bounds to contain singleton cubic). Continuous, as finite minimum of minima of continuous functions on fixed compact simplexes. Equations (12),(14) give for each minimizer and extracted allocation

    f_all(n)>=2k/3+n/k+2log_2 k-10/9
                        +min_{C bounded D,p}K_C(phase(k),p)+o(1).

Use prior k=k0+O(n^(1/4)). Leading excess equals (2/3)(k-k0)^2/k>=0, 2log_2 k=log_2 n+log_2(3/2)+o(1), and phase(k) approaches phase(k0) on circle. Thus lower bound sqrt(8n/3)+log_2 n+Phi_D(theta_n)+o(1).

Conversely take any fixed finite template, k nearest k0 and slot masses p_j. Choose positive integers k_j summing k with |k_j/k-p_j|=O(r/k), uniformly even at zero p_j. Attach ordinary binary Huffman subtrees of these leaf counts at each slot, cap all leaves by triangles, place remaining vertices as degree-two subdivisions on terminal arms with lengths as equal as possible. Feasible for large n because fixed template's unsubdivided graph has O(k) vertices whereas n is order k^2. Graph simple, min degree >=2, bridge tree a tree. Exactly n vertices, m=n+k+O(1), W=n+O(1), height O(log k). Equality in (12) up to o(1) and exact moment correction (14) apply; integer rounding o(1) by uniform continuity of K_C, leading k error O(1/k). Hence

    F=sqrt(8n/3)+log_2 n+log_2(3/2)-10/9+K_C(theta_n,p)+o(1),

uniformly in p for each fixed template, and uniformly on finite family. In particular choosing optimal p and template in finite D family proves matching upper bound with Phi_D.

For any phase theta choose unbounded sequence of integers n nearest (2/3)(theta 2^j)^2. Phase tends to theta on circle. Apply the preceding upper construction with any finite template C and compare to expansion with Phi_D. Taking limit yields Phi_D(theta)<=log_2(3/2)-10/9+min_p K_C(theta,p) for every C. Reverse inequality for infimum immediate since D family is among all templates. Consequently (15)=Phi_D, proving its uniform finite attainment, continuity and (T). Numerical D not required for this conclusion; bounded family depends only on universal prior stability constants and localization proof, not n or theta.

Upper construction uses k nearest k0; lower proof retains nonnegative leading difference. Established equality forces (2/3)(k-k0)^2/k=o(1) along every minimizer sequence, proving k=k0+o(n^(1/4)).

## 7. Remaining distinction and verification

Phi_all<=Phi_triangle because triangle trees admissible. Formula (3) makes every nonsingleton internal correction positive, but competing singleton degree penalties and additional interior cuts prevent concluding every such component can be replaced by a single star. For instance a cycle with many exterior ports per vertex can have rooted deficit below that of the corresponding high-degree star. The strict t=2,3 comparison is valid; general t>=4 comparison not established. Exact numerical D, equality or strict inequality between the functions, and nonconstancy of Phi_all are distinct next targets. The theorem nevertheless determines the full unrestricted bounded-order asymptotic through a finite-dimensional compact optimization instead of an O(1) interval.

[Exact diagnostic](../sims/nb_unrestricted_core24.py): 2,493 rational port mixtures (minimum Jensen remainder zero; minimum sampled two/three-port star improvement 157/220), five full-network vs local electrical identities, 171,686 integer transfer inequalities, 1,024 exact binary moment identities, and 148 leaf-pair path identities PASS. Rooted star counterexample is a triangle with 100 ports at each vertex and a point source on one port; its limiting deficit minus degree-300 singleton deficit is exactly -21639/256700. This does not contradict (3), which compares to the degree-penalty-adjusted cubic baseline, not an arbitrary-degree star. Finite checks supplementary, not basis for universal proof.

[Lean rational companion](../sims/NBUnrestrictedCore24.lean): Lean 4.36.0-rc2, all 13 named declarations PASS (12 depend only on propext, Classical.choice, Quot.sound; one axiom-free), no sorryAx. Includes variance algebra, transfer margin and batch, midpoint-cut identity, cubic entropy reserve algebra, binary moment correction and constants. Network PSD, graph surgery, entropy, external Huffman theorem, prior stability and real asymptotics analytic, not end-to-end formalized.

No original numbered count change; author-level proof and external source-priority clearance pending, including independent review of cited prior stability and charge proofs. Local-edit error estimate, centroid localization and Huffman forest reduction are new.
