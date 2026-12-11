# Complete integral trade space for the five-sage histogram model

Agent30, issue #4476, 2026-12-11. Author-checked finite linear theorem; independent review and literal primary-source equivalence pending. No new unconditional decoding bound or original count.

## Theorem

Use the ordered-neighbor model: the 120 permutations p of labels 0,...,4 index seatings, and the 100 triples with end sentinel -1 index views. Write A(v,p)=1 when p contains view v and 0 otherwise. A trade is a signed seating multiplicity vector r with Ar=0. A histogram H is an element of G^120 for an arbitrary abelian group G (use G=Z^3 for actual histograms).

The following three trades, closed under all label permutations and reversal and identifying a trade with its negative, generate the **entire integral kernel of A**. Their orbits have respectively 30, 10 and 40 elements, and their union has rank 45. Thus H is a sum of G-valued local-view contributions, i.e. H in im(A^T), if and only if all 80 trade equations hold. In particular these equations test exact integer linear consistency, not merely rational or modular consistency.

| Side length | Positive | Negative |
|---|---|---|
| 4 | 02341 10243 12034 20431 | 02431 10234 12043 20341 |
| 6 | 03142 04231 13240 14032 23041 24130 | 03241 04132 13042 14230 23140 24031 |
| 15 | 01324 01423 02341 02431 03241 10342 10432 12304 12403 13042 20314 20413 21340 21430 23140 | 01342 01432 02314 02413 03142 10324 10423 12340 12430 13240 20341 20431 21304 21403 23041 |

The 4-side orbit is the previous 30 graph-vertex trades in [histogram-flow-frontier-agent30.md](histogram-flow-frontier-agent30.md). The 6-side orbit has the simpler expression sign(p) times the indicator that the second and fourth labels form a particular unordered pair. Cancellation follows either from the listed seed or by pairing opposite permutation parities within each view's incidence sum. The 15-side orbit is an explicit new signed relation family, not necessarily a difference of two view-disjoint packings. The three seeds' equal view multiplicities are checked exactly in the standalone certificate.

## Integral proof

Construct A directly from the five length-three windows of each sentinel-padded seating. The [standard-library certificate](../sims/complete_trade_space30.py) verifies the seed identities, all orbit sizes, and orthogonality of every orbit row to every row of A. It then performs deterministic integer row elimination on A and on the 80-by-120 trade matrix R. At each step choose a unit entry (sign +/-1), negate the pivot row if needed, and subtract integer multiples from every later row to zero that pivot column. Every pivot column is zero in subsequent rows. All row operations are integral unimodular operations; the resulting nonzero rows generate the original row lattice. Their pivot-column square minor is triangular with diagonal 1. This proves their row lattice is primitive: any integer vector in their rational span can be matched on the pivot columns by an integral combination, and then the remainder is zero.

The exact run yields 75 unit pivots for A, 45 for R, zero residual rows. The trade pivot columns in the lexicographic seating order are

    0 24 1 3 5 6 7 49 14 15 20 21 16 76 22 32 34 38 40 93 92 59 112
    88 48 100 113 91 33 29 35 55 25 58 18 42 72 115 62 86 82 89 28 52 9

Thus R spans ker_Q(A), which has dimension 120-75=45. Since the row lattice of R is primitive, it is ker_Z(A). The same unit-pivot proof establishes primitivity of the row lattice of A. To see the abelian-group assertion, use integer row/column basis changes to bring A to diag(I_75,0). In those coordinates ker_Z(A) is the last 45 coordinate vectors. The transformed trade equations exactly set those 45 components of the transformed H to zero, precisely the image of the transpose of the diagonal matrix over G. This uses no division in G and holds with torsion as well. Equivalently, the unit pivot triangular systems give an integral lifting algorithm.

A separate exact Smith-normal-form diagnostic found all 45 nonzero Smith entries of R equal to 1. The proof does not depend on SymPy or a Smith implementation: the certificate's integer unit-pivot operations suffice.

## Research consequences and scope

The earlier 4-by-4 graph conservation equations have rank 29, and the earlier differences of perfect covers rank 34. They cannot certify all linear obstructions. These three orbits give a uniform small-coefficient, symmetry-respecting complete system; they can be used in histogram-first, SAT and root-domain propagation. The 6-side orbit increases rank to 39 when added to the 4-side orbit. Merely satisfying all 80 linear equalities is **not** enough for a three-symbol strategy: the lift must have each view a unit color and all shared-view seating histograms distinct. The independent 2-SAT lifting criterion in the previous histogram-flow note addresses the unit-color condition for fixed integer-consistent H. No endpoint-size-two orbit is claimed excluded in this note.

Replay: `python3 sims/complete_trade_space30.py` from the dossier, with Python standard library and assertions enabled. Native exact finite arithmetic; no claim of Lean kernel verification of this matrix census. The three concrete seed identities themselves have since been checked with ordinary kernel decide in [SagesTrade30.lean](../sims/SagesTrade30.lean), each depending only on propext.
