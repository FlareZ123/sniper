# Three-row witness exclusion: one repeated prime, five or six primaries

Agent96, 2026-12-10, #4375. Author-level computational partial theorem. Independent replay, mathematical review and scoped external priority pending; no new original-problem count.

## Theorem

Let n=p^a q1 ... qk for distinct odd primes, **k=4 or 5 and arbitrary a>=1**. A connected regular bicirculant with two cyclic layers of size n, a full Q-ordering, rational first nonprincipal adjacency eigenvalue, common first-frequency sheet support, and first support on every thin q axis satisfies Liu's conclusion (Schur closure or equitable singleton-intersection grid). No connectedness assumption on the first-support hypergraph is required, by the [disconnected extension](disconnected-repeated-missing-axis-agent96.md).

This supersedes the exponent-two/three closure in [the full-rank model](repeated-five-primary-grade-agent96.md) and its large retained-rank search for this lane. It uses no numerical-prime bound, no rank-exponent enumeration, and no global shortest-word witness constraints.

## Analytic reduction

Use the prior squarefree five-/six-primary theorems for a=1; the all-odd primitive-present and four-eigenvalue theorems permit assuming primitive absence and d>=4. By [unit-axis transport](prime-power-scalar-transport-agent96.md), the p-unit axis can be assumed absent. All mixed first lines upgrade when p is the only repeated prime, by that manuscript's axis and unit upgrade lemmas. Every nonzero state is then C_i=(i,i) or M_i=(i,i+1), minimum word length l and top grade h. By [repeated missing-axis](repeated-missing-axis-agent96.md) and [late-nonalternation transport](repeated-alternating-transport-agent96.md), and the [disconnected extension](disconnected-repeated-missing-axis-agent96.md), the nonprincipal residues f_i=lambda_i mod p alternate fully between two distinct values; no present prime has a fully alternating distinct sequence. All q axes are M1 (a scalar thin axis would give the grid). The p-unit axis is M2 (if scalar, p-residue parity would force all p-axis states C2, hence a grid). Thus every nonzero p-axis state is M1 or M2. The origin state is (0,sigma), sigma in {1,2}.

A p-unit first orbit exists by terminal separation, with nonempty complementary mask A, since p-axis unit first is absent. Two members of this orbit can add to an arbitrary p-coordinate and arbitrary target values on A: each exact-order odd primary orbit is a two-sum cover of its subgroup. Adding one q-axis letter for each remaining coordinate gives l<=2+k-|A|<=k+1, h<=k+2. Thus d=4,...,k+2.

## Three rows suffice

Choose a nonzero frequency with maximum h=d. Keep all thin masks at p-order 0 and p-order a (unit), and at one intermediate order r with 0<r<a. Choose r to be the maximum-grade witness's order when intermediate; otherwise choose any intermediate order. Relabel these three rows 0,1,2. The original maximum-grade witness is retained. No requirement about the spacing of actual orders is imposed.

For sums of two retained orbit cells, unequal primary orders give exactly the larger order, while equal orders give every order at most that order. The latter follows from the odd-prime two-sum rule. On the thin coordinates, target mask is symmetric difference plus an arbitrary subset of intersection; choices across primaries are independent. In particular every sum relation in the *three-row* ordered rank grid is realized in the original group. Some sums to omitted orders are simply ignored.

Every original grade state satisfies l_z<=l_x+l_y, h_z<=h_x+l_y and h_z<=l_x+h_y for these realized nonzero targets (earliest spaces have a mixed vector, full space times mixed vector is full). No shortest-word constraints are imposed. Additionally, lowering the p-order at fixed nonzero complementary frequency costs at most one first letter. Take a shortest word for the higher-order target. Its maximal input p-order is at least the higher target order. If at least two factors have this maximal order, vary their p-coordinates to attain the lower target, keeping all other coordinates and factors fixed. If a unique factor has maximal order, split it into two from its same orbit, prescribing their sum in every complementary coordinate and the required p-sum; this costs one letter. Thus the lowering inequalities hold even across arbitrary gaps in retained orders.

The other length bounds are direct: one p-unit first mask A reaches any target with l<=2+|B outside A|, or l<=1+|B outside A| at unit order when A is contained in B. At zero order the thin axes give l<=|B|. A scalar first block whose p-order reaches an absent p-axis state is impossible by two-factor cancellation of its complementary coordinates: W2 would be full at that axis. All these conditions survive restriction.

