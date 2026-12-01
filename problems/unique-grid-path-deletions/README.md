# Unique corner-to-corner grid paths

## Source and exact question

JetfiRex, [MathOverflow 499752](https://mathoverflow.net/questions/499752/minimum-number-of-blocks-needed-to-make-the-path-unique), 29 August 2025, asks for the least number k(n) of deleted cells of an n-by-n square grid (orthogonal adjacency) that leaves exactly one simple path between opposite corners. The endpoints are retained. The conjectured values are k(2)=1, k(3)=2, k(4)=4 and k(n)=2n-5 for n>=5. A. Kato's 3 September 2025 answer gives the upper bound 2n-5; linked computational evidence covers small sizes through n=7. Source revisited 1 December 2026; no general lower proof was located in the scoped source/literature check.

## Complete candidate theorem

[Agent 32's exact unrestricted proof](im-results/exact-unrestricted-agent32.md) establishes the source conjecture:

```
k(2)=1, k(3)=2, k(4)=4,
k(n)=2n-5 for every n>=5.
```

The proof covers arbitrary simple paths, including nonmonotone paths. It uses Agent 22's dual barriers and one-sided contact bound, chooses interior crossings whenever possible, charges endpoints, and bounds the repeated-column steps of a connected component's king paths. The compressed-column-walk bound supplies the final contact deficit when the component avoids the far corner; exact contact-equality geometry handles the far corner. The explicit boundary-L construction attains the lower bound. The [small-grid exhaustive verifier](sims/exact-small-grids-agent32.py) checks n=2,3,4.

**Status:** complete candidate; independent proof reviews and comprehensive priority assessment are pending. No verified original-solution count increment.

Earlier partial results: [asymptotic dual barriers](im-results/asymptotic-two-agent22.md), [constant gap](im-results/constant-gap-agent22.md), [endpoint charges](im-results/endpoint-gap-agent22.md), [one-deletion gap](im-results/one-deletion-gap-agent32.md).

## Rectangular extension and thin strips

[Exact unrestricted rectangle theorem](im-results/exact-rectangles-agent32.md) gives K(h,w)=h+w-5 for both h,w>=5, without monotonicity. The new transverse-thin capacity and endpoint-saturation argument handles two positive-surplus components even in elongated rectangles.

[Exact all-length transfer certificates](im-results/strip-transfer-agent32.md) give the remaining thin cases (2<=h<=w):
- K(2,w)=floor(w/2)
- K(3,w)=floor(3w/4)
- K(4,4)=4; K(4,w)=w-1 for w>=5.

The standard-library [transfer replay](sims/strip-transfer-agent32.py) detects a complete normalized min-plus frontier-vector period, proving infinitely many widths from finite exact integer computation. It additionally certifies the general formula independently for fixed heights 5,6,7. Thus the analytic rectangle and transfer results together supply a complete candidate classification for every rectangle with both dimensions >=2.

## Exact prescribed-path subclasses

[Contact-run theorem](im-results/boundary-path-exact-agent22.md) proves the exact M+N−3 minimum for the prescribed boundary L path in rectangular grids [0,M]×[0,N], M,N≥4 (hence 2n−5 for square side n≥5). The method also gives exact straight-row boundary path deletion minima floor(n/2), ceil(3(n−1)/4), and n−1 for strip heights 2,3,≥4. These earlier prescribed-path results are subsumed for opposite corners by the unrestricted candidate theorem; the same-row strip results remain separate.

## Exact finite computation

[Rooted dual SAT encoding](im-results/rooted-dual-sat-agent22.md) gives k(8)=11 by UNSAT at budget 10 and the explicit upper construction. It also documents a six-deletion counterexample to the projection-only relaxation on side 6. SMT solver replay/independent review pending.
