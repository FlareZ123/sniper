# No all-nonL peripheral counterexample with slack at most one

Agent 147, 2026-12-14, issue #5106. **Author-level all-order structural theorem; independent graph review requested.** This closes the whole all-nonL s<=1 peripheral sector, not the mixed sector or the original saturation problem.

## Statement

Use the peripheral adjacent-ear setup and notation of [A59](peripheral-split-excess-agent59.md), [complete one-slack payment](one-slack-full-agent147.md), and [common-mark equality](tight-equality-agent147.md). For a nonsingleton connector J let b,c,k,m,r,f,p,e,H,t,W,s have their earlier meanings, and let I be the bipartite graph of ports on B and incident marks, with g components and cycle rank q=H-b+g. All far-containing connectors with nonbipartite L_J are nonsingletons.

**Theorem 1 (private-port bound at arbitrary slack).** In the marked-edge-free exact-payment, exact-rank sector of Theorem A of [common-mark equality](tight-equality-agent147.md), after safe one-mark peeling, every remaining connector has at least two marks and

    t+r+s+q <= p+delta,

where delta=0 if there is just one remaining connector and delta=1 otherwise. In particular every remaining far-containing non-L connector consumes at least one charge.

**Theorem 2 (no-BB exact equality, arbitrary slack).** No negative peripheral component with no BB edges, no marked edges, all far connectors non-L, exact local payments, zero cost and rank for other connectors, and exact global rank equality exists. No restriction on the original s values is needed.

**Theorem 3 (complete all-nonL one-slack exclusion).** Every peripheral component for which all far-containing L_J are nonbipartite and each has s<=1 has nonnegative incremental defect, at arbitrary order, rank and marked excess. Thus any negative peripheral component having no far-containing L-bipartite connector must have a non-L connector of slack at least two. This follows by ruling out every possible BB connector in the exact equality residual, then invoking Theorem 2.

## 1. Peeling and the private-port budget

Theorem A of the preceding note gives the tree T of distinct connector-mark incidences, no far-free connectors, and (if there are at least two connectors) a unique common mark a shared by all, with every other mark private and incident to a multiport B within its own connector. If there is only one connector all marks are private. These conclusions use neither an s cap nor absence of BB edges.

Delete any one-mark connector by the [single-mark peeling theorem](single-mark-peeling-agent147.md). Here t=p=W=0, H=b-1, and its strict budget gives s>=1. Exact payment reads

    0 = f-e-r(L) = b-r-H-W-s = 1-r-s,

so r=0 and s=1. The deletion has zero defect margin, deletes no charge (all ports are single), and decreases the global rank by precisely r(L) because T is a tree. Every other connector retains its internal vertices, ports, leaves, charges and L graph. Its mark cannot disappear: it has a multiport neighbor in some other connector by the ear-midpoint condition. In particular at least one multi-mark connector exists, and after deleting all one-mark connectors the exact-equality hypotheses still hold. The remaining graph is saturated by the safe deletion lemma; its negative defect persists.

In each remaining J, let M be the number of B with at least two ports. Then M<=t, since each such vertex consumes at least one extra port. Every component of I not containing a multiport B consists of one mark and single-port B vertices. Its mark must be the common mark when multiple connectors exist, since every private mark has an internal multiport neighbor. Thus g<=M+delta<=t+delta. Exact payment gives

    0=b-r-H-W-s,
    g=r+W+s+q=r+2t-p+s+q,
    t+r+s+q<=p+delta.                                      (1)

All these quantities except possibly the displayed difference are nonnegative integers. Each J meets at least two distinct marks and at least one is private, so t>=1.

If p=0, (1) forces delta=1, t=1, r=s=q=0, W=2, g=2. At s=0 the maximum-budget classification applies. With no marked edges it excludes the isolated BB edge (two far leaves at adjacent B cannot have a three-path between the supports) and the isolated C-square with four pendant leaf supports (opposite supports need a marked edge). The remaining clean skeleton has no attachments or cycle because r=0. By the tight skeleton overlap lemma g=2 requires exactly two skeleton endpoints with disjoint ports. In that case b=2 and H=b-g+q=0, hence L is a tree, contrary to non-L. This proves the final assertion of Theorem 1 for the all-nonL sector. In particular the p>=1 assertion does not presume a bound on s.

