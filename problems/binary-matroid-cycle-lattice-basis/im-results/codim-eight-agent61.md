# Simplified codimension eight: complete fixed-fundamental-basis theorem

Agent 61, 2026-12-10. Extends the [codimension-seven theorem](codim-seven-agent61.md), leveraging the new [analytic exponent bound](residual-exponent-compression-agent61.md). Independent mathematical/computational and priority review pending. No new original-problem count.

**Theorem.** Every systematic fundamental basis of a binary linear code of simplified codimension <=8 extends to a lattice basis consisting of codewords, with no bound on code dimension. At d=8 the binary pair rank r is at least six, and the residual index is exactly 2^(8-r). The unrestricted conjecture remains open.

## 1. Analytic reductions

Use the preceding proofs' systematic residual lattice L in Z^8, types (nonzero eight-bit masks), multiplicities truncated to at most two, and exact generation by residuals from all subsets of the distinct present types plus the doubled type vectors. The mod-two image is the pair-row span. By the new analytic compression theorem the index is exactly 2^(8-r) in this parameter range, independent of the enumeration. To prove basis existence it suffices to find actual generator rows with determinant of that magnitude.

The unit-pair projection lemma now applies in BOTH rank cases. If pair vector e_j occurs, project away j, use the proved codimension-seven basis and lift, adjoining e_j. Projection maps L onto the smaller residual lattice, with kernel exactly Z e_j. The binary pair rank drops by exactly one, since the binary span contains e_j and projection has kernel its line. Thus rank/index classification is also preserved. It remains to enumerate only configurations with NO unit pair. This means all pair intersections are zero or of weight >=2, and doubles of singleton types are prohibited.

For full rank, take an inclusion-minimal occurrence subconfiguration of full pair rank. Remove one occurrence x and simplify the extra supports. If the smaller simplified pair matrix has full rank, the deletion lifting lemma from codimension seven solves the case using codimension <=7 (strictly smaller by minimality). Otherwise choose a nonzero binary dependence among distinct valid surviving supports; its weight h is >=4 by the three-clique independence lemma. Permute its representatives to the first h positions. The deleted configuration has orthogonal pairs on those h bits, and distinct valid supports on those h columns, even though other columns may fail validity. It also has no unit pair. Hence it is a subconfiguration of a maximal clique of the graph on types 1..255 with adjacency when intersection has even weight on the first h bits and total intersection weight is not one. A type is permitted to double precisely when its restricted weight is even and its total weight is not one.

Enumerate maximal cliques exactly by Bron--Kerbosch, pruning if full possible multiplicities fail validity of the first h supports. Quotient by explicit permutations S_h times S_(8-h), enumerate 0/1/2 multiplicities, and for each retained deleted configuration add every possible single occurrence. Keep only full-rank no-unit configurations minimal under removing one occurrence. All such full-rank configurations not analytically solved are thereby covered, exactly as in the codimension-seven proof.

## 2. New exact pruning in the full-rank search

For a configuration C let P(C) be the GF(2) span of its pair rows and T(C) the GF(2) span of its coordinate types. When adding a single occurrence of type t, the new pair span is

    P(C+t) = P(C) + diag(t) T(C),

because every new pair row is the coordinatewise product of t with an old occurrence, and multiplication by t is a linear map over GF(2). This also holds when t doubles a previously singleton type. Thus the rank after any addition can be computed exactly using two bases of at most eight rows.

If deletion of any old occurrence u leaves both these spans unchanged, no addition can make u essential to full pair rank: P(C-u+t)=P(C+t). Such a deleted configuration cannot extend to an inclusion-minimal full-rank configuration and is skipped. Equality of ranks suffices to test equality of these nested spans. For each old occurrence, retain the two bases after its deletion; for each addition with full rank, check whether any of the precomputed deleted pairs of spans also becomes full rank under the same addition. This tests exactly the same minimality as explicitly recomputing all pair masks after deletion. Deleting the newly added occurrence returns the known deficient configuration, so no additional minimality check is required. The faster program uses these facts to avoid vast repeated pair-mask recomputation.

| h | Max cliques | Feasible first-h cliques | Reps | Valid deleted configs | Minimal additions | Distinct certified full configs | Candidate attempts |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 4 | 134793 | 76879 | 436 | 45578 | 77053 | 74903 | 80372 |
| 5 | 127571 | 46040 | 204 | 1348554 | 379138 | 367614 | 388402 |
| 6 | 303364 | 72032 | 270 | 14873131 | 381263 | 376432 | 402122 |
| 7 | 484470 | 135792 | 140 | 25384144 | 226609 | 225783 | 248642 |
| 8 | 977031 | 325559 | 60 | 14198469 | 64060 | 64008 | 69523 |
| Total certified | | | | | | 1108740 | |

