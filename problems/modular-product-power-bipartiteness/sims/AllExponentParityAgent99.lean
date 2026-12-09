import Std

/-! Core discrete lemmas from Agent99's all-exponent product-power proof.
    This checks the two-target coloring over F2^n and the scalar length
    inequalities. It is not a formalization of the finite-ring reductions. -/
namespace Agent99

abbrev Vec (n : Nat) := Fin n -> Bool

def vadd {n : Nat} (x y : Vec n) : Vec n := fun i => x i ^^ y i

theorem twoTargetsLinear {n : Nat} (a b : Vec n)
    (ha : exists i, a i = true) (hb : exists j, b j = true) :
    exists c : Vec n -> Bool,
      (forall x y, c (vadd x y) = (c x ^^ c y)) /\ c a = true /\ c b = true := by
  by_cases h : exists i, a i = true /\ b i = true
  · obtain ⟨i, hi, hj⟩ := h
    exact ⟨fun x => x i, fun _ _ => rfl, hi, hj⟩
  · obtain ⟨i, hi⟩ := ha
    obtain ⟨j, hj⟩ := hb
    have hbi : b i = false := by
      apply Bool.eq_false_iff.mpr
      intro hbi
      exact h ⟨i, hi, hbi⟩
    have haj : a j = false := by
      apply Bool.eq_false_iff.mpr
      intro haj
      exact h ⟨j, haj, hj⟩
    refine ⟨fun x => x i ^^ x j, ?_, ?_, ?_⟩
    · intro x y
      cases h1 : x i <;> cases h2 : x j <;> cases h3 : y i <;> cases h4 : y j <;>
        simp [vadd, h1, h2, h3, h4]
    · simp [hi, haj]
    · simp [hbi, hj]

theorem twoTargetsBipartite {n : Nat} (a b : Vec n)
    (ha : exists i, a i = true) (hb : exists j, b j = true) :
    exists c : Vec n -> Bool, forall x y,
      vadd x y = a \/ vadd x y = b -> Not (c x = c y) := by
  obtain ⟨c, hc, hca, hcb⟩ := twoTargetsLinear a b ha hb
  refine ⟨c, ?_⟩
  intro x y hxy heq
  have h : c (vadd x y) = true := by
    rcases hxy with hxy | hxy
    · rw [hxy, hca]
    · rw [hxy, hcb]
  rw [hc, heq, Bool.xor_self] at h
  contradiction

theorem oneToggleCost (e g la lb L : Nat) (he : e >= 2)
    (ha : la >= e+1) (hb : lb >= g+1)
    (hL : L >= 4*e-1+la+lb-1) : L >= 5*e+g := by omega

theorem twoToggleCost (e la lb L : Nat) (he : e >= 2)
    (ha : la >= e+1) (hb : lb >= e+1)
    (hL : L >= 4*e-1+la+lb-1) : L >= 6*e := by omega

theorem equalToggleCost (e g la lb L : Nat) (he : e >= 2)
    (ha : la >= e+1) (hb : lb >= g+1)
    (hL : L >= 4*e-1+la+lb-1) (hU : L <= 5*e+g) :
    la = e+1 /\ lb = g+1 /\ L = 5*e+g := by omega

theorem wideCost (e : Nat) (he : e >= 2) :
    1+2+3*(2*e-3)+2+1 = 6*e-3 := by omega

theorem depthBudget (e D L : Nat) (he : e >= 2) (hd : D >= 2*e)
    (hL : L >= D+2*e) (hU : L <= 6*e-3) : D-2*e+1 <= 2*e-2 := by omega

#print axioms twoTargetsLinear
#print axioms twoTargetsBipartite
#print axioms oneToggleCost
#print axioms twoToggleCost
#print axioms equalToggleCost
#print axioms wideCost
#print axioms depthBudget
end Agent99
