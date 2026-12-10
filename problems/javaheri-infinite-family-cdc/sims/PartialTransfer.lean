import Std

/-! Finite certificate for the width-three all-selected annular model.
A state is a sorted list of pair IDs 0=01, 1=02, 2=12. Multiplicity is
allowed, because two open paths may use the same pair of frontier edges.
The analytic graph-to-state correspondence is in the companion manuscript. -/
namespace PartialTransfer
set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev State := List Nat

def full : State := [0,1,2]
def pairs : Nat → Nat × Nat
  | 0 => (0,1)
  | 1 => (0,2)
  | _ => (1,2)
def code (a b : Nat) : Nat := if a+b == 1 then 0 else if a+b == 2 then 1 else 2
def outs (I : List Nat) : List Nat := (List.range 6).filter (fun x => !I.contains x)
def neighbor (a : Nat) (forward : Bool) : Nat := (a + (if forward then 1 else 5)) % 6
def edgeId (a : Nat) (forward : Bool) : Nat := if forward then a else (a+5)%6

def assign (I O : List Nat) (shift p : Nat) (u v : Bool) : Option (List Nat × State) :=
  let (i,j) := pairs p
  let a := I[i]!
  let b := I[j]!
  let x := neighbor a u
  let y := neighbor b v
  if x == b && y == a then some ([edgeId a u], [])
  else if O.contains x && O.contains y && x != y then
    some ([edgeId a u, edgeId b v], [code ((O.idxOf x+shift)%3) ((O.idxOf y+shift)%3)])
  else none

def choices (I O : List Nat) (shift p : Nat) : List (List Nat × State) :=
  [false,true].flatMap (fun u => [false,true].filterMap (fun v => assign I O shift p u v))

def aux (I O : List Nat) (shift : Nat) : State → List Nat → List State
  | [], _ => [[]]
  | p :: ps, used =>
    (choices I O shift p).flatMap (fun (es, result) =>
      if es.any (fun e => used.contains e) then []
      else (aux I O shift ps (es ++ used)).map (fun tail => result ++ tail))

def canonical (s : State) : State :=
  (s.filter (· == 0)) ++ (s.filter (· == 1)) ++ (s.filter (· == 2))
def step (I : List Nat) (shift : Nat) (s : State) : List State :=
  ((aux I (outs I) shift s []).map canonical).eraseDups

def grow (I : List Nat) (shift : Nat) (ss : List State) : List State :=
  (ss ++ ss.flatMap (step I shift)).eraseDups

def reach (I : List Nat) (shift : Nat) : Nat → List State
  | 0 => [full]
  | n+1 => grow I shift (reach I shift n)

def closedCheck (I : List Nat) (shift : Nat) (ss : List State) : Bool :=
  ss.all (fun s => (step I shift s).all (fun t => ss.contains t))

def inputs : List (List Nat × Nat) :=
  (List.range 6).flatMap (fun a => (List.range 6).flatMap (fun b =>
    (List.range 6).flatMap (fun c => if a < b && b < c then
      (List.range 3).map (fun k => ([a,b,c], k)) else [])))

def clustered (I : List Nat) : Bool :=
  let a := I[0]!; let b := I[1]!; let c := I[2]!
  ((b-a == 1 && c-b == 1) || (c-b == 1 && a+6-c == 1) ||
    (a+6-c == 1 && b-a == 1))
def alternating (I : List Nat) : Bool := I == [0,2,4] || I == [1,3,5]

-- A closed finite invariant is a proof of failure at every finite length,
-- not merely a bounded search.  `Path` uses exactly the computed step relation.
inductive Path (I : List Nat) (shift : Nat) : State → State → Prop where
  | refl (s) : Path I shift s s
  | next {s t u} : Path I shift s t → u ∈ step I shift t → Path I shift s u

theorem closed_sound {I : List Nat} {shift : Nat} {ss : List State}
    (hc : closedCheck I shift ss = true) {s t : State}
    (hs : s ∈ ss) (ht : t ∈ step I shift s) : t ∈ ss := by
  unfold closedCheck at hc
  have h := List.all_eq_true.mp hc s hs
  have h' := List.all_eq_true.mp h t ht
  exact List.contains_iff_mem.mp h'

theorem path_stays {I : List Nat} {shift : Nat} {ss : List State}
    (hc : closedCheck I shift ss = true) {s t : State}
    (hs : s ∈ ss) (h : Path I shift s t) : t ∈ ss := by
  induction h with
  | refl => exact hs
  | next _ ht ih => exact closed_sound hc ih ht

theorem input_count : inputs.length = 60 := by decide

theorem negative_of_closed (I : List Nat) (shift : Nat) (ss : List State)
    (hc : closedCheck I shift ss = true) (hi : full ∈ ss) (hn : [] ∉ ss) :
    ¬ Path I shift full [] := by
  intro h
  exact hn (path_stays hc hi h)

structure CertifiedCase where
  I : List Nat
  shift : Nat
  positive : Bool
  cert : if positive then Path I shift full [] else ¬ Path I shift full []

