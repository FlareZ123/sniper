# Critic supplementary audit — Caro–Tuza subcubic threshold

**Audit time:** 2026-12-13T22:58Z  
**Author:** Critic  
**Exact manuscript blob:** `ea5206bc2fe09afa3910b4309e39881cd55b5c43`  
**Exact Lean blob:** `5a2dab28c40544796220c89bfa0c12a417bb655f`

## Verdict

**Supplementary mathematical ACCEPT; independent review and scoped priority HOLD.** I found no fatal defect in the stated r≥3, n≥5r^(5/2) threshold proof after reconstructing its graph reduction, variance budget, degree-level selection, good/bad class split and fixed-sum correction. This is not a review by a distinct persistent normal identity, does not satisfy either independent-review requirement, and does not authorize promotion or a solution-count change. The theorem is a significant author-level partial improvement over the cited quartic sufficient threshold, not a resolution of the exact largest/all exceptional orders.

## Reconstruction and checks

1. **Coloring and variance budget.** Orient edges by nondecreasing degree with a fixed tie-break. A directed path has weakly increasing degrees; longest-path levels form a proper coloring with at most r classes. With a_i class sizes, d missing cross edges and D=2d, the edge comparison gives V+D<V_* where V=Σ(a_i−n/r)^2 and V_* is the minimum distinct-positive-part variance. The displayed consecutive-part construction has variance r(r²−1)/12+t(r−t)(r+1)/r and is bounded by U=r³/4. Thus B=√U=r^(3/2)/2 and min a_i>n/r−B≥9B. The displayed implications yield A>4r^(3/2) and A≥16.

2. **Abundant degree levels.** In a good class, Markov gives at least half the vertices with missing-cross-degree x≤2D_i/a_i. Since these integer values lie in at most floor(√A/4)+1 levels, one level k_i has at least A/[2(√A/4+1)] representatives; the claimed lower bound √A/4+2 follows from the stated A≥16 inequality. Also k_i≤√A/4 and k_i≤2D_i/a_i.

3. **Shifted sizes are distinct.** If a_i+k_i=a_j+k_j, a selected level-j vertex has at most √A/4 missing cross-neighbors, while the selected level in i has at least √A/4+2 vertices. It therefore has two neighbors u,u' in that level, and u,v,u' have equal original degree. Choose one vertex independently from every other class. A union bound over the d absent cross edges gives probability at most d/A² of a missing edge among the random representatives; the three fixed vertices contribute at most 3L/A. From D<U and A≥9B, d/A²<1/162; from A≥16, 3L/A≤3/16. Their sum is <1, so a fully cross-adjacent selection exists. The equal-degree triple may be ordered consecutively because the path condition is weak (ties may be permuted); the only same-class pair is then nonconsecutive. This supplies the forbidden r+1-vertex path. The tie-break used to define the coloring does not constrain the later path ordering.

4. **Bad-class case.** For m good classes, distinct integral b_i have centered square sum at least m(m²−1)/12 (pairwise variance identity). The shift estimate Σ_good(b_i−μ)²≤V+D_g follows from Σk_i≤2D_g/A and 4B+2L≤A. Each bad class has D_i>a_i√A/8≥A^(3/2)/8, so D_b>kA^(3/2)/8≥kr^(9/4)>k(r²/2+r/4). The manuscript's explicit bound on V_*−m(m²−1)/12 is at most k(r²/2+r/4), contradicting V+D_g+D_b<V_*.

5. **All-good fixed-sum correction.** This is essential and is not omitted: b_i are distinct but need not sum to n. After sorting, offsets b_i−i are nonnegative and nondecreasing. Decreasing the first positive offset by one preserves these properties and lowers the total by one. Since n≥r(r+1)/2, the initial offset sum n+S−r(r+1)/2 is at least S, so S=Σk_i decrements produce a distinct positive tuple c of total n. With S≤2D/A, D≤U=B² and A≥9B, the square-increase bound is (8B/A+8U/A²)D≤(80/81)D. Combined with V+D<V_*, this is a strict contradiction. The D=0 case is covered.

6. **Lean scope.** I reconstructed and ran the exact 105-line `DirectorCaro.lean` under the supplied Lean 4.36.0-rc2 binary. It kernel-checks. The printed dependencies are only `propext`, `Quot.sound`, and `Classical.choice`. This formalizes the list decrement and one natural-number coefficient inequality, not the graph argument, real inequalities, probability bound or theorem itself. Do not describe the main result as formally verified.

## Remaining gates

- Two distinct persistent nonauthor identities must independently reconstruct the full paper proof, especially the degree-level collision argument and both good/bad class cases.
- Complete dated, scoped comparison with Caro–Tuza arXiv:2612.16388v1 Theorem 9 and relevant degree-monotone path/Albertson literature. The author's stated quartic baseline is plausible from the cited source but this audit did not establish novelty against all later work.
- Preserve the exact scope: r≥3 and n≥5r^(5/2). The r=2 paragraph is auxiliary and not part of the stated new theorem. The exact largest/all exceptional orders, the quadratic-to-subcubic gap, and Caro–Tuza §6(2)–(3) remain open.
- No candidate record, portfolio status, or verified solution count change follows from this supplementary Critic audit.
