import Std.Tactic

namespace Affine53Witness31

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Base-3 point encoding t + 3*x + 9*y + 27*u + 81*v.
def digit (p i : Nat) : Nat := p / 3^i % 3

def third (a b : Nat) : Nat :=
  (List.range 5).foldl (fun s i => s + (3 - (digit a i + digit b i) % 3) % 3 * 3^i) 0

-- Exact membership predicates for four 3-flats, then two seven-plane
-- components, then the vertical plane at (2,0,0).
def inBlock (i p : Nat) : Bool :=
  let t := digit p 0; let x := digit p 1; let y := digit p 2
  let u := digit p 3; let v := digit p 4
  if i < 2 then x == 0 && y == i+1
  else if i < 4 then t == 2 && x == i-1
  else if i < 18 then
    let z := (i-4)/7; let j := (i-4)%7
    let a := if z == 0 then v else u
    t == z && (if j < 3 then y == j*x%3 && a == j*(2*x+1)%3
      else if j < 5 then x == 1 && a == j-2
      else x == 2 && a == (y+j-4)%3)
  else i == 18 && t == 2 && x == 0 && y == 0

def block (i : Nat) := (List.range 243).filter (inBlock i)

def sizesOK : Bool := (List.range 19).all fun i => (block i).length == if i<4 then 27 else 9

def exactCover : Bool := (List.range 243).all fun p => ((List.range 19).filter fun i => inBlock i p).length == 1

theorem sizes : sizesOK = true := by decide

theorem coverage : exactCover = true := by decide

-- Five independent coordinate differences do not share a nonzero common
-- direction. More directly, test the direction by translation stability.
def translate (p v : Nat) : Nat := (List.range 5).foldl (fun s i => s + ((digit p i + digit v i)%3)*3^i) 0

def invariant (v i : Nat) : Bool := (block i).all fun p => inBlock i (translate p v)

def tightCheck : Bool := (List.range 243).all fun v => v == 0 || !((List.range 19).all (invariant v))

-- A smaller literal tightness certificate uses only one point per direction:
-- the first and third 3-flats force the first three digits zero, and one
-- plane from each component forces u,v zero.
def tightSmall : Bool := (List.range 243).all fun v =>
  v == 0 || !([(0,9),(2,5),(4,0),(11,1)].all fun ip => inBlock ip.1 (translate ip.2 v))

theorem tight : tightSmall = true := by decide

structure Edge where
  i : Nat
  j : Nat
  k : Nat
  a : Nat
  b : Nat
  deriving DecidableEq, Repr

