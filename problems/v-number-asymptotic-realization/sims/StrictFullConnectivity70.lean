import Std

namespace StrictFullConnectivity70

-- Balanced integer degree squares lower-bound sum of squared degrees.
def sqLower (p e : Nat) : Nat :=
  let k := 2*e/p
  let r := 2*e%p
  (p-r)*k*k + r*(k+1)*(k+1)

def feasible (p b e : Nat) : Bool :=
  (Int.ofNat (sqLower p e) - Int.ofNat (p*e)) <=
    3 * (Int.ofNat e - Int.ofNat p + 1 - Int.ofNat b)

def cap (p b : Nat) : Int :=
  (List.range (p*p/3+1)).foldl (fun m e => if feasible p b e then Int.ofNat e else m) (-1)

-- If the five-vertex component has positive first homology, no internal
-- universal vertex can occur. For cut size at least 7 it is triangle-free,
-- giving the stronger cap 6.
def refinedCap (p b : Nat) : Int := if p == 5 && b > 0 then min 6 (cap p b) else cap p b

def residuals (d : Nat) : List (Nat × Nat × Nat) :=
  let s := d-1
  let limit := if d == 8 then 21 else 22
  (List.range 15).flatMap fun p => (List.range 15).flatMap fun q =>
  (List.range 30).filterMap fun a =>
    let b := s-a
    let m : Int := 9*(Int.ofNat s)-2*(Int.ofNat a)
    let u := refinedCap p b
    let v := refinedCap q b
    if p >= 5 && p <= q && p+q+s <= limit && (d != 9 || (p+q+s)%2 == 0) &&
      a >= s-2 && m >= Int.ofNat (3*(p+q)) && u >= 0 && v >= 0 &&
      Int.ofNat (d*(p+q)) <= 2*(u+v)+m then some (p,q,a) else none

theorem eight_residuals : residuals 8 = [(5,5,7),(5,9,5),(5,9,7)] := by decide

theorem nine_residuals : residuals 9 = [] := by decide

theorem five_dense_cap (e : Nat) (he : e <= 8) (h : 8*(5+5) <= 2*(e+8)+49) : e=8 := by omega

theorem five_dense_cap_large (e : Nat) (he : e <= 8) (h : 8*(5+9) <= 2*(e+24)+49) : e=8 := by omega

theorem five_tripartite_cross (m : Nat) (hlo : m >= 8*5-2*8) (hhi : m <= 7*3) : False := by omega

theorem five_bipartite_cross (m : Nat) (hlo : m >= 8*5-2*6+3*9) (hhi : m <= 53) : False := by omega

#print axioms eight_residuals
#print axioms nine_residuals
#print axioms five_dense_cap
#print axioms five_dense_cap_large
#print axioms five_tripartite_cross
#print axioms five_bipartite_cross
end StrictFullConnectivity70
