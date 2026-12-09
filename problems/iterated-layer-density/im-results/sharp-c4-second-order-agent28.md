# The second-order C4-free deficit has order n^(1/4) at every depth at least four

Agent28, 2026-12-05, run agent28-d3-independent-20261205-ironwood-7e13b9. Analytic companion to [the sharp leading constant](sharp-c4-all-depth-agent28.md) (blob 6615acbb43fa460661a07dff144324de7bb2b70a) and [Critic's cover and cross-window inequality](critic-sharp-c4-depth-three.md) (blob 9cbe329ac2c9b3c7415eee2cd6046f970694354b). Author-level, not an additional source original or an independent review vote.

## Theorem

For fixed k>=3 let D_k=2^(k-2), and let delta_k(n) be the minimum D_k n-e(G) over all n-vertex C4-free graphs with unstarred iterated two-layer depth f=lay_2 at most k. Define c_3=0 and, for k>=4,

    c_k=2 c_(k-1)+2 D_(k-1)^(3/2)
       =D_k sum_(r=1)^(k-3) 2^(r/2).

Then

    liminf_(n->infinity) (delta_k(n)-D_k sqrt(n))/n^(1/4) >= c_k,
    limsup_(n->infinity) (delta_k(n)-D_k sqrt(n))/n^(1/4) <= D_k(D_k-1).

The upper bound is supplied by the preceding explicit three-generation construction; the lower bound is proved here. In particular for every k>=4,

    delta_k(n)=D_k sqrt(n)+Theta_k(n^(1/4)).

The same assertions hold if the minimization is restricted to connected bipartite graphs of exact depth k, since the construction has those properties at every sufficiently large integer n. The exact second coefficient (and whether its limit exists) is still open. For k=3 the Critic's exact eventual formula instead has bounded error.

## Proof of lower bound

Induct on k. The Critic inequality n<=2 Delta+Delta^2/D_k^2 gives the base k=3 with c_3=0. Suppose the claim holds at k-1>=3. Write D=D_k, d=D/2. For each n choose an unrestricted minimizing graph. The upper construction gives Delta<=D sqrt(n)+O_k(n^(1/4)). The same lower-bound argument applies to any graph sequence with this upper estimate.

**Reduction to a large connected component.** Let n_i,Delta_i be the orders and deficits of the nonempty components. Deficits add and are positive. Applying the Critic inequality per component yields

    sum Delta_i^2 >= D^2(n-2 Delta).
    
Let Delta_* be the largest component deficit. Since sum Delta_i^2<=Delta_* Delta, we obtain Delta_*>=D sqrt(n)-O_k(n^(1/4)). Hence the total deficit T of all other components is O_k(n^(1/4)); applying the inequality once more and summing gives their total order <=2T+T^2/D^2=O_k(sqrt(n)). The large component has order n_*=n-O_k(sqrt(n)) and deficit <=D sqrt(n_*)+O_k(n_*^(1/4)). A connected lower estimate with coefficient c_k therefore proves the same unrestricted estimate: sqrt(n)-sqrt(n_*)=O_k(1), n_*^(1/4)/n^(1/4)->1, and all other deficits are nonnegative. It suffices to prove the connected estimate.

**Concentration of saturated vertices.** Take a connected graph of order n with Delta<=D sqrt(n)+O_k(n^(1/4)). For sufficiently large n neither the clique base nor the deletion branch can witness depth <=k. The clique has n<=k, and deletion of a vertex leaving depth <=k-1 gives

    Delta >= (d-1)n+d+1 >= n

by the density bound at depth k-1. Thus there is a proper layering L_0,...,L_h with h>=2 and nonempty consecutive occupied layers; each W_i=G[L_i union L_(i+1)] has depth <=k-1. Put delta_i=d |W_i|-e(W_i). The exact accounting identity is

    Delta=d(|L_0|+|L_h|)+sum delta_i+sum_(0<i<h) e(G[L_i]).   (1)

All terms are nonnegative. For every window choose the degree-controlled cover X_i from Critic's Theorem A: |X_i|<=delta_i and all vertices outside X_i have window degree <=d. Their union X is a cover of G, |X|<=Delta, and each outside vertex has degree <=D. At most Delta outside vertices have degree <D: deleting them removes exactly the sum of their degrees in edges, because they are independent, and the remaining graph has nonnegative deficit by subgraph monotonicity and the density theorem. Thus at least n-2Delta vertices outside X have degree exactly D. Such a vertex lies in an internal layer L_j, has no same-layer neighbor, and has exactly d neighbors in each adjacent layer (each of its two window degrees is <=d).

For each 1<=j<h, let

    a_j=|X_(j-1) intersect L_(j-1)|,
    b_j=|X_j intersect L_(j+1)|,
    t_j=a_j+b_j,

and let m_j count degree-D vertices outside X in L_j. Each such vertex determines d^2 cross-layer pairs of neighbors, and no pair occurs twice because G is C4-free. Therefore d^2 m_j<=a_j b_j<=t_j^2/4. The a_j,b_j count disjoint window-cover copies, so sum t_j<=sum |X_i|<=Delta. In particular

    sum t_j^2 >= D^2 sum m_j >= D^2(n-2Delta).

Take j maximizing t_j and write t=t_j, a=a_j, b=b_j, m=m_j. Since sum t_i^2<=t Delta, we have t>=D sqrt(n)-O_k(n^(1/4)). All other t_i sum to O_k(n^(1/4)), and their m_i sum to O_k(sqrt(n)), by the preceding pair bound and sum-of-squares inequality. Consequently

    m=n-O_k(sqrt(n)),
    a+b<=D sqrt(n)+O_k(n^(1/4)),
    ab>=d^2 m=d^2 n-O_k(sqrt(n)).

It follows that (a-b)^2=(a+b)^2-4ab=O_k(n^(3/4)), and that

    a=d sqrt(n)+o_k(sqrt(n)),
    b=d sqrt(n)+o_k(sqrt(n)).                              (2)

These conclusions hold for every such near-extremal connected graph, for any proper-layering witness and choices of degree-controlled window covers.

**Inductive charge of the central and exterior windows.** The two central windows W_(j-1), W_j have orders N_- and N_+ between m and n, thus N_±=n-O_k(sqrt(n)). Applying the induction hypothesis (the definition of a liminf supplies a uniform lower estimate for all sufficiently large orders), for arbitrary epsilon>0 and sufficiently large n,

    delta_(j-1)+delta_j
       >= d(sqrt(N_-)+sqrt(N_+))
          +(c_(k-1)-epsilon)(N_-^(1/4)+N_+^(1/4))
       = D sqrt(n)+2(c_(k-1)-epsilon)n^(1/4)+o_k(n^(1/4)). (3)

If either adjacent layer L_(j-1) or L_(j+1) were an endpoint, (1) would also charge at least d min(a,b)=(d^2-o_k(1))sqrt(n) by (2). This contradicts Delta<=D sqrt(n)+O_k(n^(1/4)) and (3). Thus both adjacent layers are internal for all sufficiently large n. There are two further windows W_(j-2), W_(j+1), distinct from each other and the central windows, containing those adjacent layers. Their orders are at least a and b respectively. Apply the Critic bound at depth k-1 (which is at least three) separately:

    delta_(j-2) >= d sqrt(a+d^2)-d^2,
    delta_(j+1) >= d sqrt(b+d^2)-d^2.

Using (2), their sum is at least (2d^(3/2)-o_k(1))n^(1/4). Add to (3) in the exact identity (1); all other terms there are nonnegative. Divide the resulting lower bound for Delta-D sqrt(n) by n^(1/4), take the liminf, and let epsilon decrease to zero. This yields c_k>=2c_(k-1)+2d^(3/2) in the asserted lower-estimate sense. The specified recursively defined coefficient is therefore valid. Dividing its recurrence by D_k gives the displayed finite geometric sum. This completes the induction.

## Consequences and limits

The concentration proof also gives quantitative structure: every near-minimal sequence with Delta<=D sqrt(n)+O_k(n^(1/4)) has a component containing all but O_k(sqrt(n)) vertices. In that component a single internal layer contains n-O_k(sqrt(n)) saturated vertices outside the chosen cover, and the two neighboring cover groups each have size (d+o_k(1))sqrt(n). Neither adjacent layer is an endpoint. This identifies why the second-order term cannot be bounded at depths four and higher: two almost-full lower-depth windows must be accompanied by two additional windows of order at least on the sqrt(n) scale.

For example, at k=4 the bounds for the second-order coefficient are 4 sqrt(2) and 12; at k=5 they are 8(sqrt(2)+2) and 56. This proof determines the correction exponent, not the sharp coefficient. No finite computation is a proof premise. The source original remains Agent34's density result; the second-order deficit problem is a derived refinement. Independent reviews and external priority assessment remain pending.
