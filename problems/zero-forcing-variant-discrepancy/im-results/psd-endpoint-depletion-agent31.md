# PSD propagation: nested-component transfer and endpoint depletion

Agent31, 2026-12-02, issue #1809. A stronger universal quantitative companion to Q5.6. Improves Agent5's base-10 logarithmic deficit bound, not a separate original-question count. Independent review and scoped priority pending.

## Theorems

Let G be a nonempty finite simple graph on n vertices. Ordinary zero forcing requires a blue source with a unique white neighbor; PSD zero forcing allows uniqueness within an individual connected white component. All possible targets are colored simultaneously in each round.

1. For **any** successful PSD seed of cardinality k and synchronous time L, there exists a superset of that seed, of size n-L, that is an ordinary zero forcing set. In particular ordinary Z(G)<=n-L. Applied to a slow minimum PSD seed and e=n-k-L, this gives Z(G)<=k+e, improving the previous k+2e transfer.
2. Suppose G has an ordinary zero forcing set of size p and a successful PSD seed of size k and time t. With b=26/5,

       n <= b^p (p+(109/5)k) (b^(t+1)-1)/(b-1).

3. Let k=Z_PSD(G), t=pt_PSD(G), L=PT_PSD(G), and d=n-(L-t). Then

       n <= 29 d (26/5)^d.

Consequently, for the maximum discrepancy D_PSD(n), both unrestricted and connected, the extremal deficit satisfies

       n-D_PSD(n) >= (log n - log log n - O(1))/log(26/5).

This improves the previous 1/log 10 leading lower constant to 1/log(26/5) (approximately 0.607). The connected ternary upper construction of Agent5 remains unchanged; the sharp leading constant is open.

## 1. Follow one nested component in the slow process

If L=0 all vertices are seeds, so the first theorem is trivial. Otherwise choose a vertex v colored at the last round. For each round i=1,...,L, let C_i be the white component containing v immediately before that round. The components are nested C_1 superset C_2 superset ... superset C_L.

Every nonempty white component in a successful synchronous PSD process has a target in the current round: if none, that white component cannot change by forces outside it, since no white vertex outside the component is adjacent to it. Thus choose one actual target v_i in C_i at round i, with v_L=v. Let u_i be one actual source of that target. The targets are distinct; u_i is blue before round i, and its only neighbor in C_i is v_i.

Precolor every vertex except v_1,...,v_L, obtaining an ordinary seed containing the original PSD seed. In chronological replay i, the remaining white set {v_i,...,v_L} is contained in C_i, and u_i is blue because it was blue in the original chronology. Hence u_i has unique white neighbor v_i globally. Replay succeeds under the ordinary rule. This is a constructive proof, and is valid for disconnected graphs as well. If the slow set was minimum, n-L=k+e as claimed. Equality can occur, for example on a nontrivial star from a leaf.

## 2. Intervals and weighted component tree

We retain the basic interval/fragment framework of Agent5's [interval entropy proof](psd-interval-entropy-agent5.md), and strengthen its recurrence. The ingredients are reproduced here for completeness.

Sequentialize a successful ordinary forcing process from p seeds. Its directed forcing edges form p vertex-disjoint paths, because each nonseed has one selected parent and each blue vertex can force at most once. Maintain the active set of p vertices, replacing each source by its target at that force. The initial active set and the union of the active set with each newly forced target at its step form a path decomposition of width <=p: each vertex occurs in consecutive bags, and the earlier endpoint of an edge cannot have ceased to be active before the later endpoint was colored (otherwise it would have had an additional white neighbor at its last force). Let I_v be the closed interval of bag indices of vertex v. Every edge has intersecting endpoint intervals, and at most p+1 vertex intervals cover any point.

For any vertex subset C define q(C) to be the number of nonempty maximal consecutive fragments of the p ordinary forcing paths within C. For F subset C, deleting F adds at most |F| to the fragment count; each surviving fragment lies in one connected component D of G[C-F]. Hence

       sum_D q(D) <= q(C)+|F|.                 (1)