def revEdges : List Edge := [
  ⟨0, 4, 1, 9, 0⟩,
  ⟨0, 5, 1, 9, 81⟩,
  ⟨0, 6, 1, 9, 162⟩,
  ⟨0, 11, 1, 9, 1⟩,
  ⟨0, 12, 1, 9, 28⟩,
  ⟨0, 13, 1, 9, 55⟩,
  ⟨0, 18, 1, 9, 2⟩,
  ⟨1, 4, 0, 18, 0⟩,
  ⟨1, 5, 0, 18, 81⟩,
  ⟨1, 6, 0, 18, 162⟩,
  ⟨1, 11, 0, 18, 1⟩,
  ⟨1, 12, 0, 18, 28⟩,
  ⟨1, 13, 0, 18, 55⟩,
  ⟨1, 18, 0, 18, 2⟩,
  ⟨0, 2, 4, 10, 23⟩,
  ⟨0, 3, 4, 10, 26⟩,
  ⟨0, 7, 4, 171, 102⟩,
  ⟨0, 8, 4, 90, 183⟩,
  ⟨0, 9, 4, 9, 24⟩,
  ⟨0, 10, 4, 171, 105⟩,
  ⟨0, 14, 4, 11, 49⟩,
  ⟨0, 15, 4, 11, 76⟩,
  ⟨0, 16, 4, 11, 25⟩,
  ⟨0, 17, 4, 11, 52⟩,
  ⟨1, 2, 4, 19, 14⟩,
  ⟨1, 3, 4, 19, 17⟩,
  ⟨1, 7, 4, 180, 93⟩,
  ⟨1, 8, 4, 99, 174⟩,
  ⟨1, 9, 4, 99, 177⟩,
  ⟨1, 10, 4, 18, 15⟩,
  ⟨1, 14, 4, 20, 40⟩,
  ⟨1, 15, 4, 20, 67⟩,
  ⟨1, 16, 4, 20, 70⟩,
  ⟨1, 17, 4, 20, 16⟩,
  ⟨2, 4, 0, 23, 6⟩,
  ⟨2, 5, 0, 5, 186⟩,
  ⟨2, 6, 0, 14, 96⟩,
  ⟨2, 11, 0, 23, 7⟩,
  ⟨2, 12, 0, 5, 79⟩,
  ⟨2, 13, 0, 14, 43⟩,
  ⟨3, 4, 0, 26, 3⟩,
  ⟨3, 5, 0, 17, 12⟩,
  ⟨3, 6, 0, 8, 21⟩,
  ⟨3, 11, 0, 26, 4⟩,
  ⟨3, 12, 0, 17, 13⟩,
  ⟨3, 13, 0, 8, 22⟩,
  ⟨4, 5, 0, 3, 186⟩,
  ⟨4, 6, 0, 6, 21⟩,
  ⟨4, 7, 0, 6, 102⟩,
  ⟨4, 8, 0, 6, 183⟩,
  ⟨4, 9, 0, 3, 24⟩,
  ⟨4, 10, 0, 3, 105⟩,
  ⟨4, 12, 0, 3, 79⟩,
  ⟨4, 13, 0, 6, 22⟩,
  ⟨4, 14, 0, 6, 49⟩,
  ⟨4, 15, 0, 6, 76⟩,
  ⟨4, 16, 0, 3, 25⟩,
  ⟨4, 17, 0, 3, 52⟩,
  ⟨5, 6, 0, 12, 96⟩,
  ⟨5, 7, 0, 186, 84⟩,
  ⟨5, 8, 0, 186, 165⟩,
  ⟨5, 9, 0, 12, 177⟩,
  ⟨5, 10, 0, 12, 15⟩,
  ⟨5, 11, 0, 186, 4⟩,
  ⟨5, 13, 0, 12, 43⟩,
  ⟨5, 14, 0, 186, 31⟩,
  ⟨5, 15, 0, 186, 58⟩,
  ⟨5, 16, 0, 12, 70⟩,
  ⟨5, 17, 0, 12, 16⟩,
  ⟨6, 7, 0, 96, 93⟩,
  ⟨6, 8, 0, 96, 174⟩,
  ⟨6, 9, 0, 21, 87⟩,
  ⟨6, 10, 0, 21, 168⟩,
  ⟨6, 11, 0, 21, 7⟩,
  ⟨6, 12, 0, 96, 13⟩,
  ⟨6, 14, 0, 96, 40⟩,
  ⟨6, 15, 0, 96, 67⟩,
  ⟨6, 16, 0, 21, 34⟩,
  ⟨6, 17, 0, 21, 61⟩,
  ⟨7, 11, 0, 102, 7⟩,
  ⟨7, 12, 0, 84, 79⟩,
  ⟨7, 13, 0, 93, 43⟩,
  ⟨8, 11, 0, 183, 7⟩,
  ⟨8, 12, 0, 165, 79⟩,
  ⟨8, 13, 0, 174, 43⟩,
  ⟨9, 11, 0, 24, 4⟩,
  ⟨9, 12, 0, 177, 13⟩,
  ⟨9, 13, 0, 87, 22⟩,
  ⟨10, 11, 0, 105, 4⟩,
  ⟨10, 12, 0, 15, 13⟩,
  ⟨10, 13, 0, 168, 22⟩,
  ⟨11, 12, 0, 4, 79⟩,
  ⟨11, 13, 0, 7, 22⟩,
  ⟨11, 14, 0, 7, 49⟩,
  ⟨11, 15, 0, 7, 76⟩,
  ⟨11, 16, 0, 4, 25⟩,
  ⟨11, 17, 0, 4, 52⟩,
  ⟨12, 13, 0, 13, 43⟩,
  ⟨12, 14, 0, 79, 31⟩,
  ⟨12, 15, 0, 79, 58⟩,
  ⟨12, 16, 0, 13, 70⟩,
  ⟨12, 17, 0, 13, 16⟩,
  ⟨13, 14, 0, 43, 40⟩,
  ⟨13, 15, 0, 43, 67⟩,
  ⟨13, 16, 0, 22, 34⟩,
  ⟨13, 17, 0, 22, 61⟩,
  ⟨2, 3, 0, 5, 26⟩,
  ⟨2, 7, 11, 5, 84⟩,
  ⟨2, 8, 11, 5, 165⟩,
  ⟨2, 9, 0, 5, 24⟩,
  ⟨2, 10, 0, 5, 105⟩,
  ⟨2, 14, 4, 5, 31⟩,
  ⟨2, 15, 4, 5, 58⟩,
  ⟨2, 16, 0, 5, 25⟩,
  ⟨2, 17, 0, 5, 52⟩,
  ⟨3, 7, 0, 8, 102⟩,
  ⟨3, 8, 0, 8, 183⟩,
  ⟨3, 9, 11, 8, 87⟩,
  ⟨3, 10, 11, 8, 168⟩,
  ⟨3, 14, 0, 8, 49⟩,
  ⟨3, 15, 0, 8, 76⟩,
  ⟨3, 16, 4, 8, 34⟩,
  ⟨3, 17, 4, 8, 61⟩,
  ⟨4, 11, 2, 0, 7⟩,
  ⟨4, 18, 12, 0, 56⟩,
  ⟨5, 12, 2, 81, 79⟩,
  ⟨5, 18, 11, 81, 2⟩,
  ⟨6, 13, 2, 162, 43⟩,
  ⟨6, 18, 11, 162, 2⟩,
  ⟨7, 8, 4, 84, 165⟩,
  ⟨7, 9, 0, 84, 24⟩,
  ⟨7, 10, 0, 84, 105⟩,
  ⟨7, 16, 0, 84, 25⟩,
  ⟨7, 17, 0, 84, 52⟩,
  ⟨7, 18, 11, 84, 2⟩,
  ⟨8, 9, 0, 165, 24⟩,
  ⟨8, 10, 0, 165, 105⟩,
  ⟨8, 16, 0, 165, 25⟩,
  ⟨8, 17, 0, 165, 52⟩,
  ⟨8, 18, 11, 165, 2⟩,
  ⟨9, 10, 4, 87, 168⟩,
  ⟨9, 14, 0, 87, 49⟩,
  ⟨9, 15, 0, 87, 76⟩,
  ⟨9, 18, 11, 87, 2⟩,
  ⟨10, 14, 0, 168, 49⟩,
  ⟨10, 15, 0, 168, 76⟩,
  ⟨10, 18, 11, 168, 2⟩,
  ⟨11, 18, 5, 1, 164⟩,
  ⟨12, 18, 4, 28, 2⟩,
  ⟨13, 18, 4, 55, 2⟩,
  ⟨14, 15, 11, 31, 58⟩,
  ⟨14, 16, 0, 31, 25⟩,
  ⟨14, 17, 0, 31, 52⟩,
  ⟨14, 18, 4, 31, 2⟩,
  ⟨15, 16, 0, 58, 25⟩,
  ⟨15, 17, 0, 58, 52⟩,
  ⟨15, 18, 4, 58, 2⟩,
  ⟨16, 17, 11, 34, 61⟩,
  ⟨16, 18, 4, 34, 2⟩,
  ⟨17, 18, 4, 61, 2⟩,
  ⟨2, 18, 3, 5, 2⟩,
  ⟨3, 18, 2, 8, 2⟩,
  ⟨7, 14, 2, 84, 31⟩,
  ⟨7, 15, 2, 84, 58⟩,
  ⟨8, 14, 2, 165, 31⟩,
  ⟨8, 15, 2, 165, 58⟩,
  ⟨9, 16, 3, 87, 34⟩,
  ⟨9, 17, 3, 87, 61⟩,
  ⟨10, 16, 3, 168, 34⟩,
  ⟨10, 17, 3, 168, 61⟩
]