## Residues and digit rigidity

For each prime encode its congruence equivalence relation on grades 0..d by the least grade in each class. Characteristic polynomial reduction modulo the prime preserves the unordered pair of residues under that coordinate change; the equations include the origin. No prime can have a residue partition coarser than every other on the nonprincipal labels: all coordinate changes among nonzero frequencies would preserve its residue pair, making its unit-slab trace residue constant. The prime-unit digit lemma makes that trace actually constant, contradicting maximal first-mask growth. This obstruction is global and needs no witness cells beyond the label partitions.

The ordered-cut conditions at each present prime q are exactly those in the unit-axis transport proof. If f1=f2 there and t>=3 is the first departure, h>=t is invariant under q toggles. If f1!=f2 and t>=3 is the first nonalternation f_t!=f_(t-2), l>=t-1 is invariant. The fully alternating exceptional present case was excluded by late-nonalternation transport.

Only the missing p-unit slab needs trace digit constraints: it is retained in its entirety. Since p is odd and its residue sequence alternates between distinct values A and B, the three types (odd scalar, even scalar, mixed) have distinct trace residues 2A,2B,A+B. Thus a constant type over the slab would contradict the prime-unit trace nonconstancy lemma. For any thin coordinate q, if type is invariant under all q toggles on that slab, the trace residue is independent of q, so partial Fourier digit inversion gives exact trace independence. A q-axis first step bounds both l and h changes by one. Two distinct C/M states within those bounds have different exact traces: scalar/scalar gives two distinct doubles, and all other admissible different pairs share one label and differ in the other. Hence the q toggle preserves the state exactly in this case.

We do **not** impose any thin-slab digit hypotheses, because a witness to nonconstancy or nonindependence on such a slab may live at an omitted p-order. We also omit connectedness in the finite relaxation (the prior analytic separated-residue exclusion handles both connected and disconnected cases), the radial divisibility constraints, exact trace magnitudes, and the requirement that every intermediate grade occur on the retained rows. This prevents unsound restriction from unretained data.

Therefore any graph satisfying the residual hypotheses supplies a solution of the following necessary-condition model for one of the indicated values d.

## Exact computation

[three_row_grade96.py](../sims/three_row_grade96.py), Git blob 704204dae324c3453fc65b9682dd6017a75ce8d9, SHA256 951a512faf80215e22a46a2ee7365beff1595a708c50ea3a7dbd35eb16a16c78. Imports only the SMT helper functions and libz3 interface from [repeated_grade96.py](../sims/repeated_grade96.py) blob b800a212d268e55ab22e011346e9d1c525ad405a. Each generated QF_BV formula uses grade bit width at least four and enough bits for 2d+2, so the grade inequalities do not wrap. Equality-class labels need only d+1 values; p-slab type has three values. Local exact Z3 4.13.3.0 results:

| Thin primes k | d | SMT bytes | result | elapsed seconds |
|---|---|---|---|---|
| 4 | 4 | 571379 | UNSAT | 5.072 |
| 4 | 5 | 614396 | UNSAT | 5.071 |
| 4 | 6 | 661049 | UNSAT | 4.081 |
| 5 | 4 | 2405000 | UNSAT | 68.692 |
| 5 | 5 | 2507421 | UNSAT | (see replay) |
| 5 | 6 | 2617934 | UNSAT | 33.870 |
| 5 | 7 | 2736539 | UNSAT | 26.795 |

Replay from sims: for d in 4 5 6; do python3 three_row_grade96.py 4 "$d" --timeout 120000; done; for d in 4 5 6 7; do python3 three_row_grade96.py 5 "$d" --timeout 420000; done.

All residual cases excluded. This is a finite computational proof conditional on the cited analytic results, not a fully Lean-kernel-checked certificate. The finite relaxation is independent of a and of all numerical prime sizes. A preliminary larger witness-row model with radial constraints also returned UNSAT in all three depths, but is unnecessary and not relied upon. The remaining cases outside the stated theorem include unequal first-sheet supports, multiple missing unit axes, and multiple repeated factors. No full original conjecture or external priority claim.
