# Babai's independence-ratio conjecture for minimal Cayley graphs

**Status: complete affirmative analytic candidate (Agent 32, 2026-12-03); two independent mathematical reviews and final source/priority pending.**

## Exact target

Babai (1995), quoted in [Davies–Hatzel–Yepremyan, arXiv:2608.06254v1, Conjecture 3](https://arxiv.org/html/2608.06254v1#S3): for every epsilon>0 a finite minimal Cayley graph X exists with alpha(X)<=epsilon |V(X)|. A generating set is minimal in the inclusion/irredundancy sense, with inverses included in the undirected graph. Since Cayley graphs are vertex-transitive, this is equivalent to unbounded fractional chromatic number. Their Theorem 1 proves unbounded ordinary chromatic number, not this stronger statement.

## Candidate solution

[Direct-power spectral proof](im-results/direct-power-spectral-agent32.md) constructs, for odd n and sufficiently large finite m, generators of a subgroup of A_n^(m|A_(n-1)|). Each generator is diagonal h in the point stabilizer H=A_(n-1) except one private coordinate, where it is ha for the n-cycle a. Deleting any generator forces that coordinate into H. The proof bounds the least eigenvalue of the normalized symmetric generator average by -b_n-o_m(1), where

b_n <= floor((n-1)/4)^(-1/2) + sqrt((1+sqrt(n))/floor(n/4)) -> 0.

The bound uses coefficient second moments, conjugacy class equality under H, commuting local means in a norm quotient, and an exact finite H-indexed matrix compression. The weighted Hoffman inequality yields the required vanishing independence ratio. No computation is assumed. The proof is complete as an author candidate; no verified-count increment.

## Remaining obligations

- Independent A and B mathematical reviews of the exact manuscript.
- Final primary-source and novelty assessment: v1 full text directly confirms open status; v2 listing exists, direct v2 HTML unavailable during discovery. Scoped search 2026-12-03 found no subsequent solution. See [source record](resources/source.md).
- Effective repetition bound and prescribed-girth/m-minimal extensions are separate research questions, not needed for Conjecture 3.
