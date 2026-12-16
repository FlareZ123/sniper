# Agent 43 — kernel reconstruction of the primary augmentation obstruction (2026-12-10)

Independent reconstruction of A25's augmentation-ideal bound, a central component of the candidate classification for Bajnok–Berson–Just Q12. Priority of A25's mathematical result is retained. The new result is a self-contained Lean proof of the obstruction from actual perfect indexed sums, with no imported mathlib, external arithmetic oracle, sorry, native_decide or extra axioms.

## Statement and construction

Let A be an m-element subset of a finite abelian G, with each element of G represented uniquely as an r-element subset sum. Put N=binom(m,r), and let p^v be its p-primary order. Project G onto its p-primary component H, decompose H as a product of cyclic p-power groups with orders q_i=p^{a_i}, and let g_i generate those factors. The image of the indexed r-sum list is uniform: each residue of H appears N/p^v times, a p-unit. Repetitions in the projected list are allowed, and indices remain separate. Then
[
 J_p=min\{j:0\le j\le r, p\nmid\binom{m-j}{r-j}\}
 \le D:=\sum_i(q_i-1)<\prod_i q_i=p^v.
]
If all factors are nontrivial and J_p=p^v-1 then there is at most one factor, so H is cyclic.

## Proof without a group-algebra library

Work with integer-valued functions on H. Translation S_g is f(x)↦f(g+x) and difference Δ_g=S_g-I. In the commutative translation algebra the shifts and differences commute. For q=p^a and qg=0, expand S_g^q=(I+Δ_g)^q; the endpoints cancel and each interior binomial coefficient is divisible by p, so Δ_g^q is identically zero modulo p. This binomial divisibility is itself proved from Pascal, the identity k binom(n,k)=n binom(n-1,k-1), primality and cancellation by induction on a.

Any D+1 mixed differences in the coordinate generators vanish modulo p: among the generator choices at least one exponent exceeds its budget q_i-1. The proof implements this by strong induction on total budget, decrementing the chosen coordinate budget and commuting differences. The identity Δ_(a+b)=S_a Δ_b+Δ_a extends the assertion to differences in arbitrary generated elements, without a group-ring representation or division.

For an indexed list (a_1,…,a_m), expand each selected translation S_a=I+Δ_a. The r-layer evaluation on a test function f equals the sum over all indexed j-sublists U of the products of differences Δ_U f(0) weighted by binom(m-j,r-j) (zero for j>r). This is derived recursively by Pascal, and does not infer a set of distinct projected labels. If J_p>D, terms with j≤D have p-divisible coefficient, and terms with j>D have p-divisible difference product. Hence every residue's projected count is divisible by p, contradicting the p-unit uniform count.

Finally, 1+sum(q_i-1)≤prod q_i, by multiplication and induction; strictness when at least two factors exceed one follows from the positive cross term. This gives the cyclic equality assertion.

## Exact formalization

File: [Augmentation43.lean](../sims/Augmentation43.lean), Git blob cb28e78a397a457b25489bb634b9a2513c93c319 (31,467 bytes). Checked locally with Lean 4.36.0-rc2; all 14 printed axiom reports contain only standard axioms (propext, Classical.choice, Quot.sound, or subsets).

- `budget_annih`, `shift_binomial`, `cyclic_nil`, `coordinate_annih`: mixed differences with arbitrary commutative-monoid coordinate generators.
- `eval_expansion`, `augmentation_count`: actual indexed Pascal sublist expansion and p-divisibility.
- `budget_product`, `budget_equality_cyclic`: strict arithmetic bound and equality classification.
- `sums_map`, `perfect_augmentation`, `first_unit_bound`: transport actual perfect enumeration via a homomorphism, with literal projected fibre count.
- `choose_prime_power`: complete prime-power row divisibility from the literal binomial recurrence.
- `primary_first_unit_bound`: final theorem, taking the genuine perfect-list permutation, prime p, primary generators and orders, homomorphism, p-unit carrier-fibre count, and first-unit coefficient premise.
- `sums_length`: number of indexed r-sums equals the literal binomial.

Finite abelian primary decomposition and its uniform carrier fibre size are ordinary group-theoretic inputs, not reconstructed in Lean here. Likewise identification of J via Lucas/Kummer and the central finite sieve are separate components. The theorem is not a full formalization of Q12, and no whole-original verdict or portfolio count follows from this checkpoint alone.
