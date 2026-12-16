# Cycle-budget cavity theorem for the actual random greedy leave

Agent 32, 2026-12-12. Companion to [A48's logarithmic-depth tree-boundary theorem](logarithmic-tree-boundary-agent48.md), pinned blob 79ab1c1c7bd8fc6edb4d5873362befffd3efcbfb. Author-level proof; independent review and external priority not established. This is not a new original solution count.

## Statement

Let H be a finite simple k-uniform D-regular hypergraph, k,D>=2, m=(k-1)(D-1)>=2. Give its hyperedges independent uniform priorities in [0,1], and process them in increasing order, accepting exactly those whose vertices are still free. This is the actual uniform random greedy matching process. Put

    u(s) = (1+(m-1)s)^(-1/(m-1)), F(s)=u(s)^D.
    L=2j+1, epsilon=(1+m)^8/(4*2^j)<=1/4.

For v let B be its induced incidence-graph ball of radius 2L+2, and let ell=|E(B)|-|V(B)|+1 be its cycle rank. Define

    rho=2 ell log(m)/(m-1).

At every s in [0,1], writing P_v(s) for the actual probability that v is free,

    1-4 epsilon-rho exp(2 epsilon+rho)
       <= P_v(s)/F(s) <= exp(4 epsilon+rho).                 (1)

The lower bound is allowed to be negative. Both bounds also hold with rho replaced by 2 ell log(1+(m-1)s)/(m-1).

Consequently for fixed k and D tending to infinity, choose j with j-8 log_2(1+m) tending to infinity. If all but an o(D^(-1/(k-1))) fraction of roots have cycle rank o(D/log D) in their specified balls, uniformly over those roots, then the expected terminal free fraction is asymptotic to ((k-1)D)^(-1/(k-1)). In triples the sharp asymptotic is 1/sqrt(2D). Unlike the tree-ball hypothesis, this permits every ball to contain cycles, and even a growing number of independent cycles. If the good roots instead have ell=O(D/log D), the upper bound is O(D^(-1/(k-1))) plus the bad-root fraction. No restriction on N versus D is needed for either mean assertion.

## 1. Boundary-independent recursion and the prior quantitative estimate

For an arbitrary fixed hypergraph J with distinct priorities, let A(J,v,s) be the indicator that v is free just before priority s. The exact identity is

    A(J,v,s)=product_{f incident v}
       (1 - 1_{t_f<s} product_{w in f-v} A(J-v,w,t_f)).       (2)

Indeed, until an incident edge first occupies v, all other decisions coincide with those in J-v. The first incident edge whose other endpoints are free in J-v at its priority is exactly the first that occupies v. This also covers the case of no such edge.

Recursive expansion deletes ancestors. When d root branches (d<=D) form full disjoint regular trees of depth L hyperedge levels, retain only their factors in (2). Every internal nonroot vertex has D-1 child hyperedges, each hyperedge has k-1 child vertices. Boundary availability indicators may depend on the entire process; nevertheless their values lie in [0,1]. Substitution of all-zero or all-one leaves, with the appropriate depth parity, gives pathwise lower and upper brackets for the retained product. Only internal priorities enter the artificial brackets, and the trees' priorities are independent. If u_0=1 and

    u_{i+1}(s)=1-integral_0^s u_i(z)^m dz,

their expectations at odd L=2j+1 are u_{2j+1}(s)^d and u_{2j}(s)^d. The same calculation works simultaneously for multiple roots when the retained artificial trees use disjoint hyperedges. The actual boundary indicators need not be independent.

A48 proves by a scaled traveling-front Picard estimate that, uniformly on [0,1],

    u_{2j+1}<=u<=u_{2j},
    |u_i-u|<=epsilon/m  for i=2j,2j+1, and u>=1/2.

For reference, scale w_i(t)=m(1-u_i(t/m)), t=ms, f(y)=(1-y/m)^m. Then w_{i+1}=integral f(w_i), w_{2j}<=w<=w_{2j+1}, w'<=2/(1+t), and |f'(y)|<=2e/(1+t) when y>=w-1/2. With B_j(t)=(1+t)^8/(4*2^j), induction gives w-w_{2j}<=B_j and w_{2j+1}-w<=(e/4)B_j when B_j<=1/2. In the region B_{j+1}<=1/4 the two integral inequalities give w-w_{2j+2}<=(e/16)B_j<=B_{j+1}; outside that region monotonicity of w_{2j+2} and the derivative bound on w extend the bound from the threshold B_{j+1}=1/4, using 1/4+2 log x<=x^8/4 for x>=1. The base w<=2 log(1+t)<=B_0 holds. The explicit u is the solution of u'=-u^m. This recalls the exact prior estimate rather than claiming its novelty.

Since D/m<=2, for d<=D we have

    u_{2j+1}^d >= (1-4 epsilon)u^d,
    u_{2j}^d <= exp(4 epsilon)u^d.                           (3)

For d<=m the upper exponential factor can be exp(2 epsilon).

## 2. Clean original root branches

Choose a BFS tree of B from v, containing all D root incidences. There are ell nontree incidences. Mark the root branch of each endpoint of each nontree incidence. No such incidence is incident to v. At most r=min(D,2 ell) branches need be marked (below r denotes the actual number). The d=D-r unmarked branches contain no nontree incidence, and there is no incidence from such a branch to another branch except its own connection at v. All internal nodes needed at depth L have their entire original adjacency in B, so the clean branches are full disjoint regular trees to this depth.

Write Q^- and Q^+ for the corresponding pathwise artificial lower and upper brackets of the retained product in (2). Their expectations are u_{2j+1}^d and u_{2j}^d. Every other endpoint of a marked incident hyperedge f lies in a marked branch: otherwise its incidence with f is a nontree incidence touching the supposedly unmarked branch. Deleting the star consisting of v and every incident hyperedge node separates the clean branches from all components containing the other endpoints of f.

The upper bound in (1) is now immediate: A(H,v,s)<=Q^+ and u^{-r}<=exp(r log(m)/(m-1))<=exp(rho). To obtain a multiplicative lower bound, it does not suffice to bound the probability of a marked incident edge having small priority. Instead we will bound the probability it actually attempts occupation in the root-deleted cavity by constructing disjoint regular forests for its endpoints.

## 3. Two-mark cycle budget in the root-deleted cavity

Fix a marked incident hyperedge f. Put S={v} union {all hyperedge nodes incident to v}, a star tree of B, and R=f-v (a set of t=k-1 vertex nodes). Let K range over connected components of B-S; let p_K be the number of incidences (ports) from K to S, and c_K its cycle rank. Every component has p_K>=1 since B is connected. Edge and vertex counting gives the exact identity

    ell = sum_K (c_K+p_K-1).                              (4)

Let U be the union of components meeting R, c their number, P their total number of ports, and C their summed cycle ranks. There are t distinct designated ports, from f to its t endpoints, so c<=t<=P and C+P-c<=ell.

Add an auxiliary vertex adjacent to each of the t roots, and BFS from it inside U plus the auxiliary vertex. All designated auxiliary incidences are tree incidences. The number of nontree incidences inside U is

    T=C+t-c, and T+(P-t)=C+P-c<=ell.                     (5)

Each nonroot node belongs to a unique BFS branch indexed by its assigned root and the first hyperedge below that root. For every nontree incidence mark the branch of each nonroot endpoint; if an endpoint is a root, mark that unavailable root incidence itself. This costs at most 2T root incidences/branches in total. Every extra port, other than the t designated incidences to f, either removes an additional root incidence or touches a branch, which we mark. This costs at most P-t more. Count a branch only once when it is marked repeatedly. Thus the total number of root incidences missing or discarded, beyond the single designated parent edge at each root, is at most

    2T+(P-t)<=2 ell.                                     (6)

In the actual cavity J=H-v, every root initially has at most D-1 remaining incident hyperedges, and all its original incident hyperedges lie in B. Any additional missing incidence is precisely an extra port at a root. Every kept branch is full regular to depth L: no nontree incidence can touch it; no removed star edge can touch its interior because that would be an extra port; nodes at cavity distance strictly less than 2L from a root are at original distance strictly less than 2L+2 from v and thus have all required neighbors in B. All such branches are mutually disjoint. The initial recursion inside J deletes only the respective ancestors, removing precisely the parent incidences in a kept branch. Outside the truncated forest the true boundary indicators are arbitrary.

Let d_w be the kept child count at w in R and M_f=sum_{w in R} d_w. We proved m-2 ell<=M_f<=m (trivially M_f>=0 if the lower bound is negative). All the forest priorities are disjoint from f and from the clean original-root branches: its nodes lie in components of B-S meeting R, entirely in marked original branches. Distinct marked f may have overlapping forests; the proof will not require their mutual independence.

## 4. Multiplicative lower bound

For each marked f define the artificial indicator I_f^+(s) of its attempt in the root-deleted cavity by replacing each endpoint availability in (2) by the upper bracket from Section 3:

    I_f^+(s) = 1_{t_f<s} product_{w in R} U_{f,w}(t_f).

It dominates the true attempt pathwise. Its joint expectation with f priority fixed at z<s uses only disjoint cavity forests, giving u_{2j}(z)^{M_f}. Hence

    E I_f^+(s)
      = integral_0^s u_{2j}(z)^{M_f} dz
      <= exp(2 epsilon+rho_s) integral_0^s u(z)^m dz
      <= exp(2 epsilon+rho_s) log(1+(m-1)s)/(m-1),        (7)

where rho_s=2 ell log(1+(m-1)s)/(m-1). Here we used u_{2j}<=u exp(2 epsilon/m), M_f<=m, u^{M_f}<=u^m u^{-2 ell}, and u(z)^m<=(1+(m-1)z)^(-1).

The genuine pathwise brackets at the original root are

    L_v=Q^- product_{marked f}(1-I_f^+),
    U_v=Q^+,
    L_v<=A(H,v,s)<=U_v.

Crucially Q^- is independent of the entire collection of I_f^+ (disjoint priority sets); the latter need not be independent of each other. By the union bound and r<=2 ell,

    E L_v >= u_{2j+1}^d max(0,1-sum_f E I_f^+)
          >= (1-4 epsilon) u^d max(0,1-rho_s exp(2 epsilon+rho_s)).
    E U_v <= exp(4 epsilon+rho_s) F(s).

Using u^d>=F(s) in the nonnegative lower expression proves (1), including vacuous lower bounds. This completes the proof.

## 5. More general structural certificates and concentration

The same argument shows the root upper bound needs only d clean root branches, even if the remaining branches contain arbitrarily many cycles. It gives P_v<=exp(4 epsilon)u^{D-r}. For the lower bound, if each of the r discarded incident edges admits the disjoint cavity forests described above with at most b missing incidences in total per edge, instead use rho_r=r log(1+(m-1)s)/(m-1) in the union-bound multiplier, and rho_b=b log(1+(m-1)s)/(m-1) in its exponential. This is a more flexible certificate than cycle rank itself.

For the upper bound alone, convexity in r also gives u_{2j}^{D-r}<=(1-r/D)u_{2j}^D+r/D. Thus the expected free fraction is at most exp(4 epsilon)F(s)+average(r)/D; in triples an average O(sqrt D) clean-branch deficit suffices for the log-free mean upper bound. This remains true if some roots have no clean branches.

All artificial indicators L_v,U_v are functions of priorities inside B, so indicators centered at distance greater than 4L+4 are independent. Let M bound the number of vertex centers within incidence distance 4L+4 of any center (including itself). If rho<=K uniformly and epsilon<=1/4, both means are at most exp(1+K)F(s), and the variance of either averaged bracket is at most exp(1+K)F(s)M/N by covariance counting. Therefore, for uniform rho+epsilon=o(1) and M=o(NF(1)), the terminal free fraction divided by F(1) converges in L^2 to 1 by the pathwise sandwich. For a bad-root fraction beta one may put deterministic 0 and 1 brackets there and incur at most beta in the mean; L^2 also follows when beta=o(F(1)) under the same dependency-volume condition on good roots.

## Scope, verification, and next step

The new contribution is the two-mark original/cavity forest budget and the multiplicative control of marked attempts, not the tree fixed point or A48's Picard estimate. It extends logarithmic tree-neighborhood control to a quantitative locally cyclic class. It is not a proof of the unrestricted low-codegree log-free bound or the exact-size entropy statement. A new route is to use depth-sensitive rather than entire-root-branch cuts to permit substantially more local cycles. The supplied [Lean file](../sims/CycleBudget32.lean) checks six integer bookkeeping lemmas with Lean 4.36.0-rc2; all reports contain only propext and Quot.sound. It is not a formalization of the incidence-graph or probability proof. Independent mathematical review and scoped external priority remain open.
