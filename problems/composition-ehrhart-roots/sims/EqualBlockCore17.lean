import Std

namespace EqualBlock17

/-- Integer-scaled interlacing offsets: floors at any endpoint differ by 0 or 1. -/
theorem floorOffset (h p q x : Int) (hh : 0 < h) (hp : 0 ≤ p)
    (hpq : p ≤ q) (hq : q < h) :
    0 ≤ (x-p)/h - (x-q)/h ∧ (x-p)/h - (x-q)/h ≤ 1 := by
  have h₁ : (x-q)/h ≤ (x-p)/h := Int.ediv_le_ediv hh (by omega)
  have h₂ : x-p ≤ x-q+h := by omega
  have h₃ := Int.ediv_le_ediv hh h₂
  have h₄ : (x-q+h)/h = (x-q)/h+1 := by
    have H := Int.add_mul_ediv_right (x-q) 1 (by omega : h ≠ 0)
    simpa using H
  omega

/-- Number of lattice positions with offset p and period h in an integer interval. -/
def countInterval (h p lo hi : Int) : Int := (hi-p)/h - (lo-1-p)/h

/-- Counts of two interlacing progressions in any interval differ by at most one. -/
theorem interlacedInterval (h p q lo hi : Int) (hh : 0 < h)
    (hp : 0 ≤ p) (hpq : p ≤ q) (hq : q < h) :
    -1 ≤ countInterval h p lo hi - countInterval h q lo hi ∧
    countInterval h p lo hi - countInterval h q lo hi ≤ 1 := by
  have H := floorOffset h p q hi hh hp hpq hq
  have L := floorOffset h p q (lo-1) hh hp hpq hq
  unfold countInterval
  omega

/-- Finite analogue of the level-set bound: summing signed discrepancies with
nonnegative weights cannot exceed total weight. -/
theorem weightedDiscrepancy (xs : List (Int × Int))
    (h : ∀ a ∈ xs, 0 ≤ a.1 ∧ -1 ≤ a.2 ∧ a.2 ≤ 1) :
    -((xs.map Prod.fst).sum) ≤ (xs.map (fun a => a.1*a.2)).sum ∧
    (xs.map (fun a => a.1*a.2)).sum ≤ (xs.map Prod.fst).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht := ih (fun b hb => h b (by simp [hb]))
    have ha' : a.2 = -1 ∨ a.2 = 0 ∨ a.2 = 1 := by omega
    simp only [List.map_cons, List.sum_cons]
    rcases ha' with he | he | he <;> rw [he] <;> simp <;> omega

/-- Consecutive samples, and the final right endpoint, have opposite parity. -/
theorem gridParity (b l s : Nat) (hb : 1 ≤ b) :
    (b*l+s+1+l)%2 = ((b-1)*l+s+1)%2 := by
  have H : b*l = (b-1)*l+l := by
    calc
      b*l = ((b-1)+1)*l := congrArg (fun n : Nat => n*l) (by omega)
      _ = (b-1)*l+l := by simp [Nat.add_mul]
  omega

theorem nextParity (e : Nat) : (e+1)%2 ≠ e%2 := by omega

theorem finalParity (b l : Nat) (hb : 1 ≤ b) :
    ((b-1)*l+b)%2 ≠ ((b-1)*(l+1))%2 := by
  simp only [Nat.mul_add, Nat.mul_one]
  omega

/-- Fine-grid conversion and strict disjointness of residual intervals.
The intervals are encoded by integer endpoints on the common rb grid. -/
theorem gridInterval (r b k j : Nat) (hk : k < r) (hj : 1 ≤ j)
    (hj' : j < b) :
    k*b ≤ k*b+j-1 ∧ k*b+j-1 < k*b+j ∧ k*b+j < (k+1)*b ∧
    (k+1)*b ≤ r*b := by
  have hm := Nat.mul_le_mul_right b (show k+1 ≤ r by omega)
  simp only [Nat.add_mul, Nat.one_mul] at hm ⊢
  omega

/-- Degree accounting for r simplex roots and r(b-1) residual roots. -/
theorem rootCount (r b : Nat) (hb : 1 ≤ b) : r+r*(b-1)=r*b := by
  calc
    r+r*(b-1) = r*(1+(b-1)) := by simp [Nat.mul_add]
    _ = r*b := congrArg (fun n : Nat => r*n) (by omega)

#print axioms floorOffset
#print axioms interlacedInterval
#print axioms weightedDiscrepancy
#print axioms gridParity
#print axioms nextParity
#print axioms finalParity
#print axioms gridInterval
#print axioms rootCount

end EqualBlock17
