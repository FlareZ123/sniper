import Std.Tactic.BVDecide

/-! Half-trilobite local finite certificate.
    Vertices p_i = 0..2, q_i = 3..5, r_i = 6..8, a = 9, b = 10,
    twins = 11,12. External neighbor selections are the 3 bits of e.
    All population counts and adjusted weights fit in unsigned 6 bits.
    Lean 4.36.0-rc2: bv_decide and native_decide report native-computation
    axioms; this is NOT an axiom-free kernel-only formalization.
-/
namespace HalfTrilobite
abbrev Sel := BitVec 13
abbrev Ext := BitVec 3
abbrev Count := BitVec 6

def ports (s : Sel) : Ext := s.truncate 3
def weight (s : Sel) : Count := s.cpop.truncate 6
def count (e : Ext) : Count := e.cpop.zeroExtend 6
def bit (s : Sel) (i : Nat) : Count := (BitVec.ofBool (s.getLsbD i)).zeroExtend 6
def eb (e : Ext) (i : Nat) : Count := (BitVec.ofBool (e.getLsbD i)).zeroExtend 6
def domOK (s : Sel) (e : Ext) : Bool :=
  (bit s 3 + bit s 9 + eb e 0 >= 1 + bit s 0) &&
  (bit s 4 + bit s 9 + eb e 1 >= 1 + bit s 1) &&
  (bit s 5 + bit s 9 + eb e 2 >= 1 + bit s 2) &&
  (bit s 0 + bit s 6 + bit s 10 >= 1 + bit s 3) &&
  (bit s 1 + bit s 7 + bit s 10 >= 1 + bit s 4) &&
  (bit s 2 + bit s 8 + bit s 10 >= 1 + bit s 5) &&
  (bit s 3 + bit s 11 + bit s 12 >= 1 + bit s 6) &&
  (bit s 4 + bit s 11 + bit s 12 >= 1 + bit s 7) &&
  (bit s 5 + bit s 11 + bit s 12 >= 1 + bit s 8) &&
  (bit s 0 + bit s 1 + bit s 2 >= 1 + bit s 9) &&
  (bit s 3 + bit s 4 + bit s 5 >= 1 + bit s 10) &&
  (bit s 6 + bit s 7 + bit s 8 >= 1 + bit s 11) &&
  (bit s 6 + bit s 7 + bit s 8 >= 1 + bit s 12)
def cycleOK (s : Sel) (e : Ext) : Bool :=
  (!s.getLsbD 0 || (bit s 3 + bit s 9 + eb e 0 == 2)) &&
  (!s.getLsbD 1 || (bit s 4 + bit s 9 + eb e 1 == 2)) &&
  (!s.getLsbD 2 || (bit s 5 + bit s 9 + eb e 2 == 2)) &&
  (!s.getLsbD 3 || (bit s 0 + bit s 6 + bit s 10 == 2)) &&
  (!s.getLsbD 4 || (bit s 1 + bit s 7 + bit s 10 == 2)) &&
  (!s.getLsbD 5 || (bit s 2 + bit s 8 + bit s 10 == 2)) &&
  (!s.getLsbD 6 || (bit s 3 + bit s 11 + bit s 12 == 2)) &&
  (!s.getLsbD 7 || (bit s 4 + bit s 11 + bit s 12 == 2)) &&
  (!s.getLsbD 8 || (bit s 5 + bit s 11 + bit s 12 == 2)) &&
  (!s.getLsbD 9 || (bit s 0 + bit s 1 + bit s 2 == 2)) &&
  (!s.getLsbD 10 || (bit s 3 + bit s 4 + bit s 5 == 2)) &&
  (!s.getLsbD 11 || (bit s 6 + bit s 7 + bit s 8 == 2)) &&
  (!s.getLsbD 12 || (bit s 6 + bit s 7 + bit s 8 == 2))
def adj (s : Sel) (e : Ext) : Count := 2 * weight s + count e - count (ports s)
def tightPattern (p e : Ext) : Bool :=
  count (p &&& e) == 1 && count (p ||| e) == 2 && count (p ^^^ e) == 1

def cycleBound (p e : Ext) : Count :=
  if count (p &&& e) == 0 && count (p &&& ~~~e) == 0 then 6
  else if count (p &&& e) == 0 && count (p &&& ~~~e) == 2 then 8
  else if count (p &&& e) == 2 && count (p &&& ~~~e) == 0 then 7
  else 0

set_option maxHeartbeats 0 in
 theorem dom_lower (s : Sel) (e : Ext) (h : domOK s e = true) :
  15 <= adj s e := by
  unfold domOK adj weight count ports bit eb at *
  bv_decide

set_option maxHeartbeats 0 in
 theorem dom_eq_pattern (s : Sel) (e : Ext) (h : domOK s e = true)
  (hEq : adj s e = 15) : tightPattern (ports s) e = true := by
  unfold tightPattern
  unfold domOK adj weight count ports bit eb at *
  bv_decide

set_option maxHeartbeats 0 in
 theorem cycle_upper (s : Sel) (e : Ext) (h : cycleOK s e = true) :
  cycleBound (ports s) e != 0 && weight s <= cycleBound (ports s) e := by
  unfold cycleOK cycleBound weight count ports bit eb at *
  bv_decide

#print axioms dom_lower
#print axioms dom_eq_pattern
#print axioms cycle_upper

def cycleWitness (p e : Ext) : Sel := BitVec.ofNat 13 (#[3288, 3288, 3288, 3288, 3288, 3288, 3288, 3288, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2779, 0, 0, 2267, 2779, 0, 0, 2267, 0, 0, 0, 0, 0, 0, 0, 0, 2925, 0, 2925, 0, 0, 2413, 0, 2413, 2998, 2998, 0, 0, 0, 0, 2486, 2486, 0, 0, 0, 0, 0, 0, 0, 0][(p.toNat)*8+e.toNat]!)
def domWitness (p e : Ext) : Sel := BitVec.ofNat 13 (#[0, 0, 0, 0, 0, 0, 0, 0, 0, 3513, 0, 3433, 0, 3289, 0, 3289, 0, 0, 3450, 3506, 0, 0, 3290, 3290, 3803, 7059, 6987, 6987, 3803, 7059, 6987, 3291, 0, 0, 0, 0, 3324, 3508, 3436, 3436, 3949, 7077, 3949, 7077, 6861, 6861, 6861, 3437, 4022, 4022, 7014, 7014, 6870, 6870, 6870, 3510, 3071, 2999, 2927, 2927, 2783, 2783, 2783, 2783][(p.toNat)*8+e.toNat]!)

theorem cycle_witness : ∀ (p e : Ext), cycleBound p e ≠ 0 →
  let s := cycleWitness p e
  ports s = p ∧ cycleOK s e = true ∧ weight s = cycleBound p e := by native_decide

theorem dom_witness : ∀ (p e : Ext), tightPattern p e = true →
  let s := domWitness p e
  ports s = p ∧ domOK s e = true ∧ adj s e = 15 := by native_decide

theorem defect_witness : ∀ (p e : Ext), count (p &&& e) = 2 → count (p ^^^ e) = 1 →
  let s := domWitness p e
  ports s = p ∧ domOK s e = true ∧ adj s e ≤ 17 := by native_decide
#print axioms cycle_witness
#print axioms dom_witness
#print axioms defect_witness
end HalfTrilobite
