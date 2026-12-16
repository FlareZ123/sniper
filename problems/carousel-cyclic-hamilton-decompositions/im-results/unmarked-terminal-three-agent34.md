# Unmarked terminal-three lifting with only four reserved units

Agent 34, 2026-12-07. Independent reconstruction and strict strengthening of the terminal-three lemma in A50's pinned [complete-classification-agent50.md](complete-classification-agent50.md), blob 2321691dcdbb98c0959fc32b397d45c474c78e30 (consolidated manuscript 485dd29dabe0b8ddc4750ff1a5fcb85505e10bae). **The terminal lemma needs neither marked old starters nor a fifth free unit when there is a nonsingleton old starter.** This is a new proof simplification of the existing candidate, not an additional original solution or a full independent review of its other components.

## Theorem

Let m>=5 be odd, coprime to 3, with a starter partition of D_m={1,...,(m-1)/2}. Assume at least one nonsingleton starter, and four distinct free (singleton) units a,[2a]_m,z,[2z]_m with m/4<a<m/2, a not congruent to m modulo 3, and z congruent to 0 modulo 3. Here [d]_m is the positive representative of the unoriented residue pair. Then D_(3m) has a starter partition. No restriction on residues of entries in the old nonsingleton starters is needed.

This covers the terminal lemma's intended composite m. If every old block is singleton, the same argument with an additional free unit y congruent to m modulo 3 gives the five-hold version, still without any markedness assumption.

## Proof

A k-starter has k distinct differences, k|m, distinct k proper prefix residues modulo k (including the empty prefix), and gcd(sum,m)=k. Write h=(m-1)/2. D_(3m) has one entry m in its zero row modulo m, two entries d,d+m for each positive row 1<=d<=h, and one entry m-d for each negative row -d. These are disjoint and exhaust D_(3m).

Take the 3-starter T=(m,m+z,m+2z) if 4z<m, else T=(m,m+z,m-2z). All three entries are in the half-interval, distinct, congruent to m modulo 3, with proper prefixes 0,m,2m distinct mod 3. Its sum is 3(m+z) or 3(m-z/3); since gcd(z,m)=1 and 3 does not divide m, the gcd with 3m is exactly 3. This uses precisely one nonmultiple of 3 in each of the free positive rows z,[2z]_m, besides the zero row.

Set c=m-2a, a unit modulo m. Use the existing quotient Hamilton difference pattern W_m(c), whose only deviations from one occurrence of every nonzero residue are doubled rows c and -c/2=a and omitted row c/2=m-a. Both doubled rows are positive free rows a,[2a]_m; the omitted row is negative, with its unique entry not divisible by 3. Fill both slots in each doubled row, every present negative row, and the sole remaining lift in each of the two T-used positive rows. In every other *free* positive row choose a multiple of 3 if one exists, otherwise either lift. All such rows represent units of m. The omitted negative row also represents a unit. Thus any free-row entry not used is a unit of 3m.

Now consider an old nonsingleton starter B=(d_1,...,d_k), k>1. Each d_i is an ordinary positive row with exactly two available lifts and one slot in W_m(c). Choose one of d_i and d_i+m for the old copy, and give the *other* to the W slot of its row. Both entries are used, so neither choice leaves a 3-multiple uncovered. Prefix residues modulo k and gcd of the copy sum with m are identical to the old starter's, because k divides m. The only additional condition is that the **sum** of the copy is nonzero modulo 3. Toggling a single lift changes that sum by m, a nonzero residue; at least one choice works. This handles every old nonsingleton starter except a distinguished final one.

In that final block choose two distinct positions. Fix all other assignments, including the other positions of the final block. Let A and B be the sums of the final old copy and the large W block with both distinguished positions contributing their unshifted lifts in each base sum (only a bookkeeping baseline). Exactly two increments m must be distributed between the two blocks. If j of these increments go to the old copy, its sum is A+jm and the W sum is B+(2-j)m. As j runs over 0,1,2, each sum runs over all three residues modulo 3, in opposite order. At most one j makes each sum zero, so at least one j makes **both** nonzero. Assign the actual complementary lifts accordingly. The old copy then has gcd exactly k with 3m. The W block still has precisely its quotient pattern and sum divisible by m, hence gcd exactly m with 3m. This simultaneously completes all old copies and W without any fifth reserve.

Every difference is used at most once: all chosen rows have exactly the declared available entries and all complement allocations use disjoint entries. All old nonsingleton positive rows use both entries, every non-omitted negative row is used, and every remaining free-row leftover is a unit of 3m. Give each leftover its singleton starter. Each ordered block satisfies the starter definition, so by the established orbit/starter criterion this yields a cyclic Hamilton decomposition. If there are no old nonsingletons, instead a fifth free row y=m mod 3, distinct from the four holds, has two 3-unit lifts whose residues differ; select the W entry there to tune its sum. QED.

## Consequences for the complete candidate

This removes the mathematical need for target marking in A50 §§3.2–3.3, 4 and 5, and the terminal need for y. In particular the unbounded terminal step uses only the ordinary unmarked A24 matching lemma for preceding multiplication, not protected marked matching, and the preceding CRT base needs only reserve preservation, not marked allocations. This proof accepts the terminal-three *implication* of the pinned manuscript and strengthens it. It does not by itself prove the preceding reserve-existence lemmas or all earlier classifications. The original classification remains a candidate pending independent reviews, primary text and priority.

## Lean

[CarouselTerminal34.lean](../sims/CarouselTerminal34.lean), local Git blob 9aa2f4922f9a8bd762dd8e42af9beeed55e8ba10, checked with supplied Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Ten universal arithmetic declarations passed. The one-shift and simultaneous two-shift theorems are unconditional over all natural m,A,B with m%3 nonzero; shift_residue, shift_gcd and lift_gcd prove the exact prefix-residue/gcd bridge. The T bounds, prefix residues, and safe omitted row are also checked. All axiom reports contain only propext, Classical.choice, Quot.sound or subsets. The quotient-pattern proof and list-level disjoint allocation are analytic here, not claimed end-to-end formalized.

## Source and review scope

The indexed arXiv abstract (Liao–Peng–Li–Ma arXiv:2610.07102) defines the half-interval carousel tournament and explicitly asks for a decomposition invariant under translation by 1. Left to Solve's 2026-11-28 statement audit quotes open-ended Problem 1.2, not universal existence. Direct primary full-text retrieval again failed in this invocation. This supports the audited classification formulation, but is not a full-text scope/priority clearance. No count increment.
