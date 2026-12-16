import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ThreeStepRepresentation129

def values : List Int :=
  [0,0,0,3,0,0,0,3,0,0,0,0,0,2,3,0,
   0,0,0,3,0,0,1,3,0,0,2,0,0,2,3,0,
   0,0,0,3,0,1,2,3,0,1,3,0,0,0,0,0,
   0,0,0,3,0,2,2,5,0,2,3,0,0,0,0,0]

def aBit (s : Fin 4) : Int := Int.ofNat (s.val % 2)
def dBit (s : Fin 4) : Int := Int.ofNat (s.val / 2)
def potential (a b c : Fin 4) : Int :=
  values.getD (16*a.val + 4*b.val + c.val) 0

def Legal (a b c d : Fin 4) : Prop :=
  aBit d * (dBit d + dBit c + dBit a) <= 1 ∧
  dBit a * (aBit a + aBit b + aBit d) <= 1

instance (a b c d : Fin 4) : Decidable (Legal a b c d) :=
  inferInstanceAs (Decidable (_ ∧ _))

theorem table_length : values.length = 64 := by decide

theorem local_certificate : ∀ a b c d : Fin 4,
    Legal a b c d →
    3 * (aBit d + dBit d - 1) - aBit d * dBit c + potential a b c
      <= potential b c d := by decide

def left9 : List Nat := [0,2,5,6,8]
def right9 : List Nat := [0,1,3,4,7]
def labels9 : List Nat := [0,1,3]

def sharpCheck : Bool :=
  decide (left9.length + right9.length = 10) &&
  left9.all (fun a => decide
    ((right9.filter (fun d => labels9.contains ((a+9-d)%9))).length <= 1)) &&
  right9.all (fun d => decide
    ((left9.filter (fun a => labels9.contains ((a+9-d)%9))).length <= 1)) &&
  decide ((left9.filter (fun a => right9.contains ((a+8)%9))).length = 3)

theorem sharp_witness : sharpCheck = true := by decide

#print axioms table_length
#print axioms local_certificate
#print axioms sharp_witness

end ThreeStepRepresentation129
