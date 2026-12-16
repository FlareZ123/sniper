
import Lean
namespace SolvableLevelSpectrum83

-- An arbitrary integer vector-space endomorphism with identity reduction mod p.
-- This is the exact digit-lifting argument used on the non-anchor coordinates.
theorem digit_lift {n : Nat} (p : Int)
    (F : (Fin n → Int) → (Fin n → Int))
    (hadd : ∀ x y i, F (fun j => x j + y j) i = F x i + F y i)
    (hscale : ∀ a x i, F (fun j => a * x j) i = a * F x i)
    (hmod : ∀ x i, ∃ z : Int, F x i - x i = p*z)
    (k : Nat) (y : Fin n → Int) :
    ∃ c : Fin n → Int, ∀ i, ∃ z : Int, F c i - y i = p^k*z := by
  induction k with
  | zero =>
    exact ⟨y, fun i => ⟨F y i-y i, by simp⟩⟩
  | succ k ih =>
    classical
    obtain ⟨c,hc⟩ := ih
    let r : Fin n → Int := fun i => Classical.choose (hc i)
    have hr : ∀ i, F c i - y i = p^k*r i := fun i => Classical.choose_spec (hc i)
    refine ⟨fun i => c i + (-p^k)*r i, ?_⟩
    intro i
    obtain ⟨s,hs⟩ := hmod r i
    refine ⟨-s, ?_⟩
    rw [hadd, hscale, Int.pow_succ]
    grind

-- A transfer whose total lies in the permitted ideal can be made exactly
-- zero-sum using an anchor with coefficient p^c. No division modulo p^k.
theorem erase_total (p : Int) (c : Nat) (total : Int)
    (h : ∃ z : Int, total = p^c*z) :
    ∃ a : Int, total - a*p^c = 0 := by
  obtain ⟨a,ha⟩ := h
  exact ⟨a, by grind⟩

-- Modular form: if the total is in the image of p^c modulo p^k,
-- removing that anchor leaves zero modulo p^k.
theorem erase_total_mod (p : Int) (c k : Nat) (total : Int)
    (h : ∃ a b : Int, total = p^c*a+p^k*b) :
    ∃ a b : Int, total-a*p^c=p^k*b := by
  obtain ⟨a,b,h⟩ := h
  exact ⟨a,b,by grind⟩

-- The difference of profile residues at the first nonzero level is exactly
-- the difference of the leading coefficients, even when the ratio is used.
theorem transfer_cross (x a b : Int) :
    (1+x*a)-(1+x*b)=x*(a-b) := by grind

#print axioms digit_lift
#print axioms erase_total
#print axioms erase_total_mod
#print axioms transfer_cross
end SolvableLevelSpectrum83
