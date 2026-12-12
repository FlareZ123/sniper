import Std

namespace ToeplitzBlocks105

-- A path attaining the sum of its upper shift bounds must attain
-- every individual bound. Lists have fixed length by construction.
def sumShifts : List (Int × Int) → Int
  | [] => 0
  | p :: ps => p.1 + sumShifts ps

def sumBounds : List (Int × Int) → Int
  | [] => 0
  | p :: ps => p.2 + sumBounds ps

theorem shift_le (ps : List (Int × Int))
    (h : ∀ p ∈ ps, p.1 ≤ p.2) : sumShifts ps ≤ sumBounds ps := by
  induction ps with
  | nil => simp [sumShifts, sumBounds]
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [sumShifts, sumBounds]
    omega

theorem extreme_unique (ps : List (Int × Int))
    (h : ∀ p ∈ ps, p.1 ≤ p.2)
    (he : sumShifts ps = sumBounds ps) : ∀ p ∈ ps, p.1 = p.2 := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht : ∀ q ∈ ps, q.1 ≤ q.2 := fun q hq => h q (by simp [hq])
    have hsum := shift_le ps ht
    simp only [sumShifts, sumBounds] at he
    have hpe : p.1 = p.2 := by omega
    have hte : sumShifts ps = sumBounds ps := by omega
    intro q hq
    simp only [List.mem_cons] at hq
    rcases hq with rfl | hq
    · exact hpe
    · exact ih ht hte q hq

-- Exact interval compression conditions for arbitrary signed shifts.
theorem left_compression {p q l u r k : Int}
    (hr₁ : p + u ≤ r) (hr₂ : r ≤ q + l)
    (hk₁ : l ≤ r - k) (hk₂ : r - k ≤ u) : p ≤ k ∧ k ≤ q := by
  omega

theorem right_compression {p q l u r k : Int}
    (hk₁ : p - l ≤ k) (hk₂ : k ≤ q - u)
    (hr₁ : l ≤ r - k) (hr₂ : r - k ≤ u) : p ≤ r ∧ r ≤ q := by
  omega

theorem left_pivot {p q l u r : Int}
    (hr₁ : p + u ≤ r) (hr₂ : r ≤ q + l) :
    p + (u-l) ≤ r-l ∧ r-l ≤ q := by omega

theorem right_pivot {p q l u k : Int}
    (hk₁ : p-l ≤ k) (hk₂ : k ≤ q-u) :
    p + (u-l) ≤ k+u ∧ k+u ≤ q := by omega

theorem compression_length {p q l u : Int}
    (_h : l ≤ u) (hwide : u-l < q-p+1) :
    0 < (q+l)-(p+u)+1 ∧
    (q-p+1) - ((q+l)-(p+u)+1) = u-l := by omega

-- The combinatorial pivot argument of Section 3: each chosen input k
-- has nonzero output at k+U, and zero output above. For finitely many
-- distinct inputs, no earlier term contributes at the last pivot.
-- This is expressed in a general coefficient type, without assuming
-- matrix orthonormality or using numerical testing.
theorem last_pivot {α : Type} [Zero α] (v : Int → Int → α)
    (U : Int) (support : ∀ k r, k+U < r → v k r = 0)
    (ks : List Int) (K : Int) (h : ∀ k ∈ ks, k < K) :
    ∀ k ∈ ks, v k (K+U) = 0 := by
  intro k hk
  have hk' := h k hk
  exact support k (K+U) (by omega)

#print axioms shift_le
#print axioms extreme_unique
#print axioms left_compression
#print axioms right_compression
#print axioms left_pivot
#print axioms right_pivot
#print axioms compression_length
#print axioms last_pivot
end ToeplitzBlocks105