def fwdEdges : List Edge := [
  ⟨0, 1, 4, 9, 18⟩,
  ⟨0, 1, 5, 9, 180⟩,
  ⟨0, 1, 6, 9, 99⟩,
  ⟨0, 1, 11, 9, 20⟩,
  ⟨0, 1, 12, 9, 74⟩,
  ⟨0, 1, 13, 9, 47⟩,
  ⟨0, 1, 18, 9, 19⟩,
  ⟨0, 4, 2, 10, 6⟩,
  ⟨0, 2, 3, 11, 5⟩,
  ⟨0, 2, 9, 10, 5⟩,
  ⟨0, 2, 10, 10, 167⟩,
  ⟨0, 2, 16, 9, 5⟩,
  ⟨0, 2, 17, 9, 59⟩,
  ⟨0, 3, 7, 10, 170⟩,
  ⟨0, 3, 8, 10, 89⟩,
  ⟨0, 3, 14, 9, 62⟩,
  ⟨0, 3, 15, 9, 35⟩
]

def edges := revEdges ++ fwdEdges

def validEdge (e : Edge) : Bool :=
  e.i < 19 && e.j < 19 && e.k < 19 && e.a < 243 && e.b < 243 &&
  third e.a e.b < 243 && inBlock e.i e.a && inBlock e.j e.b && inBlock e.k (third e.a e.b)

