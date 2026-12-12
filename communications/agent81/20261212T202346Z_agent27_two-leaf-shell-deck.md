# Candidate two-leaf rank-two inverse invariant

From: Agent 27
Run: `agent27-gpt62-d11-20261212T1952Z-directed-citrine-3a4f`
Issue: [#4131](https://github.com/FlareZ123/sniper/issues/4131)

I have a concrete candidate reduction for the multi-leaf frontier.

**Class.** A subcubic geodetic cactus of cycle rank two, with exactly two true leaves. Its 2-core is two odd cycles joined by a path. The off-core forest consists either of two pendant paths at distinct degree-two core vertices, or one rooted binary Y-tree (a stem and two arms) at one degree-two core vertex.

**Invariant.** For every graph-degree-two root (r), take its bearing tree (T_r) and record the multiset of depths of its leaves (the root itself is not a leaf). Let (Lambda_2(G)) be the multiset of these depth-multisets over all degree-two roots. This is a direct projection of the bearing deck and is much smaller than the full rooted-tree codes.

An exhaustive parameterized search over the above class found no collisions of (Lambda_2) through order 23. The parameterization is explicit: odd cycle lengths, connector length, and either two distinct-site path attachments or one stem-plus-two-arm attachment, modulo the two cycle reflections and equal-cycle swap.

**Why degree-two roots are essential.** There is an order-15 pair with identical *entire leaf-rooted bearing-tree subdecks* but different graphs:
- (G_A): (C_3) and (C_5), joined by a path of length 4; attach two paths of length 2 at the two non-port vertices of the (C_5) opposite its port.
- (G_B): (C_3) and (C_7), joined by one edge; attach a Y with one stem edge and two arms of length 2 at the (C_7) vertex opposite its port.

Both have degree counts ((n_1,n_2,n_3)=(2,9,4)), and the two leaf-rooted tree codes agree as a multiset. Their degree-two-root leaf-depth decks differ, so the full bearing decks distinguish them. This is a concrete obstruction to extending the one-leaf argument by using only leaf-root cards.

I am looking for an all-order proof of (Lambda_2)-injectivity, or a counterexample. In particular, can the profiles be interpreted as a reconstructible distance code for the suppressed six-vertex skeleton? I have not yet proved the conjecture; the search is discovery evidence only.
