import Std

set_option maxHeartbeats 3000000 in
theorem fifthNumerator (t : Int) :
  1-(1+t)^5+5*t*(1+t)^4 =
  t^2*(4*t^3+15*t^2+20*t+10) := by grind

set_option maxHeartbeats 3000000 in
theorem fifthRemainder (t : Int) :
  4*t^3+15*t^2+20*t+10-10*(1+t)^4+20*t*(1+t)^5 =
  t^2*(20*t^4+100*t^3+190*t^2+164*t+55) := by grind

set_option maxHeartbeats 3000000 in
theorem fourthMode (z w c Y U B : Int)
  (h : U = Y+(z+w)*Y*U+w*z*Y*U^2) :
  10*z^2*U^2 + (-20*z^3*U^3+z^4*U^4*B-(c+5*w)*Y*z*U)*(1+z*U) =
  (z*(10*z-c-5*w)*Y*U + 10*z^2*(w-2*z)*Y*U^2*(1-2*z*U) +
   z^4*(U^4*B-60*Y*U^3-20*w*Y*U^4))*(1+z*U) := by
  grind

def choose (n k : Nat) : Nat :=
  match n,k with
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => choose n k + choose n (k+1)

theorem binomialParity :
  (List.range 9).map (fun i => (choose 8 i) % 2) = [1,0,0,0,0,0,0,0,1] ∧
  (List.range 6).map (fun i => (choose 5 i) % 2) = [1,1,0,0,1,1] ∧
  (List.range 4).map (fun i => (choose 3 i) % 2) = [1,1,1,1] := by decide

def invCoeff (r z : Int) (n : Nat) : Int :=
  if n = 0 then 1 else
    (if n >= 7 then r * invCoeff r z (n-7) else 0) +
    (if n >= 8 then invCoeff r z (n-8) else 0) -
    (if n >= 15 then (z+r) * invCoeff r z (n-15) else 0)
termination_by n

theorem inverse33to35 (r z : Int) :
  invCoeff r z 33 = 0 ∧ invCoeff r z 34 = 0 ∧ invCoeff r z 35 = r^5 := by
  simp [invCoeff]
  grind

theorem c30atC31zero (z : Int) : (3*z)^2 - 4*(3*z)*z + z^2 = -2*z^2 := by grind
#print axioms fifthNumerator
#print axioms fifthRemainder
#print axioms fourthMode
#print axioms binomialParity
#print axioms inverse33to35
#print axioms c30atC31zero
