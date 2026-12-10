import Std

/-! Core arithmetic certificates for the rank-decidability and digit-encoding
proofs. These are isolated lemmas, not a formalization of the geometric theorems. -/
namespace RankArithmetic95

-- A squarefree positive side permits a canonical fractional parameter.
theorem squarefree_round (z q c p : Int) (hq : 0 < q)
    (hp0 : 0 ≤ p) (hpq : p < q) (hc : c ≤ 1)
    (hu : 0 ≤ z*q+c*p) : 0 ≤ z := by
  by_cases hn : 0 ≤ z
  · exact hn
  · have hz : z ≤ -1 := by omega
    have h1 := Int.mul_le_mul_of_nonneg_right hz (Int.le_of_lt hq)
    have h2 := Int.mul_le_mul_of_nonneg_right hc hp0
    simp at h1 h2
    omega

def scaledSum (xs : List (Int × Int)) : Int :=
  match xs with
  | [] => 0
  | (c,p) :: ys => c*p + scaledSum ys

theorem scaledSum_nonpos (xs : List (Int × Int))
    (h : ∀ a ∈ xs, a.1 ≤ 0 ∧ 0 ≤ a.2) : scaledSum xs ≤ 0 := by
  induction xs with
  | nil => simp [scaledSum]
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ b ∈ xs, b.1 ≤ 0 ∧ 0 ≤ b.2 := by
      intro b hb
      exact h b (by simp [hb])
    have ht' := ih ht
    have hp := Int.mul_nonpos_of_nonpos_of_nonneg ha.1 ha.2
    rcases a with ⟨c,p⟩
    simp [scaledSum] at hp ⊢
    omega

-- Multi-line reduction, after common-denominator scaling. All contributions
-- except the possible single positive-support relation are nonpositive.
theorem disjoint_support_round (z q c p : Int) (xs : List (Int × Int))
    (hq : 0 < q) (hp0 : 0 ≤ p) (hpq : p < q) (hc : c ≤ 1)
    (h : ∀ a ∈ xs, a.1 ≤ 0 ∧ 0 ≤ a.2)
    (hu : 0 ≤ z*q+c*p+scaledSum xs) : 0 ≤ z := by
  have ht := scaledSum_nonpos xs h
  apply squarefree_round z q c p hq hp0 hpq hc
  omega

-- Bounded integer difference digits cannot cancel in a larger base.
def evalDigits (m : Int) (ds : List Int) : Int :=
  match ds with
  | [] => 0
  | d :: rest => d + m * evalDigits m rest

theorem digit_zero (m d t : Int) (hm : 0 < m)
    (hlo : -m < d) (hhi : d < m) (h : d+m*t=0) : d=0 ∧ t=0 := by
  have hmul : m*t = -d := by omega
  have ht : t=0 := by
    rcases Int.lt_trichotomy t 0 with hneg | heq | hpos
    · have hle : t ≤ -1 := by omega
      have hh := Int.mul_le_mul_of_nonneg_left hle (Int.le_of_lt hm)
      simp at hh
      omega
    · exact heq
    · have hle : 1 ≤ t := by omega
      have hh := Int.mul_le_mul_of_nonneg_left hle (Int.le_of_lt hm)
      simp at hh
      omega
  subst t
  simp at h
  exact ⟨h, rfl⟩

theorem digit_injective_zero (m : Int) (ds : List Int) (hm : 0 < m)
    (hb : ∀ d ∈ ds, -m < d ∧ d < m)
    (hz : evalDigits m ds=0) : ∀ d ∈ ds, d=0 := by
  induction ds with
  | nil => simp
  | cons d ds ih =>
    have hd := hb d (by simp)
    have ht : ∀ d' ∈ ds, -m < d' ∧ d' < m := by
      intro d' hd'
      exact hb d' (by simp [hd'])
    have h := digit_zero m d (evalDigits m ds) hm hd.1 hd.2 (by simpa [evalDigits] using hz)
    intro x hx
    rcases List.mem_cons.mp hx with he | hr
    · exact he.trans h.1
    · exact ih ht h.2 x hr

-- The chosen vertex of lower facet i is the prefix of ones through i;
-- the chosen vertex of upper facet i is its complement. The slack is
-- positive precisely when its bit matches the facet sign.
def chosenBit (i j : Nat) (s : Bool) : Bool :=
  if s then decide (j ≤ i) else !decide (j ≤ i)

def selectedSlack (rowIndex vertexIndex : Nat) (rowSign vertexSign : Bool) : Bool :=
  chosenBit vertexIndex rowIndex vertexSign == rowSign

theorem cube_diagonal (i : Nat) (s : Bool) : selectedSlack i i s s = true := by
  cases s <;> simp [selectedSlack, chosenBit]

theorem cube_cross_zero (i j : Nat) (s t : Bool)
    (hneq : i ≠ j ∨ s ≠ t) :
    selectedSlack i j s t = false ∨ selectedSlack j i t s = false := by
  cases s <;> cases t <;> simp [selectedSlack, chosenBit] at * <;> omega

#print axioms squarefree_round
#print axioms disjoint_support_round
#print axioms digit_injective_zero
#print axioms cube_diagonal
#print axioms cube_cross_zero
end RankArithmetic95