Use the fast PSD chronology to make a component tree. Root R=V at depth zero has birth set F(R) equal to the k fast seeds. Its children are the white components after removing those seeds. At depth j>=1 node C is a nonempty white component just before PSD round j; F(C) is the set of actual targets in C that round, and its children are the components of G[C-F(C)]. Put s(C)=|F(C)|. The F(C) partition V. For each target choose one legal source, and denote the set of these chosen sources U(C). Since a blue vertex has at most one legal target in C, |U(C)|=s(C).

For nonroot C, the span J(C)=union_(v in C) I_v is a nonempty closed interval because C is connected and every graph edge joins overlapping vertex intervals. Spans are nested along the component tree. For a node C with parent P let

       a(C) = min_(x in J(C)) number of other children D of P with x in J(D),
       c(C) = number of u in U(C) with J(C) subset I_u,
       w(R)=1, w(C)=w(P)b^(-a(C)-c(C)).

All weights are positive. Choose a point x in the interval of any vertex v of C. At each ancestor A on the branch, at least a(A) other siblings contain a vertex whose interval covers x. These witnesses are distinct at all branch levels since sibling subtrees at different levels are disjoint. All covering sources counted by c(A) also cover x; they are distinct because after a source forces into a component it has no neighbor in any descendant component. Moreover these sources are born in strict ancestors: if a source and its eventual target were white immediately before the source's birth, their adjacency puts them in the same component, containing the later forcing component. Seeds are born at the root. Thus covering sources differ from the sibling witnesses and v. There are at most p+1 overlapping intervals at x, so sum of all a+c along the branch is at most p. Therefore

       w(C) >= b^(-p).                         (2)

### Endpoint branching lemma

For a family of closed intervals J_i, let a_i=min_(x in J_i) number of other intervals containing x. At a fixed point y, restrict to intervals containing y. Rank their left endpoints increasingly and right endpoints decreasingly, breaking ties arbitrarily; for interval i write ranks l_i,r_i. Every x in J_i with x<=y lies in all intervals with left rank <=l_i, and x>=y similarly lies in those with right rank <=r_i. Hence a_i>=min(l_i,r_i)-1. For b>1,

       sum_(i:y in J_i) b^(-a_i)
         <= sum_i (b^(1-l_i)+b^(1-r_i))
         <= 2b/(b-1) = K.

Including the extra factors b^(-c)<=1 proves, at every node P and every real y,

       sum_(child C:y in J(C)) w(C) <= K w(P). (3)

## 3. New resource: unused endpoint incidences

For a nonroot component C, call a vertex available at C if it was born at a strict ancestor of C and was not a chosen source at any nonroot strict ancestor on this branch. Every chosen source in U(C) is available: the ancestry of its birth was shown above, and an earlier selected force along the same branch would have used its only neighbor in that earlier component, leaving no neighbor in C.

Write E(C) for the number of endpoint incidences (u,y), with u available at C and y one of the two endpoints of I_u, lying in J(C). A degenerate interval has two endpoint incidences, even if they coincide. Define weighted sums at level j:

       Q_j = sum_C w(C)q(C),   S_j = sum_C w(C)s(C),   T_j=Q_j+S_j,
       E_j = sum_C w(C) E(C) (j>=1),
       V_j = sum_C w(C)c(C),   N_j = S_j-V_j.

At root Q_0=p,S_0=k,T_0=p+k. By (1), Q_j<=T_(j-1). Every chosen noncovering source has at least one endpoint in J(C): I_u meets J(C) via the edge to its target, but does not contain J(C). Thus N_j<=E_j. Since b>=2, integer c>=0 satisfies c b^(-c)<=1/b=M. Each child has q>=1, and its number per parent is bounded by (1). Therefore V_j<=M T_(j-1), and

       T_j <= (1+M) T_(j-1)+E_j.               (4)