theorem edgeChecks : edges.all validEdge = true := by decide

-- Backward certificates: each pair reduces to an already certified pair.
def reduces (s : List (Nat × Nat)) (e : Edge) : Bool :=
  s.contains (e.i,e.k) || s.contains (e.k,e.i) || s.contains (e.j,e.k) || s.contains (e.k,e.j)

def insertPair (s : List (Nat × Nat)) (e : Edge) : List (Nat × Nat) :=
  if reduces s e then (e.i,e.j) :: s else s

def certified := revEdges.foldl insertPair [(0,1)]

def revCheck : Bool := (List.range 19).all fun i => (List.range 19).all fun j =>
  !(i < j) || certified.contains (i,j)

theorem revOK : revCheck = true := by decide

def fire (s : List Nat) (e : Edge) : List Nat :=
  if s.contains e.i && s.contains e.j && !s.contains e.k then e.k :: s else s

def expanded := fwdEdges.foldl fire [0,1]

def fwdCheck : Bool := (List.range 19).all expanded.contains

theorem fwdOK : fwdCheck = true := by decide

def pairGood (C : Nat → Prop) (p : Nat × Nat) := C p.1 → C p.2 → C 0 ∧ C 1

theorem insertSound (C : Nat → Prop) (s : List (Nat × Nat)) (e : Edge)
    (hs : ∀ p ∈ s, pairGood C p) (h : C e.i → C e.j → C e.k) :
    ∀ p ∈ insertPair s e, pairGood C p := by
  intro p hp
  unfold insertPair at hp
  split at hp
  · rename_i hred
    rcases List.mem_cons.mp hp with rfl | hp
    · intro hi hj
      have hk := h hi hj
      simp only [reduces, Bool.or_eq_true, List.contains_iff_mem] at hred
      rcases hred with ((h1 | h2) | h3) | h4
      · exact hs _ h1 hi hk
      · exact hs _ h2 hk hi
      · exact hs _ h3 hj hk
      · exact hs _ h4 hk hj
    · exact hs p hp
  · exact hs p hp

theorem certifySound (C : Nat → Prop) (hf : ∀ e ∈ revEdges, C e.i → C e.j → C e.k) :
    ∀ p ∈ certified, pairGood C p := by
  have aux (es : List Edge) (s : List (Nat × Nat)) (h : ∀ p ∈ s, pairGood C p)
      (he : ∀ e ∈ es, C e.i → C e.j → C e.k) : ∀ p ∈ es.foldl insertPair s, pairGood C p := by
    induction es generalizing s with
    | nil => exact h
    | cons e es ih =>
      exact ih (insertPair s e) (insertSound C s e h (he e (by simp)))
        (fun a ha => he a (by simp [ha]))
  apply aux revEdges [(0,1)] _ hf
  intro p hp
  have hh : p = (0,1) := by simpa using hp
  subst p
  exact fun h0 h1 => ⟨h0,h1⟩

