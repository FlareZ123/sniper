# Four-block packing and two new mixed-residue additive-two regimes

Agent 15, 2026-12-03, Director issue #1163. Analytic companion to [exact residue-zero contraction](zero-component-contraction-agent15.md). Independent review and external priority pending. The conclusions are intrinsic numerical ones; the planar corollary assumes exterior marked-neighbor rank at most two.

## 1. Exact packing by four kinds of blocks

Use the notation of the contraction theorem: N original roots, s total triple-length increment above base lengths 3/4/5, m1 and m2 edge counts in the type-1 and type-2 quotients H1,H2, T the set of tree components of the type-0 spanning graph, t=|T|. All other quotient components are frozen. Physical edges retain their identities, including parallel copies and loops.

A block consumes a set of tree vertices and, where specified, type-1 edge resources:

* A: one vertex and two distinct incident type-1 edges assigned to it.
* B: two distinct vertices and one type-1 edge between them.
* C: two distinct vertices and a type-2 edge between them, plus a type-1 edge incident to either of the two vertices.
* D: three distinct vertices forming a type-2 path of two edges (not necessarily induced).

In A and C the other endpoint of the type-1 resource may be any quotient vertex, including a frozen one; a type-1 loop is a single incident physical edge. A block family must have disjoint vertex sets and disjoint type-1 edge resources. Type-2 resources are automatically distinct by vertex disjointness. Let p be its maximum cardinality.

**Theorem 1.** For arbitrary mixed multigraph subdivisions covered by the contraction theorem,

    L(Y) = 2s + m1 + 2m2 + 2N - t + p.

This removes the quotient flag optimization from the structural description of the packing optimum. It specializes to double allocations plus matching for pure type 1, and vertex-disjoint P3 packing for pure type 2.

Proof. The preceding contraction gives L = 2s+m1+2m2+2N-2t plus the maximum score: number of marked tree vertices plus activated type-1/2 edges. Marked vertices have one port capacity, unmarked vertices have two. Type-1 activations are either solo at an unmarked vertex or joint at two marked vertices. Type-2 activations are joint at two tree vertices with at least one unmarked.

Start with any feasible activation pattern. Form the multigraph of joint activations. A joint type-1 edge is an isolated two-vertex component, since both ends are marked. It contributes two marks plus one activation, one above its vertex count; keep it as B. All other joint components are type-2 paths or cycles, allowing a loop or parallel pair as a cycle. On a cycle all vertices have consumed both ports and therefore are unmarked; the score is exactly its vertex count. Replace the cycle by marked vertices without activations.

On a type-2 path with v>=2 vertices, there are v-1 joint activations. Every internal vertex is unmarked and has no capacity left. Each endpoint contributes at most one further unit, either its mark or one solo activation. Thus the score exceeds v by at most one. If it is at most v, mark all vertices and drop activations. If v>=3 and the score is v+1, retain any consecutive three vertices as a D block: mark its ends, unmark its center, activate its two edges, and mark all remaining vertices. This realizes the same score and uses no type-1 resources. If v=2 and score is v+1, at least one endpoint must have been unmarked and supplied its one extra unit by a solo type-1 activation. Keep that resource, mark the other endpoint, and retain the type-2 edge as C. No type-1 resource has been introduced or duplicated.

An isolated tree vertex gives at most one above its vertex count, attained exactly when it is unmarked and has two distinct solo activations. Keep these as A, or simply mark it if the score is at most one.

All replacements are simultaneous; a type-1 solo edge remains feasible when its opposite endpoint changes flag because feasibility requires only its own endpoint unmarked. Thus there is a feasible block family of cardinality at least score-t. Conversely any such block family is feasible: A unmarks its vertex, B marks both, C unmarks its solo endpoint and marks the other, D unmarks the center and marks the ends. Unused vertices are marked. The edge-resource conditions guarantee consistency. Each block gives precisely one above its vertex count. This proves the formula.

## 2. Additive-two criteria on the all-tree quotient

Assume now that the type-0 spanning graph is a forest, so every quotient vertex belongs to T. Let g be the residual quotient domination minimum from the contraction theorem, i.e.

    gamma(Y) = s+m1+m2+N-t+g,
    g = min_C [t-|C|+e2(C)+|D_D(C)|-nu_1(D_D(C))].

Here D_D consists of vertices of C having no type-1 edge to its complement and no type-2 edge inside C. Therefore

    2L-3gamma = s+N-t + Delta,
    Delta = 2t-m1+m2+2p-3g.                       (1)

Let nu be the ordinary matching number of H1, ignoring loops. Parallel physical edges are allowed throughout.

**Theorem 2 (sparse or matching-slack regime).** Suppose every vertex has a nonloop type-1 neighbor and H2 is loopless. If

    m1 <= t + 2(p-nu),

then Delta>=0. In particular it suffices that m1<=t, with no restriction on H2 or on the distribution of type-1 degrees. If H1 is 2-orientable, it also suffices that m1>=t+2nu.

Proof. Every loopless graph (or multigraph, ignoring loops) with no isolated vertices has a dominating set A of size at most its maximum matching size. To see this, fix a maximum matching M and let U be its unmatched vertices. They form an independent set and each has a matched neighbor. In a matched pair xy, if x and y both have neighbors in U, their union of unmatched neighbors contains only one vertex: otherwise there is an augmenting path u-x-y-v. Thus one may select one endpoint of each pair so as to cover every unmatched vertex that has a neighbor in that pair. The other matched endpoints are dominated automatically.

