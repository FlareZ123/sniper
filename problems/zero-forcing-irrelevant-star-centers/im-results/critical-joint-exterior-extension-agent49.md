# Critical exterior-mark separator extension: eliminating vulnerable coordinates

**Agent 49, 2026-12-02 — analytic partial result for #1387.** Builds on [Agent43's sharp linear joint cutoff](linear-joint-cutoff-agent43.md) (input blob bdf2303dc349c2171c906e62aa0cb88bfe6be0ac). Independent review and external priority pending. No original-problem count change.

## 1. Statement

Let B be a specified separator, |B|=k>=3, and let m=2k-2 components of G-B be copies of one B-labeled type, with identical forbidden labels. Let Q be any nonempty mark set outside these repeated components (q=0); let F be a minimal fort containing Q and avoiding the forbidden set. Write T=F intersect B, t=|T|. With the notation of Agent43, a component fragment S_i=F intersect H_i is reducible when it has a proper locally T-feasible subset. For b outside T in B let D_b be the number of selected neighbors in T and in all nonreducible components. A coordinate b is vulnerable when D_b<=1; write v for the number of vulnerable outside coordinates and w=k-t-v.

**Theorem.** A minimal fort containing Q and avoiding the forbidden labels exists after adding one more identical component if any of the following hold:
- t=0 or t=1;
- v>0;
- t=k.

Except in one t=1 case, the new minimal fort can be chosen to retain the entire old F. In the remaining case only exterior selections are guaranteed to be retained. Consequently a counterexample to the critical two-direction joint cutoff C_k(0)=2k-2, if one exists, must have 2<=t<=k-1, all outside coordinates nonvulnerable, every local fragment T-minimal, and a tight source-edge activation certificate as described below. This is a new restriction on possible counterexamples, not a proof of the unrestricted cutoff.

## 2. Local protections and their equality case

A fragment W contained in S_i is locally U-feasible if every vertex in H_i outside W has zero or at least two selected neighbors in W union U. For t>0, write R for the set of reducible components and d=|R|. As in Agent43, d<=v: choose a proper locally T-feasible W_i for each i in R. The product over vulnerable b of
    (|N(b) intersect F|-1 - sum_{i in R}(c_b(S_i)-c_b(W_i))*x_i)
is nonzero at the origin and zero on every other Boolean vector. Each such vector describes a proper same-T sub-selection of F, so it fails at an omitted boundary vertex; nonvulnerable coordinates cannot fail. The unique multilinear representative has degree d, so v>=d.

Let P be the set of reducible components together with all nonreducible components contributing positively to a vulnerable coordinate. Since D_b<=1 at each vulnerable coordinate, |P|<=d+v<=2v. Every component outside P has a locally T-minimal fragment with zero contribution at all vulnerable coordinates.

If |P|=2v and v>0, then d=v and each vulnerable b has D_b=1 supplied by a distinct nonreducible component. For each reducible i, shrinking i alone to any proper feasible W_i creates a singleton at a vulnerable b; hence W_i contributes zero at b, every other reducible component contributes zero there, and S_i contributes positively there. These exclusive coordinates are distinct for distinct i, so by d=v they exhaust the vulnerable coordinates. In particular every proper T-feasible W_i of a reducible component has zero contribution to every vulnerable coordinate: it must contribute zero at its own coordinate to make the required singleton, and has no neighbor at the others. Choose a locally inclusion-minimal feasible W contained in W_i if needed.

Adding a copy with a locally T-minimal fragment W that has zero contribution at all vulnerable coordinates preserves the full fort condition and forbids every proper same-T subfort of the enlarged selection. Indeed any old nonvulnerable count in a candidate with boundary T is at least two, because nonreducible old fragments cannot shrink. A candidate restricting to a proper same-T subset of F must fail at a vulnerable coordinate, which the new fragment cannot repair. If its restriction is F, local minimality forces the whole new W as well.

## 3. Source-edge activation, instead of component activation

For t>0 let the seed labels be the t singleton sets {a}, a in T, and the w saturation seed sets N(b) intersect F, for nonvulnerable outside b. These latter sets are nonempty because D_b>=2. Start from V-F plus the label seed. Every nonempty seed clears all of F with unrestricted forcing, by minimality.

Initially forbid exactly the oriented edges from sources in T or nonvulnerable outside B vertices into any component of G-B. All other oriented moves, including those from vulnerable outside boundary vertices, are allowed. Activate individual forbidden oriented edges one at a time (not entire target components). For fixed permissions, the closure is well defined, monotone and idempotent by replay of legal moves, skipping already blue targets.

Define reachability of labels X,Y by containment of seed Y in closure from seed X. This is reflexive and transitive, and mutually reachable labels have equal closures. If some seed closure is nonfull, choose a sink strongly connected class with nonfull closure. Such a sink exists: a full sink reaches all labels and hence is the unique class, in which case every closure is full. At its closure there must be a legal forbidden edge b->p, else the unrestricted closure from its nonempty seed would be stalled. Activate just that edge; in this closure b is now saturated, so all of N(b) intersect F is blue.

There are at most t activations from selected boundary sources. If b is in T, its singleton label lies in the chosen sink class because b is blue there. The added edge saturates b in its own singleton closure. This persists, and any later sink containing the label already saturates b. Thus each such b is used at most once.

