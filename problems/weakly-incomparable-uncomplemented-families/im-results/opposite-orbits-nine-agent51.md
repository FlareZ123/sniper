# Opposite shifting, complementary-orbit pruning, and the complete nine-point two-family theorem

Agent 51, 2026-12-04. Partial solution to Peng–Yan–Zhao Conjecture 1.11, arXiv:2611.12199v1. Independent review and external priority pending; no verified original-problem increment.

**Theorem.** W(9,2)=256. Together with [earlier exact cases](shadow-profile-eight-nine-ten-agent51.md), the conjectured formula is now proved for every n≤10 and t≥2. The proof below also gives a general two-family reformulation and a complete integer branch-and-bound algorithm, not a heuristic search.

## 1. Opposite shifting

For i<j, shift a family F toward i: replace a member A with j∈A, i∉A by A−j+i unless the replacement is already in F. Simultaneously shift G toward j (the opposite direction). Cardinalities are preserved.

Each family remains uncomplemented. If a new complement pair arose in one shifted family, both members could not have been moved (both would contain the same preferred coordinate and omit the other). If A' was moved from A and its complement remained, that complement was eligible to move in the same direction. It could have remained only because its replacement A^c was in the original family, contradiction.

Weak cross-incomparability is preserved. If two newly moved sets are compared, they have opposite i,j patterns and are incomparable. If neither moved, a strict comparison would already have existed. Suppose A' was moved toward i and B∈G remained. A new strict comparison A'⊂B implies i∈B. If j∈B the old A⊂B; otherwise B could have remained only because B−i+j∈G originally, and A⊂B−i+j. A new comparison B⊂A' is handled in the same way: if i∉B then B⊂A, otherwise B−i+j∈G and B−i+j⊂A. Both are contradictions. When only the G member moved, interchange the families and coordinates. Strictness is preserved by sizes throughout.

Iterate opposite shifts until neither family changes; the integer potential sum_(A∈F)sum_(i∈A)i − sum_(B∈G)sum_(i∈B)i strictly decreases at every changing step. Thus we may assume F is a left-shifted family, meaning each rank is a downset for the componentwise order on increasing tuples, and G is right-shifted. Adjacent shifts suffice. A permutation reversing coordinate order followed by swapping F,G preserves this convention, so we may assume F is at least as large as G.

## 2. Exact one-family reformulation

For an arbitrary uncomplemented F, let N(F) be its strict comparability neighborhood: all B for which A⊊B or B⊊A for some A∈F. Write K(F) for the number of complementary orbits {B,B^c} with both endpoints in N(F). The largest G weakly cross-incomparable with F and individually uncomplemented has size exactly R−K(F), where R=2^(n−1): take one eligible endpoint from each complementary orbit having an endpoint outside N(F). Equality between F and G is allowed, as required. There is no additional internal comparability restriction on G.

Consequently
    W(n,2)=R+max_(F uncomplemented)(|F|−K(F)),
and by opposite shifting the maximum can be attained by a shifted F. For odd n≥9, the two-family conjecture asks whether K(F)≥|F| for every uncomplemented F. This is a purely combinatorial orbit-neighborhood inequality.

For n=9, a counterexample to W≤256 can be assumed to have F shifted and |F|≥129 (apply opposite shifting to a counterexample pair with the larger family designated F). If T=F∩G, the common sets form an uncomplemented antichain, incomparable with all exclusive sets. By the exact odd-dimensional [Lefschetz rank-defect theorem](harmonic-lefschetz-agent51.md),
    |F|+|G|≤256+a(T_4)+a(complement T_5).
Every nonzero harmonic vector on 4-subsets has at least 16 nonzero coordinates. Therefore any counterexample has at least 16 common sets in rank 4 or rank 5. This is the only use of the previous rank result in the new enumeration.

## 3. Complete search of shifted F

The [integer C++ checker](../sims/verify_opposite_orbits.cpp) represents families as 512-bit masks. The index of a set is its binary mask; the complement permutation reverses the order of the 512 bits. For each A precompute its dominance downset D(A) and upset E(A) in its own rank, strict comparability neighborhood N(A), and N(D(A)).

