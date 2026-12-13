import Std

/-
Exact arithmetic for the overlapping two-corner branch in the k=4
Awan sumset-popularity problem.

The polynomial tetra6 is six times B(n) = binomial(n+3,3).
For b>c, the difference tetra6(b)-tetra6(c) factors as
(b-c)*diffQuad(b-c,c).  The second factor is strictly increasing in c,
so for each fixed gap d=b-c there is at most one pair (b,c) giving
a prescribed tetrahedral difference.  Thus solution pairs inject into
positive divisors of the prescribed difference.
-/

def tetra6 (n : Nat) : Nat := (n + 1) * (n + 2) * (n + 3)

def diffQuad (d c : Nat) : Nat :=
  3 * c * c + 3 * c * d + d * d + 12 * c + 6 * d + 11

theorem tetra6_diff_factor (b c : Nat) (h : c ≤ b) :
    tetra6 b = tetra6 c + (b - c) * diffQuad (b - c) c := by
  have hb : b = c + (b - c) := by omega
  rw [hb]
  simp [tetra6, diffQuad]
  ring

theorem diffQuad_strict_mono (d c₁ c₂ : Nat) (hd : 0 < d) (hc : c₁ < c₂) :
    diffQuad d c₁ < diffQuad d c₂ := by
  have he : 0 < c₂ - c₁ := by omega
  have hc₂ : c₂ = c₁ + (c₂ - c₁) := by omega
  rw [hc₂]
  simp [diffQuad]
  nlinarith

theorem diffQuad_injective (d c₁ c₂ : Nat) (hd : 0 < d)
    (h : diffQuad d c₁ = diffQuad d c₂) : c₁ = c₂ := by
  rcases lt_trichotomy c₁ c₂ with hlt | heq | hgt
  · have hm := diffQuad_strict_mono d c₁ c₂ hd hlt
    omega
  · exact heq
  · have hm := diffQuad_strict_mono d c₂ c₁ hd hgt
    omega

theorem tetra6_pair_same_gap_unique
    (b₁ c₁ b₂ c₂ : Nat) (N : Nat)
    (h₁ : c₁ < b₁) (h₂ : c₂ < b₂)
    (h₁N : tetra6 b₁ = tetra6 c₁ + N)
    (h₂N : tetra6 b₂ = tetra6 c₂ + N)
    (hgap : b₁ - c₁ = b₂ - c₂) :
    c₁ = c₂ ∧ b₁ = b₂ := by
  let d := b₁ - c₁
  have hd : 0 < d := by dsimp [d]; omega
  have hf₁ := tetra6_diff_factor b₁ c₁ (Nat.le_of_lt h₁)
  have hf₂ := tetra6_diff_factor b₂ c₂ (Nat.le_of_lt h₂)
  have hq : diffQuad d c₁ = diffQuad d c₂ := by
    have hp : d * diffQuad d c₁ = d * diffQuad d c₂ := by
      dsimp [d] at hf₁ hf₂
      rw [hgap] at hf₂
      omega
    have hpos₁ : 0 ≤ diffQuad d c₁ := by positivity
    have hpos₂ : 0 ≤ diffQuad d c₂ := by positivity
    nlinarith
  have hc : c₁ = c₂ := diffQuad_injective d c₁ c₂ hd hq
  constructor
  · exact hc
  · omega

def diffDivisors (N : Nat) : Finset Nat :=
  (Finset.range (N + 1)).filter (fun d => 0 < d ∧ d ∣ N)

def tetraDiffPairs (N h : Nat) : Finset (Nat × Nat) :=
  ((Finset.range (h + 1)).product (Finset.range (h + 1))).filter
    (fun p => p.2 < p.1 ∧ tetra6 p.1 = tetra6 p.2 + N)

theorem tetraDiffPairs_card_le_divisors (N h : Nat) :
    (tetraDiffPairs N h).card ≤ (diffDivisors N).card := by
  apply Finset.card_le_card_of_injOn (fun p : Nat × Nat => p.1 - p.2)
  · intro p hp
    rcases Finset.mem_filter.mp hp with ⟨hpProd, hpCond⟩
    rcases Finset.mem_product.mp hpProd with ⟨hpB, hpC⟩
    rcases Finset.mem_range.mp hpB with hbRange
    rcases Finset.mem_range.mp hpC with hcRange
    rcases hpCond with ⟨hcb, hEq⟩
    have hf := tetra6_diff_factor p.1 p.2 (Nat.le_of_lt hcb)
    let d := p.1 - p.2
    have hd : 0 < d := by dsimp [d]; omega
    have hN : N = d * diffQuad d p.2 := by
      have hs : tetra6 p.2 + N = tetra6 p.2 + d * diffQuad d p.2 := hEq.symm.trans hf
      omega
    have hQ : 0 < diffQuad d p.2 := by positivity
    have hdle : d ≤ N := by
      rw [hN]
      nlinarith
    refine Finset.mem_filter.mpr ?_
    constructor
    · exact Finset.mem_range.mpr (by omega)
    · exact ⟨hd, ⟨diffQuad d p.2, hN⟩⟩
  · intro p hp q hq hsame
    rcases Finset.mem_filter.mp hp with ⟨_, hpCond⟩
    rcases Finset.mem_filter.mp hq with ⟨_, hqCond⟩
    rcases hpCond with ⟨hpLt, hpEq⟩
    rcases hqCond with ⟨hqLt, hqEq⟩
    have hpair := tetra6_pair_same_gap_unique p.1 p.2 q.1 q.2 N hpLt hqLt hpEq hqEq hsame
    rcases hpair with ⟨hc, hb⟩
    cases p with
    | mk pb pc =>
      cases q with
      | mk qb qc =>
        simp_all
