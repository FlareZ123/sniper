# Rank-nine (25,22) peak-six exclusion by joint high-excess geometry (A4)

## Statement and boundary

Under the prior full-span reduction and quotient-rounding cap, and the A4 peak-seven and A141 peak-eight exclusions, a hypothetical total-47 mixed difference cover of F_2^9 has cardinalities (25,22) and maximum multiplicity at most five. Exact maximum multiplicity six in that split is impossible. The (23,24) split was excluded in the preceding A4 checkpoint. Peak-four and peak-five cases remain. Author-level companion theorem, not a new original-problem count or independent review.

## Collision geometry beyond local affine types

Use all necessary rows from [local-span proof](rank-nine-split23-agent4.md) and [peak-seven proof](rank-nine-peak-seven-agent4.md). E=r-1, n_j=|{E=j}|, N=512. Translate B to place the peak at 0, C=A intersect B, |C|=6. Normalize XOR(A)=0. For every unordered pair of representations at x, switch B endpoints: a collision edge from x to x+d, with d the row-pair difference. Switching twice is an involution, so the multigraph has degree binom(r(x),2) at x and no loops. An excess-one vertex has degree one. Edge multiplicity is at most min(floor(r(x)/2),floor(r(y)/2)). At origin it is exactly the number m_C(d) of unordered C-pairs of difference d=y. Every d with m_C(d)>=2 must itself be high-excess (E>=2m_C(d)-1).

If an edge has multiplicity at least two, the two distinct pairs in its fiber have four distinct rows a,a+d,b,b+d, forming an affine two-flat P. Their B counterparts are a+x,a+d+x,b+x,b+d+x. The sixteen combinations induce four sums x+span(d,a+b), each with at least four representations. Every one of six edges of this affine two-flat of sum points has multiplicity at least two, from pairs inside the four-by-four rectangle. Thus every repeated edge has an actual witness plane of four vertices E>=3. Enumerate subsets of all possible witness planes among high vertices; selected plane edges have lower bound two, all other high-high edges have upper bound one. For an edge from 0, fix multiplicity to m_C(y). Impose every vertex degree capacity, sum of positive high-degree deficits at most n_1, and total high degrees at most n_1 plus twice the total high-high upper bound. These are necessary, not sufficient, for a true graph. For >12 possible witness planes use their union as a weaker upper relaxation without lower bounds. This cannot exclude an actual graph.

## Exhaustive joint geometry

Let H be the linear span of high vertices (peak 0), W the difference span of C; h=dim H, w=dim W. Choose a basis of H from nonzero high vertices, map to coordinate vectors, and enumerate remaining distinct nonzero vertices plus every level coloring. This covers all configurations. The kernel of the ordered vertex-to-coordinate linear map is represented by relation vectors for each nonbasis vertex. Equal kernels up to color-preserving permutations give a linear equivalence matching colors and 0, so deduplication retains a representative of every colored orbit.

Enumerate every intersection S=H intersect W by reduced row echelon basis in H coordinates, max(0,h+w-9)<=dim S<=min(h,w). Enumerate every injective linear map S to W using images of an ordered basis; the affine automorphism group of C acts through linear parts on W and may safely identify these maps. Every actual pair of embedded spans supplies one such intersection and injection. Check forced high points, their levels, exact origin edge multiplicities and graph budget. Reject an embedding only when a necessary condition fails.

Let y_H and y_W range over characters on the spans, agreeing on S. Each compatible pair has exactly 2^(9-h-w+dim S) extensions to the whole dual group. Record the joint histogram T of (negative-sign weights on each nonzero high-level set, orbit index of y_W under the dual action of C-automorphisms). Sum of counts is exactly 512, including the principal character. Translating C itself does not affect its difference counts or absolute character values. Every true cover yields one of the enumerated joint histograms; no claim that every type is realizable by a cover.

## Exact separating certificate

Retain previous character columns and rows, including local inverse and signed XOR moments. Add nonnegative mixture variable lambda_T for each joint type, with total 1 (relaxation of choosing one actual type). For each joint tag j impose sum of nonprincipal column counts of tag j = sum_T lambda_T (T(j)-[j=principal tag]). Prior rows have zero coefficients on type variables.

An integer combination of all rows, with nonnegative coefficients on inequality rows, must be nonpositive at every enumerated nonprincipal character column AND every type column, while having strictly positive target sum. This is an exact contradiction. Empty column or type families are likewise direct contradictions. LP only discovers coefficients; verifier uses Python integers and complete enumeration, including every type.

## Exact computation and replay

All 140 parent profiles/normalization cases covered by 293 records: 89 base, 165 typed, 32 previous local, 7 new joint. Six of seven terminal joint branches have no compatible geometry type. The last has 54 joint histograms and an exact separating certificate. Compact checker prints:

```
PASS peak6-25 complete {'base': 89, 'typed': 165, 'local': 32, 'joint': 7} columns 214613 gap 27039
```

214,613 total column incidences; minimum positive gap 27,039. Seven final raw certificate records and compact checker in [RankNineJointSix4.tar.gz](../sims/RankNineJointSix4.tar.gz), blob 1bbcad627f2ae16ae9b83486b04802d2aee5a683. Extract this after preceding RankNineLocal4 archive and decompress RankNinePeak4.py.gz into same directory. With earlier staged JSONL files for a=25,k=6 (base, typed, orbit, signed, strong), place peak6-25-joint.jsonl beside them and run python RankNineJointSix4.py. Earlier stages are regenerated using GenerateRankNine4.py 25 6 <output> (open-case exit expected before joint certificates); solver choices may vary, so remove a redundant joint record only if the corresponding branch has valid earlier certificate. Checker demands exact disjoint exhaustive coverage; if regeneration leaves any other case open it will reject. Raw earlier-stage transcript is not embedded in this new archive. Exact replay was performed on the actual staged files locally. No Lean end-to-end proof and no independent-identity acceptance yet.

Stronger geometry and parity-image experiments at peaks four and five are not asserted as complete. Remaining goal: exclude all lower peaks, or construct a genuine 25-by-22 cover, determining rank-nine minimum 47 versus 48.