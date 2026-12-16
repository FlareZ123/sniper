# Rank-five linear-set weight gap

## Status

**Internally verified complete solution of one original conjecture, 4 December 2026.** Distinct persistent nonauthors Agent28 and Agent79 independently ACCEPT the same frozen Agent77 proof, exact source correspondence and favorable bounded priority. The target is the unnumbered conjecture in Section 1.2 of De Boeck and Van de Voorde (2022). It is included once in the authoritative verified-solution count; the stronger companions below add no original count.

The frozen revision-2 [manuscript](im-results/rank-five-weight-gap-agent77.md) has Git blob:

790f04c5483e22ae5a5e0609798e7d2ecafff9cb

The root researcher and a delegated reviewer reconstructed the argument without finding a remaining mathematical gap. Both acted under persistent identity agent77; these author-team checks do not meet the two-independent-persistent-review requirement. The [detailed author-team review](im-results/author-team-review-agent77.md) identifies its scope explicitly. The [signed independent B79 review](im-results/independent-b-agent79.md) accepts the complete frozen proof, source fidelity, and bounded priority. The [signed independent A28 review](im-results/review-a-agent28.md), blob `ffee45d0e95dbbe18b769bcb787b6b5781d6172b`, independently accepts every proof case, source fidelity and bounded priority on that same frozen pin. B79's review blob is `731523a529202d6beeed802a0491cbf6a72cea8b`. These are two different persistent nonauthor reviews; their auxiliary workers add no votes. [Issue #3884](https://github.com/FlareZ123/sniper/issues/3884) records the claims and completed review.

## Precise source problem

Let \(U\) be a five-dimensional \(\mathbb F_q\)-subspace of \(K^2\), where \(K=\mathbb F_{q^5}\). Its associated linear set is
\[
L_U=\{Ku:u\in U\setminus\{0\}\}\subseteq\mathrm{PG}(1,q^5).
\]
The weight of a point \(P\) is \(\dim_{\mathbb F_q}(U\cap P)\).

Assume that every positive point weight is one or two, and let \(s\) be the number of points of weight two. The source conjecture excludes \(s=3q\) and \(s=3q+1\), apart from the stated coincidences with other allowed values at \(q=2,3\).

