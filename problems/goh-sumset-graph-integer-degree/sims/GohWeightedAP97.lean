import Std
namespace GohWeightedAP97
-- Pure integer endpoint comparison for all 36 small odd orders.
def capI (p t : Nat) := min ((p+3-2*t-(t+1)/2)/3) ((p+3-5*t/2-(t+1)/2)/3)
def capII (p t : Nat) := (p+3-2*t)/5
def capIII (p t : Nat) := (p+3-2*t-(t+1)/2)/4
def capV (p t : Nat) := min ((p+3-2*t)/4) ((p+3-5*t/2)/4)
def hT (p : Nat) := (p+6)/7
def hB (p : Nat) := (p+1)/2+1-2*hT p
def hS (p : Nat) := p+1-2*hT p
def dominates (p t b s : Nat) : Bool :=
  b < 2 || (hB p*hT p*s > b*t*hS p && hB p*(2*hT p-1)*s > b*(2*t-1)*hS p)
def check (p t : Nat) : Bool :=
  dominates p t (capI p t) (3*capI p t+t+(t+1)/2-3) &&
  dominates p t (capII p t) (5*capII p t+t-3) &&
  dominates p t (capIII p t) (4*capIII p t+t+(t+1)/2-3) &&
  dominates p t (capV p t) (4*capV p t+t-3)
def checkP (p : Nat) : Bool :=
  (1 ≤ hT p && hT p ≤ hB p && 0 < hS p) &&
  (List.range (p-3)).all (fun t => check p (t+3))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem small_caps : (List.range 36).all (fun i => checkP (29+2*i)) = true := by decide
-- At theta=1/k, the two endpoint inequalities imply the weighted comparison.
theorem interpolate (k a b c d : Nat) (hk : k≥2) (h0 : a>c) (h1 : 2*a+d>2*c+b) :
  k*a+d>k*c+b := by
  have h : (k-2)*a ≥ (k-2)*c := Nat.mul_le_mul_left _ (Nat.le_of_lt h0)
  have he : k-2+2=k := by omega
  calc
    k*a+d = (k-2)*a+2*a+d := by rw [← Nat.add_mul, he]
    _ > (k-2)*c+2*c+b := by omega
    _ = k*c+b := by rw [← Nat.add_mul, he]
#print axioms small_caps
#print axioms interpolate
end GohWeightedAP97
