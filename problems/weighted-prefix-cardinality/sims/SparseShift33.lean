import Std

namespace SparseShift33

def choose : Nat -> Nat -> Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => choose n k + choose n (k + 1)

def row (d : Nat) : Nat -> Nat
  | 0 => choose d 0
  | m + 1 => row d m + choose (d + m + 1) (m + 1)

theorem row_identity (d m : Nat) : row d m = choose (d + m + 1) m := by
  induction m with
  | zero => simp [row, choose]
  | succ m ih =>
    rw [row, ih]
    rfl

theorem shifted_weight (A t : Nat) (h : t <= A) :
    2^t * 2^(A-t) = 2^A := by
  rw [← Nat.pow_add]
  congr 1
  omega

theorem localized_weight (A L beta t : Nat) (hb : beta <= L)
    (h : L+t <= A) : 2^(beta+t) * 2^(A-L-t+(L-beta)) = 2^A := by
  rw [← Nat.pow_add]
  congr 1
  omega

theorem marker_weight (N beta : Nat) (h : beta+1 <= N) :
    2^(beta+1) * 2^(N-beta-1) = 2^N := by
  rw [← Nat.pow_add]
  congr 1
  omega

theorem high_q_marker (S M p q : Nat) (hs : 2*S <= p) (hm : M <= q) :
    S+M <= p+q := by omega

theorem low_q_marker (S T M D : Nat) (hs : 4*S <= D)
    (ht : 4*T <= D) (hm : 4*M <= D) : S+T+M <= D := by omega

theorem reserve_after_removal (available cap : Nat) (h : 4*cap <= available)
    (hpos : 1 < cap) : 1 < available-cap ∧ 1 < available-2*cap := by omega

#print axioms row_identity
#print axioms shifted_weight
#print axioms localized_weight
#print axioms marker_weight
#print axioms high_q_marker
#print axioms low_q_marker
#print axioms reserve_after_removal
end SparseShift33
