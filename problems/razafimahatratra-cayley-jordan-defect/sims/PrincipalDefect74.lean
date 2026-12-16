import Std
namespace PrincipalDefect74
theorem opposite_regular (n0 k a b : Int)
    (ha : a = 0 ∨ a = 2) (hb : b = a)
    (h : n0 = 4 + 8*k + 2*(a+b)) : n0 % 8 = 4 := by
  rcases ha with ha | ha <;> omega
theorem opposite_identity (n0 k c : Int)
    (hc : c = 0 ∨ c = 2)
    (h : n0 = 8*k + 2*c) : n0 % 8 = 2*c := by
  rcases hc with hc | hc <;> omega
theorem double_regular (n1 k a b : Int)
    (ha : a = 0 ∨ a = 2) (hb : b = 0 ∨ b = 2)
    (h : n1 = 4*k + 2*a + 2*b) : n1 % 4 = 0 := by
  rcases ha with ha | ha <;> rcases hb with hb | hb <;> omega
theorem double_exceptional (n1 k a : Int)
    (ha : a = 0 ∨ a = 2)
    (h : n1 = 4*k + 2*a + 1 + 1 - 1) : n1 % 4 = 1 := by
  rcases ha with ha | ha <;> omega
theorem double_identity (n1 k c : Int)
    (hc : c = 0 ∨ c = 2)
    (h : n1 = 4*k+c) : n1 % 4 = c := by
  rcases hc with hc | hc <;> omega
theorem total_regular (n0 n1 : Int)
    (h0 : n0 % 8 = 4) (h1 : n1 % 4 = 0) :
    (n0+2*n1) % 8 = 4 := by omega
theorem total_exceptional (n0 n1 : Int)
    (h0 : n0 % 8 = 4) (h1 : n1 % 4 = 1) :
    (n0+2*n1) % 8 = 6 := by omega
theorem total_identity (n0 n1 c : Int)
    (hc : c = 0 ∨ c = 2) (h0 : n0 % 8 = 2*c)
    (h1 : n1 % 4 = c) : (n0+2*n1) % 8 = 0 := by
  rcases hc with hc | hc <;> omega
theorem refined_count (q m h k d : Nat)
    (_hh : h*k = m) (hk : k = 2*d+1) :
    q+(q+1)*d = q+(q+1)*((k-1)/2) := by
  have he : (k-1)/2 = d := by omega
  rw [he]
#print axioms opposite_regular
#print axioms opposite_identity
#print axioms double_regular
#print axioms double_exceptional
#print axioms double_identity
#print axioms total_regular
#print axioms total_exceptional
#print axioms total_identity
#print axioms refined_count
end PrincipalDefect74
