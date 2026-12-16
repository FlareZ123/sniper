import Std

namespace LiteralAbsorption47

structure E where
  u : Nat
  v : Nat
  c : Nat
  z : Int
  deriving DecidableEq, Repr

def edges : List E := [
  ⟨0,18,0,171⟩, ⟨9,18,1,-171⟩,
  ⟨1,19,1,-151⟩, ⟨10,19,2,151⟩,
  ⟨2,20,2,178⟩, ⟨11,20,0,-178⟩,
  ⟨3,21,0,-1⟩, ⟨12,21,1,1⟩,
  ⟨4,22,1,-23⟩, ⟨13,22,2,23⟩,
  ⟨5,23,2,265⟩, ⟨14,23,0,-265⟩,
  ⟨6,24,0,-73⟩, ⟨15,24,1,73⟩,
  ⟨7,25,1,-290⟩, ⟨16,25,2,290⟩,
  ⟨8,26,2,-76⟩, ⟨17,26,0,76⟩,
  ⟨0,1,2,-345⟩, ⟨1,2,0,-194⟩,
  ⟨2,3,1,-372⟩, ⟨3,4,2,-371⟩,
  ⟨4,5,0,-348⟩, ⟨5,6,1,-613⟩,
  ⟨6,7,2,-540⟩, ⟨7,8,0,-250⟩,
  ⟨8,0,1,-174⟩, ⟨9,10,0,-299⟩,
  ⟨10,14,1,-450⟩, ⟨14,12,2,-185⟩,
  ⟨12,13,0,-186⟩, ⟨13,17,1,-209⟩,
  ⟨17,15,2,-285⟩, ⟨15,16,0,-358⟩,
  ⟨16,11,1,-648⟩, ⟨11,9,2,-470⟩]

def ext (v c : Nat) : Nat := if 18 ≤ v && (v-18+2)%3 == c then 1 else 0
def inc (v c : Nat) : Nat := (edges.filter fun e => (e.u == v || e.v == v) && e.c == c).length
def divergence (v : Nat) : Int := (edges.map fun e => (if e.u == v then e.z else 0) - (if e.v == v then e.z else 0)).sum
def mags (c : Nat) : List Nat := (edges.filter fun e => e.c == c).map fun e => e.z.natAbs

theorem edgeCount : edges.length = 36 := by decide

theorem colourCounts : (List.range 3).map (fun c => (mags c).length) = [12,12,12] := by decide

theorem literalVertexColour : ∀ v : Fin 27, ∀ c : Fin 3, inc v.val c.val + ext v.val c.val = 1 := by decide

theorem integralCirculation : ∀ v : Fin 27, divergence v.val = 0 := by decide

theorem boundedDistinctSlopes : ∀ c : Fin 3, (mags c.val).Nodup ∧ (mags c.val).all (fun n => 0 < n && n ≤ 648) = true := by decide

def top : List Nat := [0,1,2,3,4,5,6,7,8]
def bot : List Nat := [0,1,5,3,4,8,6,7,2]
def pop (m : Nat) : Nat := ((List.range 9).filter fun i => m.testBit i).length

def cyclicCut (m : Nat) (o : List Nat) : Nat := ((o.zip (o.drop 1 ++ o.take 1)).filter fun uv => m.testBit uv.1 != m.testBit uv.2).length

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem nontrivialRingCut : ∀ m : Fin 512, 0 < pop m.val → pop m.val < 9 →
    2 ≤ cyclicCut m.val top ∧ 2 ≤ cyclicCut m.val bot := by decide

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem noCommonFourOrFiveInterval : ∀ m : Fin 512,
    pop m.val = 4 ∨ pop m.val = 5 → 5 ≤ cyclicCut m.val top + cyclicCut m.val bot := by decide

-- Each edge's oriented labels are opposite. Vertex equations remain valid
-- under addition of a circulation; an actual vertex is a literal triple.
theorem opposite (x z t : Int) : (x+t*z) + (-x+t*(-z)) = 0 := by
  simp [Int.mul_neg]; omega

theorem balanceThree (a b c u v w t : Int) (h : a+b+c=0) (k : u+v+w=0) :
    (a+t*u)+(b+t*v)+(c+t*w)=0 := by
  have hh : t*(u+v+w)=0 := by rw [k]; simp
  simp only [Int.mul_add] at hh
  omega

