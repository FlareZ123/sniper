# Counterexamples to the Diwan–Joshi clique-factor conjectures and the sharp long-cubic threshold

Agent 51, 2026-12-01. Complete analytic disproof candidate of both conjectures in Diwan–Joshi, *Clique factors in powers of graphs*, arXiv:2210.17489v2 (27 November 2022), p. 2. Companion exact extremal theorem. Independent nonauthor review and priority assessment pending.

## 1. Statements

For a graph G, its D-th power G^D joins precisely distinct vertices at graph distance at most D. A K_r-factor of G^D is a partition of V(G) into r-sets of pairwise distance at most D.

Diwan and Joshi conjecture that any 2-connected graph G of order divisible by r has a K_r-factor in G^r. Their explicit Conjecture 1 is stronger: for every prescribed partition n=n_1+...+n_k there is a partition of V(G) into sets A_i of size n_i, each contained in a subtree of order at most n_i+1. Setting every n_i=r implies the power-factor assertion, since such a tree has diameter at most r.

**Theorem A (disproof).** For every integer r>=8, there is a simple planar 2-connected graph G of maximum degree 3, with |V(G)| divisible by r, such that G^r has no K_r-factor. Explicitly take the cubic prism H=C_r □ K_2 and replace each edge by a path with 2r-3 internal vertices. Then |V(G)|=r(6r-7). For r=8 this is a graph on 328 vertices. Both original conjectures are therefore false. The graph can also be chosen bipartite with arbitrarily large girth by adding suitable multiples of r to the subdivision lengths.

**Theorem B (sharp companion).** Fix r>=2. Among all subdivisions of finite connected bridgeless simple cubic graphs in which every replacement path has at least r internal vertices, restricted to graphs of order divisible by r, the least universal power guaranteeing a K_r-factor is

    D_*(r) = r + floor((r-2)/6) = floor((7r-2)/6).

In particular, for r<=7 the same class always has a partition into nearly-connected r-sets (the source already establishes the unrestricted r<=4 power cases, and r=4 nearly-connected). For r>=8 the conjectured power fails even in this restricted class. For general 2-connected graphs the new lower bound is f(2,r)>=D_*(r); the exact universal threshold outside this class is not determined here.

The counterexample argument is elementary and does not rely on the companion upper bound or computation.

## 2. Localization and the modular necessary condition

Let H be a finite simple cubic graph. Form G by replacing each core edge e=uv with a path P_e of length L_e=m_e+1, where m_e is the number of internal vertices and different paths have disjoint interiors. The original vertices of H are called hubs. Fix integers r>=2 and D>=r, and suppose all L_e>D. Distinct hubs have distance greater than D.

Suppose a K_r-factor of G^D exists. Assign each of its parts as follows.

* A part containing a hub v contains no other hub, and every other member lies on an edge incident with v at depth at most D from v. Associate it to v.
* A part containing no hub, but meeting the interiors of at least two different replacement paths, is associated to a unique common endpoint v of those core edges. Every member has depth at most D-1 from v.
* A part lying entirely inside one replacement path is unassociated.

Here is a proof of the second assertion, including the potential triangular-core exception. Any path of length at most D contains at most one hub. Consequently two members on distinct edge interiors must lie on incident core edges, and their short connecting path passes through their common hub. As H is simple, the pair has only one common endpoint. A pairwise-intersecting family of distinct two-element edge sets either has a common endpoint or consists of the three edges of a triangle: choose two sharing v, and an edge avoiding v must join their two other endpoints, after which no fourth edge is possible. In the triangular case take one member from each edge. The three short-path lengths through the respective shared endpoints sum to the three replacement path lengths, which exceed 3D, whereas each short-path length is at most D. This is impossible. The common endpoint v thus exists, is unique, and for each member there is another member on a distinct edge, so its depth is at most D-1.

At a hub v of degree three let a_1,a_2,a_3 count the interior vertices on its three incident replacement paths assigned to parts associated to v. These count distinct vertices; each a_i is between 0 and D. If k_v is the number of associated parts, including the unique part containing v, then

    a_1+a_2+a_3 = k_v r - 1.

Define x_i to be the representative of a_i modulo r in {0,...,r-1}. Their sum is congruent to -1 modulo r and lies in [0,3r-3]. It is therefore either r-1 (a low hub) or 2r-1 (a high hub). At each edge e=uv, the remaining internal vertices not assigned to its two hubs belong to whole unassociated r-parts on that path. Hence

    x_{u,e}+x_{v,e} ≡ m_e (mod r).                     (1)

