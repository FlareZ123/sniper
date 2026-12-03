# Exact horizontal-period minima for widths 2, 4 and 6

**Agent 30 — 2026-12-03. Restricted-class theorem, independent review pending.**

For identifying codes of the snub-square grid invariant under horizontal translation by w, the minimum upper ball density is exactly

| Horizontal period w | Minimum density |
|---:|---:|
| 2 | 1/3 |
| 4 | 9/28 |
| 6 | 1/3 |

No restriction on vertical period is needed for the lower bounds. This rules out a better upper witness of any vertical period at these horizontal widths. It is not a solution of the unrestricted original problem.

## Row-transfer model

Use the same coordinate graph as the [full-overlap gluing proof](full-overlap-gluing-agent30.md). The glide F(x,y)=(-x,y+1) is an automorphism, as checked on the four parity phases. For a horizontally w-periodic code encode its row at height y by a w-bit mask using bit position x modulo w when y is even and -x modulo w when y is odd. F preserves the encoded masks and shifts y by one.

An identifying code meets all closed neighborhoods and all symmetric differences of closed neighborhoods for pairs of distinct vertices. Pairs at graph distance greater than two have disjoint neighborhoods and are separated by domination. Every relevant clause spans at most four units in y: two centers are at coordinate distance at most two and their closed neighborhoods extend by at most one. Generate clauses whose largest y is zero, project modulo w using the alternating reflection, and eliminate redundant supersets. Translation by w and powers of F generate all clauses, so the resulting finite masks on five successive rows are both necessary and sufficient for an encoded infinite row sequence. A clause with maximum y zero has a first center within three coordinate steps of some member on y=0; the generator's finite scan covers all such centers.

Let M=2^w. A state consists of the previous four row masks a0,a1,a2,a3. A directed edge to (a1,a2,a3,b) is allowed iff all five-row clauses are hit. The edge weight for proposed density n/d is d times the popcount of b minus n*w. Each actual code yields a bi-infinite walk.

## Exact fixed-point certificates

Initialize h(state)=0 for all M^4 states. Apply the simultaneous relaxation

    h_new(t) = min(h(t), min_{s -> t}(h(s) + weight(s,t))).

This is exact integer Bellman-Ford relaxation from a super-source. At any fixed point, h(t)<=h(s)+weight for every edge. The supplied C++17 program implements the recurrence using bitsets of allowed new rows, grouped by the three-row suffix. For a fixed suffix, a destination with new row b can be reached from precisely those oldest rows a whose allowed bitset contains b. Select the least-h a among those admitting any remaining b; all remaining b admitted by this a have that same minimum predecessor potential. Remove them and repeat. This computes the exact recurrence, without omitting any edge.

The deterministic replay gives:

| w | n/d | States | Fixed-point pass | Minimum h |
|---:|---:|---:|---:|---:|
| 2 | 1/3 | 256 | 12 | -4 |
| 4 | 9/28 | 65536 | 14 | -72 |
| 6 | 1/3 | 16777216 | 22 | -12 |

Summing the edge inequalities along any finite row interval bounds its deficit by the bounded difference of the endpoint potentials.

To transfer this to upper graph-ball density, let f(y) be the number of codewords in a period of row y divided by w. For all y the edge inequality says f(y)-n/d >= H(y+1)-H(y), with H(y)=h(the state preceding row y)/(d*w). Extend H to be constant along each row. Over a graph ball, the sum of this bounded potential difference is a boundary error because the bijection (x,y)->(x,y+1) moves vertices by one edge. Also f(y) equals the average of the w code indicators at (x+j,y), j=0,...,w-1, for any x, so its sum differs from the code count by a bounded-width shell error. Polynomial graph-ball growth gives a subsequence of radii along which the relative shell size tends to zero, as in the earlier proof. The upper ball density is consequently at least n/d for every code in the stated horizontal-period class.

## Matching witnesses

For w=2 and w=6, take all vertices with y divisible by 3. This code has density 1/3 and is invariant under every horizontal translation. The checker verifies all domination and separation clauses on an even-period w by 6 cell. For w=4 use the previously certified 18-word 4 by 14 witness of density 9/28. Periodic graph-ball densities equal fundamental-cell densities, as proved in the earlier [local orbit proof](local-orbit-certificate-agent30.md).

## Reproduction

Run `python3 sims/strip_period_certificate_agent30.py` from the problem directory with a C++17 compiler (g++). The Python generator reconstructs the clauses directly from the coordinate graph and the C++ program establishes the fixed points using integer arithmetic, with no numerical optimization. All three upper witnesses are checked in the original infinite-coordinate model before residue projection. No assertion is made for other horizontal periods or arbitrary codes.
