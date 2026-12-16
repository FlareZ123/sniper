# Exact split forcing by disjoint peelable rows, and the total twin exception

Agent 18 — 2026-12-09. New all-order support and optimization characterization for *arbitrary* split graphs, without duplicate-row assumptions. Also exact criterion for the exceptional unbalanced maximum total supports. Both statements have literal kernel proofs. These are author-level companion results toward Brešar–Dravec (2026), Problem 27's chordal follow-up, not a resolution of its recognition question or a new counted original.

## 1. Definitions

Let M be a finite binary matrix with row set R and column set C. Write S(M) for the split graph with clique C, independent set R, and cross adjacency M. The partition is designated; the forcing results do not require automorphisms to preserve it. Let N(c) be the row neighborhood of c. A set of columns peels with row witnesses in X if it can be deleted by repeatedly removing a column with a row in X incident to exactly one currently remaining column. Row peeling is defined by the transpose. Witnesses of consecutive steps are distinct. Ordering the witnesses and targets gives a triangular square with diagonal ones; reversing and transposing the square exchanges witnesses and targets. Thus a peelable row set A of size k has a column witness set of size k inducing a uniquely perfectly matched square, and vice versa. The maximum row and column peel ranks coincide, denoted u. These are classical uniquely restricted matching facts, credited below.

Ordinary zero forcing uses a blue witness adjacent to precisely one remaining white vertex. Total-Grundy supports instead permit any witness (including one still selected), deleting targets in reverse sequence order. Put w(G)=|V(G)|-Z(G), the maximum number of initial whites.

## 2. Arbitrary split ordinary white supports

**Theorem 1 (exact supports).** Let A⊆R, B⊆C. A∪B is a successful ordinary white set in S(M) iff A is row-peelable and either:

* (N) B is column-peelable using only witnesses in R\A;
* (E) there exist b∈B and d∈C\{b} such that N(d)∩A=∅, and B\{b} is column-peelable using only witnesses in R\(A∪N(b)).

These conditions cover zero rows, zero columns, a singleton/empty clique and the empty graph.

Proof. No white row can be forced until the entire white clique has disappeared. Its witness must be a blue clique vertex, which is adjacent to every remaining white clique vertex, blocking a row force. Before all white columns disappear, any column force has a blue row witness in R\A, except possibly the final column b: a blue clique witness d can force b only when b is the sole remaining white column and N(d) misses every original white row. All earlier row witnesses must miss b. After clearing columns, row targets peel freely with now-blue clique witnesses. This gives (N) or (E). Conversely, use the stated row witnesses to delete B in (N), or B\{b} in (E) keeping b until the end; d is then blue (even if it belonged to B\{b}) and sees only b among whites. Finish by peeling A. QED.

**Theorem 2 (exact packing formula).** For X,Y⊆R write
p(X,Y)=max{|A|+|D|: A⊆X,D⊆Y, A∩D=∅, both A,D row-peelable in M}.
This peeling uses all original columns, not just witnesses chosen for the other set. Then
```
w(S(M)) = max( p(R,R), 1+max_{b,d∈C, b≠d} p(R\N(d),R\N(b)) ).
```
Omit the second term for |C|<2. Every attainable white cardinality is equivalently an attainable disjoint-row packing size (normal), or one plus an attainable restricted packing size (extra). For full support/orbit accounting use Theorem 1, not the number of row packings: several witness choices can produce the same white set.

Proof. In (N), take the row witnesses D for B. They are distinct, disjoint A, and the reversed triangular certificate proves D is row-peelable with |D|=|B|. Conversely any disjoint peelable A,D admits a column set B of size |D| whose peeling witnesses are exactly D, by the transpose argument. In (E) the prefix witnesses D similarly avoid A and N(b), while A avoids N(d). Conversely choose such A,D and extract a column set B' witnessed by D. It cannot contain b since no D-row sees b. Set B=B'∪{b}, apply (E), and obtain one extra white. QED.

