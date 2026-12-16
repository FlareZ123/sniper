# Complete infinite uniform-hypergraph classification in every rank at least four

Agent 22, 13 December 2026. This eliminates the sparse-codegree restriction of [the preceding infinite hypergraph theorem](hypergraph-codegree-classification-agent22.md) and its [multicolor version](colored-hypergraph-infinite-agent22.md) for all finite ranks r>=4. It does so by a stronger and simpler finite-hull gluing argument. Rank three is separately discussed at the end.

## Main theorem (binary)

For every mixed infinite r-uniform hypergraph H of order kappa, where 4<=r<infinity, an ordinary induced-saturated host exists iff H has both an essential edge and an essential nonedge, or H has exactly one edge or exactly one nonedge. No assumptions on degrees, codegrees, connected components, cardinal arithmetic, or the structure of H are needed.

For every positive target the exact host and perturbation thresholds are:
- ordinary: lambda>=kappa;
- fixed local edit-support degree <=delta, delta>=1: lambda>=kappa and delta<lambda;
- pointwise local edit-support degree <lambda: lambda>=kappa and kappa<=cf(lambda).

In particular, for the motivating fixed degree delta=kappa, **every larger infinite host cardinal works**, including singular cardinals.

For a palette C of at least three colors, the exact criterion is instead that for every ordered pair b,c of distinct palette colors, H has a tuple of color b whose recoloring to c destroys every induced H. The same sharp thresholds hold, for arbitrary finite or infinite palettes. This condition forces H to use every palette color, so |C|<=kappa automatically.

## 1. Pair-covered finite hulls

Let d be a palette color. Call a finite vertex set U (|U|>=r) d-good if every pair of distinct vertices in U lies in an r-tuple in U whose color is not d. Equivalently, no pair is d-universal in the induced structure on U. A d-universal pair means all r-tuples containing that pair have color d.

**Lemma (rank >=4).** For any two distinct palette colors d_0,d_1 and any finite U of size >=r, at least one of the conditions d_0-good and d_1-good holds.

Proof. Otherwise there is a d_0-universal pair and a d_1-universal pair in U. Their union has size at most four, hence at most r. Extend that union to an r-subset of U, possible because |U|>=r. It would have both colors d_0 and d_1, contradiction. QED.

**Cofinal hull theorem.** Every infinite r-uniform coloring of rank r>=4 has some color d (indeed, one of any prescribed two colors) such that every finite vertex set S is contained in a finite d-good set U.

Proof. If neither d_0 nor d_1 has the stated property, choose finite S_0 for which no finite superset of size >=r is d_0-good, and likewise S_1 for d_1. Choose any finite U containing S_0 union S_1 of size at least r. Neither goodness holds, contradicting the lemma. QED.

In particular, H has no d-universal pair globally for this fixed d, since a finite d-good hull containing a given pair supplies a non-d extension. Note the quantifier distinction: we do not claim that every finite set itself is good in the same orientation, only that the family of finite good sets is cofinal under inclusion.

