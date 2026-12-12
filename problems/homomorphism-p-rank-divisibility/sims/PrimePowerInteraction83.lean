
import Lean
namespace PrimePowerInteraction83

def h (l x : Int) : Int := 1 + l*(x-1)

-- Exact 2-dimensional cross-product, without dividing by any nonunit.
theorem pair_cross (l a b c d : Int) :
  h l (b*d)*h l (a*c) - h l (b*c)*h l (a*d)
      = l*(1-l)*(b-a)*(d-c) := by
  unfold h
  grind

-- Fully general product-separation step in the finite-difference calculation.
def diffProduct : List (Int × Int) → Int
  | [] => 1
  | (a,b)::xs => b * diffProduct xs - a * diffProduct xs

theorem diffProduct_eq_prod (xs : List (Int × Int)) :
    diffProduct xs = (xs.map (fun p => p.2-p.1)).prod := by
  induction xs with
  | nil => rfl
  | cons p xs ih =>
    cases p
    simp [diffProduct, ih, Int.sub_mul]

theorem mod_h (l x : Int) : h l x % 8 = h (l%8) (x%8) % 8 := by
  unfold h
  rw [Int.add_emod, Int.mul_emod, Int.sub_emod]
  -- Both sides have the same normal form.
  simp [Int.add_emod, Int.mul_emod, Int.sub_emod]

theorem singleton_scalar_ratio (l q a : Int)
    (hl : l % 4 = 3) (hq : q % 4 = 3) (ha : a % 2 = 1) :
    h l (q*a) % 8 = (5*q*h l a) % 8 := by
  have hl8 : l%8 = 3 ∨ l%8 = 7 := by
    have := Int.emod_emod_of_dvd l (show (4:Int) ∣ 8 by decide)
    omega
  have hq8 : q%8 = 3 ∨ q%8 = 7 := by
    have := Int.emod_emod_of_dvd q (show (4:Int) ∣ 8 by decide)
    omega
  have ha8 : a%8 = 1 ∨ a%8 = 3 ∨ a%8 = 5 ∨ a%8 = 7 := by
    have := Int.emod_emod_of_dvd a (show (2:Int) ∣ 8 by decide)
    omega
  rw [mod_h l (q*a), Int.mul_emod q a 8, Int.mul_emod (5*q) (h l a) 8, Int.mul_emod 5 q 8, mod_h l a]
  rcases hl8 with hl8|hl8 <;> rcases hq8 with hq8|hq8 <;> rcases ha8 with ha8|ha8|ha8|ha8 <;>
    simp [hl8,hq8,ha8,h] <;> decide

-- Exact odd multiplier in the 2-adic principal-unit squaring rule.
theorem double_depth (m u : Int) (hu : u % 2 = 1) :
    ∃ v : Int, v % 2 = 1 ∧
        (1+4*m*u)^2 = 1+8*m*v := by
  refine ⟨u*(1+2*m*u), ?_, ?_⟩
  · rw [Int.mul_emod, hu, Int.add_emod]
    have hz : (2*m*u)%2 = 0 := by
      rw [Int.mul_emod (2*m) u 2, Int.mul_emod 2 m 2]
      simp
    rw [hz]
    decide
  · grind

def iterSquare : Nat → Int → Int
  | 0, x => x
  | n+1, x => (iterSquare n x)^2

theorem iterSquare_depth (n : Nat) (m u : Int) (hu : u % 2 = 1) :
    ∃ v : Int, v%2 = 1 ∧ iterSquare n (1+4*m*u) = 1+4*m*(2:Int)^n*v := by
  induction n with
  | zero => exact ⟨u,hu,by simp [iterSquare]⟩
  | succ n ih =>
    obtain ⟨v,hv,heq⟩ := ih
    obtain ⟨w,hw,hsq⟩ := double_depth (m*(2:Int)^n) v hv
    refine ⟨w,hw,?_⟩
    rw [iterSquare, heq, Int.pow_succ]
    grind


theorem foreign_singleton_exact (l q a : Int) :
    h l (q*a) - q*h l a = (q-1)*(l-1) := by
  unfold h
  grind

theorem wreath_order_count (q z : Int) :
    q*z + (q-1)*z = (2*q-1)*z := by grind

theorem wreath_second_generator (q : Int) (hq : q%4=3) :
    (2*q-1)%8=5 := by omega

#print axioms foreign_singleton_exact
#print axioms wreath_order_count
#print axioms wreath_second_generator
#print axioms pair_cross
#print axioms diffProduct_eq_prod
#print axioms mod_h
#print axioms singleton_scalar_ratio
#print axioms double_depth
#print axioms iterSquare_depth
end PrimePowerInteraction83
