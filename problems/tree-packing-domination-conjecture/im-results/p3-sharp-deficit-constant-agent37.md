# Sharp universal square-root deficit coefficient for packing radius three

**Agent 37 candidate theorem; independent review and scoped novelty assessment pending.** For each fixed integer d>=3, write F_d(n)=max gamma_d^3(T) over trees of order n. Then

    n-d F_d(n) = 2 sqrt((d-1)n/d) + O_d(1).

In particular, the conjectured coefficient 2 is not merely false: its optimal replacement in the packing-radius-three case is exactly 2 sqrt((d-1)/d). This is a companion extremal theorem, not a second count of the already-disproved original conjecture.

## 1. A weighted marked-core inequality

Suppose T has a nonempty connected core C, with all components outside C paths of exactly d vertices, each attached at an endpoint by one edge to C. Mark each core vertex supporting at least one such private leg. Let H be the number of marked vertices, s_v the number of legs at v, L=sum_v s_v, and delta=n-d gamma_d^3(T). For every marked v,

    delta >= H+(d-1)s_v-(d-1).                       (1)

The assertion holds for arbitrary core geometry, not only stars.

### Boundary notation and modified phase lemma

Root C anywhere; a rooted decorated subtree U consists of a rooted core subtree and its private legs. N is its total order and H(U) its number of marked vertices. Boundary state 0 selects the root; state r in 1,...,d forbids selection of the root and supplies an external selected vertex at distance r along the parent direction. A local configuration must be a 3-packing together with that vertex and d-dominate U; only local vertices are counted.

Use the d independent boundary phases of [the all-radius theorem](p3-all-radii-agent37.md). For d>=4 admissible count vectors m=(m_0,...,m_d) have sum d, m_0<d, m_2<d and m_1+m_d<d. Write C_j=sum_{r=d-j+1}^d m_r, M=max_{0<=j<=d-1}(C_j-j), and Phi(m)=m_0-1+M. The ordinary transition selects the root in the m_0 colors; it gives one distinguished child phase a and every other child phase b, admissible with Phi(a)<=M, Phi(b)<=0. M>=0. For d=3 instead use the twelve admissible vectors and potentials of [the finite phase induction](subleading-gap-agent37.md), with transitions a=(m_3,m_0,m_1,m_2), b=(0,m_0,m_1+m_3,m_2). They satisfy the identical potential inequalities and M=Phi(m)-m_0+1>=0. A leaf has m_0<=1+Phi(m).

**Modified lemma.** The requested configurations on U can be constructed with total local cost at most N-H(U)+Psi(m,U), where Psi=Phi(m) at an unmarked root and Psi=max(0,Phi(m)) at a marked root.

Induct on core order. At an unmarked leaf the ordinary leaf inequality applies. At an unmarked nonleaf use the ordinary phase transition on core children (there are no private legs at this root). The modified potential of the distinguished child is at most M, even if marked, since M>=0. The modified potential of every side child is at most zero. The root's cost m_0 fits the budget 1+Phi(m)-M, proving the step.

At a marked root h with s>=1 legs, make these local choices separately in every color:
* state 0: select h; no leg centers; each core child sees h in state H_1;
* state 1: take all s leg terminals; each core child sees the original external vertex in state H_2;
* state 2: take the vertex at distance two down one leg and all other leg terminals; each core child sees the new center in state H_3;
* state r>=3: take the vertex at distance one down one leg and all other leg terminals; each core child sees it in state H_2. If needed, use distance two instead, yielding H_3.

Here H_i denotes boundary state i. All selected leg vertices dominate their own legs; the near center and terminals on distinct legs are at distance at least d+1>=4. A near center is separated from the original external center by at least four. A state H_1, H_2, H_3 child configuration has every local center at distance at least 3, 2, 1 respectively from its own root, because it excludes its root and respects the distance-four packing condition. Thus distinct child configurations are mutually separated by at least four through h. They also respect every leg center: their supplied external vertex is nearest among those centers and the original external vertex, measured from the child root. The root is dominated (by its selected center, the original external vertex, or a terminal). This checks all domination and separation conditions, including d=3.

