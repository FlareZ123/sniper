import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace Ahlswede8Agent11

abbrev V := Fin 256
abbrev Coord := Fin 8

def vertices : List V := List.finRange 256
def coords : List Coord := List.finRange 8

-- Actual binary cube coordinates, with bit 0 as least significant.
def hdist (x y : V) : Nat := coords.countP (fun i => x.val.testBit i.val != y.val.testBit i.val)
def flip (x : V) (i : Coord) : V := Fin.ofNat 256 (x.val ^^^ (2 ^ i.val))
def Adj (x y : V) : Prop := ∃ i : Coord, y = flip x i

-- Three coordinate characters of F_2^3, hence all eight columns are distinct.
def rows : List V := [170,204,240]
def sourceSep (x : V) : Bool := rows.any (fun w => hdist x w == 4)
def sourceSize : Nat := (vertices.filter sourceSep).length
def sourceCap : Nat := (256-sourceSize)/8

-- All affine Boolean functions on F_2^3 (RM(1,3), the [8,4,4] code).
def centers : List V := [0,255,170,85,204,51,240,15,102,153,90,165,60,195,150,105]
def owner (x : V) : Option V := centers.find? (fun c => hdist x c <= 1)
def keep (x : V) : Bool := (owner x).isSome
def removed : List V := vertices.filter (fun x => !keep x)
def cell (c : V) : List V := vertices.filter (fun x => owner x == some c)

theorem source_size : sourceSize = 120 := by decide
theorem source_cap : sourceCap = 17 := by decide
theorem removal_size : removed.length = 112 := by decide

-- Enumerated over every vertex and each of its eight actual cube neighbors.
def safeEdge (x : V) (i : Coord) : Bool :=
  match owner x, owner (flip x i) with
  | some a, some b => a == b
  | _, _ => true

theorem all_edges_safe : vertices.all (fun x => coords.all (safeEdge x)) = true := by decide

theorem all_cell_sizes : centers.all (fun c => (cell c).length == 9) = true := by decide

theorem owner_center (x c : V) (h : owner x = some c) : c ∈ centers := by
  exact List.mem_of_find?_eq_some h

theorem owner_same_of_adj (x y a b : V) (hx : owner x = some a)
    (hy : owner y = some b) (h : Adj x y) : a = b := by
  obtain ⟨i, rfl⟩ := h
  have h1 := (List.all_eq_true.mp all_edges_safe) x (List.mem_finRange x)
  have h2 := (List.all_eq_true.mp h1) i (List.mem_finRange i)
  simpa [safeEdge, hx, hy] using h2

-- Reachability inside the induced graph on retained vertices.
inductive Reach : V → V → Prop where
  | refl (x : V) : keep x = true → Reach x x
  | step {x y z : V} : Reach x y → Adj y z → keep z = true → Reach x z

theorem keep_owner (x : V) (h : keep x = true) : ∃ c, owner x = some c := by
  cases he : owner x with
  | none => simp [keep, he] at h
  | some c => exact ⟨c,rfl⟩

theorem reach_same_owner {x y : V} (h : Reach x y) : ∃ c, owner x = some c ∧ owner y = some c := by
  induction h with
  | refl hx =>
    obtain ⟨c,hc⟩ := keep_owner _ hx
    exact ⟨c,hc,hc⟩
  | @step y z hxy hyz hz ih =>
    obtain ⟨c,hx,hy⟩ := ih
    obtain ⟨d,hd⟩ := keep_owner z hz
    have he := owner_same_of_adj y z c d hy hd hyz
    exact ⟨c,hx,by simpa [he] using hd⟩

theorem cell_size_of_owner (x c : V) (hx : owner x = some c) : (cell c).length = 9 := by
  have hh := (List.all_eq_true.mp all_cell_sizes) c (owner_center x c hx)
  simpa using hh

theorem reach_in_cell (x : V) (hx : keep x = true) :
    ∃ c, (cell c).length = 9 ∧ ∀ y, Reach x y → y ∈ cell c := by
  obtain ⟨c,hc⟩ := keep_owner x hx
  refine ⟨c,cell_size_of_owner x c hc,?_⟩
  intro y hy
  obtain ⟨d,hd,hdy⟩ := reach_same_owner hy
  have he : c = d := Option.some.inj (hc.symm.trans hd)
  subst d
  exact List.mem_filter.mpr ⟨List.mem_finRange y,by simp [hdy]⟩

-- A literal counterexample to the source claim, with strict component bound
-- even under the alternate convention using components of size <= sourceCap.
theorem counterexample :
    sourceSize = 120 ∧ sourceCap = 17 ∧ removed.length = 112 ∧
    removed.length < sourceSize ∧
    (∀ x, keep x = true → ∃ C : List V, C.length < sourceCap ∧ ∀ y, Reach x y → y ∈ C) := by
  refine ⟨source_size,source_cap,removal_size,by rw [removal_size,source_size]; decide,?_⟩
  intro x hx
  obtain ⟨c,hc,hmem⟩ := reach_in_cell x hx
  exact ⟨cell c,by rw [hc,source_cap]; decide,hmem⟩

#print axioms source_size
#print axioms source_cap
#print axioms removal_size
#print axioms all_edges_safe
#print axioms all_cell_sizes
#print axioms reach_in_cell
#print axioms counterexample
end Ahlswede8Agent11