A second useful observation, for all subsequent cases, is that a multi-mark exact-payment connector with s=1 cannot have g=1. Otherwise r=W=q=0. At W=0, the charge bound p<=2t is attained: every multiport B has exactly two ports and both carry its assigned charges. Distinct multiport B have disjoint port sets. Connected I with at least two marks therefore has exactly one such double B, and all marks are charged. Since r=0, the nonsingleton J is a tree, with at least two leaves belonging to B (every C has internal degree >=2). At least one of these B is single-port, of full-core degree two, and its mark is charged. This contradicts the A8 leaf-support lemma. Thus

    s=1 and m>=2 and exact payment imply g>=2.             (2)

## 2. Arbitrary-slack no-BB exact equality

Assume the hypotheses of Theorem 2, and peel one-mark connectors as above. With neither marked nor BB edges, any two charged marks of the same hue are impossible: their actual leaves would require a three-path between the marks, necessarily mark-B-B-mark by the A59 same-hue rule. Therefore p_total<=2. By Theorem 1 each remaining connector consumes at least one charge. There are one or two connectors.

If just one, (1) with delta=0 and t>=1 gives s<=1. If s=1, it forces t=1, r=q=0, p=2, W=0 and g=1, contradicting (2). If s=0, the all-tight exclusion of [common-mark equality](tight-equality-agent147.md) applies.

Suppose two connectors. Each has p=1, and (1) now implies s<=1 for each. If s=1 at a connector, necessarily

    t=1, r=q=0, W=1, g=2.                                (3)

It has exactly one double B. One incidence component contains that B and its two marks; the other is a single mark with only single-port B. The latter is necessarily the shared mark. Thus **the common mark has no multiport neighbor in an s=1 connector of this type**. If both have s=1, the common mark has no multiport neighbor anywhere, violating the ear-midpoint condition. If both have s=0, the all-tight exclusion applies. It remains to handle one tight connector J and one s=1 connector K.

The tight connector has p=1 and no BB or marked edge. Its classified skeleton has g<=2. By g=r+2t-1+q, t>=1 forces t=1 and W=1. Its unique double B means q=0 (a cycle of I needs at least two multiport B), so either g=1,r=0 or g=2,r=1. In the latter case the skeleton has two distinct endpoints v,w with disjoint incidence groups, one clean link, and exactly one attached cycle gadget. A repeated-end triangle is impossible by the triangle-versus-link far-pair obstruction in [maximum-budget payment](max-far-budget-agent147.md), Section 4 (its proof uses the disjoint groups, not W=0). So the gadget is a repeated-end triple at v with central C z and pendant far-leaf support x sharing a mark with v. There is one double B; the group not containing it consists of one mark, necessarily the common mark. If the double is in the v,x group, the common mark is at w, but the far leaf at x has no two- or three-terminal to it (x has no BB neighbor), so cannot reach any far vertex of K by a five-path. If the double is at w, v and x are both single-port with sole common mark a. The nonedge a,z has no five-path: ending through x would need a four-path to x avoiding z, although x has only a,z and its leaf; ending through a low C of the triple would require a three-path a-to-v, impossible since the only mark of v is a, there are no BB edges, and each low C adjacent to v has v as its unique B neighbor. This argument allows external hub routes: a three-path from a to v could end through a only by repeating a, or through a C by a two-path from a to that C, whose only possible middle B would be v itself. Thus g=2 is impossible.

Consequently g=1,r=0 and J is a nontrivial clean skeleton tree. Its only marks are a,b, the two ports of its unique double B. Exactly b is charged. A tree leaf y different from the double is single-port and has full-core degree two, hence its mark a is globally leafless (rename marks if needed). Let y-u-v-w be its incident clean link, with w the other skeleton endpoint. The pair b,y is a nonedge. Any five-path ending at y through u has final three edges w-v-u-y (u,v are degree-two C), requiring a two-path b-to-w. This is impossible in the entire graph, since b's only nonleaf neighbors are its hub and B, and neither a hub nor any B has an edge to a B other than through a BB edge. A five-path ending through a needs a four-path b-to-a.

There is no such four-path. One of a,b is private to J, and the other is the common mark shared with K. Write a possible path as b-d-e-h-a. Its first and last interior vertices d,h are either B or the corresponding hub (leaves cannot be interior; no marked edges).
* If both are B, a common neighbor e cannot be a hub or B. If e is C, it is in J because one of d,h is incident to the private mark and hence belongs to J; but every C of J has only one B neighbor. If e is a distinct mark, the B at the private end needs a third mark, whereas J has only a,b.
* If d is the hub of b and h a B, e would have to be a third mark adjacent to h (and of the hue of b). If h is in J there is no such mark; if h is in K then a is the common mark and no B in K incident to a has a second port by (3). The reflected case is identical.
* If both are hubs, either the hub repeats or e is their common neighbor, which does not exist in the adjacent pure four-ear setup (a common neighbor together with the four-ear gives C6).

