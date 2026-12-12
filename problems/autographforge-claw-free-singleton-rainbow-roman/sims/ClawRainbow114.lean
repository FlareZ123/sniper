import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace ClawRainbow114
abbrev V := Fin 12
abbrev Label := Fin 3
abbrev DRLabel := Fin 4

def vertices : List V := List.finRange 12

def cliques : List (List Nat) := [[0,1,2],[0,3,4,5],[6,7,8,9],[6,10,11]]
def adj (u v : V) : Bool :=
  u != v && (cliques.any (fun C => C.contains u.val && C.contains v.val) ||
    ((u == 5 && v == 9) || (u == 9 && v == 5)))

def bit (x : Label) : Nat := if x = 0 then 0 else 1

def rainbowOK (f : V → Label) : Prop := ∀ v, f v = 0 →
  (∃ u, adj v u = true ∧ f u = 1) ∧ (∃ u, adj v u = true ∧ f u = 2)

def romanOK (f : V → Label) : Prop := ∀ v, f v = 0 →
  ∃ u, adj v u = true ∧ f u = 2

def doubleRomanOK (f : V → DRLabel) : Prop := ∀ v,
  (f v = 0 → (∃ u, adj v u = true ∧ f u = 3) ∨
    (∃ u w, u ≠ w ∧ adj v u = true ∧ adj v w = true ∧ f u = 2 ∧ f w = 2)) ∧
  (f v = 1 → ∃ u, adj v u = true ∧ (f u = 2 ∨ f u = 3))

def sum12 (f : V → Nat) : Nat :=
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7 + f 8 + f 9 + f 10 + f 11

def rainbowWeight (f : V → Label) : Nat := sum12 (fun v => bit (f v))
def romanWeight (f : V → Label) : Nat := sum12 (fun v => (f v).val)
def drWeight (f : V → DRLabel) : Nat := sum12 (fun v => (f v).val)

theorem symmetric : ∀ u v : V, adj u v = adj v u := by decide
theorem irreflexive : ∀ v : V, adj v v = false := by decide
theorem clawFree : ∀ c a b d : V, a ≠ b → a ≠ d → b ≠ d →
    adj c a = true → adj c b = true → adj c d = true →
    adj a b = false → adj a d = false → adj b d = false → False := by decide

def treeEdges : List (V × V) := [(1,0),(2,0),(3,0),(4,0),(5,0),(9,5),(6,9),(7,6),(8,6),(10,6),(11,6)]
theorem spanningTreeEdges : treeEdges.all (fun e => adj e.1 e.2) = true := by decide

-- The two private vertices in each arm have no external neighbor.
theorem privateNeighbors :
  (∀ u : V, adj 1 u = true → u = 0 ∨ u = 2) ∧
  (∀ u : V, adj 2 u = true → u = 0 ∨ u = 1) ∧
  (∀ u : V, adj 3 u = true → u = 0 ∨ u = 4 ∨ u = 5) ∧
  (∀ u : V, adj 4 u = true → u = 0 ∨ u = 3 ∨ u = 5) ∧
  (∀ u : V, adj 7 u = true → u = 6 ∨ u = 8 ∨ u = 9) ∧
  (∀ u : V, adj 8 u = true → u = 6 ∨ u = 7 ∨ u = 9) ∧
  (∀ u : V, adj 10 u = true → u = 6 ∨ u = 11) ∧
  (∀ u : V, adj 11 u = true → u = 6 ∨ u = 10) := by decide

def has12 (a b : Label) : Prop := (a = 1 ∨ b = 1) ∧ (a = 2 ∨ b = 2)
def has123 (a b c : Label) : Prop :=
  (a = 1 ∨ b = 1 ∨ c = 1) ∧ (a = 2 ∨ b = 2 ∨ c = 2)

theorem smallArm : ∀ c a b : Label,
    (a = 0 → has12 c b) → (b = 0 → has12 c a) →
    bit c + bit a + bit b ≥ 2 := by
  unfold has12
  decide

theorem largeArm : ∀ c a b e : Label,
    (a = 0 → has123 c b e) → (b = 0 → has123 c a e) →
    bit c + bit a + bit b + bit e ≥ 2 := by
  unfold has123
  decide

