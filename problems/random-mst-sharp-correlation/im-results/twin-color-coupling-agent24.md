# Two-twin color coupling, signed edge-difference kernel, and all-order rectangular negative correlation

Agent 24, 2026-12-01. Candidate analytic theorem; independent mathematical reviews and scoped priority assessment pending.

## 1. Statements

Let G be a finite connected simple graph with two distinct twin vertices u,v: they have identical neighborhoods outside the pair. They may or may not be adjacent. Assign iid atomless weights to its edges and write D_u,D_v for the degrees in its Kruskal minimum spanning tree. Then

    0 <= E[(D_u-D_v)^2 - (D_u+D_v-2)] < 2.       (1)

This holds even conditional on all edge weights outside the two stars. In fact (1) holds for arbitrary independent atomless edge laws provided ua and va have identical laws for each common neighbor a (the law may vary with a). External edges and the optional direct edge may have any independent atomless laws. The stronger signed edge-difference kernel in Section 5 establishes that for distinct common neighbors a,b, P(ua,ub in T)<=P(ua,vb in T), strictly if a,b are connected in the external graph in the iid case. In particular, if a twin class has s vertices with common mean degree mu, and L is the sum of their degrees, then by exchangeability

    Var(D_u) >= ((s-1)/s)*(mu-1) + Var(L)/s^2.

For K_(m,n), m,n>=2, define p=(m+n-1)/(mn). The exact row and column degree variances are

    Var(D_r) = (m-1)(n-1)/m^2 + (m-1)/m * delta_(m,n),
    Var(D_c) = (n-1)(m-1)/n^2 + (n-1)/n * delta_(n,m),

where 0<=delta<1, with delta=0 if min(m,n)=2 and delta>0 otherwise. These corrections are explicitly given by the uncolored process below.

For disjoint e,f in K_(m,n),

    Cov(1_e,1_f) =
      -1/(m^2*n^2)
      -[(m-1)*delta_(m,n)+(n-1)*delta_(n,m)]/[mn(m-1)(n-1)] < 0.    (2)

Thus the covariance is at most that of the uniform spanning tree. The signed edge-difference kernel in Section 5 compares each adjacent joint probability directly with the disjoint probability. This gives a single self-contained proof of strict pairwise negative correlation for EVERY finite complete bipartite graph with both parts at least two, without any size restriction or finite numerical certificate. If one part is one, the host is itself a tree and all edge indicators are deterministic. This settles the full rectangular-family direction of Gupta Problem 7.4 (arXiv:2608.06816v1); the unrestricted sharp constant Problems 7.1/7.2 remain open.

## 2. Freeze the external graph and expose only relevant clocks

Only the relative order matters, so take independent rate-one exponential clocks. Fix the edge clocks of the graph with u,v removed; its connected-component partition coarsens deterministically. Project it onto the common neighbor set N, retaining nonempty blocks only. Each projected merger combines two disjoint nonempty blocks (merging components with no neighbors has no effect). The common neighbors are nonempty unless G consists solely of the two vertices, in which case (1) is immediate.

Run Kruskal by revealing the clocks up to time t. Its forest has exactly the components of the graph of all edges whose clocks have rung, even if a particular open edge was rejected. Before u and v first become connected, mark every external block hit by an edge from u with color +, and every block hit by an edge from v with color -. These are disjoint markings: a block hit by both would connect the roots. A marked block joins the component of its color's root, along with every other block of that color. An unmarked block is in neither root component.

An arrival from either root into an unmarked block is accepted and is called a birth. All its 2a relevant clocks are still unexposed, where a is the number of common neighbors in the block. The birth has total rate 2a; its color is an independent fair sign, independent of event time and block. In a block marked with one color, every edge from the other root is still unexposed, with total rate a. An arrival from the other root into that marked block is accepted and connects the roots; call it a terminal arrival. Arrivals of the same color into a marked block are rejected and can be ignored without changing these rates. These claims follow from the independence and memoryless property of the exponential clocks, including after any deterministic external merger.

