import Std
namespace CentralModular22

theorem discriminant_square (p u m l : Int)
    (he : u*(u-1)*(m-1)*(m-2)=(p-1)*l*((p+2*u)*m-4*u-2*p*l)) :
    (p-1)^2*((p+2*u)*m-4*u)^2-8*p*(p-1)*u*(u-1)*(m-1)*(m-2) =
    ((p-1)*((p+2*u)*m-4*u-4*p*l))^2 := by grind

-- Period reduction after the finite order has been computed.
theorem power_reduction (a t q h : Nat) (he : a^t % q = 1 % q) :
    a^(t*h) % q = 1 % q := by
  induction h with
  | zero => simp
  | succ h ih =>
    rw [Nat.mul_succ, Nat.pow_add, Nat.mul_mod, ih, he]
    simp

#print axioms discriminant_square
#print axioms power_reduction
end CentralModular22
