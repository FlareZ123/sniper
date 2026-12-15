import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 8192

namespace ProjectedRankSeven53

def energy (xs : List Nat) : Nat := (xs.map (fun x => x*x)).sum

theorem square_mod_two (x : Nat) : (x*x) % 2 = x % 2 := by
  rw [Nat.mul_mod]
  have h : x % 2 = 0 ∨ x % 2 = 1 := by omega
  rcases h with h | h <;> simp [h]

theorem energy_parity (xs : List Nat) : energy xs % 2 = xs.sum % 2 := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    simp only [energy, List.map_cons, List.sum_cons]
    change (x*x + energy xs) % 2 = (x + xs.sum) % 2
    rw [Nat.add_mod (x*x), Nat.add_mod x, square_mod_two, ih]

theorem order8_energy_impossible (ys : List Nat) (hm : ys.sum = 11)
    (he : 8 * energy ys = 11*11+7) : False := by
  have hp := energy_parity ys
  omega

-- The actual four-point Walsh equations. The scaled odd-mass factor has
-- principal coefficient 11 and three nonprincipal coefficients in [-1,1].
-- The scaled even-mass factor has principal coefficient 6 and twice each
-- nonprincipal coefficient. No floating-point or enumeration assumptions.
theorem order4_zero_fiber (x0 x1 x2 x3 y0 y1 y2 y3 : Int)
    (hx : x0+x1+x2+x3=6) (hy : y0+y1+y2+y3=11)
    (h1 : x0-x1+x2-x3=2*(y0-y1+y2-y3))
    (h2 : x0+x1-x2-x3=2*(y0+y1-y2-y3))
    (h3 : x0-x1-x2+x3=2*(y0-y1-y2+y3))
    (hy1l : -1 ≤ y0-y1+y2-y3) (hy1u : y0-y1+y2-y3 ≤ 1)
    (hy2l : -1 ≤ y0+y1-y2-y3) (hy2u : y0+y1-y2-y3 ≤ 1)
    (hy3l : -1 ≤ y0-y1-y2+y3) (hy3u : y0-y1-y2+y3 ≤ 1) :
    (x0=0 ∧ y0=2) ∨ (x1=0 ∧ y1=2) ∨
    (x2=0 ∧ y2=2) ∨ (x3=0 ∧ y3=2) := by
  have h0 : x0+4=2*y0 := by omega
  have h1' : x1+4=2*y1 := by omega
  have h2' : x2+4=2*y2 := by omega
  have h3' : x3+4=2*y3 := by omega
  have t0 : 2 ≤ y0 ∧ y0 ≤ 3 := by omega
  have t1 : 2 ≤ y1 ∧ y1 ≤ 3 := by omega
  have t2 : 2 ≤ y2 ∧ y2 ≤ 3 := by omega
  have t3 : 2 ≤ y3 ∧ y3 ≤ 3 := by omega
  omega

-- Every high-slice nonzero power-of-two product has the 2-adic-valuation
-- one factor of magnitude 2. Bounded by the actual factor sizes (24,44).
theorem power2_case4 : ∀ a b : Fin 45, a.val % 4 = 2 →
    a.val * b.val = 8 → a.val = 2 ∧ b.val = 4 := by decide

theorem power2_case8 : ∀ a b : Fin 45, a.val % 4 = 2 →
    a.val * b.val = 16 → a.val = 2 ∧ b.val = 8 := by decide

theorem power2_case16 : ∀ a b : Fin 45, a.val % 4 = 2 →
    a.val * b.val = 32 → a.val = 2 ∧ b.val = 16 := by decide

-- A difference of quotient occupancies divisible by 8 cannot have a
-- Walsh coefficient of magnitude 4.
theorem mod8_obstruction (v : Int) (h : v % 8 = 0)
    (hs : v = 4 ∨ v = -4) : False := by omega

-- The signed convolution at the missing smaller-factor fiber is 1 or -1
-- everywhere, whereas its transform is 3-divisible. This checks the
-- final inverse-Walsh scalar contradiction at order 128.
theorem inverse_mod3_obstruction (v u : Int) (hinv : 128*v=u)
    (hmod : u % 3 = 0) (hv : v=1 ∨ v=-1) : False := by omega

theorem signed_products_mod3 (c b : Int)
    (hc : c=0 ∨ c=4 ∨ c=-4 ∨ c=8 ∨ c=-8 ∨ c=12 ∨ c=-12 ∨ c=16 ∨ c=-16)
    (hb : c=4 ∨ c=-4 ∨ c=8 ∨ c=-8 ∨ c=16 ∨ c=-16 → b=0) :
    (c*b) % 3 = 0 := by
  rcases hc with h|h|h|h|h|h|h|h|h <;> subst c
  all_goals first | simp [hb] | omega

#print axioms square_mod_two
#print axioms energy_parity
#print axioms order8_energy_impossible
#print axioms order4_zero_fiber
#print axioms power2_case4
#print axioms power2_case8
#print axioms power2_case16
#print axioms mod8_obstruction
#print axioms inverse_mod3_obstruction
#print axioms signed_products_mod3
end ProjectedRankSeven53
