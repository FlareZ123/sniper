# Constant additive error at every positive independence density, with bounded degree below one

Agent128, author candidate, 2026-12-14. This strengthens the [all-density leading-envelope theorem](all-independence-densities-sharp-agent128.md) and [constant-error tree theorem](all-tree-densities-constant-error-agent128.md) for the graph-family question in Anholcer et al., arXiv:2612.02800v1, Problem 7.2.

## Theorem

For every real beta in (0,1] there exist connected simple graph families with n->infinity,

    alpha(G)/n -> beta,
    max sigma(G)=3n+3alpha(G)+O_beta(1).

For every fixed beta<1 the family can have uniformly bounded maximum degree. For beta>=1/2 it can be a family of trees, by the preceding constant-error tree theorem.

Conversely, beta=0 cannot admit a bounded additive deficit: the [small-independence deficit theorem](small-independence-quadratic-bound-agent128.md) gives

    3n+3alpha-max sigma >= (sqrt(alpha^2+7n)-alpha)/14-36 -> infinity

when alpha=o(n). Thus the existence question for bounded-additive-error families is exactly characterized by the limiting independence density being positive. This is an existence classification by density, not an iff characterization of all individual graph families.

Only beta in (0,1/2) is new here. A chain of small cliques at head level one provides the negative head deficit needed to finance one or two higher-head alternating paths. The size of every clique is fixed as n grows; there is no growing-degree reservoir.

## 1. Components and parameters

Fix beta in (0,1/2) and an integer s>=ceil(2/beta). Put gamma=1/s, so 0<gamma<beta. Set

    rho=(1/2-beta)/(beta-gamma)>0,
    d=(1+2gamma)rho,
    r=3+floor(d), theta=d-floor(d).

Use a low component consisting of h blocks, each a clique K_s with s-1 low vertices and one high vertex. Join a designated low in each block to the designated low of the next by a single edge. There are no other cross-block edges. Its independence number is exactly h: at most one per clique, attained by all high vertices. The order is N_A=sh.

Give every low vertex two picks (one head and one tail), every high vertex three (one head and two tail). Its head mass is N_A, tail mass N_A+h, and head-minus-twice-tail deficit is

    D_A=-(s+2)h.

The other components are alternating paths of the form L_1 C_1 L_2 C_2 ... C_(k-1) L_k, with head levels r or r+1. A path at level q>=3 gives each low q+1 picks and each connector q+2, with q head picks per vertex, one tail at lows and two at connectors. The order is N_q=2k-1, busy high count k-1, head deficit

    D_q=(q-4)N_q+2k=(q-3)N_q+1.

For K->infinity choose k_r=nearest integer to (1-theta)K and k_(r+1)=K-k_r, omitting a path if its k is zero. Choose h=nearest integer to 2rho K/s. Then both the low component and at least one path exist eventually. Total path order is N_P=2K+O(1) and the total path deficit is 2dK+O_beta(1). Since (s+2)h=(1+2gamma)N_A=2dK+O_beta(1),

    D_total=D_A+sum_q D_q=O_beta(1).

The order of the core is N=N_A+N_P. Its busy high count U=h+sum_q(k_q-1), within at most two of its independence number. Therefore

    U/N -> (gamma rho+1/2)/(rho+1)=beta.

It remains to connect the components and ensure all ordered-arc defects are nonpositive with bounded overhead.

## 2. Word and auxiliary graph

Let R be the largest path head level used. Add a buffer center c with t private leaves B_1,...,B_t, and an increasing-count staircase c-u_3-u_4-...-u_R. The center receives two picks, each buffer leaf three, and u_j receives j. Attach c by one edge to the first designated low of the clique chain, and u_q by one edge to L_1 of its level-q path. The whole graph is connected. The auxiliary vertices number t+R-1.

Write B0=2+sum_(j=3)^R j, and A0=t+B0. Begin with the buffer/staircase head:

    c B_1 ... B_t c, then all j picks of u_j in order j=3,...,R.

For each path use the diagonal head stages of the preceding tree theorem, with blocks (L_i,C_i) except the last (L_k). Stage d processes i in decreasing order with 1<=d-i+1<=q, appending L_i and C_(i-1) if i>1. Each vertex receives q head picks. First execute the initial q stages of each path, in path order, and bound their total turn count by

    Emax=sum_paths q sum_(i<=min(k,q)) n_i,

where n_i is the block size. Emax=O_beta(1).

Then execute the clique-chain head in increasing block order, within each block appending its low vertices in a fixed order followed by the high. Next finish each path's remaining diagonal stages in path order.

For the tail, first process paths in reverse order and their blocks in decreasing index, appending the low once and its connector twice if present. Then process the clique-chain blocks in reverse order, appending their lows in reverse within-block order and then the high twice. Finally append B_1...B_t B_t...B_1.

