import Std

namespace MinimalUnique25
abbrev Poly := List Int
abbrev State := Poly × Poly

def trim (p : Poly) : Poly := (p.reverse.dropWhile (· == 0)).reverse

def addRaw : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::addRaw p q

def add (p q : Poly) : Poly := trim (addRaw p q)
def scale (a : Int) (p : Poly) : Poly := trim (p.map (a * ·))
def mul : Poly → Poly → Poly
  | [], _ => []
  | a::p, q => add (scale a q) (0::mul p q)
def y (p : Poly) : Poly := trim (0::p)
def series (p q : State) : State :=
  let (a,b) := p
  let (c,d) := q
  let bd := mul b d
  (add (mul a c) (y bd), add (add (mul a d) (mul b c)) (add (y bd) (scale (-1) bd)))
def parallel (p q : State) : State := (mul p.1 q.1, mul p.2 q.2)
def edge : State := ([], [1])
def path : Nat → State
  | 0 => ([1], [])
  | n+1 => series (path n) edge

def chain : List State → State := List.foldl series ([1], [])
def pol (p : State) : Poly := add p.1 (y p.2)
def ring (l : List Nat) : State :=
  let p := fun i : Nat => path (l[i]?.getD 0)
  parallel (parallel (p 0) (p 1))
    (chain [p 8, parallel (p 6) (p 7), p 5, parallel (p 3) (p 4), p 2])
def nested (l : List Nat) : State :=
  let p := fun i : Nat => path (l[i]?.getD 0)
  parallel (p 0) (parallel (chain [p 1, parallel (p 2) (p 3), p 4])
    (chain [p 5, parallel (p 6) (p 7), p 8]))
def comps : Nat → Nat → List (List Nat)
  | 0, t => if t == 0 then [[]] else []
  | k+1, t => (List.range (t-k)).flatMap fun j =>
      (comps k (t-j-1)).map fun l => (j+1)::l

def valid (pairs : List (Nat × Nat)) (l : List Nat) : Bool :=
  pairs.all fun (i,j) => !(l[i]?.getD 0 == 1 && l[j]?.getD 0 == 1)
def target : Poly := [0,1,-7,19,-27,27,-26,23,-17,10,-4,1]
def lengthAt (l : List Nat) (i : Nat) : Nat := l[i]?.getD 0
def cycleLengths (isRing : Bool) (l : List Nat) : List Nat :=
  let p := lengthAt l
  if isRing then [p 0+p 1,p 3+p 4,p 6+p 7] else
    [p 2+p 3,p 6+p 7,p 0+p 1+p 2+p 4,p 0+p 1+p 3+p 4,
     p 0+p 5+p 6+p 8,p 0+p 5+p 7+p 8]
def cycleGate (isRing : Bool) (l : List Nat) : Bool :=
  let c := cycleLengths isRing l
  c.all (fun n => n >= 4) && (c.filter (· == 4)).length == 3
def findMatches (isRing : Bool) (a : Nat) : List (List Nat) :=
  ((comps 8 (15-a)).map (a::·)).filter fun l =>
    cycleGate isRing l && pol (if isRing then ring l else nested l) == target

theorem sumGeLen (l : List Nat) (h : ∀ a ∈ l, 0 < a) : l.length ≤ l.sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun b hb => h b (by simp [hb]))
    simp only [List.length_cons, List.sum_cons]
    omega

theorem compsComplete (l : List Nat) (h : ∀ a ∈ l, 0 < a) :
    l ∈ comps l.length l.sum := by
  induction l with
  | nil => simp [comps]
  | cons a l ih =>
    simp only [List.length_cons, List.sum_cons, comps, List.mem_flatMap,
      List.mem_range, List.mem_map]
    have ha : 0 < a := h a (by simp)
    have hl : ∀ b ∈ l, 0 < b := fun b hb => h b (by simp [hb])
    have hs := sumGeLen l hl
    refine ⟨a-1, by omega, l, ?_, ?_⟩
    · have he : a + l.sum - (a-1) - 1 = l.sum := by omega
      rw [he]
      exact ih hl
    · have he : a-1+1 = a := by omega
      rw [he]

set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem ring1 : findMatches true 1 = [] := by decide
#print axioms ring1
theorem ring2 : findMatches true 2 = [[2,2,1,2,2,1,2,2,1]] := by decide
#print axioms ring2
theorem ring3 : findMatches true 3 = [] := by decide
#print axioms ring3
theorem ring4 : findMatches true 4 = [] := by decide
#print axioms ring4
theorem ring5 : findMatches true 5 = [] := by decide
#print axioms ring5
theorem ring6 : findMatches true 6 = [] := by decide
#print axioms ring6
theorem ring7 : findMatches true 7 = [] := by decide
#print axioms ring7
theorem nested1 : findMatches false 1 = [] := by decide
#print axioms nested1
theorem nested2 : findMatches false 2 = [] := by decide
#print axioms nested2
theorem nested3 : findMatches false 3 = [] := by decide
#print axioms nested3
theorem nested4 : findMatches false 4 = [] := by decide
#print axioms nested4
theorem nested5 : findMatches false 5 = [] := by decide
#print axioms nested5
theorem nested6 : findMatches false 6 = [] := by decide
#print axioms nested6
theorem nested7 : findMatches false 7 = [] := by decide
#print axioms nested7

theorem uniqueSubdivision (isRing : Bool) (l : List Nat)
    (hlen : l.length = 9) (hsum : l.sum = 15)
    (hpos : ∀ a ∈ l, 0 < a) (hc : cycleGate isRing l = true)
    (hp : pol (if isRing then ring l else nested l) = target) :
    isRing = true ∧ l = [2,2,1,2,2,1,2,2,1] := by
  cases l with
  | nil => simp at hlen
  | cons a t =>
    have ht : t.length = 8 := by simpa using hlen
    have hs : a + t.sum = 15 := by simpa using hsum
    have ha : 0 < a := hpos a (by simp)
    have htp : ∀ b ∈ t, 0 < b := fun b hb => hpos b (by simp [hb])
    have hbound := sumGeLen t htp
    have hmem := compsComplete t htp
    have hts : t.sum = 15-a := by omega
    rw [ht,hts] at hmem
    have hmatch : a::t ∈ findMatches isRing a := by
      apply List.mem_filter.mpr
      constructor
      · exact List.mem_map.mpr ⟨t,hmem,rfl⟩
      · simp [hc,hp]
    have choices : a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 ∨ a = 5 ∨ a = 6 ∨ a = 7 := by omega
    cases isRing <;> rcases choices with h|h|h|h|h|h|h <;> subst a <;>
      simp_all only [ring1,ring2,ring3,ring4,ring5,ring6,ring7,
        nested1,nested2,nested3,nested4,nested5,nested6,nested7,
        List.not_mem_nil,List.mem_singleton, Bool.false_eq_true, false_and,
        and_self, true_and]

#print axioms compsComplete
#print axioms uniqueSubdivision
end MinimalUnique25
