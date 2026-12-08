import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace MeteredTwoHole28

-- All finite checks are integer cross-products of positive rational pairs.
structure Frac where
  num : Nat
  den : Nat
  deriving Repr

def mul (a b : Frac) : Frac := ⟨a.num*b.num,a.den*b.den⟩
def add (a b : Frac) : Frac := ⟨a.num*b.den+b.num*a.den,a.den*b.den⟩
def div (a b : Frac) : Frac := ⟨a.num*b.den,a.den*b.num⟩
def le (a b : Frac) : Bool := a.num*b.den <= b.num*a.den
def mn (a b : Frac) : Frac := if le a b then a else b
def mx (a b : Frac) : Frac := if le a b then b else a
def one : Frac := ⟨1,1⟩
def tangent (x : Frac) (j : Nat) : Frac :=
  add (mul ⟨3*20^2,5*j^2⟩ x) ⟨2*j^3,5*20^3⟩
def upper (i : Nat) : Frac := Id.run do
  let x : Frac := ⟨i,300⟩
  let u := (List.range 7).foldl (fun u j => mn u (tangent x (14+j))) one
  return mx (mul ⟨4,3⟩ x) (add x (mul ⟨300-i,300⟩ u))
def ratio (j : Nat) : Frac := div (upper (61+j)) ⟨883,1000⟩
def product (f : Nat → Frac) : Frac := (List.range 240).foldl (fun p j => mul p (f j)) one

theorem bin_product : le (product ratio) ⟨2,3⟩ = true := by decide

theorem bin_rounding : le (product (fun j => mx one (ratio j))) ⟨2^34,1⟩ = true := by decide

theorem scalar_tail : 2^60 * 2^34 < (3:Nat)^60 := by decide

theorem scalar_maximum : 4*9^3 ≤ (25:Nat)*5^3 := by decide

theorem scalar_remainder : 201^2 * 125 < (2:Nat) * 4 * 800^2 := by decide

theorem scalar_lower : 887^2 * 625 < (492:Nat)*1000^2 := by decide

theorem scalar_margin : 79^4 * 4^4 * 18000^3 * 883 > (2000:Nat)*100^4*24*883^4 := by decide

-- Pairing consecutive ascending factors: endpoint-product inequality.
theorem paired_product (a b j : Nat) (hj : j ≤ b) :
    a*(a+b) ≤ (a+j)*(a+(b-j)) := by
  have h : b = j+(b-j) := by omega
  calc
    a*(a+b) = a*(a+(j+(b-j))) := by rw [← h]
    _ ≤ (a+j)*(a+(b-j)) := by
      simp only [Nat.mul_add, Nat.add_mul]
      rw [Nat.mul_comm j a]
      omega

-- The exact identity behind the two-hole normalization.
theorem carry_identity (a b h c : Nat) (hh : (h=a ∧ c=b) ∨ (h=b ∧ c=a)) :
    h*c=a*b := by
  rcases hh with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> simp [Nat.mul_comm]

#print axioms bin_product
#print axioms bin_rounding
#print axioms scalar_tail
#print axioms scalar_maximum
#print axioms scalar_remainder
#print axioms scalar_lower
#print axioms scalar_margin
#print axioms paired_product
#print axioms carry_identity
end MeteredTwoHole28