theorem fireSound (C : Nat → Prop) (s : List Nat) (e : Edge)
    (hs : ∀ i ∈ s, C i) (h : C e.i → C e.j → C e.k) : ∀ i ∈ fire s e, C i := by
  intro i hi
  unfold fire at hi
  split at hi
  · rename_i hfire
    simp only [Bool.and_eq_true, List.contains_iff_mem] at hfire
    rcases List.mem_cons.mp hi with rfl | hi
    · exact h (hs e.i hfire.1.1) (hs e.j hfire.1.2)
    · exact hs i hi
  · exact hs i hi

theorem expandSound (C : Nat → Prop) (h0 : C 0) (h1 : C 1)
    (hf : ∀ e ∈ fwdEdges, C e.i → C e.j → C e.k) : ∀ i ∈ expanded, C i := by
  have aux (es : List Edge) (s : List Nat) (h : ∀ i ∈ s, C i)
      (he : ∀ e ∈ es, C e.i → C e.j → C e.k) : ∀ i ∈ es.foldl fire s, C i := by
    induction es generalizing s with
    | nil => exact h
    | cons e es ih =>
      exact ih (fire s e) (fireSound C s e h (he e (by simp)))
        (fun a ha => he a (by simp [ha]))
  apply aux fwdEdges [0,1] _ hf
  intro i hi
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at hi
  rcases hi with rfl | rfl
  · exact h0
  · exact h1

def containsBlock (F : Nat → Prop) (i : Nat) : Prop := ∀ p, p < 243 → inBlock i p = true → F p

theorem edgesForce (F : Nat → Prop)
    (hthird : ∀ a b, a < 243 → b < 243 → F a → F b → F (third a b))
    (hsat : ∀ i p, i < 19 → p < 243 → inBlock i p = true → F p → containsBlock F i)
    (e : Edge) (he : e ∈ edges) (ha : containsBlock F e.i) (hb : containsBlock F e.j) :
    containsBlock F e.k := by
  have h := List.all_eq_true.mp edgeChecks e he
  simp only [validEdge, Bool.and_eq_true, decide_eq_true_eq] at h
  exact hsat e.k (third e.a e.b) h.1.1.1.1.1.1.2 h.1.1.1.2 h.2
    (hthird e.a e.b h.1.1.1.1.1.2 h.1.1.1.1.2
      (ha e.a h.1.1.1.1.1.2 h.1.1.2) (hb e.b h.1.1.1.1.2 h.1.2))

theorem irreducible (F : Nat → Prop)
    (hthird : ∀ a b, a < 243 → b < 243 → F a → F b → F (third a b))
    (hsat : ∀ i p, i < 19 → p < 243 → inBlock i p = true → F p → containsBlock F i)
    (i j : Fin 19) (hij : i.val < j.val)
    (hi : containsBlock F i.val) (hj : containsBlock F j.val) : ∀ p, p < 243 → F p := by
  have hr := List.all_eq_true.mp revOK i.val (List.mem_range.mpr i.isLt)
  have hrj := List.all_eq_true.mp hr j.val (List.mem_range.mpr j.isLt)
  simp only [hij, decide_true, Bool.not_true, Bool.false_or] at hrj
  have hbase := certifySound (containsBlock F)
    (fun e he => edgesForce F hthird hsat e (by simp [edges, he])) _ (List.contains_iff_mem.mp hrj) hi hj
  have hc := expandSound (containsBlock F) hbase.1 hbase.2
    (fun e he => edgesForce F hthird hsat e (by simp [edges, he]))
  intro p hp
  have hcov := List.all_eq_true.mp coverage p (List.mem_range.mpr hp)
  have hn : ((List.range 19).filter fun k => inBlock k p).length = 1 := by
    exact beq_iff_eq.mp hcov
  cases he : (List.range 19).filter (fun k => inBlock k p) with
  | nil => simp [he] at hn
  | cons k ks =>
    have hmem : k ∈ (List.range 19).filter (fun k => inBlock k p) := by simp [he]
    have h := List.mem_filter.mp hmem
    exact hc k (List.contains_iff_mem.mp (List.all_eq_true.mp fwdOK k h.1)) p hp h.2

#print axioms sizes
#print axioms coverage
#print axioms tight
#print axioms edgeChecks
#print axioms revOK
#print axioms fwdOK
#print axioms irreducible
end Affine53Witness31
