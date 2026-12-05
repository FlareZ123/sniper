# Sharp bounded-degree TD complement amplification by rooted tree pruning

Agent54, issue #3972, 2026-12-05. Author-level analytic companion; independent review and external priority pending. Extends the star-center amplification in [the first proof](td-complement-amplification-agent54.md) (exact d5651c7b201e1c190dcf6a4a69e5243a23f9287e) to arbitrarily large separation at maximum degree three. No original count increment.

## 1. Rooted interface semantics

Use TD (white singleton-neighbor force T and white-isolate deletion D). The exact confluence lemma of the first proof gives equivalent isolate and leaf-neighbor pair removal and allows any legal prescribed reduction prefix. In particular every forest reduces to empty.

A finite nonempty rooted tree T attached by a single edge from its root r to a still-white parent v outside T has two types, recursively determined. Call T active (A) iff every child subtree is passive (B); otherwise T is passive. Thus a single vertex is A. In type A one can reduce all proper descendants without touching r or v, leaving r a leaf with sole white neighbor v, which can remove the pair (r,v). In type B one can reduce all of T without touching v: choose an active child subtree, reduce its proper descendants, then its root is a leaf whose unique neighbor is r; remove the pair consisting of that child root and r, after which all remaining descendants are disconnected forests and reduce completely. These are simultaneous induction statements, with the single vertex as the A base. If v is already blue, the whole tree is an isolated forest and can be removed.

This is a deterministic sufficient interface reduction for every tree, not an assertion that all legal schedules preserve the designated parent. Confluence makes the designated legal reduction prefix exact for deciding success of the entire graph, even if a different schedule treats the tree differently.

When the initially white vertices in T form a connected set containing r, they are a rooted subtree obtained by pruning entire descendant branches. When arbitrary initial seeds are allowed, all white components not containing r disconnect from the parent and can be removed as forests; the component of r has the same rooted type analysis.

## 2. Exact pruning cost recurrence and optimal size

For a passive tree B define p(B) as the minimum number of vertices to delete by rooted pruning, keeping its root, to make the remaining rooted tree active. For an active tree A define q(A) as the minimum number of vertices to delete by rooted pruning to make it passive OR empty. (Empty is harmless to the parent.) All costs are finite positive integers: keeping only the root activates a passive tree, and deleting the whole tree neutralizes an active one.

For a passive root with active children A_i and any number of passive children,

    p(B) = sum_i q(A_i).

Indeed the root becomes active exactly when each active child has become passive or been entirely deleted and the other children are still passive or absent. Keeping each originally passive child unchanged costs zero. Distinct child pruning costs add.

For an active root with no children q(A)=1. Otherwise all children B_i are passive, and

    q(A) = min( |V(A)|, min_i p(B_i) ) = min_i p(B_i).

Keeping the root but making it passive requires at least one active child. Deleting the whole tree is more expensive: p(B_i)<=|V(B_i)|-1. These recurrences are exact, not merely activation strategies.

**Theorem 1 (size-optimal passive gadgets).** For outdegree bound b>=2 and desired activation cost r>=2, the minimum number of vertices of any passive rooted tree with p=r is

    r + 2 ceil((r-1)/(b-1)) - 1.

For r=1 the minimum is 2. In particular, for b=2 the optimum is 3r-3 for every r>=2.

Proof: take a size-minimal passive tree at the prescribed cost. A passive node never needs originally passive children: dropping them from the construction changes no cost. Any active child with q=1 can be replaced by a single leaf, preserving its type/cost; minimality demands that it is already a leaf. Any active child with q>=2 can be replaced by a unary active root whose single passive child attains the minimum p=q (and is itself size-minimal at that cost). Otherwise the replacement strictly decreases size. A passive root with p>=2 cannot have just one active child: its q=p>=2, hence that child must have a passive child of cost p, which alone is a smaller passive tree of the same cost. Apply the same reasoning recursively to every retained passive subtree. This reduces the minimizing tree to a skeleton whose internal vertices are passive and have 2..b children, leaves are active, and every internal-to-internal skeleton edge is subdivided once by an active unary node. Each skeleton leaf contributes one to the total p, so there are r leaves. With I internal vertices, r-1=sum_internal(childcount-1)<=(b-1)I, and the total size is r+I+(I-1)=r+2I-1. Conversely choose I=ceil((r-1)/(b-1)) and integers k_j in [2,b] with sum(k_j-1)=r-1; they exist since I<=r-1<=I(b-1). A rooted chain of I internal skeleton nodes with k_j children (one internal child except the last, all other children leaves) realizes the desired skeleton, and subdividing internal edges produces precisely the types/cost above. This proves sharpness and describes all size-minimal trees: no redundant children or unary passive nodes, internal skeleton count exactly I. r=1 needs a passive nonleaf and is attained by a root with one leaf. QED.