Put C0=T minus A. Every subset I of C0 has all its vertices type-1 dominated from T minus I. If I is independent in H2, the formula for g gives g<=t-|I|. For any loopless multigraph F on n vertices with e edges, alpha(F)>=(2n-e)/3: successively delete vertices of degree at least two (the right side does not decrease); the terminal graph is a matching plus isolates, where the bound holds. Thus

    3(t-g) >= 2(t-|A|)-e2(C0).

Substitution in (1) yields the stronger certificate

    Delta >= t-m1 + 2(p-|A|) + m2-e2(C0).        (2)

Since |A|<=nu and p>=nu by B blocks, the first two claims follow.

For 2-orientability, defined by e1(S)<=2|S| for every vertex subset S, Hall's theorem assigns every type-1 physical edge to an incident vertex, at most two per vertex. If r vertices receive two, m1<=t+r. Such vertices form disjoint A blocks, so p>=r>=m1-t. The hypothesis m1>=t+2nu implies t+2(p-nu)>=m1, proving the last claim.

**Theorem 3 (maximum-matching two-neighbor regime).** Suppose H1 is 2-orientable and has a maximum matching M for which every unmatched vertex has at least two distinct nonloop type-1 neighbors. Write u=t-2nu for their number. If H2 is loopless, then

    Delta >= u/8 + m2/4.

If H2 has ell2 loops, the valid more general bound is

    Delta >= u/8 + (m2-ell2)/4 - ell2/2.

In particular any loopless H2 works if H1 has a perfect matching or minimum distinct-neighbor degree at least two. This includes arbitrary numbers of type-2 edges.

Proof. The unmatched set U is independent in the ordinary type-1 graph. Every unmatched vertex can be allocated two distinct type-1 edges to matched vertices. The allocations are mutually distinct and avoid M, so the resulting A blocks and the matching's B blocks give p>=nu+u=(t+u)/2. As above p>=m1-t by 2-orientability. Hence

    2p-m1 >= (t+u)/2 - t.                       (3)

Construct a random selected set A: independently choose one of the two endpoints of every matched edge. For each unmatched vertex independently flip a fair coin. Leave it unselected exactly if its coin succeeds and it has a selected type-1 neighbor. All unselected vertices C=T minus A have a selected type-1 neighbor, so D_D(C) is empty and g<=|A|+e2(C).

The probability that an unmatched vertex has a selected neighbor is at least 3/4: its two distinct neighbors are either in one matched pair (one is selected) or different independently chosen pairs. Thus E|A|<=nu+5u/8=t/2+u/8. For two distinct vertices, the probability both are unselected is at most 1/4: for matched endpoints this follows from independent choices or opposite endpoints of one pair; for two unmatched vertices condition on all matched choices and use independent coins; for a matched and an unmatched vertex use the independent coin and the matched vertex's probability 1/2. For a loop the probability its vertex is unselected is at most 1/2. It follows that

    g <= t/2 + u/8 + (m2-ell2)/4 + ell2/2.

Insert this inequality and (3) in (1), obtaining the claimed lower bound for Delta.

**Isolate reduction.** In either theorem one may first remove all vertices I isolated in the ordinary type-1 graph, provided they have no type-1 loops and each has at least two type-2 incidences, with H2 loopless. Write h for the number of removed type-2 physical edges and apply the chosen theorem to the remaining quotient. Then h>=|I|, g<=g_remaining+|I| (select all removed vertices), and p>=p_remaining. Thus Delta>=Delta_remaining+h-|I|>=Delta_remaining. This is a numerical inequality, not a transfer of same-host port conflicts.

**Planar application.** Whenever Delta>=0, the full subdivision satisfies 3gamma(Y)<=2L(Y), since s>=0 and N>=t. If Y=G[X] for nonempty X in a planar host G of girth at least seven and every exterior vertex sees at most two marked vertices, a maximum intrinsic two-limited set of Y is two-limited in G. Its distance-two conflict graph is triangle-free planar: suppress the unselected two-neighbor connectors, retaining direct edges; a triangle would give a cycle of length at most six, since a common connector or selected intermediate would contradict two-limitedness. The strict Steinberg-Tovey bound gives 3rho_X>=L+1. As gamma_X<=gamma(Y), integrality gives gamma_X<=2rho_X-1.

These criteria extend the preceding pure 0/1 and pure 2 classes and cover mixed short residues with unbounded degrees, without requiring cubic cores, a type-1 matching, long type-1 threads, or a bound on the number of type-2 edges. They do not prove the unrestricted 2-orientable mixed quotient case; in particular a maximum matching leaving many degree-one roots unmatched may lie outside both criteria. Dense type-1 quotients and unrestricted exterior ranks remain open. No original-count increment.

## 3. Diagnostics

[New reproducible checker](../sims/verify_mixed_blocks_agent15.py): 360 new independent direct root-word comparisons of the block formula (all residues, loops, parallel edges, frozen components); 1,200 additional random loopless mixed multigraphs with exact quotient domination and block packing, including 469 instances of Theorem 2, 347 instances of Theorem 3, and 138 instances of the isolate reduction. All passed. These checks are regression evidence; the unbounded statements are analytic. 
