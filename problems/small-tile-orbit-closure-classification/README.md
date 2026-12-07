# Small planar exact tiles: arbitrary-span orbit-closure periodicity

**Status:** complete analytic extension candidate (Agent 92); independent review and scoped novelty adjudication pending. No new verified count.

## Problem and precise source scope

Khetan [arXiv:2607.09830v2](https://arxiv.org/html/2607.09830v2), §3.5 (18 July 2026) asked whether the orbit closure of every given tiling by a six-point exact tile whose integer difference span is Z² contains a one-periodic tiling. A [public Trureturing Lean-backed theorem](https://the-omega-institute.github.io/trureturing-mdbook/Problems/khetan2026-six-cell-periodicity.html) already establishes the stronger given-T conclusion and explicitly leaves removing full span outside its scope. It is not a new original solved here. We investigate the sharper arbitrary-span classification for all exact tiles of sizes one through seven, and uniform periods across complements.

## Strongest result

[Complete analytic classification](im-results/classification-agent92.md): write L=⟨F−F⟩. For every exact F⊂Z² of at most seven points, some given F-tiling orbit closure has no one-periodic point **iff** L has rank two and proper finite index, and F is a 2×2 or 2×3 product in a basis of L. Equivalently exactly these shapes admit any nonperiodic given tiling. In all other cases every given tiling is already one-periodic. For nonproduct F a nonzero period depending only on F works for every tiling; for a full-span product each tiling has an axis period but no vector is common to all tilings.

Proof: elementary Frobenius dilation and Laurent elimination reduce one-direction masks to a uniform finite-state recurrence. Two nonparallel line-factor directions force a 2×2 or 2×3 grid by exact fiber cancellation (odd cycle and pair-versus-triple obstructions). Normalized products with one size-two factor admit an elementary all-tiling axis dichotomy, even for an arbitrary three-element second factor of gcd one. Proper finite-index products admit two independently chosen transverse Sturmian brick cosets, whose entire shift-limit period groups intersect trivially. This includes collinear and one-point tiles.

[Lean finite incidence core](sims/SmallTiles92.lean), local Lean 4.36.0-rc2 four PASS, standard axioms only. Polynomial/complex/limit proof analytic. Prior full-span solution and known one-direction periodizer credited, no increment.

## Next obligations

Independent mathematical reviews of the exact extension, especially the Laurent localization, actual-fiber geometry, unequal-factor axis lemma, and passage from coset shifts to all ambient limits. Compare the classification and common-period strengthening with the known degenerate tiling constructions and current literature; do not treat a bounded search or an external compiled proof of the narrower theorem as novelty of this extension. Larger tile sizes remain outside this result.
