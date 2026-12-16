import Std

def b0 (l : Nat) : Nat := l % 2
def b1 (l : Nat) : Nat := (l / 2) % 2
def b2 (l : Nat) : Nat := (l / 4) % 2
def pop (l : Nat) : Nat := b0 l + b1 l + b2 l
def q (hub a b c : Nat) : Nat := hub + pop a + pop b + pop c
def cut (hub a b c : Nat) : Nat :=
  let A := b0 a + b0 b + b0 c
  let B := b1 a + b1 b + b1 c
  pop a * (3-pop a) + pop b * (3-pop b) + pop c * (3-pop c) + A*(3-A) + (if hub == 0 then A+B else 6-A-B)
def valid (hub a b c : Nat) : Bool :=
  if q hub a b c > 0 && q hub a b c <= 5 then
    (6*hub <= cut hub a b c) && (4*q hub a b c <= 3*cut hub a b c)
  else true

theorem all_profiles : (List.range 2).all (fun h => (List.range 8).all (fun a => (List.range 8).all (fun b => (List.range 8).all (fun c => valid h a b c)))) = true := by decide
theorem exact_lobe : q 0 7 0 0 = 3 ∧ cut 0 7 0 0 = 4 := by decide
theorem tight_lobe : q 1 7 0 0 = 4 ∧ cut 1 7 0 0 = 6 := by decide
theorem tight_hub : cut 1 0 0 0 = 6 := by decide
theorem strict_gap : 3*6 < 5*4 := by decide

#print axioms all_profiles
#print axioms exact_lobe
#print axioms tight_lobe
#print axioms tight_hub
#print axioms strict_gap
