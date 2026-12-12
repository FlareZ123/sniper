import Std
namespace GohWeightedSum97

def hT (p : Nat) := (p+6)/7
def hB (p : Nat) := (p+1)/2+1-2*hT p
def hS (p : Nat) := p+1-2*hT p
def cap (p t : Nat) := (p+1)/2+2-3*t
def check (p t : Nat) : Bool :=
  let b := cap p t
  let s := 2*b+t
  b < 2 || (hB p*hT p*s > b*t*hS p && hB p*(2*hT p-1)*s > b*(2*t-1)*hS p)
def checkP (p : Nat) : Bool :=
  (1 ≤ hT p && hT p ≤ hB p && 0 < hS p) &&
  (List.range (p-2)).all (fun t => check p (t+2))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem split_caps : (List.range 126).all (fun i => checkP (29+2*i)) = true := by decide

theorem interpolate (k a b c d : Nat) (hk : k≥2) (h0 : a>c) (h1 : 2*a+d>2*c+b) :
  k*a+d>k*c+b := by
  have h : (k-2)*a ≥ (k-2)*c := Nat.mul_le_mul_left _ (Nat.le_of_lt h0)
  have he : k-2+2=k := by omega
  calc
    k*a+d = (k-2)*a+2*a+d := by rw [← Nat.add_mul, he]
    _ > (k-2)*c+2*c+b := by omega
    _ = k*c+b := by rw [← Nat.add_mul, he]
#print axioms split_caps
#print axioms interpolate
end GohWeightedSum97
