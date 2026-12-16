import Std

namespace DaviesPairs61

def colors : List Nat := [1,2,3]

def valid (x : Nat) : Bool := x ∈ colors

theorem two_lists_intersect : colors.all (fun a => colors.all (fun b =>
  colors.all (fun c => colors.all (fun d =>
    if a != b && c != d then colors.any (fun x => (x == a || x == b) && (x == c || x == d)) else true)))) = true := by decide

theorem list_avoids_fixed : colors.all (fun a => colors.all (fun b => colors.all (fun f =>
  if a != b then [a,b].any (· != f) else true))) = true := by decide

theorem two_step_path : colors.all (fun a => colors.all (fun b =>
  colors.any (fun c => c != a && c != b))) = true := by decide

/-- A proper colour walk with exactly n edges and prescribed endpoints. -/
def Walk : Nat → Nat → Nat → Prop
  | 0, a, b => a = b
  | n+1, a, b => ∃ c, c ∈ colors ∧ a ≠ c ∧ Walk n c b

private theorem choose_other {a : Nat} (ha : a ∈ colors) : ∃ c, c ∈ colors ∧ a ≠ c := by
  simp [colors] at ha
  rcases ha with rfl | rfl | rfl
  · exact ⟨2, by decide, by decide⟩
  · exact ⟨1, by decide, by decide⟩
  · exact ⟨1, by decide, by decide⟩

private theorem choose_third {a b : Nat} (ha : a ∈ colors) (hb : b ∈ colors) :
    ∃ c, c ∈ colors ∧ a ≠ c ∧ c ≠ b := by
  simp [colors] at ha hb
  rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;>
    first | exact ⟨1, by decide, by decide, by decide⟩ | exact ⟨2, by decide, by decide, by decide⟩ | exact ⟨3, by decide, by decide, by decide⟩

theorem arbitrary_endpoints_ge_two (n : Nat) (a b : Nat) (ha : a ∈ colors) (hb : b ∈ colors) :
    Walk (n+2) a b := by
  induction n generalizing a with
  | zero =>
    obtain ⟨c,hc,hac,hcb⟩ := choose_third ha hb
    exact ⟨c,hc,hac,b,hb,hcb,rfl⟩
  | succ n ih =>
    obtain ⟨c,hc,hac⟩ := choose_other ha
    exact ⟨c,hc,hac,ih c hc⟩

-- Seven-port irreducible mixed atom, with parent-pair parallel closure edges.
def ports : List (List Nat) := [[0,1,2],[0,3,4],[1,3,5],[6,2,5],[6,4,7],[4,5,7],[7,3,2]]
def groups : List (List Nat) := (List.range 8).map fun g =>
  (List.range 7).filter fun p => (ports[p]!).contains g

def cutWidth (m : Nat) : Nat := (groups.filter fun ps =>
  ps.any (fun p => m.testBit p) && ps.any (fun p => !m.testBit p)).length

theorem mixed_irreducible : ports.all (fun ps => ps.length == 3 && ps.Nodup) = true ∧
  groups.map List.length = [2,2,3,3,3,3,2,3] ∧
  (List.range 64).all (fun m => let k := ((List.range 7).filter fun p => m.testBit p).length
    if 2 ≤ k && k ≤ 5 then 4 ≤ cutWidth m else true) = true := by decide

def witness : List (List Nat) := [[1,1],[2,2],[3,1,2],[1,2,3],[1,2,3],[1,3,2],[1,1],[1,3,2]]
def label (g p : Nat) : Nat := witness[g]![(groups[g]!).idxOf p]!
def tupleAt (p : Nat) : List Nat := (ports[p]!).map fun g => label g p

theorem mixed_label_witness : (List.range 7).map tupleAt =
  [[1,2,3],[1,1,1],[2,2,1],[1,1,3],[1,2,1],[3,2,3],[2,3,2]] ∧
  witness.all (fun cs => cs.all valid && cs.foldl (· ^^^ ·) 0 == 0) = true := by decide

-- q3 preferred pair 0,2, actual repeat 0,1. q4 preferred pair 0,1,
-- actual repeat 0,2. The selected rows differ on internal pair group 6.
def line3 : List Nat := [2,3,1]
def line4 : List Nat := [3,1,2]
theorem pair_mismatch : line3[0]! != line4[0]! ∧
  line3.foldl (· ^^^ ·) 0 == 0 ∧ line4.foldl (· ^^^ ·) 0 == 0 := by decide

-- Canonical relabelling for q3 is actual 1->1, 3->2, 2->3.
def norm3 (v : Nat) : Nat := if v == 2 then 3 else if v == 3 then 2 else v
theorem chosen_line_masks :
  (2049 : Nat).testBit (norm3 line3[0]! + 4*norm3 line3[1]!) = true ∧
  (129 : Nat).testBit (line4[0]! + 4*line4[1]!) = true := by decide

#print axioms chosen_line_masks
#print axioms two_lists_intersect
#print axioms list_avoids_fixed
#print axioms two_step_path
#print axioms arbitrary_endpoints_ge_two
#print axioms mixed_irreducible
#print axioms mixed_label_witness
#print axioms pair_mismatch
end DaviesPairs61
