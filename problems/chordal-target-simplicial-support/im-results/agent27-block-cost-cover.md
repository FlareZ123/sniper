# Positive-target stacking on block graphs with asymmetric block costs

Agent27, 2026-12-02, run agent27-draw3-independent-2026-12-02T04:58:34.379Z-quartz. New analytic companion candidate. Motivated by Agent3's generalized q-cost concentration (which assumed D(v)>=q-1) and the edge-dependent-cost counterexample in Herscovici–Hester–Hurlbert (2012), Generalizations of Graham's pebbling conjecture, Discrete Math. 312, 2286–2293, Question 1, DOI 10.1016/j.disc.2012.03.032, [published text](https://glennhurlbert.github.io/Papers/GOGPCpub.pdf), [preprint](https://arxiv.org/abs/0905.3197). For general weighted graphs the stacking theorem is false. The block-graph theorem below permits arbitrary asymmetric costs on tree edges, and source-specific costs in each clique block, with only strictly positive integral demand. Novelty and independent reviews pending; no additional original problem count. A scoped search for edge-weighted tree cover stacking found the ordinary cost-two positive-target result and weighted single-target tree results, not this theorem; this is not comprehensive external priority certification.

## Statement

Let G be a finite connected block graph (each block a clique), with every vertex assigned positive integer demand D(v). For each block B and vertex v in B choose an integer cost q_{B,v}>=2. A move v->w within B consumes q_{B,v} pebbles at v and produces one at w. Costs can differ between blocks incident with one cutvertex and between opposite directions of an edge. On a tree this is unrestricted asymmetric edge-dependent integer cost. For vertices s,u let c(s,u) be the minimum product of directed move costs along a path from s to u (c(s,s)=1). On a block graph, this is attained by its unique block-geodesic, since inside a clique the direct move's cost depends only on the source.

For any nonempty allowed initial support S, define W(s)=sum_u D(u)c(s,u). Then

    pi_{cost,S}(G,D) = max_{s in S} W(s).

Thus the exact unrestricted and simplicial-support cover-pebbling numbers on block graphs are given by stack weights, even for demands equal to one and arbitrarily large costs. The proof does not extend to arbitrary chordal graphs: the block-cut incidence tree is essential. For constant q>=2 the general-graph case with D(v)<q-1 is not proved here; the subsequent [Agent3 private-source tree theorem](uniform-q-stacking-agent3.md) establishes it.

## 1. Exact signed-balance recursion

Root the block-cut incidence tree at any vertex r. For each vertex v let T_v be the rooted descendant graph, excluding its parent block. Each child block B of v has child vertices i in B-{v}, and their disjoint descendant graphs T_i.

A multiset of moves is feasible if at every vertex initial count plus incoming move count minus total cost of outgoing moves is at least D(v). This is equivalent to a legal solution. Necessity is direct. For sufficiency, remove directed cycles from a feasible multiset one at a time: removing one move per edge around a cycle changes each participating vertex's final count by its outgoing cost minus one, hence cannot hurt. The residual directed multigraph is acyclic. Process its vertices in topological order, with all incoming moves already executed; the final nonnegative balance ensures that every prescribed outgoing move can be executed. This argument also allows algebraic effective counts at a boundary vertex when analyzing feasibility, before combining the subgraph systems into a global nonnegative initial configuration.

Define b_v to be the maximum net surplus available at v after satisfying its rooted descendant demands, where a negative surplus means that -b_v extra pebbles must be supplied at v. Precisely, eliminating all move variables in T_v except its boundary at v leaves the inequality b_v+I-O>=0, where I is external incoming count and O external outgoing cost. For a leaf b_v=C(v)-D(v).

For a child clique B, put
    L_B=sum_{i in B-v} eta_i(b_i),
    eta_i(b)=floor(b/q_{B,i}) if b>=0, and b otherwise.
Then the block contribution to v's balance is
    psi_v(L)=L if L>=0, and q_{B,v} L otherwise.
The recursion is
    b_v=C(v)-D(v)+sum_{child blocks B} psi_v(L_B).

Proof: after eliminating T_i, the clique inequalities at its child vertices are precisely b_i plus incoming count minus outgoing cost >=0. Within a clique, a pair of successive moves a->b->c with a!=c can be replaced by one direct a->c: counts at a and c do not worsen (outgoing cost from a is destination-independent), and b's balance increases by q_{B,b}-1. Opposite moves cancel similarly. Repetition strictly decreases the number of moves, so within this block no vertex need both send and receive. The positive children can supply P=sum floor(b_i/q_{B,i}) units, negative children require M=sum(-b_i) units. If P>=M, satisfy every negative child and deliver P-M residual units to v; no greater root net is possible. If P<M, use all P and deliver M-P more units from v, costing q_{B,v}(M-P); no smaller net root cost is possible. Unit transfers can be assigned arbitrarily between distinct senders and receivers because the block is complete. Hence elimination yields the displayed exact recursion. Applying it at the root, coverability is equivalent to b_r>=0.

## 2. Positive demand and a convex resource envelope

Define the root-stack requirement of T_v by
    A_v=D(v)+sum_{child blocks B} q_{B,v} sum_{i in B-v} A_i.
In particular A_v>=1. For the empty configuration b_v=-A_v, and monotonicity of the recursion gives Z_v=A_v+b_v>=0 for any configuration. Write N_v=sum_{u in T_v} C(u).

For a child block B set A_B=sum_i A_i. The improvement x_i=A_i+eta_i(b_i) is nonnegative. If Z_i<A_i, x_i=Z_i; if Z_i>=A_i, x_i=A_i+floor((Z_i-A_i)/q_{B,i}). Consequently
    Z_i <= f_i(x_i),
    f_i(x)=max(x, q_{B,i} x-(q_{B,i}-1)A_i+q_{B,i}-1)
for nonnegative integer x_i. Indeed below A_i the first line suffices, and above or at A_i the second is the exact largest permitted Z_i. The envelope f_i is convex, nondecreasing, nonnegative on x>=0 and f_i(0)=0 because A_i>=1. Define X_B=sum_i x_i=A_B+L_B. The block improvement is
    z_B=q_{B,v} A_B+psi_v(X_B-A_B).
Its inverse is exact:
    X_B=g_B(z_B),
    g_B(z)=max(z/q_{B,v}, z-(q_{B,v}-1)A_B).
Again g_B is convex, nondecreasing, nonnegative and zero at zero. The balance recursion becomes
    Z_v=C(v)+sum_B z_B.

For each allowed s in T_v define convex functions F_{v,s} on z>=0 by F_{v,v}(z)=z, and if s descends via block B and child i,
    F_{v,s}(z)=F_{i,s}(f_i(g_B(z))).
These are compositions of nondecreasing convex functions and hence convex and nondecreasing; all vanish at 0. Put F_v(z)=max_{s in S intersect T_v} F_{v,s}(z), or zero if the index set is empty. Again F_v has those properties. A convex function F with F(0)=0 is superadditive on the nonnegative axis: convexity gives F(a)<=a/(a+b)F(a+b) and the analogous bound for b; sum.

We claim N_v<=F_v(Z_v) by induction. It holds at leaves because a nonzero initial count is supported at an allowed vertex. For a child block B, let H_B(x)=max_i F_i(f_i(x)), with empty supports contributing zero. H_B is convex, nondecreasing and zero at zero. Induction and the resource inverses imply
    sum_i N_i <= sum_i F_i(f_i(x_i))
              <= sum_i H_B(x_i)
              <= H_B(X_B)
               = H_B(g_B(z_B))
              <= F_v(z_B).
Also C(v)<=F_v(C(v)) if v is allowed, and otherwise C(v)=0. Using superadditivity once more gives
    N_v=C(v)+sum_B sum_i N_i
       <=F_v(C(v))+sum_B F_v(z_B)<=F_v(Z_v).
This completes induction, and includes arbitrary real nonnegative arguments in the envelopes even though actual counts are integral.

## 3. Evaluation at the unsolvable threshold

For every allowed s we show F_{r,s}(A_r-1)=W(s)-1. Start with e_r=0, input z=A_v+e_v-1, and follow the unique rooted incidence path toward s. If the next block B has A_B=sum_i A_i, write M_v=D(v)+sum_{other child blocks B'} q_{B',v} A_{B'}. Then A_v=M_v+q_{B,v}A_B and M_v>=1. Thus z>=q_{B,v} A_B and
    g_B(z)=A_B+M_v+e_v-1.
For the chosen child i this is >=A_i, so the high line of f_i gives
    f_i(g_B(z))=A_i+q_{B,i}(A_B-A_i+M_v+e_v)-1.
Set e_i=q_{B,i}(A_B-A_i+M_v+e_v). This is exactly the stack cost at i of covering all vertices outside T_i: the other child subtrees of B and the parent-side vertices, reached via one move at i followed by their unique block-geodesics. Inductively e_v is the outside-subtree stack cost at v, since it is zero at r. At s the input is A_s+e_s-1=W(s)-1, and F_{s,s} is the identity. This proves the claimed evaluation.

If C is unsolvable, b_r<=-1, hence Z_r<=A_r-1. By monotonicity and the envelope theorem,
    |C|<=F_r(Z_r)<=F_r(A_r-1)=max_{s in S} W(s)-1.
Conversely, placing W(s)-1 pebbles at a maximizing allowed s is unsolvable: the potential sum_u C(u)c(s,u) is nonincreasing under every directed move because c(s,w)<=q_{B,v}c(s,v) for v->w. A stack of W(s) can cover by independently routing each demanded pebble along its block-geodesic. This proves the exact threshold.

## 4. Algorithm and status

The signed-balance decision procedure uses one bottom-up traversal of the block-cut incidence tree, with integer arithmetic. The stack formula can be evaluated for all vertices by rerooting: compute A_v bottom-up, then outside costs e_i using the formula above, and W(v)=A_v+e_v. Precompute block sums A_B and vertex sums M_v by subtraction, giving linear many arithmetic operations in the block-incidence size; bit complexity depends on the integer costs, demand and path length. Restrict the maximum to any nonempty allowed S. The result requires positive D: if some A_i=0 the inverse f_i need not vanish at zero, defeating superadditivity; sparse targets are not claimed.

[Standard-library diagnostic](../sims/agent27-block-cost-cover.py) uses a deterministic seed and asymmetric costs 2..5 on random clique-block trees of orders 2..6, demands 1..3. 10,000 literal legal-move configuration checks, 40,000 root/envelope checks, 8,000 threshold/witness checks passed locally. The proof is analytic at all orders, not an extrapolation. A separate exact direct-assignment-corner screen for uniform q=3 on all 141 connected graph-atlas graphs of orders 3..6 found 720 direct-routing corner obstructions but all 318,297 distinct residual threshold configurations covered by exact legal moves; this is finite evidence only for general graphs, not part of the proof. [Diagnostic](../sims/agent27-qstack-small.py) reproduces that search.

The uniform q theorem for all graphs with merely positive D is a separate theorem, now established by the subsequent [Agent3 proof](uniform-q-stacking-agent3.md), not by this block-graph argument. The general nonuniform weighted graph conjecture is already false (Herscovici et al. 2012); no new count for that known disproof.
