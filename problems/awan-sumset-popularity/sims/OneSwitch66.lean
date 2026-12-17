import Std
namespace OneSwitch66

-- Adjacent homogeneous moment eliminates simultaneous leading cancellation.
theorem adjacent_det (p U V W Z : Rat) (hp : p ≠ 0) :
    p*((-V)*(W-Z)-(W-Z)/p*(U-V))= -(W-Z)*(U+(p-1)*V) := by grind

theorem adjacent_nonzero (p U V W Z : Rat) (hp : 1 ≤ p)
    (hU : 0 < U) (hV : 0 ≤ V) (hW : W ≠ Z) :
    -(W-Z)*(U+(p-1)*V) ≠ 0 := by
  have h := Rat.mul_nonneg (show 0 ≤ p-1 by grind) hV
  have ht : 0 < U+(p-1)*V := by grind
  intro hz
  rcases Rat.mul_eq_zero.mp hz with hz|hz <;> grind

theorem equal_right (V Z : Rat) (hV : 0 < V) (hZ : 0 < Z) :
    V*Z ≠ 0 := by
  have h := Rat.mul_pos hV hZ
  grind

theorem negative_only_gradient (N s : Rat) (hN : 1 ≤ N) (hs : s = 1 ∨ s = -1) :
    -(N+1)*s ≠ 0 := by
  intro hz
  rcases Rat.mul_eq_zero.mp hz with hz|hz
  · grind
  · rcases hs with h|h <;> grind

theorem sextic_identity (s : Int) :
    1728*(s+1)*(s+2)*(s+3)*(s+4)*(s+5)*(s+6) =
      (3*(2*s+7)^2-35)^3-1344*(3*(2*s+7)^2-35)-10240 := by grind

theorem sextic_sum_factor (u v : Int) :
    (u^3-1344*u-10240)+(v^3-1344*v-10240)+20480 =
      (u+v)*(u^2-u*v+v^2-1344) := by grind

theorem fixed_sum_product (u v S P : Int) (hs : u+v=S)
    (hp : u^2-u*v+v^2-1344=P) : 3*u*v=S^2-P-1344 := by grind

theorem higher_rank_comparison (r n : Int) :
    r*(n-1)-(r-1)*(2*n-4)=5-n-(r-3)*(n-3) := by grind

theorem higher_rank_negative (r n : Int) (hr : 3 ≤ r) (hn : 6 ≤ n) :
    r*(n-1)-(r-1)*(2*n-4) < 0 := by
  rw [higher_rank_comparison]
  have h := Int.mul_nonneg (show 0 ≤ r-3 by omega) (show 0 ≤ n-3 by omega)
  omega

theorem highV_sharp (a b n : Nat) (hn : 5 ≤ n) :
    (n-5)*a+(n+1)*b ≤ (2*n-4)*(max a b) := by
  have h1 := Nat.mul_le_mul_left (n-5) (Nat.le_max_left a b)
  have h2 := Nat.mul_le_mul_left (n+1) (Nat.le_max_right a b)
  have h3 : n-5+(n+1)=2*n-4 := by omega
  calc
    _ ≤ (n-5)*max a b+(n+1)*max a b := by omega
    _ = _ := by rw [← Nat.add_mul,h3]

#print axioms adjacent_det
#print axioms adjacent_nonzero
#print axioms equal_right
#print axioms negative_only_gradient
#print axioms sextic_identity
#print axioms sextic_sum_factor
#print axioms fixed_sum_product
#print axioms higher_rank_negative
#print axioms highV_sharp
end OneSwitch66