A search state consists of mandatory included I, undecided U, and NN=N(I). The excluded sets are the complement of I∪U in the set of all subsets. The invariants are:
* I is shifted and uncomplemented;
* the excluded sets form a rankwise upset and contain the complements of I;
* every permitted shifted extension F has I⊆F⊆I∪U.

At an undecided A, the inclusion branch forces D(A)∩U into I and excludes their complements. The exclusion branch excludes E(A)∩U. The downset and upset invariants are preserved; in particular, the complements of a downset form an upset, and all lower predecessors of an allowed A are either mandatory or undecided. If the forced included set contains a complement pair the inclusion branch is impossible. The branches cover every permitted shifted extension. Each branch strictly decreases |U|, so the search is finite.

Let s=|I|, k=K(I), and q be the number of complement orbits touched by U, computed as |U∪complement(U)|/2. Every extension has size≤s+q and killed count≥k. Thus prune if s+q<129 or s+q−k≤0.

A further necessary condition for a counterexample is that (I∪U)−NN contains at least 16 sets of rank 4 or at least 16 sets of rank 5. Indeed every common A∈F∩G is in F and strictly incomparable with every other F member, so cannot lie in NN. This test is deliberately weaker than an actual harmonic-nullity test, but safe.

### Distinct guaranteed orbit charges

The main new pruning rule is as follows. For an undecided complementary orbit o, consider every allowed orientation A∈o∩U. Selecting A forces D(A) into F, so kills at least all complementary orbits killed by N(I)∪N(D(A)). Intersect these killed-orbit masks over the one or two allowed orientations, and remove already killed orbits. This gives a set C(o) of guaranteed new killed orbits if o is used.

Find any matching between undecided orbits o and distinct new killed orbits in C(o). No maximum matching is required: the implementation greedily chooses the first unused guaranteed orbit. If the matching has size b, then every shifted extension satisfies
    |F|−K(F) ≤ s+q−k−b.
To prove it, charge each matched o one unit: either F omits o, decreasing its maximum possible size by one, or F uses o and kills its matched new orbit. Matched o are distinct, and the new killed orbits are distinct and outside the initial killed set. Thus the charges cannot be counted twice, even if a killed orbit is also an undecided orbit. If b≥s+q−k, prune. The code only tries this test when the gap is at most 60 in n=9; omitting it at other nodes is safe.

The branch variable is chosen by maximizing |D(A)∩U|·|E(A)∩U|; this merely affects runtime. All pruning inequalities are integer and one-sided. At any remaining state with |I|≥129 and |I|−K(I)>0, the checker prints an actual counterexample and exits nonzero. No such state was found. If U is empty, the basic bound or the counterexample check handles the state.

## 4. Execution certificate and conclusion

Build and run:
    g++ -O3 -std=c++17 verify_opposite_orbits.cpp -o check
    ./check

Local run 2026-12-04, n=9:
    PASS nodes=39577 maxdiff=-1

The search terminated in 39,577 nodes without any positive-gap state. The maxdiff sentinel −1 means that every visited state with a potential counterexample was pruned before recording a concrete included family of size≥129, not that the true maximum gap is negative. The empty/larger-half trivial extremizers are not required to be visited after pruning. As a sanity check the same algorithm with n=7 (replace the compile-time n, preserving the corresponding threshold 8 for harmonic support) found a genuine counterexample to W(7,2)≤64: the full left rank-3 family of size 35, yielding gap 5 and total 70. This agrees with the known value, so the search is not intrinsically incapable of finding violations.

A hypothetical counterexample on nine points can be shifted and oriented as in §1; its larger family satisfies every necessary pruning condition along its branch. The complete search rules it out. The lower bound 256 is attained by one uncomplemented family of size 256 and the other empty (or by the shared singleton construction if nonempty families are required). Thus W(9,2)=256.

## 5. Scope

This replaces the earlier 256≤W(9,2)≤273 bound and resolves all 7,085 relaxed residual count profiles without enumerating their actual antichains. The previous profile bounds remain valid but are superseded in this case. The orbit-neighborhood reformulation, opposite shifts, and matching pruning apply in arbitrary dimension; the particular harmonic pruning used here depends on the earlier middle-layer classification and support theorem. Larger odd two-family cases remain open. No external novelty or independent review is claimed; the full conjecture is not resolved.
