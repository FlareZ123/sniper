# Compact finite certificate for both Gorsky–Kuske brace candidates (A109)

**Status:** author-level alternative finite proof, not a new original or independent review. This note leaves the two frozen full proof revisions unchanged. It replaces the large finite lower-degree enumeration in [regular-brace-proof-agent109.md](regular-brace-proof-agent109.md) (exact blob 3ad06f13603a32c9f64639b0139979339bb2db48) and the no-tight-port dependency of [full-brace-proof-agent109.md](full-brace-proof-agent109.md) (exact blob dc7a1a2c5d28866c1cf6ec178d2612a7a9b9bd7e) by a much smaller certificate. The graph-theoretic lemmas and analytic large-cut proofs in those manuscripts remain required.

## Statement and reduction

For each minimum cut size 4<=k<=15, use the same shores F,R, gap g and color sizes a,b as in the two proofs. The gap-one theorem requires minimum degree delta>=k+1. For a color of size c, write actual port degrees to the two shores as f,r. Thus f>=2, r>=1, f+r>=c+1. A tight port means f+r=c+1; otherwise f+r>=c+2.

Let p=h_F(C), q=h_R(C), as in the manuscripts. The gap-one capacity/pivot checker [gap_one109.py](../sims/gap_one109.py) covers every H-index tuple and every possible tight-port configuration, except when the tuple is one of 15 listed below and neither color has a tight port. These are precisely the no-tight alternatives of that checker. In the gap-two case delta>=k+2 every port is no-tight, so the same certificate covers it as well. Unlike the preceding no-tight branch, we now do not enumerate all lower attachment-degree pairs.

Every surviving no-tight tuple has p+q=c separately in each color. We may partition its actual ports into three categories:
* F-low: f<=p, hence r>=q+2; this is impossible if p<2. Replace its degree pair by (2,q+2).
* R-low: r<=q, hence f>=p+2. If r=1, replace by (p+2,1); otherwise use (p+2,2), the latter only if q>=2.
* Both high: f>=p+1 and r>=q+1. Replace by (p+1,q+1). If q=0, all actual r=1 by the definition of the H-index, so this preserves the private flag even in that boundary case.

The categories are exhaustive and disjoint, since f<=p and r<=q would contradict f+r>=c+2. Every replacement is coordinatewise <= the actual pair, with r=1 preserved **if and only if**. The counts at thresholds p+1 and q+1 are unchanged, so there are at least p F-high ports and at least q R-high ports. At most p replaced f are >=p+2 and at most q replaced r are >=q+2, by the original H-index definitions. Consequently every actual profile dominates one of the enumerated multisets of at most four pair types. We may sort the two color classes independently. All relative-cyclability and routing tests apply to conservative degree bounds and exact private flags, as in the original certificate; we are not asserting that the replacement pairs themselves satisfy f+r>=c+2.

The table is the exact residual no-tight capacity set, with the number of coarse profiles checked. The columns h_A,h_B are ordered pairs (F-index,R-index).

| k | a | g | h_A | h_B | coarse profiles |
|---:|---:|---:|---|---|---:|
|7|2|3|(1,1)|(1,4)|6|
|8|2|4|(1,1)|(2,4)|60|
|9|3|4|(2,1)|(2,4)|180|
|9|4|4|(2,2)|(1,4)|54|
|11|4|5|(3,1)|(3,4)|400|
|11|5|5|(3,2)|(2,4)|900|
|11|5|6|(1,4)|(3,3)|120|
|12|6|6|(3,3)|(3,3)|1600|
|13|5|6|(4,1)|(4,4)|750|
|13|5|7|(1,4)|(4,4)|225|
|13|6|6|(4,2)|(3,4)|2250|
|13|6|7|(2,4)|(4,3)|1800|
|14|6|7|(3,3)|(4,4)|3000|
|14|7|7|(3,4)|(3,4)|2500|
|14|7|7|(4,3)|(4,3)|3600|
| | | | | **Total** | **17,445** |

For each coarse profile, [compact_cut109.py](../sims/compact_cut109.py) uses the already specified exact cycle and disjoint two-shore path predicates from [cut_profiles109.py](../sims/cut_profiles109.py), and the tight fan shortcut from the stronger manuscript. These are sufficient predicates; an unclosed profile would not imply realizability. Exactly five profiles remain for the existing nine-cut suppression lemma. In the new coarse notation they have a=3,g=4,k=9; all three A-ports have lower pair (3,2); four B-ports have pair (2,6) or (3,5) in arbitrary multiplicities, and the last two B-ports pair (4,2). The old suppression proof required only F-degree >=2 of these last two B-ports (the two-internal-port path in F); it never needs the old lower bound 6. The four R-high B-ports still have R-degree >=5. If any A-port has actual R-degree >=3, the ordinary short path suffices; otherwise all three have actual R-degree exactly two, and the original suppression argument applies word for word. This proves all five coarse profiles.

## Reproduction and scope

From the problem's sims directory run:

    python3 compact_cut109.py

Only the Python standard library and the two earlier Python modules are needed; the C++ program and its ~94 million degree-profile count are **not executed**. The new checker first asserts all original 53,907 gap-one capacity tuples and the exact tight-pivot counts, then asserts the above 15 residual no-tight tuples, the 17,445 coarse profiles and exactly five suppression profiles. The old scripts remain available as a separate corroborating finite route. The compact route is a replacement proof of the finite cut range, not a second independent review. It does not formalize the graph argument or replace the source theorem, classical cyclability results, analytic allocation, or irregular/regular reductions. Two independent mathematical reviews and external source/priority disposition are still necessary before any original solution can be counted.
