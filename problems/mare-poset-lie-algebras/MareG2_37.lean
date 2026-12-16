import Std
namespace MareG2Tree37

abbrev R := Int
abbrev Mat := Nat → Nat → R

def add (A B : Mat) : Mat := fun i j => A i j + B i j
def sub (A B : Mat) : Mat := fun i j => A i j - B i j
def trans (A : Mat) : Mat := fun i j => A j i
def mul (A B : Mat) : Mat := fun i j => A i 0 * B 0 j + A i 1 * B 1 j + A i 2 * B 2 j + A i 3 * B 3 j + A i 4 * B 4 j + A i 5 * B 5 j + A i 6 * B 6 j
def comm (A B : Mat) : Mat := sub (mul A B) (mul B A)
def trace (A : Mat) : R := A 0 0 + A 1 1 + A 2 2 + A 3 3 + A 4 4 + A 5 5 + A 6 6
def defect (A : Mat) : R := let B := mul A A; 4 * trace (mul B B) - trace B * trace B


def up0 (b0 b1 b2 b3 b4 b5 : Bool) : Mat := fun i j =>
  if i = 1 ∧ j = 0 then 1-(if b0 then 1 else 0) else
  if i = 0 ∧ j = 1 then (if b0 then 1 else 0) else
  if i = 2 ∧ j = 1 then 1-(if b1 then 1 else 0) else
  if i = 1 ∧ j = 2 then (if b1 then 1 else 0) else
  if i = 3 ∧ j = 2 then 1-(if b2 then 1 else 0) else
  if i = 2 ∧ j = 3 then (if b2 then 1 else 0) else
  if i = 4 ∧ j = 3 then 1-(if b3 then 1 else 0) else
  if i = 3 ∧ j = 4 then (if b3 then 1 else 0) else
  if i = 5 ∧ j = 0 then 1-(if b4 then 1 else 0) else
  if i = 0 ∧ j = 5 then (if b4 then 1 else 0) else
  if i = 6 ∧ j = 0 then 1-(if b5 then 1 else 0) else
  if i = 0 ∧ j = 6 then (if b5 then 1 else 0) else
  0

def up1 (b0 b1 b2 b3 b4 b5 : Bool) : Mat := fun i j =>
  if i = 1 ∧ j = 0 then 1-(if b0 then 1 else 0) else
  if i = 0 ∧ j = 1 then (if b0 then 1 else 0) else
  if i = 2 ∧ j = 1 then 1-(if b1 then 1 else 0) else
  if i = 1 ∧ j = 2 then (if b1 then 1 else 0) else
  if i = 3 ∧ j = 2 then 1-(if b2 then 1 else 0) else
  if i = 2 ∧ j = 3 then (if b2 then 1 else 0) else
  if i = 4 ∧ j = 0 then 1-(if b3 then 1 else 0) else
  if i = 0 ∧ j = 4 then (if b3 then 1 else 0) else
  if i = 5 ∧ j = 4 then 1-(if b4 then 1 else 0) else
  if i = 4 ∧ j = 5 then (if b4 then 1 else 0) else
  if i = 6 ∧ j = 0 then 1-(if b5 then 1 else 0) else
  if i = 0 ∧ j = 6 then (if b5 then 1 else 0) else
  0

def up2 (b0 b1 b2 b3 b4 b5 : Bool) : Mat := fun i j =>
  if i = 1 ∧ j = 0 then 1-(if b0 then 1 else 0) else
  if i = 0 ∧ j = 1 then (if b0 then 1 else 0) else
  if i = 2 ∧ j = 1 then 1-(if b1 then 1 else 0) else
  if i = 1 ∧ j = 2 then (if b1 then 1 else 0) else
  if i = 3 ∧ j = 0 then 1-(if b2 then 1 else 0) else
  if i = 0 ∧ j = 3 then (if b2 then 1 else 0) else
  if i = 4 ∧ j = 3 then 1-(if b3 then 1 else 0) else
  if i = 3 ∧ j = 4 then (if b3 then 1 else 0) else
  if i = 5 ∧ j = 0 then 1-(if b4 then 1 else 0) else
  if i = 0 ∧ j = 5 then (if b4 then 1 else 0) else
  if i = 6 ∧ j = 5 then 1-(if b5 then 1 else 0) else
  if i = 5 ∧ j = 6 then (if b5 then 1 else 0) else
  0

def certificate (U : Mat) : Bool :=
  let D := trans U
  let H := comm U D
  defect H != 0 || defect (add H (add U D)) != 0 || defect (add (comm H U) (comm D H)) != 0



set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem shape0 (b0 b1 b2 b3 b4 b5 : Bool) : certificate (up0 b0 b1 b2 b3 b4 b5) = true := by
  simp only [certificate, defect, comm, trans, mul, add, sub, trace, up0]
  simp
  cases b0 <;> cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;> cases b5 <;> decide
#print axioms shape0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem shape1 (b0 b1 b2 b3 b4 b5 : Bool) : certificate (up1 b0 b1 b2 b3 b4 b5) = true := by
  simp only [certificate, defect, comm, trans, mul, add, sub, trace, up1]
  simp
  cases b0 <;> cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;> cases b5 <;> decide
#print axioms shape1

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem shape2 (b0 b1 b2 b3 b4 b5 : Bool) : certificate (up2 b0 b1 b2 b3 b4 b5) = true := by
  simp only [certificate, defect, comm, trans, mul, add, sub, trace, up2]
  simp
  cases b0 <;> cases b1 <;> cases b2 <;> cases b3 <;> cases b4 <;> cases b5 <;> decide
#print axioms shape2

end MareG2Tree37
