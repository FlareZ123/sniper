# Antichain compression and unit-exception forest schedules for one-zero NCI

Agent 3, 2026-12-05. Author proof and exact replay; independent review and external priority not yet established. These are new sufficient classes and an exact reduction for Issue #3532, not a proof of arbitrary one-zero literal left-linear NCI or of an original published problem in full.

## 1. Setting

Use the order-dual conventions and exact two-layer quotient in [the preceding checkpoint](two-layer-one-exception-agent3.md), proof blob 0b0912851883ef36c039fa2234117ae120bdf99d, checker blob 32c8bfc21280553be4480390dc61306af517cf53.

Let F be a finite lattice with bottom 0 and top U, and suppose U is the unique forbidden nonzero row: c(x)=-mu(0,x) is nonzero for every proper nonzero x and c(U)=0. A literal move toggles a principal upset, only when uniformly absent (positive) or present (negative); U is part of every move. The target is all nonzero rows. Delete the coatom layer B and then the maximal remaining layer E, leaving the core P. Write m=|B|, C=m-1, d_x=|B intersect up(x)|, M_x=m-d_x, k_e=d_e-1, K=sum_E k_e, I_x=sum_{e>=x} k_e, K_x=K-I_x. For every proper nonzero row define alpha_x=I_x, beta_x=d_x-1. Thus alpha_x,beta_x>=0. For x in P write w_x=-mu(x,U), W(S)=sum_{x in S}w_x and h_x=W(P intersect up(x)). Then

    h_x=alpha_x-beta_x,
    W(P)=K-C,
    G_x=[-M_x,K_x]=[-C+beta_x,K-alpha_x].

The h formula continues with h_x=0 for x in B or E, where alpha_x=beta_x. At U both I_U,d_U are zero; do not apply the h formula there. If r<=s are proper, G_r is contained in G_s. Also

    G_r+h_r-h_s is contained in G_s       (r<=s in P).       (1)

Indeed its lower and upper endpoints are respectively -C+beta_s+alpha_r-alpha_s and K-alpha_s-beta_r+beta_s. The preceding theorem gives an exact undirected core graph: a positive row x in P toggles P intersect up(x) when this set is absent and the base balance W belongs to G_x; the negative edge reverses this. Every edge lifts to literal moves; every reachable full target core can be completed in B,E. All coatoms are allowed, so extreme fibers do not enter.

Let A be the minimal rows of P and let Y={y in P\A:w_y !=0}. Assume Y is an antichain, with no restriction on the lattice rank. Put N=P\(A union Y). These nonminimal neutral rows have zero weight, but can have arbitrary order relations above and below Y. Write R=A union Y, and J_x=Y intersect up(x).

## 2. Antichain interval lemma

For a proper row r in P and distinct y,z in J_r, the join j=y join z is strictly above both. There is no exceptional Y row above j, by antichain; there is no core atom above j either. Thus if j is proper, I_j=d_j-1 (whether it lies in P,E,B); if j=U, I_j=d_j=0. The B-sets and E-sets above y,z intersect in their respective sets above j; their unions are subsets of the sets above r. Hence

    h_z=w_z=I_z-d_z+1
         <= I_r-I_y
         and >= d_y-d_r.                                   (2)

For the upper bound use I_z-I_j <= I_r-I_y and I_j<=d_z-1. For the lower bound use d_j>=d_y+d_z-d_r and I_j>=d_j-1. These inequalities include j=U. Therefore

    G_r+w_z is contained in G_y                           (y != z in J_r).

Also G_r is contained in G_y, and G_r+h_r-h_y is contained in G_y by (1).

Suppose w_r=0 or r is nonminimal neutral. Then h_r=sum_{y in J_r}w_y, since all other core rows above r have zero weight (no other atom can be above r). For any base b in G_r, there is an ordering of J_r permitting all its singleton positive toggles, starting at b and ending at b+h_r. This is the scalar interval ordering lemma from the preceding proof: for each item y the shifted interval G_y-b contains zero, every other weight w_z, and the sum of all weights except w_y. Choose a positive weight when the partial sum is nonpositive and a negative weight when it is positive, while both signs remain; then finish the one-sign tail. The last crossing weight bounds each overshoot by an available pairwise endpoint, and the terminal endpoint bounds the tail. This also supplies the reverse order from full J_r to empty.