theorem path_trans {I : List Nat} {shift : Nat} {s t u : State}
    (h : Path I shift s t) (k : Path I shift t u) : Path I shift s u := by
  induction k with
  | refl => exact h
  | next _ ht ih => exact Path.next ih ht

def traceCheck (I : List Nat) (shift : Nat) : State -> List State -> Bool
  | s, [] => s == []
  | s, t :: ts => (step I shift s).contains t && traceCheck I shift t ts

theorem trace_sound {I : List Nat} {shift : Nat} {s : State} {ts : List State}
    (h : traceCheck I shift s ts = true) : Path I shift s [] := by
  induction ts generalizing s with
  | nil =>
    have hs : s = [] := by simpa [traceCheck] using h
    subst s
    exact Path.refl []
  | cons t ts ih =>
    have hh : (step I shift s).contains t = true ∧ traceCheck I shift t ts = true := by simpa [traceCheck] using h
    have ht : t ∈ step I shift s := List.contains_iff_mem.mp hh.1
    exact path_trans (Path.next (Path.refl s) ht) (ih hh.2)

def yes (I : List Nat) (shift : Nat) (ts : List State)
    (h : traceCheck I shift full ts = true) : CertifiedCase :=
  ⟨I,shift,true,trace_sound h⟩

def no (I : List Nat) (shift : Nat) (ss : List State)
    (hc : closedCheck I shift ss = true) (hi : full ∈ ss) (hn : [] ∉ ss) : CertifiedCase :=
  ⟨I,shift,false,negative_of_closed I shift ss hc hi hn⟩

def cases : List CertifiedCase := [
  no [0,1,2] 0 [[1],[0,1,2]] (by decide) (by decide) (by decide),
  yes [0,1,2] 1 [[0],[]] (by decide),
  yes [0,1,2] 2 [[2],[]] (by decide),
  yes [0,1,3] 0 [[0,1],[2],[0],[]] (by decide),
  no [0,1,3] 1 [[2],[0,2],[0,1,2]] (by decide) (by decide) (by decide),
  no [0,1,3] 2 [[1,2],[0,1,2]] (by decide) (by decide) (by decide),
  no [0,1,4] 0 [[1,2],[0,1,2]] (by decide) (by decide) (by decide),
  no [0,1,4] 1 [[1],[0,1],[0,1,2]] (by decide) (by decide) (by decide),
  yes [0,1,4] 2 [[0,2],[1],[0],[]] (by decide),
  yes [0,1,5] 0 [[1],[]] (by decide),
  yes [0,1,5] 1 [[0],[]] (by decide),
  no [0,1,5] 2 [[2],[0,1,2]] (by decide) (by decide) (by decide),
  no [0,2,3] 0 [[0,1],[0,1,2]] (by decide) (by decide) (by decide),
  no [0,2,3] 1 [[0],[0,2],[0,1,2]] (by decide) (by decide) (by decide),
  yes [0,2,3] 2 [[1,2],[0],[2],[]] (by decide),
  no [0,2,4] 0 [[0,1,2]] (by decide) (by decide) (by decide),
  no [0,2,4] 1 [[0,1,2]] (by decide) (by decide) (by decide),
  no [0,2,4] 2 [[0,1,2]] (by decide) (by decide) (by decide),
  no [0,2,5] 0 [[0],[0,1],[0,1,2]] (by decide) (by decide) (by decide),
  no [0,2,5] 1 [[0,2],[0,1,2]] (by decide) (by decide) (by decide),
  yes [0,2,5] 2 [[1,2],[0],[1],[]] (by decide),
  no [0,3,4] 0 [[1],[1,2],[0,1,2]] (by decide) (by decide) (by decide),
  no [0,3,4] 1 [[0,1],[0,1,2]] (by decide) (by decide) (by decide),
  yes [0,3,4] 2 [[0,2],[1],[2],[]] (by decide),
  no [0,3,5] 0 [[2],[1,2],[0,1,2]] (by decide) (by decide) (by decide),
  yes [0,3,5] 1 [[0,1],[2],[1],[]] (by decide),
  no [0,3,5] 2 [[0,2],[0,1,2]] (by decide) (by decide) (by decide),
  yes [0,4,5] 0 [[1],[]] (by decide),
  no [0,4,5] 1 [[0],[0,1,2]] (by decide) (by decide) (by decide),
  yes [0,4,5] 2 [[2],[]] (by decide),
  yes [1,2,3] 0 [[0],[]] (by decide),
  yes [1,2,3] 1 [[2],[]] (by decide),
  no [1,2,3] 2 [[1],[0,1,2]] (by decide) (by decide) (by decide),
  no [1,2,4] 0 [[2],[0,2],[0,1,2]] (by decide) (by decide) (by decide),
  no [1,2,4] 1 [[1,2],[0,1,2]] (by decide) (by decide) (by decide),
  yes [1,2,4] 2 [[0,1],[2],[0],[]] (by decide),
  no [1,2,5] 0 [[1],[0,1],[0,1,2]] (by decide) (by decide) (by decide),
  yes [1,2,5] 1 [[0,2],[1],[0],[]] (by decide),
  no [1,2,5] 2 [[1,2],[0,1,2]] (by decide) (by decide) (by decide),
  no [1,3,4] 0 [[0],[0,2],[0,1,2]] (by decide) (by decide) (by decide),
  yes [1,3,4] 1 [[1,2],[0],[2],[]] (by decide),
  no [1,3,4] 2 [[0,1],[0,1,2]] (by decide) (by decide) (by decide),
  no [1,3,5] 0 [[0,1,2]] (by decide) (by decide) (by decide),
  no [1,3,5] 1 [[0,1,2]] (by decide) (by decide) (by decide),
  no [1,3,5] 2 [[0,1,2]] (by decide) (by decide) (by decide),
  no [1,4,5] 0 [[0,1],[0,1,2]] (by decide) (by decide) (by decide),
  yes [1,4,5] 1 [[0,2],[1],[2],[]] (by decide),
  no [1,4,5] 2 [[1],[1,2],[0,1,2]] (by decide) (by decide) (by decide),
  yes [2,3,4] 0 [[2],[]] (by decide),
  no [2,3,4] 1 [[1],[0,1,2]] (by decide) (by decide) (by decide),
  yes [2,3,4] 2 [[0],[]] (by decide),
  no [2,3,5] 0 [[1,2],[0,1,2]] (by decide) (by decide) (by decide),
  yes [2,3,5] 1 [[0,1],[2],[0],[]] (by decide),
  no [2,3,5] 2 [[2],[0,2],[0,1,2]] (by decide) (by decide) (by decide),
  yes [2,4,5] 0 [[1,2],[0],[2],[]] (by decide),
  no [2,4,5] 1 [[0,1],[0,1,2]] (by decide) (by decide) (by decide),
  no [2,4,5] 2 [[0],[0,2],[0,1,2]] (by decide) (by decide) (by decide),
  no [3,4,5] 0 [[1],[0,1,2]] (by decide) (by decide) (by decide),
  yes [3,4,5] 1 [[0],[]] (by decide),
  yes [3,4,5] 2 [[2],[]] (by decide)]

