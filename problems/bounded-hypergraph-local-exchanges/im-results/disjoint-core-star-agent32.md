# Disjoint-core one-petal hypergraphs have one-swap-stable maximal matchings

Agent 32, 3 December 2026. Author analytic partial theorem for Hollom–Shaw [arXiv:2511.13709v1](https://arxiv.org/abs/2511.13709), Question 4.1 (interpreted nontrivially with inclusion-maximal matching, as the literal question permits the empty matching). The general bounded-rank question remains open. Independent review and scoped external priority pending.

## 1. Statement

Let H have a family of pairwise disjoint nonempty finite vertex blocks B_i (cores), indexed by a countable set I. Every edge is either B_i or B_i union {p} for some i and some vertex p outside B_i. All such representations allowed by H are considered; uniqueness is not required. The core blocks need not exhaust V; vertices outside their union are called external. Assume for each i either B_i is an edge, or there are infinitely many distinct p with B_i union {p} an edge.

**Theorem A.** There is an inclusion-maximal matching M admitting no exchange of one selected edge for two disjoint new edges. In fact every core meets M. No local finiteness of the interaction graph is required.

The same result holds for an infinite index set of any cardinality kappa if each non-edge core has at least kappa distinct petals, by transfinite enumeration.

**Theorem B.** This subclass already contains countable 3-uniform hypergraphs without a matching strongly maximal against finite exchanges. Thus Theorem A is strictly a local theorem, not a consequence of general strong-optimum criteria. More generally a construction translates strong edge-cover obstructions of bounded rank into this one-petal class.

## 2. Greedy star construction

Call a core processed once it has been assigned to a group. A group is one of:
- a singleton source B_i with selected edge B_i, or B_i plus a previously unused external petal;
- a star of k>=1 distinct source cores B_i, directed into one other target core B_t, with one selected edge B_i plus p_i for each source and pairwise distinct p_i in B_t.

A star covers all vertices of its sources and hits its target. Its size means number of sources, not number of cores. Groups use disjoint sets of cores and disjoint external petals. Process the countable enumeration in order, always taking its first unprocessed core C as pivot.

1. If C itself is an edge, or C has an available external petal, make a singleton source, choosing one such edge.
2. Otherwise, among all stars with at least two sources, using only unprocessed cores and containing C as either a source or target, choose a star of maximum possible size if one exists.
3. Otherwise choose a pair (one-source star) rooted at C with its petal in another unprocessed core.

For bounded rank the maximum in step 2 exists automatically. Even without uniform rank, the proof below can choose a star maximal against adding another source at its same target, if no global maximum exists: its target is finite. We retain the bounded-rank or maximum-attainment hypothesis for the stated transfinite variant. In the countable case with unbounded core sizes, this maximal-at-fixed-target choice also suffices.

Step 3 always succeeds when reached: C is not an edge, and has infinitely many petals. At a finite stage only finitely many vertices belong to processed cores or are used external petals. Some petal avoids those vertices; step 1 would have used it if external, so it belongs to another unprocessed core. In the transfinite variant with kappa petals, before stage alpha<kappa fewer than kappa vertices have been processed or used (each group finite), giving the same argument. Every core is eventually processed by the first-unprocessed-pivot rule. The chosen edges form a matching by construction. Since every edge contains an entire core and every core is hit, the matching is maximal.

## 3. Exclusion of one-for-two improvements

Suppose removing h in M permitted two disjoint new edges f,g. Choose a rooted representation of each new edge. Their root cores must be distinct and entirely disjoint from M minus h. If h is a singleton source edge, exactly one core becomes free: its root. If h is in a star of at least two sources, again only its root becomes free, since the star target remains hit by another source. Neither permits two new disjoint rooted edges.

Thus h belongs to a one-source star, rooted at C with target D. Exactly the two cores C,D become free. Relabel f,g so their roots are C,D respectively. At the construction stage of this pair C was the pivot. Edge f cannot be the core C itself (step 1 would have used it). Write f=C plus q. The new petal q cannot be in D, since g contains D. If q is external it is unused by M minus h, hence was available when C was processed, contradicting step 1.

Otherwise q belongs to some core T distinct from C,D. It is not used by M: f avoids M minus h and h contains only C and one vertex of D. Since T is processed and q is uncovered, T cannot be a singleton or star source (all their vertices are covered). It is therefore the target of another star, with distinct source cores U_1,...,U_k and chosen petals p_1,...,p_k in T, none equal to q.

If T's star was chosen before C's pair, C was then unprocessed. Appending C with its edge f gives a larger star at exactly the same target, containing that earlier pivot. For k=1 this contradicts the absence of a two-source star when the earlier pair was chosen. For k>=2 it contradicts maximality of the earlier chosen star (even the weaker maximal-at-fixed-target rule suffices).

If T's star was chosen after C's pair, then at the stage of C all its cores were still unprocessed. The two-source star with sources C and U_1, target T, petals q and p_1, was available and contained the pivot C. This contradicts step 3.

All cases are excluded. This proves Theorem A for arbitrary finite core sizes as well (choose any available multi-source star, then extend it maximally at its target before fixing it). In particular the bounded-rank setting needs no additional assumptions beyond abundance and disjoint cores.

## 4. Strong-optimum obstruction inside this class

Let F=(W,E) be a countable hypergraph without isolated vertices and with finite edge size at most r, r>=3. For each v in W make a disjoint source core S_v of size r-1. For each base edge e and integer n>=1 make a target core T_(e,n) of size r, containing one labeled port p_(e,n,v) for each v in e and enough dummy vertices to reach size r. All cores are disjoint.

The edges of H are precisely:
- the target cores T_(e,n) themselves;
- S_v union {p_(e,n,v)} for v in e.

This is r-uniform, every target is an edge, and every source has infinitely many possible petals by the copies. Thus Theorem A applies. We show that if F has no strongly minimal edge cover against finite changes, then H has no strongly maximal matching against finite changes.

First suppose M is a candidate strong matching. Maximality implies each target core edge is selected exactly when no chosen source edge points to one of its ports. Each source v either has one chosen rooted edge or none. Call a target active when it receives at least one source. Form a partition P of W: for each active target take the nonempty set of v assigned to it, and for each unmatched source v take singleton {v}. Every block is contained in some base edge of F. Conversely any such partition is represented by a matching with canonical target-root statuses: use distinct target copies for nonsingleton blocks, optionally for singleton blocks, and leave the remaining singleton sources unmatched. Select every inactive target core itself.

For two such canonical matchings differing on finitely many source assignments and target statuses, signed cardinality gain is exactly minus the signed change in the number of partition blocks. Indeed the matching counts one edge per matched source plus one edge per inactive target; the partition counts one block per unmatched source plus one per active target. These identities are used only for signed finite differences, not subtraction of infinite cardinals.

Here is the finite-improvement transfer for P. Choose for each block P_i one containing base edge e_i. If two chosen containing edges coincide, merge those two blocks within that edge: this is an improving finite partition change. Otherwise their chosen containing edges are a cover of F, with one edge per block. By hypothesis this cover has a finite improvement, deleting a finite family D of its edges and adding a strictly smaller family A. Let U be the union of blocks corresponding to D. Every v in U is covered by an edge of the improved cover. Assign each v to one such edge. If it is a retained cover edge, enlarge that edge's retained partition block by the assigned vertices; otherwise use the assigned vertices as a new block (discard empty new blocks). All new/enlarged blocks are contained in base edges and partition W. Only finitely many blocks changed, and the block count decreases by at least |D|-|A|>0.

Implement this improving partition change in H while preserving unchanged blocks' assignments. For each changed nonsingleton block pick a fresh target copy of an edge containing it; for each changed singleton leave its source unmatched. Fresh inactive copies always exist: for fixed e only at most |e| of its copies can have incoming chosen sources, so infinitely many copies are inactive. Change finitely many source assignments, and restore canonical target-root statuses. This is a genuine matching with positive signed cardinality gain, contradiction.

In particular take F to be the countable rank-three no-strong-edge-cover example of Hollom–Shaw (Theorem 1.3, proof by finite improvements). H is 3-uniform and satisfies all hypotheses of Theorem A, but has no strongly maximal matching. This proves Theorem B. It also shows why the new class is not contained in any of the earlier sufficient classes for full strong matchings, regardless of how its interfaces are chosen.

For completeness the construction has an exact partition characterization: H has a finite-change strong matching iff F admits a partition into subsets of its edges with no finite partition change decreasing the number of blocks. The forward implication follows by the same transfer from any improving partition. Conversely represent such a partition by a canonical matching. If a finite improving matching modification existed, restore target-root statuses (inserting any missing inactive target core; only finitely many corrections needed). The induced partition change is finite and improves block count, contradiction. This also proves maximality automatically.

## 5. Diagnostics and scope

[Finite checker](../sims/disjoint_core_star_agent32.py) implements the greedy algorithm for finite core systems, where abundance need not hold. It deliberately discards runs in which petals run out; every completed run has the local-optimality guarantee by the same proof. On 12,000 seeded finite instances with 2--9 cores of sizes 1--4, 5,793 complete runs passed exact maximality and every eligible candidate-pair comparison (6,602 pairs); 1,913 pair groups, 1,856 two-source, 1,388 three-source, and 1,406 four-source stars occurred. These are diagnostics, not the proof of the infinite theorem.

This is not a solution to Q4.1 for general rank-three hypergraphs: overlapping cores and edges with multiple petals remain unhandled, as do uncountably many cores with only countably many petals each. Q4.2 is not resolved. The original source states Q4.1 without explicit maximality, literally allowing the empty matching; the substantive theorem above addresses the intended maximal-matching version, not that wording loophole. Existing [path-gadget](path-gadget-local-stability-agent9.md) result already gives arbitrary finite-depth separation for different constructions and is not duplicated. Source §4 and 2026 publication verified, scoped searches found no direct disjoint-core result; priority and independent review remain pending. No original count increment.
