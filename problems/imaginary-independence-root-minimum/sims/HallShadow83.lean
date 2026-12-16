import Std
namespace HallShadow83

def high (q : Nat) : List Nat → Nat
  | [] => 0
  | a :: as => (if q ≤ a then 1 else 0) + high q as

theorem high_extra (q : Nat) (hq : 1 ≤ q) (ds : List Nat)
    (hp : ∀ a ∈ ds, 1 ≤ a) :
    ds.length + (q-1) * high q ds ≤ ds.sum := by
  induction ds with
  | nil => simp [high]
  | cons a as ih =>
    have ha : 1 ≤ a := hp a (by simp)
    have htail : ∀ d ∈ as, 1 ≤ d := by
      intro d hd
      exact hp d (by simp [hd])
    have hi := ih htail
    by_cases h : q ≤ a
    · simp [high, h, Nat.mul_add]
      omega
    · simp [high, h]
      omega

theorem high_bound (q n : Nat) (hq : 2 ≤ q) (ds : List Nat)
    (hp : ∀ a ∈ ds, 1 ≤ a) (hs : ds.sum = n) :
    high q ds ≤ (n-ds.length)/(q-1) := by
  have h := high_extra q (by omega) ds hp
  apply (Nat.le_div_iff_mul_le (by omega)).2
  rw [Nat.mul_comm]
  omega

def parts (n s lo : Nat) : List (List Nat) :=
  match s with
  | 0 => if n = 0 then [[]] else []
  | s+1 => (List.range (n+1)).flatMap fun a =>
      if lo ≤ a ∧ a ≤ n then (parts (n-a) s a).map (a :: ·) else []

def sums : List Nat → Nat → List Nat
  | _, 0 => [0]
  | [], _+1 => []
  | a :: as, t+1 => sums as (t+1) ++ (sums as t).map (a + ·)

def low (r t q : Nat) (ds : List Nat) : Nat :=
  ((sums ds t).filter fun d => r-d < q).length

theorem parts_example : (parts 12 7 1).length = 7 := by decide
theorem tail_example : (parts 12 7 1).map (low 12 5 4) = [15, 15, 10, 14, 10, 12, 11] := by decide
theorem exact_separation : 6*265 + 5*0 + 4*1236 - 7*(38+290) = 4238 := by decide
#print axioms high_extra
#print axioms high_bound
#print axioms parts_example
#print axioms tail_example
#print axioms exact_separation
end HallShadow83