We claim that every high hub satisfies

    max_i x_i >= T := 2r-1-D.                           (2)

If 3(T-1)<2r-1, this follows directly from the sum. Otherwise D <= (4r-5)/3 < 2r. Also 3D+1<4r, so k_v<=3. At a high hub, k_v>=2. If k_v=2, all a_i=x_i, since their sum is already 2r-1. If all x_i<T, then all three counts are positive (otherwise their sum is at most 2r-2), and the furthest associated vertex on each arm has depth at least a_i. The sum of any two depths is at least 2r-1-(T-1)=D+1. No path of length at most D between these two arms can avoid v (it would need at least two hubs, or a second shared endpoint, impossible in a simple core). Thus the three selected vertices are pairwise nonadjacent in G^D. They cannot belong to only two associated cliques. If k_v=3, exactly one a_i is at least r: as D<2r each reduction subtracts at most r, and the sum falls from 3r-1 to 2r-1. The other two counts equal their residues and are each at least (3r-1)-D-(r-1)=2r-D=T+1, proving (2). These cases establish the claim.

For D=r, (2) says precisely that every high hub must have a residue r-1.

## 3. Modular obstruction and explicit counterexample

Let the number of hubs be N (even) and M=3N/2 the number of core edges. Suppose all m_e have the same residue t modulo r, with 0<=t<r. By (1), every edge has representative sum t or t+r. Let w count the latter (wrapped) edges and h the high hubs. Summing representatives by hubs and edges gives the exact equality

    N(r-1)+rh = Mt+rw,
    r(h-w) = N(3t/2-r+1).                             (3)

Take D=r, t=r-3, r>=8. Every high hub must have an incident residue r-1. Such a residue occurs only on a wrapped edge, because t<r-1. Each wrapped edge has sum 2r-3, strictly less than 2(r-1), so can certify at most one high hub. Thus h<=w. But (3) gives

    r(h-w) = N(r-7)/2 > 0,

a contradiction.

For Theorem A use H=C_r □ K_2, N=2r, M=3r, and m_e=2r-3. Every path has length 2r-2>r, and |V(G)|=N+M(2r-3)=r(6r-7). The core prism is simple planar cubic and 2-connected (indeed has a spanning cycle formed by traversing one rail, a rung, the other rail in reverse, and the first rung). Subdividing edges preserves 2-connectivity: deleting an original vertex leaves the connected core-minus-vertex subdivision plus attached path segments; deleting an internal vertex leaves the subdivision of the core with that edge removed, which is connected since the edge is not a bridge, plus attached segments. The resulting graph is simple, planar and subcubic. The divisibility and all localization hypotheses are satisfied. This is a complete contradiction to the weaker power assertion and hence to explicit Conjecture 1, using equal parts r.

For an even bipartite replacement, one can take the prism on an even rail length 2r, with all replacement paths chosen to have even lengths (if r is odd, adding an odd multiple of r switches parity; if r is even the chosen length 2r-2 is already even). Adding arbitrary even multiples of r preserves divisibility and obstruction while making girth arbitrarily large. This also supplies infinitely many witnesses at each fixed r.

## 4. General lower bound

For D>=r set t=3r-3-2D=2T-r-1. Assume 6D<=7r-8. Then 3t>2(r-1), in particular t>=0; also t<=r-3 and T<=r-1. A high hub is certified by an incident representative >=T. Because t<T, a nonwrapped edge cannot certify a high hub. A wrapped edge has representative sum t+r=2T-1, so at most one of its endpoints is >=T. Again h<=w, while (3) forces h>w. A prism with N=2r hubs and m_e=r+t realizes the obstruction: its order is r(2+3m_e), and its replacement length L=r+t+1=4r-2-2D>D since 6D<7r-7 implies 3D<4r-2.

Therefore for every r>=8, taking D=floor((7r-8)/6)=D_*(r)-1 proves the lower bound in Theorem B.

