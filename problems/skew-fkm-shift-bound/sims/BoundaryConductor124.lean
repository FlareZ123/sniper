import Std
namespace BoundaryConductor124

theorem merge_one (A a b : Rat) (hA : 0 ≤ A) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    (A-1)*(A-a*b) ≤ (A-a)*(A-b) := by
  have h1 : 0 ≤ a-1 := by grind
  have h2 : 0 ≤ b-1 := by grind
  have h : 0 ≤ A*(a-1)*(b-1) := Rat.mul_nonneg (Rat.mul_nonneg hA h1) h2
  grind

theorem merge_H (A H a b : Rat) (hA : 0 ≤ A) (ha : a ≤ H) (hb : b ≤ H) :
    (A-H)*(A*H-a*b) ≤ H*(A-a)*(A-b) := by
  have h1 : 0 ≤ H-a := by grind
  have h2 : 0 ≤ H-b := by grind
  have h : 0 ≤ A*(H-a)*(H-b) := Rat.mul_nonneg (Rat.mul_nonneg hA h1) h2
  grind

theorem imbalance_factor (A b : Rat) (hA : 13 ≤ A) (hb : 1 ≤ b)
    (hhalf : 2*b ≤ A) : (A-1)*(A-1) ≤ b*(A-b)*(A-b) := by
  have ha0 : 0 ≤ A := by grind
  have hdiff : 0 ≤ A-2*b := by grind
  have hsum : 0 ≤ 3*A-2*b := by grind
  have hs : 0 ≤ (A-2*b)*(3*A-2*b) := Rat.mul_nonneg hdiff hsum
  have hpos : 0 ≤ A*(A-8) := Rat.mul_nonneg ha0 (by grind)
  have hquad : 0 ≤ (A-b)*(A-b)+b-2*A+1 := by grind
  have hprod : 0 ≤ (b-1)*((A-b)*(A-b)+b-2*A+1) :=
    Rat.mul_nonneg (by grind) hquad
  grind

theorem even_comp (H P : Rat) (hP : P ≤ 2*H-1) :
    (2*H-1)*(2*H-1) < 2*(2*H*H-P) := by
  grind

theorem odd_comp (H : Rat) (hH : 3 ≤ H) :
    2*H*H*H < (H+1)*(2*H*H-H-1) := by
  have h : 0 ≤ H*(H-3) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem pair_loss (S M T Z : Rat) (hSM : S = M+T) (hM : 0 ≤ M)
    (hT : 0 ≤ T) (hZ : Z ≤ M*S) : T*T ≤ S*S-Z := by
  have h : 0 ≤ M*T := Rat.mul_nonneg hM hT
  rw [hSM] at hZ ⊢
  grind

def cores (A : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | k+1 => (List.range (A-3)).flatMap (fun i => (cores A k).map (fun w => (i+2)::w))
def prod (w : List Nat) : Nat := w.foldr (· * ·) 1
def coreOK (A k : Nat) (w : List Nat) : Bool :=
  (List.range k).all fun j =>
    let p := prod w
    let q := prod (w.map (fun a => A-a))
    !(p < (A-1)^(j+1) && q < (A-1)^(k-j) &&
      p % A == (if j % 2 == 0 then 1 else A-1))
def smallCapOK (A : Nat) : Bool :=
  (List.range 5).all fun k => (cores A k).all (coreOK A k)
theorem small_count_check :
    (List.range 9).all (fun i =>
      let A := i+4
      2*(A-2) > A-1 &&
      (2*(A-2))^5 ≥ (A-1)^6) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem small_core_check : (List.range 10).all (fun i => smallCapOK (i+3)) = true := by
  decide
#print axioms merge_one
#print axioms merge_H
#print axioms imbalance_factor
#print axioms even_comp
#print axioms odd_comp
#print axioms pair_loss
#print axioms small_count_check
#print axioms small_core_check
end BoundaryConductor124