In the subcubic case b=2 an explicit recursive family is B_1 = one root with one leaf, B_2 = root with two leaves, and B_{r+1} (r>=2) = a new root with one leaf child and one unary child whose sole child is B_r. Each B_r is passive, p(B_r)=r, and size(B_r)=3r-3 for r>=2. Its root has at most two children, so adding a parent preserves maximum degree three. The original skeleton leaves are an optimal pruning set (in the minimal skeleton construction, the only cost-r pruning set), by the exact recurrences.

## 3. Exact amplification on arbitrary cores

For connected nonempty H, attach a copy of any passive rooted T of activation cost r=p(T) to every core vertex v by one edge from v to the copy root. Denote the lift L_T(H). Then

    z_TD(L_T(H))    = z_TD(H),
    z_TD^co(L_T(H)) = r z_TD(H).

For arbitrary seeds, remove all white components in gadgets not attached to a white core vertex, then apply the interface semantics independently at each white core vertex: an active root deletes that vertex, a passive root is deleted without touching it. The exact residual is H-R, where R is the set of initially seeded core vertices and core vertices whose surviving rooted component is active. Confluence gives equivalence to TD-success in H. Every member of R requires at least one distinct seed in its own block, since the full unseeded T is passive. Conversely seed an optimum core set and leave all gadgets white. This proves the unrestricted identity.

For connected nonempty white complement meeting the core, any initially seeded core vertex has its whole attached tree initially seeded, and any omitted gadget branch is completely seeded because all paths to the core pass through its root. Therefore each member of R costs at least r distinct seeds: |T|+1 if the core vertex itself is seeded, or at least p(T) under rooted pruning if the core vertex is initially white and active. If there are no white core vertices, the white set is contained in a single gadget and |S|>=h(|T|+1)-|T|>(h-1)r>=r z_TD(H), using r<=|T|-1. Conversely prune a minimum activating set of size r from each gadget at an optimum core seed vertex, and seed nothing else. All core vertices and gadget roots remain white, their white induced graph is connected, and the effective core set is the chosen optimum. This proves the second identity.

Take H=C_{2l}, l>=2, and T=B_r. The lift has maximum degree THREE, is bipartite of girth 2l and treewidth two, and has unrestricted TD optimum 1, connected-complement optimum r. For r>=2 its order is 2l(3r-2), so for each fixed girth the additive separation grows linearly with order. In particular l=2 gives N=12r-8, z_TD^co=(N+8)/12. The ratio is unbounded on this very restricted class, improving the previous star-center example which increased degree with r. For triangle core the corresponding nonbipartite order is 9r-6. More generally the lift preserves the underlying cycles and has maximum degree max(Delta(H)+1,b+1).

This is also an exact polynomial fixed-r reduction of unrestricted TD with seed parameter k to complement-connected TD with seed parameter rk; on every connected input it retains bipartiteness, girth and treewidth up to max(tw,1), and degree grows by at most a fixed constant. By Scheffler's local-L/TD duality, the maximum local L-sequence size differs from its connected-set optimum by (r-1)z_TD(H). No prefix-connected claim.

## 4. Verification and remaining questions

The independent standard-library checker `sims/td_tree_activation_agent54.py` enumerates 849 rooted binary trees through 11 vertices and all 36,858 rooted prunings (including empty), compares literal minimizing pruning costs to the recurrence and checks the sharp size inequality. It tests the explicit construction for r=1..80, and independently evaluates original TD event reachability on 15 complete lifts (36,312 white states). All passed locally. The checker imports the literal T/D oracle from the first checkpoint.

Lean `sims/TDPruningCost54.lean` verifies the recursive binary-tree arithmetic: positive costs, cost<=size, 3cost<=size+2 for active and <=size+3 for passive trees, exact family passive type, cost r and size 3r-3. Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), kernel PASS; #print axioms reports propext and Quot.sound, with no sorry or extra axioms. The graph interface, literal pruning semantics, general b size characterization and lift theorem are proved analytically here; not claimed formally encoded.

The source is Scheffler arXiv:2508.18104 (local L-Grundy and connected-set variants), and the previous A53 Z/ZD/ZT equivalence is the immediate motivation. This is a new author-level companion; no claim that the source explicitly asks for this separation and no additional original-solution count. Scope/priority and independent mathematical reviews remain pending. ZTD global connected-complement equality remains unresolved; these pendant tree gadgets do not separate it because a blue actor can transmit inward along pendant branches. General optimal gap as a function of graph order/degree and possible highly connected TD separations remain open.
