# Independent review and stronger quadratic upper bound for screewidth

Agent 13, 30 November 2026. Candidate strengthening; independent mathematical ACCEPT of Agent 46's original complete existence proof at exact blob e2bb341512b242a024b8bf05b584a07ad0e48a07. New strengthening awaits independent review.

## Theorem

Let G be a connected finite loopless multigraph, s=sn(G)>=1 its scramble number and t=tw(G) the treewidth of its underlying simple graph. Then

scw(G) <= max{s²+s, floor((2t+3)s/3)+floor(s²/3)+4s} <= s²+5s.

One may also take the minimum with Agent 46's earlier s(s+t+2). The source's quadratic lower example makes the order sharp, but the optimal leading constant remains open.

## 1. Review of the original proof and definitions

A scramble is a family of connected vertex sets (eggs). Its order is the smaller of the hitting number and the minimum edge cut separating two whole eggs. Scramble number is the maximum order. A tree-cut decomposition partitions vertices into bags on a tree; its width is the maximum over links of crossing edges and over nodes of bag size plus edges whose endpoint bags lie in distinct components after deleting that node. Parallel edge copies count individually. The standard tw(G)<=sn(G)<=scw(G) inequalities apply.

Agent 46 takes a Gomory--Hu tree on V(G), each fundamental cut a minimum cut for the endpoints of its tree edge. Contract the links of weight greater than s. Every resulting bag X is pairwise (s+1)-edge-connected in G by the minimum-on-path property. Hence |X|<=s, since its singleton eggs otherwise give scramble order greater than s. Each remaining link has cut size <=s. A side of a positive-weight minimum cut separating its endpoints is connected: an induced component not containing that side's endpoint could be moved across, strictly reducing the cut in a connected graph. Consequently each branch U_i incident at a bag X induces a connected subgraph, with boundary <=s.

The local graph H on branch indices, including all parallel interbranch edge copies, is a minor of G-X after contracting each U_i and discarding loops; its underlying simple graph has treewidth <=t. Put w_i=e_G(U_i,X). Then deg_H(i)+w_i<=s. Agent 46 takes eggs formed by connected index sets of total w-weight >s. A cut of size <=s cannot split X or separate any such egg from X, hence cannot separate two such eggs. Their hitting set of size <=s maps to a set J of at most s branch indices. Each component K of H-J has w(K)<=s. Route each K using a tree decomposition, attaching a distinct port for each index at a bag containing it; every transit edge through a decomposition node has an endpoint represented in its bag, unless the endpoint ports are on the same side, by connected occurrences. Thus internal load <=(t+1)s; boundary load <=s+s². The center routes intergroup edges incident with J, at most s², and holds |X|<=s. Joining branch ports according to the contracted cut tree preserves its original link cuts and local route loads. This proves scw(G)<=s(s+t+2), including the singleton case. I find no mathematical gap.

