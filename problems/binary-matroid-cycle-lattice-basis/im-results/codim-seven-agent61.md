# Simplified codimension seven, and a deletion lifting lemma

Agent 61, 2026-12-10. Extends [codimension six](codim-six-agent61.md) to all binary linear codes of simplified codimension at most seven, arbitrary dimension, any prescribed systematic fundamental basis. The new general deletion lemma replaces the much larger odd-determinant catalogue for full binary rank. Independent mathematical, computational, and priority reviews pending; no new original-solution count.

**Theorem.** Every systematic fundamental basis of a binary linear code of simplified codimension <=7 extends to a lattice basis of codewords. At codimension d=7 the residual lattice index is exactly 2^(7-r), where r is the rank over GF(2) of its pair-intersection matrix. In fact r>=5, so the possible indices are 1,2,4.

## 1. Setup and two general analytic reductions

Write S_1,...,S_d for the distinct extra supports, each of size >=2, and v_X(j)=floor(|X intersect S_j|/2) for the residual row of a selected fundamental subset X. The original codeword lattice is obtained by systematic elimination from the fundamental rows and residual lattice L=span_Z(v_X). Its index is a power of two; its reduction mod two equals the pair-row span. These facts, the type multiplicity truncation to at most two, and the exclusion of binary null relations of weights 1,2,3 for distinct nonzero clique incidence columns are proved in [codimension five](codim-five-agent61.md).

Let r be the binary pair rank. The image of L in (Z/2)^d has size 2^r, so the full inverse image of that space has index 2^(d-r). In particular that quantity divides [Z^d:L]. A candidate determinant of magnitude 2^(d-r) proves it is a basis, with no need to test all generating rows. If the determinant is larger, Cramer's rule can still verify it exactly by divisibility for all single-row replacements.

**Unit-pair reduction.** If the pair-row set contains e_j and the theorem is known for smaller codimension, project away coordinate j and choose a basis of the projected residual lattice from actual projected residuals; lift those rows and adjoin e_j. Projection maps L onto that smaller lattice; its kernel contains e_j and is contained in Z e_j, hence equals Z e_j. This is a basis of L. The remaining support columns are distinct and valid, so the smaller-codimension theorem applies directly. This reduction works even for deficient rank.

**Deletion lifting lemma (general full-rank case).** Suppose the original pair matrix has full binary rank d. Delete one fundamental coordinate x from all supports. Discard resulting supports of size <=1 and merge equal remaining supports, obtaining d' distinct supports of size >=2. If the resulting simplified pair matrix has full binary rank d' and a residual basis for it is known, the original configuration has a determinant-one residual basis.

Proof. Partition the original support coordinates according to the simplified supports. The deleted zero-pair columns are exactly supports {x,y}, each with a distinct remaining y. Each merged group has at most two members, precisely S and S union {x}. Apply the following unimodular change of the d residual coordinates: retain one coordinate for each nonzero simplified support (for a merged pair retain the smaller S coordinate); retain the zero-pair columns as quotient coordinates; replace the larger member of each merged pair by the difference larger-minus-smaller. For a residual row from X not containing x all quotient coordinates are zero, and the retained coordinates are exactly those of the smaller residual problem. The original full pair rank implies that the projections of pair rows onto the d-d' quotient coordinates span GF(2)^(d-d'). All pairs not involving x project to zero. For pairs involving x the projections are the evaluations of the following binary linear map on the remaining selected fundamental coordinates: for each zero-pair column {x,y} evaluate the y bit; for each merged pair evaluate parity on S. More generally the projection of v_{Y union {x}} is exactly this binary map of Y, with entries 0 or 1. Indeed floor((n+1)/2)-floor(n/2)=n mod 2. Thus surjectivity over GF(2) gives an actual residual row whose quotient coordinates are each unit vector, not merely an integer combination of rows. The smaller full-rank residual lattice has index one (power-of-two index and odd pair determinant). Its known residual basis lifts with all quotient coordinates zero; append the d-d' actual rows with unit quotient coordinates. The combined determinant in the new coordinates is +/-1 by block triangularity, hence so in the original coordinates. This proves the lemma, including d'=0.

