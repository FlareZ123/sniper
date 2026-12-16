import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0

/- Rooted C5 windmill: two five-cycles sharing an external root r.
   Vertex order: r, a1,c1,x1,y1,z1, a2,c2,x2,y2,z2.
   Core is {r,a1,c1,a2,c2}. All masks have width 11, and the
   cardinality sum uses width 4, so it cannot overflow. -/
namespace CoronaCounterexample69
abbrev Mask := BitVec 11

def contains (s : Mask) (b : Mask) : Bool := (s &&& b) != 0

def indep (s : Mask) : Bool :=
  (!contains s 1 || !contains s 792) &&
  (!contains s 2 || !contains s 40) &&
  (!contains s 4 || !contains s 48) &&
  (!contains s 8 || !contains s 19) &&
  (!contains s 16 || !contains s 13) &&
  (!contains s 32 || !contains s 6) &&
  (!contains s 64 || !contains s 1280) &&
  (!contains s 128 || !contains s 1536) &&
  (!contains s 256 || !contains s 577) &&
  (!contains s 512 || !contains s 385) &&
  (!contains s 1024 || !contains s 192)

def tdom (s : Mask) : Bool :=
  contains s 792 && contains s 40 && contains s 48 &&
  contains s 19 && contains s 13 && contains s 6 &&
  contains s 1280 && contains s 1536 && contains s 577 &&
  contains s 385 && contains s 192

def countBit (s b : Mask) : BitVec 4 := if contains s b then 1 else 0

def card (s : Mask) : BitVec 4 :=
  countBit s 1 + countBit s 2 + countBit s 4 + countBit s 8 +
  countBit s 16 + countBit s 32 + countBit s 64 + countBit s 128 +
  countBit s 256 + countBit s 512 + countBit s 1024

theorem core_is_independent : indep 199 = true := by decide

theorem core_size : card 199 = 5 := by decide

theorem independent_upper : ∀ s : Mask, indep s = true → card s ≤ 5 := by decide

theorem unique_maximum : ∀ s : Mask, indep s = true → card s = 5 → s = 199 := by decide

theorem tdom_lower : ∀ s : Mask, tdom s = true → 6 ≤ card s := by decide

theorem tdom_witness : tdom 1115 = true ∧ card 1115 = 6 := by decide

#print axioms core_is_independent
#print axioms core_size
#print axioms independent_upper
#print axioms unique_maximum
#print axioms tdom_lower
#print axioms tdom_witness
end CoronaCounterexample69