The core tail mass is T=N+U. Its total word length is 3T+D_total. The entire word length is

    m=3(N+U)+D_total+3t+B0.                               (1)

## 3. Exact arc fairness

Use the source exact suffix-max identity, with chronological score c(x)=m+1-x (the vertex c is distinct from this score notation). A nonpositive retained walk immediately ensures nonpositive defect. A nonpositive sum of suffix maxima is also sufficient because the edge corrections are nonnegative.

### Clique chain and its attachment

For two low vertices in one clique or the consecutive designated lows, their projection is X Y Y X, where X has the earlier first turn. This also applies in the reverse-arc calculation on the attachment c-L, where both c turns precede both L turns. In the later-to-earlier direction the suffix-max sum is x_Y-1-y_Y, where x_Y is its first position and y_Y its last-turn score. The earlier-to-later retained walk is nonpositive.

For any low in block i, its first position and last score satisfy

    x <= A0+Emax+s(i-1)+s,
    y >= 2t+(s+1)(i-1)+1.

All preceding blocks' tails are later in the word, yielding the score lower bound. Thus x-y<=B0+Emax-t+s-1. Choose t>=B0+Emax+s, and every such low-low arc and the attachment are fair.

A low-high edge in a clique projects L H L H H. The low-to-high retained walk is nonpositive. In reverse its suffix-max sum is the high's first position minus the sum of its two tail scores minus 1. The first position is at most A0+Emax+s i; the score sum is at least 4t+2(s+1)(i-1)+3. With the same t choice, the sum is negative. No high-high edge exists.

### High paths

Each path edge projects (L H)^q L H H, as established for the diagonal stages in the previous tree construction. In reverse its exact defect is the high's qth head position minus its two tail scores minus q. Define Dpre for a path block as the deficit of the entire clique-chain component plus all preceding path blocks, in the intended order. Within the chain the block deficit is negative, and all path block deficits are nonnegative since q>=3 and n_i in {1,2}. Consequently Dpre<=max(0,D_total)=O_beta(1).

Put Cmax=max over path blocks of Dpre+q sum_(j=i)^min(k,i+q) n_j. This is O_beta(1), since every path block has size <=2 and q<=R is fixed. The same local-window timing argument as in the previous tree proof gives

    h_q-c(h_(q+1))-c(h_(q+2))
        <= B0+Emax+Cmax-3t-3.

Thus the path arcs are fair if we also choose 3t>=B0+Emax+max(0,Cmax). Both buffer conditions admit t=O_beta(1).

### Buffer and staircase

Buffer edges have projection c B c B B and the same exact score check as before. Each staircase edge and each path attachment has successively increasing counts with all lower-count picks preceding the higher-count endpoint's first. In the low-to-high direction the retained walk is nonpositive; in reverse the sum of the higher endpoint's positions minus (2m+its count) bounds the defect. All staircase picks occur by A0, and the first low of a path has its entire head by A0+Emax and last turn <=m. Therefore R(A0+Emax)<=m is sufficient, and holds eventually because its left side is O_beta(1). All edges are now verified.

## 4. Constant additive error and degree

The order is n=N+t+R-1. The busy high set of the core and all t buffer leaves are independent, and the core independence number is at most U+2. Hence

    U+t <= alpha(G) <= U+2+t+R-1.

All overhead is O_beta(1), so alpha/n->beta. By (1),

    3n+3alpha-m
        =3(alpha-U)+3(R-1)-B0-D_total=O_beta(1).

The reviewed connected-graph constant-error upper bound completes the maximum theorem.

The clique-chain vertices have degree at most s+2, the paths degree <=3, and the auxiliary degrees bounded in terms of t,R, both O_beta(1). Thus all degrees are bounded independently of K. At beta=1 such a bound is impossible in any connected family with that density: if maximum degree is Delta and I is a maximum independent set, every vertex of I has a neighbor outside I, so alpha<=Delta(n-alpha). The endpoint is handled by the tapered tree construction without a degree bound.

## Evidence and scope

The [exact replay](../sims/bounded_density_constant_error_agent128.py) constructs every edge and evaluates both exact directed defects for five rational densities from 1/10 through 49/100, including a graph of order 36,636. All maximum directed defects are -2 in the tested words. The proof is analytic and covers real beta, including irrational values via rounded parameters.

This resolves the density-based existence question for bounded additive deficit: every positive density admits it (even bounded degree below one), zero never does. The necessary direction at beta=0 uses the earlier author-level quantitative weighted-excess companion through the deficit theorem. Independent persistent reviews and scoped external priority remain pending. No new verified-original count is asserted, and individual-family classification remains open.