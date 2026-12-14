import Std

namespace AffineCore138

/-- Pair consecutive leaves, adding the root only for an odd leaf count. -/
def pairs (r : α) : List α → List (α × α)
  | [] => []
  | [x] => [(x,r)]
  | x :: y :: xs => (x,y) :: pairs r xs

def endpoints (ps : List (α × α)) : List α := ps.flatMap fun p => [p.1,p.2]

theorem endpoints_eq (r : α) (xs : List α) :
    endpoints (pairs r xs) = xs ++ (if xs.length % 2 = 0 then [] else [r]) := by
  match xs with
  | [] => simp [pairs,endpoints]
  | [x] => simp [pairs,endpoints]
  | x :: y :: xs =>
    have ih := endpoints_eq r xs
    have h : (xs.length + 1 + 1) % 2 = xs.length % 2 := by omega
    change x :: y :: endpoints (pairs r xs) = (x :: y :: xs) ++ (if (xs.length + 1 + 1) % 2 = 0 then [] else [r])
    rw [ih,h]
    rfl

theorem endpoints_nodup (r : α) (xs : List α) (hn : xs.Nodup) (hr : r ∉ xs) :
    (endpoints (pairs r xs)).Nodup := by
  rw [endpoints_eq]
  split
  · simpa using hn
  · simp [List.nodup_append, hn]
    intro a ha he
    exact hr (he ▸ ha)

theorem endpoints_bound (r : α) (xs : List α) :
    (endpoints (pairs r xs)).length ≤ 2 * xs.length := by
  rw [endpoints_eq]
  split <;> simp <;> omega

def xorSum : List (BitVec n) → BitVec n
  | [] => 0
  | x :: xs => x ^^^ xorSum xs

theorem pair_identity (r x y z : BitVec n) :
    (x ^^^ r) ^^^ ((y ^^^ r) ^^^ z) = (x ^^^ y) ^^^ z := by
  rw [← BitVec.xor_assoc, ← BitVec.xor_assoc]
  congr 1
  rw [BitVec.xor_assoc x r y, BitVec.xor_comm r y]
  rw [← BitVec.xor_assoc x y r, BitVec.xor_assoc, BitVec.xor_self, BitVec.xor_zero]

theorem xor_star_to_pairs (r : BitVec n) (xs : List (BitVec n)) :
    xorSum (xs.map (· ^^^ r)) = xorSum ((pairs r xs).map fun p => p.1 ^^^ p.2) := by
  match xs with
  | [] => rfl
  | [x] => rfl
  | x :: y :: xs =>
    simp only [List.map_cons, pairs, xorSum]
    rw [pair_identity, xor_star_to_pairs r xs]

theorem min_deletion_bound (d e s : Nat) (h : e+s ≤ d) : e+s ≤ d := h

theorem endpoint_purge_bound (d e s k : Nat) (h : e+s ≤ d) (hk : k ≤ s) :
    e+s+k ≤ 2*d-e := by omega

theorem relation_budget (b d k : Nat) (h : 2*(d+1) ≤ b) (hk : k ≤ d+1) : 2*k ≤ b := by omega

end AffineCore138
