import Std

namespace Minrank136

-- The three local correction identities (coordinatewise ring identities).
theorem correction_left (A l e : Int) (h : e * (1-l) = 1) :
    -A + e * (A + l * (-A)) = 0 := by
  grind

theorem correction_right (B l e : Int) (h : e * (1-l) = 1) :
    -B + e * (B + l * (-B)) = 0 := by
  grind

theorem correction_both (A B : Int) :
    (A-B) - (A+(A-B)) + (B+(A-B)) = 0 := by omega

theorem unchanged_output (d c h : Int) (hc : d+c=0) :
    d*h+c*h=0 := by grind

-- Directed branch count after split terminals.
theorem outgoing_excess (m N a b C U : Nat)
    (hi : m=N+b+C) (ho : m=N+a+U) (hb : b<=t) : U <= C+t := by omega

theorem branch_bound (C U c t : Nat) (hu : U <= C+t) (hc : c<=C+U) :
    c<=2*C+t := by omega

theorem compressed_bounds (m N b c C t : Nat)
    (hm : m=N+b+C) (hc : c<=N) (hb : b<=t) (hct : c<=2*C+t) :
    m-(N-c)<=3*C+2*t := by omega

theorem simple_bound (C c t arcs : Nat)
    (hc : c<=2*C+t) (ha : arcs<=3*C+2*t) : t+c+arcs<=5*C+4*t := by omega

-- Frobenius expansion count: q-1=(p-1)*sum_{j<e} p^j.
def geom (p : Nat) : Nat → Nat
  | 0 => 0
  | e+1 => geom p e + p^e

theorem geom_identity (p e : Nat) (hp : 1<=p) :
    p^e = 1 + (p-1)*geom p e := by
  induction e with
  | zero => simp [geom]
  | succ e ih =>
    rw [geom, Nat.pow_succ, Nat.mul_add]
    have hstep : p ^ e * p = (p-1)*p^e + p^e := by
      calc
        p^e*p = p^e*((p-1)+1) := by congr 1; omega
        _ = (p-1)*p^e + p^e := by rw [Nat.mul_add, Nat.mul_one, Nat.mul_comm (p^e) (p-1)]
    omega

-- Exponent reductions preserve positivity and are at most q-1.
def rho (q a : Nat) : Nat := if a=0 then 0 else 1 + (a-1) % (q-1)

theorem rho_support (q a : Nat) : rho q a=0 ↔ a=0 := by
  unfold rho
  by_cases h : a=0 <;> simp [h]

theorem rho_bound (q a : Nat) (hq : 2<=q) : rho q a<=q-1 := by
  unfold rho
  split
  · omega
  · have hm := Nat.mod_lt (a-1) (show 0<q-1 by omega)
    omega

end Minrank136

#print axioms Minrank136.correction_left
#print axioms Minrank136.correction_right
#print axioms Minrank136.correction_both
#print axioms Minrank136.unchanged_output
#print axioms Minrank136.outgoing_excess
#print axioms Minrank136.branch_bound
#print axioms Minrank136.compressed_bounds
#print axioms Minrank136.simple_bound
#print axioms Minrank136.geom_identity
#print axioms Minrank136.rho_support
#print axioms Minrank136.rho_bound