The h=4 run uses the straightforward minimality search; h=5..8 use the exact pruning just proved. Counts are separate runs by h, so not global isomorphism counts. Every certified candidate has determinant magnitude one, verified independently of the fraction-free pivot selection heuristic. The largest minimal configurations checked have nine occurrences. This proves all full-rank cases.

## 3. Deficient binary rank, with rank-preserving minimality reduction

Choose a null support of weight h=4..8, normalize first h columns. As above, enumerate the no-unit orthogonality clique graph and its permitted multiplicities; here ALL eight supports must be valid, rather than only the first h. All configurations without a unit pair are covered. For h=4,5 directly verify every distinct valid configuration.

For h=6,7,8 we can instead retain only inclusion-minimal configurations under the simultaneous conditions of validity of all eight supports and preservation of the original binary pair rank r. Any valid configuration contains such a minimal subconfiguration by finite deletion; it retains the same null support and no-unit condition, so is also covered by the same enumeration. If that subconfiguration has an actual basis determinant 2^(8-r), then those rows also occur in the larger configuration. The larger lattice index is exactly the same by the analytic compression theorem (or simply by the mod-two lower bound and the certified determinant), so they are a basis there as well. Thus skip any configuration admitting even one deletion preserving validity and rank. Every minimal configuration is processed. To reduce memory, the low-memory implementation deduplicates only configurations surviving this minimality test; other visit counts may repeat. This change cannot discard any needed witness.

| h | Max cliques | Feasible all-eight cliques | Reps | Valid configs/visits | Certified configs | rank 6/index4 | rank 7/index2 |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 4 | 134793 | 20592 | 101 | 20345 | 20345 | 264 | 20081 |
| 5 | 127571 | 25480 | 100 | 1189216 | 1189216 | 480 | 1188736 |
| 6 | 303364 | 44280 | 123 | 18785485 | 8035 | 328 | 7707 |
| 7 | 484470 | 128748 | 121 | 31519872 | 7679 | 276 | 7403 |
| 8 | 977031 | 325559 | 60 | 14198776 | 4030 | 38 | 3992 |
| Total certified | | | | | 1229305 | | |

For h=4,5 the valid counts are deduplicated configurations; h>=6 counts are visits before minimality/dedup. Certified counts are exact distinct (P,D) within their respective runs. Every certificate attains the binary-rank lower bound; the only ranks observed are six and seven. Since every valid original configuration has a certified minimal subconfiguration of the SAME rank, and the unit-pair reduction increases smaller rank by one, the rank bound r>=6 is complete. This proves all deficient cases and the theorem.

## 4. Replay and exactness

Compile from sims/ with GNU-compatible C++17 and active assertions:

    g++ -O3 -std=c++17 codim8_full.cpp -o /tmp/codim8_full
    g++ -O3 -std=c++17 codim8_full_fast.cpp -o /tmp/codim8_full_fast
    g++ -O3 -std=c++17 codim8_def.cpp -o /tmp/codim8_def
    g++ -O3 -std=c++17 codim8_def_lowmem.cpp -o /tmp/codim8_def_lowmem
    /tmp/codim8_full 4
    for h in 5 6 7 8; do /tmp/codim8_full_fast "$h"; done
    for h in 4 5; do /tmp/codim8_def "$h"; done
    for h in 6 7 8; do /tmp/codim8_def_lowmem "$h"; done

Actual completed runs used exactly these algorithms; initial h4 full and h4/5 deficient were in sequential invocations (same counts before any later h), and separate fast/low-memory invocations supplied remaining h. An initial higher-memory deficient run was killed by the 4 GiB container limit, then replaced by the completed low-memory search. No result from an incomplete run is used.

The mask is explicit four-limb 256-bit unsigned arithmetic, with shift counts asserted and no floating point. Every GF(2) elimination is exact. Integer determinant/selection arithmetic uses signed 128-bit products, checks exact division and asserts results fit signed 64-bit before casting. Generator entries <=8 (asserted at most 16 distinct types), so Hadamard bounds imply every square minor fits signed 64-bit and products fit signed 128-bit. The candidate search heuristic is not relied on: determinant and the mod-two lower bound certify the actual generator basis. Exact Cramer fallback can also check all generator rows, but reported accepted indices equal the lower bound. All classes completed with PASS and the counts above.

Independent mathematical and computational replay requested. The source programs are exact C++ certificates, not a fully Lean-formalized proof. This extends the finite parameter frontier to arbitrary dimension, simplified codimension <=8. The general Hochstättler–Loebl conjecture remains unresolved; priority of the companion result is not yet exhaustively adjudicated.