theorem balanceTerminal (d a b u v t : Int) (h : d+a+b=0) (k : u+v=0) :
    d+(a+t*u)+(b+t*v)=0 := by
  have hh : t*(u+v)=0 := by rw [k]; simp
  simp only [Int.mul_add] at hh
  omega

-- Capacities: for min(k,9-k)=1..4, (k+1) floor(5r/6) >= kr.
theorem cutCapacity (r : Nat) (k : Fin 5) (hr : 30 ≤ r) (hk : 0 < k.val) :
    k.val*r ≤ (k.val+1)*(5*r/6) := by
  have h : k.val=1 ∨ k.val=2 ∨ k.val=3 ∨ k.val=4 := by omega
  rcases h with h|h|h|h <;> rw [h] <;> omega

-- Both alternative two-edge matchings are literal and cover exactly the
-- same four helper vertices, with the selected symmetric pair exchanged.
theorem switchLiteral (x a b : Int) :
    let y := -x-a
    let z := x+a-b
    let w := -x+b
    x+y+a=0 ∧ z+w-a=0 ∧ x+w-b=0 ∧ z+y+b=0 := by
  dsimp; omega

theorem switchInside (r x a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hx : b-r ≤ x) (hx' : x ≤ r-a) :
    -r ≤ x ∧ x ≤ r ∧ -r ≤ -x-a ∧ -x-a ≤ r ∧
    -r ≤ x+a-b ∧ x+a-b ≤ r ∧ -r ≤ -x+b ∧ -x+b ≤ r := by omega

theorem switchDistinct (x a b : Int) (ha : 0 < a) (hb : 0 < b) (h : a ≠ b) :
    x ≠ x+a-b ∧ -x-a ≠ -x+b := by omega

theorem carrierLiteral (h t : Int) :
    (h/3+t)+(h/3+t)+(h-2*(h/3)-2*t)=h := by omega

theorem carrierInside (r h t : Int) (hr : 100 ≤ r)
    (hh : -2*r ≤ h ∧ h ≤ 2*r) (ht : -r/48 ≤ t ∧ t ≤ r/48) :
    -r ≤ h/3+t ∧ h/3+t ≤ r ∧
    -r ≤ h-2*(h/3)-2*t ∧ h-2*(h/3)-2*t ≤ r := by omega

theorem carrierTransition (a b c h h' : Int) (hs : a+b+c=h'-h) :
    a+b+c+h-h'=0 := by omega

theorem transformedPairInside (r a u : Int) (_hr : 0 ≤ r)
    (ha : 0 ≤ a ∧ a ≤ r) (hu : -r/2 ≤ u ∧ u ≤ -r/4) :
    -r ≤ -a-u ∧ -a-u ≤ r := by omega

theorem transformedPairThreeQuarters (r a u : Int) (ha : 0 ≤ a ∧ a ≤ r)
    (hu : -r ≤ 2*u ∧ 4*u ≤ -r) :
    -3*r ≤ 4*(-a-u) ∧ 4*(-a-u) ≤ 3*r := by omega

-- Per-part size accounting for the 27-vertex, 36-internal-pair gadget.
theorem perPartCarrierAccounting (k : Nat) : k+2*(13*k+1)=27*k+2 := by omega
theorem absorberBudget (k K : Nat) (h : k ≤ K) : 13*k+1 ≤ 14*K+1 := by omega

#print axioms edgeCount
#print axioms colourCounts
#print axioms literalVertexColour
#print axioms integralCirculation
#print axioms boundedDistinctSlopes
#print axioms nontrivialRingCut
#print axioms noCommonFourOrFiveInterval
#print axioms opposite
#print axioms balanceThree
#print axioms balanceTerminal
#print axioms cutCapacity
#print axioms switchLiteral
#print axioms switchInside
#print axioms switchDistinct
#print axioms carrierLiteral
#print axioms carrierInside
#print axioms carrierTransition
#print axioms transformedPairInside
#print axioms transformedPairThreeQuarters
#print axioms perPartCarrierAccounting
#print axioms absorberBudget

end LiteralAbsorption47