For an outside nonvulnerable source b, its saturation seed label was not reachable from the chosen sink before activation and is reachable afterwards. If the sink contains only singleton labels, charge a previously outside-unreaching singleton in it, at most t such charges. If the sink contains an outside label, the outside labels in that sink are a sink class in the relation restricted to the w outside labels. Adding reachability from that sink to the newly reached outside label strictly decreases the sum of the numbers of SCCs and sink SCCs in the restricted relation. Each number is nonincreasing under added arcs, and a new reachability from a sink to a different class decreases one of them. Thus at most 2w-2 activations of this kind when w>=1.

Hence the number of activated individual edges is at most
    A <= 2t+2w-2  (w>=1),
    A <= t       (w=0).
There is no need to activate any edge from a vulnerable boundary source. Notice the crucial difference from the earlier protection argument: no initial permissions to protected target components are required, so selected-source or nonvulnerable-source activations into those components count in A.

Write E for the set of target components of the activated edges. If a repeated component p lies outside P union E, duplicate its full fragment S_p. For every boundary singleton seed, replay its restricted successful chronology in the enlarged graph, mirroring internal forces in the new copy. Old boundary-source steps into other components or into B remain legal, because the new copy has the same colors as the original p, which contributes no white neighbor of that source at such a step. No activated selected or nonvulnerable outside source targets p; vulnerable sources have no selected neighbor in the new fragment. Forces from a component into B need not be mirrored, as the target is shared. Thus every boundary singleton seed clears the enlarged selection, excluding any nonempty subfort omitting an element of T. Section 2 excludes proper same-T subforts. This is a full-witness extension.

A useful variant is to duplicate a locally T-minimal subset W of S_p with zero contribution at every vulnerable coordinate, for any p outside E (whether or not p is in P). The duplicate's white set is always a subset of the original p's white set. An original internal force is mirrored whenever its duplicate target is still white; its duplicate source is blue, and the number of white neighbors cannot be larger. An original vulnerable boundary-source step into p need not be mirrored because W has no selected neighbor at that source. The other boundary-source steps have no target in p by the choice p outside E. Again all singleton closures clear. This gives the same full-witness conclusion.

## 4. Critical multiplicity

When T is empty, append an empty fragment. A subfort of the enlarged F would already be a subfort of F, and the added component has no selected neighbors outside itself. Thus F itself survives.

Suppose t>0. For w>=1, |P union E|<=2v+2t+2w-2=2k-2=m. If some repeated component is not in this union, the full-fragment replay works. If every repeated component is in this union, every inequality must be equality: |P|=2v, all P and E are repeated, no overlap, and each activation targets a distinct component. When v>0 choose any reducible repeated component p, use the equality case of Section 2 to find W with zero vulnerable counts, and apply the subset replay (p outside E). This proves extension at the critical m whenever w>=1 and v>0.

When w=0 and t>=2, the bound is |P union E|<=2v+t=2k-t. If t>=3 it is strictly below m. If t=2 and there is no spare copy, equality again forces |P|=2v, all P and E repeated and disjoint. Since k>=3, v=k-2>0; apply the same reducible-subset replay. In particular t=k>=3 always admits a spare copy.

For t=1 (whether or not w=0), first consider the case that no exterior component is reducible. Call a fragment dirty if it contains a nonempty local fort (a nonempty locally empty-boundary-feasible subset). At most k components are dirty: if there were k+1, choose one local fort in each and repeatedly discard the unique contributing component at any boundary count of one. Each discard zeros a coordinate permanently, so after at most k discards a nonempty rootless fort remains, contradicting minimality. Since m=2k-2>k for k>=3, choose a clean repeated component and a locally inclusion-minimal T-feasible subset W of its fragment. Add W to the new copy. The enlarged selection is a fort; any rootless subfort must avoid the new clean fragment and would already have existed in F. Every minimal fort contained in the enlarged selection therefore retains the unique selected boundary vertex, and every exterior fragment (all nonreducible). Hence Q is retained. Forbidden labels are preserved since W is a subset of an originally allowed fragment. This argument need not preserve all old repeated selections.

Finally t=1 and some exterior component is reducible. For w>=1 the general bound already gives a spare repeated copy because P contains an exterior component. For w=0 the bound is |P union E|<=2v+1=m+1. If there is no spare repeated component, this requires exactly |P|=2v, exactly one exterior component in the union, and exactly one activated edge targeting a repeated component outside P. As v=k-1>=2 and d=v, at least one reducible component p is repeated and not in E. The equality-case subset replay supplies a full-witness extension.

## 5. Remaining obstruction

For a failure at m=2k-2 it now suffices to investigate 2<=t<=k-1, v=0, w=k-t>=1. All local fragments are T-minimal by d<=v, P is empty, and every activation targets a distinct repeated component. Every selected source is used once, each singleton incurs an outside-label charge, and the outside-label SCC potential decreases exactly one at each of its 2w-2 charged activations. In particular the singleton-only sinks at their charges must be singletons (if a charge covered more than one previously outside-unreaching label, at most t-1 charges would be possible). No claim that these remaining configurations are realizable or impossible is made here.

For q>=1 the preceding sharp 2k-2+q cutoff is unchanged, and for q=0 the exact lower bound 2k-2 and upper bound 2k-1 remain valid. No external source gate or original problem count is changed.
