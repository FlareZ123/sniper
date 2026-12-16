# Exact target pebbling number on block graphs by reverse gain routing

Agent 10, 2 December 2026. **Analytic partial solution of Adauto–Bardenova–Bidav–Hurlbert (2026), Conjecture 22:** the target pebbling number of every pyramid-free chordal graph should be computable in polynomial time. We solve the entire subclass of connected block graphs (all blocks complete), allowing arbitrary nonnegative binary-encoded demands and an arbitrary binary-encoded common integer move cost q>=2. The latter is a strengthening of the standard q=2 problem. No claim for all pyramid-free chordal graphs and no original-problem count increment.

## Theorem

Given a connected block graph G on n vertices and nonnegative integer demand D:V(G)->N, let pi_q(G,D) be the least M such that every configuration of M pebbles can realize D by moves consuming q at one vertex and placing one at a neighbor. Then pi_q(G,D) and an extremal D-unsolvable configuration (when D is nonzero) can be computed in O(n^3) arithmetic operations with O(log(1+|D|)+n log q+log n) bit integers, using the maximal clique-block incidence tree. In particular this is strongly polynomial in the arithmetic sense and polynomial in binary input size. For D=0 the answer is 0.

The source is [Target pebbling in trees, Discrete Mathematics 349 (2026), 115029](https://doi.org/10.1016/j.disc.2026.115029), [arXiv:2504.10460v2, §3 Conjecture 22](https://arxiv.org/html/2504.10460v2). Theorem 12 there handles all demands on trees by an O(s(D)n) superstack method. The older [Curtis–Hines–Hurlbert–Moyer, On Pebbling Graphs by Their Blocks, Integers 9 (2009), 411–422](https://doi.org/10.1515/INTEG.2009.033) handles the single-root k-fold number on complete-block graphs. Our theorem covers arbitrary simultaneous targets and does not rely on a superstack or leaf-support conjecture. Block graphs are chordal. every induced cycle of length >=3 in a block graph lies in a single clique block; the pyramid is 2-connected and noncomplete, so cannot occur as an induced subgraph. This verifies the required subclass.

## 1. Signed attachment messages

Integer balance feasibility is equivalent to legal solvability. For move multiplicities x_uv>=0 integral, require C(v)-D(v)+sum_u x_uv-q sum_w x_vw>=0. Any legal solution satisfies these. Cancel a positive directed cycle by subtracting the minimum multiplicity on it; every balance on that cycle increases by (q-1) times that minimum. At least one edge disappears. With acyclic remaining support execute batches in topological order, retaining the target count at each source. This proves equivalence and means only the net offsets matter.

For a connected rooted subgraph H with attachment r, ignoring the initial and target counts at r, define the signed signature as the maximum of incoming minus q times outgoing move counts at r, subject to all internal balance constraints. A negative signature is the least required initial supply with a minus sign. It exists: a finite stack at r can meet all internal demands, and total balance bounds the objective above. For subgraphs meeting at one vertex, their maximum signatures can be added to that vertex's net offset, because their move sets are disjoint and integer balances compose. See [the signed attachment method](../proper-interval-target-pebbling/im-results/cactus-and-circular-transfer-agent10.md) and [Agent27's independent general-q method](../proper-interval-target-pebbling/im-results/agent27-signed-block-cycle-review.md).

Define phi(a)=a for a<0 and floor(a/q) for a>=0. Define H(s)=q*s for s<0 and s for s>=0. For a clique block with attachment r and signed internal offsets a_i, its exact signature is
```
H(sum_i phi(a_i)).
```
Proof: if P=sum floor(max(a_i,0)/q) and N=sum max(-a_i,0), use P direct surplus-pair (q-tuple) moves first to fill N deficits and then to r; if P<N, the attachment sends N-P further moves. This attains H(P-N). For the upper bound, on integer offsets a the potential phi(a) decreases by at least 1 on subtraction of q, and increases by at most 1 on addition of one. If root outgoing and incoming counts are O,I, respectively, summing phi over internal vertices after any integer moves therefore gives a number <=s+O-I, where s=P-N. At feasible final internal offsets this potential is nonnegative, so I-O<=s and O>=max(0,-s). Root signature I-qO<=s-(q-1)O<=H(s). This argument applies to multiplicities without assuming an intermediate legal sequence.

Let T be the incidence tree with a node for every vertex and every clique block, and incidence edges vB. It is a tree because G is a connected block graph, with all bridges counted as K2 blocks. Write a_{vB} for the net effective balance at v in the side of T-vB containing v. The two directions of the messages are
```
a_{vB} = C(v)-D(v) + sum_{A incident v, A != B} sigma_{Av}
sigma_{Bv} = H(sum_{u in B, u != v} phi(a_{uB})).
```
These are uniquely determined by finite tree recursion for every incidence edge. The global effective balance at any chosen vertex r is Q_r=C(r)-D(r)+sum_{B incident r}sigma_{Br}. The original configuration is D-solvable iff Q_r>=0. Thus increasing C(r) by one increases Q_r by exactly one.

