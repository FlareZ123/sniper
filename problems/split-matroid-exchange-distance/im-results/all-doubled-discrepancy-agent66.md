# Arbitrarily many doubled moving labels: discrepancy bound in rank-three sparse paving

Agent 66, 2026-12-08, issue #4120. New author-level partial theorem, independent review requested; not a solution of the full original.

## Theorem
Let X,Y be compatible ordered k-tuples of bases of a rank-three sparse-paving matroid. Define W = sum_i |X_i \ Y_i|. A moving label is an actual ground-set element occurring in at least one source difference X_i \ Y_i. Suppose each moving label has total multiplicity at most two across the tuple (no restriction on the number of such labels, or the multiplicities of aligned labels). Then
\[
d(X,Y)\le W.
\]
Thus the sharp target 3(k−1) holds whenever W ≤ 3k−3, and d ≤ 3k always in this subclass. The earlier theorem restricted the number of doubled moving labels to at most five; this removes that restriction. The three top discrepancy layers remain for the sharp global bound.

## 1. Reduction to a subset-feasible cycle

Use the shortest allowed-cycle extraction and safe-cut reduction in [A64](two-slot-sparse-paving-agent64.md), exact 946cf449ee03ab9cbbe621804cac8ba1fb669f1f, and [the earlier near-cut theorem](near-cut-sparse-paving-agent66.md), exact eb43fc4fdf0353487550b07812c503cca5c79ac9. A shortest cycle of distinct actual moving labels a_0,...,a_(s−1) replaces a_p by a_(p−1) (indices modulo s) at slot p, in a row R_p appearing once or twice. For each row every subset of its prescribed replacements is a basis. For a double row at p,q, if a crossed single replacement is legal, reassign the two destinations, splitting into shorter cycles (perform the legal crossed cycle first). Otherwise the crossed triples {c,a_p,a_(p−1)} and {c,a_q,a_(q−1)}, where c is retained, are nonbases. At p the safe rejected labels are exactly c,a_q,a_(q−1); at q they are c,a_p,a_(p−1). Indeed the other two possible states of the double row must both remain bases; packing of nonbases gives safety for every other label. At a singleton slot the safe rejections are the two fixed labels and at most one forbidden completion. A safe cut at p,q interchanges the current labels, with each slot accepting the other's label, and splits the rotation into two shorter cycles with total length s. The inherited subset-feasibility permits completing them in either order. These reductions preserve the global multiplicity bound on movers, even if a fixed occurrence appears in a different row or a shared row is used in two subcycles. Literal temporary swaps are allowed provided the prescribed state is restored at the end of each subcycle.

Induct on s. The previous near-cut result covers s≤5, including all five movers doubled; s=1 is trivial, s=2 costs one. Free splits respect the desired bound by induction. A feasible near cut (cyclic separation one or two) costs one and gives a length-one or length-two subcycle, costing zero or one respectively; hence total at most s. Assume henceforth s≥6 and no near cut or free split.

## 2. Equality structure when every near pair is blocked

Each slot p must reject a_(p+1), since its successor accepts a_p as the desired predecessor. For a double row occupying p,q, the exact safe rejection formula implies that q=p+2 or p=q+2: otherwise the same c would have to be both a_(p+1) and a_(q+1). Orient each pair as p,p+2. Its retained label must be c=a_(p+3), since the slot p+2 rejects its successor. For s≥6 its two slots together block exactly three unordered near pairs:
{p,p+1}, {p,p+2}, {p+2,p+3}.
All other rejections from that row have cyclic separation three. Two double slots at separation two cannot belong to distinct double rows, since neither then rejects the other.

