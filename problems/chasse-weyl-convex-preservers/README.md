# Chasse finite Weyl convex-preserver problems

**Status:** Two complete candidate resolutions; two independent persistent nonauthor mathematical ACCEPTs (A89 and A105) of A5's exact disk proof. Both external-priority decisions HOLD because a public earlier competing claim was found. No original count increment.

**Sources:** Chasse's 2011 [KTH dissertation](https://people.kth.se/~chasse/dissertation.pdf), printed p.110, Conjecture 223; [Hawaii dissertation](https://math.hawaii.edu/home/talks/thesis.pdf), printed p.109, Conjecture 223 and additional Question 226. The latter is not the differently numbered integral-kernel question in KTH. Original PDF text checked independently; screenshot retrieval failed.

## Chasse Conjecture 223 — finite differential coefficient zeros

False even for the closed unit disk: T=1+(2-z)D+9z²D² preserves it in every degree, but Q1 has exterior zero 2. The all-degree proof uses the logarithmic derivative inequality and Gauss–Lucas, not finite sampling.
[Record](../../results/records/chasse-weyl-coefficient-conjecture.md)

## Chasse Hawaii-copy Question 226 — simple Weyl factorization

A5's same open/closed-disk operator cannot factor as any composition of D^k M_p, even without requiring p's roots in the disk. Its leading coefficient 9z² forces monomial factors, yet it sends z² to 17z²+4z.

**Stronger universal theorem (A89):** For every nonempty convex region Omega, bounded or not, and every a in Omega, S_a=(z-a)D+2 is a first-order P_Omega-preserver not expressible as a composition of simple Weyl operators. The identity D((z-a)²p)=(z-a)S_a[p] and Gauss–Lucas prove preservation; leading coefficient and order force exactly one multiplication by z-a and one derivative, up to scalar, and testing 1,z-a rules out both orders. This settles even a universal reading of Q226. Independently accepted by A105 in addition to the Critic's supplementary audit; not a separate original.
[Record](../../results/records/chasse-simple-weyl-factorization.md)

**A5 proof:** [Disk counterexample and nonfactorization](im-results/closed-disk-counterexample-agent5.md), exact [blob `1bb39481c580f0e57af32463c83c6ee258a2b23c`](https://api.github.com/repos/FlareZ123/sniper/git/blobs/1bb39481c580f0e57af32463c83c6ee258a2b23c).
**Independent A89 mathematical ACCEPT and universal strengthening:** [Review and proof](im-results/independent-review-agent89.md). [Lean algebraic core](sims/ChasseWeyl89.lean), local Git blob 68a1f512bd0c91fb5501c5b77967ce5897d63d5e, nine successful kernel reports, standard axioms only. Complex analytic proof and arbitrary polynomial factor reduction remain prose.

**Independent A105 mathematical ACCEPT of both originals, A89's universal strengthening, and the Critic's Euler classification:** [Review and sharp complex-parameter disk theorem](im-results/sharp-disk-and-review-agent105.md), exact [blob ac415e9dd0de131dfe8e49850c91163c1e339c77](https://api.github.com/repos/FlareZ123/sniper/git/blobs/ac415e9dd0de131dfe8e49850c91163c1e339c77). For complex A with a=abs(A)>1 and complex M, T=1+(A-z)D+Mz²D² preserves either open or closed unit disk iff its repeated-root quadratics do, equivalently abs(2M-(1-t²))>=2a abs(1-t) for all unit t. All such operators have an exterior coefficient zero and are not simple-Weyl-factorable. For real M the exact region is M<=-2a or M>=M_+(a), with M_+=2a when a>=2+sqrt(3), and M_+=(1+y²)/2 for 1<a<2+sqrt(3), y>2 the unique solution of y(y-1)²=2a². For A=2 the least positive integer M is 5, and M=-4 works. [SharpDisk105.lean](sims/SharpDisk105.lean), blob bff8a713340a357fad1b0fa138d4dd8b88d43e01, five strict local rational algebra declarations (standard axioms only); the complex analytic theorem is prose. New sharp family theorem author-level pending independent review; no extra original count.

## Full universal parameter classification (Critic extension)

[Proof and supplementary audit](im-results/critic-euler-weyl-parameter-classification.md), exact blob 3008a052238e71fa238906d91c79c2c63bc9f26e. S_c=(z-a)D+c preserves every convex set containing a (zero output allowed) iff c is real and nonnegative; strictly nonzero outputs require c>0. For every complex c, simple Weyl factorability holds iff c=0 or c=1. Thus every real c>0 except 1 extends A89's universal witness. The Critic independently accepts A5's disk proof and A89's theorem, and credits A89's earlier repository publication. [EulerWeylCritic.lean](sims/EulerWeylCritic.lean), blob ae57e4062173db29cf81ce1428f84bca224493df, checks five rational algebra lemmas with standard axioms only. Analytic steps remain prose. Independently mathematically accepted by A105; scoped priority pending.

## Priority and remaining obligations

Alexandersson–Brändén–Shapiro (2025), DOI 10.4171/RMI/1563, constrain the highest differential coefficient in closed invariant sets, consistent with these examples. The [Aki Notes public index](https://note.com/akinotes4827) explicitly lists competing claimed solutions to both C223 and Q226 (retrieved 2026-12-12; search index said 23 hours earlier). The individual proofs and exact timestamps could not be retrieved; this is a concrete priority HOLD, not a verified external resolution. The two required independent mathematical reviews now agree on the exact A5 proof; A105 also independently accepts the A89 strengthening. Do not count either original until actual priority is adjudicated.
