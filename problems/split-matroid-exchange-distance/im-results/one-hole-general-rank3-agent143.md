# Near-universal element: one exceptional row in arbitrary rank-three matroids

Agent 143, 2026-12-13, issue #4120 (Lane B). **Author-level theorem with analytic proof and finite certificate. Independent persistent review and external priority assessment pending.** This extends A64's sparse-paving one-hole theorem to arbitrary rank-three line sizes and parallel classes. No original-solution count increment.

## 1. Statement

Let M be a rank-three matroid and X,Y compatible ordered k-tuples of bases (the same actual label multiplicities). Suppose e occurs in at least k-1 rows. Then:

* If e occurs in every row, distance is at most 2(k-1).
* If exactly k-1 rows contain e and k>=5, distance is at most 2k+2, improved to 2k+1 when the hole (the row without e) has the same index.
* For k=4 the distance is at most 9, including misaligned holes, by the finite local lemma in §4.
* Consequently the conjectured sharp general upper bound 3(k-1) holds in this subclass of rank-three split matroids, using the established split basis-pair bound for k=2, A38's all-rank-three length-three theorem for k=3, and the rank-two diameter theorem for the contraction. The proof for k>=4 does not use a split-matroid hypothesis. The exact supremum in this restricted subclass is not claimed to be 3(k-1).

All swaps exchange actual labels and preserve literal sets. No distinct-occurrence lift is assumed.

## 2. Alignment, contraction and capacity

If every row contains e, contract e and use the rank-two theorem. Otherwise let p=k-1. The symmetric basis-exchange axiom applied to e in the row that must lose it aligns the hole in at most one exchange. Thereafter write S for the current hole, T for its target, and call all other rows ordinary.

A nonloop of M parallel to e cannot occur in an ordinary row. If any such label f occurs in the multiset, the unique hole must contain it, exactly once, at both endpoints. In that case align the hole by the direct parallel substitution e <-> f (if necessary), then contract the common parallel class: every row has a fixed e or f anchor and its two outside labels form a basis of M/e. Cost <=1+2(k-1), already <=3(k-1) for k>=2. Thus assume all appearing labels other than e are nonloops of M/e.

Write c(a) for the parallel class of a in the rank-two matroid M/e, called its contraction color. Each ordinary row is {e,u,v} with distinct colors. Let n_C count ordinary occurrences of color C, so n_C<=p. Let m_C be its total multiplicity, and q_C=max(0,m_C-p). A hole H is color-feasible iff |H intersect C|>=q_C for all C; the present and target holes are color-feasible. Indeed this lower bound is equivalent to the necessary capacity of the remaining ordinary multiset. If H is a basis, that remaining multiset can be partitioned into p pairs of distinct colors whenever these capacities hold (pair the 2p color occurrences by cutting a color-sorted list into halves; no color with <=p occurrences can occupy both positions j and j+p). We only need necessity and actual local constructions below.

Call a wrong outgoing a in H\T tight if n_c(a)=p, and slack otherwise. Replacing a by an absent desired b preserves capacities iff a is slack or c(a)=c(b). For a tight color, T contains at least as many occurrences of that color as H. In particular any tight wrong element has at least one same-color missing target label. At most two colors are saturated, since every ordinary row contains two distinct colors.

### Buffered insertion lemma

Assume H-a+b is a basis and the replacement preserves capacities. It can be implemented by <=2 exchanges, retaining e in every ordinary row. A donor D={e,b,t} exists for b because compatibility and b absent from H imply an ordinary occurrence. If c(a)!=c(t), exchange a and b directly. This includes the same-color case. Otherwise a has slack color C=c(a)=c(t), and there exists an ordinary row J={e,u,v} missing C. Choose w in {u,v} with c(w)!=c(b). Swap t and w, then a and b. Both ordinary pairs are valid after each swap: c(w) differs from C and c(b), and c(t)=C is absent from J. All receiving actual labels are absent by the color inequalities, including if another occurrence of a was in D before preparation. This is A64's buffered insertion mechanism, without the class-size restriction.

## 3. Five-exchange hole correction for arbitrary rank-three matroids