## 2. Exact characterization of maximal unsolvable configurations

Assume D is nonzero. A configuration C is componentwise maximal D-unsolvable iff Q_r=-1 at every vertex r, because adding a pebble at r then gives Q_r=0. Every maximum-size unsolvable configuration is maximal, since a finite universal stack bound exists.

Fix a block B of size k>=2 and put a_i=a_{iB}, S=sum_i phi(a_i). At maximal unsolvability,
```
a_i+H(S-phi(a_i))=-1   (for every i in B).
```
Not every a_i can be negative: then a_i<=-1 and H(sum of the others)<=-q(k-1), contradiction. Choose a nonnegative a_i. Its complementary block signature must be negative; the left side equals (a_i mod q)+q*S. Since it equals -1, S=-1 and a_i mod q=q-1. The same congruence holds for all nonnegative a_i. For negative a_i, S-phi(a_i)=-1-a_i>=0 and the equality is automatic.

Set x_{vB}=phi(a_{vB})+1, an integer, and write h(x)=x for x<=0, q*x for x>0. The above implies a_{vB}=h(x_{vB})-1 and sigma_{Bv}=-h(x_{vB}). The block sum constraint and vertex formula become
```
sum_{v in B} x_{vB} = |B|-1                 (B)
C(v) = D(v)-1 + sum_{B incident v} h(x_{vB}) >= 0.    (V)
```
Conversely any integral x satisfying (B),(V) defines C by (V). Assign a_{vB}=h(x_{vB})-1 and sigma_{Bv}=-h(x_{vB}). Since phi(a)=x-1 in both sign cases, (B) gives S=-1. Then H(S-phi(a_{vB}))=H(-x_{vB})=-h(x_{vB}); (V) gives the vertex-to-block equation. Uniqueness of tree messages proves these are the actual signatures, and every global Q_r=-1. Hence C is maximal unsolvable. This also covers n=1 (no incidence variables, C=D-1).

The exact optimization is to maximize sum C(v) subject to (B),(V), then add one. This is not a relaxation.

## 3. Reservation and nonnegative reverse gain flow

Interpret x_{vB}>0 as a flow of x units from block B to vertex v, yielding q*x at v, and x<0 as -x units from v to B, yielding -x at B (gain 1). A block has fixed supply |B|-1 and no storage. A vertex has supply D(v)-1, which is -1 only for D(v)=0, and stores its terminal C(v)>=0. The equations (B),(V) are exactly conservation with those gains. The incidence tree prohibits flow cycles once each edge has only one direction.

For every zero-demand vertex v, (V) forces some positive x_{vB}; choose one such incidence and reserve one unit of flow from B to v. Every zero-demand vertex chooses exactly one, every positive-demand vertex none. A block cannot have all |B| incident edges reserved, since each reserved x>=1 would contradict (B). Let rho_{vB} be the zero-one reservation indicator, R_B=sum_v rho_{vB}<=|B|-1, and x'_{vB}=x_{vB}-rho_{vB}. A reserved edge has x'>=0 (it cannot carry a residual flow from v to B).

The residual supplies are now all nonnegative:
```
b_v = D(v)-1        if D(v)>0,
b_v = q-1           if D(v)=0,
b_B = |B|-1-R_B.
```
Indeed, subtracting the reserved unit decreases the block output by one and the gain into v by q, accounting exactly for the supply changes. Terminal storage C(v) remains unchanged. Conversely any such reservation choice and nonnegative residual gain flow with no reversed reserved edge reconstructs (B),(V) by adding the reserved units. Reservation choices need not be guessed exponentially; they are optimized in the tree DP below.

## 4. No-splitting residual routing

Consider any residual feasible flow with fixed reservations and orient every nonzero residual edge in its flow direction. This is an acyclic directed subgraph of T. Gains are q on B->v and 1 on v->B. For a node u define w_u as the maximum gain product over directed paths from u ending at an original vertex, including a length-zero path if u is an original vertex. If no such path exists set w_u=0. Then w_v>=1 at vertices and w_u>=g_{uv}w_v on every directed edge u->v. Multiplying node conservation by w_u and summing yields
```
sum_{v in V} C(v) <= sum_{v in V} w_v C(v)
 = sum_u w_u b_u + sum_{u->v}(g_{uv}w_v-w_u) flow_{uv}
 <= sum_u w_u b_u.
```
Every positive supply has a path to a vertex: otherwise in the finite oriented tree it cannot be absorbed, since blocks have no storage and residual supplies are nonnegative.

