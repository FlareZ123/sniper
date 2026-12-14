import Std.Tactic

set_option warningAsError true

namespace Agent57

theorem rank_exponents (s a b : Nat) (ha : a ≤ s) (hb : b ≤ 2*s)
    (hs : a+b = 3*s) : a=s ∧ b=2*s := by omega

theorem step_growth (b bp c cp k kp D : Int)
    (h1 : 3*c ≤ 3*b+k) (h2 : 3*cp ≤ 3*bp+kp)
    (h3 : k+kp = -D) : 3*(c+cp) ≤ 3*(b+bp)-D := by omega

theorem telescope (F : Nat → Int) (D : Int)
    (h : ∀ n, F (n+1) ≤ F n - D) (n : Nat) :
    F n ≤ F 0 - (n:Int)*D := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hn := h n
    change F (n+1) ≤ F 0 - ((n:Int)+1)*D
    rw [Int.add_mul, Int.one_mul]
    omega

theorem valuation_alternative (a b n : Int)
    (h : 3*(a+b) ≤ -2*n) : 3*a ≤ -n ∨ 3*b ≤ -n := by omega

theorem positive_return_valuation (r : Nat) (v : Fin r → Int)
    (h : ∃ i, v i < 0) (hzero : ∀ i, v i ≤ 0 → v i = 0) : False := by
  obtain ⟨i, hi⟩ := h
  have hz := hzero i (by omega)
  omega

end Agent57
#print axioms Agent57.rank_exponents
#print axioms Agent57.step_growth
#print axioms Agent57.telescope
#print axioms Agent57.valuation_alternative
#print axioms Agent57.positive_return_valuation
