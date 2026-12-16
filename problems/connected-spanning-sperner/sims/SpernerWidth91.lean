import Std

namespace Sperner91
set_option maxHeartbeats 0
set_option maxRecDepth 10000

/-- Coefficient product of factors (1+s*x). -/
def productCoef : List Nat → Nat → Nat
  | [], j => if j = 0 then 1 else 0
  | s::ss, j => productCoef ss j + (if j = 0 then 0 else s * productCoef ss (j-1))

/-- Contributions in which exactly one doubled side is severed. -/
def cutCoef : List (Nat × Nat) → Nat → Nat
  | [], _ => 0
  | (a,b)::ps, j =>
    a*b*productCoef (ps.map fun (u,v) => u+v) j + cutCoef ps j +
      (if j = 0 then 0 else (a+b)*cutCoef ps (j-1))

def closeAbsent (ps : List (Nat × Nat)) (j : Nat) : Nat :=
  productCoef (ps.map fun (u,v) => u+v) j +
    if j < 2 then 0 else cutCoef ps (j-2)

def closePresent (ps : List (Nat × Nat)) (c j : Nat) : Nat :=
  if j = 0 then 0 else c*productCoef (ps.map fun (u,v) => u+v) (j-1)

def original : List (Nat × Nat) := [(2,2),(2,3),(2,3),(2,3),(3,3)]
def second : List (Nat × Nat) := [(2,2),(2,2),(2,3),(3,3),(3,3)]

theorem original_counts :
  (List.range 7).map (closeAbsent original) = [1,25,280,1850,7607,17945,18300] ∧
  (List.range 7).map (closePresent original 1) = [0,1,25,249,1235,3050,3000] := by decide

theorem second_counts :
  (List.range 7).map (closeAbsent second) = [1,25,280,1850,7588,17760,17856] ∧
  (List.range 7).map (closePresent second 1) = [0,1,25,248,1220,2976,2880] := by decide

theorem productCoef_support (ss : List Nat) (j : Nat) (h : ss.length < j) : productCoef ss j = 0 := by
  induction ss generalizing j with
  | nil => simp [productCoef]; omega
  | cons s ss ih =>
    have h1 : ss.length < j := by simp at h; omega
    have h2 : ss.length < j-1 := by simp at h; omega
    simp [productCoef, ih j h1, ih (j-1) h2]

theorem cutCoef_support (ps : List (Nat × Nat)) (j : Nat) (h : ps.length ≤ j) : cutCoef ps j = 0 := by
  induction ps generalizing j with
  | nil => rfl
  | cons p ps ih =>
    rcases p with ⟨a,b⟩
    have h1 : ps.length < j := by simp at h; omega
    have h2 : ps.length ≤ j-1 := by omega
    have h3 : (ps.map fun (u,v) => u+v).length < j := by simpa using h1
    simp [cutCoef, productCoef_support _ _ h3, ih j (by omega), ih (j-1) h2]

theorem above_rank_zero (ps : List (Nat × Nat)) (c j : Nat) (h : ps.length + 1 < j) :
    closeAbsent ps j = 0 ∧ closePresent ps c j = 0 := by
  have h1 : (ps.map fun (u,v) => u+v).length < j := by simp; omega
  have h2 : (ps.map fun (u,v) => u+v).length < j-1 := by simp; omega
  have h3 : ps.length ≤ j-2 := by omega
  simp [closeAbsent, closePresent, productCoef_support _ _ h1, productCoef_support _ _ h2, cutCoef_support _ _ h3]

def sumL (xs : List (Nat × Nat)) := (xs.map Prod.fst).sum
def sumU (xs : List (Nat × Nat)) := (xs.map Prod.snd).sum
def sumMin (xs : List (Nat × Nat)) := (xs.map fun (l,u) => min l u).sum
def spare (xs : List (Nat × Nat)) := (xs.map fun (l,u) => u-l).sum
def deficit (xs : List (Nat × Nat)) := (xs.map fun (l,u) => l-u).sum

theorem split_sums (xs : List (Nat × Nat)) :
  sumL xs = sumMin xs + deficit xs ∧ sumU xs = sumMin xs + spare xs := by
  induction xs with
  | nil => simp [sumL,sumU,sumMin,deficit,spare]
  | cons x xs ih =>
    rcases x with ⟨l,u⟩
    simp [sumL,sumU,sumMin,deficit,spare] at ih ⊢
    omega

/-- The arithmetic of the exact top-two-rank matching formula. -/
theorem width_formula (xs : List (Nat × Nat)) (P : Nat) :
  P + sumL xs + sumU xs - (sumMin xs + min P (spare xs)) =
    P + sumL xs + (spare xs - P) ∧
  P + sumL xs + (spare xs - P) = max (P + sumL xs) (sumU xs + deficit xs) := by
  have h := split_sums xs
  omega