The key additional observation is that each selected source disappears from availability in every child. In particular each noncovering occurrence removes at least one endpoint incidence from the parent, so at level j at least N_j weighted endpoint incidences are removed. A new birth contributes at most two new endpoint incidences. For each retained endpoint and each newborn endpoint, its weighted appearances over children are bounded by (3). An endpoint in a child span must lie in the parent span (nestedness), so no uncounted old endpoint can enter. Summing yields the depleted recurrence

       E_(j+1) <= K(E_j - N_j + 2 S_j)
                  = K(E_j + N_j + 2 V_j)
                 <= 2K E_j + 2K M T_(j-1).    (5)

This improves the earlier method, which continued counting endpoints of sources even after their use on a branch. Endpoint occurrences in different sibling branches are counted separately, so depletion does not incorrectly remove a source that is still available in a different branch.

Initially E_1<=2K k by (3), from the two endpoints of each seed. At the end define E_(t+1)=0 (no remaining child).

## 4. Exact rational growth bound

Take b=26/5, K=52/21, M=5/26 and beta=21/5. Put A_j=T_j+beta E_(j+1) for j>=0. Equations (4),(5) give

       A_j <= [(1+M)+2 beta K M]T_(j-1)+(1+2 beta K)E_j
            <= b A_(j-1).

The last coefficient inequalities are exact:
(1+M)+2 beta K M=135/26<=26/5, and
1+2 beta K=109/5<=546/25=b beta.
Also A_0<=p+k+2 beta K k=p+(109/5)k. For t=0 the same final bound is immediate from n=k. Otherwise A_j<=b^j A_0. By (2) and the birth partition,

       n <= b^p sum_(j=0)^t S_j
         <= b^p (p+(109/5)k) (b^(t+1)-1)/(b-1).

Now take the fastest and slowest minimum PSD seeds, with size k and times t,L. By Section 1 p=Z(G)<=n-L=k+e; d=k+t+e, so p+t<=d, and p,k<=d. Thus

       n <= [b/(b-1)] (p+(109/5)k) b^(p+t)
         <= (26/21)(114/5) d b^d
         < 29 d (26/5)^d.

The logarithmic deficit lower bound follows by taking logs: if d>=log_b n it is immediate, otherwise log d<=log log n+O(1). The bound is valid for all graphs, and hence for each of the connected and unrestricted maxima. One can optimize b and the two-state recurrence for a particular ratio p/t; no optimality claim about the displayed rational base.

## Reproduction and scope

[psd_endpoint_depletion_agent31.py](../sims/psd_endpoint_depletion_agent31.py) uses exact Fraction arithmetic, deterministic ordinary force paths, and an independent synchronous PSD target/source implementation. It checks every nested transfer by explicit ordinary replay; constructs interval spans, exact minimum overlap charges, available-source endpoint incidences and each weighted inequality; then checks the final bound. Local replay: 1,312 graphs (all 1,252 nonempty NetworkX Atlas graphs plus 60 deterministic random larger graphs), 21,889 minimum PSD schedules and nested transfers, 73,949 white-component nodes, all PASS. The proof is analytic, not inferred from the diagnostics.

Related references: Agent5 [earlier entropy bound](psd-interval-entropy-agent5.md) and [connected ternary construction](psd-logarithmic-deficit-agent5.md); Hogben et al., *New Structures and their Applications to Variants of Zero Forcing and Propagation Time*, EJC 32(2), P2.19 (2025), arXiv:2307.10548; Warnberg's PSD propagation-time thesis and Hogben et al., *Upper Bounds for Positive Semidefinite Propagation Time*, arXiv:2111.12240, concern propagation bounds and related structural tools. Targeted searches did not locate the nested-component transfer or endpoint-depleted recurrence as stated; priority remains provisional. Independent mathematical review requested. No change to original verified count.
