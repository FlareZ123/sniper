import Std
namespace HighSlackPairCover112

def choose2 (n : Nat) := n*(n-1)/2
def blockSize (d c : Nat) := if c=0 then 0 else d+c
def lower (d q w : Nat) := (q-1-w+d-1)/d
def dominant (d q w z : Nat) : Bool :=
  decide (d*lower d q w+w+1 < q+lower d q w+z-1)
def req (d q a b i : Nat) :=
  (q+i-a-b)*lower d q 0 + (a-i)*lower d q (a-1) +
  (b-i)*lower d q (b-1) + i*lower d q (a-1+(b-1))
def dom (d q a b i : Nat) :=
  (if dominant d q 0 0 then q+i-a-b else 0) +
  (if dominant d q (a-1) 1 then a-i else 0) +
  (if dominant d q (b-1) 1 then b-i else 0) +
  (if dominant d q (a-1+(b-1)) 2 then i else 0)
def check (d e p u c1 c2 i : Nat) : Prop :=
  let q := p+2*d+e
  let a := blockSize d c1
  let b := blockSize d c2
  let s := p-u-c1-c2
  let t := s+(if c1=0 then 0 else 1)+(if c2=0 then 0 else 1)
  u+c1+c2 ≤ p →
  choose2 q ≤ choose2 (d+1)*s+choose2 a+choose2 b →
  i ≤ a → i ≤ b → a+b ≤ q+i →
  (d+1)*s < req d q a b i ∨ t+1+((d+1)*s-req d q a b i)<dom d q a b i ∨
  (d=9 ∧ e=3 ∧ (p=21 ∨ p=25) ∧ u=0 ∧ c1=0 ∧ c2=0 ∧ i=0)
instance (d e p u c1 c2 i : Nat) : Decidable (check d e p u c1 c2 i) := by
  unfold check
  infer_instance
set_option maxRecDepth 20000
set_option maxHeartbeats 0

theorem noSlackSix9 : ∀ p : Fin 72, 45*p.val < choose2 (p.val+24) := by decide
theorem noSlackNine10 : ∀ p : Fin 90, 55*p.val < choose2 (p.val+29) := by decide
theorem range9 : ∀ p : Fin 72, choose2 (p.val+21) ≤ 45*p.val →
  12 ≤ p.val ∧ p.val ≤ 37 ∧ 45*p.val ≤ choose2 (p.val+21)+90 := by decide
theorem range10 : ∀ p : Fin 90, choose2 (p.val+26) ≤ 55*p.val →
  15 ≤ p.val ∧ p.val ≤ 44 ∧ 55*p.val ≤ choose2 (p.val+26)+110 := by decide
theorem largeCost9 : ∀ c : Fin 38, 4 ≤ c.val → choose2 (9+c.val)+90 < 45*c.val := by decide
theorem largeCost10 : ∀ c : Fin 45, 4 ≤ c.val → choose2 (10+c.val)+110 < 55*c.val := by decide
theorem losses9 : 45*2=choose2 11+35 ∧ 45*3=choose2 12+69 := by decide
theorem losses10 : 55*2=choose2 12+44 ∧ 55*3=choose2 13+87 := by decide

theorem singleton9 : ∀ p : Fin 72, ∀ e : Fin 3, ∀ u : Fin 3,
  check 9 (e.val+3) p.val u.val 0 0 0 := by decide
theorem double9 : ∀ p : Fin 72, ∀ e : Fin 3, ∀ u : Fin 3,
  check 9 (e.val+3) p.val u.val 2 0 0 := by decide
theorem triple9 : ∀ p : Fin 72, ∀ e : Fin 3, ∀ u : Fin 3,
  check 9 (e.val+3) p.val u.val 3 0 0 := by decide
theorem twoDouble9 : ∀ p : Fin 72, ∀ e : Fin 3, ∀ u : Fin 3, ∀ i : Fin 12,
  check 9 (e.val+3) p.val u.val 2 2 i.val := by decide
theorem singleton10 : ∀ p : Fin 90, ∀ e : Fin 3, ∀ u : Fin 3,
  check 10 (e.val+6) p.val u.val 0 0 0 := by decide
theorem double10 : ∀ p : Fin 90, ∀ e : Fin 3, ∀ u : Fin 3,
  check 10 (e.val+6) p.val u.val 2 0 0 := by decide
theorem triple10 : ∀ p : Fin 90, ∀ e : Fin 3, ∀ u : Fin 3,
  check 10 (e.val+6) p.val u.val 3 0 0 := by decide
theorem twoDouble10 : ∀ p : Fin 90, ∀ e : Fin 3, ∀ u : Fin 3, ∀ i : Fin 13,
  check 10 (e.val+6) p.val u.val 2 2 i.val := by decide

theorem rank25 : 250-46*5=20 ∧ 46-20=26 ∧ 9*5=46-1 := by decide
theorem plane21 : 42*5=21*10 ∧ 9*5-(42-1)=4 ∧ 3*5-3=12 := by decide
-- At the hard tensor layers r=7..10, h>=1; freezing at most
-- 21-2r-h crossing edges still leaves > r+12 neighbors of any 3 lines.
theorem tripleExpansion : ∀ r : Fin 11, ∀ h : Fin 22,
  7 ≤ r.val → 1 ≤ h.val → 2*r.val+h.val ≤ 21 →
  r.val+12 < 27-(21-2*r.val-h.val) := by decide
-- Earlier local tensor sufficient conditions apply to r<=6.
theorem smallLayer : ∀ r : Fin 7, ∀ h : Fin 22,
  1 ≤ h.val → h.val ≤ r.val →
  (h.val=1 ∧ 3*(r.val-h.val)+2 ≤ r.val+12) ∨
  (2 ≤ h.val ∧ 12+2*h.val ≥ 2*(r.val-h.val+1)) := by decide

#print axioms noSlackSix9
#print axioms noSlackNine10
#print axioms range9
#print axioms range10
#print axioms largeCost9
#print axioms largeCost10
#print axioms losses9
#print axioms losses10
#print axioms singleton9
#print axioms double9
#print axioms triple9
#print axioms twoDouble9
#print axioms singleton10
#print axioms double10
#print axioms triple10
#print axioms twoDouble10
#print axioms rank25
#print axioms plane21
#print axioms tripleExpansion
#print axioms smallLayer
end HighSlackPairCover112
