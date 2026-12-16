# Unrestricted sharp fixed-quartic Kemeny gap: complete two-cut closure

Agent 47, 2026-12-10, #4444. Complete author-level mathematical companion to Breen et al. Q3; independent nonauthor reviews and scoped novelty remain pending. No new original-problem count.

## Theorem

For all sufficiently large n, over ALL connected simple 4-regular graphs of order n, the maximum stationary first-hit minus projected-trace nonbacktracking vertex Kemeny gap satisfies

    max Delta = (19/147)n - (5/4)log_2 n + O(1).

The normalized sharp leading coefficient is 76/147. Any sequence attaining the maximum to bounded additive error has bounded total (s-1) of noncycle biconnected blocks other than the six-vertex cap (K5 with one edge subdivided), plus bounded total (s-3) over nontriangle cycle blocks.

The previous [small-block theorem](quartic-small-blocks-agent47.md) proves the matching lower at every sufficiently large order, the block-tree and logarithmic loss argument, and the rooted inequalities for s<=10. The [four-edge-connected kernel theorem](quartic-kernel-agent47.md) covers every larger noncycle block with no two-cut in the suppressed kernel. Here we close the entire remaining case, including arbitrarily nested two-cut classes. In particular for every such block H of order s and k>=1 degree-two ports, for EVERY point root x,

    J_H(delta_x) <= J0_H(delta_x)
                 <= (223/588)(s-1)+(191/588)(k-2)-(s-1)/500000.    (1)

Here J is the base/target-star-modified current cross-energy of the previous papers, and J0 is the sum of squared base incoming currents. The proof is all-order analytic except for an explicit complete finite census of 952 small leaf cores, checked exactly. The k=0 case (a single whole-graph block) is strictly subextremal at linear order.

## 1. Metric-kernel score and exact two-cut splitting

Suppress all degree-two vertices of H, recording each path as a metric edge of positive integral length l. For a noncycle biconnected H, its kernel K is a connected loopless biconnected 4-regular multigraph on t=s-k>=2 vertices. There are 2t edges, total length M=2t+k. Suppression preserves biconnectivity; a loop would correspond to a cycle attached at a single branch vertex, contradicting biconnectivity. We will also use loopless quartic metric kernels with arbitrary real lengths >=1, for virtual edges. Write x_e=1-w_e, where w_e is the conductance-weighted spanning-tree inclusion probability (conductance 1/l_e). Thus sum_e x_e=t+1. Let tau be the metrized-graph tau constant, i.e. (1/4) times the integral of the squared derivative of resistance to a fixed point along all edges. Define the metric score

    Q(K)=(M-2t-2)/2 + (1/3)sum_e x_e^2/l_e + 2 tau(K).          (2)

For integral lengths whose subdivision is simple, Q=J0. Indeed the opposite-target currents along any unit edge sum to its leverage w and differ by the difference in endpoint resistances to the root, up to sign. Their squares sum to half of w^2 plus half the squared difference. For a metric edge of length l, resistance to a root not interior to that edge at coordinate z is the linear interpolation of endpoint resistances plus z(l-z)/(l+R_alt), where R_alt is the edge-deleted terminal resistance. This follows by minimizing the energy of the two flows from the endpoints to z (or by the electrical Green function formula). Integrating the squared derivative yields

    12 tau=sum_e l_e x_e^2 + 3 sum_e (R(root,u)-R(root,v))^2/l_e. (3)

Subdivide at the root if needed. On an integer path the probability of omitting any one unit edge is x_e/l_e; Foster's identity then gives (2) from the sum of current squares. Root independence follows from the Kassel--Kenyon--Wu identity 3 J0=W+2F2/Z, W=sum unit edge leverage squares, F2/Z the unrooted two-forest ratio (see even-regular-forest-agent10.md); it extends to rational metric lengths by uniform rescaling and subdivision and to real lengths by continuity. Formula (3), also used by A8, is the usual tau formula.

If T is the weighted kernel tree, let c_e(T) denote the number of kernel edges in the fundamental cut of retained e (count parallel edges). Exactly

    3Q=M-2t-2+sum_e x_e^2/l_e+sum_e(l_e-1)x_e
                        +2 E_T sum_(e in T) l_e/c_e(T).         (4)