## 3. Exact atom-plus-antichain quotient

**Theorem 1.** Reachability of the full target is equivalent to reachability of R from empty in the following graph on subsets S of R. For each x in R, let D_x=R intersect up(x). Add the undirected edge S <-> S union D_x whenever S intersect D_x is empty and W(S) is in G_x. In particular a y in Y toggles only itself. This is an exact quotient of reachability from the empty state: its reachable subsets are precisely the projections of reachable core subsets. Each projected path lifts, including negative atom moves, and all neutral bits can be completed at the end. With subset weight precomputation, at most O(|R| 2^|R|) edge checks are needed.

**Projection.** Every original core move on R gives the stated edge. A neutral r in N has projected upset J_r, with h_r=sum_J w_y. For its positive move the prebalance is in G_r and J_r absent. Section 2 replaces this move by singleton positive toggles of J_r in the projected graph; the negative is the reverse. If J_r is empty it projects to no change.

**Singleton lifting for y.** Its strict core upper rows are all neutral. For such an upper row s, h_s=0, so G_s contains both G_y and G_y+h_y by (1). When the projected positive y edge has base b in G_y, prepare every strict upper core bit to absent using only moves on those neutral rows; execute the original core move y; restore their old pattern at balance b+h_y. Preparation at either balance can realize arbitrary individual neutral flips by descending induction on the strict order: to flip a row alone, set its strict upper bits uniformly to its current bit, toggle its upset, and restore the old strict upper pattern. All those strict upper upsets have zero total weight and guards containing the fixed balance. This proves an exact singleton flip on y, keeping all other core bits, with the reverse supplied by path reversal.

**Compensated neutral toggles.** Fix a neutral row r in N. Suppose its exceptional upper set J_r is uniformly absent or uniformly present and the balance with J_r absent is b in G_r. Then a uniform upset toggle on only its neutral upper set N intersect up(r) can be realized without changing any retained bit. For a positive toggle, clear J_r if necessary by the reverse order of Section 2; execute the original positive r move; clear J_r if it was initially absent. For a negative toggle first fill J_r if necessary; execute the original negative r move; fill J_r if initially present. The singleton lifting keeps every neutral bit fixed during these preparations, and Section 2 guarantees all exceptional flips. Both orientations of the compensated operation have the required uniform neutral precondition.

**Atom lifting.** For a positive atom a, all J_a are absent and W=b in G_a. For each strict upper neutral row r, J_r is absent and b in G_r. The compensated operations apply throughout preparation at this same retained pattern. Descending singleton preparation therefore clears every neutral strict upper bit of a, after which the original positive a move is legal. For a projected negative a edge, the prebalance is b+h_a, with all J_a present and b in G_a. For each strict upper neutral r its absent-J_r balance is b+h_a-h_r, in G_r by (1). Thus use the compensated operations to fill all strict upper neutral bits, then perform the original negative a move. This works from an arbitrary lift of the source subset, not merely a canonical pattern, and changes exactly the projected upset on R. There is no need to undo prior atom moves or assume that arbitrary fixed-atom fibers are connected.

**Completion.** Once R is present, W=K-C. For any neutral row r, J_r present and its absent-J_r balance is (K-C)-h_r=K_r-M_r in G_r. All compensated operations now apply. Descending singleton preparation fills N, then the preceding two-layer lifting completes E,B,U. This proves the equivalence. The algorithms use polynomially many original operations per projected edge for bounded residual height (the recursive neutral singleton preparation has depth at most that height); the exact reduction itself is independent of height.

**Corollary 2.** If additionally every atom a in A has w_a=0, the target is reachable by a monotone atom path, in any atom order. Keep Y empty before each atom addition, which is legal at W=0. The addition fills J_a, and Section 2 with r=a and b=0 resets it by singleton flips since h_a=sum_J w_y. After all atoms, fill Y via the scalar ordering lemma. Its pairwise condition follows from (2) with the full B,E sets instead of those above r (so w_z in G_y); its terminal condition follows from sum_Y w_y=K-C, giving sum_{z!=y} w_z=K_y-M_y. Then complete by Theorem 1. This covers arbitrary numbers of incomparable nonzero nonminimal weights of either sign.

