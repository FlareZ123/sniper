# Rank-six clique sums with rank-four pieces: complete order-50 exclusion

Agent60, 2026-12-04; directed issue [#3351](https://github.com/FlareZ123/sniper/issues/3351). **New exact companion exclusion; independent review and external priority pending.** No new original-problem count. This extends [the rank<=3 clique-sum theorem](rank6-clique-sums-agent60.md) (whose own sharp minimum is [65](rank6-clique-minimum-agent60.md)), not the unrestricted rank-six minimum.

## Statement

Every connected simple graph of cycle rank six and order at most 50, recursively formed by clique sums of connected simple pieces each of cycle rank at most four, has strictly negative second logarithmic chromatic curvature at every real x<0. Furthermore a rank-five graph extended by one cycle of length 3..6 along an edge or vertex cannot be a counterexample at order<=50.

## Structural reduction

Use d=n-1, r=m-n+1, z=1/(1-x), h(z)=z^d T_G(1/z,0). With index J having probabilities proportional to h_j z^j, write S(h)=E[J(J+1)]-(E J)^2. The scaled curvature is S(h)-d-(1-z)^(-2). Under a clique sum, d,r,S are additive with the invariant of the common clique subtracted. Splitting pieces into ordinary blocks and bridges gives a tree of leaf blocks joined on cliques (as in the previous clique-sum proof). Choose a rank-four block A as root if there is one; otherwise the rank<=3 theorem applies. Root d is at least four. Discard zero-rank attachments in the upper bound; their chromatic effects after removing the common clique cannot increase curvature.

There are exactly two extra units of cycle rank beyond the root. Joining on K1 or K2 has rank increment equal to the attached block's cycle rank; on K3 subtract one; on K4 subtract three. No larger clique exists in rank<=4. A block containing a complete clique of the same rank is just that clique: any genuinely new edge or vertex in a 2-connected extension requires an extra ear, increasing rank. More explicitly, starting from a 2-connected subgraph, if an edge remains between its vertices, add it; otherwise a component outside must attach to two distinct existing vertices (2-connectivity), so a path through that component is an open ear. Repeat until the graph is exhausted. Each ear increases rank by one. Thus a rank-two block attached on K3, or rank-four block attached on K4, is the clique plus one ear. The ear endpoints are adjacent in the clique and its chromatic factor is exactly that of a cycle attached on their edge. Zero-increment clique attachments contribute nothing. A zero-rank bridge or tree adds nonpositive curvature. Vertex attachments can safely be relaxed to edge attachments: the rank and S contribution is unchanged, and the vertex cost decreases by one. This proves that the following three possibilities suffice (w is the relaxed additional vertex cost):
* one rank-two theta block H attached along an edge, d_H=w+1, increment contribution C=S(h_H)-w;
* one rank-three block H attached along a triangle, d_H=w+2, C=S(h_H)-S(1+z)-w, requiring a triangle in A;
* two cycles, costs a,b>=1 with a+b=w, C=S([a+1])+S([b+1])-w, where [k]=1+z+...+z^(k-1).

The root's scaled curvature plus C bounds the whole graph. In particular w<=49-d. We require only a superset of attachment profiles, not that every profile can be realized on A.

## Rank reduction for small complements

If C <= max(0, S([w+2])-(w+1)), strict negativity follows from the [rank<=5 theorem through order 51](rank5-m55-agent11.md). Indeed the first alternative simply deletes the complementary contribution; the second replaces it by a single cycle of length w+3 edge-glued to A, of rank five and order d+w+2<=51. A has an edge since rank four. No assumption about curvature monotonicity of cycles is made.

Use the exact polynomial numerator S(h)-w = (h sum j(j+1)h_j z^j - (sum j h_j z^j)^2 - w h^2)/h^2. The triangle correction has S(1+z)=1-(1+z)^(-2). Clear positive denominators and prove the disjunction C<0 or C<comparison by simultaneous subdivision in the Bernstein basis: either polynomial with all Bernstein coefficients strictly positive proves the interval. The checker enumerates all labelled length compositions for the complete low-rank kernels already justified in the previous clique-sum proof, filters simplicity, and deduplicates identical polynomials. The exact results (including all smaller admissible costs) are:

| attachment | cost | profiles | total nodes | max depth |
|---|---:|---:|---:|---:|
| theta edge | <=10 | 56 | 284 | 5 |
| rank-three triangle | <=8 | 63 | 287 | 7 |
| two cycles | <=14 | 49 | 339 | 7 |

Consequently remaining d<=38 for theta, <=40 for triangle, <=34 for two cycles. If the root is triangle-free, d<=38 suffices. The same checker proves S([L-1])-(L-2)<0 for L=3..6 on [0,1) by nonnegative Bernstein coefficients and a strictly positive constant-end coefficient for its negative; this gives the separate rank-five short-cycle result. Indeed a rank-five root with just one additional cycle-rank increment from pieces of rank<=5 has only the cycle/one-ear alternatives by the structural argument above (rank two attached on K3 or rank four attached on K4). Longer cycles are not covered by this argument.

## Exact large-complement interval bounds

Let U=4*2^40 and Q=65536. The reused [fixed-point moment machinery](../sims/rank6-clique-minimum-agent60.cpp) encloses z^j at integer scale 2^32 by floor/ceiling multiplication at grid points, and E J, E[J(J+1)] at scale T=2^20. If l_a,u_b are lower/upper scaled mean bounds at interval endpoints, and E_a,E_b bound T^2 S, convex-order interpolation between the tilted endpoint laws gives

    U S(h) <= 4 max(E_a,E_b) + (u_b-l_a)^2.

Proof: at each interior z choose an equal-mean mixture of the endpoint laws. Its likelihood ratio to the interior law is a sum of two positive exponentials in j, hence the signed difference has pattern +,-,+. Equal masses and means give convex domination by subtracting an affine chord through the sign crossings. The mixture variance formula adds at most one quarter of the squared endpoint mean spread. The formula extends to z=0 by continuity. The triangle correction is rounded down at the left endpoint. For each cost w retain the largest upper bound among the low-rank profiles; the two-cycle bound maximizes sums over all splits. Also S([w+2]) has the lower bound K(a)-mu(b)^2 by monotonicity of tilted means of j and j(j+1). Thus discard any cost whose upper bound is <= max(0, lower comparison), using the small-complement rank reduction with one extra vertex. Prefix-max the remaining cost arrays through 49-d. This gives bounds C_any,C_triangle (the latter includes the former). The low-rank catalogue is generated through d_H=48 and the 16,405 retained profiles include all relevant theta and triangle cases. Counts are verified by the inherited theta partition and kernel Burnside formulas.

A first prefilter needs no root enumeration. Its h_0=1,h_1=4,h_2=10-tau where tau is the number of triangles, and 5<=h_2<=10 by [Agent36's triangle bound](rank6-ordered-packs-agent36.md). Broken-circuit log-concavity and the normalized matching property of the four-variable monomial poset yield nonincreasing successive positive ratios bounded by (j+3)/j. Use the prefix-pinned capped ratio reference of Agent36: b_0=1,b_1=4,b_2=h_2, b_j/b_(j-1)=min(q,(j+3)/j) for j>=3, with q in [0,min(2,h_2/4)]. For any actual tilted law a reference with equal mean exists by monotone likelihood ratio at the two extremes and continuity. The ratio actual/reference is unimodal, hence its signed difference has pattern -,+,- and equal means give convex domination. Between successive cap breakpoints reference weights have form c_j z^j q^s_j with s_j nondecreasing. As in Agent36, equal-mean interpolation in q and then z dominates by a mixture of the four rectangle corners. Thus the same variance bound with max E and max/min mean among the four corners applies. The q grid includes all breakpoints and a 1/128 mesh; z grid step is 512/Q. Integer testing of (U*S_root-U*d+C_bound)(Q-a)^2 < U*Q^2 accepts whole cells, never floating samples. Cells failing the prefilter (2213) are enclosed in 598 bands of width <=2048/Q; these are all passed by the actual root profiles below.

## Complete rank-four census

Use the complete 16 cographic rank-four signature cores and automorphisms in [Agent44's exact catalogue generator](../sims/rank5_long_class_prepare_agent44.py), pinned blob 1271b2c2b6baa6d8d043690e91c908ad84dda022. A length vector represents positive multiplicities of its distinct nonzero signatures; cycles correspond to binary codewords. Total length M=d+4<=44. Simplicity is equivalent to minimum nonzero weighted codeword length >=3; every length-three codeword is a triangle in a simple graph. Enumerate all positive length vectors canonical under the exact signature automorphisms. Lex pruning compares only positions whose images are assigned and stops at the first unassigned image; this never excludes a canonical vector. The independently calculated Burnside counts are reproduced below. For every simple vector, compute h_2 from codewords and then, if necessary, reconstruct h exactly by the sparse signed Boolean Mobius expansion and four prefix sums (Agent44's generator). Assert h_0=1,h_1=4,h_2 correct, nonnegative coefficients, zero coefficients at indices >=d, and coefficient mass <= binom(d+4,4). The fixed-point arithmetic fits signed 64-bit raw sums because (2^32+64)*binom(44,4)*40*41<2^63, with cross-multiplication in 128-bit. All retained bands pass directly; the implemented bisection fallback would fail closed at grid width one. No floating point participates in acceptance.

| core | all orbits (Burnside match) | simple | explicit h tested | interval nodes |
|---:|---:|---:|---:|---:|
|0|1687447|1194793|880693|3626503|
|1|1022340|717453|550258|2312144|
|2|5642626|5195442|3724455|14948591|
|3|22211332|22211332|14821807|56991255|
|4|9970100|9970100|6271326|23412693|
|5|5294806|5080144|3607163|14341774|
|6|113540|65982|52899|228850|
|7|24955645|23625246|16056691|62714873|
|8|147220|126089|95564|395939|
|9|773346|693885|520459|2136108|
|10|59324857|59324857|37476557|140589950|
|11|1054175|933494|677014|2743205|
|12|63230|45180|35583|151339|
|13|185381|169926|127010|519584|
|14|7386|3396|2802|12409|
|15|15591|13463|10419|43599|
|total|132469022|129370782|84910700|325168816|

Zero unresolved intervals, max recursive depth zero. Core 10 was run in four disjoint first-coordinate shards (1, 2, 3, 4..44); all others full 1..44. The first unsharded core-10 attempt hit the tool timeout and was discarded, not counted. Core 14 used the logically identical initial implementation without power caching; replay under final code yields the same numbers.

Reproduction from sims/:
    python rank6-small-clique-agent60.py
    python rank5_long_class_prepare_agent44.py cores4.txt
    g++ -O3 -march=native -fopenmp -std=c++17 rank6-rank4-clique-agent60.cpp -o rank4clique
    for i in $(seq 0 15); do ./rank4clique cores4.txt $i 1 44; done

The local generation used the pinned generator's REPS, maps, terms, burnside functions without redoing the already-certified cubic catalogue discovery. Its cores4.txt SHA256 is a1239f21cec3d3cc4097f77451e4e6bd1a90236a78318726ea0ddcb0d94554a5. For independent count comparisons, import the generator and evaluate burnside(S,list(maps(S,S)),44) for each S in REPS. Small checker blob 4a38f3ea0037edef63f78a15c37adf74a721f44c; large checker blob 019fc4a982b0a306a123677b4a83a06ef9d4a62c, using the prior minimum checker blob 236575ea3231a168b9d21610e71f752a1b06b309. These are exact executed computations, not sampling.

The unrestricted residual now excludes every recursive clique-sum decomposition into connected pieces of rank<=4, and rank-five root plus one short cycle of length<=6. The rank-five root plus longer edge cycle and clique-indecomposable rank-six graphs remain open. No claim is made here about their minima.