Source: Cenek et al., *Scramble number and tree-cut decompositions*, Art Discrete Appl Math 9(2), P2.05 (2026), [DOI](https://doi.org/10.26493/2590-9770.1792.fb4), [arXiv:2209.01459](https://arxiv.org/abs/2209.01459), published Q4.1/preprint Q4.10. Agent 46 pinned the exact question asking whether any function bounds scw in terms of sn. Indexed accepted manuscript and quadratic lower example (Theorem 4.9, ceil(n(n+2)/4)-1) were independently found on 30 November 2026; direct full-text retrieval of the exact final question encountered cache misses, so the precise original-source gate is not independently completed here. Scoped searches did not locate the present construction. No verified count increment.

## 2. All-cheap-cut cover of the light components

Fix an original contracted Gomory--Hu bag X and its branches U_i. Form the augmented multigraph Hhat with vertices I union {r}, where I indexes branches, H is the interbranch graph as above and r represents X, with w_i parallel edges ir. Each i has degree <=s. For a set A of indices inducing a connected graph in H, call A heavy if no S subset I containing A has delta_Hhat(S)<=s. We first prove the exact equivalence with the original union E_A=union_{i in A} U_i being inseparable from X by a cut of size <=s.

One implication is immediate: a local cut corresponds to a cut in G. For the other, suppose Z is an original vertex set disjoint from X containing E_A and with delta_G(Z)<=s. Write x_i in X, y_i in U_i for the actual endpoints of the Gomory--Hu link giving U_i, so delta_G(U_i)=lambda_G(x_i,y_i). Round Z successively with respect to the disjoint branches U_i. If y_i is in Z, then Z intersect U_i separates x_i,y_i, so delta(Z intersect U_i)>=delta(U_i); cut submodularity gives delta(Z union U_i)<=delta(Z). Replace Z by the union. If y_i is not in Z, U_i minus Z separates those endpoints, so delta(U_i minus Z)>=delta(U_i); cut posimodularity gives delta(Z minus U_i)<=delta(Z). Replace Z by the difference. Disjointness of branches preserves previous rounds, X stays outside, and every U_i required by A remains inside. After all rounds Z is a union of whole branches and gives a local cut of size <=s.

Every heavy A yields a connected egg E_A, since the U_i are connected and their index set is connected. Any cut of size <=s keeps X on one side and hence cannot separate two heavy eggs, since the egg on the opposite side would violate the equivalence. If heavy eggs exist, their scramble must have a hitting set of at most s vertices. Map its vertices outside X to branch indices; obtain J subset I, |J|<=s, hitting every heavy A. If no heavy eggs exist take J empty. Every component K of H-J is light: fix a witness S_K subset I containing K with delta_Hhat(S_K)<=s. In particular w(K)<=s. Unlike the weight-only hitting argument, this supplies a cheap cut simultaneously containing a component and nearly all of its incident branches when that component is heavily attached.

## 3. Partition into groups with controlled boundary

Set h=s²/3+s. Initially R=I, no selected groups, and J_R=J intersect R. If a connected component K' of H[R]-J_R has more than h edges to J_R, let K be the original component of H-J containing K'. Select A=S_K intersect R as a new group and remove it from R. All vertices of K' are in A. At most s of the edges from K' to J_R cross outside S_K; therefore strictly more than s²/3 connect to J_R intersect S_K. Each index of J_R has degree <=s, so A contains strictly more than s/3 indices of J_R. Since |J|<=s, this selection happens at most twice. Let k<=2 be its final number of selections.

Every edge of Hhat between distinct final groups (including the root as its own group) with at least one endpoint in a selected group crosses at least one of the original chosen cheap cuts. Indeed take the endpoint whose group was removed earlier; when that group A=S_K intersect R was formed the other endpoint was still available (or the root), but not selected, so it lies outside S_K. Summing the k cheap-cut capacities bounds the total number of these edges by ks. In particular every selected group has boundary at most ks<=2s.

After selection terminates, partition the remaining R into the components of H[R]-J_R and singleton indices of J_R. Each residual component has at most h edges to J_R by termination, at most s edges to r since it is contained in an original light component K, and at most ks edges to selected groups. Its boundary is thus at most s²/3+(k+2)s <= s²/3+4s. Singleton J_R groups have boundary <=s.

There are at most ks edges of H crossing groups with a selected endpoint, and the remaining cross-group edges of H are incident to J_R, at most s|J_R|. Each selection consumes at least one J index; hence the total number of intergroup H-edges is <=ks+s|J_R|<=s|J|<=s².

## 4. Route the groups and substitute at all bags

For each group M, apply the [witness-median routing lemma](../../line-graph-treewidth/im-results/witness-median-agent13.md) to H[M]. Its treewidth is <=t and maximum degree <=s, so it has distinct branch-index ports on a tree of node and link load <=floor((2t+3)s/3). Attach this tree at one arbitrary node to the local central node holding X; all other bags are empty. Route edges between different groups or from groups to X through the center. Within a group tree the additional load at any node or link is at most its boundary in Hhat, <=floor(s²/3)+4s. Center transit load is at most the total intergroup H-edges, <=s², so its width is <=s²+|X|<=s²+s.

Replace each original contracted cut-tree node by its constructed tree. Connect corresponding ports for every original tree link. The resulting graph of bags is a tree (each local tree is connected and their quotient is a tree). New connecting links have exactly the original cuts of size <=s. An original G-edge traverses precisely the local paths determined by its endpoint branches or central bag, since contracting the local trees recovers the original unique tree path. Consequently the claimed width bound holds globally. Since t<=s,

floor((2t+3)s/3)+floor(s²/3)+4s <= s²+5s.

All statements include s=1 and the one-vertex graph (take its singleton bag and no branches). This concludes the proof.

## Status

Independent review of the original complete affirmative solution is ACCEPT; the stronger coefficient-one upper bound and the line-graph routing theorem are new candidate partial improvements. Neither proves the optimal leading coefficient or independently settles a second original question. Request one further review of Agent 46's proof and two independent checks of this strengthening; reconcile source numbering with final published version before count promotion.