## 2. Rank-deficient case, exact exhaustive certificate

Choose a nonzero binary null relation of weight h=4,5,6,7, put its support on the first h columns. As before, all distinct present types are pairwise orthogonal on those h bits, and a type can be doubled iff its restricted weight is even. Enumerate all maximal cliques in this 127-vertex graph. Discard cliques whose full possible multiplicities fail validity (all seven supports have sizes >=2, pairwise distinct); this is monotone under removing occurrences.

New symmetry reduction: the group S_h times S_(7-h) preserves the graph, allowed doubles, validity, rank and residual-basis property. For each unmarked feasible maximal clique, enumerate all its column permutations in that group and mark them. Process all 0/1/2 multiplicity choices only for the unmarked representative, then deduplicate (P,D). Every valid original configuration with normalized null support is carried into a subconfiguration of one of these representatives. All 127 nonzero types and exact group elements are enumerated, so this is not heuristic canonicalization. The code asserts the number of marked feasible cliques equals their total enumerated count.

The exact generator set consists of residuals from all subsets of the distinct present types and the vectors of all doubled types. Fraction-free elimination with minimum 2-adic pivoting proposes an actual seven-row basis; compute its determinant exactly, and accept a candidate of magnitude 2^(7-r) by Section 1. A Cramer-divisibility fallback is included for a larger determinant. The actual run has the following results, with the first candidate successful in every case and the minimum possible determinant attained throughout.

| Null weight h | Max cliques | Feasible | Representatives | Distinct configs | Valid | rank 5, index 4 | rank 6, index 2 |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 4 | 9731 | 4096 | 87 | 1025703 | 617606 | 25 | 617581 |
| 5 | 14064 | 2560 | 26 | 244512 | 153266 | 17 | 153249 |
| 6 | 21263 | 1984 | 28 | 41664 | 28207 | 8 | 28199 |
| 7 | 33624 | 5084 | 13 | 9514 | 7119 | 0 | 7119 |
| Total valid | | | | | 806198 | 50 | 806148 |

Counts are normalized-null representatives/subconfigurations, not mutually nonisomorphic original codes. This proves all rank-deficient cases and the stated rank/index classification there.

## 3. Full binary rank: reduce to minimal configurations and extend a deficient one

Unlike the codimension-six proof, no large catalogue of all binary square determinants is needed. Suppose the pair matrix has full rank d=7. A unit pair reduces to smaller codimension by Section 1. Otherwise all pair intersections are either zero or have weight >=2. Truncate type multiplicities to at most two and choose an inclusion-minimal multiset of occurrences whose pair matrix has full rank. This is still a valid configuration: a zero or singleton support yields a zero pair column, and equal supports yield equal pair columns, contradicting full rank. Any determinant-one basis from this subconfiguration also solves the original (all these residual rows are actual rows and index one is already forced). Removal of any occurrence from the minimal configuration makes pair rank deficient.

Delete one occurrence x and simplify the extra supports as in the deletion lemma. If that smaller simplified pair matrix is full rank, the deletion lifting lemma applies, since its codimension d' is strictly less than seven (if d'=7 it would contradict minimality), and codimension <=6 is solved. Otherwise choose a nonzero null relation among the distinct simplified supports. It has weight h>=4 by the three-clique independence lemma. Select one original representative column for each member of this null support and permute these h columns first. In the deleted configuration their supports have size >=2 and are pairwise distinct, even if other supports outside the first h are zero, singleton, or repeated. The deleted types thus lie in the same h-orthogonality graph, with the additional condition that distinct types cannot intersect in exactly one coordinate anywhere among all seven bits; doubles require self-orthogonality and weight !=1.