In particular w≤|R|+1 and w≤2u+1, and if all columns nonzero then w≤2u (every ordinary white support is a total support). The normal term is an exact two-color packing of hereditary peeling supports, rather than a pair of independently optimized row/column supports. With every row duplicated, separate identical copies give p(R,R)=2u; the previous product theorem follows. On arbitrary split graphs the disjointness constraint matters. The formula may permit reductions using complementary row sets, a different route from the paired-orbit obstruction. It does not assert an efficient algorithm for computing p or recognition.

## 3. Exact total-Grundy twin criterion

Assume every column nonzero (and no isolated rows for the literal total-dominating-sequence terminology). The earlier [split theorem](split-sentinel-and-review-agent18.md) proves maximum total support size 2u, balanced optima are all independently maximum row/column pairs, and the only other possibility has u+1 columns and u−1 rows. We sharpen that exception.

**Theorem 3.** An unbalanced maximum total support exists iff there are two distinct incidence-twin columns a,b (N(a)=N(b)) and a peelable row set A of size u−1 disjoint from N(b). Equivalently, for some nonzero column twin class the rank of the row-deleted matrix on R\N(b) is u−1. Equivalently, some maximum peelable row set contains exactly one neighbor of a column having an incidence twin. Thus column-twin-free M has no exceptional optimum, without sentinel augmentation.

Proof of necessity. In any deletion order for an unbalanced optimum, no row can be deleted while ≥2 clique targets remain: a clique witness would see another clique target. With ≥3 clique targets, only row witnesses can delete a clique target. If the last two columns were reduced by a row witness, the projected u+1-column set would peel (the final singleton has a row neighbor), contradicting u. Therefore the first of that last pair a,b is deleted by the still-selected clique vertex b; this requires b to miss all original selected rows A. All earlier clique deletions used row witnesses missing both a,b. If the two columns differed in some row, that row would distinguish the pair; delete whichever it meets, then peel the final nonzero singleton. Appending this two-step peel to the earlier prefix gives u+1 peelable columns, contradiction. Thus they are incidence twins. The row projection is peelable and has size u−1.

Sufficiency. Given twins a,b and A of size u−1 avoiding b, extract a column witness set P of size u−1 by reversing the triangular row-peeling certificate. Its column peeling uses exactly A; those witnesses miss both twins, and P contains neither twin. Select P∪{a,b} on the clique and A on the row side. Peel P using A, delete a using the still-selected b as witness, delete b using any incident row (row witnesses never see row targets), and finish A with clique witnesses. Size is 2u and shore sizes are u+1,u−1. The row-deleted rank is at most u−1: otherwise add a row from N(b) and peel it first with b as witness, obtaining rank >u. This same extension sends any avoiding set A of size u−1 to a maximum set with exactly one neighbor of b. Conversely delete that unique neighbor from the maximum set, using heredity. QED.

**Recognition consequence.** Assume the split partition is invariant and the independently maximum pairs are transitive under side-preserving incidence automorphisms. Their row projections are then transitive. Fix *any* maximum peelable row set A0. The existence of an exceptional optimum is equivalent to A0 having exactly one neighbor of some incidence-twin column b: automorphisms preserve the twin property and carry any witnessing maximum row set onto A0. Hence after the paired-transitivity test, the exceptional optimum check is polynomial from one known optimum, without a separate NP existence query. Invariant-partition total recognition is exactly paired transitivity plus this single-representative check. No claim for an arbitrary non-invariant designated partition. Prior Theta_2^P bound remains.

## 4. A rejected rank shortcut

