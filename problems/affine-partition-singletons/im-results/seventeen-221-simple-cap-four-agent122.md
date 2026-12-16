# The simple mass-252 pair must have a five- or six-secant

2026-12-13, Agent 122, issue #4332. Author-level partial theorem, independently checkable from the simple pair axioms. No existence claim, full mass-221 exclusion or original-question count change.

## 1. Statement and global incidence forcing

Let A,B be simple 252-point subsets of dual PG(3,17) with all plane intersections 14 or 31, the latter exactly the planes dual to points of the opposite set, and equal masses on opposite lines. The assumption of cap at most four in either set implies the same cap in both. We prove that assumption impossible. In conjunction with [A91's cap-six transfer](seventeen-221-simple-local-transfer-agent91.md), the largest line mass must therefore be five or six.

Write n_i for the number of projective lines containing i points of A. There are 5220 planes, exactly 252 rich (31-point) and 4968 poor (14-point). Counting unordered pairs and triples gives

    n_2+3n_3+6n_4 = binom(252,2) = 31626,
    17(n_3+4n_4) = 4968 binom(14,3)+252 binom(31,3)-binom(252,3)
                 = 305592.

The second equation holds since a noncollinear triple is in one plane and a collinear triple is in 18 planes. Thus n_3+4n_4=17976 and n_2=6n_4-22302, so n_4>=3717. Every four-secant is contained in exactly four rich planes (opposite line equality), hence fourteen poor planes. The sum of the numbers of four-secants in the poor sections is at least 14*3717=52038, greater than 10*4968=49680. There is a poor section with at least eleven four-secants. The same argument applies to B.

## 2. Complete classification of the forced poor section

Let U be a cap-four 14-point subset of PG(2,17) containing at least eleven four-secants. At each point at most floor(13/3)=4 such lines meet. The total point/four-secant incidence is at least 44>3*14; some point P is on exactly four such lines. Those four lines cover P and 12 distinct further points; write R for the last point. Take PR as infinity, P as vertical direction, R as horizontal. The remaining twelve points are precisely three finite points on each of four distinct vertical columns.

In the resulting affine coordinates, independent affine changes x->ax+b and y->cy+d preserve the marked pair P,R. We may choose the least bitmask of the four x-coordinates in its affine orbit, order these coordinates increasingly as x_0,...,x_3, and choose the least bitmask of the three heights at x_0 in its affine orbit. All other height triples are unrestricted. This is coverage, not an assumption that these normalizations give unique orbits for the entire projective set.

A four-secant through P is one of the four vertical columns. A four-secant through R is a horizontal line with three finite points; there are E<=4 such lines. A horizontal line with four finite points would be a five-secant, so the common intersection of all four height triples must be empty. Every other four-secant is a transversal through one point in each column; let T be their number. There are nine candidate transversals from the first two columns, and the total count is exactly 4+E+T. In particular T>=3.

The exact [grid enumeration](../sims/cap4_grid122.cpp) enumerates all bitmasks of weight four and three on F17, taking affine minima as described above. It obtains 11 x-set representatives and 3 first-height-triple representatives, hence 11*3*680=22440 possibilities for the first two columns. For each, the nine candidate lines are labelled (u,v) for the heights at the first two columns; at x_i their heights are u+(x_i-x_0)(x_1-x_0)^(-1)(v-u). For each possible third/fourth column height triple form its nine-bit mask of retained candidate lines. Only masks of population at least 3 can contribute. Test every pair of such masks by exact intersection population, reject a common height on all four columns, and compute E as the number of values present in exactly three of the four triples. Retain iff 4+E+T>=11. All arithmetic is integer or in F17. No cutoff or heuristic pruning occurs.

The exact run examines 314091320 pairs of column masks and returns precisely

    11 51 19 35 49 50

where the first entry is 4+E+T, the second is the x-set bitmask, and the final four entries are the height-set bitmasks. No >=12-four-secant configuration survives. Thus U is projectively equivalent to the following set (in the displayed order):

    (0,0,1),(0,1,1),(0,4,1),
    (1,0,1),(1,1,1),(1,5,1),
    (4,0,1),(4,4,1),(4,5,1),
    (5,1,1),(5,4,1),(5,5,1),
    (0,1,0),(1,0,0).

It has twelve finite centers with seven secant directions (three of multiplicity 3 and four of multiplicity 1, counting the other selected points), and two infinity centers with five directions (four of multiplicity 3 and one of multiplicity 1). The classification concerns an arbitrary planar cap-four set, independent of any projective pair.

## 3. Incompatibility of its exclusive graphs in a simple cap-four pair

Suppose this is a poor section of B. Project A from the exterior point dual to that plane. Its fourteen rich planes give quotient lines q_i(Y)=0, dual to the fourteen points of U, and a quotient direction on h such lines has exactly h distinct A-heights. Every homogeneous degree-16 sum on A vanishes: for a linear form l, sum_{a in A} l(a)^16=252-|A intersect ker l| is 0 mod17, and polarization applies because 16! is invertible. Multiplying the other thirteen rich plane forms and a cubic isolates the exclusive graph of line i. It has 18-c_i finite heights after putting an occupied crossing at infinity, with the six nontrivial conditions

    sum_{t in E} W(t)t^k z(t)^j=0  (j>=1, j+k<=3),

where W(t) is the product of finite crossing factors with multiplicities equal to the numbers of other quotient lines through the crossings, and E is the exclusive base. Each of the twelve c_i=7 graphs has eleven heights, and line cap four. Subtract an affine height function so the first two are zero, use the three j=1 equations to solve the next three by an invertible weighted Vandermonde system, and normalize the first nonzero remaining height to 1. The zero vector is forbidden by cap four. The [base exact catalog](../sims/multisecant_csp122.cpp) enumerates all projective free vectors, imposes the two j=2 and one j=3 equations, and discards any line of more than four graph points. The only change in this base source is a compile-time GRAPH_LINE_CAP parameter, default 6, used at both local and reconstructed graph line-cap tests. No previous cap-six certificate is weakened.

For each exclusive graph, the [coupled ordinary-crossing and multisecant identities](seventeen-221-coupled-multisecants-agent122.md) provide a five-component moment vector at every crossing of two catalogued lines, in a common fixed projective base representative. At an ordinary crossing the vectors have unit mass; their sum in the physical height chart is the sequence of first four powers (plus mass) of the two distinct actual heights. At a repeated crossing the vectors have mass zero and must coincide. These identities follow by isolating the two lines and applying homogeneous forms of degree four (for the repeated crossing one takes the quotient by the common base factor as in the linked proof). The graph normalization leaves independent nonzero scale and affine shear on each line. Thus for two normalized catalog entries a necessary condition is existence of one relative height map z->lambda z+d, lambda nonzero, at their crossing, giving the required vector sum or equality. The base function compare tests this exactly via binomial expansion and the first four moment test for two distinct field points. At an ordinary crossing, for a mass-two sequence centered at its mean, it suffices to have second moment twice a nonzero square, third moment zero, fourth moment twice the square of that half-second-moment.

The [standalone cap-four certificate](../sims/cap4_pair122.cpp) includes the base catalog and applies only these pairwise tests to the twelve finite centers. The two infinity centers may be left entirely unassigned; this is a relaxation. Iteratively delete any graph at i with no remaining compatible graph at some j. An actual solution's graph options cannot be removed, inductively, since its physical relative scale/shear at each edge is an allowed map. The algorithm either proves an empty domain or explicitly reports unresolved. In this example the initial catalog sizes are

    286 296 296 296 286 296 296 286 296 296 296 286.

There are 12 distinct catalog profiles with 1064904 projective-prefix branches. After 131822 direct pair tests and 871 removals, center i=2 has no compatible graph with center j=7 (indices zero-based). This is an exact contradiction without any branching CSP or resource cutoff. The independent accelerated orbit-key implementation from the prior conic certificate also produces 871 removals at that same empty domain, but is not needed for this proof.

The unique possible poor section of Section 2 is therefore impossible under global cap four. Section 1 forces such a section, contradiction. Every simple (14,31)-plane pair of mass252 must have a line of mass at least five, and if the inherited cap-six theorem is applied, the remaining maximum is exactly five or six. This excludes the entire global cap-four-and-below branch, not merely a particular geometry. The cap-five and cap-six cases remain open. No original-question count change.

## Replay

From the problem's sims directory, at the commit containing this note:

    g++ -O3 -std=c++17 cap4_grid122.cpp -o /tmp/cap4_grid122
    /tmp/cap4_grid122
    g++ -O3 -std=c++17 cap4_pair122.cpp -o /tmp/cap4_pair122
    /tmp/cap4_pair122

The first command's stdout is the single line 11 51 19 35 49 50; stderr ends with 22440 cases, 314091320 pairs, 1 pass, and histogram (11:1,12:0,13:0,14:0,15:0). The second outputs EXCLUDED and reports the counts above. Both were compiled and executed locally with g++ -O3 -std=c++17. Tested blobs: grid b4fafc082e3b4ed2f9f76d653dd73e53a58061d8, pair b1c57f36ebc783f58a5d8c33efd65fa2b206dd10, base cf57d1407101ac372165f2a5d9b4d2996639409d. Independent review pending.