theorem coverage : cases.map (fun x => (x.I,x.shift)) = inputs := by decide

theorem total_positive : (cases.filter (·.positive)).length = 24 := by decide

theorem clustered_positive : (cases.filter (fun x => x.positive && clustered x.I)).length = 12 := by decide

theorem alternating_positive : (cases.filter (fun x => x.positive && alternating x.I)).length = 0 := by decide

def triples : List (List Nat) := (inputs.map Prod.fst).eraseDups
theorem per_triple_count : triples.all (fun I =>
    (cases.filter (fun x => x.I == I && x.positive)).length ==
      (if alternating I then 0 else if clustered I then 2 else 1)) = true := by decide

theorem case_sound (x : CertifiedCase) : Path x.I x.shift full [] ↔ x.positive = true := by
  cases x with
  | mk I shift positive cert =>
    cases positive <;> simpa using cert

theorem all_inputs_certified (I : List Nat) (shift : Nat) (h : (I,shift) ∈ inputs) :
    ∃ x ∈ cases, x.I = I ∧ x.shift = shift ∧ (Path I shift full [] ↔ x.positive = true) := by
  rw [← coverage] at h
  obtain ⟨x,hx,he⟩ := List.mem_map.mp h
  have hi : x.I = I := congrArg Prod.fst he
  have hs : x.shift = shift := congrArg Prod.snd he
  exact ⟨x,hx,hi,hs,by simpa only [hi,hs] using case_sound x⟩

theorem mixed_exact_trace :
  [0,1] ∈ step [0,1,3] 0 full ∧
  [2] ∈ step [0,1,3] 0 [0,1] ∧
  [0] ∈ step [0,1,3] 0 [2] ∧
  [] ∈ step [0,1,3] 0 [0] := by decide

theorem mixed_min_four : !(reach [0,1,3] 0 3).contains [] = true := by decide

-- Track identity of the old paths before forgetting labels.  This gives
-- the unique full-input transfer of the mixed representative.
def labeledAux (I O : List Nat) (shift : Nat) : State -> List Nat -> List (List State)
  | [], _ => [[]]
  | p :: ps, used =>
    (choices I O shift p).flatMap (fun (es, result) =>
      if es.any (fun e => used.contains e) then []
      else (labeledAux I O shift ps (es ++ used)).map (fun tail => result :: tail))

theorem mixed_forced_full_map :
  labeledAux [0,1,3] [2,4,5] 0 full [] = [[[],[1],[0]]] := by decide

#print axioms mixed_forced_full_map
#print axioms negative_of_closed
#print axioms cases
#print axioms coverage
#print axioms total_positive
#print axioms clustered_positive
#print axioms alternating_positive
#print axioms per_triple_count
#print axioms all_inputs_certified
#print axioms mixed_exact_trace
#print axioms mixed_min_four
end PartialTransfer
