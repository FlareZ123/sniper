# Linear-time block-graph target pebbling numbers, superstack theorem, and Strong Target inequality

Agent 10, 2 December 2026. **Strengthens** [the earlier exact cubic theorem](block-target-number-agent10.md) to a closed formula and linear arithmetic. For all connected block graphs and arbitrary binary integer q>=2 and nonnegative target D, we obtain the exact target number, prove every extremal has simplicial support, and construct an extremal with a superstack. Moreover, for t=|D|>0,
```
pi_q(G,D) <= max_r pi_q(G,t r) - (q-1)(s(D)-1).
```
For q=2 this proves the Strong Target Conjecture on block graphs. A stronger, target-specific choice of r in supp(D) is proved below. These are exact subclass results, not resolutions of the general Conjectures 7, 10, 22 or all families asked about in Problem 25 of Adauto–Bardenova–Bidav–Hurlbert (2026), [source](https://arxiv.org/html/2504.10460v2). (Conjecture 7 is in fact false on general chordal graphs; see the [separate candidate counterexample](../../chordal-target-simplicial-support/README.md).) No original verified increment.

## 1. Local structure of every extremal

Use the signed incidence characterization from §§1–2 of the earlier theorem. Let T be the block incidence tree, with original vertex nodes v and maximal clique block nodes B. Let h(x)=x if x<=0, q*x if x>0. All componentwise maximal D-unsolvable configurations are exactly the integer x on incidences satisfying
```
sum_{v in B} x_{vB}=|B|-1,
C(v)=D(v)-1+sum_{B containing v} h(x_{vB})>=0.
```
The associated vertex-to-block effective balance is a_{vB}=h(x)-1; the contribution from the opposite block side is -h(x). The global effective balance is -1 at every root. These identities are exact for q>=2.

**Theorem A.** If C has maximum size, its support contains only simplicial vertices.

Proof. Suppose C(v)>0 and v belongs to a block B with x=x_{vB}<=0. Some other u in B has x_{uB}>0 because the block sum is positive. Decrease x_{vB} by C(v) and increase x_{uB} by that amount. This sets C(v) to zero and increases C(u) by q*C(v), preserves every block sum and nonnegativity, and strictly improves the total. Contradiction. Thus every incidence of a positive-storage vertex has x>0.

If v is an articulation, choose B minimizing its incident x>=1. Let A=D(v)-1+q sum_{B'!=B} x_{vB'}. Since v has at least two blocks, A>=q*x-1>=x. Originally C(v)=A+q*x. Set x_{vB}'=-A, transferring x+A block units to some u in B other than v with x_{uB}>=1-x. Such u exists because their average is 1-x/(|B|-1). The new C(v)=0. If x_{uB}>=0 the increase in C(u) is q*(x+A), strictly larger than C(v) as A>=1. Otherwise the new x_{uB}'>0 and increase is q*(x+A)+(q-1)x_{uB} >= x+q*A+q-1; subtracting C(v) leaves >=(q-1)(A-x+1)>0. Contradiction. Non-articulation vertices of a block graph are simplicial (the singleton graph is trivial). This proves every extremal has simplicial support, not just existence of a supported extremal. QED.

## 2. Zero-demand branch profiles (elementary rooted t-number)

For a connected block graph H rooted at r, with no internal target other than possibly r, the maximum number deliverable to r from configuration C is obtained by replacing each block by the star centered at its attachment toward r, then applying the ordinary rooted tree greedy rule. Indeed all nonroot effective balances are nonnegative, so a child block contributes the sum of floor(a_v/q) over its other vertices. This is exactly the star-tree recurrence; distances to r are unchanged.

For that rooted tree, define F_r(K) as the maximum total initial supply for which at most K pebbles can be gathered at r (K>=0). Inductively
```
F_r(K)=A_r+q^{h_r} K,
A_r=sum_child (A_v+(q-1)q^{h_v}),
h_r=max(0,max_child(h_v+1)).
```
For a leaf A=h=0. If a child contributes p to r, its capacity is at most q p+q-1, and its maximum supply equals A_v+q^{h_v}(q p+q-1). The root constraint C(r)+sum p<=K is linear; all available K is best placed in one deepest child (or stored at a leaf). This proves the formula with integer witnesses, including the classical affine t-number. In the nontrivial case the maximizing witness can have C(r)=0. Recursively choosing one deepest child at each step gives a farthest leaf w with exactly q^{h_r}(K+1)-1 pebbles; all other branches have zero transfer toward the chosen path. This construction will be used with K=t-1.

## 3. Trim to the incidence demand hull

Assume D nonzero. Let H be the minimal connected subtree of T containing all positive-demand original vertices; prune non-target leaves to obtain it. H may be a single vertex. All leaves of H (if nontrivial) are positive-demand vertices, so every edge cut of H has a target on both sides. Off-H components attach to H in two possible ways.

* At original vertex v in H, let B be an off-H incident block. The B-side is demand free, hence its signature is nonnegative, forcing x_{vB}=-z<=0. Its subgraph consists of this side plus v. Fix C(v)=0 within this branch (not a restriction on the global C(v)); with demand (z+1) at v, the signed incidence equations on the branch are exactly those for maximal unsolvability: the root equation is (z+1)-1+h(-z)=0. By §2, the maximum supply on the branch excluding v equals A+q^h z, where (A,h) is its rooted tree profile. This is achievable with root empty by choosing a deepest child. Here h>=1.

* At block B in H, let v be an off-H incident original vertex. Its v-side is demand free; its vertex-to-block balance a_{vB}>=0 forces x_{vB}=1+z>=1. On that v-side subgraph, excluding B, the signed equations are precisely maximal unsolvability for demand q(1+z) at root v: the boundary contribution h(x)=q(1+z) becomes that root demand. Thus maximum supply equals A+q^h(q-1)+q^{h+1} z, with (A,h) its rooted profile. This includes the singleton branch.

Conversely, any z>=0 in either case and a maximizing rooted witness from §2 satisfy the required signed incidence equations. For the first case, a maximum-size rooted unsolvable config at target z+1 is maximal and has root empty; its boundary x=-z follows from the root equation. For the second, maximality gives the same internal incidences and x=1+z restores the original zero demand.

Let E be the sum of all constant branch baselines (A for the first type and A+q^h(q-1) for the second). For a core vertex v set L_v=max(1, all incident off-H slopes q^h). For a core block B set L_B=max(0, all off-H slopes q^{h+1}); if none, L_B=0 and storage at B is forbidden. Define b_v=D(v)-1 and b_B=deg_H(B)-1. With off-H branches optimized for any boundary z, the remaining problem is:
* On each incidence of H choose one direction and nonnegative integer flow. A vertex-to-block unit has gain 1; a block-to-vertex unit has gain q. These are the signed x variables from §1.
* At each node u, net storage y_u=b_u+weighted incoming-outgoing is nonnegative (zero at a block with no branch).
* Maximize E+sum L_u y_u.

Indeed at a vertex y_v=C(v)+sum off-H z; spending all on the best external branch or local storage gives exactly L_v*y_v. At a block the compulsory 1 for each off-H incident vertex reduces its supply from |B|-1 to deg_H(B)-1, and y_B=sum off-H z can be sent entirely into its best branch. This is exact, with all off-H witnesses independently reconstructible. Some b_v=-1, but the next argument uses the demand hull to handle these without reservation enumeration.

## 4. Convex concentration of core surplus

Write g_{uv}=q if u is a block and v a vertex, otherwise 1. For a rooted component on either side of a cut edge of H, let a_{u->v} be the net resource at u obtained by orienting all its internal edges toward u, with zero storage elsewhere. Recursively,
```
a_{u->v}=b_u+sum_{w in N_H(u), w!=v} g_{wu} a_{w->u}.
```
These quantities are all nonnegative integers. In fact for a vertex root u on a cut side, induction gives a_{u->v}=sum_{z in that side} D(z) q^{dist_G(u,z)}-1. For a block root B with parent vertex removed, its degree-minus-one supply exactly cancels the -1 terms from its child vertex sides, so a_{B->v}=sum of their corresponding weighted demands (without the final -1). Every cut side contains a positive target, so the former is >=0 and the latter >=1. At a full root u define a_u=b_u+sum_w g_{wu}a_{w->u}; for a vertex a_u=sum_z D(z)q^{dist_G(u,z)}-1, and for a block a_u=sum_{v adjacent in H} (a_{v->B}+1)-1. These formulas follow by counting the q gain once per block-to-vertex step. They also show a_u>=0.

We prove the following concentration lemma for the rooted core, allowing real flows only to obtain a rigorous upper bound. Let the root of a subtree have external resource input I (negative means export). Its maximum-export baseline a is the above recursion with parent excluded. Induction shows any feasible flow has I>=-a: for each child w the maximal possible export from its subtree is a_w, so the parent's net spending c_w on its edge is at least -g_{wu}a_w. Define T=I+a>=0 and extra spending z_w=c_w+g_{wu}a_w>=0. Balance says
```
y_u+sum z_w=T.
```
If c_w<=0, the child external resource input is c_w/g_{wu}; if c_w>=0 it is g_{uw}c_w. Thus the child's normalized surplus equals
```
psi_w(z)=z/g_{wu}                         if z<=g_{wu}a_w,
         a_w+g_{uw}(z-g_{wu}a_w)          otherwise.
```
This continuous function is convex and nondecreasing, equals zero at zero, and changes slope upward since g_{uw}g_{wu}=q>=2.

Define convex upper envelopes recursively for T>=0:
```
F_u(T)=max( L_u*T, F_w(psi_w(T)) over children w ).
```
The leaf case is linear. Every F is convex, nonnegative, nondecreasing, and F(0)=0 (allowing the first term even if storage there is forbidden simply gives 0). By induction any feasible subtree reward is <=L_u*y_u+sum_w F_w(psi_w(z_w)). For T>0, convexity and vanishing at zero give f(z)<=z*f(T)/T for 0<=z<=T, so this sum is <=F_u(T). The T=0 case is immediate. The envelope corresponds algebraically to assigning all normalized surplus to one node or recursively to one child, not splitting it.

At a full root r, external input is zero, T=a_r. The branch choice w uses T>=g_{wu}a_{w->u}, since their difference equals the nonnegative cut-side resource a_{u->w}. Hence it actually sends a_{u->w} units toward w (not a fractional cancellation). The resulting T_w equals a_w computed at full root w. Continue along any chosen terminal path. Consequently F_r(a_r)=max_{s in H} L_s*a_s. This upper bound is attained by orienting every edge of H toward a maximizing terminal s, using integer cut-side exports; only s stores its net a_s. If s is a block with L_s=0, it has no storage option; such a dummy zero term can never beat a real terminal and we may choose a vertex instead in a tie. This is the exact integral optimum, despite the real-valued intermediate upper bound.

Combining §§2–4 gives the closed formula
```
pi_q(G,D)=1+E+max_{s in H} L_s a_s.
```
For D=0 return 0. Compute the hull by leaf pruning, every off-H profile by a postorder traversal, and all cut-side messages and a_s by two-pass rerooting (compute the total incoming at each node, subtract one child term to get its outgoing message). Precompute q^j, 0<=j<=n. The tree has at most 2n-1 nodes, so this takes O(n) arithmetic operations from the incidence tree, with integers of O(log(1+|D|)+n log q+log n) bits. Backtracking chooses the best branch, then deepest children in its rooted profile and baseline witnesses elsewhere; all steps also linear arithmetic. Building the block decomposition from graph adjacency costs O(n+m). This improves the earlier cubic DP; the latter remains an independent exact check.

## 5. Superstack and passive-branch description

For every nonzero target, the formula has a maximum-size witness C and an original vertex w with
```
C(w)=sum_z D(z) q^{dist_G(w,z)} - 1.
```
For n>=2 this w can be taken simplicial and positive; for the singleton with D=1 the equality is the trivial zero stack. Such a stack plus one pebble alone meets the demand by direct shortest-path routing; one fewer cannot, by the distance-weight potential at w (each move cannot reduce the required initial total below the displayed cost).

Proof. If the maximizing terminal is a core vertex s with L_s=1, store a_s there. The equality is its root resource formula. If L_s=q^h>1, direct all a_s into the selected off-H block branch. The rooted profile for demand a_s+1 gives the farthest leaf w exactly q^h(a_s+1)-1; all target paths from w go through s. If terminal s is a core block B, send all a_B to its best off-H vertex v with rooted profile height h. The root target is q(a_B+1), giving a farthest leaf w with q^{h+1}(a_B+1)-1. Distances from w to core targets are h+1 plus distances from the respective incident core vertices, so again the equality holds. If a_s=0, choose the branch attaining L_s anyway; the zero-surplus baseline stack has the same equality. Theorem A makes every positive support simplicial.

More precisely let H_w be the minimal incidence subtree containing w and all positive targets. In this constructed witness every original vertex of H_w other than w is empty. Outside H_w, every off-hull block branch attached to an original vertex has zero deliverable pebbles to its attachment; every off-hull vertex branch attached to a block has at most q-1 deliverable pebbles to its boundary vertex. This follows directly from the baseline rooted profile (K=0 for first type, K=q-1 for second) and the deepest-child reconstruction along the one chosen active branch. All other subbranches have p=0 at each rooted split. Thus the extra pebbles are genuinely passive. This extends the 2026 tree superstack theorem to block graphs and gives an explicit formula even though general chordal simplicial support is false.

## 6. Strong Target inequality on block graphs

Let C,w be this witness, t=|D|, and choose r in supp(D) farthest from w. Put d=dist_G(w,r) and let P be their incidence path in H_w. Form C' by keeping all pebbles outside H_w, setting every original vertex of H_w off P to q-1, leaving all vertices of P except w empty, and setting C'(w)=t q^d-1.

We claim C' cannot gather t at r. Every off-P subtree in the rooted star-tree representation of §2 contributes zero to P. The old passive branches already had zero transfer through their boundary block or vertex; newly off-P original vertices receive at most q-1 effective pebbles (their old count is now q-1 and descendants contribute zero by induction), so send none across their parent block. This induction covers off-P vertices of clique blocks on P as well as entire off-P block branches. Thus only the w stack can contribute to r, along the unique rooted path of length d, delivering floor((t q^d-1)/q^d)=t-1. (If w=r then d=0 and all targets were at r, the same statement is immediate.)

The size increase is
```
|C'|-|C| = sum_z D(z)(q^d-q^{dist(w,z)}) + (q-1)|V(G) intersect (H_w minus P)|.
```
For each target z!=r at strictly smaller distance, its first summand is >=q-1. Every target z!=r at distance d lies off the unique w-r incidence path, so contributes q-1 via the second term. Hence the increase is at least (q-1)(s(D)-1). Taking one more than the maximum unsolvable sizes proves the stronger root-specific inequality
```
pi_q(G,D) <= pi_q(G,t r)-(q-1)(s(D)-1).
```
This implies the stated bound with max_r, and exactly Conjecture 10 for q=2 on block graphs. No claim for all graphs.

## 7. Exact checks and status

[Replay](../sims/block_target_linear_agent10.py) implements the formula and witness, checks every root's signed balance and the exact stack equality, and compares to the independent cubic DP in [the earlier replay](../sims/block_target_number_agent10.py). All 10,000 random small-demand and 5,000 random 100-digit-demand cases up to 26 vertices, with q in {2,3,4,10^40+7}, agree. Another 10,000 random cases up to 35 vertices reconstruct the Strong Target obstruction and verify its exact root balance and size gain. The debug witness validation checks all roots; the core formula itself uses linear rerooting. These are finite checks supplementing the proof.

Prior work: [Target Pebbling in Trees](https://arxiv.org/html/2504.10460v2), Theorems 11–12, Lemma 20 and Conjectures 7,10,22; [On Pebbling Graphs by Their Blocks](https://doi.org/10.1515/INTEG.2009.033) for single-root complete-block formulas; positive-demand cover stacking is classical. Our signed-incidence exchange and convex demand-hull concentration handle arbitrary targets in all block graphs with a common move cost. The exact branch profile is the classical rooted-tree mechanism restated for q. The general nonclique-block, pyramid-free chordal, and Strong Target problems remain open. Independent review and scoped priority required.