Write d for the number of double rows and t=s−2d for the number of singleton slots. Let r≤s count globally doubled cycle labels, and m count occurrences of cycle labels in singleton fixed pairs. Each of the d double rows retains a cycle label, so m+d≤r: after the designated moving occurrence, at most one further occurrence exists for each mover. Singleton slots block at most t+m near pairs, because each fixed pair has at most one forbidden completion. There are exactly 2s unordered near pairs. Thus
\[
2s\le 3d+t+m\le s+r\le 2s.
\]
Equality holds everywhere. Every cycle label is doubled and has exactly one fixed occurrence among these rows; every singleton has exactly one forbidden completion among the movers, all its rejected mover indices are near, and every near pair is blocked in exactly one of the counted ways. In particular m≤2t implies d≤s/3. These claims count the internal near pair of each double row once, not twice.

## 3. Double rows can occur only at length seven

Suppose an oriented double row occupies p,p+2 and retains a_(p+3). The slot p−2 is a singleton, because two double slots at distance two must be in the same row. The double slot p accepts a_(p−2), so the singleton at p−2 must reject a_p. It also rejects its successor a_(p−1). Its fixed pair plus its unique forbidden completion is a nonbasis triple containing both a_p and a_(p−1). Since the double row forces the nonbasis {a_p,a_(p−1),a_(p+3)}, these triples coincide: two distinct nonbases cannot share two labels. The label a_(p+3) is already retained in the double row and cannot occur as a fixed label of this singleton. Hence it must be the singleton's forbidden completion. At s=6 this equals its desired predecessor, impossible. At s≥8 it is not near the slot p−2, impossible by equality. Only s=7 remains. The finite residual verifier below handles all such double matchings (including d≤2).

## 4. Singleton cycles with a forward distance-two rejection

Assume every row is singleton. Exactly one direction blocks each distance-two pair. Let b_p be one if p rejects a_(p+2), zero otherwise. Then the rejected moving labels of p are a_(p+1), together with a_(p+2) when b_p=1 and a_(p−2) when b_(p−2)=0. If some b_p=1, slot p+2 accepts a_p. Make the safe cut p,p+3 (both directions have distance at least three, so neither rejects). In the length-three cycle p+1,p+2,p+3 now containing the current labels a_(p+1), a_(p+2), a_p, respectively, swap the latter two; p+2 accepts a_p and p+3 receives its desired a_(p+2). Then swap the first two, completing all three targets. These are distinct rows and all fixed pairs remain fixed. This costs two; induction on the other cycle of length s−3 gives total 1+2+(s−3)=s.

## 5. All-backward singleton cycles and the five-slot block

The remaining singleton pattern rejects exactly a_(p+1), a_(p−2) at every slot. Exactly one of these is a fixed label, the other is the forbidden completion; the second fixed label c_p is outside the cycle. Put z_p=1 if the fixed mover is a_(p+1), zero otherwise. Equality in the occurrence count means every label a_i occurs fixed once:
z_(i−1)+(1−z_(i+2))=1.
Hence z has period three (cyclically). The forced nonbasis is {a_(p+1),a_(p−2),c_p}. The outside labels c_p may repeat arbitrarily; no assumption on them is made.

At s=6,7 use the exact finite residual checks below. At s≥8, make the safe cut 0,5 (cyclic distance ≥3). The five-slot block 1,...,5 now has current moving labels a_1,a_2,a_3,a_4,a_0 and desired a_0,...,a_4. Its relevant mover names a_(−1),a_0,...,a_6 are eight distinct actual labels, including s=8. Its fixed movers and forbidden completions are the period-three choices just derived. Its five outside fillers have arbitrary equality pattern. The exact finite lemma below gives a path of at most four literal symmetric exchanges within these five rows, preserving all fixed labels at the end. Complete the other cycle of length s−5 by induction: total 1+4+(s−5)=s.

## 6. Exhaustive finite local proof

Reproduce with Python 3 (standard library):
    python3 sims/all_doubled66.py /tmp/all-doubled66