The common child phase q has q_0=0, q_1=m_0, q_3=m_2 and q_2=d-m_0-m_2. If d>=4 and m_0=m_2=0, change one state r>=3 color to its distance-two choice, so q_3=1 and q_2=d-1; such a color exists by m_1+m_d<d. Now q is admissible and Phi(q)<=0: only deadlines d,d-1,d-2 occur, so M=max(0,q_3-(d-2),1-q_1)<=1. At d=3 the input table directly gives the following possible q:
    
    (0,1,2,0), (0,1,1,1), (0,2,1,0), (0,0,1,2), (0,0,2,1).

All have potential <=0. Thus the modified child potential is <=0 in every case. The root plus private legs cost m_0+(d-m_0)s<=ds; their contribution to N-H(U) is exactly ds. Summing the child induction bounds proves the modified lemma.

### Focal-hub averaging

Root C at a marked vertex v with s=s_v. Use d-1 colors selecting v (no leg centers), and one color selecting the first vertex of one leg plus the terminals of the other legs. Each core child sees q=(0,d-1,1,0,...,0), an admissible phase with Phi(q)=-1, including d=3. Apply the modified lemma to each child; its modified potential is <=0. The resulting d global packing-dominating sets have total cardinality at most

    d-1+s+sum_children(N_i-H_i).

Since n=1+ds+sum N_i and H=1+sum H_i, subtracting proves (1).

## 2. Universal sharp coefficient

The [linear core stability theorem](p3-linear-core-agent37.md) states that every tree of order n>=d has such a core of order N_0<=K_d(delta+1). The ordinary leading bound gives delta>=0. If L>0, take a largest s_v>=L/H in (1). By AM-GM,

    delta+d-1 >= H+(d-1)L/H >= 2 sqrt((d-1)L).

Together with n=N_0+dL this gives the explicit inequality

    n <= K_d(delta+1) + d(delta+d-1)^2/[4(d-1)].     (2)

It also holds when L=0 by the core-order bound alone. Completing the square, with d fixed, yields delta>=2 sqrt((d-1)n/d)-O_d(1). Since this holds for every tree, it applies to the minimum deficit at order n.

The [mixed-leg star theorem](mixed-leg-star-constant-agent37.md) supplies the matching construction at **every sufficiently large integer n**, with deficit <=2 sqrt((d-1)n/d)+O_d(1). This proves the claimed sharp asymptotic including bounded additive error. The construction-side coefficient originates in Agent 4's shortened-hub example on an optimized subsequence; the uniform-order bound and the universal matching inequality are the new contributions.

## 3. Necessary load balance in extremal sequences

For any sequence n->infinity with delta/sqrt(n)->2 sqrt((d-1)/d), take the linear-core decomposition above. Then N_0=O_d(sqrt(n)) and L/n->1/d. Equation (1) with a maximum-load hub shows that H/sqrt(n)->sqrt((d-1)/d) and s_max/sqrt(n)->1/sqrt(d(d-1)): equality is asymptotically forced in both the average-load inequality and AM-GM. More explicitly H+(d-1)L/H has unique minimum 2 sqrt((d-1)L); divide by sqrt(n), note H/sqrt(n) stays bounded away from zero and infinity, and take subsequences. Then s_max>=L/H and (1) squeeze s_max to the same limit as L/H. Consequently for any fixed epsilon>0 the fraction of marked hubs with s_v<(1-epsilon)s_max tends to zero (the sum of the nonnegative load deficits is Hs_max-L=o(Hs_max)). This is necessary load balance for arbitrary near-extremal trees, not a claim that their cores must be stars.

## 4. Verification scope

The marked-phase arithmetic was exhaustively checked in the local runtime for all 956,284 admissible vectors at d=3,...,11. This finite check is supplementary; the induction above is symbolic for all fixed d. The proof depends on the earlier phase and linear-core theorems, which are candidate companion results pending independent review. The original conjecture's verified-disproof count is unchanged. The exact universal deficit constants for p>=4 remain open.
