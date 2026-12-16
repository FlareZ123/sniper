import Lean

/- Exact arithmetic for the variable-slope realization and local surjectivity.
   Analytic counting is proved in the accompanying manuscript, not here. -/
namespace UniversalWeighted6
set_option maxHeartbeats 10000000
set_option maxRecDepth 100000

def a1 (h w v : Int) : Int := 7*(1+56448*h*(w+v))
def a2 (h w v : Int) : Int := 6*(1-56448*h*(w+v))
def a3 (h : Int) : Int := 28224*h

theorem literal_identity (h w v x : Int) :
  (a1 h w v*x-36*h+14*(w+v)*(w-v))^3 +
  (-a1 h w v*x-36*h-14*(w+v)*(w-v))^3 +
  (a2 h w v*x+49*h-12*(w+v)*(w-v))^3 +
  (-a2 h w v*x+49*h+12*(w+v)*(w-v))^3 +
  (a3 h*x+w)^3+(-a3 h*x+v)^3 = 141986*h^3+w^3+v^3 := by
  unfold a1 a2 a3
  grind (splits := 0)

theorem nonzero_slopes (h w v : Int) (hh : h ≠ 0) :
  a1 h w v ≠ 0 ∧ a2 h w v ≠ 0 ∧ a3 h ≠ 0 := by
  have t1 : 1+56448*(h*(w+v)) ≠ 0 := by omega
  have t2 : 1-56448*(h*(w+v)) ≠ 0 := by omega
  have k1 : 1+56448*h*(w+v)=1+56448*(h*(w+v)) := by grind
  have k2 : 1-56448*h*(w+v)=1-56448*(h*(w+v)) := by grind
  unfold a1 a2 a3
  rw [k1,k2]
  exact ⟨Int.mul_ne_zero (by decide) t1, Int.mul_ne_zero (by decide) t2,
    Int.mul_ne_zero (by decide) hh⟩

theorem coefficient : (2 : Nat)*(7^6-6^6) = 141986 := by decide

theorem factorization : (141986 : Nat) = 2*13*43*127 := by decide

theorem local9 : ∀ n : Fin 9, ∃ h w v : Fin 9,
    (2 : Fin 9)*h^3+w^3+v^3=n ∧ (w.val%3≠0 ∨ v.val%3≠0) := by decide

theorem local13 : ∀ n : Fin 13, ∃ w v : Fin 13, w^3+v^3=n ∧ (w≠0 ∨ v≠0) := by decide

theorem local43 : ∀ n : Fin 43, ∃ w v : Fin 43, w^3+v^3=n ∧ (w≠0 ∨ v≠0) := by decide

theorem local127 : ∀ n : Fin 127, ∃ w v : Fin 127, w^3+v^3=n ∧ (w≠0 ∨ v≠0) := by decide

#print axioms literal_identity
#print axioms nonzero_slopes
#print axioms coefficient
#print axioms factorization
#print axioms local9
#print axioms local13
#print axioms local43
#print axioms local127
end UniversalWeighted6