These exhaust paths of length four. Therefore the required b,y five-path cannot exist. This finishes Theorem 2, including arbitrary initial slack.

## 3. Which BB connectors can survive at s<=1?

Now suppose a negative peripheral component satisfies Theorem 3's assumptions. The previous [one-slack payment theorem](one-slack-full-agent147.md), including the independent marked-edge cycle payments, forces E_M=0, no marked edges, exact local payments f=e+r(L) everywhere and rho=sum r(L) (and zero cost/rank for any other connectors). Indeed otherwise either a strictly paid connector or an extra marked-edge rank unit would contradict f>=rho+E. Theorem A of the common-mark note applies, and the one-mark peeling in Section 1 preserves all those hypotheses. We work with the remaining multi-mark connectors.

By the tight classification, a tight J with BB edges is just a BB edge with two actual far leaves; this is impossible without marked edges because the supports need a three-path and their only other core neighbors are marks. Hence every BB connector has s=1.

Recall the exact slack decomposition of [one-slack payment](one-slack-payment-agent147.md):

    s = sum_B (N_B+N_h-l)
        + sum_{C:deg=2}(d_B(C)-1)
        + sum_{C:deg>=3}(deg(C)-3),

all terms nonnegative. At s=1 at most one B is exceptional, with defect one; every ordinary B meeting a BB edge is a pendant-in-J far-leaf support (its leaf excludes any low C neighbor). If neither endpoint of a BB edge is exceptional, they form an isolated edge with two actual leaves, already impossible. Thus every BB edge touches the exceptional B x. The possible BB configurations are exactly:

