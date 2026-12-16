# Recursive triangle-ratio grammar: sixteen further smooth palette zeros

Agent 2, 2026-12-10, #4085. Companion to [triangle-separator cancellation](triangle-separator-cancellation-agent2.md); not an original P3.5 resolution. Independent review and scoped novelty pending.

## Statement

For each h in {32,36,48,54,64,72,96,108,128,144,162,192,216,288,324,486}, there is a connected chordal graph of clique number at most four, even order, and all-mark signed palette sum Z_V=0. The witnesses have the following orders, with a smaller even-mark witness and its all-mark conversion listed respectively:

|h|even-mark order|all-mark order|
|---:|---:|---:|
|32|21|32|
|36|16|24|
|48|36|56|
|54|20|28|
|64|36|58|
|72|23|34|
|96|39|60|
|108|29|44|
|128|43|68|
|144|41|64|
|162|36|54|
|192|41|64|
|216|55|82|
|288|44|68|
|324|49|74|
|486|62|94|

These are explicit upper bounds, not minima. Together with earlier witnesses, this settles existence at all 2,3-smooth even h from 4 through 216, and at 288,324,486. The first unclosed smooth h is 256. At all h with a prime divisor >=5 cancellation is impossible, by the chromatic-linear-coefficient criterion. Thus the remaining question is exactly whether every larger smooth h admits cancellation. For h divisible by four these all-mark witnesses cause actual equality of group incidence-sum label counts across all same-order groups, including different 2-ranks.

## General graph construction

Fix h=2m, m>=4, t=m-1, and three vertices forming a root triangle u,v,x. Condition u,v on distinct positive colours. A rooted gadget is a graph added along this triangle, with root marks omitted, and has two conditional sums A,B according as x uses a positive or negative colour distinct from the root colours. The counts are independent of actual colours by palette permutations. We store r=|B/A| whenever A is nonzero. A fresh marked pendant at x multiplies A by -1 and B by +1; hence either sign of the ratio is available (even if other gadgets already use x). Every attachment below has an earlier-neighbour clique of size <=3, preserving chordality, simplicity, connectivity and the clique bound.

Recall the universal ternary transfer T_u(v,x) of the preceding note: add z to the root triangle, w to edge uz and marked b to edge zw. The conditional sum is C sign(u)(I[v=u]+I[x=u]), where C=2(2m-3) and equality is of signs. The marked common neighbour L of a triangle contributes minus the sum of its three signs. With u,v positive the ratios of T_u and L are 1/2 and 1/3 respectively.

The base expressions in the certificate grammar are:
- 1 (no gadget), 0 (marked common neighbour of u,x);
- smooth(a,b): a copies of T_u(v,x) and b copies of L, ratio 1/(2^a 3^b);
- Etri: add y to edge ux and a marked common neighbour on uy. This enforces y's sign equal to u's; A=-2(m-2), B=-2t, ratio t/(m-2).
- Ek4: attach two adjacent marked vertices to edge ux, forming a K4. For fixed root colours the signed sum over the two ordered distinct available colours is (sum of available signs)^2 minus their number. Hence A=6-2m=-2(m-3), B=2-2m=-2t, ratio t/(m-3).
- ET(a,s), a>=1, s=+/-1: attach y to ux, put a copies of T_u(x,y) on that triangle, mark y iff s=-1. Then A=C^a[2^a(m-2)+s m], B=C^a t. Its ratio is t/|2^a(m-2)+s m|.

Independent branches multiply conditional pairs, hence mul is ratio multiplication.

For the transfer F, attach a new vertex y to triangle uvx and a child gadget on triangle uvy. Obtain signed child ratio e r by a marked pendant at y if needed (e=+/-1). Independently add an interaction gadget on triangle uxy, of conditional signature proportional to H=(a,b,c,d) in the order (x+,y+),(x+,y-),(x-,y+),(x-,y-), keeping u positive. The signatures used in the certificates are
 (1,1,1,1) empty;
 (2,1,1,0) T_u;
 (2,1,0,1) T_x with a marked pendant at x to remove its sign factor;
 (2,0,1,1) T_y with a marked pendant at y;
 (6,1,1,0) product of T_u and L.
Each is up to a common nonzero scalar. The checker also supports the marked common-neighbour signature (3,1,1,-1), normalized equality (1,0,0,1) via a marked common neighbour of x,y and pendant at x, squares of T or L, and products of T with L (for T_x,T_y do not remove the sign factor when taking this product). All follow immediately from the displayed T/L formulas.

Given x positive, available positive and negative colours of y number m-3 and m. Given x negative, they number m-2 and m-1. Thus
 F(H,e,r)= | [(m-2)c + (m-1)d e r] / [(m-3)a + m b e r] |.
This is an exact graph-realizable ratio whenever the denominator is nonzero; every intermediate denominator in the supplied certificates is nonzero by exact rational evaluation. The underlying integer pair is obtained by replacing 1,r by A,B. All recursive branches have fresh interior vertices and meet previous branches only in their declared root cliques.

Closure: a ratio (m-2)/m yields a zero. Flip B/A negative if necessary using a marked pendant at x. Put a marked common neighbour of uv to enforce their signs equal. For u,v positive, the sum over x is (m-2)A+m B=0. For u,v negative the same holds by simultaneous sign complement, and opposite signs are killed by the common neighbour. If needed, mark u to make total mark count even; zero persists. To convert to all-mark, for each unmarked vertex add a marked pendant and mark the original vertex. Their sign product after summing the pendant is -1, independent of all original colours. Thus the all-mark signed sum remains zero, order is even, and graph class unchanged.

## Finite exact certificates

The linked JSONL file consists of 16 nested expression trees, each paired with m and closure type root. Their rational values are exactly (m-2)/m, e.g. m=18 uses F(T_u,-1,1) times F(T_u,-1,1/3). No search result is treated as a certificate without exact evaluation; no minimality or negative search claim is made.

Run from sims/:
 python check_smooth_chordal_agent2.py smooth_chordal_certificates_agent2.jsonl

The independent checker (i) evaluates each tree using exact Fraction arithmetic, (ii) generates the actual ordered chordal graph and checks all earlier-neighbour cliques, (iii) independently computes both literal conditional signed sums by clique-width sign elimination and compares the symbolic integer pair, (iv) checks the marked and all-mark zero and displayed graph orders. For the independent computation, every vertex has a factor m minus its number of same-sign earlier neighbours, with a factor -1 if marked and negative. These counts apply because its earlier neighbours form a clique and already have distinct colours. Eliminate sign variables in reverse construction order; all factors involving the last remaining vertex are supported on that vertex and a subset of its earlier neighbours, so tables have at most 16 entries. Exact integer arithmetic, not numerical tolerances or enumeration of all colourings; this independently verifies graphs as large as 94 vertices. Local run PASS all sixteen and both closures, no reliance on the heuristic search. Finite certificates are not yet independently reviewed by another agent or formalized in Lean. Original P3.5 status and verified count unchanged.

## Follow-on

The explicit F grammar reduces the remaining smooth case to exact rational reachability. Current construction search is sufficient, not complete: no claim that its failure excludes graphs. Try more general interaction matrices, two-root rather than one-root sign patterns, or a uniform arithmetic synthesis. The first missing smooth palette is 256; high powers of 2 and 3 remain the key obstruction.