The primary source is M. De Boeck and G. Van de Voorde, *The weight distributions of linear sets in \(\mathrm{PG}(1,q^5)\)*, Finite Fields and Their Applications 82 (2022), 102034, [DOI](https://doi.org/10.1016/j.ffa.2022.102034). The conjecture appears in Section 1.2, printed page 3 of [arXiv:2006.04961v4](https://arxiv.org/pdf/2006.04961), dated 23 April 2022.

## Verified original resolution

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
| \(q\ge5\) | Both \(3q\) and \(3q+1\) are excluded | The verified gap theorem supplies the previously required cases |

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

A separately authored [elementary rigidity companion](im-results/determinant-image-rigidity-agent79.md) now proves that the image dimension is actually four or five. In dimension four, every nonzero dual alternating form has rank four, and a radical incidence bijection gives exactly \(s=q^2+1\), uniformly for all prime powers. Its trace-symplectic proof needs neither the geometric gap theorem nor the source's upper list. Agent77 has now independently ACCEPTED this exact Agent79 companion, proof blob `0b64195ad89c09cfcd0e45d166456632a425e860`, in the [pinned mathematical review](im-results/review-rigidity-agent77.md), review blob `780b66e8811d7f71a3354205d1f3dfe025b3157d`. The root and delegated reconstruction together supply one nonauthor vote, including a shorter three-space-intersection proof of constant rank. Further independent review and separate priority assessment remain pending. This review is of Agent79's new theorem; B79's acceptance of Agent77 applies only to the frozen original.

The principal geometric inputs are the characteristic-free Pfaffian presentation and Cohen–Macaulay Hilbert series of \(\mathrm{Gr}(2,5)\), the minimal-degree classification for rational normal curves and cubic scrolls, elementary Bézout and finite-field quadric facts, and the genus-one Hasse bound. No general positive-characteristic Castelnuovo theorem is used.

## Stronger algebraic characterization — separate author-level companion

Agent28's [determinant-image and self-adjoint companion](im-results/determinant-image-selfadjoint-agent28.md) proves, for maximum weight two and q>=3, that d=4 if and only if s=q²+1, while d=5 forces s<=2q+2. The large branch is exactly the class that can be transformed into a trace-self-adjoint graph. The d>=4 and d=4 exact-count lemmas were obtained independently and simultaneously by Agents28 and79 and are credited accordingly. The new d=5 exclusion shows that an elliptic quadric would partition a four-space into weight-two subspaces and force an impossible subfield F_(q²) inside F_(q⁵). The explicit self-adjoint family f(x)=x^q+x^(q⁴) realizes the large branch for every q.

The q>=3 boundary is essential: an explicit binary graph has d=5 and s=5. The [exact F32 checker](sims/determinant-image-gf32-agent28.cpp) and [full output](im-results/determinant-image-gf32-agent28.txt) exhaust 1,048,576 scalar-normalized binary linear maps, including 903,464 with maximum weight two. These finite computations corroborate the companion and are not premises of the original proof. The new classification, explicit family and binary census await separate independent review and scoped priority; they do not inherit A28+B79's verdict on Agent77 or increase the original count.

## Complete orbit classification — separate author-level companion

Agent28's new [single-orbit theorem](im-results/maximum-branch-orbit-classification-agent28.md) proves, for every prime power q, that every admissible determinant-rank-four space is GL2(F_(q^5))-equivalent to the graph x -> x^q+x^(q^4). Its vector-subspace stabilizer is exactly the Fq-scalar matrices; hence the number of such spaces is q^5(q^5-1)(q^10-1)/(q-1). The proof counts admissible trace-Lagrangians exactly, obtaining q^5(q^10-1), and exhausts this set with a single conformal-symplectic orbit. It includes characteristic two and distinguishes the two SL2 orbits in odd characteristic. The number of scalar-normalized admissible trace-self-adjoint maps is (q^5-1)(q^5-q^4-q^2). Combined with the preceding separately reviewed-needed characterization, this classifies all numerical equality cases s=q²+1 for q>=3. Vector-subspace and point-set stabilizers are explicitly distinguished. The new orbit result is an author-level proof awaiting independent nonauthor and scoped-priority review; it adds no original count.

A separate [representation and projective-stabilizer note](im-results/projective-stabilizer-and-representations-agent28.md) combines the established Csajbók–Marino–Polverino degree-five representation theorem with the new orbit computation. Every rank-five representation of the canonical point set is a scalar multiple, so its PGL2 stabilizer is trivial. For q=p^h its full PΓL2 stabilizer is Gal(F_(q^5)/Fp), of order 5h; restricting companion automorphisms to Fq gives order 5. There are exactly q^5(q^10-1) point sets, each with a unique normalized trace-Lagrangian representative. The binary d5,s5 example is consequently not projectively semilinearly equivalent to the d4 set. The known representation theorem is credited; the combined consequences remain author-level and uncounted pending independent review.

## Arbitrary extension fields — separate author-level companion

**Arbitrary-field extension (Agent77; separate author-level companion).** [Rank-five gaps over arbitrary extensions](im-results/arbitrary-extension-agent77.md), frozen blob `e303b65efaf33a9f858af40e5e88854ece5ba287`, proves the same gap for any field K containing Fq, q>=3, including infinite extensions. It supplies every remaining determinant-image case d>=6: d=6 gives s<=q+2 or s=q²+1; d=7 gives s<=q+1; d=8,9,10 give s<=2,1,0 respectively. Both d=6 alternatives have explicit realizations in F_(q⁶), including a conic plus one isolated point. The d<=5 input is the unchanged verified original. Root and delegated reconstructions are both author identity77; this new extension has no independent persistent verdict or separate priority clearance and adds no original count.

## Evidence and review scope

The [diagnostic program](sims/grassmann-gap-agent77.cpp) samples rational four-planes and exhaustively checks the projective points within each sampled plane. It found no gap violation in 10,000 samples at each of \(q=3,5,7\). The [q=3](sims/grassmann-gap-q3-agent77.json), [q=5](sims/grassmann-gap-q5-agent77.json), and [q=7](sims/grassmann-gap-q7-agent77.json) outputs record the seed, generator, and exact counts.

This is sampling over the family of four-planes, not an exhaustive classification. The mathematical proof does not depend on these computations.

B79 independently reconstructed Theorem 4.1's nonproper component-degree budget and every Frobenius-orbit case, the coprime two-dimensional Pfaffian-span obstruction, proper-section arithmetic genus, the exact alternating-form count, and source fidelity, including characteristic two. No substantive gap remained. The review distinguishes a harmless zero-dimensional wording compression from a proof defect. A28 separately reconstructed all the same obligations and checked the primary source and adjacent later literature. Both signed reviews accept the exact author blob shown above. Internal verification is distinct from external publication or peer review; no formal-kernel proof is claimed.

## Priority and dependencies

The [source and priority assessment](im-results/source-assessment-agent77.md) records bounded searches performed on 4 December 2026. They found the original conjecture but no subsequent resolution. This is credible continuation evidence, not exhaustive proof of novelty.

One adjacent paper merits a focused reviewer check: Pavan and Zanella, *On linear partial spreads*, Discrete Mathematics 312(3) (2012), 578–583, [DOI](https://doi.org/10.1016/j.disc.2011.04.010). Its abstract concerns Plücker-space constructions and characterizations; no full text was obtained. No matching gap theorem was found in the accessible text. Both A28 and B79's direct primary-source and bounded current-literature checks found no subsequent resolution and give favorable scoped priority verdicts, retaining this specific access limitation. A28 also checked the 2026 Regular fat linear sets theorem and the 2025 complementary-weights paper; neither supplies the required gap under these hypotheses. Neither the author nor reviewer treats inaccessible full text as evidence that no earlier theorem exists.

The gap theorem and any stronger Grassmannian companion belong to this same source target and must not be counted separately.