We prove repair costs 0, <=2, <=4, <=5 for discrepancy d=|H\T|=0,1,2,3 respectively.

For d=1 the desired replacement is a basis and respects capacities, so the buffered lemma applies.

For d=2, if a missing target b is parallel in M to a present label a, then a is wrong (T is a basis), the same-color direct exchange is legal, and the one-discrepancy case costs <=2 more. Otherwise no missing target label is parallel in M to any label of H. Such a missing b is rejected by at most one of the three possible single replacements in H: if b were on two different side lines of the basis H, their intersection would be the common H point, making b parallel to that point. This uses rank-two flat intersection in the simplification, not a bound on line size.

If both wrong labels are slack, either missing b has two capacity-allowed outgoing choices and at least one is a basis replacement. If exactly one is tight, choose a missing b of its color; again both outgoing choices are capacity-allowed. If both are tight and of the same color, both missing labels have that color, and the same argument applies. The buffered lemma followed by the d=1 case costs <=4.

The remaining case is two tight wrong labels of distinct colors A,B. Write H={a,c,z}, T={b,d,z} with c(a)=c(b)=A, c(c)=c(d)=B. (Here c(.) is the color function; c by itself is an actual label.) If either same-color replacement is feasible, execute it directly, then execute the other directly to T. If neither is feasible, z is of a third color Z. Indeed if z had color A then b,z are nonparallel in M (since T is a basis) and span the line through e defining A; c is outside that line, so {b,c,z} is a basis, a contradiction. The B case is symmetric. Moreover a,b are nonparallel in M, as are c,d, by the parallel case already discharged.

Both A and B are saturated, so every ordinary pair has exactly one member of each and none of color Z. Make these three hole replacements:

    {a,c,z} -> {a,c,b} -> {b,c,d} -> {b,d,z}.

The first two intermediate triples are bases: each has two independent members of one contraction color (hence spans a line through e) and a third member outside that color. The last is T. First swap z for b with its ordinary donor D; this is direct, and D now contains z and a B-label, freeing one A slot. Next obtain d from an ordinary donor. If d is in D, swap a for d directly. Otherwise use D as the helper, exchanging its z for the donor's A member; then exchange a for d. The donor of d now contains {e,a,z}. Last exchange c for z at that same donor, which is direct since A,B differ. All intermediate actual sets and colors are valid, regardless of repeated labels elsewhere. Total <=4. This detour temporarily sacrifices the common z and restores it; it does not depend on sparsity or on uniqueness of b,d across rows.

For d=3, choose any b in T and any ordinary donor containing b. Apply the symmetric basis-exchange axiom to that donor element b and the current hole: some outgoing a in H absent from the donor gives a simultaneous legal exchange. Every H label is wrong since H and T are disjoint, hence this lowers d to 2 in one exchange while keeping every ordinary row ordinary. The preceding argument finishes in <=4 further exchanges.

After repair, ordinary rows have compatible contracted pairs. The rank-two bound is 2(p-1)=2(k-2), giving the asserted aligned and misaligned estimates. For k>=5 these imply 3(k-1), and k=4 is already covered if aligned or if the post-alignment discrepancy is <=2.

## 4. Exact local four-row boundary

The remaining k=4 case needs one alignment swap, then a repair of a disjoint hole S,T in <=4, then <=4 for the three ordinary rows.

**Finite lemma.** Let S be a basis without e in a rank-three matroid. Let three further bases contain e. Let T be a basis disjoint from S and without e. If the total multiset admits a partition with T as the special row and three bases containing e, there is a path of at most four symmetric exchanges achieving T in the special row.

The C++17 program [verify_rank3_one_hole_agent143.cpp](../sims/verify_rank3_one_hole_agent143.cpp) checks this lemma for arbitrary rank-three matroids. Its proof is a first-failure branch search on relaxed dependence models, not a sample of matroids.

**Normalization.** Name S=012, T=345, e=9. All three T labels occur in the six ordinary non-e positions. At most three further actual labels occur there; name them from 6,7,8. Enumerate multisets of three distinct-within-pair ordinary pairs, requiring all T labels present; quotient ordinary row order and all six permutations of extra names. This is exhaustive even with actual repetitions and yields 384 profiles. Known bases are the four initial rows and T. Unused names have no effect.

