import Std

namespace EqualOrder141

theorem doubled_quadratic (m p q x s : Int)
    (hx : x = m*p+s) : x = m*q + (s-m*(q-p)) := by grind

theorem ternary_remainder (x z s : Int) (hs : s*s=1) :
    x^4-x^2+1-(z^2+1-2*s*z*x) =
      (x^2-s*x+z)*(x^2+s*x-z) := by grind

theorem cofactor_balance (h k p q m n r d : Int)
    (hp : p=1+k*h) (hq : q=p+h)
    (hmn : m*p-n*q=d) (hr : m-n=r*h+d) (hh : h ≠ 0) :
    n=r*p+d*k ∧ m=r*q+d*(k+1) := by
  have hz : (n-(r*p+d*k))*h=0 := by grind
  have hn : n-(r*p+d*k)=0 := by
    rcases Int.mul_eq_zero.mp hz with h1 | h2
    · exact h1
    · contradiction
  constructor <;> grind

theorem same_discriminant (x p q r h s : Int)
    (hq : q=p+h) (hx : x=r*p*q+s) :
    r*(2*p+h)^2=4*(x-s)+r*h^2 := by grind

theorem opposite_discriminant (e p q k r t x : Int)
    (hp : p=1+2*e*k) (hq : q=p+2*e)
    (ht : t*t=1) (hx : x=(r*p+2*t*k)*q+t) :
    let c := 2*r*e+2*t
    let z := c*e
    let v := c*(q-e)-t
    v^2=z^2+1+2*z*x := by
  dsimp
  grind

theorem h4_residue : ∀ r : Fin 120,
    r.val%5=0 → r.val%8=5 → r.val%3=1 → r.val=85 := by decide

theorem h2_residues : ∀ r : Fin 24,
    ((r.val%8=3 ∧ r.val%3=0) → r.val=3) ∧
    ((r.val%8=3 ∧ r.val%3=2) → r.val=11) ∧
    ((r.val%8=1 ∧ r.val%3=0) → r.val=9) ∧
    ((r.val%8=1 ∧ r.val%3=2) → r.val=17) := by decide

theorem consecutive_order_product (e k : Int) :
    (1+2*e*k)*(1+2*e*(k+1))=1+2*e+4*e*(k+k*(k+1)*e) := by grind

#print axioms doubled_quadratic
#print axioms ternary_remainder
#print axioms cofactor_balance
#print axioms same_discriminant
#print axioms opposite_discriminant
#print axioms h4_residue
#print axioms h2_residues
#print axioms consecutive_order_product

end EqualOrder141
