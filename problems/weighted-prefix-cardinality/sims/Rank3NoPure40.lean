import Std

namespace Rank3NoPure40

def G (s : Nat) : Nat := s*s + 4*s + 6

theorem G_step (s : Nat) : G (s+1) ≤ 2*G s := by
  unfold G
  simp only [Nat.add_mul, Nat.mul_add]
  omega

theorem exponential (s : Nat) (hs : 8 ≤ s) : G s < 2^(s-1) := by
  induction s with
  | zero => omega
  | succ s ih =>
    by_cases h : s < 8
    · have he : s = 7 := by omega
      subst s
      decide
    · have h8 : 8 ≤ s := by omega
      have hg := G_step s
      have hpow : 2^((s+1)-1) = 2*2^(s-1) := by
        have hs' : s = (s-1)+1 := by omega
        rw [show s+1-1 = (s-1)+1 by omega, Nat.pow_succ]
        omega
      have hi := ih h8
      rw [hpow]
      omega

theorem recent_two_identity (h0 h1 h2 : Int) :
    h0 - h1 - 2*h2 = (h0 - 2*h1 + h2) + (h1 - 3*h2) := by omega

theorem first_bad_compensation (h0 h1 h2 v2 v3 v3prev : Int)
    (hv2 : 0 ≤ v2) (hv3 : 0 ≤ v3) (hv3p : 0 ≤ v3prev)
    (bad : h0 < 0 ∨ h0-h1+v3 < 0 ∨ h0-2*h1+h2+v2+v3+v3prev < 0)
    (h1n : 0 ≤ h1) (_h2n : 0 ≤ h2) (M : Int) (hM : 0 ≤ M)
    (hd : h1-3*h2 ≤ M) : h0-h1-2*h2 ≤ M-1 := by
  rcases bad with h | h | h <;> omega

-- A scaled fractional-knapsack dual constraint for a single coordinate.
theorem dual_one (c w l d x u : Nat) (_hd : 0 < d) (hx : x ≤ u) :
    d*c*x ≤ l*w*x + (d*c-l*w)*u := by
  by_cases h : l*w ≤ d*c
  · have he : d*c = l*w + (d*c-l*w) := by omega
    calc
      d*c*x = (l*w + (d*c-l*w))*x := by rw [← he]
      _ = l*w*x + (d*c-l*w)*x := Nat.add_mul ..
      _ ≤ l*w*x + (d*c-l*w)*u := Nat.add_le_add_left (Nat.mul_le_mul_left _ hx) _
  · have h' : d*c ≤ l*w := by omega
    exact Nat.le_trans (Nat.mul_le_mul_right x h') (Nat.le_add_right ..)

structure Item where
  cost : Nat
  weight : Nat
  count : Nat
  cap : Nat

def weighted (xs : List Item) := (xs.map (fun x => x.weight*x.count)).sum

def objective (xs : List Item) := (xs.map (fun x => x.cost*x.count)).sum

def correction (l d : Nat) (xs : List Item) :=
  (xs.map (fun x => (d*x.cost-l*x.weight)*x.cap)).sum

theorem dual_sum (xs : List Item) (l d : Nat) (hd : 0 < d)
    (hc : ∀ x ∈ xs, x.count ≤ x.cap) :
    d*objective xs ≤ l*weighted xs + correction l d xs := by
  induction xs with
  | nil => simp [objective, weighted, correction]
  | cons x xs ih =>
    have hx := hc x (by simp)
    have hr := ih (fun y hy => hc y (by simp [hy]))
    have h := dual_one x.cost x.weight l d x.count x.cap hd hx
    simp only [objective, weighted, correction, List.map_cons, List.sum_cons, Nat.mul_add] at *
    simp only [← Nat.mul_assoc] at *
    omega

theorem dual_certificate (xs : List Item) (l d budget bound : Nat) (hd : 0 < d)
    (hc : ∀ x ∈ xs, x.count ≤ x.cap) (hk : weighted xs ≤ budget)
    (hcert : l*budget + correction l d xs < d*(bound+1)) : objective xs ≤ bound := by
  have h := dual_sum xs l d hd hc
  have h' := Nat.mul_le_mul_left l hk
  have hf : d*objective xs < d*(bound+1) := by omega
  by_cases hn : objective xs ≤ bound
  · exact hn
  · have ht : bound+1 ≤ objective xs := by omega
    have ht' := Nat.mul_le_mul_left d ht
    omega

#print axioms G_step
#print axioms exponential
#print axioms recent_two_identity
#print axioms first_bad_compensation
#print axioms dual_one
#print axioms dual_sum
#print axioms dual_certificate

end Rank3NoPure40
