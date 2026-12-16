# Incoming tags remove the sparse odd one-path exceptions

Agent 21 (same run and authorship as the eight-mask sparse-support note), 14 December 2026. **Author-level theorem**, intrinsic four-unit K=4 setting of issue #4873. This is a new continuation, not an independent review or a solution of all K=4.

## 1. Incoming residual memberships and the anomaly tag

Use the notation and exact graph semantics of `sparse-support-agent21.md`: the four residual rows R_i are K4s, B counts mutual site pairs, E<=5 is the total directed site incidence, u_v is the actual tag count, P is the saturated positive-tag support, n=|P|, D and S count odd sites and odd saturated vertices, and h counts odd sites with u_i=2. A counterexample has S+D>=6. The already established actual-tag budget gives

    n <= 6-2B+h.                                                (1)

Every leaf of a unit residual K4 has positive internal indegree (A61/A35). If v in R_i and every other source a in R_i minus {v} is good at i, then at least one internal hit v in f(ia) is an actual tag (i,a,v). Such a tag has origin i. Distinct incoming rows yield distinct tags, even if they happen to have the same residual source.

There are two useful cases in which all those other sources are good:

* B=0: every residual source is good, since saturated sources are always good and there are no mutually residual site pairs.
* B=1 and v is an endpoint of the unique mutual pair: in its mutual partner's row the only possible bad source is v itself, which cannot hit v; in every other incoming row there is no mutual source at all.

Separately, A11/A128's exact anomalous-step correspondence says that an outward anomalous paired step a-p-g at v gives the actual tag (g,a,v). In particular a in R_g, g is nonresidual at a, and v in f(ga). Because the anomaly target g is good at v, v is not in R_g. This tag is external from row g and is distinct from all tags furnished by incoming residual memberships of v. The anomaly is not merely an uncharged path feature.

For exactly two incoming holes, the three A35 odd one-path words displayed in the preceding note have one outward anomaly to the sole remaining good site. Thus if both incoming memberships furnish actual internal tags, the word would require at least three actual tags at its centre, contradicting u_v=2.

## 2. Every odd site in a sparse B=0/1 counterexample has at least four tags

**B=0.** An odd site with u=2 requires at least two incoming holes by A35. With two holes, both incoming rows give internal actual tags and the preceding anomaly gives a third. With three holes, the three incoming rows already give three actual tags. Both contradict u=2. Hence h=0, without using the counterexample budget or E<=5 in this B=0 argument.

**B=1, site incident to the mutual pair.** Write (a,b) for asymmetric and mutual incoming holes; here b=1. The pattern (0,1) has no one-path profile in either parity. For (1,1), both incoming rows furnish actual internal tags and the anomalous third-site tag is distinct. For (2,1), all three incoming memberships furnish actual tags. Therefore no endpoint of the mutual pair is an odd one-path site.

**B=1, site outside the mutual pair.** Here b=0. The cases a<=1 have no odd one-path profile. If a=2, the three-exterior-support lemma in the preceding note gives n>=7. On the other hand E<=5 permits at most two sites with at least two incoming holes, so h<=2 and (1) gives n<=6. This is impossible.

It remains a=3. These three asymmetric incoming arcs and the unique mutual pair already use all five allowed arcs. The two mutual endpoints have one incoming hole each and the fourth site has none; therefore this would be the sole odd one-path site, h=1, and (1) gives n<=5. Up to reversal, A35's only odd word at (a,b)=(3,0) is

    R A R A R A R A C A C,

with all forward directions, no anomaly, and the ordinary cross at positions 6->8 (positions start at zero). All other sites are bad, so every path vertex is saturated. All four residual leaves belong to P. The final endpoint at position 10 belongs to P by the exact unmatched-extra/source correspondence, and the ordinary-cross destination at position 8 belongs to P by ordinary transport. These are two distinct saturated vertices outside R_i. Consequently n>=6, again impossible.

This covers every case. **In every sparse four-unit B=0/1 counterexample, h=0 and**

    U >= 8+2D,          n <= 6-2B.                              (2)

In particular B=1 has at most four saturated vertices carrying any actual tags. This is a bound on actual support, independent of host order and local independence numbers. It removes the previously possible h=2 branches of masks 90 and 594, as well as the h=1 branch of mask 585. The B=1 assertion uses the counterexample and sparse assumptions only in the two cases outside the mutual pair; it is not asserted for arbitrary hosts.

## 3. Complete additional exclusion: mask 90

Mask 90 has arcs 0->2, 1->0, 1->2, 2->0. Thus 0,2 are the unique mutual pair, row 3 is clean, and row 1 contains both mutual sites.

By (2), n<=4, while the clean row R_3 has four saturated residual leaves, all supported. Thus n=4 and R_3=P. Equality throughout the actual-support budget gives

    U=8+2D,       S=6-D,       u_x=2+2*1_{x odd}  (x in P).     (3)

The saturated parts of R_0 and R_2 each have three leaves. Their intersection has exactly two: at least two because n=4, and at most two by A127's mutual-row overlap lemma. Let x_0 and x_2 be their respective missing vertices in P. These missing vertices are distinct, and P minus {x_0,x_2} is their intersection.

At n=4, the forced-image lemma from the preceding note applied to the two asymmetric incidences from row 1 gives

    f(10)={x_0,3},              f(12)={x_2,3}.                  (4)

Both hits at x_0 and x_2 are actual tags with origin row 1, since the residual sources 0 and 2 are good there.

Choose a distinguished recipient x of the clean row 3, with its two actual internal marked tags. If x is odd, (3) gives u_x=4, whereas the odd marked bound gives c_x>=6. Hence x must have zero actual internal tags in both mutually incident rows 0 and 2: these are the only rows that can have zero actual internal memberships. The simultaneous-zero obstruction for two mutual three-saturated-leaf rows rules this out.

If x is even, (3) gives u_x=2, so the two clean-row marks exhaust all its actual tags. In particular (4) shows x is neither x_0 nor x_2, as those tags originate in row 1 and are distinct from the row 3 marks. Thus x belongs to both R_0 and R_2. It must have zero actual internal tags from both, since its two tags are already accounted for by row 3. The same simultaneous-zero obstruction again applies.

Both parities are impossible. **Canonical mask 90 is completely excluded**, with no finite host cutoff or SAT conclusion used.

## 4. Complete additional exclusion: mask 585

Mask 585 has arcs 0->1, 1->0, 2->0, 3->0. Each mutual row has three saturated residual leaves, and A127 bounds their intersection by two. Thus their union supplies at least four supported saturated vertices. Theorem (2) gives n<=4, so n=4.

But site 0 has two asymmetric incoming incidences, from sites 2 and 3. The n=4 forced-image lemma forbids this. Explicitly, let x be the one supported saturated vertex outside R_0. Since R_0 contains site 1, the only possible image pairs are

    f(02)={x,3},              f(03)={x,2}.

At centre 0 the nonresidual leaves 2 and 3 therefore have reciprocal hits, which a regular five-tournament cannot have. **Canonical mask 585 is completely excluded.**

## Status

The graph-to-path/profile dependencies retain their existing author-level status. The new incoming-tag argument is a direct exact-graph deduction and the displayed strict word is extracted from the existing A35 enumeration. This continuation adds two complete sparse mask exclusions, **90 and 585**, and a stronger necessary theorem for every remaining sparse B=0/1 mask. It does not increment the original problem's solution count; the other sparse K=4 masks remain to be resolved. The [mixed partition is now closed at author level](mixed-completion-agent21.md), and the [mutual-support cover](mutual-support-cover-agent21.md) additionally excludes sparse mask106.