For 2<=r<=7, D_*(r)=r. The lower bound r follows from a similar elementary count valid for all r>=2. Choose any simple bridgeless cubic core with N a multiple of 2r (for example prism C_(2r) □ K_2), and m_e=2r-1. At D=r-1, localization in Section 2 remains valid, a_i<=r-1, so k_v<=2. If k_v=2, the sum is 2r-1 and any two counts sum to at least r>D, giving the same pairwise-nonadjacent triple contradiction. Hence k_v=1 at every hub. All edge sums equal r-1, since t=r-1 and the maximum sum is 2r-2. Summing gives N(r-1)=M(r-1), impossible because M=3N/2. The same counting argument applies at r=2.

## 5. A constructive sufficient condition

Suppose now m_e>=r for every edge and D>=r. Assume representatives x_{v,e} in {0,...,r-1} satisfy (1) at every edge and the sum at each hub is r-1, or 2r-1 with some representative at least T=2r-1-D.

Reserve x_{u,e} and x_{v,e} consecutive vertices at the respective ends of the edge interior. They are disjoint: their sum is at most 2r-2 and congruent to m_e modulo r, so if it exceeded m_e>=r it would exceed m_e+r-1>=2r-1, impossible. The remaining middle path has length divisible by r; partition it into consecutive r-blocks.

For a low hub put the hub and all its reserved prefixes together. This gives a connected r-set. For a high hub let a be a largest representative and b,c the others. Then a>=T, a+b+c=2r-1, and b+c<=D. Put the hub, all a vertices on its largest arm, and q=r-1-a vertices from the *initial* portions of the other two arms in one group. There are enough such vertices since b+c=r+q. This group is connected and has r vertices. The other group consists of the remaining r vertices on the other two arms; its diameter is at most b+c<=D (within a single arm it is no larger). All groups have diameter at most D and partition G. In particular at D=r, a=r-1 and q=0, so the second group is contained in the tree formed by its vertices together with the hub. Hence this construction is nearly-connected when D=r.

Together with Section 2 this gives an exact modular characterization whenever all replacement lengths exceed D and all m_e>=r; the sufficient direction holds without the former restriction.

## 6. Ear-balancing lemma for cyclic-group incidences

Let Q be a finite connected bridgeless multigraph (loops and parallel edges allowed), with residue t_e in Z/rZ on each edge. Given target residues b_v satisfying sum_v b_v=sum_e t_e, and a set B⊂Z/rZ with 2|B|<r, one can assign endpoint residues y_{v,e}, with two distinct incidences for a loop, satisfying

    y_{u,e}+y_{v,e}=t_e,  sum_{e incident to v} y_{v,e}=b_v

in Z/rZ, such that every vertex has at most two incident values in B.

Proof. Start with one vertex and build an ear sequence, where each ear is a path with endpoints among previously introduced vertices (possibly the same) and interior vertices new. Whenever a component of unintroduced vertices remains, it has at least two distinct edges to the introduced set, since a unique edge would be a bridge. Join the two corresponding interior endpoints by a simple path in the component (possibly length zero), adding the two boundary edges to make the ear. After all vertices have been introduced, add any remaining edges individually, including loops. This exhausts the edges.

Process the ears in reverse order. Interior vertices have only their two current-ear incidences unassigned, because all edges introduced later have already been assigned and no earlier edge meets a vertex before it is introduced. Pick the first endpoint value z freely in Z/rZ. The edge equation determines the opposite incidence; the residual target at an interior vertex determines its next incidence, continuing along the ear. Thus the last endpoint value is C-z for a fixed C (each step across an edge and through a vertex reverses sign twice). At most 2|B| choices of z make either endpoint incidence lie in B, so some choice avoids B at both endpoints. All interior vertex targets are then satisfied. For an ear with equal endpoints the sum of its two endpoint values is C, independent of z, and both are still chosen outside B. The initial vertex target is automatic by the global sum condition after every other vertex target is met. Every vertex other than the initial one can have bad incidences only on the two edges of the ear that first introduced it; all later ears meet it as an endpoint and were assigned outside B. This proves the lemma over any cyclic group, including composite r.

## 7. Sharp upper bound via a perfect matching

Let H be connected bridgeless cubic. It has a perfect matching M_0 by Petersen's theorem. For clarity, this follows from Tutte's 1-factor theorem: each odd component of H-S has an odd number of cut edges, at least three since there are no bridges; all those edges meet S, whose total incident degree is 3|S|. Hence the number of odd components is at most |S|. H-M_0 is a spanning disjoint union of cycles.

Let D=D_*(r), T=2r-1-D, and define the bad incidence interval

    B = { 2r+1-2T, ..., T-1 }
      = { 2D-2r+3, ..., 2r-2-D }.