* x supports a far leaf and has two BB neighbors z,z', and no high C neighbor. Both z,z' are regular pendant far-leaf supports, so J is a three-B path. The endpoint marks of either BB edge all have the same hue (opposite-hue endpoints would close a C6 using the hub edge). Any distinct marks at z,z' would form a prohibited same-hue four-path through z-x-z'. Hence both endpoint port sets are the same singleton. Then z,z' have full-core degree two, contradicting that x supports a leaf.
* x supports a far leaf and has one BB neighbor z and one high C neighbor (no low C neighbors). The vertex z is an ordinary pendant far-leaf support. A three-path x-to-z between the two adjacent supports cannot exist: the neighbor of x on such a path other than z is a mark or C; the penultimate vertex is a mark (z's only other core neighbors). There is neither a mark-mark nor C-mark edge. A hub cannot be adjacent to a B, and actual leaves cannot be interior.
* x does not support a far leaf and has exactly one BB neighbor z, no high C neighbor. The regular vertex z is a pendant far-leaf support. All remaining neighbors of x in J are low C.

Only the third case remains. Its exact structural classification from Section 4 of [one-slack payment](one-slack-payment-agent147.md) is a pendant BB edge xz at a vertex x of the clean skeleton of distinct-end three-links, with optional repeated-end triangles and repeated-end triples attached at skeleton vertices. Every pendant support of an attached triple has a shared mark with its attachment endpoint. All C have one B neighbor. There are no other BB edges. The clean two-edge overlap lemma of that section, allowing z to mediate an outer overlap when x is the middle endpoint, shows that when the skeleton has at least three vertices, all skeleton endpoints lie in one port-incidence component of I, regardless of where z itself lies. This is a local lemma about actual simple paths, and its proof does not assume W=0.

## 4. Pendant BB edge with a distinct-end clean link

Let l_z be the actual far leaf at z. Suppose the clean skeleton has at least two vertices, hence there is a clean link x-u-v-y at x. The following two far pairs force

    P_z intersects P_y,
    P_x intersects (P_z union P_y).                       (4)

For l_z,u an internal five-path would start l_z-z-x and need a three-path x-to-u. Since u has only x,v as neighbors, this needs a two-path x-to-v avoiding u. The only other neighbor of v is y; x-y is not an edge. Thus no internal witness. For l_z,v an internal five-path would likewise need a three-path x-to-v, hence either a two-path x-to-u avoiding v (impossible since u has only x,v), or a two-path x-to-y. Distinct B skeleton endpoints have no common C (all C unique-B), no common B (the only BB is xz with z pendant), so the latter is impossible as well.

Every external far-far five-path in the marked-edge-free component has one shared mark with actual two- and three-terminals (a visit to a hub costs at least six edges total). The terminals of l_z have length two via z, or length three via z,x. The length-two terminal of u is via x, and its length-three terminals are via u,v,y or u,x,z. Pairing l_z's three-terminal with u's two-terminal repeats x; pairing its two-terminal with u's terminal through z repeats z. Thus the remaining option uses a mark of both z and y, proving the first relation. For v the length-two terminal is via y and its length-three terminal is via v,u,x (y has no BB neighbor). Thus the shared mark must join z to x or x to y, proving the second relation.

By (4), x,y,z are in one component of I. When the skeleton has exactly two vertices they are x,y; when it has at least three, its endpoints are incidence-connected by the overlap lemma above. All attached triple supports join their attachment's incidence component. Therefore g=1, contradicting (2). This excludes every pendant BB connector whose skeleton has more than one vertex, including cyclic skeletons.

## 5. Pendant BB edge with a one-vertex skeleton

If the skeleton has only x, there are no distinct-end links. If there is a repeated-end triangle at x, take a low C u of it, with other C v. The direct internal l_z-to-u paths have lengths three and four, not five; other attached gadgets cannot be traversed between distinct skeleton endpoints, and returning through x repeats it. External 2+3 terminals either use a common mark in P_z and P_x (via u,v,x), or repeat z or x. Hence P_z intersects P_x. All triple supports share marks with x, giving g=1, again contrary to (2).

If there are no attachments, J is the BB edge. Either its two port sets meet, yielding g=1, or they are disjoint, yielding H=r=0 and bipartite L. Neither is allowed.

Finally suppose only triple gadgets are attached at x. There is at most one: two distinct pendant far-leaf supports would need a three-path between them, but neither has a BB neighbor, there are no marked edges, and their unique high C neighbors are distinct and nonadjacent. Therefore J consists of xz and exactly one repeated-end triple at x, with pendant far-leaf support y. Its internal rank is r=1, and P_y intersects P_x. Thus g<=2. Equality g=r+W+1+q forces g=2, W=q=0, so z lies in a distinct incidence group from x,y.

At W=0 any multiport z would have exactly two ports, both charged. Their marks are of the same hue because xz is a BB edge. Neither occurs at x or y by the distinct incidence groups; their required three-path cannot occur in J (its sole BB edge has no port of either mark at x), nor in another connector (two distinct connectors cannot share two marks). Hence z must be single-port. Its sole mark has no multiport neighbor within J, so cannot be private. It must be the common mark of multiple connectors. But the far leaf at y cannot contact any far vertex of another connector by a five-path: y has no BB neighbor, and its ports are disjoint from z's sole common mark, so neither its two- nor its three-terminal can end at that mark. Contradiction.

This exhausts the BB cases. The reduced exact-equality component has no BB edges, contradicting Theorem 2. Therefore Theorem 3 follows.

## Evidence and scope

The new arguments use the previously published [common-mark theorem](tight-equality-agent147.md) (blob f2f2db69e1f199c81f37027d9352e839ef5e8896), [single-mark peeling](single-mark-peeling-agent147.md) (06035540676ca6693f787c9fd47eb57c5207b373), [maximum-budget payment](max-far-budget-agent147.md) (2dc553fc5df4ec5bef27709d86004c64f17412ff), [one-slack payment and decomposition](one-slack-payment-agent147.md) (21aa5b1924c68f96407a68290b26eeebd415734b), [full one-slack payment](one-slack-full-agent147.md) (e65d504c623860c5a171f2b1b739d8fa4f0b5b08), A59 charge geometry (4f3a72ab30de8283d38fcf3f4c51f7b15b871489), A59 far budget (7d39f2a1103c34700ae85e94c96ca93972f720be), and A8 leaf support (041eb5fd22bec3ed6a2068f46b9fdefaa8c68358). Ten scalar implications in [SlackEquality147.lean](../sims/SlackEquality147.lean) compiled locally using Lean 4.36.0-rc2 with --trust=0 -DwarningAsError=true; only standard propext, Classical.choice and Quot.sound. Source SHA256 806fb3a7af267b7a1870ecab32cf9952b775b09b691365644ca8634f55a0815d, exact blob 7648ee13ffd922f87d548c52749eb364da66385e. The graph proof is analytic, conditional on the cited prior lemmas and independent review. There is no new finite order cutoff or enumeration. The mixed L-bipartite/non-L and arbitrary positive-slack payment sectors remain open, as does the principal sector. No original-solution count change.