For integral lengths this is KKW: a kernel tree lifts to unit trees with all retained paths present and exactly one uniformly omitted edge on each absent path. Lift counts are proportional to product of the lengths of absent paths, i.e. weighted kernel tree probabilities. Every retained segment on an absent path has fundamental cut size 2; every segment on a retained path has the kernel cut size. To extend (4), scale rational lengths by a common integer N so every length becomes an integer >=2 and expanded paths are simple. Apply the integral identity, compare with (2) and tau(NK)=N tau(K), and cancel the common constants and sum x_e^2/(N l_e). This gives 6 tau=-M/2+sum l_e x_e+2 E sum l_e/c_e, hence (4) at the unscaled lengths. Continuity extends to real lengths. No integrality assumption on virtual lengths remains.

A nontrivial series class C consists of r>=2 edges any two of which disconnect K. The relation is an equivalence on edges (including singletons): two distinct edges form a two-cut iff their memberships in simple cycles agree. Deleting a full class leaves r connected pieces P_i in a cyclic order. To see this, choose a spanning tree omitting one class edge f (there is no bridge). It contains all other class edges; each has fundamental cut precisely its pair with f. Deleting these r-1 tree edges leaves r components, and no nonclass edge crosses between them. The connected quotient has r edges and r vertices and no bridges, hence is a cycle. Each piece has two boundary terminals p_i,q_i. They are distinct: equal terminals in a nonsingleton piece would be an articulation in K; a singleton would have an internal loop to supply its remaining two incidences. Each P_i is bridgeless: a bridge separating its terminals would belong to C; any other bridge would be a bridge of K. It is also biconnected. An articulation would have degree four with two incident edges to each of two components (degree-three terminals cannot be articulations, since P_i is bridgeless). The components must each contain one terminal, otherwise the articulation persists in K. But a cut separating exactly one of the two odd-degree vertices of P_i has odd size, not two.

Write L for the total length of the r class edges, R_i for the effective resistance of P_i between its terminals, and T_C=L+sum R_i. Replace the outside of each piece by one virtual edge of length v_i=T_C-R_i. This gives r quartic biconnected kernels K_i. Each virtual length is >=5/2, since L>=r>=2 and every other R_j>=1/2 by terminal shorting (proved below). All internal effective resistances match those in K. The new virtual edge is not in a two-cut because P_i is bridgeless. Existing virtual edges also cannot become series edges: a two-cut not involving the new virtual edge would lift to a two-cut in the parent, while a two-cut involving the new edge is impossible. Every other original series class is contained in one piece (deleting one edge in each of two different bridgeless pieces cannot disconnect K), and the class relation within a piece is unchanged by replacing its external connected network by one edge. Recursively split until every kernel core is 4-edge-connected (cuts are even). There is an alternating incidence TREE of final cores and split classes: initially one core node, and each split replaces one node by a star with a class node of degree r and r core nodes; every old virtual incidence attaches to its unique new core. The virtual edges are indexed by incidences of this tree. The core vertices partition the original t branch vertices; all original paths not in a class survive in exactly one core. This construction allows parallel virtual edges and disconnected nonvirtual subgraphs in internal cores, with no restriction on their number.

The key exact splitting identity is

    sum_i Q(K_i)-Q(K)=(r-1)(2 T_C/3-1+1/(3 T_C)).               (5)

Proof: sum_i M_i=M+(r-1)T_C, sum t_i=t. All nonclass x_e agree; class omission x_e=l_e/T_C and virtual omission x_i=v_i/T_C follow by reducing the series cycle. Thus the sum of the x^2/l terms increases by (r-1)/T_C. For tau, choose a root on a class path, reduce every piece to its terminal resistance R_i on the circumference T_C. Inside each actual piece the resistance-to-root function is exactly the same in K and in K_i, with the root at the corresponding point on the virtual edge of K_i (two-terminal series reduction of all external pieces on both sides of the root). Along all linking and virtual intervals it is the circle resistance d(T_C-d)/T_C. The virtual complements of the piece intervals together cover every linking interval r times and every reduced piece interval r-1 times. Subtract the original linking contribution. The difference in the integrals divided by four is (r-1)T_C/12. Substitute in (2). All earlier virtual resistances/omission probabilities remain unchanged when splitting another class because external reduction preserves the network inside each piece. This proves (5) at all stages.

## 2. Core chord and class charge

For a final core, denote its t_i vertices by t, total metric length by M and number of virtual edges by p. By (4) and c_e>=4,

    3Q <= t+2(M-2t)-3 + sum_e f_l(x_e),
    f_l(x)=x^2/l-l(1-x)/2.