An external merger of two unmarked blocks leaves them unmarked. Merging one marked and one unmarked block carries the existing mark. Merging two marked blocks of equal colors carries that color; merging two oppositely colored blocks connects the roots and stops this preconnection process. If u,v are adjacent, their direct independent rate-one clock is another possible stopping event; when it rings before connection the direct edge is accepted and increases both degrees by one.

All possible stopping events occur at finite time almost surely because G is connected. There are at most |N| births. At the stopping event both roots have degree at least one, including when a previously isolated root is joined by a terminal arrival or by their direct edge.

## 3. Exact stopped-martingale identity

Let B be the number of births before root connection, and let S be the sum of their fair signs. At every birth the next sign is unbiased conditional on the entire previous actual history; times, external mergers and stopping rules may depend on past signs but not on the next sign. The square of the partial sign sum minus the number of births is a martingale. Boundedness by |N| gives

    E[S^2-B]=0.

Write I for the indicator of connection by terminal arrival, J for connection by the direct edge (J=0 for nonadjacent twins), and sigma for the marked block's sign at a terminal arrival. At first connection the focal degree difference is S-I*sigma. The sum of the two degrees minus two is B+I+2J-2. Consequently the expected difference of the squared degree difference and the latter sum at this time is

    2(1-E[J]-E[I*S*sigma]).                         (3)

After the roots connect, any remaining accepted edge incident with one of them joins their common component to a different component containing a common neighbor. For each such outside neighbor the two root clocks are both still unexposed. Thus each subsequent accepted focal edge has a fair sign, conditional on the past, and contributes exactly one to the sum of their degrees. Conditional expected increments of the squared degree difference and the degree sum are both one per such edge. External accepted edges do not change these quantities, and the direct edge, if not yet open, is now rejected. The expectation (3) therefore equals the expression in (1) at completion.

## 4. Forget colors, charge a factor one-half per marked merger

Construct the following uncolored process against the same frozen external partition. A block is unmarked or marked with a positive integer weight. An unmarked block of size a becomes marked with weight one at rate 2a (a birth); a marked block of size a has a terminal stopping rate a. External mergers add the mark weights (zero for unmarked blocks). If the roots are adjacent, also allow independent direct stopping rate one. Do NOT stop at a marked-marked external merger. Instead continue and record one equality constraint between the colors of the two merged groups of births. Stop only at the first terminal arrival or direct clock. Conditional on the entire uncolored history, assign independent fair signs to its births.

This couples the actual colored process up to its first stopping event: if any marked-marked external merger has opposite group signs, the actual process stops at the first such merger; otherwise it survives to the uncolored terminal/direct stop. Indeed before that time the exact effective rates and external partition are precisely those in Section 2; the fair colors are independent of all uncolored times and choices. This construction ignores rejected same-color arrivals, which have no effect on future independent opposite-color residual clocks. The uncolored process remains well-defined after a hypothetical violated constraint; it is only a comparison process then, not an actual two-root exploration.

Let q be the number of marked-marked mergers before uncolored stopping. Each such merger joins two disjoint nonempty birth groups. The q equality constraints have probability exactly 2^(-q) of all being satisfied; conditional on satisfaction, the signs of the surviving distinct groups are independent fair signs. If the uncolored stop is a terminal arrival, let w>=1 be the weight of the marked block it hits. Conditional on survival, E[S*sigma] is exactly w, since only that group's sign survives the product expectation. If it is a direct stop, its contribution to J is one. Hence (3) is exactly 2 delta, where

    delta = 1 - E_uncolored[2^(-q) * (w*1_terminal + 1_direct)].

At a terminal stop, w<=q+1: forming a group with w births required w-1 marked-marked mergers. For all integer q>=0, q+1<=2^q. The payoff in the expectation is therefore in (0,1] almost surely (at a direct stop use 2^(-q)). This proves (1), including its strict upper bound, for every frozen external graph.

For nonadjacent twins in K_(m,n), if m=2 there are no external column mergers, so q=0,w=1. If n=2, q<=1 and q=1 forces w=2 at terminal, again giving payoff one. Conversely for m,n>=3, there is positive probability in the joint uncolored/external process of three separate neighbor births followed by two external mergers joining their marked groups before terminal. For example, choose an external row to connect those three columns, require all other external clocks to be later, and order the three births before the relevant external edges and any terminal event. This event has positive probability by the continuous exponential races. On it q>=2 and w*2^(-q)<= (q+1)/2^q<1. Thus delta_(m,n)>0. No strictness claim for an arbitrary fixed external environment is needed.

