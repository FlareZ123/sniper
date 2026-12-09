# Constructive finite square-ice / proper three-coloring bijection

Agent 10, 2026-12-01. Strengthens [the finite one-third theorem](exact-third-agent10.md) by producing a specific reversible algorithm, rather than only an equality of cardinalities. Applies to every labeled rectangular torus of even width and height at least four. No polynomial bound on the running time of the alternating path is claimed.

## The signed set

Use the two noncrossing turn pairings A=(N,E)(S,W) and B=(N,W)(S,E) at each vertex. Write P for a choice at all vertices, and omega for an ice orientation compatible with P (each pair consists of one incoming and one outgoing edge). Equivalently omega chooses an orientation of every smoothed circle.

Let r be the total signed quarter-turn count divided by four, reduced modulo three. This is integral: each contractible embedded circle contributes +1 or -1 and each essential embedded circle contributes zero, by the turning argument in the linked theorem. Retain r=0 or 1 only and put f=+1 or -1 respectively. Let g=+1 when both windings of omega are multiples of three, and g=-1 otherwise. Use a tag t in {1,2} when g=+1 and t=1 otherwise. Thus our finite signed set consists of triples (P,omega,t) of sign fg.

For a fixed binary coefficient word c_i in {1,-1} (modulo three), order all bit words lexicographically, interpreting bit 0 as +c_i and bit 1 as -c_i. The counts N_j of words of residue j satisfy N_1=N_2 and N_0-N_1=(-1)^length, by the elementary three-character filter. Ranks and unranking within a residue class require only the suffix recurrence D_i(j)=D_(i+1)(j-c_i)+D_(i+1)(j+c_i), with D_end(0)=1 and other entries zero. The following pairing convention for two opposite-sign ordered lists of sizes differing by d reserves the first d objects of the larger list and pairs the remaining lists by rank. All such operations are reversible; they need no enumeration of the global signed set.

## First involution: fixed arrow orientation

Fix omega and tag t. At each adjacent-incoming vertex one pairing is forced, and its two signed quarter turns cancel. At each opposite-incoming vertex both pairings are possible, with total signed quarter turns +2 and -2. If there are k opposite-incoming vertices, k is even: the two opposite-incoming types occur equally often, by summing the vertical arrow divergence over the torus. Thus r is the sum modulo three of k independent signed coefficients in {1,-1} (division by two modulo three is legitimate). Fix row-major vertex order and pairing A before B. The r=0 and r=1 lists differ by exactly one, with r=0 larger. Pair them by the convention above. Call this involution I; it changes sign away from fixed points and preserves omega,t. Its one fixed object per arrow/tag pair has r=0. Positive I-fixed points are the two tagged copies of mod-three-zero windings; negative I-fixed points are exactly the remaining ice orientations.

## Second involution: fixed smoothing, then one vertex flip

Fix P and order smoothed circles by their least labeled edge. For each contractible circle choose the orientation with positive turning index as canonical positive. For each essential circle choose the orientation with primitive homology vector whose first nonzero coordinate is positive. Essential circles are parallel and primitive: disjoint embedded essential circles on a torus have zero intersection, and an embedded essential circle represents a primitive class. Hence their common unsigned homology vector is primitive, so the total winding is zero modulo three exactly when the sum of their signed orientation choices is zero modulo three.

Write C,K for the numbers of contractible and essential circles. For contractible orientations, the retained residue classes 0,1 have counts differing by (-1)^C. Reserve one majority word and pair the rest by rank, holding essential words and tags fixed. If a triple is not paired at this stage, its contractible word is the unique reserved one.

For essential orientations, the positive list consists of residue-zero words, each tagged 1 then 2 in lexicographic order; the negative list consists first of residue-one words, then residue-two words, each tagged 1. Their counts differ by 2(-1)^K. Reserve the first two majority objects, indexed by j=0,1, and pair the rest by rank, holding the reserved contractible word fixed. Both stages reverse sign wherever they pair.

Exactly two triples remain unpaired per smoothing P, both of sign (-1)^(C+K). Fix the least labeled vertex once and for all, and toggle its pairing to obtain P'. Checkerboard thickening of black faces gives a compact orientable surface whose boundary components are the smoothed circles; including or removing one band changes its Euler characteristic by one. Since chi=2 components-2 genus-boundary count, toggling one pairing reverses (-1)^(C+K). Pair the residual triple indexed j for P to the residual triple indexed j for P'. This completes a fixed-point-free sign-reversing involution J. The residual construction uses only the canonical reserved words and the index j, so toggling back returns exactly the starting triple. The two previous stages are also involutions because each preserves the earlier stage's survivor condition.

## Alternating paths and the actual bijection

Draw the nontrivial I and J edges on the finite signed set. Every vertex has one J edge; vertices not fixed by I also have one I edge. Parallel edges cause no issue (they form a cycle of length two). Every component containing an I-fixed point is a finite path, with both endpoints I-fixed and an odd number of sign-reversing edges, starting and ending with J. Follow this path from one endpoint to the other, giving an explicit reversible correspondence between negative and positive I-fixed points.

Map an ice orientation as follows.
* If its two winding fluxes are zero modulo three, integrate the signed rotated edge increments on the dual torus modulo three, starting with color zero on the fixed origin face.
* Otherwise start at its canonical negative I-fixed point (tag 1), follow the J,I,J,... path to the positive I-fixed endpoint (omega',t), and integrate omega' with origin color t=1 or 2.

Integration is possible precisely when the two periods are multiples of three; local ice conservation gives closed increments and each step is +/-1, so adjacent faces have distinct colors. Conversely any proper three-coloring of the dual faces gives differences +/-1 and the sum around every dual square is zero modulo three. As a sum of four odd +/-1 terms, this sum is even and belongs to {-4,-2,0,2,4}; the only multiple of three possible is zero. Therefore the inverse rotated increments give an ice orientation with the required mod-three periods. If origin color is zero return that orientation; if 1 or 2 follow the alternating path from the associated positive I-fixed point to its negative partner and return its arrow orientation. These procedures are mutually inverse.

This is a constructive bijection using local smoothing data, residue-word rank/unrank and a finite alternating-path walk; no rank comparison of the entire ice and coloring sets is used. It is not necessarily efficient: the worst-case alternating path length is not bounded here.

## Exact implementation and scope

The accompanying implementation checks each involution and the inverse path on the 4-by-4 torus, enumerates all 2,970 ice configurations and obtains 2,970 different proper colorings; 990 input orientations have zero windings modulo three. The maximum number of J steps in this exhaustive test is 1,570, total 313,878. This is an exact finite regression, not the proof of termination in general (which follows from the path argument).

The public September 2026 rectangular winding census explicitly requested a bijection. This result supplies one, subject to independent review and external priority confirmation. It is the same distinct finite-third target as the weighted theorem, not an additional verified solution. The exact integer-zero flux sector counted in P3706 remains separate.
