import Std

namespace PrescribedPrism

inductive Edge where
  | t01 | t12 | t20 | b01 | b12 | b20 | s0 | s1 | s2
  deriving DecidableEq, Repr

open Edge
abbrev Matching := Edge → Bool

def val (m : Matching) (e : Edge) : Nat := if m e then 1 else 0

def Perfect (m : Matching) : Prop :=
  val m t01 + val m t20 + val m s0 = 1 ∧
  val m t01 + val m t12 + val m s1 = 1 ∧
  val m t12 + val m t20 + val m s2 = 1 ∧
  val m b01 + val m b20 + val m s0 = 1 ∧
  val m b01 + val m b12 + val m s1 = 1 ∧
  val m b12 + val m b20 + val m s2 = 1

def spokes : Matching
  | s0 | s1 | s2 => true
  | _ => false

def spokeCount (m : Matching) : Nat := val m s0 + val m s1 + val m s2

def coverCount (ms : Fin 6 → Matching) (e : Edge) : Nat :=
  val (ms 0) e + val (ms 1) e + val (ms 2) e +
  val (ms 3) e + val (ms 4) e + val (ms 5) e

def Fulkerson (ms : Fin 6 → Matching) : Prop :=
  (∀ i, Perfect (ms i)) ∧ ∀ e, coverCount ms e = 2

theorem spokes_perfect : Perfect spokes := by simp [Perfect, val, spokes]

theorem every_matching_crosses (m : Matching) (h : Perfect m) : 1 ≤ spokeCount m := by
  rcases h with ⟨h0,h1,h2,_,_,_⟩
  unfold spokeCount
  omega

theorem spoke_matching_not_in_cover (ms : Fin 6 → Matching) (h : Fulkerson ms) :
    ∀ i, ms i ≠ spokes := by
  rcases h with ⟨hp,hc⟩
  have p0 := every_matching_crosses (ms 0) (hp 0)
  have p1 := every_matching_crosses (ms 1) (hp 1)
  have p2 := every_matching_crosses (ms 2) (hp 2)
  have p3 := every_matching_crosses (ms 3) (hp 3)
  have p4 := every_matching_crosses (ms 4) (hp 4)
  have p5 := every_matching_crosses (ms 5) (hp 5)
  have c0 := hc s0
  have c1 := hc s1
  have c2 := hc s2
  unfold coverCount at c0 c1 c2
  have sumEq : spokeCount (ms 0) + spokeCount (ms 1) + spokeCount (ms 2) +
      spokeCount (ms 3) + spokeCount (ms 4) + spokeCount (ms 5) = 6 := by
    unfold spokeCount
    omega
  have allOne : ∀ i : Fin 6, spokeCount (ms i) = 1 := by
    intro i
    have hv : i.val = 0 ∨ i.val = 1 ∨ i.val = 2 ∨ i.val = 3 ∨ i.val = 4 ∨ i.val = 5 := by omega
    rcases hv with hv|hv|hv|hv|hv|hv
    · have h : i = 0 := Fin.ext hv
      rw [h]; omega
    · have h : i = 1 := Fin.ext hv
      rw [h]; omega
    · have h : i = 2 := Fin.ext hv
      rw [h]; omega
    · have h : i = 3 := Fin.ext hv
      rw [h]; omega
    · have h : i = 4 := Fin.ext hv
      rw [h]; omega
    · have h : i = 5 := Fin.ext hv
      rw [h]; omega
  intro i hi
  have hs := allOne i
  rw [hi] at hs
  simp [spokeCount, val, spokes] at hs

-- A cover exists, just not one containing the specified spokes.
def near0 : Matching
  | s0 | t12 | b12 => true
  | _ => false

def near1 : Matching
  | s1 | t20 | b20 => true
  | _ => false

def near2 : Matching
  | s2 | t01 | b01 => true
  | _ => false

def ordinaryCover (i : Fin 6) : Matching :=
  if i.val < 2 then near0 else if i.val < 4 then near1 else near2

theorem ordinary_cover_exists : Fulkerson ordinaryCover := by
  constructor
  · intro i
    unfold ordinaryCover
    split
    · simp [Perfect, val, near0]
    · split
      · simp [Perfect, val, near1]
      · simp [Perfect, val, near2]
  · intro e
    cases e <;> decide +revert

-- Arithmetic core for the general cyclic edge-load uniqueness argument.
def alternatingLoads (r : Nat) (w : List Nat) : Prop :=
  match w with
  | [] => True
  | [_] => True
  | a :: b :: rest => a + b = r ∧ alternatingLoads r (b :: rest)

theorem alternating_odd_endpoint (r a b : Nat) (rest : List Nat)
    (h : alternatingLoads r (a :: rest))
    (hlast : (a :: rest).getLast (by simp) = b)
    (hodd : rest.length % 2 = 0) : a = b := by
  cases rest with
  | nil => simpa using hlast
  | cons c tail =>
    cases tail with
    | nil => simp at hodd
    | cons d tail =>
      have h' : a + c = r ∧ c + d = r ∧ alternatingLoads r (d :: tail) := h
      have had : a = d := by omega
      have hlast' : (d :: tail).getLast (by simp) = b := by simpa using hlast
      have hodd' : tail.length % 2 = 0 := by simp at hodd; omega
      exact had.trans (alternating_odd_endpoint r d b tail h'.2.2 hlast' hodd')
termination_by rest.length

end PrescribedPrism

#print axioms PrescribedPrism.spokes_perfect
#print axioms PrescribedPrism.every_matching_crosses
#print axioms PrescribedPrism.spoke_matching_not_in_cover

#print axioms PrescribedPrism.ordinary_cover_exists
#print axioms PrescribedPrism.alternating_odd_endpoint