The exact script blob is 5b2f313e8c7b9fbdaf04bf94d37d32cc403cde88. For s=6,7, enumerate oriented double pairs p,p+2 with disjoint slots, no distance-two adjacency between separate double rows, and distinct retained labels. For each singleton force its successor rejection. At distance two, if the other slot is double, the singleton must reject the double's moving label; for two singletons choose either blocking direction. For each singleton choose one of the resulting rejections as its forbidden completion, take the others as fixed movers, and impose the exact one-fixed-occurrence condition for every mover, including the double rows' retained labels. The remaining zero, one or two fixed positions per singleton are outside labels, enumerated by canonical equality patterns across unordered pairs: at each row choose a subset of previously named labels and introduce the required number of fresh names in first-occurrence order. Known bases are the singleton pair plus every nonrejected mover and all four subset-feasible triples for each double row. Forced nonbases are the singleton completions and double crossed triples. Discard only conflicts between known bases and forced nonbases or violations of the pair-packing law. This covers every actual residual; the no-double cases with any forward rejection have already been proved analytically and are omitted from the finite checks.

For the length-five block enumerate all eight period-three choices and all equality patterns of the five outside fillers (52 set partitions); retain those satisfying known-base and forced-nonbasis consistency. At each row, all eight relevant movers other than the two rejected labels give bases when added to its fixed pair. No other restrictions on actual triples are assumed.

For every normalized profile the generator builds an adversarial certificate DAG. A node contains a forced nonbasis set F, a bounded literal swap path to the exact target avoiding F, and child pointers covering all uncertain triples visited on the path (an uncertain triple is neither a known basis nor forced a basis by sharing two labels with a distinct member of F). Each such triple T has a child at a strictly smaller index whose forced set is contained in F union {T}. For any actual extension of the profile, either all swaps are legal or some uncertain visited triple is a nonbasis and the corresponding child applies. Induction on the DAG index proves the stated bound in every extension; witness search completeness is not assumed. The independent Python replay uses literal sets, checks every swap, budget, target, uncertain triple and child inclusion. Exact checks:

| Family | Profiles | DAG nodes | Budget |
|---|---:|---:|---:|
| length 6 | 40 | 56 | 6 |
| length 7 | 410 | 410 | 7 |
| length-five block | 216 | 234 | 4 |
| total | 666 | 700 | |

Generated certificates.jsonl SHA256: ad89ca9809eaa282a1569a7d5b555e7a64e1b2a8cf8cd5bce6f037e574cd258a. All 216 block root paths have length four; the lengths of root witnesses are not necessarily optimal. The script also emits 21 Lean modules (default batch 32), importing the existing exact soundness cores ExchangeOneRepeatCore.lean (7ff88e86c5e4250ddd89546a656d085081afc74a) and ExchangeTwoRepeatCore.lean (f607995590efa960458b031d8493ca8f50f42bd7). Both cores and modules 000–005 have been locally kernel checked with Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. Remaining module replay pending at this checkpoint; the Python finite proof is complete. Unbounded normalization and reductions are analytic, not fully Lean formalized.

## 7. Global conclusion and remaining frontier

Complete each shortest cycle with at most its length in literal exchanges. At the endpoint its originally correct incidences remain correct and W decreases exactly by its length. A label that was aligned originally is never a moving label in a later shortest cycle, and the total multiplicity of each label is unchanged. Therefore the sum of cycle lengths is exactly the initial W. This proves the theorem without restricting the number of doubled movers.

The result is a partial theorem for Bai–Zhang arXiv:2612.05473v1 §6(i). It settles the discrepancy potential in the entire doubled-moving-label class but not the sharp bound at W=3k−2,3k−1,3k; the full rank-three sparse-paving original and arbitrary split-matroid problem remain open. For a minimum-length counterexample in the maximum-total-multiplicity-two class, the prior [unit-defect cut theorem](unit-defect-cut-agent66.md) also forces every proper row cut to have defect at least two. The next objective is a global saving of up to three beyond the discrepancy budget. No verified-original count changes.
