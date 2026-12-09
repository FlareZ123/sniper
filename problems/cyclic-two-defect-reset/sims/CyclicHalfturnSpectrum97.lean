import Std

namespace CyclicHalfturnSpectrum97

-- b=m-k-1 and q=e-1-b. A rare-first path always has
-- the requisite endpoint gain even after truncating the flip window.
theorem rare_first_endpoint (k e b p : Int) (hp : p≤b) :
    -(2*k-e)-p ≥ -(2*k-1)+(e-1-b) := by omega

-- For a flip-first path the initial wait must be included. If the seed
-- is not in the exceptional interval [1,q], this proves the hard bound.
theorem flip_first_endpoint (k e b s x : Int)
    (_hk : 4≤k) (he : 1≤e ∧ e<k) (hb : 0≤b ∧ b<e)
    (hs : -k+1≤s ∧ s≤b) (hx : 0≤x ∧ x<2*k)
    (hseed : x=0 ∨ e-b≤x) :
    (x-s-k)%(2*k)+s-k ≥ -(2*k-1)+(e-1-b) := by
  by_cases h : s+k≤x
  · rw [Int.emod_eq_of_lt (by omega : 0≤x-s-k) (by omega : x-s-k<2*k)]
    omega
  · have hm : (x-s-k)%(2*k)=(x-s-k+2*k)%(2*k) := by
      calc
        (x-s-k)%(2*k) = ((x-s-k)+(2*k)*1)%(2*k) := (Int.add_mul_emod_self_left _ _ _).symm
        _ = (x-s-k+2*k)%(2*k) := by simp
    rw [hm,Int.emod_eq_of_lt (by omega : 0≤x-s-k+2*k) (by omega : x-s-k+2*k<2*k)]
    omega

-- Exceptional seed instead requires the no-flip hard target.
theorem exceptional_initial (k e b x : Int) (_hk : 4≤k)
    (he : 1≤e ∧ e<k) (hb : 0≤b ∧ b<e)
    (hx : 1≤x ∧ x≤e-1-b) : (x-e)%(2*k)=2*k-e+x := by
  have hm : (x-e)%(2*k)=(x-e+2*k)%(2*k) := by
    calc
      (x-e)%(2*k) = ((x-e)+(2*k)*1)%(2*k) := (Int.add_mul_emod_self_left _ _ _).symm
      _ = (x-e+2*k)%(2*k) := by simp
  rw [hm,Int.emod_eq_of_lt (by omega : 0≤x-e+2*k) (by omega : x-e+2*k<2*k)]
  omega

theorem exceptional_budget (k e b x : Int) (_hk : 4≤k)
    (he : 1≤e ∧ e<k) (hb : 0≤b ∧ b<e) (hx : 1≤x) :
    (2*k-e+x)+(k-2)*(2*k-e) ≥ (k-2)*(2*k-e)+k-b := by omega

theorem spectrum_budget (k e b : Int) :
    (k-2)*(2*k-e)+k-b+(2*k-1)=(k-1)*(2*k-e)+k+(e-1-b) := by
  simp only [Int.sub_mul, Int.one_mul]
  omega

#print axioms rare_first_endpoint
#print axioms flip_first_endpoint
#print axioms exceptional_initial
#print axioms exceptional_budget
#print axioms spectrum_budget
end CyclicHalfturnSpectrum97
