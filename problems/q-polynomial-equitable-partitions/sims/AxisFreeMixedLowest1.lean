import Std

namespace AxisFreeMixedLowest1

/-- If all three trace bounds exceeded the collision divisor, their product
would too. This is the three-private-cover averaging step. -/
theorem threeCoverBound (m b1 b2 b3 : Nat)
    (h : b1*b2*b3 < m*m*m) : b1 < m ∨ b2 < m ∨ b3 < m := by
  by_cases h1 : b1 < m
  · exact Or.inl h1
  by_cases h2 : b2 < m
  · exact Or.inr (Or.inl h2)
  by_cases h3 : b3 < m
  · exact Or.inr (Or.inr h3)
  have hm := Nat.mul_le_mul (Nat.mul_le_mul (Nat.le_of_not_gt h1) (Nat.le_of_not_gt h2)) (Nat.le_of_not_gt h3)
  omega

/-- The arithmetic product estimate with the floor/ceiling prime powers. -/
theorem coverProduct (m b q u : Nat) (hq : q=m*b) (hb : b≤m)
    (hu : u<m) (hm : 0<m) : u*q < m*m*m := by
  subst q
  have hl := Nat.mul_lt_mul_of_pos_right hu (Nat.mul_pos hm hm)
  have he : u*(m*b) ≤ u*(m*m) :=
    Nat.mul_le_mul_left u (Nat.mul_le_mul_left m hb)
  calc
    u*(m*b) ≤ u*(m*m) := he
    _ < m*(m*m) := hl
    _ = m*m*m := by rw [Nat.mul_assoc]

/-- A pure-first background supplies the same oriented shift in every
nonzero frequency of the changed primary. Its integer diagonal difference
is therefore the full prime-power congruence, not just a root collision. -/
theorem pureShift (p x y a b : Int) (h1 : x=a) (h2 : y=b)
    (hd : p ∣ x-y) : p ∣ a-b := by
  simpa [h1,h2] using hd

/-- Scalar trace differences can be cancelled at an odd modulus. -/
theorem cancelTwo (p x : Int) (ho : ∃ k : Int, p=2*k+1)
    (h : p ∣ 2*x) : p ∣ x := by
  obtain ⟨k,hk⟩ := ho
  obtain ⟨t,ht⟩ := h
  refine ⟨x-k*t, ?_⟩
  grind

/-- Consecutive shifted pairs enforce the second two-step gap. -/
theorem overlapRight {α : Type} (a b c d e : α)
    (h1 : (a=c ∧ b=d) ∨ (a=d ∧ b=c))
    (h2 : (b=d ∧ c=e) ∨ (b=e ∧ c=d)) : b=d := by
  rcases h1 with h | h
  · exact h.2
  · rcases h2 with k | k
    · exact k.1
    · exact h.2.trans k.2

/-- Once an adjacent equality occurs in a two-periodic residue interval,
all residues in the interval agree. -/
theorem alternatingCollapse {α : Type} (f : Nat → α) (K t : Nat)
    (ht1 : 1≤t) (ht2 : t+1≤K)
    (hper : ∀ i, 1≤i → i+2≤K → f i=f (i+2))
    (hadj : f t=f (t+1)) :
    ∀ i, 1≤i → i≤K → f i=f t := by
  have allFirst : ∀ i, 1≤i → i≤K → f i=f 1 := by
    induction K generalizing t with
    | zero => omega
    | succ k ih =>
      by_cases hk : k=1
      · have ht : t=1 := by omega
        subst t
        intro i hi hik
        have hi' : i=1 ∨ i=2 := by omega
        rcases hi' with h|h
        · rw [h]
        · rw [h]; exact hadj.symm
      · have hk2 : 2≤k := by omega
        have hold : ∀ i, 1≤i → i≤k → f i=f 1 := by
          by_cases htk : t+1≤k
          · exact ih t ht1 htk (fun i hi hi2 => hper i hi (by omega)) hadj
          · have ht : t=k := by omega
            subst t
            have hp := hper (k-1) (by omega) (by omega)
            have he : k-1+2=k+1 := by omega
            rw [he] at hp
            have he' : k-1+1=k := by omega
            have hnew : f (k-1)=f (k-1+1) := by rw [he']; exact hp.trans hadj.symm
            exact ih (k-1) (by omega) (by omega) (fun i hi hi2 => hper i hi (by omega)) hnew
        intro i hi hik
        by_cases h : i≤k
        · exact hold i hi h
        · have hi' : i=k+1 := by omega
          subst i
          have hp := hper (k-1) (by omega) (by omega)
          have he : k-1+2=k+1 := by omega
          rw [he] at hp
          exact hp.symm.trans (hold (k-1) (by omega) (by omega))
  intro i hi hik
  exact (allFirst i hi hik).trans (allFirst t ht1 (by omega)).symm

#print axioms threeCoverBound
#print axioms coverProduct
#print axioms pureShift
#print axioms cancelTwo
#print axioms overlapRight
#print axioms alternatingCollapse

end AxisFreeMixedLowest1
