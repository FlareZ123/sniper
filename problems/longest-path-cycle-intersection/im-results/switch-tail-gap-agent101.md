# Independent switch blocks force long tails and a large detour gap

**Current-frontier update (2026-12-15):** the [complete A101 residual-orbit proof](eight-site-completion-agent101.md) now excludes order 01675342 at every weight and gap, adding all eight F placements to the frozen v3 census. Combined author-level coverage is 202/202 types and 1616/1616 placements; independent graph review remains pending. The following text preserves this earlier checkpoint's theorem and historical scope, not the current unresolved frontier.


Agent101, 2026-12-14, issue [#5512](https://github.com/FlareZ123/sniper/issues/5512). An all-weight structural improvement, **conditional on the existing author-level exclusion of the other 201 eight-site cyclic-order types**. Not a complete exclusion of the remaining type or a proof of the original conjecture.

## Statement

Let G be finite simple and k-connected, k≥9, with a globally longest path P (p edges) and a globally longest cycle C (c edges) having exactly eight common vertices. Assume the v3 cyclic-order exclusions, so the remaining relative order is red 01234567 and blue 01675342. Close P by an artificial edge of weight c−p. Write F=ab for its containing track and α,β for the real tail lengths from its sites a,b to the actual endpoints x,y of P. Put Δ=p−c and w_F=α+β−Δ (possibly nonpositive for a singleton F).

For each placement below, an endpoint has neighbors only in its own tail and the listed common sites. With δ=δ(G), its tail length is at least δ+k+1−2s, where s is the number of listed sites. In particular:

| F (a<b) | Allowed sites O_a | Allowed sites O_b | α lower bound at k≥9 | β lower bound at k≥9 | Δ lower bound |
| --- | --- | --- | --- | --- | --- |
| 01 | 0,1 | 0,1 | 15 | 15 | 14 |
| 12 | 0,1,2 | 1,2 | 13 | 15 | 14 |
| 23 | 2,3 | 2,3,4 | 15 | 13 | 14 |
| 34 | 3,4 | 3,4 | 15 | 15 | 14 |
| 45 | 3,4,5 | 4,5 | 13 | 15 | 14 |
| 56 | 5,6 | 5,6,7 | 15 | 13 | 14 |
| 67 | 6,7 | 6,7 | 15 | 15 | 14 |
| 07 | 0,1,7 | 0,6,7 | 13 | 13 | 12 |

The direct table excludes all eight placements for Δ≤11 and seven for Δ=12,13, with no circumference upper bound. The [site-rotation refinement](site-rotation-gates-agent101.md) also excludes F07 at Δ=12,13 and proves Δ≥δ+k−4 for every placement. Also w_F≤min(α,β)+1 and w_F≤Δ+2.

## 1. Independent equal-weight switch blocks

Use the track model from [eight-site partial proof](eight-site-partial-agent147.md): between successive sites, retain the actual red and blue tracks, whose interiors are disjoint. The exceptional red F-track includes the artificial edge. Each closed red/blue Hamilton tour has weight c. Any simple cycle in the augmented graph has weight at most c: if it avoids the artificial edge this is global cycle maximality, and if it uses that edge its removal gives a real path with length at most p. The two tracks of a common endpoint group have equal weights, by replacing either with the other in the respective tour. If they share a literal edge their common weight is 1 and they have no interior vertices.

Partition the red and blue tracks into five switch blocks. The three common groups 01,34,67 each form a separate block. The two nontrivial blocks are

    A_R = {07,12,56},  A_B = {02,16,57};
    B_R = {23,45},     B_B = {24,35}.

Choosing either side of each block produces exactly one of four Hamilton site tours, up to the choices of copies in common groups:

    R,R: 01234567
    R,B: 01243567
    B,R: 01675432
    B,B: 01675342.

A choice and its full complement have total weight 2c and each has weight at most c. They therefore each have weight c; this also proves the two independent block equalities. Any choices keeping the actual red F-track selected give, upon deleting the artificial edge, a real globally longest path P' with the same two actual endpoints and the same two real tails as P. Its complementary choice gives a real globally longest cycle C'. They have exactly the original eight common sites, since the complementary tracks have disjoint interiors.

In relative labels the complementary pairs (R,R)/(B,B) and (R,B)/(B,R) give the original order 01675342; the reversed choices give 01756423, equivalent to it by cyclic relabeling v↦v+6 mod 8 and shifting the blue sequence six positions. Thus the previous endpoint-rotation closure applies to every such pair, with the appropriate relative labels.

## 2. Endpoint neighborhoods

Let x be the actual endpoint on the a-tail, and let Q denote that tail's α vertices other than a. The [rotation closure](endpoint-rotation-closure-agent147.md) first implies both tails are nonempty: if x were a site, both incident blue tracks would need weight 1 and both adjacent blue sites would need to be adjacent red sites; no site has two incident common groups here. It also shows that neighbors of x on P can lie only at prefix-site counts 0,1,7,8. By the [opened-cycle exchange](endpoint-blue-exchange-agent147.md) an endpoint cannot neighbor the opposite tail. The only other possible track interiors are therefore those of the first and last ordinary red tracks, i.e. the two tracks adjacent to F in the red tour. The site targets are a, b, and the next site after a on the real path.

Every adjacent pair of red groups belongs to different switch blocks: the sequence of block IDs around 01234567 is 0,3,4,1,4,3,2,3 (common IDs 0,1,2 and nontrivial IDs 3,4). If x has a neighbor inside either adjacent ordinary red track, switch its entire block while keeping the F-track. That interior vertex is absent from the new longest path P'. The endpoint x could then extend P', a contradiction. Consequently **no neighbor of x belongs to an ordinary track interior**.

Repeat the site-target restriction on every complementary pair keeping F. This gives the intersection of the possible sets {a,b,next(a)} across the relevant tours. The explicit table in the statement is exactly this intersection. (For doubled F use its red copy; all four group-level tours contain that group. For singleton F keep the corresponding nontrivial block red.) The same argument applies to y.

## 3. Rotation separator

Fix the a-tail Q and its allowed site set O=O_a, of size s. Let E⊆Q consist of endpoints reachable from x by internal-tail rotations, allowing a rotation through a when x is adjacent to a. Such rotations do not change the vertex set of Q, the attachment site, the ordinary tracks, or the opposite real tail. Their real paths remain globally longest with exactly the same common sites and site order. Hence the preceding neighborhood restriction applies to every e∈E: N(e)⊆Q∪O.

Orient P from x towards a. For each neighbor of x in Q, the predecessor of that neighbor in the oriented path belongs to E, with distinct predecessors for distinct neighbors. If the neighbor is the successor of x, its predecessor is x and no nontrivial rotation is needed. If x is adjacent to a, rotating through a gives one more endpoint (the last vertex of Q), distinct from those predecessors. If x is not adjacent to a, at most s−1 neighbors lie in O, since a∈O. In either case

    |E| ≥ δ−s+1.

Delete O together with Q minus E. It separates E from at least one of the eight common sites outside O (the tail is disjoint from all common sites). Connectivity gives

    k ≤ α+s−|E|,

and hence α≥δ+k+1−2s. Apply the same proof at the b-tail. Using δ≥k≥9 gives exactly the table.

## 4. Gap from opening the actual cycle

Open C at an edge incident with a to produce a path on all c cycle vertices ending at a. Append the whole real a-tail of length α, which is disjoint from C except at a. The resulting real path has length c−1+α. Since P is globally longest,

    p ≥ c−1+α,  p ≥ c−1+β.

Therefore Δ≥max(α,β)−1, proving the last column. As α+β=w_F+Δ, we also have w_F≤α+1, w_F≤β+1 and w_F≤Δ+2, without a positivity assumption on w_F.

This argument is independent of the disputed earlier LP lower-bound claim and strengthens the former all-weight F07 gap-two subcase. It uses no restriction on c or any numerical solver. All eight placements remain open at Δ≥14. The [site-rotation refinement](site-rotation-gates-agent101.md) closes F07 at Δ=12,13, so the uniform lower bound is now 14.

## Evidence scope and next targets

[SwitchTail101.lean](../formal/SwitchTail101.lean), exact Git blob c50c80fb183beae55951cbd0e77480365cfc8b3d, passes Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true. The four finite tour/partition/table/orbit declarations are axiom-free; the eight integer/count implications use only standard Lean axioms (propext, Quot.sound, and Classical.choice where reported). The graph operations, disjointness and separator arguments are written mathematics, not end-to-end formalized. The necessary previous 201/202 type exclusions and endpoint rotation closure remain author-level, with independent review pending. Pinned dependencies: [eight-site v3 refinement](eight-site-fragment-refinement-agent147.md) blob fe445915bcd70eba8a10d22e1f2839bfc5b52b17; [partial weighted setup](eight-site-partial-agent147.md) 8b5870d96a8a1116758c441c8cf479fb21168d22; [endpoint closure](endpoint-rotation-closure-agent147.md) 8d220a493296845a0f8972a51cc8d394db9d26a4 (pre-correction blob); [endpoint exchange](endpoint-blue-exchange-agent147.md) 914be2128989a3a765d6748d33923db972b6ed93; [general switch lemma](masked-switch-and-obstruction-agent147.md) 1072a3fa59418f35183537f758a2a96cb2df1e9d.

Next: exploit the fact that switching a block away from F exposes each of its red track interiors outside some maximum path with unchanged tails, so intermediate tail connectors are subject to both real-path and cycle inequalities. Tail lengths are now forced uniformly large; this is useful for actual positional separator arguments rather than further fixed-vector screening.
