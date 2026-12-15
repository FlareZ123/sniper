import Std

namespace AnchorlessWitness8

def outMask : Nat → Nat
  | 0 => 24
  | 1 => 1
  | 2 => 3
  | 3 => 6
  | 4 => 14
  | _ => 0

def has (s i : Nat) : Bool := Nat.testBit s i
def arc (i j : Nat) : Bool := Nat.testBit (outMask i) j

def size5 (s : Nat) : Nat :=
  (if has s 0 then 1 else 0) + (if has s 1 then 1 else 0) +
  (if has s 2 then 1 else 0) + (if has s 3 then 1 else 0) +
  (if has s 4 then 1 else 0)

def cyclicOn (s i j k : Nat) : Bool :=
  has s i && has s j && has s k &&
    ((arc i j && arc j k && arc k i) || (arc i k && arc k j && arc j i))

def acyclic (s : Nat) : Bool :=
  !(List.range 5).any (fun i =>
    (List.range 5).any (fun j =>
      (List.range 5).any (fun k =>
        (i != j) && (j != k) && (k != i) && cyclicOn s i j k)))

def slide (s t : Nat) : Bool :=
  acyclic s && acyclic t &&
    (List.range 5).any (fun x =>
      (List.range 5).any (fun y =>
        has s x && !(has s y) && arc x y &&
          (t == s - 2^x + 2^y)))

def maxFour : List Nat :=
  (List.range 32).filter (fun s => acyclic s && size5 s == 4)

def incomingToSeven : Bool :=
  (List.range 32).any (fun s => size5 s == 3 && acyclic s && s != 7 && slide s 7)

theorem anchorless_child_has_acyclic_three_set : acyclic 7 = true := by decide

theorem anchorless_child_maximum_size_is_four :
    (List.range 32).any (fun s => acyclic s && size5 s == 4) = true ∧
    (List.range 32).all (fun s => !(acyclic s && size5 s == 5)) = true := by decide

theorem unique_maximum_four_set : maxFour = [30] := by decide

theorem anchorless_three_set_is_not_extendible :
    ∀ m ∈ maxFour, (7 &&& m) != 7 := by decide

theorem anchorless_three_set_has_no_incoming_slide : incomingToSeven = false := by decide

theorem anchorless_three_set_has_outgoing_slides : slide 7 14 = true ∧ slide 7 22 = true := by decide

#print axioms anchorless_child_has_acyclic_three_set
#print axioms anchorless_child_maximum_size_is_four
#print axioms unique_maximum_four_set
#print axioms anchorless_three_set_is_not_extendible
#print axioms anchorless_three_set_has_no_incoming_slide
#print axioms anchorless_three_set_has_outgoing_slides

end AnchorlessWitness8