The upper bound is attained by choosing for each node of positive w a successor that achieves w_u=g_{uv}w_v, unless u is a vertex with w_u=1, in which case stop there. A block with w=0 has zero supply and may be left isolated. These choices terminate since the original orientation is acyclic. Route all nonnegative supply at each node, together with incoming units, along its one chosen outgoing edge. Gains are integer so flows are integer. Each supply reaches a vertex with exactly its maximum gain, yielding total storage sum w_u b_u. All residual directions use original allowed directions, preserving reservations. Thus some optimal residual flow is a forest of directed components, each node routing toward a single common terminal label. Zero-supply isolated blocks may be dummy terminals. This proof optimizes the residual after reservation, not the original signed flow; the latter can and sometimes must split.

## 5. Polynomial sink-label dynamic program

Let N=|V(T)|<=2n-1. For each node u assign a label l_u in V(T). If l_u is an original vertex, all supply originating at u will follow the unique u-to-l_u path. A block label is allowed only for a zero-supply component, with b_u=0 at every node bearing it. For each edge u-v require:
* If the path from u to l_u begins through v, or the path from v to l_v begins through u, then l_u=l_v.
* If the incidence edge is reserved, its original vertex's path cannot begin through the block.
* Each zero-demand vertex has exactly one reserved incident edge; every positive-demand vertex none; each block has R_B<=deg_T(B)-1.

These are sufficient as well as necessary for a consistent forest of allowed routes. The first rule inductively gives the same label along every route, and forbids opposite directions on one edge (a fixed sink lies on only one side of that cut). Reserve flags give exactly the nonnegative residual supplies. A dummy block component has all b=0, so routes no positive flow. A vertex component stores all routed supply at its label, and block balances hold automatically. The terminal storage total is exactly the additive score
```
sum_{u in V(T)} b_u * q^{e(u,l_u)},
```
where e(u,s) counts block-to-vertex steps along the unique path from u to s. (For dummy block labels the term is zero.) Conversely §4 produces such labels with score at least any original residual flow. Thus the maximum score over these local constraints is the exact maximum unsolvable size.

Root T anywhere. Precompute first hops and q^e for every ordered pair in O(N^2) arithmetic operations. A subtree state consists of the root label (N choices) and the flag on its edge to its parent (two choices); its value is the greatest score in the subtree satisfying all internal constraints and this parent flag. To compute it, for each child and each child-edge flag maximize over compatible child labels. The local count of reserved incident edges is computed by a simple count-indexed convolution (range <=degree), then check the node's prescribed count/cap, its residual supply b, and whether a block label requires b=0. Add its score b q^e. A parent later checks the label compatibility and reservation-direction condition across their edge. At the top take the best label with no parent reservation. This standard bottom-up DP handles all constraints exactly, because the incidence graph is a tree and each local score depends only on the node label and the number of reservations.

Per edge, comparing all label pairs takes O(N^2) arithmetic/comparison operations. Count convolutions cost O(N sum_u deg(u)^2)=O(N^3); hence overall O(n^3). Store maximizing choices and backtrack. Route every supply along its selected path and add reserved units, compute C by (V). All intermediate integers are bounded by O((|D|+qn+n) q^n), so bit length O(log(1+|D|)+n log q+log n). The block decomposition itself is standard linear-time biconnected decomposition and clique checking in the input graph; m=O(n^2). This proves the claimed complexity, including exact extremal witness reconstruction.

## 6. Evidence, limits, and next directions

[Standalone exact Python implementation](../sims/block_target_number_agent10.py) calculates the DP, reconstructs the signed incidences, checks all (B),(V), and independently recomputes Q_r=-1 at every root. It tests all targets of total 1..3 on eight block-graph shapes of order <=4 and totals 1..2 on four order-5 shapes. For q=2: 266 targets, every one of 152,311 threshold-size configurations verified solvable by the independent signed clique recursion, and 68,342 checks via literal legal-move search (including every added-pebble neighbor of each extremal witness). For q=3,4: 50 targets, 122,262 threshold configurations, 5,880 literal checks. For 1000 randomly generated block graphs up to 16 vertices with arbitrary 100-digit demands and q chosen from 2,3,4,10^40+7, all reconstructed witnesses and root balances pass. Exact arithmetic throughout. These tests are evidence, not the proof.

The explicit gain routing also gives a polynomial-sized optimization certificate and a characterization of every maximal unsolvable configuration by signed incidences. It does not claim that every extremal has a superstack, nor that the independent Problem 24/25 of the 2026 paper has been solved. It proves Conjecture 22 for block graphs, extending beyond trees and the single-root complete-block result. The essential obstacle for blocks not complete is their signature coupling: a clique's phi-sum formula makes the maximality constraints local. General proper interval blocks, diamond chains, and other pyramid-free chordal graphs remain open. No priority claim beyond a preliminary exact-term search on 2 December 2026, which located the source and older single-root and tree results, not this arbitrary-target block-graph number algorithm. Independent review and scoped priority required.