theorem bitBound : ∀ a : Label, bit a ≤ 1 := by decide

theorem smallArmOfGraph (f : V → Label) (h : rainbowOK f) (c a b : V)
    (na : ∀ u : V, adj a u = true → u = c ∨ u = b)
    (nb : ∀ u : V, adj b u = true → u = c ∨ u = a) :
    bit (f c) + bit (f a) + bit (f b) ≥ 2 := by
  apply smallArm
  · intro hz
    obtain ⟨⟨r, hr, hR⟩, ⟨s, hs, hS⟩⟩ := h a hz
    constructor
    · rcases na r hr with he|he <;> simp_all
    · rcases na s hs with he|he <;> simp_all
  · intro hz
    obtain ⟨⟨r, hr, hR⟩, ⟨s, hs, hS⟩⟩ := h b hz
    constructor
    · rcases nb r hr with he|he <;> simp_all
    · rcases nb s hs with he|he <;> simp_all

theorem largeArmOfGraph (f : V → Label) (h : rainbowOK f) (c a b e : V)
    (na : ∀ u : V, adj a u = true → u = c ∨ u = b ∨ u = e)
    (nb : ∀ u : V, adj b u = true → u = c ∨ u = a ∨ u = e) :
    bit (f c) + bit (f a) + bit (f b) + bit (f e) ≥ 2 := by
  apply largeArm
  · intro hz
    obtain ⟨⟨r, hr, hR⟩, ⟨s, hs, hS⟩⟩ := h a hz
    constructor
    · rcases na r hr with he|he|he <;> simp_all
    · rcases na s hs with he|he|he <;> simp_all
  · intro hz
    obtain ⟨⟨r, hr, hR⟩, ⟨s, hs, hS⟩⟩ := h b hz
    constructor
    · rcases nb r hr with he|he|he <;> simp_all
    · rcases nb s hs with he|he|he <;> simp_all

theorem rainbowLower (f : V → Label) (h : rainbowOK f) : rainbowWeight f ≥ 6 := by
  obtain ⟨n1,n2,n3,n4,n7,n8,n10,n11⟩ := privateNeighbors
  have h1 := smallArmOfGraph f h 0 1 2 n1 n2
  have h2 := largeArmOfGraph f h 0 3 4 5 n3 n4
  have h3 := largeArmOfGraph f h 6 7 8 9 n7 n8
  have h4 := smallArmOfGraph f h 6 10 11 n10 n11
  have h0 := bitBound (f 0)
  have h6 := bitBound (f 6)
  simp only [rainbowWeight, sum12]
  omega

def rainbowWitness (v : V) : Label :=
  if v = 0 ∨ v = 6 then 1 else if v = 1 ∨ v = 3 ∨ v = 7 ∨ v = 10 then 2 else 0

theorem rainbowUpper : rainbowOK rainbowWitness ∧ rainbowWeight rainbowWitness = 6 := by
  unfold rainbowOK
  decide

def romanWitness (v : V) : Label := if v = 0 ∨ v = 6 then 2 else 0
def doubleRomanWitness (v : V) : DRLabel := if v = 0 ∨ v = 6 then 3 else 0

theorem romanUpper : romanOK romanWitness ∧ romanWeight romanWitness = 4 := by
  unfold romanOK
  decide
theorem doubleRomanUpper : doubleRomanOK doubleRomanWitness ∧ drWeight doubleRomanWitness = 6 := by
  unfold doubleRomanOK
  decide

theorem touch191_false (f : V → Label) (h : rainbowOK f) :
    rainbowWeight f > romanWeight romanWitness + 1 := by
  have := rainbowLower f h
  have := romanUpper.2
  omega

theorem touch64_false (f : V → Label) (h : rainbowOK f) :
    7 * rainbowWeight f > 5 * drWeight doubleRomanWitness + 6 := by
  have := rainbowLower f h
  have := doubleRomanUpper.2
  omega

#print axioms symmetric
#print axioms irreflexive
#print axioms clawFree
#print axioms spanningTreeEdges
#print axioms privateNeighbors
#print axioms rainbowLower
#print axioms rainbowUpper
#print axioms romanUpper
#print axioms doubleRomanUpper
#print axioms touch191_false
#print axioms touch64_false
end ClawRainbow114
