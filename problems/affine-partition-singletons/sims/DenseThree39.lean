import Std
namespace DenseThree39
def vectors : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (vectors n).flatMap (fun x => [0,1,2].map (fun i => i::x))
def cubics (d : Nat) := (vectors d).filter (fun x => x.sum == 3)
def divides : List Nat → List Nat → Bool
  | [], [] => true
  | a::as, b::bs => a <= b && divides as bs
  | _, _ => false
def choose : Nat → List α → List (List α)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => (choose k xs).map (fun ys => x::ys) ++ choose (k+1) xs
def shadow (d : Nat) (m : List (List Nat)) : Nat :=
  ((vectors d).filter (fun x => m.any (fun y => divides y x))).length
def allShadowAtLeast (d k b : Nat) : Bool :=
  (choose k (cubics d)).all (fun ms => b <= shadow d ms)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem shadow3four : allShadowAtLeast 3 4 13 = true := by decide
def shadowMask (d : Nat) (m : List Nat) : Nat :=
  ((vectors d).zipIdx).foldl (fun acc (x, i) =>
    if divides m x then Nat.lor acc (2^i) else acc) 0
def pop : Nat → Nat → Nat
  | 0, _ => 0
  | k+1, n => n%2 + pop k (n/2)
def packedAll (d k b : Nat) : Bool :=
  (choose k ((cubics d).map (shadowMask d))).all
    (fun ms => b <= pop (3^d) (ms.foldl Nat.lor 0))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem shadow4seven : packedAll 4 7 46 = true := by native_decide
theorem high_count_bound (d e h : Nat) (hd : d ≤ 14) (he : e ≤ d)
    (hh : 17 + e ≤ d + h) (h7 : h ≤ 7) : e + 10 ≤ d := by omega
theorem transverse_lower (d e : Nat) (hd : d ≤ 14) (he : e + 10 ≤ d) :
    61 - d ≤ 51 - e := by omega
theorem fixed_k5_to_7 (q k : Nat) (hq : q ≥ 17) (hk : k = 5 ∨ k = 6 ∨ k = 7) :
    q * (k - 3) > q - 3 + k * (k - 1) / 2 := by
  rcases hk with h|h|h <;> subst k <;> omega
theorem fixed_k8_to_9 (q k : Nat) (hq : q ≥ 17) (hk : k = 8 ∨ k = 9) :
    3*q > q - 3 + k*(k-1)/2 := by
  rcases hk with h|h <;> subst k <;> omega
def balanced3 (k : Nat) : Nat :=
  let a := k/3
  let b := k%3
  (3-b)*(a*(a-1)/2) + b*((a+1)*a/2)
theorem quadratic_classes_large_h :
    ((List.range 28).filter (fun k => 10 <= k)).all
      (fun k => k*(k-1) < 8 * balanced3 k) = true := by decide
theorem external_plane_cap :
    ((List.range 28).filter (fun k => 13 <= k)).all
      (fun k => k*(k-1) < 8 * balanced3 k) = true := by decide
theorem saturated_eight : 8 * balanced3 8 = 8*7 := by decide
theorem saturated_nine : 8 * balanced3 9 = 9*8 := by decide
#print axioms shadow3four
#print axioms shadow4seven
#print axioms high_count_bound
#print axioms transverse_lower
#print axioms fixed_k5_to_7
#print axioms fixed_k8_to_9
#print axioms quadratic_classes_large_h
#print axioms external_plane_cap
#print axioms saturated_eight
#print axioms saturated_nine
end DenseThree39
