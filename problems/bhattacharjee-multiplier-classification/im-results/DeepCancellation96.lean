import Std
import Lean

namespace DeepCancellation96

theorem cube_step (a u z : Int) :
    (1 + 3*a*(u+3*z))^3 =
      1 + 9*a*u + 27*a*(z + a*(u+3*z)^2 + a^2*(u+3*z)^3) := by
  grind

end DeepCancellation96

namespace DeepCancellation96

theorem principal_power (u : Int) (t : Nat) :
    ∃ z : Int, (1+3*u)^(3^t) = 1+3^(t+1)*u+3^(t+2)*z := by
  induction t with
  | zero => exact ⟨0, by simp [Int.pow_succ]⟩
  | succ t ih =>
    obtain ⟨z,hz⟩ := ih
    refine ⟨z + (3:Int)^t*(u+3*z)^2 + ((3:Int)^t)^2*(u+3*z)^3, ?_⟩
    rw [Nat.pow_succ, Int.pow_mul, hz]
    rw [show t+1+1 = t+2 by omega, show t+1+2 = t+3 by omega]
    have h1 : (3:Int)^(t+1) = 3 * (3:Int)^t := by rw [Int.pow_succ]; grind
    have h2 : (3:Int)^(t+2) = 9 * (3:Int)^t := by
      rw [show t+2 = (t+1)+1 by omega, Int.pow_succ, h1]; grind
    have h3 : (3:Int)^(t+3) = 27 * (3:Int)^t := by
      rw [show t+3 = (t+2)+1 by omega, Int.pow_succ, h2]; grind
    rw [h1,h2,h3]
    have h := cube_step ((3:Int)^t) u z
    grind

end DeepCancellation96

namespace DeepCancellation96

theorem principal_one_pow (u : Int) (n : Nat) :
    ∃ z : Int, (1+3*u)^n = 1+3*z := by
  induction n with
  | zero => exact ⟨0, by simp⟩
  | succ n ih =>
    obtain ⟨z,hz⟩ := ih
    refine ⟨z+u+3*z*u, ?_⟩
    rw [Int.pow_succ,hz]
    grind

theorem principal_diff (c u : Int) (n t : Nat) :
    ∃ z : Int, c*(1+3*u)^(n+3^t) =
      c*(1+3*u)^n + 3^(t+1)*(c*u) + 3^(t+2)*z := by
  obtain ⟨z,hz⟩ := principal_power u t
  obtain ⟨v,hv⟩ := principal_one_pow u n
  refine ⟨c*(v*u+(1+3*v)*z), ?_⟩
  rw [Int.pow_add,hz,hv]
  rw [show t+2 = (t+1)+1 by omega, Int.pow_succ]
  grind

def tailEval (n : Nat) : List (Int × Int) → Int
  | [] => 0
  | (c,u)::xs => 3*c*(1+3*u)^n + tailEval n xs

theorem tail_diff (xs : List (Int × Int)) (n t : Nat) :
    ∃ z : Int, tailEval (n+3^t) xs = tailEval n xs + 3^(t+2)*z := by
  induction xs with
  | nil => exact ⟨0, by simp [tailEval]⟩
  | cons x xs ih =>
    obtain ⟨c,u⟩ := x
    obtain ⟨z,hz⟩ := principal_diff (3*c) u n t
    obtain ⟨v,hv⟩ := ih
    refine ⟨c*u+z+v, ?_⟩
    simp only [tailEval]
    rw [hz,hv]
    rw [show t+2 = (t+1)+1 by omega, Int.pow_succ]
    grind

def eval (e c u : Int) (xs : List (Int × Int)) (n : Nat) : Int :=
  e+c*(1+3*u)^n+tailEval n xs

theorem eval_diff (e c u : Int) (xs : List (Int × Int)) (n t : Nat) :
    ∃ z : Int, eval e c u xs (n+3^t) = eval e c u xs n + 3^(t+1)*(c*u) + 3^(t+2)*z := by
  obtain ⟨z,hz⟩ := principal_diff c u n t
  obtain ⟨v,hv⟩ := tail_diff xs n t
  exact ⟨z+v, by unfold eval; rw [hz,hv]; grind⟩

theorem digit_exists (v b : Int) (hb : b % 3 ≠ 0) :
    ∃ d : Nat, d < 3 ∧ (v + (d:Int)*b) % 3 = 0 := by
  have hvr : 0 ≤ v%3 ∧ v%3 < 3 := ⟨Int.emod_nonneg _ (by decide),Int.emod_lt_of_pos _ (by decide)⟩
  have hbr : 0 ≤ b%3 ∧ b%3 < 3 := ⟨Int.emod_nonneg _ (by decide),Int.emod_lt_of_pos _ (by decide)⟩
  by_cases hv : v%3=0
  · exact ⟨0, by decide, by simpa using hv⟩
  have hv' : v%3=1 ∨ v%3=2 := by omega
  have hb' : b%3=1 ∨ b%3=2 := by omega
  rcases hv' with hv'|hv' <;> rcases hb' with hb'|hb'
  · refine ⟨2, by decide, ?_⟩
    rw [Int.add_emod,Int.mul_emod,hv',hb']; decide
  · refine ⟨1, by decide, ?_⟩
    rw [Int.add_emod,Int.mul_emod,hv',hb']; decide
  · refine ⟨1, by decide, ?_⟩
    rw [Int.add_emod,Int.mul_emod,hv',hb']; decide
  · refine ⟨2, by decide, ?_⟩
    rw [Int.add_emod,Int.mul_emod,hv',hb']; decide

def numerator (n : Nat) : Nat := ((List.range n).map (fun i => 4*i+1)).prod
def denominator (n : Nat) : Nat := ((List.range n).map (fun i => 4*(i+1))).prod

theorem seed26 : numerator 26 % 3^13 = 0 ∧ numerator 26 / 3^13 % 3 = 1 ∧
    denominator 26 % 3^10 = 0 ∧ denominator 26 / 3^10 % 3 = 2 := by decide

theorem generator10 : numerator 10 % 3^4 = 0 ∧ numerator 10 / 3^4 % 9 = 4 ∧
    denominator 10 % 3^4 = 0 ∧ denominator 10 / 3^4 % 9 = 1 := by decide

end DeepCancellation96

#print axioms DeepCancellation96.cube_step
#print axioms DeepCancellation96.principal_power
#print axioms DeepCancellation96.principal_one_pow
#print axioms DeepCancellation96.principal_diff
#print axioms DeepCancellation96.tail_diff
#print axioms DeepCancellation96.eval_diff
#print axioms DeepCancellation96.digit_exists
#print axioms DeepCancellation96.seed26
#print axioms DeepCancellation96.generator10
