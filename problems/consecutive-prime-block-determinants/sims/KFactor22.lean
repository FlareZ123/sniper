import Std

namespace PrimeBlockKFactor22
set_option exponentiation.threshold 2048

theorem reconstruction_product (e D Y V a t v : Int)
    (ht : t*t=1) (h1 : D*Y=v+t) (h2 : 2*e*V=v-t)
    (h3 : v*v = (e*D)*(e*D)+1+2*a*(e*D))
    (hz : Not (e*D = 0)) : 2*V*Y = e*D+2*a := by
  have h : (e*D)*(2*V*Y - e*D - 2*a) = 0 := by
    grind
  have h' : 2*V*Y - e*D - 2*a = 0 := (Int.mul_eq_zero.mp h).resolve_left hz
  omega

theorem reconstruct_halves (e B Y V a t : Int)
    (hp : V*Y=a+e*B) (hd : B*Y-e*V=t) :
    (V+B)*(Y-e)=a+t ∧ (V-B)*(Y+e)=a-t ∧
    (V-B)*(Y-e)=a+2*e*B-(B*Y+e*V) ∧
    (V+B)*(Y+e)=a+2*e*B+(B*Y+e*V) := by
  grind

theorem crossed_parameter (e r K t : Int) :
    (1+2*e*K)*(r+2*(e*r+t)*K) =
      (1+e*(2*K))*(r+(e*r+t)*(2*K)) := by
  grind

def trial (p bound : Nat) : Bool :=
  (List.range (bound+1)).all (fun d => d < 2 || p % d != 0)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem first_certificate :
    trial 11161 105 = true ∧ trial 11471 107 = true ∧
    105*105 <= 11161 ∧ 11161 < 106*106 ∧
    107*107 <= 11471 ∧ 11471 < 108*108 ∧
    11161 = 1+310*36 ∧ 11471 = 11161+310 ∧
    (2^155 : Nat) % 11161 = 11160 ∧ (2^155 : Nat) % 11471 = 1 ∧
    (2^310 : Nat) % 11161 = 1 ∧
    (2^62 : Nat) % 11161 = 8700 ∧ (2^10 : Nat) % 11161 = 1024 ∧
    (2^31 : Nat) % 11471 = 9209 ∧ (2^5 : Nat) % 11471 = 32 ∧
    4*120 > 3*155 := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem prime_exponent_certificate :
    trial 557 23 = true ∧ 23*23 <= 557 ∧ 557 < 24*24 ∧
    trial 3343 57 = true ∧ 57*57 <= 3343 ∧ 3343 < 58*58 ∧
    trial 4457 66 = true ∧ 66*66 <= 4457 ∧ 4457 < 67*67 ∧
    3343 = 1+1114*3 ∧ 4457 = 3343+1114 ∧
    (2^557 : Nat) % 3343 = 1 ∧ (2^557 : Nat) % 4457 = 4456 ∧
    (2^1114 : Nat) % 4457 = 1 ∧
    (2^1 : Nat) % 3343 = 2 ∧ (2^2 : Nat) % 4457 = 4 ∧
    4*556 > 3*557 := by decide

#print axioms reconstruction_product
#print axioms reconstruct_halves
#print axioms crossed_parameter
#print axioms first_certificate
#print axioms prime_exponent_certificate

end PrimeBlockKFactor22