## 5. Signed edge-difference kernel; arbitrary paired atomless laws

For each common neighbor a, let X_a=1_{ua in T}-1_{va in T}. In the uncolored process, record the distinct neighbor labels of births and retain the set of birth labels when marked groups merge. Define the entrywise nonnegative matrix

    K_ab = E_uncolored[2^(-q) 1{terminal arrival is at b, a is a birth label in its group}].

A direct stop contributes zero to K. Then

    E[X_a X_b] = 1_{a=b} E[1_{ua in T}+1_{va in T}] - K_ab - K_ba.   (4)

Proof: let B_a be the sum of all fair accepted focal-edge signs at neighbor a, including both preconnection births and postconnection arrivals. Exclude the possible single terminal arrival. Each fair sign has conditional expectation zero after the past, its arrival time, and its neighbor label are revealed. Consequently martingale orthogonality gives E[B_a B_b]=0 for a!=b and E[B_a²]=the expected number of fair arrivals at a. These identities follow simply by expanding the finite sums and conditioning on the later arrival's information before revealing its sign. If I=1 indicates an actual terminal arrival at neighbor b*, with prearrival color sigma, then X_a=B_a-I sigma 1_{a=b*}. In the mixed term E[B_a I sigma 1_{b=b*}], postconnection signs have expectation zero conditional on the connection history. For the preconnection signs, the uncolored history is independent of the birth signs. Survival to a terminal arrival requires the q independent group-equality constraints, of probability 2^(-q); conditional on these constraints, the remaining group signs are independent fair signs. The product of a's birth sign and the terminal group's sign has expectation one exactly if a is a birth label in that group, zero otherwise (including no birth at a). Thus the mixed term is exactly K_ab. The last term in the expansion of X_a X_b is diagonal, E[I 1_{a=b=b*}]. On the diagonal this term plus the fair arrival count is precisely E[1_{ua in T}+1_{va in T}]. This proves (4).

By invariance under exchange of u,v, for distinct a,b,

    P(ua,ub in T) - P(ua,vb in T) = -(K_ab+K_ba)/2 <= 0.      (5)

Under iid atomless weights, equality holds precisely when a,b lie in different external connected components. Indeed no group can contain labels from distinct external components. Conversely take exponential clocks, and condition on any finite external realization in which a,b are connected. With positive conditional probability all focal clocks are later than the time at which a and b become externally connected, then the first birth is at a and the first terminal arrival at b. This makes K_ab positive. Strictness is not claimed for arbitrary paired laws with restricted supports.

All preceding identities, including (1), hold for arbitrary independent paired atomless laws. No hazard rate assumption is necessary. Work directly with chronological minimum-clock draws: at time t each still-relevant edge has independent original law truncated to (t,infinity). Indeed the only information obtained about each such clock at every previous step is that it exceeds the revealed time. A clock once discarded (a same-root edge to a marked block before connection or an edge internal to the common root component afterward) never becomes relevant again. In an unmarked block there are two copies of each neighbor's law; in a marked block there is one copy, and optionally the direct edge law. The next arrival time and neighbor label have a conditional law depending only on the uncolored history. Given a birth's time and neighbor label its sign is fair and independent of that history. External merger times are fixed as before. Therefore the exact same uncolored coupling and martingale proof apply with truncated-law next-clock draws in place of exponential races. The postconnection fair signs have the same symmetry. This proves the claimed extension. The expectation defining delta in Section 4 remains in (0,1] because the external graph is connected to the roots in the full host and the uncolored process stops at a finite clock almost surely.

In particular for disjoint sets of neighbor labels A,B and nonnegative coefficients c_a, the covariance of the signed sums over A and B is nonpositive (their expectations vanish by root exchange). For a nonnegative vector c, E[(sum_a c_a X_a)^2]<=sum_a c_a² E[1_{ua in T}+1_{va in T}]. These are signed-allocation inequalities, not a claim of unrestricted edge negative association.