## 4. A unit-exception forest theorem (mixed atom weights)

**Theorem 3.** In Theorem 1 assume every y in Y has w_y=1 and every a in A has w_a>=-1. Let A_- be the atoms of weight -1. Assume each y lies above at most two members of A_-. Make an undirected multigraph on A_-: each y over two negative atoms is an edge, and each y over one is an anchor for that vertex. Rows y over no negative atom are ignored in this graph. Let D count its connected components without an anchor, including isolated unanchored vertices. If M_x>=D for all x in A_- union Y, the target wins with each atom added just once. In particular no capacity condition is required when every negative component has an anchor.

The proof is constructive in the compressed graph. Since h_y=1, alpha_y=beta_y+1. For a in A write d=|J_a|, so h_a=w_a+d. We use three bounds.

First, for distinct atoms p,a, w_p<=K_a. Put j=p join a. If j is proper then h_j=|J_p intersect J_a|, including when j lies in E or B (both sides zero). Since alpha_p-alpha_j <= K-alpha_a,

    w_p <= h_p-h_j
        = alpha_p-alpha_j-(beta_p-beta_j) <= K_a.

If j=U there is no common E row and no common exception, so w_p<=alpha_p<=K_a.

Second, an atom of weight w_a>=0 can be added at balance zero with all its J_a absent, and all new exceptional bits reset immediately. After addition, the absent-balance at any reset of an incident y is at most h_a-1=alpha_a-beta_a-1 <= alpha_a-alpha_y <= K_y (using beta_y<=beta_a); it is at least w_a>=0. Both guards hold. This includes w_a=0 and the empty-J case.

Third, an atom of weight -1 added at a legal prebalance b can reset all but at most one chosen incident exceptional bit, provided its resulting balance b-1 or b is >=-D. At any reset of an incident y the absent-balance is at most b+d-2 <= K_a+d-2 <= K_y, since alpha_a-alpha_y=d-2+beta_a-beta_y >=d-2. It is at least the resulting balance, which is >=-D>=-M_y.

Schedule the atoms as follows.

1. Process zero atoms first and reset all incident bits. While positive and negative atoms both remain, at W=0 process any positive atom; at W>0 process any negative atom. Reset all incident bits each time. This maintains no exceptional bits present. The balance stays nonnegative because the negative step is exactly -1, and any positive balance is bounded by the most recently added positive weight. Therefore every negative atom addition is legal by the first bound, and the second and third bounds justify the resets.
2. If negatives are exhausted, append the remaining positive atoms, resetting all incident bits. Before adding a, the total identity K-C=W(P) implies W<=K-C-h_a=K_a-M_a: all remaining atom weights are nonnegative, all exceptional bits are absent, and the uncounted weights include h_a. Every subsequent reset of y has absent-balance at most K-C-h_y=K_y-M_y because all other missing retained weights are nonnegative. The lower guards are automatic. This finishes the atoms in this case.
3. Otherwise positives are exhausted. Process the remaining negative atoms by a spanning forest rooted at already processed negative atoms and at anchors. When a vertex has an incident exception whose other negative endpoint (if any) is processed, retain that single exception upon adding the vertex; reset the other incident exceptions. Otherwise start a new unrooted component, with all incident exceptions reset. A retained exception lies above only processed atoms: all nonnegative atoms have been processed, and both negative endpoints of an edge are processed. Consequently a later atom never has a retained incident bit. There is at most one unrooted start per original unanchored component: every remaining connected piece of a component already meeting a processed vertex or an anchor has an edge to such a vertex or an anchor, and each new root makes that original component eligible for forest traversal. Each retained edge offsets the -1 atom weight; each unrooted start costs one unit. The balance is nonincreasing, at least -D, and if positive is still bounded by the most recently added positive weight. The first bound and M_a>=D give the addition guards; the third bound gives the resets.
4. After every atom is present, fill all missing exceptional bits in any order. The balance increases by one each time from >=-D, so lower guards hold. Before adding y the total identity implies W<=K-C-1=K_y-M_y because its own weight is 1 and all other missing weights are positive. Thus the upper guard holds too. Apply Theorem 1 to complete the literal word.

