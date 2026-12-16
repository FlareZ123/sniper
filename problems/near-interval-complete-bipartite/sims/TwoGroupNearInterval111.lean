import Std
open Lean.Grind Std
namespace TwoGroupNearInterval111
set_option maxHeartbeats 600000
set_option linter.unusedSectionVars false

-- The exact residue lower bound forces d+1 extra colors when
-- m=2r+e with e>0 and d*e<=r.  Avoid division: use the integer inequality
-- that every valid coloring with excess s satisfies d*(m-r)<=s*r.
theorem lower_frontier (r d e s : Nat) (_hr : 0 < r) (hd : 0 < d)
    (he : 0 < e) (h : d*(r+e) ≤ s*r) : d+1 ≤ s := by
  have hp : 0 < d*e := Nat.mul_pos hd he
  by_cases hs : s ≤ d
  · have hmul := Nat.mul_le_mul_right r hs
    rw [Nat.mul_add] at h
    omega
  · omega

theorem target_residue_budget (r d e : Nat) (h : d*e ≤ r) :
    d*(r+e) ≤ (d+1)*r := by
  rw [Nat.mul_add, Nat.add_mul]
  omega

-- This is the exact last-level floor/carry identity, stated with the
-- Euclidean division witnesses.  q=r-d, 0<de<=r imply q*e=(e-1)r+(r-de).
theorem final_carry (r d e q : Nat) (_hr : 0 < r) (he : 0 < e)
    (hd : 0 < d) (hq : q+d=r) (h : d*e ≤ r) :
    q*e=(e-1)*r+(r-d*e) ∧ r-d*e<r := by
  have h1 : (e-1)+1=e := by omega
  have h2 := congrArg (fun z : Nat => z*e) hq
  rw [Nat.add_mul] at h2
  have h3 := congrArg (fun z : Nat => z*r) h1
  rw [Nat.add_mul] at h3
  simp at h3
  have h4 : 0<d*e := Nat.mul_pos hd he
  have heq : r*e=e*r := Nat.mul_comm ..
  omega

-- Per-color integer repair: ordinary group a=r+e initially carries r
-- A-incidences and the new extra group carries none at an overlap color.
-- Once hole counts HO+HE<=r are fixed, move delta=(HO-e)_+ to the extra;
-- simultaneously move delta in reverse at a different shared color.
theorem exchange_capacity (r e HO HE : Nat) (h : HO+HE≤r) :
    let delta := HO-e
    (r-delta)+HO ≤ r+e ∧ delta+HE≤r ∧
    delta≤r+e ∧ delta≤r ∧ (r-delta)+delta=r := by
  dsimp
  omega

theorem exchange_marginals (r delta : Nat) (h : delta≤r) :
    (r-delta)+delta=r ∧ delta+(r-delta)=r := by omega

-- First overlap has three colors.  The old initial group deletes r at
-- the last one; O deletes e,r at the first two; E deletes r-e at the first.
theorem first_overlap (r e : Nat) (h : e≤r) :
    e+(r-e)=r ∧ e+r=r+e ∧ (r-e)+e=r := by omega

-- The routed hole quota at a later overlap.  x and xp are consecutive
-- Euclidean remainders for adding e, and T is 2 plus the carry bit.
theorem overlap_quota (r e x xp carry : Nat) (h : x+e=xp+carry*r)
    (hx : xp≤r) : (r+e)+x+(r-xp)=(2+carry)*r := by
  rw [Nat.add_mul]
  omega

-- Exact abstract coordinates for the ordinary and extra blocks, checked
-- from the elementary offsets appearing in the proof.  The r-e relation
-- guarantees an actual integer allocation, not a fractional certificate.
theorem ordinary_block_fits (k d r m : Nat) (h : k+d≤r) (hm : r≤m) :
    k+d≤r ∧ r≤m ∧ m≤k+d+m+1 := by omega

theorem extra_swap_room (r d k T : Nat) (hr : d+k+1≤r)
    (hd : 2≤d) (hk : 1≤k) (ht : T≤3) :
    T≤r ∧ T≤k+d+1 := by omega

theorem first_swap_room (r d : Nat) (hr : d+1≤r) (hd : 2≤d) :
    3≤r ∧ 2≤d ∧ 3≤d+1 := by omega

-- A group of b columns has L=m+1 slots per color-window copy.  Exactly b
-- holes and r*b A-incidences leave (m-r)*b B-incidences.
theorem group_total (r m b A B : Nat) (hr : r≤m)
    (hA : A=r*b) (h : A+B+b=(m+1)*b) : B=(m-r)*b := by
  rw [Nat.add_mul] at h
  simp at h
  have hsum : m-r+r=m := by omega
  have hmul := congrArg (fun z : Nat => z*b) hsum
  rw [Nat.add_mul] at hmul
  omega

-- At a central color, r A-incidences and total degree at most m bound
-- B by m-r.  At the initial boundary, total=r forces B=0.
theorem color_total (r m A B : Nat) (hA : A=r) (h : A+B≤m) : B≤m-r := by omega

theorem early_boundary (r A B : Nat) (hA : A=r) (h : A+B≤r) : B=0 := by omega

#print axioms lower_frontier
#print axioms target_residue_budget
#print axioms final_carry
#print axioms exchange_capacity
#print axioms exchange_marginals
#print axioms first_overlap
#print axioms overlap_quota
#print axioms ordinary_block_fits
#print axioms extra_swap_room
#print axioms first_swap_room
#print axioms group_total
#print axioms color_total
#print axioms early_boundary
end TwoGroupNearInterval111