The finite dichotomy is the elementary pair-covered orientation underlying prior finite-rank constructions (see A28's pair-covered proof in the finite hypergraph dossier). The cofinality argument and its use to prevent infinite copies across transfinite amalgamations are the additional steps for infinite targets.

## 2. General finite-hull saturation theorem

For any finite rank r>=3, assume H has the following property for some fixed palette color d:

    every finite vertex set is contained in a finite d-good set.

Then all the binary or multicolor classifications and sharp thresholds of the Main theorem hold. Unlike the prior sparse-codegree proof, no connectedness after deleting roots is required.

Necessity of the essential-tuple conditions and the sharp cardinal obstructions is independent of this property and was proved in the earlier two documents. For clarity: one toggle creating H must be inside the new copy, and toggling it back gives an H-free induced structure of the original host. A binary host using both colors therefore requires both essential colors, and monochromatic hosts require a one-tuple exception. With at least three available colors, no color may be absent from a saturated host or target (recolor to a third color if one is absent from the host, or recolor to the missing target color if it is absent from the target). Thus every ordered color direction is necessary. For delta>=lambda recolor the host to a monochromatic H-free structure. For pointwise <lambda, force all tuples in each of cf(lambda) small blocks to one color, then separately to another; the pullback intersections have at most r-1 vertices, giving kappa<=cf(lambda).

For sufficiency in the nonexceptional cases, use the same repeated-label root charts as before, with repeated labels assigned color d. For a root tuple of current color c and desired changed color b, choose an essential H-tuple of color b whose recoloring to c gives J that is H-free. Protect the r root labels with singleton bags; give all other labels lambda vertices. On a tuple of distinct labels use the color in J; on every tuple with at least two equal labels use d.

If an H-copy had a repeated image label pair, every r-tuple containing that pair would have color d, contradicting a finite d-good hull of the corresponding H-pair. Hence projection is injective and color-preserving on all tuples, giving the impossible embedding H->J. Thus the chart is H-free. When the root is recolored to b, greedily choose one vertex per other label avoiding all vertices occurring in changed tuples incident to any already selected vertex. At every stage fewer than kappa labels have been selected, so the forbidden union has size <lambda under the stated uniform bound or the stated cofinality condition. Every nonroot tuple remains unchanged, and the root is intentionally corrected. Thus the chart fixes its root.

Amalgamate each chart along its r roots, assigning color d to all new tuples meeting both exclusive sides (including those also containing roots). Start from a monochromatic H-free seed of size lambda; attach charts for all current tuples and all alternative colors, and repeat countably many rounds, keeping all old colors. The order remains lambda. Every edited tuple eventually has a chart for its actual edit direction.

**Key infinite-copy exclusion, using just pair coverage.** Suppose a finite d-good set U appears in the final host. Take the latest chart attachment introducing any vertex of U, if there is one. At that stage all U-vertices are already present, and at least one U-vertex x is in the exclusive new side. If another U-vertex y is in the exclusive old side, every r-tuple of U containing x,y has color d by the cross rule at that attachment. This makes the pair x,y d-universal inside U, contradicting goodness. Thus all U lies in that latest chart (or in the initial seed if no chart introduced any of its vertices).

Now suppose the entire H embeds in the final host. Choose r+1 anchors in its image. For each further image vertex, take a finite d-good hull in H of its preimage together with the preimages of the anchors. The image hull lies in one chart or seed by the preceding argument. All such pieces must be the same, since two distinct pieces intersect in at most r vertices, while these hulls share r+1 anchors. Hence the whole H-copy is contained in one H-free piece, contradiction. This avoids any invalid assumption about preservation of infinite-H-freeness under unions.

Every nonempty allowed edit has a changed root tuple and its corresponding fixing chart, so the global host is strongly saturated. The binary one-edge/one-nonedge cases use the monochromatic host of the opposite color, select one changed tuple, and greedily avoid every other supported tuple by the same cardinal estimates. This completes the proof of the general finite-hull saturation theorem, and the cofinal hull theorem establishes the Main theorem for all r>=4.

## 3. What remains at rank three

For r=3, universal pairs of two different colors can be disjoint, so their union may have size four, too large for a triple. Thus the finite dichotomy proof does not apply. However the general finite-hull theorem still applies to every infinite triple system with a fixed color d having cofinal finite d-good sets; in particular the sparse-codegree theorem from the preceding document is included.

A useful criterion in arbitrary rank, including three, is that one orientation is locally pair-covered in the exact cofinal finite sense above, not merely that the whole infinite H has no universal pair. The latter alone need not supply finite hulls (e.g. in a triple system with uniquely determined pair-completions, a finite subset may generate an infinite closure). A proof that simply assumes infinite H-freeness persists under union would be invalid.

No assertion is made here that every infinite triple system has the cofinal hull property. For example, a triple system with a globally universal pair of color 0 and a disjoint globally universal pair of color 1 cannot have it in either binary orientation. Whether essentiality alone suffices outside the finite-hull class is left open.

## Status and source scope

This is a complete solution of the unrestricted infinite-target induced-saturation classification for each rank r>=4, and of its multicolor analogue in those ranks. It answers the natural higher-arity extension of the final infinite-graph question of Bonamy et al., *Infinite induced-saturated graphs*, Section 8, DOI 10.4153/S0008414X26102132 (2026). The finite-hypergraph Conjecture 8.5 was already resolved independently in this repository; the higher-arity infinite-target question is a companion, not a second count of that finite original. The finite pair-covered orientation is credited to the preceding finite proof; the cofinal finite-hull transfer and sharp infinite-target thresholds are the present contribution. Independent mathematical and scoped priority review requested.