theorem nonsperner_criterion (xs : List (Nat × Nat)) (P : Nat) :
  P + sumL xs + (spare xs - P) > max (P + sumL xs) (sumU xs) ↔
  P < spare xs ∧ 0 < deficit xs := by
  have h := split_sums xs
  omega

-- Derive slices directly instead of trusting handwritten constants.
def upper (ps : List (Nat × Nat)) (i : Nat) : Nat :=
  let (a,b) := ps[i]!
  a*b*((ps.eraseIdx i).map fun (u,v) => u+v).prod

def lower (ps : List (Nat × Nat)) (i : Nat) : Nat :=
  let (a,b) := ps[i]!
  a*b*productCoef ((ps.eraseIdx i).map fun (u,v) => u+v) (ps.length-2)

def slices (ps : List (Nat × Nat)) (c : Nat) : List (Nat × Nat) :=
  ((List.range ps.length).map fun i => (lower ps i,upper ps i)) ++
  [(closePresent ps c ps.length, closePresent ps c (ps.length+1))]

theorem original_width_values :
  let xs := slices original 1
  spare xs = 3355 ∧ deficit xs = 50 ∧
  3000 + sumL xs + (spare xs - 3000) = 21350 ∧
  max (3000+sumL xs) (sumU xs) = 21300 := by decide

theorem second_width_values :
  let xs := slices second 1
  spare xs = 2976 ∧ deficit xs = 96 ∧
  2880 + sumL xs + (spare xs - 2880) = 20832 ∧
  max (2880+sumL xs) (sumU xs) = 20736 := by decide

/-- State codes of frontier partitions of three vertices, A,B,previous.
5 means a forbidden cycle; subsets of the three new edges are bit masks. -/
def transitions : List (List Nat) :=
  [[0,2,3,4,0,2,3,4], [1,4,4,5,1,4,4,5], [0,2,3,4,2,5,4,5],
   [0,2,3,4,3,4,5,5], [1,4,4,5,4,5,5,5]]

def partitions : List (List Nat) := [[0,1,2],[0,0,1],[0,1,0],[0,1,1],[0,0,0]]

def selected (m : Nat) := (List.range 3).filter fun i => m.testBit i
def partEq (p : List Nat) (i j : Nat) : Bool := p[i]! == p[j]!

def correctTransition (s m : Nat) : Bool :=
  let p := partitions[s]!
  let xs := selected m
  let cls := xs.map fun i => p[i]!
  let q := transitions[s]![m]!
  if cls.Nodup then
    q < 5 && (List.range 3).all (fun i => (List.range 3).all fun j =>
      let joined (v : Nat) := if v == 2 then true else cls.contains p[v]!
      let same := (joined i && joined j) || (i != 2 && j != 2 && partEq p i j) || i == j
      same == partEq partitions[q]! i j)
  else q == 5

theorem transition_table_valid : (List.range 5).all (fun s => (List.range 8).all (correctTransition s)) = true := by decide

def wt (a b d m : Nat) : Nat :=
  (if m.testBit 0 then a else 1) * (if m.testBit 1 then b else 1) * (if m.testBit 2 then d else 1)

def counts (m : Nat) : Nat := (selected m).length

def step (a b d : Nat) (state : List (List Nat)) : List (List Nat) :=
  (List.range 5).map fun t => (List.range 8).map fun j =>
    ((List.range 5).map fun s =>
      (((List.range 8).filter fun m => transitions[s]![m]! == t && counts m ≤ j).map
        fun m => wt a b d m * state[s]![j-counts m]!).sum).sum

def init (inc : Bool) : List (List Nat) :=
  (List.range 5).map fun s => (List.range 8).map fun j =>
    if inc then (if s == 1 && j == 1 then 1 else 0) else (if s == 0 && j == 0 then 1 else 0)

def ladder (inc : Bool) : List Nat :=
  let state := ([(3,2,0),(1,1,1),(3,1,1),(1,3,1),(1,1,1),(5,2,1)] : List (Nat × Nat × Nat)).foldl
    (fun s (a,b,d) => step a b d s) (init inc)
  (List.range 8).map fun j => (state.map fun p => p[j]!).sum

theorem ladder_counts : ladder false = [1,29,385,3087,16335,57233,122391,122500] ∧
    ladder true = [0,1,29,361,2489,10079,22831,22783] := by decide

theorem ladder_strict :
    (List.range 8).all (fun j => (ladder false)[j]! + (ladder true)[j]! < 145331) = true ∧
    (ladder false)[7]! + (ladder true)[6]! = 145331 := by decide

#print axioms original_counts
#print axioms second_counts
#print axioms above_rank_zero
#print axioms width_formula
#print axioms nonsperner_criterion
#print axioms original_width_values
#print axioms second_width_values
#print axioms transition_table_valid
#print axioms ladder_counts
#print axioms ladder_strict
end Sperner91
