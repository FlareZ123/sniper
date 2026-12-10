import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace ExclusiveMapping12Core

abbrev E := Fin 28
abbrev K := Fin 16
abbrev T := Fin 56
abbrev Map := E → K

/-- K8 edge and triple endpoint sets as bit masks in lexicographic order. -/
def edges : List (BitVec 8) := (List.range 8).flatMap (fun a =>
  ((List.range 8).filter (fun b => a < b)).map (fun b => BitVec.ofNat 8 (2^a+2^b)))
def triples : List (BitVec 8) := (List.range 8).flatMap (fun a =>
  ((List.range 8).filter (fun b => a < b)).flatMap (fun b =>
    ((List.range 8).filter (fun c => b < c)).map (fun c => BitVec.ofNat 8 (2^a+2^b+2^c))))
def edge (i : E) : BitVec 8 := edges[i.val]!
def triple (t : T) : BitVec 8 := triples[t.val]!

def options (i : E) : List E := (List.finRange 28).filter (fun j => (edge i &&& edge j) == 0)
def active (k : K) : Bool := k.val != 15
/-- The first fifteen codes enumerate all disjoint image edges. Code 15 maps to the source itself. -/
def imageIndex (i : E) (k : K) : E := if active k then (options i)[k.val]! else i

def bad (i : E) (k : K) (t : T) : Bool :=
  (edge i &&& triple t) == edge i && (edge (imageIndex i k) &&& triple t) == 0

def badCount (f : Map) (t : T) : Nat := ((List.finRange 28).map (fun i => (bad i (f i) t).toNat)).sum

def count (f : Map) : Nat := ((List.finRange 28).map (fun i => (active (f i)).toNat)).sum

def avoids (f : Map) : Prop := ∀ t : T, badCount f t ≤ 1

def closed (f : Map) : Prop := ∀ i : E, active (f i) = true → active (f (imageIndex i (f i))) = true

/-- Finite semantic checks, not a manually selected subset of triples or disjoint options. -/
theorem edgeCount : edges.length = 28 := by decide
theorem tripleCount : triples.length = 56 := by decide
theorem optionsCount : ∀ i : E, (options i).length = 15 := by decide
theorem rowCount : ∀ (i : E) (k : K), ((List.finRange 56).map (fun t => (bad i k t).toNat)).sum = 4 * (active k).toNat := by decide

theorem sum_zero_map {A : Type} (as : List A) : (as.map (fun _ => (0 : Nat))).sum = 0 := by
  induction as with
  | nil => simp
  | cons a as ih => simp [ih]

theorem sum_add_map {A : Type} (as : List A) (f g : A → Nat) :
  (as.map (fun a => f a + g a)).sum = (as.map f).sum + (as.map g).sum := by
  induction as with
  | nil => simp
  | cons a as ih => simp only [List.map_cons,List.sum_cons,ih]; omega

/-- Every row and column of a finite matrix is counted exactly once. -/
theorem transpose {A B : Type} (as : List A) (bs : List B) (v : A → B → Nat) :
  (as.map (fun a => (bs.map (v a)).sum)).sum = (bs.map (fun b => (as.map (fun a => v a b)).sum)).sum := by
  induction as with
  | nil => simp only [List.map_nil,List.sum_nil]; exact (sum_zero_map bs).symm
  | cons a as ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [ih]
    exact (sum_add_map bs (v a) (fun b => (as.map (fun a => v a b)).sum)).symm

theorem four_times_sum {A : Type} (as : List A) (w : A → Nat) :
  (as.map (fun a => 4*w a)).sum = 4*(as.map w).sum := by
  induction as with
  | nil => simp
  | cons a as ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem totalBad (f : Map) : ((List.finRange 56).map (badCount f)).sum = 4*count f := by
  unfold badCount count
  rw [← transpose (List.finRange 28) (List.finRange 56) (fun i t => (bad i (f i) t).toNat)]
  simp only [rowCount]
  exact four_times_sum _ _

theorem sum_le_length {A : Type} (as : List A) (v : A → Nat) (h : ∀ a ∈ as, v a ≤ 1) :
  (as.map v).sum ≤ as.length := by
  induction as with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    omega

theorem all_one {A : Type} (as : List A) (v : A → Nat)
    (h : ∀ a ∈ as, v a ≤ 1) (hs : (as.map v).sum = as.length) :
    ∀ a ∈ as, v a = 1 := by
  induction as with
  | nil => simp
  | cons a as ih =>
    have ha := h a (by simp)
    have hh : ∀ x ∈ as, v x ≤ 1 := fun x hx => h x (by simp [hx])
    have ht := sum_le_length as v hh
    simp only [List.map_cons,List.sum_cons,List.length_cons] at hs
    have ha' : v a = 1 := by omega
    have hs' : (as.map v).sum = as.length := by omega
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · exact ha'
    · exact ih hh hs' x hx

/-- For *every* map on K8 avoiding exclusive P3, there are at most 14 active edges. -/
theorem upper_p (f : Map) (h : avoids f) : count f ≤ 14 := by
  have hu := sum_le_length (List.finRange 56) (badCount f) (fun a _ => h a)
  rw [totalBad] at hu
  simp at hu
  omega

/-- Reaching 14 forces exactly one bad edge in every triple. -/
theorem saturation (f : Map) (h : avoids f) (hc : 14 ≤ count f) : ∀ t : T, badCount f t = 1 := by
  have hcount := upper_p f h
  have hs : ((List.finRange 56).map (badCount f)).sum = (List.finRange 56).length := by
    rw [totalBad]
    simp
    omega
  intro t
  exact all_one (List.finRange 56) (badCount f) (fun a _ => h a) hs t (by simp)

/-- Concrete full-map witness; the 112-bit little-endian nibble encoding fixes every inactive edge. -/
def witness (x : BitVec 112) (i : E) : K := (x.extractLsb' (4*i.val) 4).toFin

def pWitness : Map := witness 0xddaeeb6fffff4fdffff06ffff800#112

def sWitness : Map := witness 0xfb9ffff1fff5ff0fff171fff0170#112

theorem p_witness_count : count pWitness = 14 := by decide
theorem p_witness_avoids : avoids pWitness := by unfold avoids; decide
theorem s_witness_count : count sWitness = 12 := by decide
theorem s_witness_avoids : avoids sWitness := by unfold avoids; decide
theorem s_witness_closed : closed sWitness := by unfold closed; decide

end ExclusiveMapping12Core

#print axioms ExclusiveMapping12Core.optionsCount
#print axioms ExclusiveMapping12Core.rowCount
#print axioms ExclusiveMapping12Core.totalBad
#print axioms ExclusiveMapping12Core.upper_p
#print axioms ExclusiveMapping12Core.saturation
#print axioms ExclusiveMapping12Core.p_witness_count
#print axioms ExclusiveMapping12Core.p_witness_avoids
#print axioms ExclusiveMapping12Core.s_witness_count
#print axioms ExclusiveMapping12Core.s_witness_avoids
#print axioms ExclusiveMapping12Core.s_witness_closed