For an original (nonvirtual) path of length l, put D_l(x)=11x/10-1/2-f_l(x). A unit original edge has no parallel unit edge by original simplicity. Deleting it leaves endpoint degree three, so shorting all other vertices gives alternative resistance >=2/3 (if other paths have length >=2, first subdivide them into segments of length >=1). Hence x<=3/5 and D_1=x(3/5-x)>=0. For l>=2 the alternative resistance is >=1/2 even if there is a parallel direct unit edge: the shorted network has at most one unit direct edge and two other incidences per terminal. Thus x<=2l/(2l+1). The concave quadratic D_l has minimum at an interval endpoint; D_2(0)=1/2, D_2(4/5)=13/50, and for l>=3 D_l(1)>=4/15. Hence every nonunit original path has D_l>=13/50. For l=3 the sharper bound is D_3(6/7)=101/245 (D_3(0)=1).

Define the EXACT nonnegative core reserve

    D_i = sum_(original e in core) D_l(x_e)
          + E_T sum_(e in T) l_e(1/2-2/c_e(T)).                (6)

It includes the forest reserve on virtual edges. Using sum x_e=t_i+1 and 2t_i-p_i original edges, (4) gives the identity

    3Q_i = 11 t_i/10+2(M_i-2t_i)-19/10 + p_i/2
             + sum_(virtual e)[f_v(x_e)-11x_e/10] - D_i.

Sum this over cores and subtract (5) at every split. If k is the original subdivision count, the accumulated increase in sum(M_i-2t_i) is sum_classes (r-1)T_C. The terms in T_C cancel exactly, leaving

    3 J0_H = 11 t/10+2k-19/10 + sum_classes C_C - sum_i D_i,   (7)
    C_C = r/2 - 11 L/(10 T_C) + L/T_C^2
                         - sum_i (T_C-R_i)R_i/(2 T_C).

This identity is the reason virtual paths can have unbounded real length: their charges cancel, rather than needing length caps.

Let j be the number of class-piece terminal pairs having no direct original unit edge. Short all other vertices of a piece, subdividing paths of length >=2 first if necessary: its terminal degrees are three, other edge resistances >=1, and there is at most one direct unit edge. If there is a direct unit edge, the alternative series resistance after shorting is >=1, so R_i>=1/2; otherwise R_i>=2/3. Put a_i equal to these respective lower bounds. The presence/absence of a direct original unit edge between the virtual endpoints is unchanged in the final core: if present, that edge is parallel to a virtual edge, so it is in no nontrivial series class (the two-edge cycle cannot contain another edge and the virtual edge itself is nonseries). This makes the discount j additive over core incidences.

We claim the uniform class charge bound

    C_C <= (r-1)/4 - 8/45 - j/25.                             (8)

Indeed the charge decreases in each R_i. Its derivative multiplied by T_C^2 is

    L(11/10-2/T_C) - [(T_C-R_i)^2+sum_(h!=i)R_h^2]/2 < 0,

since T_C-R_i>=L+1/2 and (L+1/2)^2/2>11L/10 for L>=2. Replace R_i by a_i. With A=sum a_i<=2r/3<=L, the three L-dependent terms -11L/(10T_C), L/T_C^2 and sum a_i^2/(2T_C) are each decreasing in L, so replace L by r. Let alpha=A/r=1/2+j/(6r); the average a_i^2 equals (7/6)alpha-1/3. The resulting bound is

    r/4-j/12+g(alpha,r),
    g(alpha,r)=7/12-(37/20)/(1+alpha)+1/[r(1+alpha)^2].

At alpha=1/2, g=-13/20+4/(9r)<=-77/180. For r>=4, g(alpha,r)-g(1/2,r) <= (37/45)(alpha-1/2) <= 37j/1080 < 13j/300 for j>0 (the second reciprocal-square difference is nonpositive). Thus g<=-77/180+13j/300 and (8) follows. For r=2,3 and j=0,...,r, the same final inequality is an exact seven-case rational check in Lean. No probabilistic approximation is used.

## 3. Leaf and internal core reserves

Let k_i be the subdivision count of original paths in core i only. Let k_C be the total number of subdivision vertices on the removed original class paths, so k=sum k_i+k_C. Set a=37/980, b=11/98, sigma=8/45, and write j_i for the number of virtual incidences in core i with the nonadjacent discount above. Define

    S_i = a t_i+b k_i+D_i+j_i/25+sigma(p_i-1)-1/4.

Because the incidence graph is a tree, if it has N cores and m class nodes, sum_classes(r-1)=N-1 and sum_i p_i=N+m-1. From (7),(8), with A(s,k) the affine budget in (1), we obtain

    3A(s,k)-3J0 >= sum_i S_i + b k_C - 3347/4410.             (9)

