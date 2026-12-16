import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CheegerEquality57

/-- Minimum cut contribution from a two-block P type given r selected
    blocks and q selected incident Q types, allowing any special block. -/
def localCut (r q : Nat) : Nat :=
  if r == 0 then q
  else if r == 2 then 3-q
  else if q == 0 || q == 3 then 3 else 2

/-- Actual block split: special Q at position f, first block serves the
    other two Q's. p0,p1 are selected-block indicators. -/
def dist (a b : Nat) : Nat := (a-b)+(b-a)
def bit (m i : Nat) : Nat := (m / 2^i) % 2
def qCount (m : Nat) : Nat := bit m 0 + bit m 1 + bit m 2

def actualLocal (m f p0 p1 : Nat) : Nat :=
  2 * dist p0 p1 +
  dist (bit m 0) (if f == 0 then p1 else p0) +
  dist (bit m 1) (if f == 1 then p1 else p0) +
  dist (bit m 2) (if f == 2 then p1 else p0)

theorem local_sound : ∀ (m : Fin 8) (f : Fin 3) (p0 p1 : Fin 2),
    localCut (p0.val+p1.val) (qCount m.val) ≤ actualLocal m.val f.val p0.val p1.val := by decide

/-- Q edges in order 01,02,03,12,13,23. -/
def q0 (m : Nat) := bit m 0 + bit m 1 + bit m 2
def q1 (m : Nat) := bit m 0 + bit m 3 + bit m 4
def q2 (m : Nat) := bit m 1 + bit m 3 + bit m 5
def q3 (m : Nat) := bit m 2 + bit m 4 + bit m 5
def qTotal (m : Nat) := bit m 0 + bit m 1 + bit m 2 + bit m 3 + bit m 4 + bit m 5

def r0 (r : Nat) := r % 3
def r1 (r : Nat) := (r / 3) % 3
def r2 (r : Nat) := (r / 9) % 3
def r3 (r : Nat) := (r / 27) % 3

def profileSize (m r z : Nat) := qTotal m + r0 r + r1 r + r2 r + r3 r + z
def profileCut (m r z : Nat) :=
  localCut (r0 r) (q0 m) + localCut (r1 r) (q1 m) +
  localCut (r2 r) (q2 m) + localCut (r3 r) (q3 m) +
  (if z == 0 then qTotal m else 6 - qTotal m)

/-- The complete binary cut statement, for every Q subset and all P
    block cardinalities, not a symmetry sample. -/
def profileOK (m r z : Nat) : Prop := profileSize m r z ≤ 7 →
  profileSize m r z ≤ profileCut m r z ∧ 6*z ≤ profileCut m r z

instance (m r z : Nat) : Decidable (profileOK m r z) := by unfold profileOK; infer_instance

def rowOK (m : Nat) : Bool := (List.range 81).all fun r => (List.range 2).all fun z => decide (profileOK m r z)

def allOK : Bool := (List.range 64).all rowOK

theorem all_checked : allOK = true := by decide

theorem binary_profiles (m : Fin 64) (r : Fin 81) (z : Fin 2) : profileOK m.val r.val z.val := by
  have hm := List.all_eq_true.mp all_checked m.val (List.mem_range.mpr m.isLt)
  have hr := List.all_eq_true.mp hm r.val (List.mem_range.mpr r.isLt)
  have hz := List.all_eq_true.mp hr z.val (List.mem_range.mpr z.isLt)
  exact of_decide_eq_true hz

#print axioms local_sound
#print axioms all_checked
#print axioms binary_profiles
end CheegerEquality57