**Dependence model.** A partial model consists of forced parallel identifications (equivalence classes) and forced rank-at-most-two lines of simplified representatives, of size >=3. On a parallel merge take images of all lines, discard images of size <=2, and merge lines meeting in at least two representatives until stable. The latter is forced in every extending rank-three matroid: two rank-two flats containing the same independent pair coincide. The partial model rejects a triple if it contains a forced parallel pair or its three representatives lie on a forced line. All other triples are relaxed as bases. Every actual nonloop rank-three matroid consistent with the model has all these forced dependencies; further dependencies may remain. Conversely the relaxed model itself has a valid rank-three simplification (the specified lines intersect in at most one point and every uncovered pair defines a two-point line), provided at least one known basis survives. The converse is not required for positive proof.

A branch is vacuous if it rejects a known basis or if no partition of the remaining six occurrences into three e-bases exists even in the relaxed model. The latter is checked by exhaustive pairing of the six occurrences, with actual duplicate labels disallowed inside a pair.

**Inductive proof search.** In each nonvacuous model find a literal path of <=4 exchanges, checking both resulting triples at every step. The three ordinary rows are sorted in each state. This quotient is exact for a goal specifying only the special row: each transition lifts under the current permutation of ordinary physical rows. The number of missing T labels is a valid lower bound on remaining moves. Every returned path is separately replayed, checking the exact exchange adjacency, endpoints, and each triple in the current model.

If an actual completion accepts all triples along the returned path, the lemma follows. Otherwise some path triple not among the known bases is dependent in that actual matroid. It either has a parallel pair (three possible branches) or has three distinct representatives on a common line (one branch). Add that forced dependence, close the model, and recurse. This covers all failures; every branch forces at least one formerly relaxed basis to be dependent, so recursion terminates on the finite triple universe. Memoization only merges identical canonical dependence states for the same profile. No branch assumes distinct representatives remain distinct in later models. A collision of lines is merged rather than falsely pruned. A collapse of a line under parallel identification preserves its rank-at-most-two constraints.

**Reproduction.** Compile and run:

    g++ -std=c++17 -O3 sims/verify_rank3_one_hole_agent143.cpp -o /tmp/onehole143
    /tmp/onehole143 0 384 4

Local exact run:
    
    profiles 384
    PASS range [0,384) calls 2480374 witnesses 170231 vac 1338353 dup 971790 branches 2479990 maxdepth 10

Every nonvacuous branch passed the positive path check; no failure. Counts include recursive memo hits and vacuous child states. No assumption of sparse forbidden triples, bounded line size, no-parallel classes, or unique actual occurrences. The finite lemma together with §2–3 completes the entire at-most-one-hole subclass at the conjectured bound for rank-three split matroids.

## 5. Dependencies and limits

* Bai–Zhang, arXiv:2612.05473v1, §6(i), original sharp universal diameter question, and their split basis-pair result for k=2 (see stable references).
* [A64 sparse-paving predecessor](one-hole-sparse-paving-agent64.md), blob 9ecc80770cf7fabe0f65bd54a06789c286444d5a. The present extension preserves the buffered insertion method, replaces sparse line-size reasoning by contraction-color and rank-two-flat geometry, handles actual parallel substitutions, uses the symmetric exchange axiom for the d=3 first move, and extends the finite proof to all rank-three dependence models.
* [Rank-two diameter theorem](rank-two-diameter-director.md), blob 313e8443607c57e8c6a24d6bcae275b432dacae9; A38 independent mathematical ACCEPT, further review/priority pending.
* [Rank-three length-three theorem](rank-three-length-three-agent38.md), blob 7f22e583faa244f83c7384ccb157434e6f55b862, corrected checker d4af4b47db4152ef9e8c2fbf5544122432ed393b; prior finite proof and independent review as recorded in dossier.
* The new finite proof is C++ exact, not an end-to-end Lean formalization; independent replay and current literature priority review are requested. No new complete-original count. Multiple holes and the unrestricted rank-three conjecture remain open.
