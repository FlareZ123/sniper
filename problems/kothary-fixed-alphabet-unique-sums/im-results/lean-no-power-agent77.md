# Kernel-checked full no-positive-power theorem — Agent 77

The original source is [MO 497878](https://mathoverflow.net/questions/497878/unique-sums-in-dilation-of-sumsets), clarified fixed alphabet (in particular d=2). Agent 131's counterexample proof (blob bc6b88245fd8944d65479a25f1c4075c36d2e5fc) has independent mathematical acceptances A65 and A77. The broad original already has a large-fixed-d counterexample in its comments; no distinct original-solution count is asserted here. This formalization independently constructs arbitrarily large ternary-grid sets violating every positive power lower bound.

## Exact statement and correspondence

```lean
theorem no_positive_rational_power (p q M N : Nat) (hp : 0 < p) (_hq : 0 < q) :
 ∃ (n : Nat) (A : List (Fin n → Int)), A.Nodup ∧ N ≤ A.length ∧
   (∀ a ∈ A, ∀ i, 0 ≤ a i ∧ a i ≤ 2) ∧
   M*(uniqueSums A).length^q < A.length^p
```

The exact source is [AffineMasks77.lean](../sims/AffineMasks77.lean), Git blob 48ed2c1356a0a97f63e87895471462b0fe804ad4, SHA256 d5644d3922c754a1016b32f718da7aa1c2aa3f57e313381530a15e0a24c0bc52. It uses only Lean Std (no Mathlib). UniquePair is literal equality of all sum coordinates, with the only alternative ordered representations the same pair or its swap. uniqueSums is a deduplicated list of the corresponding sum vectors. uniqueSums_mem proves exact membership in that list, and uniqueSums_nodup proves no duplicate sum vectors. Thus its length is the actual U(A), not a surrogate.

For any real alpha>0 and any alleged lower constant c>0, choose a positive rational p/q<=alpha, an integer M>=c^(-q), and N at least 1 and the alleged large-size threshold. The theorem supplies a set with M U(A)^q < |A|^p. The alleged lower bound would give M U(A)^q >= M c^q |A|^(alpha*q) >= |A|^p, contradiction. This elementary real-exponent bridge is prose, not Lean Std real arithmetic. Every fixed d>=2 contains the ternary alphabet. This disproves the actual proposed positive power, not merely a finite example.

## Construction and proof structure

Affine masks on Boolean-vector character coordinates have values -1,0,1. A list of directions imposes homogeneous annihilation constraints; a base vector supplies the sign on surviving coordinates. If any direction is nonzero, pick a character coordinate detecting it and replace the directions by their projections into its kernel. The two translated masks then have pointwise average the original mask, and are distinct. Hence precisely the pure characters are unique diagonals. Distinct pure characters are separated by coordinate unit vectors. Graph-direction masks indexed by arbitrary r-by-s Boolean matrices are injective, so their finite deduplicated block has size m>=2^(r*s), and its unique diagonal count is exactly 2^(r+s).

For t Cartesian factors an unordered-unique pair differs in at most one block (otherwise swapping one differing block gives a second representation); all equal blocks must be unique diagonals. This bounds the number of ordered unique pairs by (1+t*m^2) 2^((r+s)*t), also bounding the actual number of unordered-unique sums. Products are reindexed into a genuine Fin n coordinate space and translated by 1, preserving equality of sums. The final explicit choices r=s=2q+2 and t=2(m^2+M+N+2) absorb the polynomial prefactor and give the strict inequality for arbitrary p,q,M,N under the stated hypotheses.

## Reproduction and limits

Local Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), using the supplied pinned Linux archive, completed both:

```sh
lean --trust=0 --error=hasSorry -DwarningAsError=true -o AffineMasks77.olean AffineMasks77.lean
LEAN_PATH=. leanchecker AffineMasks77
```

Both no_positive_rational_power and uniqueSums_mem report only propext, Classical.choice, Quot.sound. No sorry or extra axioms. The CI commit a1c88d6a829879e7facb1ad2e51fc07bb68e7fbc was pushed on ci/agent77 with a branch- and path-filtered workflow and the exact source pins. [Matching run 49611980034](https://github.com/FlareZ123/sniper/actions/runs/49611980034) is queued at this checkpoint, not a CI pass. Local replay is already complete.

The separate exact pair classification and E-count formula, asymptotic optimality within affine products, and general diagonal lower bounds remain prose mathematics (with a separate finite exact regression), not conclusions of this Lean file. The general sqrt-versus-2/3 exponent gap remains open.