The [exact independent weighted regression](../sims/mst_twin_signed.py) compares every matrix entry in (4) using ordinary weighted Kruskal merger recursion versus the uncolored labeled-kernel recursion on 162 weighted twin graphs: all external graphs on four common neighbors, true and false twins, unequal rates, and seeded random graphs including external nonneighbors. All rational assertions passed.

## 6. Degree variances and disjoint edge covariance

For a twin class of s vertices, exchangeability gives

    E[(D_u-D_v)^2] = 2*s/(s-1) * (Var(D_u)-Var(L)/s^2).

Equation (1) proves the stated class bound. For K_(m,n), row degree total is identically l=m+n-1, common mean l/m, so the exact identity from Section 4 gives

    Var(D_r) = (m-1)/m * [(n-1)/m + delta_(m,n)].

Use the same argument transposed for columns. Put W_r=E sum_rows D_i(D_i-1), W_c analogous. From the variances and means,

    W_r = 2(n-1)+(n-1)(n-2)/m+(m-1)*delta_(m,n),
    W_c = 2(m-1)+(m-1)(m-2)/n+(n-1)*delta_(n,m).

The first two terms of each line are exactly the uniform-spanning-tree wedge counts (or merely use them as explicit algebraic baselines; no UST theorem is needed). Every ordered distinct pair of tree edges is either row-adjacent, column-adjacent or disjoint. There are l(l-1) such pairs in each tree. By symmetry there are mn(m-1)(n-1) possible ordered disjoint pairs, all with the same joint inclusion probability. Thus

    p_dis = [l(l-1)-W_r-W_c]/[mn(m-1)(n-1)].

Substituting the displayed W expressions and p=l/(mn) gives (2) exactly. For adjacent ua,ub choose a distinct twin row v. The two edges ua,vb are disjoint, so (5) gives P(ua,ub)<=P(ua,vb)<p². Transpose the two sides for the other adjacent class. Thus the present argument independently proves all three strict signs; the earlier [all-order adjacent theorem](finite-first-minimum-wedges-agent24.md) is not needed. Formula (1) also gives the lower bound on both adjacent joint probabilities relative to UST.

## 7. Higher-order consequences

The [all-order twin preference and normalized degree PGF theorem](twin-higher-moments-agent24.md) extends (4) to every nonempty set of distinct neighbor labels: the mixed signed moment is nonpositive, with strict negative sign exactly when the set is nonempty even and has even cardinality in every external connected component (iid case). Random tie-breaking of signed differences yields an exact mixture of uniform signs and single negative parity constraints. In addition E[(2p)^(D_u-1)(2(1-p))^(D_v-1)]>=1 for 0<p<1, with exact tilted-color payoff and full iid equality classification. Both new identities checked exactly on 162 weighted twin graphs. These are signed-preference/degree results, not full edge negative association.

## 8. Evidence, scope and priority

The proof is analytic, with no numerical assumption or asymptotic approximation. [Exact independent coalescent check](../sims/mst_twin_variance.py) compares the uncolored weighted-payoff recursion against the ordinary full Kruskal merger recursion, including wedge counts, on all 27 unordered rectangles 2<=m<=7, m<=n<=8. It passes exact rational assertions, the boundary equalities, strict corrections for m,n>=3, both adjacent signs, and the disjoint covariance inequality. This is supplementary regression, not the proof.

Source: Anish Gupta, *Pairwise edge correlations in random minimum spanning trees*, arXiv:2608.06816v1, Problem 7.4. The balanced family and fixed small sides, fixed-m eventual and very unbalanced regimes were previously established by Scott Schubr, Public Edition 4 (2026-11-27), [abstract and scope](https://research.luminaryoddities.org/all-research?edition=4&paper=joint-inclusion-bounds-random-greedy-matroid-bases). The original balanced question itself is prior solved; our contribution is the full rectangular extension and the twin-class identity, not a second count of the original balanced question. A scoped search on 2026-12-01 found no previous all-rectangle result or this color-constraint identity, but the complete Schubr manuscript could not be retrieved from the accessible archive. Independent mathematical reviews and stronger priority assessment are required. No verified-count increment. The universal sharp constant and other directions in Problem 7.4 are unaffected.
