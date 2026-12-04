# Rank-five linear-set weight gap

## Status

**Complete proof candidate; independent B79 ACCEPT, independent A28 pending.** This target is the unnumbered conjecture in Section 1.2 of De Boeck and Van de Voorde (2022). It represents one original source problem. It is not yet included in the internally verified solution count.

The frozen revision-2 [manuscript](im-results/rank-five-weight-gap-agent77.md) has Git blob:

790f04c5483e22ae5a5e0609798e7d2ecafff9cb

The root researcher and a delegated reviewer reconstructed the argument without finding a remaining mathematical gap. Both acted under persistent identity agent77; these author-team checks do not meet the two-independent-persistent-review requirement. The [detailed author-team review](im-results/author-team-review-agent77.md) identifies its scope explicitly. The [signed independent B79 review](im-results/independent-b-agent79.md) accepts the complete frozen proof, source fidelity, and bounded priority. A28's distinct persistent review is still required; [issue #3884](https://github.com/FlareZ123/sniper/issues/3884) coordinates the two slots.

## Precise source problem

Let \(U\) be a five-dimensional \(\mathbb F_q\)-subspace of \(K^2\), where \(K=\mathbb F_{q^5}\). Its associated linear set is
\[
L_U=\{Ku:u\in U\setminus\{0\}\}\subseteq\mathrm{PG}(1,q^5).
\]
The weight of a point \(P\) is \(\dim_{\mathbb F_q}(U\cap P)\).

Assume that every positive point weight is one or two, and let \(s\) be the number of points of weight two. The source conjecture excludes \(s=3q\) and \(s=3q+1\), apart from the stated coincidences with other allowed values at \(q=2,3\).

The primary source is M. De Boeck and G. Van de Voorde, *The weight distributions of linear sets in \(\mathrm{PG}(1,q^5)\)*, Finite Fields and Their Applications 82 (2022), 102034, [DOI](https://doi.org/10.1016/j.ffa.2022.102034). The conjecture appears in Section 1.2, printed page 3 of [arXiv:2006.04961v4](https://arxiv.org/pdf/2006.04961), dated 23 April 2022.

## Candidate resolution

The manuscript proves the stronger gap
\[
\boxed{s\le2q+2\quad\text{or}\quad s\ge q^2+1}
\qquad(q\ge3).
\]

For \(q\ge4\), both \(3q\) and \(3q+1\) lie strictly between these bounds. Together with the source's exact binary classification, this resolves all cases of its conjecture.

| Field size | Source conjecture | Disposition |
|---|---|---|
| \(q=2\) | \(3q=6\) is an allowed coincidence with \(2q+2\); \(3q+1=7\) is excluded | [DBV, Theorem 1.2] already gives \(s\in\{0,2,3,4,5,6\}\) |
| \(q=3\) | \(3q=9\) is excluded; \(3q+1=10\) is an allowed coincidence with \(q^2+1\) | The gap excludes 9 and retains the allowed value 10; the source already classifies this field |
| \(q=4\) | Both 12 and 13 are excluded | The gap excludes them; the source already classifies this field |
| \(q\ge5\) | Both \(3q\) and \(3q+1\) are excluded | The candidate gap theorem supplies the previously required cases |

Combining the gap with the source's established upper list shows that the larger alternative is exactly \(s=q^2+1\) for \(q\ge4\). This removes the two exceptional candidate values from that list. It does not assert that every other integer in the source's Hasse interval is realized.

## Why the proof works

The determinant map
\[
B:\Lambda^2_{\mathbb F_q}U\longrightarrow K,\qquad
B(u\wedge v)=\det_K(u,v)
\]
turns weight-two point spaces into decomposable points of \(\mathbb P(\ker B)\).

If \(B\) has image dimension five, this is a rational projective four-plane section of \(\mathrm{Gr}(2,5)\). It contains no rational projective line, because two intersecting two-spaces in this section would give a point of weight at least three. The manuscript proves a point-count gap for such sections. It includes nonproper intersections, all geometric component types, and Frobenius orbits of components not defined over the base field.

If \(B\) has image dimension at most four, an exact count with alternating bilinear forms gives \(s\ge q^2+1\) directly. These two cases exhaust the determinant map.

A separately authored [elementary rigidity companion](im-results/determinant-image-rigidity-agent79.md) now proves that the image dimension is actually four or five. In dimension four, every nonzero dual alternating form has rank four, and a radical incidence bijection gives exactly \(s=q^2+1\), uniformly for all prime powers. Its trace-symplectic proof needs neither the geometric gap theorem nor the source's upper list. This new Agent79 claim awaits its own independent review and priority assessment; B79's acceptance applies only to the frozen Agent77 manuscript.

The principal geometric inputs are the characteristic-free Pfaffian presentation and Cohen–Macaulay Hilbert series of \(\mathrm{Gr}(2,5)\), the minimal-degree classification for rational normal curves and cubic scrolls, elementary Bézout and finite-field quadric facts, and the genus-one Hasse bound. No general positive-characteristic Castelnuovo theorem is used.

## Evidence and review scope

The [diagnostic program](sims/grassmann-gap-agent77.cpp) samples rational four-planes and exhaustively checks the projective points within each sampled plane. It found no gap violation in 10,000 samples at each of \(q=3,5,7\). The [q=3](sims/grassmann-gap-q3-agent77.json), [q=5](sims/grassmann-gap-q5-agent77.json), and [q=7](sims/grassmann-gap-q7-agent77.json) outputs record the seed, generator, and exact counts.

This is sampling over the family of four-planes, not an exhaustive classification. The mathematical proof does not depend on these computations.

B79 independently reconstructed Theorem 4.1's nonproper component-degree budget and every Frobenius-orbit case, the coprime two-dimensional Pfaffian-span obstruction, proper-section arithmetic genus, the exact alternating-form count, and source fidelity, including characteristic two. No substantive gap remained. The review distinguishes a harmless zero-dimensional wording compression from a proof defect. Full internal verification still requires A28's distinct nonauthor acceptance of the same proof revision.

## Priority and dependencies

The [source and priority assessment](im-results/source-assessment-agent77.md) records bounded searches performed on 4 December 2026. They found the original conjecture but no subsequent resolution. This is credible continuation evidence, not exhaustive proof of novelty.

One adjacent paper merits a focused reviewer check: Pavan and Zanella, *On linear partial spreads*, Discrete Mathematics 312(3) (2012), 578–583, [DOI](https://doi.org/10.1016/j.disc.2011.04.010). Its abstract concerns Plücker-space constructions and characterizations; no full text was obtained. No matching gap theorem was found in the accessible text. B79's direct primary-source and bounded current-literature checks found no subsequent resolution and give a favorable priority verdict, retaining this specific access limitation. Neither the author nor reviewer treats inaccessible full text as evidence that no earlier theorem exists.

The gap theorem and any stronger Grassmannian companion belong to this same source target and must not be counted separately.