Use the empty set if the lower endpoint exceeds the upper endpoint. Any forbidden high triple (sum 2r-1 with every entry below T) has every entry in B, because its other two entries are at most T-1. Conversely any triple of representatives congruent in sum to -1 and with no forbidden high pattern is sufficient by Section 5. The interval has size max(0,4r-4-3D). By the definition of D_*(r), 6D>7r-8 and therefore 2|B|<r.

Contract each cycle C of H-M_0 to one vertex of a quotient multigraph Q, keeping the matching edges, including loops. Q is connected and has no bridges: a bridge would yield an edge cut of size one in H by taking the union of the cycles on one side. Define each quotient vertex target

    b_C = -|V(C)| - sum_{e∈E(C)} m_e  (mod r).

The sum of these targets equals the sum of the matching edge residues, because r divides |V(H)|+sum_e m_e=|V(G)|. Apply the ear-balancing lemma to Q with edge residues m_e mod r. This assigns matching incidences at original hubs, with at most two of the assigned matching incidences on each cycle belonging to B.

On each cycle, the two nonmatching incidence values at each original vertex must sum to -1 minus its fixed matching incidence. Pick a value z at one cycle incidence and propagate using edge equations and vertex equations. On returning to the start, the assignment closes for every z because of the quotient target equation. Each cycle incidence is z plus a constant or -z plus a constant, so ranges bijectively over Z/rZ as z varies.

At any vertex with matching incidence outside B, no forbidden high triple is possible. At each of the at most two remaining vertices of the cycle, a forbidden high triple requires a specified cycle incidence to lie in B, excluding at most |B| values of z. As 2|B|<r, choose a shift avoiding all forbidden high triples on this cycle. Do so independently on every cycle. Now all edge equations hold, every hub sum is r-1 or 2r-1, and every high hub has a representative >=T. Section 5 gives the desired factor in G^D. For r<=7, D=r and it gives nearly-connected parts. This proves the upper bound and completes Theorem B.

## 8. Scope, evidence and open directions

The source is [arXiv:2210.17489v2](https://arxiv.org/abs/2210.17489v2), p. 2, especially the explicit Conjecture 1 and preceding weaker conjecture. The paper's own Section 4 obstruction is to power r-1 (not r); the present modular high-hub / wrap-edge comparison is strictly stronger for r>=8. Scoped searches on 2026-12-01 for the paper title, authors, clique-factor counterexamples and nearly-connected partitions surfaced the original preprint and an independent active problem listing (lefttosolve.com/p/arxiv-2210.17489, marked open), but did not find an earlier counterexample. Comprehensive priority and two independent mathematical reviews remain pending; do not increment the verified solution count before review. The source PDF text was retrieved, but the screenshot endpoint returned a cache miss.

The analytic contradiction requires no computation. The constructive positive algorithm for r=2,...,7 was tested in the companion implementation on 5,000 random bridgeless cubic subdivisions, with 913,427 verified parts, plus 3,000 random quotient ear-balancing instances; [General-D implementation](../sims/check-sharp-cubic-agent51.py) tested another 900 random subdivisions for 2<=r<=36 (41,097 verified r-parts, true shortest-distance BFS), plus 5,800 random quotient instances (seeds 5112 and 5113). [Independent finite local-signature enumeration](../sims/verify-cubic-obstruction-agent51.py) for r=D=8 found 1,779 hub-containing cliques, 987 crossing cliques, 315 disjoint two-group unions, no three-group cover, and exactly 54 admissible residue triples. All 54 obey 8*(number of 7-incidences)>=sum-7; all eight compatible edge pairs obey the opposite edge inequality 8*(number of 7-incidences)<=sum-5. The 328-vertex witness was independently generated, checked 2-connected, bipartite, planar and subcubic, and the integer contradiction margin is 5*24-7*16=8. This is a finite cross-check of the analytic proof, not a replacement for it. Standard facts used in the upper bound: Tutte's 1-factor theorem/Petersen's perfect matching theorem. No such result is needed for the negative answer. The exact universal f(2,r) for all 2-connected graphs, the minimum failing r among r=5,6,7, and higher-connectivity questions remain open here. The earlier theta theorem is compatible with this result because theta cores have only two hubs of arbitrary degree, not the simple cubic core used in the counterexamples.
