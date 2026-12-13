import Std

/- Arithmetic interfaces for rank truncation, residue-preserving cuts and
   integer period factors. The tree/orbit and analytic bridges are in prose. -/
namespace BearingPeriod124

def budget (b : Nat) : Nat -> Nat
  | 0 => 0
  | i + 1 => b * budget b i + b

def Good (b : Nat) : List Nat -> Prop
  | [] => True
  | k :: ks => Good b ks /\ k <= (b - 1) * ks.sum + b

theorem one_step (b s k : Nat) (hb : 1 <= b)
    (hk : k <= (b - 1) * s + b) : k + s <= b * s + b := by
  have he : (b - 1 + 1) * s = b * s := by
    congr 1
    omega
  rw [Nat.add_mul, Nat.one_mul] at he
  omega

theorem good_sum_le (b : Nat) (hb : 1 <= b) (xs : List Nat)
    (hg : Good b xs) : xs.sum <= budget b xs.length := by
  induction xs with
  | nil => simp [budget]
  | cons k ks ih =>
    have ht : Good b ks := hg.1
    have hk : k <= (b - 1) * ks.sum + b := hg.2
    have hs := ih ht
    have h1 := one_step b ks.sum k hb hk
    have h2 := Nat.mul_le_mul_left b hs
    simp only [List.sum_cons, List.length_cons, budget]
    omega

theorem budget_step (b i : Nat) (hb : 1 <= b) :
    budget b i <= budget b (i + 1) := by
  have h := Nat.mul_le_mul_right (budget b i) hb
  rw [Nat.one_mul] at h
  simp only [budget]
  omega

theorem budget_mono (b i j : Nat) (hb : 1 <= b) (h : i <= j) :
    budget b i <= budget b j := by
  induction h with
  | refl => exact Nat.le_refl _
  | step h ih => exact Nat.le_trans ih (budget_step b _ hb)

theorem many_color_obstruction (b s : Nat) (hb : 1 <= b)
    (xs : List Nat) (hlen : xs.length <= s)
    (hlarge : budget b s < xs.sum) : Not (Good b xs) := by
  intro hg
  exact Nat.not_lt_of_ge (Nat.le_trans (good_sum_le b hb xs hg)
    (budget_mono b xs.length s hb hlen)) hlarge

-- Equal residue gives a cut cost divisible by the period.
theorem residue_cut (a c P : Nat) (hc : c <= a) (hm : a % P = c % P) :
    P ∣ a - c := by
  have ha := Nat.mod_add_div a P
  have hcc := Nat.mod_add_div c P
  have hd := Nat.div_le_div_right (c := P) hc
  refine ⟨a / P - c / P, ?_⟩
  rw [Nat.mul_sub]
  omega

-- Replacing one child by K alternatives after at most p-1 collisions.
theorem rank_budget (K b p bad n : Nat) (hp : p <= b) (hb : 1 <= b)
    (hbad : bad <= p-1) (hn : K+b-1 <= n) : K <= n-bad := by
  omega

-- A period that is a multiple of the cycle cost has an integral factor.
theorem period_power (W C t : Nat) : W ^ (C*t) = (W^C)^t :=
  Nat.pow_mul W C t

#print axioms many_color_obstruction
#print axioms residue_cut
#print axioms rank_budget
#print axioms period_power
end BearingPeriod124
