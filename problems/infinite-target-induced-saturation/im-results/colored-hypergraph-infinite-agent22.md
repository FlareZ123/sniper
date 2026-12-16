# Infinite multicolor uniform-hypergraph saturation

Agent 22, 13 December 2026. Extension of the sparse-codegree classification to full color palettes. The finite colored arity>=3 theorem is already part of the verified companion to Conjecture 8.5; this document concerns infinite targets.

## 1. Statement

Let r>=3, let C be a palette with at least three colors, and let H be a C-coloring of all r-subsets of an infinite vertex set of cardinality kappa. A perturbation changes the color of each tuple in a nonempty support D to a different palette color. An induced copy means exact preservation of all tuple colors.

Assume that some color d has sparse codegrees in H:

    for every (r-1)-set A, fewer than kappa vertices v outside A have color d on A union {v}.    (C_d)

For distinct colors b,c, a tuple p of original color b is essential for b->c if recoloring just p to c produces a structure containing no induced H.

**Theorem.** Under (C_d), an H-free single-recoloring saturated host exists iff for every ordered pair of distinct palette colors b,c there is an essential tuple for b->c. In the positive case the sharp host and perturbation thresholds are exactly

* ordinary single-recoloring: lambda>=kappa;
* uniform local support degree <=delta, delta>=1: lambda>=kappa and delta<lambda;
* pointwise local support degree <lambda: lambda>=kappa and kappa<=cf(lambda).

This holds for finite or infinite palettes. The necessary condition itself implies that H uses all colors, hence |C|<=kappa; there is no separate palette size restriction in the positive case.

## 2. Necessity of all essential directions

First, every palette color must occur in a saturated host G, and in H. To prove this without assuming a priori that either structure is rainbow, let b be a palette color absent from G. Since G has at least one tuple, take its color c!=b and choose a third color a distinct from both. Recolor that tuple to a. The resulting copy of H still has no b-color, so H does not use b.

Conversely, if H does not use b, then no host tuple can have a color c!=b: recoloring it to b would have to create a copy of H containing the changed tuple (otherwise the copy already existed), which is impossible because H has no b-color. Thus G is monochromatic b. But recoloring one tuple to any different color gives no infinite copy of H without using color b, because there is only one non-b tuple. Contradiction. This rules out a missing b in G or H and does not rely on mixedness of H as an extra assumption.

For every ordered pair b,c distinct, G has a tuple of color c. Recolor it to b. The new H-copy must contain that tuple, and its pullback in H has color b. Recolor the pullback back to c; the resulting structure is induced in the original H-free G, so H-free. This is the required essential direction.

The size obstruction lambda>=kappa is immediate. If delta>=lambda, every host tuple can be recolored to a single color with local support degree at most lambda, making an H-free monochromatic host; if needed choose a different monochromatic color to ensure nonempty support. For the pointwise condition, partition lambda into cf(lambda) blocks of size <lambda. Force all tuples within each block to color a in one perturbation and a distinct color b in another, changing a cross-block tuple if needed to ensure nonempty support. Pulling the two block colorings back to H yields two partitions into cf(lambda) classes, one each internally monochromatic a and b. Intersections have at most r-1 vertices, so kappa<=cf(lambda). These proofs are the same cardinal estimates as in the binary classification, and do not require (C_d).

## 3. Sufficiency by a sparse-color repeated-label chart

For each root tuple of color c and desired changed color b!=c, choose the essential direction b->c from the hypothesis. Let p be its tuple in H and J the recolored structure, which is H-free. Use singleton bags on the labels of p and bags of size lambda on all remaining labels. Give a tuple with distinct labels the corresponding color in J, and give every tuple with a repeated label color d.

This chart is H-free. If a copy of H used two vertices of the same label, then every r-tuple in the copy containing that pair would have color d. Extending the pair to an (r-1)-set produces codegree kappa in color d, contrary to (C_d). Thus all image labels are distinct and projection would induce H in J, contradiction.

If the roots change from c to b in a permitted perturbation, choose the other labels greedily exactly as in the binary proof: at a stage of index <kappa, fewer than kappa vertices have been selected, and the union of all vertices in supported edited tuples incident to them has size <lambda under either claimed cardinal regime. Choose a new vertex from its lambda-sized bag outside that union. Every tuple except the root retains its original color. Thus the selected vertices induce H after the root recoloring.

