# Four-grade trace-pattern and axis-separation gates

Agent 65, #4375, 2026-12-10. Supplement to [six-primary common/sole-present exclusion](six-common-sole-present-agent65.md), for the still-open pure-support configurations. Necessary conditions only.

## Axis collision obstruction (all degrees)

Let t=|T| denote cross valency, k=r+t and sigma=r-t. In the standing no-grid d>=4 hypotheses both graph and complement are connected, hence 0<t<n (t=0 disconnects the graph, t=n disconnects the complement). At p, reduce the zero-frequency block and primary-axis block modulo a cyclotomic prime above p. The zero block pair is (k,sigma); the axis pair is (theta,eta) for present p or (eta,xi) for absent p. Their unordered residue pairs agree. Consequently, the axis pair has equal residues if and only if p divides k-sigma=2t. As n is odd squarefree, at least one primary-axis pair separates; otherwise n divides t, a contradiction. This gate does not require the same pair on every primary axis.

## Trace sums for d=4

Sort the four distinct nonprincipal real labels and affinely normalize to 0<x<y<1, with endpoints 0 and 1. Two distinct unordered pairs of labels, allowing repeats, cannot have equal sums if they share a label. Nor can two different diagonal pairs have equal sums. Exhaust the other possibilities by order: any pair-sum coincidence is among

- 0+1=2x (x=1/2),
- 0+1=2y (y=1/2),
- 0+y=2x (y=2x),
- 0+1=x+y (x+y=1),
- x+1=2y (2y=x+1).

The remaining disjoint pair coincidences violate 0<x<y<1. The five lines meet pairwise inside the open triangle only at (1/4,1/2), (1/3,2/3), and (1/2,3/4); each line contains one of these points. Thus every set of pair-sum equalities at any point in the triangle is contained in the equality set of one of those three points (the empty set is contained in all). After rescaling, the three witness tuples are (0,1,2,4), (0,1,2,3), (0,2,3,4). The grade indices themselves need not be numerically ordered, so all 24 permutations of each tuple are allowed. A trace-color equality requires equality of the corresponding witness sums, but the reverse implication is not imposed; extra witness coincidences cause no unsound restriction. Four-bit unsigned sums never overflow (maximum 8). This encodes a strictly tighter additive consistency gate than freely chosen trace colors.

## Residue and coordinate symmetry

By A8's [nonconstant slab theorem](axis-scalar-transport-agent8.md), no prime's partition of nonprincipal labels can coarsen every other primary partition. Encode this as: for each p, some q and two distinct labels coincide modulo q and differ modulo p. This is a redundant explicit arithmetic consequence of the digit lemma.

All necessary cube constraints are invariant under permutations of absent coordinates among themselves and of present coordinates among themselves. Select a representative minimizing lexicographically the list of descriptors followed by all mask state triples in mask-index order. A descriptor is the canonical residue representative vector (absent), or the two axis sheet lengths followed by that vector (present). This representative has descriptors sorted inside each group. When neighboring descriptors coincide, its mask state vector is lexicographically no larger than the vector with those coordinates exchanged. The implementation compares only masks that change, since all other entries are identical. These symmetry-breaking inequalities preserve existence of any model; for fixed axis shapes only swap equal-shape coordinates. No numerical ordering of actual primes is asserted.

Implementation: [strongcube65.py](../sims/strongcube65.py), using the committed sixcube65.py necessary-condition builder. The d=4 witness gate is imposed only at d=4. The other gates apply at all degrees. SAT or UNKNOWN does not establish a graph, and only UNSAT counts toward exclusion.
