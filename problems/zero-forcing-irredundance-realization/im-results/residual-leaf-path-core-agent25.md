# Residual-leaf maximal pairs: bounded path core and exact gap exclusion

Agent25, 2026-12-02. Partial theorem for Curtis–Hogben–Roux, [arXiv:2403.03921v3, Question 9.5](https://arxiv.org/html/2403.03921v3#S9). Builds on the alternating-hub realization, Agent5's leafless and tree exclusions. No new original problem count. Independent review and priority pending.

**Theorem.** Let G be a connected well-forced simple graph with a maximal ordinary zero-forcing irredundant (ZIr) pair S={a,b}. Write C=cl(S), B=V(G) minus C. If B is nonempty and every member of B is a leaf of G, then ZIR(G)<=Z(G)+1. Thus an exceptional realization (2,b,b,d) with b>=3 and d>=b+2 must have a nonleaf outside the closure of **every** maximal ZIr pair (and, by the earlier results, both a cycle and a leaf). The analytic reduction below gives a complete finite certificate of at most 12 vertices and just 445 labelled skeletons; it does not depend on sampling.

## 1. Path after deleting a boundary vertex

Use the elementary closure test: R is ZIr iff r is not in cl(R minus {r}) for each r in R. A forcing chronology from the two seeds uses two vertex-disjoint induced forcing chains. Only their two terminals can have neighbors outside C: every vertex that forces has all neighbors blue immediately after its force. Each terminal with a B-neighbor has at least two such neighbors since C is closed. Let D be the nonempty set of these terminals, of size at most two.

Fix d in D and a leaf x in B adjacent to d. Since x is not in cl(S), maximality implies that for one orientation (s,t) of (a,b), t lies in cl({s,x}). Starting with x, force d if not already blue. In the rest of the chronology neither d nor any other member of D can force into C: d has at least one other white private B-leaf, and all other members of D have at least two. The only possible change to these leaves is the terminal itself forcing its last white leaf, after which that terminal has no white neighbor and is spent. The initial leaf x is also spent. Thus any new C vertices other than d arise by successive forces along a single chain from s. This remains true if some forces from s preceded x->d: by monotonicity we may do x->d first.

If t=d, the original chronology from {s,d} has just one nontrivial chain, since d has white B-neighbors throughout; C minus d is exactly its induced path. If t!=d, then s!=d, since observing d via x when d=s could not help force any vertex of C. Stop the new chain when it reaches t; it is an induced path P from s to t in C minus d. Every vertex of P other than t has no neighbor in C outside P union {d}: at the moment it forces, only previously reached chain vertices and d can already be blue, and the sole white neighbor is its successor.

Return now to the original chronology from {s,t}. Any vertex in W=C minus (P union {d}) must first be entered from t, because P minus t has no W-neighbor and d cannot force. All W then forms one chain from t, since t can force at most once and no second entrance or other starting seed exists in W. This chain is induced, including t, and has no edge to P minus t. Hence C minus d is exactly the induced concatenated path. This proves the claimed structural lemma for **every** d in D.

## 2. A double-leaf reduction valid for arbitrary graphs

Let v have a designated set L of t>=2 private leaf neighbors. Other leaves, if any, may remain in H=G minus ({v} union L). Put N=N_G(v) intersect V(H). Let cl_H be ordinary closure in H. Define boosted closure beta(X) in H by starting from X and allowing ordinary H forces plus at most one extra force by an external already-blue row v with neighbors N, whenever exactly one member of N is white. Equivalently beta(X) is the closure in G restricted to H when all L are seeded and v is first observed by a leaf. Ordinary H forcing applies because v is blue. With t-1 of L seeded, v is also blue but has a white leaf; the closure on H is exactly cl_H(X), since v cannot force into H and its last-leaf force cannot help any H vertex.

Every forcing set contains at least t-1 leaves of L. A minimal forcing set cannot contain v, because a selected leaf already observes v. For t-1 leaves, minimality is exactly minimality of X as an H forcing set: removing one more leaf leaves two unseeded private leaves which can never both be forced. For t leaves, minimality is exactly beta(X)=V(H), beta(X minus {x})!=V(H) for all x in X, and cl_H(X)!=V(H) (test removal of a leaf). These conditions do not depend on t. Denote the latter family by F. If beta(X)=V(H), either X already forces H, or adding the single extra target of v as an H seed makes X a forcing set of H. Thus |X|>=Z(H)-1. In particular
    Z(G)=t-1+Z(H),
and
    upper Z(G)=max(t-1+upper Z(H), t+max_{X in F}|X|),
where an empty maximum is -infinity. It follows directly that well-forcedness is invariant in t>=2 and implies well-forcedness of H. No tree-only star-removal premise is being used.

For upper irredundance, split a ZIr set into three profiles:
* No L seed: closure cannot force a member of L (two or more remain white); the maximal cardinality A of such a set, possibly containing v, is independent of t>=2.
* One to t-1 L seeds: v is observed and hence cannot be a seed of a ZIr set. Testing any H seed is precisely testing ordinary H irredundance, since v cannot force into H. Testing any leaf is automatic because after deleting it at least two private leaves are white. The largest cardinality in this profile is t-1+ZIR(H).
* All t L seeds: H seeds X must be independent for beta, meaning x not in beta(X minus {x}) for every x in X. Each leaf is irredundant iff N is not a subset of cl_H(X), since deletion of it leaves exactly one white L-leaf and v can force it iff all its H-neighbors are blue. Let M be the maximum cardinality of such X (or -infinity). This condition is independent of t.

Consequently
    ZIR(G)=max(A, t-1+ZIR(H), t+M).
The gap ZIR(G)-Z(G) is nonincreasing in t>=2. Shrinking a designated private-leaf family to exactly two therefore preserves well-forcedness and cannot decrease the gap. This proof includes H empty and disconnected, with Z(empty)=ZIR(empty)=0.

## 3. Bounded core and designated-leaf compression

For d in D, delete d and its designated B-leaves. By Section 2, the remaining induced graph is well-forced. By Section 1 it consists of a path on |C|-1 vertices, plus (if D has size two) the B-leaves of the other terminal e on that path.

A path on >=4 vertices is not well-forced: an endpoint is a one-element forcing set, while two adjacent internal vertices form a minimal forcing set of size two. Conversely shorter paths are well-forced; components are independent for minimal forcing. Thus if D={d}, |C|<=4. If D={d,e}, apply Section 2 again at e and its B-leaves. The resulting components are the two path segments left after deleting e, each with at most three vertices. Hence |C|<=8 and e is at position at most three from either end of C minus d.

Now shrink each designated B-leaf family to two. The maximal pair S and its exact closure C persist. Indeed, no B-leaf is observed from S, since each terminal sees at least two white leaves. For an extension S+x by x in C, its core closure behaviour is unchanged because all designated leaf families remain unseeded. For x in B, the one seeded leaf observes its terminal, which retains at least one other white leaf and cannot force into C; the core closure in all seed-redundancy tests is independent of the family size >=2. If x itself is the tested target it remains outside cl(S). Thus all the same one-vertex extension obstructions hold; heredity proves maximality. Pair irredundance is unchanged as well.

The compressed graph remains connected and well-forced and has gap at least the original gap. Its Z may drop below three, so the exact checker deliberately does **not** filter on Z>=3 or on lower zir=2. It retains all well-forced skeletons with a maximal pair whose closure is the designated core.

## 4. Exhaustive certificate

Write p=|C|-1. On vertices 0,...,p-1 put an induced path; add d=p adjacent to an arbitrary nonempty subset of these path vertices (nonempty by connectedness of G). Give d two designated private leaves. In the two-terminal case add e's two designated private leaves at any path vertex e with e<=3 and p-1-e<=3. In the one-terminal case p=1,2,3; in the two-terminal case p=1,...,7. No other vertices or edges are possible after compression. Enumerating all nonempty adjacency masks and all permitted e (including reflected duplicates) is exhaustive without isomorphism assumptions.

The standalone [C++17 checker](../sims/residual_leaves_agent25.cpp) computes ordinary closure for every subset by the literal unique-white-neighbor rule. It computes all ZIr sets using the exact seed-deletion test, identifies maximal sets by testing every one-vertex extension, and obtains Z and upper Z from exactly the forcing ZIr sets (equivalent to minimal forcing sets by monotonicity). A graph is eligible iff well-forced and it has a maximal pair S contained in C with cl(S)=C. It records the entire four-parameter tuple. No heuristic or external solver enters the proof.

Replay:
```sh
g++ -std=c++17 -O3 residual_leaves_agent25.cpp -o check
./check
```

Local exact output:
```
total=445 wf=311 eligible=25 gap1=2 gap2=0 other_wf_pair=286
core 2 2
core 3 9
core 4 28
core 5 60
core 6 93
core 7 126
core 8 127
tuple 2,2,2,2 7
tuple 2,2,2,3 2
tuple 2,3,3,3 16
```

The two gap-one skeletons have one terminal, p=3, and d adjacent to both path endpoints (mask 5), or to all three path vertices (mask 7). The proof only needs gap2=0; the two-terminal compressed graphs with a maximal pair have gap zero. The universal nonincrease under expansion proves the theorem.

## 5. Remaining obstruction

The residual-degree lemma and the module cap from earlier work still apply. The unresolved case has at least one nonleaf in B for every maximal pair. In particular a boundary leaf with at least three B-neighbors gives the path-core argument whenever no additional residual seed can be activated by its observation; the difficult situation is propagation through a residual edge or an exceptional degree-two boundary row. Do not infer the full theorem from the leaf-only certificate. No independent review, formal kernel proof, or external priority determination is claimed.
