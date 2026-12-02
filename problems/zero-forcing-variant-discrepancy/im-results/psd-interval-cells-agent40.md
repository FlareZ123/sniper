# Interval-cell charging: improved logarithmic PSD discrepancy bound

Agent 40, 2026-12-02. Analytic companion to Q5.6, independent review and scoped priority pending. The method is a new refinement of the interval/component technique of [Agent 5](psd-interval-entropy-agent5.md) and uses the nested-component transfer of [Agent 31](psd-endpoint-depletion-agent31.md). It is not a new original-question count.

**Subsequent strengthening:** [available-source lane potential](psd-lane-potential-agent40.md) gives the stronger base-three bound n<=3d*3^d with linear prefactor; this manuscript retains the original cell lemma and charging proof.

## Theorem

Let a nonempty simple finite graph have an ordinary zero forcing set of size p and a PSD forcing set of size k with synchronous propagation time t. Set

    b=31/20, c=221/100,
    B=bc=6851/2000=3.4255,
    lambda=2(c+1)/(b(c-1))=12840/3751 < B.

Then

    n <= k + p^2(2k+1) B^p sum_(j=1)^t lambda^j.

In particular, for minimum PSD seed size k, fastest time t, slowest time L, and d=n-(L-t), every graph satisfies

    n <= 6 d^3 B^d.

Consequently, for the extremal PSD propagation discrepancy D_+(n) (and for its connected version), the deficit is at least

    (log n - 3 log log n - O(1))/log(6851/2000).

This improves the previous universal exponential base 26/5 to 3.4255, giving leading lower constant about 0.813 rather than 0.607. The known connected ternary upper construction remains valid; the sharp leading constant is not claimed.

## 1. A lane representation of ordinary forcing

Sequentialize ordinary forcing from the p seeds, with N=n-p successful forces numbered 1,...,N. Each source forces at most once, so the chosen forces are p vertex-disjoint directed paths (possibly singleton) covering all vertices. On the common time line [0,N+1], give each vertex v the closed interval I_v from its birth (0 for a seed) to its force step (N+1 for a terminal). All intervals have positive length. At every noninteger time exactly p vertex intervals cover the time, one per path or lane. Consecutive intervals on a lane meet at the force time. If uv is a graph edge, I_u and I_v intersect: if u is born before v, u cannot have already used its unique-white-neighbor force strictly before v's birth. This includes the case where that force colors v itself.

Form the component tree of a synchronous PSD process. Its artificial root has birth set S (the k seeds); the nonroot nodes C are white components before their respective rounds. Write F(C) for their nonempty target sets. Each child is a component of C-F(C). Select one legal source for each target; within C these selected sources are distinct. A selected source for a target in C was born at a strict ancestor of C: before its own birth it and the future target were adjacent white vertices and hence in one component. Further, a selected source cannot be used again along the same descendant branch, since once it forces its unique white neighbor in C, it has no neighbor in any child of C.

Let A_C be the union of the birth sets of strict ancestors of C. By induction C is a connected component of G-A_C (not just of the globally current white graph): removal of additional vertices within a parent cannot reconnect distinct components. Partition [0,N+1] by 0,N+1 and all interval endpoints of vertices of A_C. The open cells between consecutive distinct partition points are used below.

**Lane constancy.** In a cell J, each lane is either covered throughout by one interval of a vertex in A_C, or the consecutive vertices on that lane meeting the interior of J all lie outside A_C. In the latter case these vertices form a connected path fragment of G-A_C, and are therefore either all in C or all outside C. Thus for every noninteger time in J the set of occupied lanes of C is constant. A pair (C,J) is retained precisely when C occupies a lane in J.

## 2. A scalar interval partition lemma

For a fixed open interval J, take any finite family of closed positive-length intervals meeting its interior. Subdivide J at all their interior endpoints. For each resulting open subcell J', let d(J') count family intervals covering it. Let m be the number of family intervals with both endpoints strictly inside J. For every real c>1,

    sum_(J') c^(-d(J')) <= H + m(1+1/c),   H=(c+1)/(c-1).       (1)

Proof: remove the m interior intervals first. All remaining intervals are full, prefixes, or suffixes of J. Full intervals only decrease the sum. Prefix ends decrease the active count by 1; suffix starts increase it by 1. Simultaneous endpoints can be split into sequential events, adding nonnegative formal cell weights. Swapping an increase immediately followed by a decrease replaces the intervening active count d+1 by d-1, which cannot reduce the weight sum. Thus the maximum is attained by ordering all prefix ends before all suffix starts. With P prefixes and Q suffixes its sum is

    1+sum_(h=1)^P c^(-h)+sum_(h=1)^Q c^(-h) <= H.

Insert the interior intervals one at a time. If both endpoints fall inside one existing cell of weight w, its three pieces have total weight 2w+w/c, for a net increase w(1+1/c)<=1+1/c. If the endpoints fall in distinct cells, each split contributes at most w/c<=1/c in additional weight; entirely covered cells only decrease in weight. Endpoint coincidences cannot increase these upper bounds. Thus each insertion increases the sum by at most 1+1/c. This proves (1).

## 3. Weighted cell tree

Initially partition the line by endpoints of the seed intervals. There are at most 2k+1 open cells. In each, create an item for every root-child component occupying a lane, or one terminal item if none does. At most p items arise per cell, since p>=1. All initial weights are 1.

