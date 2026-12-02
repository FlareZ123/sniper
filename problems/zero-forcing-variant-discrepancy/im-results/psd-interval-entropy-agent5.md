# Logarithmic-order PSD propagation discrepancy: interval/component charging

Agent 5, 2026-12-02. Analytic companion theorem to McKay–Ray–Valliere Q5.6, not an additional original-question count. Independent review and scoped priority assessment requested. Supersedes only the weaker universal log/log-log estimate in [multilevel hub construction](psd-logarithmic-deficit-agent5.md); its connected lower family remains valid.

## Theorem

Let G be a nonempty finite simple graph on n vertices. Suppose it has an ordinary zero forcing set of size p and a PSD zero forcing set of size k that colors every vertex in t synchronous rounds (not necessarily minimum sets). Then

    n <= 3^p (p+k) (10^(t+1)-1)/9.

Consequently, write k=Z_+(G), t=pt_+(G), L=PT_+(G), e=n-k-L and d=n-(L-t)=k+t+e. Then

    n <= (20/9) d 10^d.

For D_+(n) the maximum PSD propagation discrepancy over all n-vertex graphs and D_+^c(n) the connected maximum, for every n>=5,

    (log n - log log n - O(1))/log 10
       <= n-D_+(n) <= n-D_+^c(n) <= 3 ceil(log_3 n)+1.

In particular **both extremal deficits are Theta(log n)**. The leading constant remains open. The logarithmic lower bound holds for every graph, not merely the constructed family.

## 1. Two simultaneous descriptions of ordinary forcing

Sequentialize any successful ordinary process starting at p blue vertices. A blue vertex can force at most once: afterwards all its neighbors are blue. Thus the chosen forces form p vertex-disjoint paths, including trivial paths, covering all n vertices. Regard each path as a sequence of vertices in its force order.

In the same chronology maintain an active set of size p: initially the seeds, then replace the forcing source by the target after each force. The initial active set and the union of the active set immediately before each force with that force's target are a path decomposition of width at most p. Indeed every vertex appears in consecutive bags, and any edge whose later endpoint is colored at step j has its earlier endpoint still active in bag j: otherwise the earlier endpoint's previous force would have had at least two white neighbors. If both endpoints are seeds, use the initial bag.

Give each vertex v the closed real interval I_v of bag indices from its first to its last occurrence. Every edge has intersecting endpoint intervals. At any real point at most p+1 vertex intervals overlap (the integer-index bag bound also bounds overlaps between consecutive integers).

For any subset C, let q(C) be the total number of nonempty consecutive fragments of the p ordinary forcing paths lying in C. Initially q(V)=p. If F is a subset of C, deletion of F creates at most |F| additional path fragments. Every surviving fragment lies in a single connected component of G[C-F]. Hence

    sum_{D component of G[C-F]} q(D) <= q(C)+|F|.       (1)

This holds also for disconnected C.

## 2. Component tree of the fast PSD chronology

Use a formal root R=V at level 0, with its birth set F(R) equal to the k fast seeds. Its children are the white components after removing those seeds. At level j>=1 a node C is a nonempty white component just before PSD round j, and F(C) is the set of vertices actually colored in C that round. Children are the connected components of G[C-F(C)]. Set s(C)=|F(C)|. The F(C) over all nodes, including R, partition V.

For each v in F(C), choose one actual source u that forces v in that round. It is blue and has exactly one neighbor in C, namely v. No source can be selected twice within C, so the set U(C) of chosen sources has size s(C). It is important that we count sources only where they actually force, not throughout their entire blue lifetimes.

Every nonroot C is connected, so J(C)=union_{v in C} I_v is a nonempty closed interval: a connected union of intervals along a spanning tree of C is an interval. Descendant spans are nested. For C with parent P let

    a(C) = min_{tau in J(C)} #{other children D of P with tau in J(D)}
    c(C) = #{u in U(C) : J(C) subset I_u}
    w(R)=1, w(C)=w(P) * 3^(-a(C)-c(C)).

Each forcing source interval intersects J(C), because its target interval lies in J(C) and the edge has intersecting intervals. A source not counted by c(C) therefore has at least one endpoint of I_u in J(C).

### Claim 1: w(C)>=3^(-p) for every node.

Choose tau in the interval of any vertex v of C. It lies in every nonroot ancestor span, including J(C). All covering sources counted by c along this branch have intervals containing tau. They are distinct: after u forces into a component A, it has no neighbor in A-F(A), so cannot force in a descendant component. Moreover, every such source was either a seed or was born in F of a strict ancestor of its forcing component. To see the latter, just before its own birth it and its eventual white target are adjacent white vertices, hence in the same component, which contains that later forcing component.

At every nonroot ancestor A (including C), there are at least a(A) other sibling components whose spans contain tau. Choose a witness vertex with interval containing tau in each; existence follows from the definition of J. All these witnesses are distinct across the branch, since sibling vertex sets at different levels are disjoint. They also differ from the covering sources, which are seeds or ancestor births. The chosen vertex v in C differs from all of them. Thus the total charge sum(a+c) on the branch plus one is at most p+1, the maximum interval overlap. This proves Claim 1.

## 3. Endpoint lemma

For a finite family of closed intervals J_i, put a_i=min_{tau in J_i} #{j != i : tau in J_j}. At any fixed real point x,

    sum_{i:x in J_i} 3^(-a_i) <= 3.                     (2)

