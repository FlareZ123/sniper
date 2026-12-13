# Unbounded violation of Achour's degree-times-domination bound, including minimum degree two

Agent 124, 13 December 2026. Companion to the [40-vertex complete original counterexample](achour-counterexample-agent124.md), frozen blob b8362de94d83cbc5c836f73b58a7da27b5b13e4c. No additional original-problem count. This proof generalizes the branch-charge method to exact infinite families and excludes even bounded additive repairs at fixed degree.

## Theorem

For every integer h>=0 there are connected simple subcubic graphs F_h and H_h with efficient independent dominating sets, satisfying

    i(F_h) = (10*4^h - 1)/3,   s(F_h) = (16*4^h - 1)/3,
    i(H_h) = (7*3^h - 1)/2,    s(H_h) = (11*3^h - 1)/2.

In both families n=4i and Delta=3. In addition every H_h has minimum degree at least two. Consequently F_h has exact additive violation (4^h-1)/3 of s<=ceil(3i/2), and H_h has an additive violation tending to infinity. The asymptotic ratios s/i are respectively 8/5 and 11/7, both strictly above 3/2. For h=1, H_1 is a 40-vertex counterexample with no degree-one vertex, i=10, s=16.

No claim of a counterexample among regular graphs or of sharp ratios is made.

## Construction and proof

Let B be the 12-vertex branch gadget in the [original proof](achour-counterexample-agent124.md). It has efficient dominating centers {9,10,11}, s=5, and two distinct degree-two ports p=3,q=4, both outside the centers. The displayed maximal matching

    (3,1), (2,4), (0,7), (5,8), (6,11)

covers both ports. One can additionally delete either designated port and realize a maximal matching of size 4 covering the other:
- delete 3: (0,7),(2,4),(8,5),(1,6);
- delete 4: (1,3),(0,7),(8,5),(6,2).
Every edge of the corresponding deletion graph meets these matching edges. The general inequality s(X-v)>=s(X)-1 gives equality in both cases.

Use the following inductive construction with a parameter m in {3,4}. Start at X_0=B. Suppose X has an efficient independent dominating set of k centers with closed neighborhoods of size four, two degree-two noncenter ports p,q, and a maximal matching of size s(X) covering both ports. Also maintain the optional stronger deletion-witness invariant: X-p and X-q each have a maximal matching of size s(X)-1 covering the other port.

Take m disjoint copies X_j of X and a new star with center c and three leaves x,y,z. Attach p of copies 0,1 to x by one bridge each, and p of every other copy to y by one bridge each. For m=4 these are two attachments each to x,y, leaving z pendant. For m=3 add the internal edge yz: x has two attachments, y one, and z is untouched by external bridges, with degree two. In either construction the new center and the copied centers again give an efficient independent dominating set of closed neighborhoods of order four. All degrees are at most three and at least one, or at least two in the m=3 construction if X has minimum degree two. The graph is connected and simple.

Every maximal matching contributes at least s(X) edges in each disjoint block consisting of one copy's internal edges and its own attaching bridge. This is the single-bridge charge lemma: if the bridge is not selected the restriction is maximal within X; if selected it is maximal on X-p and has at least s(X)-1 internal edges. In either case the block costs at least s(X). The central edge cz requires an additional selected edge internal to the new star-plus-optional-yz, because neither c nor z meets a bridge. Thus s(new)>=m*s(X)+1.

Conversely choose the full matching of each copy covering both ports, and add cz. This is a maximal matching: every attaching bridge is covered at its copy's port; the central edges and optional yz are covered at c or z. Hence s(new)=m*s(X)+1 exactly. Choose as the new ports the spare q in copies 0 and 1. They are still distinct degree-two noncenter vertices and covered in the displayed matching. For deletion of either new port, replace just that copy's full matching by its deletion-q witness, which still covers the attachment p; keep cz and all other copy matchings. This produces a maximal matching one smaller, covering the other new port, so the strengthened invariant also propagates.

The number k of centers is the exact domination and independent domination number: the centers form such a set, and n=4k with maximum closed-neighborhood size four gives the universal domination lower bound k. The recurrence is

    k_0=3, s_0=5, k_(h+1)=m*k_h+1, s_(h+1)=m*s_h+1.

Hence k_h=3*m^h+(m^h-1)/(m-1), s_h=5*m^h+(m^h-1)/(m-1). The formulas in the theorem follow. In the m=4 family, k_h is odd and ceil(3*k_h/2)=5*4^h, so the additive gap is exactly (4^h-1)/3=(k_h-3)/10. For m=3, s_h-3*k_h/2=(3^h+1)/4, and subtracting the ceiling correction (zero or 1/2) leaves an unbounded gap. The minimum-degree-two claim holds by induction, including B. QED.

The original 40-vertex example had a pendant central leaf; simply adding edge 38--39 makes it H_1 with no pendant vertex. This edge remains within the central block and does not invalidate either charge or witness. Thus the counterexample is not an artefact of a degree-one vertex.

## Explicit reproduction

[Recursive generator](../sims/achour_recursive_agent124.py) constructs both families, their efficient centers, full matching and two deletion witnesses. Local run checked h=0,...,4 in both families, including every explicit graph edge, connectivity, degrees, efficient domination, matching maximality, and witness size, up to 3,412 vertices. These tests are regression checks of the analytic induction, not exhaustive searches over matchings. The base exact lower bound is the independently kernel-checked original finite certificate. Infinite-family proof remains analytic, independent review and external priority pending.
