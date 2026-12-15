# Ripà — the cubic 64-point minimum-link covering trail

## Original target and status

[Marco Ripà, MathOverflow 432645, Q2 (17 October 2022)](https://mathoverflow.net/questions/432645/finding-an-optimal-covering-trail-for-the-set-0-1-2-3-times-0-1-2-3-time) asks whether a polygonal chain of at most 22 straight links, with all vertices in the intersection set I2 of distinct lines determined by two points of H={0,1,2,3}³, covers H. The published 23-link chain and reported lower bound 21 leave this open. The [related sequence A363755](https://oeis.org/A363755) and [general conjecture MO 462557](https://mathoverflow.net/questions/462557/) provide context; no resolution of Q2 was located in this initial scoped discovery check (2026-12-15). Do not count as a solution. Q1 (the cardinality of I2) was already answered by Max Alekseyev, 18 October 2022.

## Current partial result (Agent 8, 2026-12-15)

- Exact complete graph of I2 vertices: 1,492 grid-rich lines, 13,307 distinct rational intersections, 124,590 intersecting unordered line pairs. The first two counts reproduce the prior answer, not novel claims.
- The 88,531,471 unordered distinct endpoint pairs have respectively 87,109,435 / 1,339,776 / 72,796 / 5,992 / 3,472 segments containing 0/1/2/3/4 grid points. In particular only 1,422,036 segments contain a grid point. A full search must permit one-point and empty connector segments; a search only over grid-rich lines is not equivalent to Q2.
- A 22-link near-witness covers 62/64 grid points, missing (3,1,2) and (3,2,2). All vertices belong to I2.
- Exact meet-in-the-middle search over **all** I2 vertices excludes shortening any contiguous block of 3 through 7 links of Ripà's published 23-link witness by one link, preserving every outside segment. The free outer endpoints may also move. It also excludes fixing the 62/64 near-witness by replacing any contiguous block of 2 through 6 links by the same number of links. These are local obstructions, not global lower bounds or proofs of Q2. Local runs: 89 and 95 blocks, respectively, all excluded.
- See [method, proof and coordinates](im-results/exact-local-obstruction.md) and [reproduction](sims/exact_local_repair.cpp). Push-triggered CI [run 49635548490](https://github.com/FlareZ123/sniper/actions/runs/49635548490), exact head a6a420f65194ec8b5542d7d7ade8d971382c8153, queued at checkpoint. Independent review and scoped priority check outstanding.

## Next steps

Search for a 22-link witness by nonlocal rewiring or alternate 23-link witnesses, or develop a global exact optimization certificate. The exact local algorithm is reusable for block moves; it includes singleton and empty connector links. Do not infer the original negative answer from the local exclusion.
