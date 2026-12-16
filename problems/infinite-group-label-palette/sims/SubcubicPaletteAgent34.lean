import Std

namespace SubcubicPaletteAgent34

abbrev Edge := Nat × Nat
abbrev LabelledEdge := Edge × Nat

def v4Add (a b : Nat) : Nat := a ^^^ b

def z4Add (a b : Nat) : Nat := (a+b)%4

def weight (add : Nat → Nat → Nat) (L : List LabelledEdge) (v initial : Nat) : Nat :=
  L.foldl (fun w e => if e.1.1 == v || e.1.2 == v then add w e.2 else w) initial

def valid (add : Nat → Nat → Nat) (L : List LabelledEdge) : Bool :=
  L.all fun e => e.2 > 0 && e.2 < 4 &&
    weight add L e.1.1 0 != weight add L e.1.2 0

def e1 : List Edge := [(0,1),(0,2),(1,2)]
def e2 : List Edge := [(0,1),(0,2),(0,3),(1,2),(2,3)]
def e3 : List Edge := [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
def e4 : List Edge := [(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,4)]
def e5 : List Edge := [(0,1),(0,2),(0,3),(1,4),(1,5),(2,3),(2,5),(3,4),(4,5)]
def e6 : List Edge := [(0,1),(0,3),(0,5),(1,2),(1,4),(2,3),(2,5),(3,4),(4,5)]

theorem v4Small :
  valid v4Add (e1.zip [1,2,3]) = true ∧
  valid v4Add (e2.zip [1,1,1,1,2]) = true ∧
  valid v4Add (e3.zip [1,1,1,1,2,3]) = true ∧
  valid v4Add (e4.zip [1,1,1,1,1,2,3]) = true ∧
  valid v4Add (e5.zip [1,1,1,1,2,1,2,3,3]) = true ∧
  valid v4Add (e6.zip [1,1,1,1,2,3,3,1,2]) = true := by decide

theorem z4Small :
  valid z4Add (e1.zip [1,2,3]) = true ∧
  valid z4Add (e2.zip [1,1,1,1,3]) = true ∧
  valid z4Add (e3.zip [1,1,1,1,2,3]) = true ∧
  valid z4Add (e4.zip [1,1,1,1,1,2,3]) = true ∧
  valid z4Add (e5.zip [1,1,1,1,2,1,3,2,2]) = true ∧
  valid z4Add (e6.zip [1,1,1,1,2,1,1,2,2]) = true := by decide

-- A pendant diamond, with vertex 0 incident to the bridge.
def diamondEdges : List Edge := [(0,1),(0,2),(1,2),(1,3),(2,3)]

def diamondValid (add : Nat → Nat → Nat) (bridge outside : Nat) (labels : List Nat) : Bool :=
  let L := diamondEdges.zip labels
  let w := fun v => weight add L v (if v == 0 then bridge else 0)
  labels.length == 5 && labels.all (fun c => c > 0 && c < 4) &&
    w 0 != outside && diamondEdges.all (fun e => w e.1 != w e.2)

def v4Diamond (b t : Nat) : List Nat :=
  if b == 1 then (if t == 1 then [1,2,1,1,3] else [1,1,1,2,3])
  else if b == 2 then (if t == 2 then [1,2,1,2,3] else [1,1,1,1,3])
  else (if t == 3 then [1,2,1,1,1] else [1,1,1,1,2])

def z4Diamond (b t : Nat) : List Nat :=
  if b == 1 then (if t == 3 then [1,2,1,1,3] else [1,1,2,1,2])
  else if b == 2 then (if t == 0 then [1,2,1,1,1] else [1,1,1,1,3])
  else (if t == 1 then [1,2,1,1,1] else [1,1,3,2,3])

theorem v4DiamondAll : ∀ b : Fin 3, ∀ t : Fin 4,
  diamondValid v4Add (b.val+1) t.val (v4Diamond (b.val+1) t.val) = true := by decide

theorem z4DiamondAll : ∀ b : Fin 3, ∀ t : Fin 4,
  diamondValid z4Add (b.val+1) t.val (z4Diamond (b.val+1) t.val) = true := by decide

-- Arithmetic side of the deficient proper component classification, scaled by four.
-- q vertices, e internal edges, D sum of original degrees. Connectivity and the
-- one-edge-or-larger boundary give D >= 2e+1. A negative slack implies q<=5.
theorem smallDeficiency (q e D : Nat) (hq : 2 ≤ q) (hq5 : q ≤ 5)
    (he : q-1 ≤ e) (hD : 2*e+1 ≤ D) (hdeg : D ≤ 3*q)
    (hSimple : 2*e ≤ q*(q-1)) (hK4 : q = 4 → e ≤ 5)
    (hDef : 4*(2*q-2-e) < 4*q-D) :
    (q=2 ∧ e=1 ∧ D=3) ∨ (q=3 ∧ e=3 ∧ D=7) ∨
    (q=4 ∧ e=5 ∧ D=11) ∨ (q=5 ∧ e=7 ∧ D=15) := by
  have hcases : q=2 ∨ q=3 ∨ q=4 ∨ q=5 := by omega
  rcases hcases with h|h|h|h <;> subst q <;> simp_all <;> omega

-- Dense small orders when 2*n-m<4.
theorem denseSmall (n m : Nat) (hn : 3 ≤ n) (hdeg : 2*m ≤ 3*n)
    (hDense : 2*n < m+4) (hSimple : 2*m ≤ n*(n-1)) :
    (n=3 ∧ m=3) ∨ (n=4 ∧ (m=5 ∨ m=6)) ∨
    (n=5 ∧ m=7) ∨ (n=6 ∧ m=9) := by
  have hn6 : n ≤ 6 := by omega
  have hcases : n=3 ∨ n=4 ∨ n=5 ∨ n=6 := by omega
  rcases hcases with h|h|h|h <;> subst n <;> simp_all <;> omega

#print axioms v4Small
#print axioms z4Small
#print axioms v4DiamondAll
#print axioms z4DiamondAll
#print axioms smallDeficiency
#print axioms denseSmall

end SubcubicPaletteAgent34
