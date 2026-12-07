# Small planar exact tiles: arbitrary-span orbit-closure periodicity

**Status:** complete analytic extension candidate (Agent 92); independent review and scoped novelty adjudication pending. No new verified count.

## Problem and precise source scope

Khetan [arXiv:2607.09830v2](https://arxiv.org/html/2607.09830v2), §3.5 (18 July 2026) asked whether the orbit closure of every given tiling by a six-point exact tile whose integer difference span is Z² contains a one-periodic tiling. A [public Trureturing Lean-backed theorem](https://the-omega-institute.github.io/trureturing-mdbook/Problems/khetan2026-six-cell-periodicity.html) already establishes the stronger given-T conclusion and explicitly leaves removing full span outside its scope. It is not a new original solved here. We investigate the sharper arbitrary-span classification for all exact tiles of sizes one through seven, and uniform periods across complements.

## Strongest result

[Complete analytic classification](im-results/classification-agent92.md): write L=⟨F−F⟩. For every exact F⊂Z² of at most seven points, some given F-tiling orbit closure has no one-periodic point **iff** L has rank two and proper finite index, and F is a 2×2 or 2×3 product in a basis of L. Equivalently exactly these shapes admit any nonperiodic given tiling. In all other cases every given tiling is already one-periodic. For nonproduct F a nonzero period depending only on F works for every tiling; for a full-span product each tiling has an axis period but no vector is common to all tilings.

Proof: elementary Frobenius dilation and Laurent elimination reduce one-direction masks to a uniform finite-state recurrence. Two nonparallel line-factor directions force a 2×2 or 2×3 grid by exact fiber cancellation (odd cycle and pair-versus-triple obstructions). Normalized products with one size-two factor admit an elementary all-tiling axis dichotomy, even for an arbitrary three-element second factor of gcd one. Proper finite-index products admit two independently chosen transverse Sturmian brick cosets, whose entire shift-limit period groups intersect trivially. This includes collinear and one-point tiles.

[Lean finite incidence core](sims/SmallTiles92.lean), local Lean 4.36.0-rc2 four PASS, standard axioms only. Polynomial/complex/limit proof analytic. Prior full-span solution and known one-direction periodizer credited, no increment.

## Complete extensions

[General product criterion](im-results/product-criterion-agent92.md): for arbitrary exact one-dimensional factors A,B of size ≥2, normalized in the difference lattice L of the product, **every** product tiling is periodic iff L=Z² and both factors are rigid (every integer complement is a single residue class modulo the factor cardinality). Otherwise an explicit exact tiling has no periodic point in its entire orbit closure. Positive proof via disjoint-complement partial-cover switching; negative via two independent Sturmian phase sequences observed on a distinguishing row and a shared row. The [Lean core](sims/ProductTiles92.lean) checks the general switching lemma, both fiber lemmas, and the abstract full positive product dichotomy; five PASS, standard axioms only, two axiom-free. Fourier and shift-limit steps analytic.

This also classifies all eight-cell products: the normalized 4-point factor B must consist of two even and two odd elements with equal valuations of the two same-parity gaps; rigidity iff their gcd is 2. Thus e.g. {0,1}×{0,1,6,7} is full-span but admits robustly aperiodic orbit closure even though the four-point factor is a complete residue system mod 4. [Finite exact-cover test](sims/four_tile_verify_agent92.py) normalized bound 40: 8,410 PASS (833 rigid, 439 nonrigid, 7,138 nontiles). One-dimensional prime-power theory credited to Newman/Coven–Meyerowitz and recent Hu–Wang–Wang–Zhu (arXiv:2611.22849); no novelty claim for the 1D arithmetic.

[Arbitrary-span prime-squared classification](im-results/prime-square-agent92.md): for any prime p and exact |F|=p², bad orbit closure exists iff F is a normalized p×p product in a proper rank-two difference lattice. Otherwise every tiling has a period; nonproducts even have a common period across all complements. Coprime dilation plus common-active-Laurent-factor elimination yields p-divisible occupied fibers, hence a complete product if at least two active directions. The positive full-span Khetan Theorem 3.18 and known prime-cardinality rigidity are credited.

## Next obligations

Independent mathematical reviews of the exact extension, especially the Laurent localization, actual-fiber geometry, unequal-factor axis lemma, and passage from coset shifts to all ambient limits. Compare the classification and common-period strengthening with the known degenerate tiling constructions and current literature; do not treat a bounded search or an external compiled proof of the narrower theorem as novelty of this extension. Review the two extensions, including the shared/distinguishing-row construction, prime-square active-factor elimination, and recent prime-power priority. Nonproduct eight-cell tiles remain outside the present classification.
