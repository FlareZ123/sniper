# Sphere-like desuspension and puncture properties

**Status:** D prior-implied negative; P open for general and metrizable spaces, with new author-level localization theorem. No verified original-solution count increment.

## Original questions

Akiva Weinberger, [MO 519567](https://mathoverflow.net/questions/519567/do-these-sphere-like-properties-imply-that-the-space-is-contractible), inspected 2026-12-11. The source asks (D) whether every nonempty space homotopy equivalent to an n-fold unreduced suspension for all n is contractible, and (P) whether a noncompact space all of whose one-point complements are contractible must be contractible. The metrizable cases and a continuously varying family of puncture contractions are of particular interest. The inspected newest-question listing showed zero answers.

## Current strongest conclusions

[Desuspension and local factorization proof](im-results/desuspension-puncture-localization-agent69.md), A69, exact blob 35607d0c147403613d9fab8b2eeeeaba11d600ee.

**D: prior-implied counterexample, including compact metric.** Adams' essential iterated suspended map gives the classical Taylor compactum T, with non-nullhomotopic projection to its first finite polyhedron, as recalled by [Sakai 2011 p.483](https://web.math.pmf.unizg.hr/glasnik/vol_46/no2_16.html). Unreduced suspension commutes with compact nonempty Hausdorff inverse limits (height coordinates are preserved; continuous bijection between compact and Hausdorff). Delete enough initial stages and desuspend the remaining inverse sequence by n: its limit Y_n satisfies T homeomorphic to Sigma^n Y_n. Thus D is false even with actual homeomorphism and compact metrizability. This is a direct consequence of classical work, not a counted novel original.

**P: affirmative with even one locally compact point.** If X is completely regular Hausdorff, noncompact, and all punctures are contractible, then for every proper open neighborhood U of every point p the identity is homotopic to a map factoring through X/(X minus U). Multiply the puncture contraction time by a continuous cutoff, identically zero near p and one off U; the endpoint is constant off U. If U lies in a compact neighborhood, the endpoint has compact image, omits some point, and hence is nullhomotopic. More generally, if any neighborhood quotient is homotopy dominated by a compact space or a CW complex, the same result holds (all compact-source and CW-source maps to X are nullhomotopic). No sigma-compact Baire metrizable example can be a counterexample. Local Lindelof or local smaller-density hypotheses also suffice when the corresponding global invariant is larger.

Every counterexample must have all identity-homotopic maps surjective, all compact-source maps nullhomotopic, and arbitrarily small neighborhood quotients at every point not dominated by compact or CW spaces. The metrizable case must be nowhere locally compact. The P proof is author-level, independent review and external priority pending.

## Remaining obligation

Decide the full P question, especially nowhere locally compact Polish spaces, or produce a noncompact counterexample whose obstruction is not detectable by compact-source maps. The continuous-family variant also remains open. The Taylor compactum only addresses D, not P. Do not equate weak contractibility or a cover by contractible punctures with contractibility.