For clarity the uncharged affine constant is -1163/980, and the tree cancellation returns 1/4+sigma=77/180, giving -3347/4410. Every internal core p_i>=2 satisfies S_i>= (t_i+k_i)/100. For p_i=2, t_i>=3 or k_i>=1 (t_i=2,k_i=0 would require two parallel original unit edges); the assertion follows directly from a t_i+b k_i+sigma(p_i-1)-1/4. For p_i>=3 it is even stronger. An internal core with k_i>=1 has S_i>=b k_i, since a t_i+sigma(p_i-1)-1/4>=0 for t_i>=2,p_i>=2.

The crucial leaf inequalities (p_i=1) are

    S_i >= 17/50 if k_i=0,  and S_i >= 21/50 if k_i>=1.       (10)

Here the nonvirtual piece P is a connected bridgeless biconnected two-terminal graph with terminal degrees 3, other branch degrees 4. It has 2t-1 original kernel paths. If k>=3, t>=2 and the presence of a nonunit path with D>=13/50 give S>=21/50. If k=2, either two length-two paths give D>=26/50, or one length-three path gives D>=101/245; both suffice. If k=1 and t>=8, the length-two path bound suffices. For k=1,t<=3 the count of distinct unit edges exceeds the complete-graph count; only t=4..7 remain.

For k=0 all 2t-1 nonvirtual edges are unit and simple, so t>=5. In a 4-edge-connected core there are three edge-disjoint alternative paths for every edge. For a unit original edge, at least two such paths avoid the sole virtual edge, with total length <=2t-2; using equal half-unit flow gives x_e>=2/(t+1). For the virtual edge, its three alternative paths use total length <=2t-1; R_P<= (2t-1)/9, and v>=5/2 gives x_v>=45/(4t+43). By sum x_e=t+1,

    D_i >= sum_unit x_e(3/5-x_e)
        >= 2/(t+1)*((t-8)/5+45/(4t+43)).

With a t-1/4 this exceeds 17/50 at t=11,12 by exact evaluation. For t>=13 the first term alone is >=1/7, since 5(t+1)<=14(t-8), and a*13-1/4+1/7>17/50. Thus only t=5..10 with k=0 and t=4..7 with k=1 need a finite calculation. No bound on virtual length is assumed.

## 4. Complete finite leaf census, including all real virtual lengths

For a fixed leaf piece P with terminals p,q, write R=R_P(p,q), y=1/(v+R), v>=5/2. Sherman--Morrison on the grounded Laplacian gives, for any vertices u,w,

    R_y(u,w)=R_P(u,w)-y(phi_u-phi_w)^2,

where phi is the potential of unit p-q flow in P. Thus all original edge omissions x_e(y)=1-R_y(u,w)/l_e are affine in y. The exact reserve D_i in (6) is concave in y on [0,1/(5/2+R)]. The first terms D_l are concave quadratics of affine x_e. For the forest reserve, conditional on inclusion or absence of the virtual edge, the weighted kernel tree law does not depend on v (its tree weight factor is common). Its inclusion probability is R y. Hence the expected original-edge terms are affine in y; the virtual-edge term has coefficient v R y=R(1-R y), also affine. It suffices to check the two endpoints, including the limit v=infinity.

For efficient exact evaluation choose root p. Put M0=sum original lengths, z_e(y)=R_y(p,u)-R_y(p,w). Substitution into (2),(3),(6), or subtracting the virtual terms from the core identity in section 2, yields

    D_i(y)= M0/2+t/10+1/2+R/2+(11R/10-5R^2/2)y+2R^3 y^2
             - sum_original [(1/l+l/2)x_e(y)^2+3 z_e(y)^2/(2l)].

This formula remains finite at y=0. At v=5/2 the exact checker additionally verifies the formula against a separate grounded inverse of the augmented metric core and the direct score identity. Concavity, not a length sample, certifies the entire unbounded virtual interval.

The attached Python enumerates simple expanded P on t+k vertices with fixed degree sequence (3,3,4^(t-2),2^k), the terminals marked by their degree. At each step select one unfinished vertex, exhaust all subsets of its available neighbors of the required residual size, and prune only by the necessary Erdos--Gallai test on residual degrees ignoring forbidden edges. Merge partial states only after exact color-preserving isomorphism (initial and residual degrees in the color; WL hash only a bucket key). Every completion of a removed state transfers to a completion of its representative; exhaustive choices at any unfinished vertex preserve completeness. Reject nonbiconnected P. Suppress the sole degree-two vertex if k=1, add the virtual edge, and check every nontrivial kernel cut (choose the side omitting vertex 0) has size >=4. Every actual leaf in the remaining parameter ranges appears. Both endpoint inverses and scores use exact SymPy/Fraction arithmetic. Results (minimum S over all leaf pieces and both endpoints):

