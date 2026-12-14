import Std

namespace DeficitSpan15

-- A cover of the whole tail must fit both the total-pair cap and span cap.
theorem span_capacity (k best E P T X Y dv du : Nat)
    (hP : P+X=E) (hT : T+Y=E-1)
    (hdv : dv≤P) (hdu : du≤T)
    (hcover : k+1≤best+X*du+Y*dv+X*Y) :
    k+1+P*T≤best+E*(E-1) := by
  have h1 := Nat.mul_le_mul_left X hdu
  have h2 := Nat.mul_le_mul_left Y hdv
  have h3 : E*(E-1)=(P+X)*(T+Y) := by rw [hP,hT]
  rw [Nat.add_mul, Nat.mul_add, Nat.mul_add] at h3
  rw [Nat.mul_comm P Y] at h3
  omega

-- Last V exponent reaches just one slot in the tail.  If all U exponents
-- are more than k apart, the bound is sharp k<=E-1.
theorem sparse_u_bound (k a E : Nat) (ha : a≤E) (hcov : k+1≤1+(a-1))
    (hp : 1≤a) : k+1≤E := by omega

def mergeFuel : Nat → List Nat → List Nat → List Nat
  | 0, xs, ys => xs ++ ys
  | _+1, [], ys => ys
  | _+1, xs, [] => xs
  | n+1, x::xs, y::ys =>
      if x <= y then x :: mergeFuel n xs (y::ys)
      else y :: mergeFuel n (x::xs) ys

def mergePairs : List (List Nat) → List (List Nat)
  | [] => []
  | [xs] => [xs]
  | xs::ys::zs => mergeFuel (xs.length + ys.length) xs ys :: mergePairs zs

def mergeRounds : Nat → List (List Nat) → List Nat
  | 0, xs => xs.flatten
  | _+1, [] => []
  | _+1, [xs] => xs
  | n+1, xs => mergeRounds n (mergePairs xs)

def sortSmall (xs : List Nat) : List Nat :=
  mergeRounds xs.length (xs.map (fun x => [x]))

def cert (L p : Nat) (v w : List Nat) : Bool :=
  let vw := v.flatMap (fun i => w.map (i + ·))
  v.all (· < L) && w.all (· < p) &&
  (sortSmall (w ++ vw ++ v.map (p + ·)) ==
    sortSmall (w.map (L + ·) ++ vw.map (1 + ·) ++ v))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass15_1 : cert 15 12
  [2, 3, 4, 4, 5, 6, 6, 7, 8, 8, 9, 10, 10, 11, 12]
  [2, 3, 4, 7, 8, 9] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass15_2 : cert 33 32
  [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30]
  [2, 5, 8, 11, 14, 17, 20, 23, 26, 29] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass15_3 : cert 45 8
  [2, 4, 6, 11, 13, 15, 20, 22, 24, 29, 31, 33, 38, 40, 42]
  [2, 5] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass15_4 : cert 65 64
  [4, 8, 12, 16, 20, 24, 28, 32, 36, 40, 44, 48, 52, 56, 60]
  [4, 9, 14, 19, 24, 29, 34, 39, 44, 49, 54, 59] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass15_5 : cert 75 24
  [4, 8, 12, 16, 20, 29, 33, 37, 41, 45, 54, 58, 62, 66, 70]
  [4, 9, 14, 19] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass15_6 : cert 45 40
  [10, 11, 12, 13, 14, 20, 21, 22, 23, 24, 30, 31, 32, 33, 34]
  [10, 11, 12, 13, 14, 25, 26, 27, 28, 29] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass15_7 : cert 75 72
  [12, 13, 14, 24, 25, 26, 36, 37, 38, 48, 49, 50, 60, 61, 62]
  [12, 13, 14, 27, 28, 29, 42, 43, 44, 57, 58, 59] = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem mass15_8 : cert 225 224
  [14, 28, 42, 56, 70, 84, 98, 112, 126, 140, 154, 168, 182, 196, 210]
  [14, 29, 44, 59, 74, 89, 104, 119, 134, 149, 164, 179, 194, 209] = true := by decide

#print axioms span_capacity
#print axioms sparse_u_bound
#print axioms mass15_1
#print axioms mass15_2
#print axioms mass15_3
#print axioms mass15_4
#print axioms mass15_5
#print axioms mass15_6
#print axioms mass15_7
#print axioms mass15_8
end DeficitSpan15
