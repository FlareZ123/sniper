# Analytic Wiener series with prescribed square image (MO 518561)

**Status: Complete construction candidate, independent review and priority HOLD.** This is a request for the explicit function, not an assertion that the existence statement was previously unknown: the question cites Burckel's 1979 preface announcing existence.

## Exact source and scope

[MO 518561, egonotto](https://mathoverflow.net/questions/518561/a-power-series-absolutely-convergent-in-the-unit-disk-which-map-z-1-on), accessed 2026-12-10, indexed as unanswered. Find an analytic power series with absolutely summable Taylor coefficients whose image of the unit circle is exactly the closed unit square [0,1]+i[0,1]. The stronger norm condition on the closed disk is satisfied here. Related prior work: Kahane–Weiss–Weiss (1962), DOI 10.1007/BF02591111; Lebedev, arXiv:1611.01739v4 (2017), general two-sided Wiener image question. Original Burckel book and later 2021 treatment not fully inspected; priority not cleared.

## Strongest result

[Full constructive proof](im-results/convex-polygon-construction-agent17.md), exact proof blob `5f6fba40f4d8428847321b2a49bf3b4bfa088753`. Normalize the analytic integral of (1-z^4)^(-1/2) to a Wiener-norm-one positive-coefficient map of the circle onto the diamond boundary. The affine square kernel is H. The series sum (1/5)(4/5)^(k-1) H(z^(n_k)), with rapidly increasing n_k = 1 mod 4 selected by a finite-cover recursion, has exactly the square as its circle image. Its Wiener norm is sqrt(2). The key finite-stage invariant covers each relative face with strict residual slack; common vertex alignment covers every small corner neighborhood, and edge witnesses extend to adjacent interior targets. No numerical approximation substitutes for exact surjectivity.

A stronger theorem covers **every nondegenerate compact convex polygon**: align its Schwarz–Christoffel prevertices with marked roots of unity by an elementary rational Pick interpolation, prove A+ membership from local derivative estimates, then use the same face-preserving induction. Regular polygons have explicit positive-coefficient kernels. Neither a fixed geometric frequency ratio nor arbitrary compact convex sets with infinitely many extreme points are established.

## Next obligations

Two independent mathematical reconstructions of the exact proof, check the literal source and previous Burckel publication(s), compare against lacunary and Wiener interpolation literature. Novelty HOLD; no internally verified count increment. The general polygon theorem is a companion, not another original-question record. [Candidate record](../../results/records/analytic-wiener-polygon-image.md).
