import Std

namespace GrowingCore20

def ev : List Int → Int → Int
  | [], _ => 0
  | a::as, x => a + x * ev as x

def dev : List Int → Int → Int
  | [], _ => 0
  | _::as, x => ev as x + x * dev as x

/-- The first-order Taylor remainder is a multiple of the square of the step. -/
theorem taylor (as : List Int) (x h : Int) :
    ∃ k : Int, ev as (x+h) = ev as x + h * dev as x + h*h*k := by
  induction as with
  | nil => exact ⟨0, by simp [ev,dev]⟩
  | cons a as ih =>
    obtain ⟨k,hk⟩ := ih
    refine ⟨dev as x+(x+h)*k, ?_⟩
    simp only [ev,dev,hk]
    simp only [Int.mul_add, Int.add_mul]
    ac_rfl

/-- For step h divisible sufficiently to make h^2 a multiple of modulus m,
    the first order formula is exact modulo m. -/
theorem modular_taylor (as : List Int) (x h m : Int) (hm : m ∣ h*h) :
    m ∣ ev as (x+h) - (ev as x + h * dev as x) := by
  obtain ⟨k,hk⟩ := taylor as x h
  rw [hk, show ev as x + h * dev as x + h*h*k - (ev as x + h*dev as x) = h*h*k by omega]
  obtain ⟨v,hv⟩ := hm
  exact ⟨v*k, by rw [hv, Int.mul_assoc]⟩

/-- If 16M leaves each consume strictly more than 1/16, their sum exceeds M.
    Integer scaling permits a common positive denominator. -/
theorem mass_budget (a : List Int) (M den : Int)
    (hM : 0 < M)
    (hsize : (a.length : Int) = 16*M)
    (ha : ∀ x ∈ a, den < 16*x) : M*den < a.sum := by
  have hh : ∀ (l : List Int), (∀ x ∈ l, den < 16*x) →
      (l.length : Int)*den + l.length ≤ 16*l.sum := by
    intro l hl
    induction l with
    | nil => simp
    | cons x xs ih =>
      have hx := hl x (by simp)
      have hs := ih (fun y hy => hl y (by simp [hy]))
      simp only [List.length_cons, List.sum_cons, Int.natCast_succ, Int.add_mul, Int.mul_add]
      omega
  have h := hh a ha
  rw [hsize, Int.mul_assoc] at h
  have hpos : 0 < (a.length : Int) := by omega
  omega

#print axioms taylor
#print axioms modular_taylor
#print axioms mass_budget
end GrowingCore20