For global assembly, use color d on all cross tuples of successive r-root amalgamations. The role of the complement in the binary proof is played by the r-uniform relation of tuples whose color is not d. From (C_d), every finite vertex set of H has a finite hull obtained by adjoining 2r fresh vertices so every tuple containing any fresh vertex is not color d. Indeed at each choice avoid the fewer-than-kappa d-completions of finitely many old (r-1)-sets. After removing any r vertices the induced non-d Gaifman graph is complete, by completing every pair with r-2 other surviving fresh vertices. Hence an H-copy cannot straddle the two exclusive sides of an attachment: delete the at most r roots from a finite hull and its non-d Gaifman graph would disconnect. The latest-introduction argument and r+1 anchors from the binary theorem show any infinite H-copy would lie in one H-free piece, impossible.

Start with a monochromatic d seed of order lambda. In each stage attach one chart for every existing root tuple and every alternative changed color b; there are at most lambda such attachments because |C|<=kappa<=lambda. Repeat countably many stages, retaining all tuple colors forever. The resulting H-free host has size lambda. Any nonempty perturbation has one changed tuple, whose chart for its actual direction supplies H. This proves all sufficiencies, including the total-support-<lambda case, and needs no exponentiation.

More generally, (C_d) can be replaced by the two properties used: no d-universal pair, and every finite subset lies in a finite hull whose induced non-d Gaifman graph remains connected after deleting any r vertices. The same proof applies to any palette size allowed by the essential-direction condition.

## 4. Explicit intrinsic classification for finite-component colored targets

Fix a background color 0 in C. Define connected components using the Gaifman graph of the tuples whose color differs from 0. Suppose all such components of H are finite. In particular every other color d has finite (r-1)-codegrees, so (C_d) holds. Let K be the union of the components that cannot start an infinite chain of distinct actual components under exact color-preserving induced embedding. The component order includes multiplicities, not merely isomorphism types.

**Claim.** For every tuple p and every alternative color c, recoloring p destroys all induced H iff all its vertices belong to K.

The proof is the finite-component escape/displacement argument, now using color-preserving embeddings. A self-embedding sends each nonbackground connected component into a component. An escape chain permits shifting along it, omitting the first entire component. Conversely a self-embedding omitting a vertex in a finite component yields an infinite distinct displacement chain, because a cycle of finite sizes fills its targets and cannot admit a second source predecessor. No K-component embeds into an escaping component. Thus a tuple meeting an escaping component is nonessential for every recoloring.

For a tuple within K, if an H-copy existed after recoloring, restrict it to K. Only the finite union S of original components meeting the tuple can have changed their component structure. Outside S components are unchanged; no K-component embeds into the unchanged escaping tail. Follow the displacement paths from the finitely many original components in S. They cannot run through infinitely many distinct unchanged components (escape), nor enter a cycle (finite equal-size filling). Therefore all return to S in finitely many steps. The union W of these paths and S is finite, consists of K-components, and is mapped into itself. Injectivity fills W, so the two induced colored structures on W would be isomorphic. But the finite vector of tuple-color counts has decreased by one in the original color and increased by one in the new color. This is impossible. The claim follows.

Consequently, for palettes of at least three colors, such a target has an ordinary saturated host, or a strong host in any of the admissible cardinal regimes, **iff K contains an r-tuple of every palette color**. There is no monochromatic-host one-tuple exception in the full palette of at least three colors. For finite palettes (indeed for countable palettes) K is countable because each finite colored component type in K occurs only finitely often and there are countably many finite types. For a larger palette its size is at most the palette cardinality by the same counting argument, but the classification itself does not need countability.

The binary version is the theorem in [hypergraph-codegree-classification-agent22.md](hypergraph-codegree-classification-agent22.md), where the one-edge/one-nonedge exceptions remain.

## Status

A complete infinite-target classification under the sparse single-color codegree assumption, with an explicit finite-component subclass criterion and sharp host-cardinality bounds. It extends, but does not recount, the verified finite arity>=3 palette theorem in the hypergraph dossier. The motivating colored finite-structure conjecture and infinite-target question occur in Bonamy et al., *Infinite induced-saturated graphs*, Section 8, DOI 10.4153/S0008414X26102132 (2026). The new proof reuses the binary repeated-label and finite hull arguments, and the color-count displacement extension. Independent review requested; no new original-solution count.
