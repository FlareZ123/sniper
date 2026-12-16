import Std

-- Algebra behind the graph-level counting proof. No graph library or native_decide.
theorem residual_bound (s t : Int) (ht : 0 <= t) (hst : 2 <= s-t) :
    s+t-1 <= s-1-t+t*(s-t) := by
  have h := Int.mul_nonneg ht (show 0 <= s-t-2 by omega)
  rw [Int.mul_sub] at h
  omega

theorem residual_strict (s t : Int) (ht : 0 < t) (hst : 3 <= s-t) :
    s+t <= s-1-t+t*(s-t) := by
  have h := Int.mul_pos ht (show 0 < s-t-2 by omega)
  rw [Int.mul_sub] at h
  omega

theorem odd_parameters (r : Int) (hr : 2 <= r) :
    let s := 2*r+1
    let k := 3*r+2
    s+1 <= k ∧ k < 2*s ∧ 2 <= s-(k-s) ∧
      0 < k-1-s ∧ 3 <= s-(k-1-s) := by
  dsimp
  omega

theorem lower_no_hub (s p cut : Int) (hs : 0 <= s) (hp : s <= p)
    (hc : 2*p-1 <= cut) : (2*s-1)*p <= s*cut := by
  have h := Int.mul_le_mul_of_nonneg_left hc hs
  rw [Int.mul_sub, Int.mul_one, ← Int.mul_assoc s 2 p, Int.mul_comm s 2] at h
  rw [Int.sub_mul, Int.one_mul]
  omega

theorem half_cut (s k : Int) (hs : 0 <= s) (hk : s <= k) :
    (2*s-1)*k <= s*(2*k-1) := by
  rw [Int.sub_mul, Int.one_mul, Int.mul_sub, Int.mul_one, ← Int.mul_assoc s 2 k, Int.mul_comm s 2]
  omega

theorem strict_gap (s k : Int) (h : k < 2*s) :
    s*(2*k-2) < k*(2*s-1) := by
  rw [Int.mul_sub, Int.mul_sub, Int.mul_one, ← Int.mul_assoc s 2 k, ← Int.mul_assoc k 2 s, Int.mul_comm s 2, Int.mul_comm k 2, Int.mul_assoc, Int.mul_assoc, Int.mul_comm s k]
  omega

-- A small independent profile check for s=5. The matching lower bound is
-- used only when one clique is full; each partial clique contributes its
-- exact internal edge boundary. This does not claim a formal graph theorem.
def lowerH (a b c : Nat) : Nat :=
  let internal := a*(5-a)+b*(5-b)+c*(5-c)
  if a == 5 || b == 5 || c == 5 then internal + (4-(a+b+c-5)) else internal

def profileOK (a b c : Nat) : Bool :=
  let p := a+b+c
  let h := lowerH a b c
  (if p <= 8 && p > 0 then decide (9*p <= 5*(p+h)) else true) &&
  (if p <= 7 then decide (14 <= 15-p+h) && decide (9*(p+1) <= 5*(15-p+h)) else true)

theorem all_profiles : (List.range 6).all (fun a => (List.range 6).all (fun b =>
    (List.range 6).all (fun c => profileOK a b c))) = true := by decide

theorem concrete_gap : 5*14 < 8*9 := by decide

#print axioms residual_bound
#print axioms residual_strict
#print axioms odd_parameters
#print axioms lower_no_hub
#print axioms half_cut
#print axioms strict_gap
#print axioms all_profiles
#print axioms concrete_gap
