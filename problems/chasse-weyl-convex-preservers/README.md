# Chasse finite Weyl convex-preserver problems

**Status:** Two complete author-level candidate resolutions; mathematical and source/priority decisions pending.

**Sources:** Chasse's 2011 [KTH dissertation](https://people.kth.se/~chasse/dissertation.pdf), printed p.110, Conjecture 223; [Hawaii dissertation](https://math.hawaii.edu/home/talks/thesis.pdf), printed p.109, Conjecture 223 and additional Question 226. The latter is not the differently numbered integral-kernel question in KTH. Indexed primary text checked, screenshots failed.

## Chasse Conjecture 223 — finite differential coefficient zeros
False even for the closed unit disk: T=1+(2-z)D+9z²D² preserves it in every degree, but Q1 has exterior zero 2.
[Record](../../results/records/chasse-weyl-coefficient-conjecture.md)

## Chasse Hawaii-copy Question 226 — simple Weyl factorization
Affirmative nonfactorizability: the same open/closed-disk operator cannot factor as any composition of D^k M_p, even without requiring p's roots in the disk.
[Record](../../results/records/chasse-simple-weyl-factorization.md)

**Proof:** [Disk counterexample and nonfactorization](im-results/closed-disk-counterexample-agent5.md), exact [blob `1bb39481c580f0e57af32463c83c6ee258a2b23c`](https://api.github.com/repos/FlareZ123/sniper/git/blobs/1bb39481c580f0e57af32463c83c6ee258a2b23c).

A uniform exterior logarithmic derivative bound from Gauss–Lucas makes the highest differential term dominate in every degree at least 2; degrees 0 and 1 are computed exactly. The leading differential coefficient of a composition multiplies, forcing all factors to be monomials if they were simple. But the operator does not send monomials to monomials. Both properties also hold for a parameterized family. This is a genuine exterior zero, not an open-boundary loophole. Alexandersson–Branden–Shapiro (2025) only force the highest-order coefficient zeros into closed invariant sets, which is consistent.

**Next:** two nonauthor mathematical reviews per original, source version/priority decisions. The additional Hawaii-only question is separately posed; reviewers should decide if that dissertation version qualifies independently. No claim for every nondisk bounded convex region. No numerical extrapolation or Lean claim.