The same numerical argument under W -> -W, (alpha,beta,K,C) -> (beta,alpha,C,K) gives the sign-reversed theorem: if every exceptional weight is -1, all atom weights <=1, every exception lies above at most two positive unit atoms, and K_x>=D for the corresponding positive graph and Y, then a monotone atom winner exists. This is a symmetry of the weighted proof, not an assertion that the order-dual lattice has the same forbidden row.

## 5. Three-dimensional simplicial corollary

Let X be a disjoint union of finite pure closed normal three-dimensional simplicial pseudomanifold components and arbitrary finite graph components (isolated vertices allowed). Here the three-dimensional components have every triangle in exactly two tetrahedra, every edge link a nonempty union of cycles, and every vertex link a connected closed triangulated surface. Suppose chi(X)=1. Then its nonempty face lattice augmented by an artificial bottom and artificial top satisfies literal left-linear NCI.

All proper nonempty faces are allowed by their Boolean lower intervals, and the artificial top is the unique forbidden row because chi(X)=1. Coatoms are maximal faces; E consists of triangles of the pure components and nonisolated vertices of graph components. The core consists of the edges and vertices of the three-dimensional components. The upper weight of a face s is 1-chi(link(s)); hence all core edge weights are +1 and vertex weights are >=-1 (a connected closed surface has Euler characteristic <=2). The negative graph is the induced adjacency graph of vertices with link Euler characteristic 2. In a connected component containing any nonnegative vertex, every negative connected component meets a nonnegative neighbor and therefore has an anchor. D is exactly the number of three-dimensional components with every vertex link Euler characteristic 2. Every such component has Euler characteristic zero: if it has n vertices, e edges, t triangles and f tetrahedra, t=2f, and summing vertex-link Euler characteristics gives 2n=2e-3t+4f=2e-2f, hence n-e+t-f=0. There must be some other component, since chi(X)=1. For a row x in an all-negative component there are at least D other components counting the other D-1 all-negative ones and this other one, each supplying a coatom not above x. For x in any other component the D all-negative components supply the coatoms. Thus M_x>=D for every negative atom and exceptional row. Theorem 3 applies.

In particular this proves the case of any finite disjoint union of closed triangulated 3-manifolds with one additional isolated vertex. It also treats singular normal pseudomanifolds after adjusting Euler characteristic by disjoint graph components, including suspensions of closed triangulated surfaces. This is an extension of the earlier all-dimension-at-most-two theorem, not a theorem for every three-dimensional simplicial complex.

## 6. Reproducible checks and frontier

Run from the sims directory:

    python3 nci_antichain_core_agent3.py

Checker blob 913fd3026a038ea9a6732cff47da3b080dec3ef0, importing the preceding pinned two-layer checker. Actual local output:

    random exact quotient 125 127866 8698 multi 15 atom backsteps 115 maxword 141 zero-atom 63 mono failures 0
    structured [(2, 763, 89, 3, 491, 7461, 352, 3), (3, 871, 101, 3, 497, 8321, 391, 15)]
    unit graph sphere-boundary 33 5 10 1 1 299
    unit graph two-boundaries 63 10 20 2 2 649
    unit graph sphere-suspension 47 6 14 1 1 509
    unit graph torus-suspension 303 18 80 0 0 6361
    PASS

The random diagnostic exhaustively compares each reachable projected subset with the old exact core BFS in 125 filtered random examples (15 have multiple exceptions), reconstructs literal wins where reachable, and deliberately tests reverse atom lifting. The 63 zero-atom cases use Corollary 2. The two structured rank-six examples neutralize all nonminimal weights except three edges or three triangles, respectively; zero atoms are processed and reset first, followed by reduced monotone BFS on remaining weights, and then full literal replay. Their row counts are 763 and 871, with 7461 and 8321 literal moves. The four pseudomanifold tests use the explicit forest algorithm, not BFS. These finite checks support but do not replace the preceding unbounded proofs.

Remaining: arbitrary incomparable nonunit weights with arbitrary nonzero atom weights, comparable exceptional rows, arbitrary three-dimensional complexes, and the original unrestricted problem. No minimum-order bound or verified original-problem count changes. The exact quotient removes neutral coordinates rather than asserting connectedness of arbitrary fixed-atom fibers; the latter need not follow from a scalar invariant alone.
