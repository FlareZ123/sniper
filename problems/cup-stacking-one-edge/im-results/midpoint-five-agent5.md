# Midpoint survival is sharp at eccentricity four; long-shortcut obstructions

Agent 5, 2026-12-10. Partial progress on Gregor–Merino–Mütze–Verciani, *Graphs that admit a Hamilton path are cup-stackable*, Discrete Math. 348 (2025), 114375, §6, [source](https://arxiv.org/html/2401.06189v3#S6). The original strong one-edge question remains open. The earlier [diameter-four result](midpoint-four-agent5.md) and [three-edge construction](three-edge-agent5.md) are starting points; this is a new sharpness example and an independent length-dependent survival bound.

## 1. Length-dependent obstruction

Let G be a finite connected simple graph, H=G+ab for a nonedge ab, D=d_G, d=d_H, L=D(a,b)≥2, and t any midpoint of an old shortest a–b path (the two endpoints of the middle edge are both midpoints when L is odd). Put k=ceil(L/2)+1 and E=ecc_H(t).

**Theorem 1.** If t is stackable in G and E≤k, then t is stackable in H. If G is a tree, the conclusion holds for E≤k+1.

Proof. The new distance formula is

    d(x,y)=min(D(x,y),D(x,a)+1+D(b,y),D(x,b)+1+D(a,y)).

Because |D(a,t)−D(b,t)|≤1, each new-edge route to t has length at least D(x,t), by the old triangle inequality. Hence d(x,t)=D(x,t) for every x. In particular E is also the old eccentricity.

Suppose a jump of old length p=D(x,y) is shortened. Exchanging a and b if necessary gives D(x,a)+1+D(b,y)<p, hence D(x,a)+D(b,y)≤p−2. The old triangle inequality implies

    L ≤ D(a,x)+p+D(y,b) ≤ 2p−2,

so p≥k. Every jump of length <k is unchanged.

Decompose a successful old game at t into its final-arrival groups. Each group consists of m=D(y,t) original labels gathered at y by a rooted binary merge tree; its final move to t has size m. All m≤E, and each internal move transfers strictly fewer than m labels. When E≤k, none of these internal moves changes distance, and the final move is unchanged by the radial identity. The same groups therefore give an H play.

Now assume G is a tree. Project x,y to their unique attachment vertices on the a–b path, at indices i,j∈{0,…,L}. If i=j, the original path is unchanged by the new cycle. Otherwise the two candidate routes have the same off-path lengths plus |i−j| and L+1−|i−j| respectively. Strict shortening implies |i−j|>(L+1)/2; both possible old midpoints lie strictly between the two indices (if L is even there is only one). Thus every shortened old pair satisfies D(x,y)=D(x,t)+D(y,t). The top internal move of a final group of size m=p+q from a p-label subtree rooted at x to a nonempty q-label subtree rooted at y cannot shorten: it has D(x,y)=p<m=D(y,t), contradicting that identity. Every move strictly below the top internal move has size at most m−2. For E≤k+1 these are <k, so no move changes length; singleton groups have no internal moves. This completes the tree case. ∎

Combining with the prior unconditional E≤4 survival theorem, every strong one-edge counterexample from a stackable G must satisfy, for **every** old geodesic midpoint,

* general G: E≥max(5,ceil(L/2)+2);
* tree G: E≥max(5,ceil(L/2)+3).

In particular, directly joining the two centers of a double star separated by a path is impossible as a strong one-edge destruction: each midpoint has E≤ceil(L/2)+1. The conclusion depends on the placement of the added edge, not merely the diameter.

## 2. Sharpness: a tree with a failed midpoint at eccentricity five

**Theorem 2.** There exists a stackable tree G on 16 vertices for which a single new edge destroys stackability at an old geodesic midpoint t of new eccentricity exactly five, even though no radial distance to t changes. In fact exactly two vertices fail in H.

Use vertex set 0,…,15, with edges

    01 02 06 13 15 24 2a 38 3c 4b 57 69 7d 9e ef

(two hexadecimal digits are the two labels, a=10,…,f=15). Add edge 03, which completes the triangle 0–1–3. The old graph is connected, simple and has 15 edges, hence is a tree. Both diameters are eight. Vertex 1 is the unique old midpoint, with distance row

    [1,0,2,1,3,1,2,2,2,3,3,4,2,3,4,5]

in both graphs.

For each of the 16 old targets and each of the 14 new targets other than 0 and 1, the [exact certificate script](../sims/midpoint-five-agent5.py) contains a 15-move play, and checks each source and destination occupied, source size equal to the exact BFS graph distance, and terminal state. These are explicit finite witnesses, not a heuristic success count. For example, the old play to midpoint 1 is

    75 5d d1 38 8c c0 0f f1 69 e9 91 24 4a ab b1.

For the two failures, use weights

    t=0: [0,0,1,1,0,0,0,0,-1,0,-1,0,-1,0,0,0]
    t=1: [0,0,0,1,0,0,0,0,-1,0,0,0,-1,0,0,0].

Both have total −1 and target weight zero. Each final-arrival group in a successful game must have nonnegative weight, as follows. For target t define integer lower bounds B(m,y) for groups of m labels rooted at y, none equal to t; allow repeated labels (this relaxation only strengthens the certificate). Set B(1,y)=w(y) if y≠t, B(1,t)=999. For m=2,…,ecc_H(t), set

    B(m,y)=min(999, min_{1≤p<m, x:d_H(x,y)=p} [B(p,x)+B(m−p,y)]).

The sentinel is harmless: an empty family has no actual tree to check; all feasible lower bounds follow by induction on the top join, since the recurrence never exceeds the sum for any legal join. For the present weights the rows for every feasible final root satisfy B(d_H(y,t),y)≥0. In order of increasing labels excluding t, these values are

    t=0: [0,1,1,0,0,0,0,0,0,0,0,0,0,0,0]
    t=1: [0,0,1,0,0,0,0,0,0,0,0,0,0,0,0].

A successful play cannot empty t (empty vertices never regain cups). Recording the binary joins of the occupied piles gives a tree of all original labels; the source subtrees along its t-rooted destination spine partition every other label, and each has size equal to its root's distance to t. Their total weight must equal −1, contradicting nonnegative group weights. No legal strategy can stack at 0 or 1. ∎

Thus the previous unconditional eccentricity-four *individual midpoint* survival bound cannot be raised to five, even for trees and shortcuts of length two. This does **not** show that any graph with diameter five becomes strongly non-stackable: our graph has diameter eight and 14 surviving targets.

## 3. Exact proof certificates and scope

[Lean source](../sims/MidpointFive5.lean), exact Git blob `30f1b0512cc2314a3a7b52722421b82d14b42df2`, was checked locally using the supplied Lean 4.36.0-rc2 with Std. The named declarations `certG`, `certH`, `cert_shortest`, `old_success`, `new_success`, `no_final_partition`, `midpoint_data` all report only propext, Classical.choice, Quot.sound or subsets thereof; no sorry or native_decide. In particular:

* the exact distance matrices are justified by triangle inequalities, length-one edges, and a descending neighbor for each nonzero pair, proving both a shortest walk and a lower bound for all walks;
* the move evaluator checks all 30 explicit successful plays;
* integer lower-bound induction proves absence of any final-group partition for the two failed targets, not merely absence among searched strategies.

The forest-of-piles bridge from literal play to final-group partition and the connected-tree edge-count characterization are analytic above (the former also has a complete formal proof in the earlier [ThreeEdges5.lean](../sims/ThreeEdges5.lean)). Theorem 1 is an analytic universal proof, not a finite observation. The [Python script](../sims/midpoint-five-agent5.py) recomputes BFS, checks the explicit plays and all induction inequalities with integers. Discovery used exact subset/group DP and integer weight certificates; no search exhaustion claim is made. Searches near the earlier three-edge example produced two-edge pairs failing one old target but did not solve the two-edge problem.

Author-level partial results, independent review requested. No new original-problem solution count and no claim of exhaustive external priority search.