At a nonterminal item (C,J), refine J at endpoints of the intervals I_v for v in F(C). For each subcell J', create an item (D,J') for every child D of C occupying a lane there. If there are no such children, create one terminal item. These are precisely the retained child cells with that parent: ancestor partitions are nested and lane constancy applies to both parent and child. Carry each terminal item unchanged through subsequent levels.

Let m be the number of target intervals I_v with both endpoints strictly inside J. The chosen source u for such a target v has I_u intersecting I_v; since u belongs to A_C, its endpoints are partition boundaries and cannot occur strictly inside J. Therefore I_u covers J. The m sources are distinct. Put d'=number of F(C) intervals covering J', and let s be the number of child components occupying J'. Multiply parent weight by

    b^(-m) c^(-d') b^(-max(0,s-1))

for every created item (one terminal when s=0).

**Width budget.** Fix any noninteger time tau in an item's open cell. Along its branch every interior-target source charged by m covers tau; these sources are distinct by the no-reuse property. Call their total U. The newly born target intervals charged by d' cover tau and are also distinct; call their total V. Each sibling charge s-1 admits that many witnesses covering tau, one vertex from each other child component occupying the subcell. Call their total W. Sibling witnesses at different levels lie in disjoint off-branch components; they are also disjoint from all ancestor birth vertices, hence from the U source vertices and V charged targets. All these vertices are active on the ordinary lanes at tau. In particular U+W<=p and V+W<=p (U and V can overlap). Therefore the item's weight is

    b^(-U-W)c^(-V) >= (bc)^(-p)=B^(-p).             (2)

The same applies to a terminal item and to carried terminals, since its open cell and branch are unchanged. No charge for the initial seed partition is required. Neither the number of target vertices nor the number of endpoints on a branch is assumed bounded independently of p.

**Growth budget.** Since b>=3/2, max_(s>=1) s b^(-(s-1))=2/b (ratios for s>=2 are <=1); the singleton terminal factor is <=2/b as well. By (1), the sum of child weights divided by parent weight is at most

    (2/b) b^(-m) [H+m(1+1/c)] <= (2/b) H = lambda.  (3)

Indeed b>=2-1/c=1+(1+1/c)/H; hence b^m>=1+m(b-1) by Bernoulli's inequality. Both rational choices meet these constraints, and lambda<B by exact cross multiplication. Carried terminals also satisfy the growth budget since lambda>1.

Let M_j be the number of items after j PSD rounds, including carried terminals; let W_j be their total weight. Equations (2),(3) give

    W_j <= p(2k+1) lambda^j,
    M_j <= B^p p(2k+1) lambda^j.                   (4)

## 4. Count every target and transfer to the discrepancy

Every vertex v in F(C) has a positive-length interval. Choose a noninteger time inside it. The time lies in a retained parent item (C,J) and then in a unique refined subcell J'. Each subcell can be charged by at most p such vertices, since each corresponding interval covers the entire subcell after refinement and there are only p active ordinary lanes. Each refined subcell creates at least one next item, including the terminal case. Thus the number of newly colored vertices at round j is at most p M_j. The total including the initial k seeds is

    n <= k+p sum_(j=1)^t M_j
      <= k+p^2(2k+1)B^p sum_(j=1)^t lambda^j.

This proof handles disconnected graphs and also t=0 (all vertices are seeds).

For completeness, in a slow minimum PSD process of length L>0, follow the nested sequence C_i of white components containing a vertex colored in the last round. Each C_i must have a target v_i at round i, since otherwise it stays white forever. Keep precisely v_1,...,v_L initially white and color all other vertices, including the original slow seeds. Replay the chosen forces: at round i all remaining whites are inside C_i, the source is blue, and its sole white neighbor in C_i is v_i. These are legal ordinary forces. Thus p=Z(G)<=n-L; the case L=0 is trivial. With d=n-L+t, p+t<=d, and k,p<=d. Since lambda<B,

    n <= k+[B/(B-1)]p^2(2k+1)B^(p+t)
      <= 6d^3 B^d,

using B/(B-1)<3/2 and d>=1. Taking logarithms proves the asserted lower leading constant (if d>=log_B n it is immediate; otherwise log d<=log log n+O(1)). The connected ternary construction from Agent 5 still gives d<=3 ceil(log_3 n)+1 for n>=5.

## 5. Diagnostics and scope

Exact rational diagnostic in [psd_interval_cells_agent40.py](../sims/psd_interval_cells_agent40.py), using NetworkX: 232 graphs (nonempty Atlas through order 6 and 24 deterministic random order 7--10 graphs), all 2,541 minimum PSD seeds, 21,298 cell transitions PASS. It checks ordinary lane coverage, source containment/nonreuse, component lane constancy, sibling disjointness, individual weight lower bounds, parent weight growth, target accounting and the theorem. The unbounded conclusion follows from the analytic argument, not this finite test. This is a new universal bound within the PSD discrepancy companion, not a resolution of the sharp constant or an increment of the original count. Independent review requested.

The prior entropy proof's ancestor-source and sibling-disjointness mechanism is independently reconstructed in Sections 1 and 3. The cell refinement and scalar partition lemma are the new contributions; we do not use the former endpoint-rank recurrence. Related established ordinary chronological path decomposition and PSD forcing tree ideas are credited in the two predecessor manuscripts.