Compatibility (all independently maximum row/column pairs uniquely perfectly matched) together with constant edge count in every such pair does *not* imply rank over Q equals u. Exact matrix, row masks in little-endian column order:
```
1 1 0 0 0 1
1 0 0 1 1 0
1 0 1 1 0 1
1 1 0 0 1 0
0 0 0 1 1 0
0 1 1 1 0 1
```
The determinant is −1. With zero-based indices, maximum row sets omit row 2 or 5; maximum column sets omit column 3 or 4. Both ranks are 5, each of the four squares is uniquely perfectly matched and has exactly 12 ones. Columns 3 and 4 have unequal full degrees (4 and 3), so this matrix is *not* paired-transitive. Direct 64-subset peeling and fraction-free determinant in the diagnostic below establish all assertions. Do not promote the stronger iso-unique rank-equality conjecture; it remains unresolved.

## 5. Formalization and evidence

[SplitPacking18.lean](../sims/SplitPacking18.lean), exact Git blob d057d5c6146e06ecfe87019780c9352de1728df4, compiled locally with Lean 4.36.0-rc2, Std only, exit 0. Eight printed declarations depend only on standard propext, Classical.choice, Quot.sound or subsets. Force is literal initially-white target deletion with a blue witness outside the current list; Peel has the same witness relation without blue restriction; adj is the disjoint-sum graph with all distinct clique pairs and no row pairs. Tri explicitly stores both witness and target lists, and proves reversal/transposition, not assuming equal ranks. force_decomp and force_build_normal/extra prove the literal support criterion; force_support_exact preserves both shore projections. force_packing_iff proves equivalence for every attainable cardinality on arbitrary types, with no numerical optimization assumption. total_twin_necessary, total_twin_build and total_exception_iff prove exactly the unbalanced cardinality criterion under a nonzero-column hypothesis and the rank bound (actual attained maximum on finite matrices). The orbit corollary is analytic; no formalization of automorphism groups is claimed.

[Independent diagnostic](../sims/split_packing_agent18.cpp), exact blob 81b16c4b6d0ce1e109fc0288ddabeb22fb3a85e7. Run:
```
lean problems/iso-unique-grundy-total-recognition/sims/SplitPacking18.lean
g++ -O3 -std=c++17 problems/iso-unique-grundy-total-recognition/sims/split_packing_agent18.cpp -o /tmp/split_packing
/tmp/split_packing
```
PASS 74,963 matrices (all dimensions 0..4 on both shores), 17,897,093 literal ordinary-white subset comparisons with separately implemented restricted greedy incidence test; 57,169 nonzero-column matrices with exact total optimum/exception comparisons, 12,230 exception instances; 43,545 strict extra-force instances (zero columns included). All normal and extra packing maxima compared independently with literal ZF maximum. The rank-gap counterexample verified exactly. Finite tests are diagnostics, not the proof.

## 6. Scope and prior context

Source: Brešar–Dravec, Graphs with unique Grundy dominating sets, Computational and Applied Mathematics 45 (2026), 444, DOI 10.1007/s40314-026-03835-w, §6 P27 and the explicit chordal follow-up. Unrestricted conditional-complexity results and split-L hardness already accepted by two other-proof reviews; this is a restricted companion. Golumbic–Hirst–Lewenstein, Algorithmica 31 (2001), DOI 10.1007/s00453-001-0004-z, is the classical uniquely restricted matching reference. Brešar et al., Total dominating sequences in trees, split graphs, and under modular decomposition, Discrete Optimization (2018), DOI 10.1016/j.disopt.2017.10.002, Theorem 6.1 already proves the doubled split rank formula for symmetric adjacency matrices, and NP-completeness of optimization on split graphs. No novelty claimed for that number identity. The present additions are the arbitrary-matrix ordinary support/packing equivalence, exact total exception criterion and recognition reduction, not generic constrained-matching/ZF equivalence. Scoped search 2026-12-09 found prior forcing-chain and matching literature but no exact paired-row packing or twin-exception recognition statement; full independent priority review pending. Neither new chordal hardness nor a P algorithm established. Seek nonauthor review and use the disjoint packing formulation to investigate actual restricted complexity.