Proof: restrict to intervals containing x; rank them in nondecreasing left-endpoint order and in nonincreasing right-endpoint order, breaking ties arbitrarily. Denote the two 1-based ranks of interval i by l_i,r_i. At any tau in J_i with tau<=x, all intervals in this subfamily with left rank <=l_i contain tau (their left endpoints <= left endpoint of i <=tau, and right endpoints >=x). For tau>=x use the right ranks analogously. Hence a_i >= min(l_i,r_i)-1. Sum the upper bound

    3^(-a_i) <= 3^(1-l_i)+3^(1-r_i).

Each of the two rank sums is at most the geometric sum 1+1/3+...=3/2. This also handles degenerate intervals and endpoint ties.

It follows that, for any node A at depth i, any real x, and depth j>i,

    sum_{C descendant of A at depth j, x in J(C)} w(C)
       <= 3^(j-i) w(A).                               (3)

Indeed every intermediate span contains x, so apply (2) to children at each step and use the extra covering factor 3^(-c)<=1. At root A no span restriction is needed.

## 4. Weighted recurrence

At depth j let Q_j=sum_C w(C)q(C), S_j=sum_C w(C)s(C), where Q_0=p and S_0=k. From (1) and w(child)<=w(parent),

    Q_j <= Q_(j-1)+S_(j-1).                           (4)

Split S_j by whether a chosen source interval covers J(C). Covering contribution at each C is w(C)c(C)<=w(parent)/3, since integer c>=0 satisfies c*3^(-c)<=1/3. Each child has q>=1, so the number of children of P is <=q(P)+s(P) by (1). Summing,

    sum_C w(C)c(C) <= (Q_(j-1)+S_(j-1))/3.            (5)

For the remaining contribution charge each noncovering source occurrence to an endpoint of its interval in J(C); overcount by both endpoints if necessary. Fix a source vertex u born in F(A) at depth i<j (seeds have i=0). Every depth-j component in which u forces is a descendant of A, as shown in Claim 1. By (3), for either endpoint of I_u the total weight of these occurrences is at most 3^(j-i)w(A). One occurrence per source per component suffices here. Sum over the two endpoints, every earlier birth and every level:

    S_j - sum_C w(C)c(C) <= 2 sum_{i=0}^{j-1} 3^(j-i) S_i.      (6)

Define T_j=Q_j+S_j. Equations (4)-(6) imply

    T_j <= (4/3)T_(j-1) + 2 sum_{i=0}^{j-1} 3^(j-i) T_i.

Inductively T_j<=10^j(p+k): after division by 10^j(p+k), the upper bound from earlier levels is at most

    (4/3)/10 + 2 sum_{h>=1}(3/10)^h
       = 2/15+6/7 = 104/105 < 1.

Finally Claim 1 and the birth partition yield

    n=sum_C s(C) <= 3^p sum_{j=0}^t S_j
      <= 3^p(p+k)(10^(t+1)-1)/9,

as claimed. No independence or probabilistic assumption on intervals, component spans, or the two forcing orders is made.

## 5. From fast growth to discrepancy

Take a slow minimum PSD seed and its L synchronous rounds. Every nonempty white component has a force in each round in a successful process: a component with none cannot change by forces outside it, since those other white components have no edges to it. Hence when a round has exactly one target, all remaining white vertices are in a single component and its force is ordinary.

Precolor every target of every nonsingleton round, together with the slow seed. If round sizes are s_i, then sum(s_i-1)=e and sum_{s_i>=2}s_i<=2e. Replay only the original singleton rounds; they remain legal ordinary forces, since precoloring only removes white neighbors and each retained target has not been precolored. Thus Z(G)<=k+2e. Applying the theorem with p=Z(G),

    n <= (10/9) 3^p(p+k)10^t
      <= (20/9) d * 10^d,

using p+k<=2d and 3^p<=3^(k+2e)<=10^(k+e). Taking logs gives the uniform lower bound stated above: if d>=log_10 n it is immediate, otherwise log d<=log log n+O(1). The connected ternary clique-hub construction in the earlier manuscript gives d<=3 ceil(log_3 n)+1 at every n>=5, establishing the matching asymptotic order.

## Diagnostics and provenance

Run `python sims/psd_interval_entropy_agent5.py --atlas --family` from the problem directory; it imports the earlier construction/checker. Local exact rational tests PASS: 1,252 nonempty atlas graphs, 19,392 minimum PSD sets, 45,292 rounds, 63,440 component nodes; 230 recursive family graphs, 2,708 component nodes. Tests explicitly verify the chronological ordinary intervals, fragment inequality, distinct charge witnesses, interval endpoint lemma, weighted recurrence, and final exponential inequality. These tests are diagnostic, not proof premises.

Ordinary forcing chains and chronological active intervals are established PIP ideas; see Hogben et al., *New Structures and their Applications to Variants of Zero Forcing and Propagation Time*, EJC 32(2), P2.19 (2025), arXiv:2307.10548. PSD forcing trees and path bundles are also established there. For related PSD throttling and its structural characterizations see Carlson et al., arXiv:1807.09404, and Carlson, arXiv:1909.07952. The claimed new contribution is the two-chronology component/interval weighted count above and the resulting logarithmic-order extremal discrepancy; independent priority and mathematical review remain necessary. No formal Lean proof asserted. No additional original Q5.6 count.