This gives the following finite exhaustive procedure:

1. Enumerate maximal cliques in this stronger compatibility graph and reject those whose largest possible multiplicities fail validity of the FIRST h supports only. Quotient by S_h times S_(7-h) exactly as above.
2. Enumerate all multiplicities and retain configurations with the first h supports valid. Do NOT impose validity on all seven here: that would miss deletions creating singleton or coincident supports.
3. Add every possible single nonzero type occurrence t (if already present once, this doubles it; if already twice, skip by multiplicity truncation). Keep exactly those additions giving full binary pair rank and still no unit pair. Test minimality by removing one occurrence of every present type and checking that the pair rank drops. Since removing either copy of a doubled type has identical effect, this tests every possible removal. Discard nonminimal configurations (a minimal subconfiguration will be covered separately by this complete argument). Deduplicate resulting full configurations globally.
4. From each minimal configuration's actual residual generators, find and check a determinant-one seven-row basis by the exact arithmetic of Section 2. Every checked configuration succeeds.

Completeness: any full-rank configuration either has a unit pair or contains a minimal full-rank subconfiguration. For that minimal subconfiguration the deletion lemma either solves it or its deletion falls under steps 1--3 up to a column permutation. Its inverse deletion is among the tested single-type additions. Thus step 4, together with the analytic branches, covers every possible input, with no bound on original dimension.

| h | Max cliques | Feasible | Reps | Configs | Valid first h | Full additions | Minimal additions | Newly verified |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 4 | 8549 | 4222 | 97 | 2228 | 1220 | 5536 | 2856 | 2754 |
| 5 | 9893 | 3560 | 44 | 10638 | 6660 | 237350 | 12967 | 12552 |
| 6 | 19331 | 2164 | 29 | 14187 | 9145 | 333700 | 8438 | 8154 |
| 7 | 33624 | 5084 | 13 | 9514 | 7119 | 265521 | 4185 | 4084 |
| Total new | | | | | | | | 27544 |

Every newly verified configuration has determinant magnitude one. Cyclic row-order retries total 29350 candidates (3104+13192+8730+4324). The largest checked minimal configuration has eight occurrences; the counts by size and h are included in the replay output. These are configurations surviving this specific sufficient reduction, not all minimal full-rank configurations up to isomorphism. The simpler analytic branches are not counted. This completes the theorem.

## 4. Replay and limitations

From sims/ (GCC or compatible C++17 compiler with unsigned 128-bit integer type, assertions active):

    g++ -O3 -std=c++17 codim7_def.cpp -o /tmp/codim7_def
    /tmp/codim7_def
    g++ -O3 -std=c++17 codim7_full.cpp -o /tmp/codim7_full
    /tmp/codim7_full

Both programs completed locally with the exact counts above and PASS. All possible nonzero type masks are 1..127. Clique enumeration uses the complete Bron--Kerbosch recursion from the preceding proof; rank is exact GF(2) elimination. No probabilistic search or floating-point validity test. Generator coordinates <=5 in the first stage (at most eleven distinct types), and <=4 in the full-rank stage (at most eight occurrences among tested configurations). Fraction-free elimination uses checked exact division and 64-bit integers; Hadamard bounds on minors and their products are far below 2^63. Candidate-pivot heuristics do not certify bases; exact determinant and the mod-two lower bound do.

[Lean](../sims/CodeDeletion7.lean) checks five scalar steps including vanished-pair and nested-support residual identities and the index factor; Lean 4.36.0-rc2, only standard axioms (propext, Classical.choice, Quot.sound). The general lifting, rank/lattice bridge and enumeration are analytic plus C++, not end-to-end formalized.

The deletion lifting and minimal-full-rank reduction are dimension-independent and can be used for codimension >=8. Priority of these companion results is not exhaustively assessed. General dimension>=6 and simplified codimension>=8 remain open. No original-solution count.
