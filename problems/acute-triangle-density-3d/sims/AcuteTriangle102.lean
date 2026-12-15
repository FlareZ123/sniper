import Std

/-! Literal finite counterexample to the conjectured 1/2 upper bound in
MSE 5012846. Positive dot products are the exact acute-angle criterion.
The sample space is all ordered triples of independent uniform indices,
including repeated indices. -/
namespace AcuteTriangle102
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev Point := Int × Int × Int

def points : Array Point := #[(0,1,120),(0,-1,120),(-3,0,-122),(3,0,-118),
  (160,0,-1),(160,0,1),(-83,118,0),(-77,122,0),(-77,-122,0),(-83,-118,0)]

def point (i : Fin 10) : Point := points[i.val]!
def dotAt (p q r : Point) : Int :=
  (q.1-p.1)*(r.1-p.1) + (q.2.1-p.2.1)*(r.2.1-p.2.1) +
  (q.2.2-p.2.2)*(r.2.2-p.2.2)
def acute (p q r : Point) : Bool :=
  0 < dotAt p q r && 0 < dotAt q p r && 0 < dotAt r p q

abbrev Outcome := Fin 10 × Fin 10 × Fin 10

def decode (n : Fin 1000) : Outcome :=
  (⟨n.val / 100, by omega⟩, ⟨n.val / 10 % 10, by omega⟩,
   ⟨n.val % 10, by omega⟩)

def encode (t : Outcome) : Fin 1000 :=
  ⟨100*t.1.val + 10*t.2.1.val + t.2.2.val, by
    have := t.1.isLt; have := t.2.1.isLt; have := t.2.2.isLt; omega⟩

theorem decode_encode (t : Outcome) : decode (encode t) = t := by
  obtain ⟨⟨i,hi⟩,⟨j,hj⟩,⟨k,hk⟩⟩ := t
  apply Prod.ext
  · apply Fin.ext; simp [decode,encode]; omega
  · apply Prod.ext
    · apply Fin.ext; simp [decode,encode]; omega
    · apply Fin.ext; simp [decode,encode]; omega

theorem encode_decode (n : Fin 1000) : encode (decode n) = n := by
  apply Fin.ext
  simp [decode,encode]
  omega

def good (t : Outcome) : Bool := acute (point t.1) (point t.2.1) (point t.2.2)
def outcomes : List (Fin 1000) := List.finRange 1000
def success : Nat := (outcomes.filter (good ∘ decode)).length
def prob : Rat := (success : Rat) / (outcomes.length : Rat)

theorem points_distinct : ∀ i j : Fin 10, point i = point j → i = j := by decide

theorem all_ordered_outcomes : outcomes.length = 1000 := List.length_finRange

theorem ordered_outcomes_unique : outcomes.Nodup := List.nodup_finRange 1000

theorem sample_complete (t : Outcome) : ∃ n ∈ outcomes, decode n = t :=
  ⟨encode t, List.mem_finRange _, decode_encode t⟩

theorem repeated_outcomes_fail (i j k : Fin 10) :
    i = j ∨ i = k ∨ j = k → good (i,j,k) = false := by
  intro h; rcases h with h | h | h <;> subst h <;> simp [good,acute,dotAt]

theorem acute_outcomes : success = 600 := by decide

theorem exact_probability : prob = 3/5 := by rw [prob, acute_outcomes, all_ordered_outcomes]; grind

theorem sphere_not_maximal : (1/2 : Rat) < prob := by rw [exact_probability]; grind

#print axioms decode_encode
#print axioms encode_decode
#print axioms points_distinct
#print axioms all_ordered_outcomes
#print axioms ordered_outcomes_unique
#print axioms sample_complete
#print axioms repeated_outcomes_fail
#print axioms acute_outcomes
#print axioms exact_probability
#print axioms sphere_not_maximal
end AcuteTriangle102
