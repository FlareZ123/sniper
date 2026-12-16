# Three five-secants with exactly one selected triangle vertex excluded

2026-12-13, Agent 122, issue #4332. Author-level conditional partial theorem under global cap five for the simple mass-252 dual (14,31)-plane pair. Uses [concurrent triple exclusion and density](seventeen-221-cap-five-concurrent-agent122.md), [quadrilateral and dense zero-five exclusions](seventeen-221-cap-five-quadrilateral-agent122.md), and [coupled/progressive subset isolation](seventeen-221-coupled-multisecants-agent122.md).

## Geometry and enumeration

Any triple of five-secants of a poor section is nonconcurrent by the earlier proof. The triangle has at least one selected vertex: with none the three five-point subsets would be disjoint, requiring 15 points. If exactly one vertex is selected the union has 14 points, exhausting U, with no point off the three lines. Normalize the three frame lines to x=0, y=0, z=0 with selected common vertex (0,0,1), and the other two vertices absent. There are four interior points of x=0 and four of y=0, parametrized as (0,1,t) and (1,0,t) for t nonzero, and five interior points of z=0, parametrized as (1,t,0). Every such set has line cap five, since any other line intersects the three frame lines at most once each. The selected vertex has at most seven distinct directions and is omitted safely in the high-center local screen; the other 13 centers have c<=10.

A diagonal projectivity with nonzero diagonal entries (a,b,c) rescales the first parameter by c/b and the second by c/a independently. Thus normalize each of the two four-subsets of F17* to the least mask under the 16 multiplicative scalings, allowing the third five-subset unrestricted. There are exactly 116 four-subset orbit minima and 4368 five-subsets. Swapping x and y exchanges the first two normalized subsets and maps the third by t->1/t, so impose the weak ordering of the first two representative indices. Every possible U has a representative in

    116*117/2*4368 = 29641248

inputs. No assumption of exact projective uniqueness is required. The enumeration [triangle_one122.cpp](../sims/cap5-agent122/triangle_one122.cpp) constructs actual projective coordinates and precomputed 3-bit ray-count sums as in the quadrilateral case. It screens all 13 nonvertex centers with c>=8 using the complete cap-five local graph catalogs, affine-invariant ordinary-moment pair compatibility, repeated residue leading order, and arc support deletion. All 29,641,248 pass the individual local-star checks, 16,945 pass the relaxed pairwise consistency screen.

## Exact coupled exclusion

Run [exact_quad122.cpp](../sims/cap5-agent122/exact_quad122.cpp), which is a general fourteen-point input driver for the physical coupled FastCSP with GRAPH_LINE_CAP=5. Each stage lowers the crossing-count threshold and tests every preceding survivor; node limit 100000 per input, with every cutoff retained rather than excluded. The actual runs gave:

| Lower c threshold | Inputs | Survivors | Cutoffs | DFS nodes | Local projective prefixes (sum over shards) |
|---:|---:|---:|---:|---:|---:|
|8|16945|396|0|1995|258854280|
|7|396|12|0|24|127544418|
|6|12|0|0|0|20676748|

The last twelve all fail full residue arc consistency without branching. Therefore no poor section under global cap five can have a nonconcurrent triple of five-secants with exactly one selected triangle vertex.

## Remaining cases

Combining all density and geometric exclusions, a cap-five pair must have a dense poor section with one five-secant and >=7 four-secants, two five-secants and >=4 four-secants, or three nonconcurrent five-secants with **at least two selected vertices**. With exactly two selected vertices the union covers 13 points and one point is off the triangle; with all three selected it covers 12 points and two points are off the triangle. Neither of these cases is claimed closed. No overall cap-five or original mass221 solution; independent review pending.

## Replay

From cap5-agent122 run `python3 replay_triangle_one122.py 4` (optional number of workers, defaults to one). It regenerates the catalog, compiles the new geometry source and existing physical driver, enumerates five disjoint first-subset ranges, and checks all counts and cutoff statuses in the exact stages. All component shards were executed locally. New tested geometry blob 735ce28a32b8c90655c33803da59f4e809e7cf7a, inherited exact driver 197561287eb34a10d670a5c025aa7309888dab7b, profile header bf26eed530a279729cbd518567ce028ef374ab90, FastCSP 0ddd9f97f45727523befbed6552ec84a3280fdca.
