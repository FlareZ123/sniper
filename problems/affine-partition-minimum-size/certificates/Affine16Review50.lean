import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace Affine16Review50

def add (a b : Nat) : Nat := Nat.xor a b
-- Multiply by X modulo X^4+X+1 using polynomial long reduction.
def xt (a : Nat) : Nat := if a.testBit 3 then add (a*2) 19 else a*2
def mul (a b : Nat) : Nat :=
  add (add (if b.testBit 0 then a else 0) (if b.testBit 1 then xt a else 0))
      (add (if b.testBit 2 then xt (xt a) else 0) (if b.testBit 3 then xt (xt (xt a)) else 0))
def sq (a : Nat) : Nat := mul a a
def tr (a : Nat) : Nat := add (add a (sq a)) (add (sq (sq a)) (sq (sq (sq a))))
def W : List Nat := (List.range 16).filter (fun a => tr a == 0)
def O : List Nat := (List.range 16).filter (fun a => tr a == 1)
def pairs : List (Nat × Nat) := W.flatMap (fun x => W.map (fun y => (x,y)))
def B (x y : Nat) : Nat × Nat :=
  (add (add x y) (add (if x.testBit 0 then 5 else 0) (if y.testBit 0 then 2 else 0)),
   add x (add (if x.testBit 0 then 2 else 0) (if y.testBit 0 then 5 else 0)))
def atSlice (t : Nat) (p : Nat × Nat) : Nat × Nat :=
  let b := B p.1 p.2
  (add (mul (add 1 t) p.1) (mul t b.1), add (mul (add 1 t) p.2) (mul t b.2))
def slice (t : Nat) : List (Nat × Nat) := pairs.map (atSlice t)
def rows (t m : Nat) : List Nat := ((slice t).map (fun p => add p.2 (mul m p.1))).eraseDups

theorem exact_trace : W = List.range 8 ∧ O = (List.range 8).map (·+8) := by decide

theorem endpoint_zero : slice 0 = pairs := by decide

theorem endpoint_one : (slice 1).Nodup ∧ (slice 1).length = 64 ∧ (slice 1).all (fun p => W.contains p.1 && W.contains p.2) = true := by decide

theorem every_slice_bounded : ∀ t : Fin 16, (slice t.val).all (fun p => p.1 < 16 && p.2 < 16) = true := by decide

theorem every_slice_injective : ∀ t : Fin 16, (slice t.val).Nodup ∧ (slice t.val).length = 64 := by decide

-- All possible finite slopes are tested, not a quoted table.
theorem every_unmarked_is_four_rows : ∀ t : Fin 16, t.val ≥ 2 →
  ∃ m : Fin 16, (rows t.val m.val).length = 4 := by decide

def typeV (x z : Nat) : Bool := O.contains x && W.contains z
def typeH (y z : Nat) : Bool := O.contains y && O.contains z
def typeD (x y z : Nat) : Bool := O.contains (add x y) && W.contains (add z x)
def localCount (x y z : Nat) : Nat := (if typeV x z then 1 else 0) + (if typeH y z then 1 else 0) + (if typeD x y z then 1 else 0)

-- Local block identifier (row intercept, normal intercept) is unique within each type.
theorem local_completion : ∀ x y z : Fin 16,
  localCount x.val y.val z.val = if W.contains x.val && W.contains y.val then 0 else 1 := by decide

theorem scalar_volume : 232 * 16^3 + 384 * 16^2 = (16^5 : Nat) := by decide

theorem scalar_counts : 64 + 14 * 12 = 232 ∧ 2 * 3 * 8^2 = 384 ∧ 232 + 384 = 616 := by decide

-- Arithmetic bridge used in the tilted-pencil proof: an integer pencil count
-- at least q+k cannot have residue r<k unless the count is at least 2q.
theorem count_jump (q k r n : Nat) (hq : q = 2*k) (_hk : k > 0)
    (hr : r < k) (hn : q+k ≤ n) (hm : n % q = r) : 2*q ≤ n := by
  by_cases h : 2*q ≤ n
  · exact h
  · exfalso
    have hge : n ≥ q := by omega
    have hlt : n - q < q := by omega
    rw [Nat.mod_eq_sub_mod hge, Nat.mod_eq_of_lt hlt] at hm
    omega

theorem outside_parallel (q k j m : Nat) (_hq : q=2*k) (hk : k>0)
    (hj : j<k) (hm : k*(q+1) ≤ m) : q*(q+j) < q*q+m := by
  have h1 : q*j ≤ q*k := Nat.mul_le_mul_left q (Nat.le_of_lt hj)
  have h2 : k*q < k*(q+1) := Nat.mul_lt_mul_of_pos_left (Nat.lt_succ_self q) hk
  rw [Nat.mul_add]
  rw [Nat.mul_comm k q] at h2
  omega

theorem outside_nonparallel (q k j m : Nat) (hq : q=2*k) (hk : k>0)
    (hj : j<k) (hm : k*(q+1) ≤ m) : q*(q+j) < q*(q-1)+m := by
  have hj' : j+1 ≤ k := by omega
  have h1 : q*(j+1) ≤ q*k := Nat.mul_le_mul_left q hj'
  have h2 : k*q < k*(q+1) := Nat.mul_lt_mul_of_pos_left (Nat.lt_succ_self q) hk
  have hq' : q-1+1=q := by omega
  have he : q*(q-1)+q=q*q := by
    calc
      q*(q-1)+q = q*(q-1)+q*1 := by rw [Nat.mul_one]
      _ = q*(q-1+1) := by rw [Nat.mul_add]
      _ = q*q := by rw [hq']
  rw [Nat.mul_add] at h1 ⊢
  rw [Nat.mul_comm k q] at h2
  omega

#print axioms exact_trace
#print axioms endpoint_zero
#print axioms endpoint_one
#print axioms every_slice_bounded
#print axioms every_slice_injective
#print axioms every_unmarked_is_four_rows
#print axioms local_completion
#print axioms scalar_volume
#print axioms scalar_counts
#print axioms count_jump
#print axioms outside_parallel
#print axioms outside_nonparallel

end Affine16Review50
