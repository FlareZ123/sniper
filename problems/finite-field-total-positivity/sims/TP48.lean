import Std

namespace TP48

theorem large_odd_dom (m q : Nat) (hm : 7 ≤ m)
    (hq : (m+2)*(m+2) ≤ 3*q+1) : 4*m-2 ≤ q := by
  have h : m = (m-7)+7 := by omega
  let t := m-7
  have hmul : (m+2)*(m+2) = t*t+18*t+81 := by
    change (m+2)*(m+2) = _
    rw [show m = t+7 by dsimp [t]; omega]
    grind
  have hmt : m = t+7 := by dsimp [t]; omega
  omega

theorem large_square_dom (m q : Nat) (hm : 2 ≤ m)
    (hq : (m+1)*(m+1) ≤ q) : 4*m-2 ≤ q := by
  let t := m-2
  have hmt : m = t+2 := by dsimp [t]; omega
  have hmul : (m+1)*(m+1) = t*t+6*t+9 := by rw [hmt]; grind
  omega

theorem small_odd_dom (m q b : Nat) (hm1 : 2 ≤ m) (hm2 : m ≤ 6)
    (hq : (m+2)*(m+2) ≤ 3*q+1) (hodd : q % 2 = 1)
    (hb : b ≤ if m ≤ 2 then 4 else if m ≤ 4 then 8 else 16) : b < q := by
  have hm : m = 2 ∨ m = 3 ∨ m = 4 ∨ m = 5 ∨ m = 6 := by omega
  rcases hm with hm|hm|hm|hm|hm <;> subst m <;> simp at hq hb <;> omega

-- Gaussian phase recurrence via real and imaginary parts of (1+2i)^k.
def gauss : Nat → Int × Int
  | 0 => (1,0)
  | n+1 => let (x,y) := gauss n; (x-2*y, 2*x+y)

theorem gauss_norm_step (x y : Int) : (x-2*y)*(x-2*y) + (2*x+y)*(2*x+y) = 5*(x*x+y*y) := by grind

theorem gauss_norm (n : Nat) : (gauss n).1*(gauss n).1+(gauss n).2*(gauss n).2 = (5:Int)^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp [gauss]
    rw [gauss_norm_step, ih, Int.pow_succ]
    grind

theorem gauss_phase (x y q : Int) (h : x*x+y*y=q) : 4*y*y = 2*q-2*(x*x-y*y) := by grind

theorem gauss_mod5_step (x y : Int) (h1 : x % 5 ≠ 0)
    (h2 : (y - 2*x) % 5 = 0) :
    (x - 2*y) % 5 ≠ 0 ∧ ((2*x+y) - 2*(x-2*y)) % 5 = 0 := by omega

theorem gauss_mod5 (n : Nat) : (gauss (n+1)).1 % 5 ≠ 0 ∧
    ((gauss (n+1)).2 - 2*(gauss (n+1)).1) % 5 = 0 := by
  induction n with
  | zero => decide
  | succ n ih =>
    simpa [gauss] using gauss_mod5_step _ _ ih.1 ih.2

theorem gauss_imag_nonzero (n : Nat) (hn : 0 < n) : (gauss n).2 ≠ 0 := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k+1 := ⟨n-1, by omega⟩
  have h := gauss_mod5 k
  omega

#print axioms large_odd_dom
#print axioms large_square_dom
#print axioms small_odd_dom
#print axioms gauss_norm
#print axioms gauss_phase
#print axioms gauss_mod5
#print axioms gauss_imag_nonzero
end TP48
