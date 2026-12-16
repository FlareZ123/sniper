import Std

/-! Finite Paley K11 map and arithmetic supporting the star bounds.
All definitions below are literal on the eleven vertices, with no external solver. -/
namespace ExclusiveStars8
set_option maxHeartbeats 0
set_option maxRecDepth 10000

abbrev V := Fin 11

def arc (a b : V) : Bool := [1,3,4,5,9].contains ((b.val+11-a.val)%11)
def between (a b : V) : List V :=
  (List.finRange 11).filter (fun w => arc a w && arc w b)
def image (a b : V) : List V := if arc a b then between a b else between b a

theorem arc_tournament : ∀ a b : V, a ≠ b → arc a b != arc b a := by decide

theorem image_symmetric : ∀ a b : V, image a b = image b a := by decide

theorem literal_disjoint_pair : ∀ a b : V, a ≠ b →
    (image a b).length = 2 ∧ (image a b).Nodup ∧
    a ∉ image a b ∧ b ∉ image a b := by decide

theorem same_side_hit : ∀ v a b : V, v ≠ a → v ≠ b → a ≠ b →
    arc v a = arc v b → b ∈ image v a ∨ a ∈ image v b := by decide

-- Direct check of every star center and ordered triple of distinct leaves.
theorem no_exclusive_three_star : ∀ v a b c : V,
    v ≠ a → v ≠ b → v ≠ c → a ≠ b → a ≠ c → b ≠ c →
    b ∈ image v a ∨ c ∈ image v a ∨ a ∈ image v b ∨
    c ∈ image v b ∨ a ∈ image v c ∨ b ∈ image v c := by
  intro v a b c hva hvb hvc hab hac hbc
  by_cases h : arc v a = arc v b
  · rcases same_side_hit v a b hva hvb hab h with h | h
    · exact Or.inl h
    · exact Or.inr (Or.inr (Or.inl h))
  · by_cases h' : arc v a = arc v c
    · rcases same_side_hit v a c hva hvc hac h' with h | h
      · exact Or.inr (Or.inl h)
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl h))))
    · have h'' : arc v b = arc v c := by
        cases h1 : arc v a <;> cases h2 : arc v b <;> cases h3 : arc v c <;> simp_all
      rcases same_side_hit v b c hvb hvc hbc h'' with h | h
      · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
      · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr h))))

-- Pure parity lemma used for alternating cross-link cycles.
theorem alternate_even (labels : Nat → Nat) (k : Nat)
    (hstep : ∀ i, i+2 <= k → labels (i+2) = labels i)
    (hneq : labels 0 ≠ labels 1) (hclose : labels k = labels 0) :
    k%2=0 := by
  have h : ∀ i, i <= k → labels i = labels (i%2) := by
    intro i
    refine Nat.strongRecOn (motive := fun j => j <= k → labels j = labels (j%2)) i ?_
    intro j ih hj
    by_cases hs : j < 2
    · have : j%2=j := Nat.mod_eq_of_lt hs
      rw [this]
    · have heq : j-2+2=j := by omega
      have hs2 := hstep (j-2) (by omega)
      rw [heq] at hs2
      have hrec := ih (j-2) (by omega) (by omega)
      have hmod : (j-2)%2=j%2 := by omega
      rw [hs2,hrec,hmod]
  have he := h k (Nat.le_refl k)
  rw [hclose] at he
  rcases Nat.mod_two_eq_zero_or_one k with h0 | h1
  · exact h0
  · rw [h1] at he
    exact False.elim (hneq he)

-- The integer charging inequality for unsaturated vertices. Here D=5t,
-- k=D-d is the degree deficit and M the number of missed image endpoints.
-- For k>=2, the Turan lower bound gives 2*M<=5*k. For k=1 it gives M<=2.
theorem charge_per_deficit (D d k M : Nat) (hD : 5 <= D)
    (hk : 0 < k) (hd : d+k=D) (hM : 2*M <= 5*k)
    (hnear : k=1 → M<=2) :
    4*(1+d)+M <= (4*D+2)*k := by
  by_cases h : k=1
  · have := hnear h
    subst k
    simp at *
    omega
  · have hk2 : 2<=k := by omega
    have hp : (4*D+2)*2 <= (4*D+2)*k := Nat.mul_le_mul_left _ hk2
    omega

-- No integer square is 125; used after the skew-conference determinant step.
theorem no_square_125 (z : Nat) : z*z ≠ 125 := by
  intro h
  by_cases hz : z < 12
  · let a : Fin 12 := ⟨z,hz⟩
    have hn : ∀ a : Fin 12, a.val*a.val ≠ 125 := by decide
    exact hn a h
  · have h1 : 12*12 <= z*z := Nat.mul_le_mul (by omega) (by omega)
    omega

#print axioms arc_tournament
#print axioms literal_disjoint_pair
#print axioms same_side_hit
#print axioms no_exclusive_three_star
#print axioms alternate_even
#print axioms charge_per_deficit
#print axioms no_square_125
end ExclusiveStars8