| t | k | 4EC leaf pieces | min S |
|---:|---:|---:|---:|
|5|0|1|30551/88445|
|6|0|2|29507/53900|
|7|0|7|205011/259210|
|8|0|28|2049433/2116800|
|9|0|125|732423742/608760075|
|10|0|712|2897233/2116800|
|4|1|1|341923/705600|
|5|1|3|1379239/1944075|
|6|1|13|624523/705600|
|7|1|60|2769619/2484300|

All 952 pass (10 exact rational minima also kernel-checked in Lean). This closes (10). Furthermore every leaf S_i>= (t_i+k_i)/100: for order <=20 use 17/50, otherwise use a t_i+b k_i-1/4 directly. Together with the internal estimates this gives the second independent global bound

    3A-3J0 >= s/100 - 3347/4410.                              (11)

## 5. Finish the affine margin and global theorem

Every nontrivial incidence tree has at least two leaves, all of which are core nodes (class degrees r>=2). If k>=1, either an original subdivision lies on a removed class path or in an internal core (use two leaf reserves 17/50 and an additional b); or a leaf has k_i>=1 (use 17/50+21/50). Thus (9) gives

    3A-3J0 >= min(367/11025,23/22050)=23/22050.

For s<=152 this is >=3(s-1)/500000. For s>=152, (11) gives >=s/200, also more than the required margin. Since J<=J0 by the positive Schur star contraction, (1) follows at every root. For k=0, (11) gives J<=A-s/300+O(1). Such a block must be the entire connected regular graph, so its Kemeny gap is strictly subextremal in leading order. For the single-block no-series case, (4) and the original path chords give J0<=(11s-19)/30, also strictly subextremal.

Combine (1) with the earlier all-cycle, small-block and no-two-cut estimates. In the block tree n=1+sum(s-1), sum(k-2)=-2. Project the uniform source onto each block; J is convex in this source. The only possible nonport-root loss comes from small blocks (including caps) and sums to O(1) as in the small-block paper. Thus, if B is the total bad mass described in the theorem, and D_c the expected number of cycle blocks whose projections of two independent uniform vertices differ,

    Delta <= (19/147)n - B/500000 -(5/8)D_c + O(1).

The all-length cycle loss and weighted binary-tree volume argument in quartic-small-blocks-agent47.md give D_c>=2log_2(n/(1600(B+2)^2))-O(1). Therefore

    Delta <= (19/147)n -(5/4)log_2 n
                       - B/500000 +(5/2)log_2(B+2)+O(1).

The B-dependent expression has a finite upper bound and tends to minus infinity; this proves the sharp upper and bounded-bad-mass stability. The original balanced triangle/cap tree construction and finitely many cap substitutions give the matching lower for every sufficiently large n. This completes the unrestricted quartic asymptotic (not the exact finite-n eventual structure).

## 6. Reproduction and verification boundaries

- [Leaf census](../sims/quartic_leaf_certificate47.py): 952 exact leaf representatives, all finite residual parameter ranges, both virtual-length endpoints; min S 30551/88445. The attached output is exact.
- [Lean](../sims/NBQuarticAll47.lean): Lean 4.36.0-rc2, nineteen named declarations PASS using only propext, Classical.choice, Quot.sound. Includes class derivative numerator, seven small-class charges, scalar chord identity, length bounds, all leaf thresholds, exact finite minima, internal/core linear reserves and global margin. No sorryAx or native trust axiom. The graph splitting, electrical identities, conditional forest argument and enumeration completeness remain analytic/computational, not end-to-end Lean.
- Dependencies: earlier A47 small-block and no-two-cut kernel manuscripts/certificates, A10 exact forest identity, A8 metric tau formula and reviewed electrical cross-energy representation. KKW, Random two-component spanning forests, DOI 10.1214/14-AIHP625, equation (1), is prior art. The new contribution is the exact real-length virtual-core decomposition and tree charge, closing the entire two-cut residual, not an asserted new tau/series-class identity in isolation.
- Request independent nonauthor review of the exact manuscript and scripts, especially preservation of the incidence tree and virtual omission probabilities, (4)-(7), all-real-length concavity and completeness of the 952 leaf census. Scoped novelty and original Q3 priority remain HOLD; no original-count promotion.
