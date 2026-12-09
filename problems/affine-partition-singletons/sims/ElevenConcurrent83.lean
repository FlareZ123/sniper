import Std
namespace ElevenConcurrent83

def elems := List.range 11
def dirs := List.range 12

def pow11 (x : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => (x*pow11 x n)%11

def choose : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, a::as => (choose k as).map (a::·) ++ choose (k+1) as

/-- Representatives (1,t) and (0,1) for t=11. For the degree-five
    homogeneous Vandermonde kernel of a seven-subset, finite points
    use reciprocal derivatives of the finite-root polynomial; if
    infinity is present its coefficient is -1. -/
def w (S : List Nat) (t : Nat) : Nat :=
  if t==11 then 10 else
    pow11 ((S.filter (fun u => u != t && u != 11)).foldl
      (fun a u => a*(t+11-u)%11) 1) 9

/-- Up to scalar and GL2, a nonzero binary quadratic is a square,
    split with distinct roots, or anisotropic. Choose x^2, xy, x^2-2y^2. -/
def quad (k t : Nat) : Nat :=
  if t==11 then (if k==2 then 9 else 0)
  else if k==0 then 1 else if k==1 then t else (23-(2*t*t)%11)%11

def qmom (k : Nat) (S : List Nat) : Nat × Nat × Nat :=
  S.foldl (fun (a,b,c) t =>
    let v := pow11 (w S t) 2 * pow11 (quad k t) 4 % 11
    if t==11 then (a,b,(c+v)%11)
    else ((a+v)%11,(b+t*v)%11,(c+t*t*v)%11)) (0,0,0)

def excluded (k : Nat) (S : List Nat) : Bool := qmom k S != (0,0,0)

def sq (a : Nat) : Bool := [0,1,3,4,5,9].contains (a%11)
def sqClass := [1,3,4,5,9]
def admissible (a b c : Nat) : Bool :=
  sqClass.all (fun s => sq (a+b*s+c*s*s))

def bc (a : Nat) := elems.flatMap fun b => (elems.filter (admissible a b)).map (b,·)

theorem quadratic_const_one : bc 1 = elems.map (fun b => (b,3*b*b%11)) := by decide

theorem quadratic_const_zero : bc 0 = elems.flatMap (fun b =>
    (elems.filter (fun c => (b==0 && sq c)||(c==0 && sq b))).map (b,·)) := by decide

/-- Fourth and fifth Newton identities force the virtual pair's sum and
    product after subtracting the half-mass pair at plus or minus one. -/
theorem triple_newton (s p : Nat) (hs : s<11) (hp : p<11)
    (h4 : (4*p+1)%11=0) (h5 : (5*p*s)%11=0) : s=0 ∧ p=8 := by
  have hp8 : p=8 := by omega
  subst p
  omega

theorem triple_roots : elems.filter (fun x => (pow11 x 3+2*x)%11==0) = [0,3,8] := by decide

/-- Ordinary polynomial convolution modulo 11. -/
def coeff (a b : List Nat) (k : Nat) : Nat :=
  ((List.range a.length).foldl (fun u i => if i<=k && k-i<b.length then u+a[i]!*b[k-i]! else u) 0)%11

def mul (a b : List Nat) := (List.range (a.length+b.length-1)).map (coeff a b)

def cycMul (a b : List Nat) := (List.range 10).map fun k =>
  ((List.range 10).foldl (fun u i => u+a[i]!*b[(k+10-i)%10]!) 0)%11

/-- After the degree-three/four square equations, the degree-nine cubic
    coefficient factors as (1/4) a*b^2*(a^2+2b)^2: 1/4 mod 11=3. -/
def R (a b : Nat) := [1,a,b,(11-a*b%11)%11,(a*a*b+11-6*b*b%11)%11]

def factorOK (a b : Nat) : Bool :=
  let r := R a b
  coeff (mul r r) r 9 == 3*a*b*b*pow11 (a*a+2*b) 2 %11

theorem local_factor : elems.all (fun a => elems.all (factorOK a)) = true := by decide

def phi := [5,9,0,0,0,1,1,5,6,9]
theorem complex_cube : (cycMul (cycMul phi phi) phi)[5]! = 1 := by decide

set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem q0_0_1_2 : ((choose 4 [3, 4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 2] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_1_3 : ((choose 4 [4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 3] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_1_4 : ((choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 4] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_1_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 5] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_1_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 1, 6] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_1_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [0, 1, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_2_3 : ((choose 4 [4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 2, 3] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_2_4 : ((choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 2, 4] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_2_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 2, 5] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_2_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 2, 6] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_2_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [0, 2, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_3_4 : ((choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 3, 4] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_3_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 3, 5] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_3_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 3, 6] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_3_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [0, 3, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_4_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 4, 5] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_4_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 4, 6] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_4_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [0, 4, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_5_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 5, 6] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_5_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [0, 5, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_0_6_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [0, 6, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_1_2_3 : ((choose 4 [4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [1, 2, 3] ++ xs)).all (excluded 0) = true := by decide
theorem q0_1_2_4 : ((choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [1, 2, 4] ++ xs)).all (excluded 0) = true := by decide
theorem q0_1_2_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [1, 2, 5] ++ xs)).all (excluded 0) = true := by decide
theorem q0_1_2_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 2, 6] ++ xs)).all (excluded 0) = true := by decide
theorem q0_1_2_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [1, 2, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_1_3_4 : ((choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [1, 3, 4] ++ xs)).all (excluded 0) = true := by decide
theorem q0_1_3_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [1, 3, 5] ++ xs)).all (excluded 0) = true := by decide
theorem q0_1_3_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 3, 6] ++ xs)).all (excluded 0) = true := by decide
theorem q0_1_3_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [1, 3, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_1_4_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [1, 4, 5] ++ xs)).all (excluded 0) = true := by decide
theorem q0_1_4_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 4, 6] ++ xs)).all (excluded 0) = true := by decide
theorem q0_1_4_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [1, 4, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_1_5_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 5, 6] ++ xs)).all (excluded 0) = true := by decide
theorem q0_1_5_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [1, 5, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_1_6_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [1, 6, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_2_3_4 : ((choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [2, 3, 4] ++ xs)).all (excluded 0) = true := by decide
theorem q0_2_3_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [2, 3, 5] ++ xs)).all (excluded 0) = true := by decide
theorem q0_2_3_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [2, 3, 6] ++ xs)).all (excluded 0) = true := by decide
theorem q0_2_3_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [2, 3, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_2_4_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [2, 4, 5] ++ xs)).all (excluded 0) = true := by decide
theorem q0_2_4_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [2, 4, 6] ++ xs)).all (excluded 0) = true := by decide
theorem q0_2_4_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [2, 4, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_2_5_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [2, 5, 6] ++ xs)).all (excluded 0) = true := by decide
theorem q0_2_5_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [2, 5, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_2_6_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [2, 6, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_3_4_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [3, 4, 5] ++ xs)).all (excluded 0) = true := by decide
theorem q0_3_4_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [3, 4, 6] ++ xs)).all (excluded 0) = true := by decide
theorem q0_3_4_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [3, 4, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_3_5_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [3, 5, 6] ++ xs)).all (excluded 0) = true := by decide
theorem q0_3_5_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [3, 5, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_3_6_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [3, 6, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_4_5_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [4, 5, 6] ++ xs)).all (excluded 0) = true := by decide
theorem q0_4_5_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [4, 5, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_4_6_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [4, 6, 7] ++ xs)).all (excluded 0) = true := by decide
theorem q0_5_6_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [5, 6, 7] ++ xs)).all (excluded 0) = true := by decide
def groups0 : List (List (List Nat)) := [
  (choose 4 [3, 4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 2] ++ xs),
  (choose 4 [4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 3] ++ xs),
  (choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 4] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 1, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [0, 1, 7] ++ xs),
  (choose 4 [4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 2, 3] ++ xs),
  (choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 2, 4] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 2, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 2, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [0, 2, 7] ++ xs),
  (choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 3, 4] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 3, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 3, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [0, 3, 7] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 4, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 4, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [0, 4, 7] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 5, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [0, 5, 7] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [0, 6, 7] ++ xs),
  (choose 4 [4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [1, 2, 3] ++ xs),
  (choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [1, 2, 4] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [1, 2, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 2, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [1, 2, 7] ++ xs),
  (choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [1, 3, 4] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [1, 3, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 3, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [1, 3, 7] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [1, 4, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 4, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [1, 4, 7] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 5, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [1, 5, 7] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [1, 6, 7] ++ xs),
  (choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [2, 3, 4] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [2, 3, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [2, 3, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [2, 3, 7] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [2, 4, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [2, 4, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [2, 4, 7] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [2, 5, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [2, 5, 7] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [2, 6, 7] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [3, 4, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [3, 4, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [3, 4, 7] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [3, 5, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [3, 5, 7] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [3, 6, 7] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [4, 5, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [4, 5, 7] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [4, 6, 7] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [5, 6, 7] ++ xs)
]
theorem cover0 : groups0.flatten = choose 7 dirs := by decide
theorem exclude0 : groups0.all (fun g => g.all (excluded 0)) = true := by
  simp only [groups0, List.all_cons, List.all_nil, q0_0_1_2, q0_0_1_3, q0_0_1_4, q0_0_1_5, q0_0_1_6, q0_0_1_7, q0_0_2_3, q0_0_2_4, q0_0_2_5, q0_0_2_6, q0_0_2_7, q0_0_3_4, q0_0_3_5, q0_0_3_6, q0_0_3_7, q0_0_4_5, q0_0_4_6, q0_0_4_7, q0_0_5_6, q0_0_5_7, q0_0_6_7, q0_1_2_3, q0_1_2_4, q0_1_2_5, q0_1_2_6, q0_1_2_7, q0_1_3_4, q0_1_3_5, q0_1_3_6, q0_1_3_7, q0_1_4_5, q0_1_4_6, q0_1_4_7, q0_1_5_6, q0_1_5_7, q0_1_6_7, q0_2_3_4, q0_2_3_5, q0_2_3_6, q0_2_3_7, q0_2_4_5, q0_2_4_6, q0_2_4_7, q0_2_5_6, q0_2_5_7, q0_2_6_7, q0_3_4_5, q0_3_4_6, q0_3_4_7, q0_3_5_6, q0_3_5_7, q0_3_6_7, q0_4_5_6, q0_4_5_7, q0_4_6_7, q0_5_6_7, Bool.true_and]

theorem q1_0_1_2 : ((choose 4 [3, 4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 2] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_1_3 : ((choose 4 [4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 3] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_1_4 : ((choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 4] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_1_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 5] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_1_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 1, 6] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_1_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [0, 1, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_2_3 : ((choose 4 [4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 2, 3] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_2_4 : ((choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 2, 4] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_2_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 2, 5] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_2_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 2, 6] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_2_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [0, 2, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_3_4 : ((choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 3, 4] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_3_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 3, 5] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_3_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 3, 6] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_3_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [0, 3, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_4_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 4, 5] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_4_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 4, 6] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_4_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [0, 4, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_5_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 5, 6] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_5_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [0, 5, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_0_6_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [0, 6, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_1_2_3 : ((choose 4 [4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [1, 2, 3] ++ xs)).all (excluded 1) = true := by decide
theorem q1_1_2_4 : ((choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [1, 2, 4] ++ xs)).all (excluded 1) = true := by decide
theorem q1_1_2_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [1, 2, 5] ++ xs)).all (excluded 1) = true := by decide
theorem q1_1_2_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 2, 6] ++ xs)).all (excluded 1) = true := by decide
theorem q1_1_2_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [1, 2, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_1_3_4 : ((choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [1, 3, 4] ++ xs)).all (excluded 1) = true := by decide
theorem q1_1_3_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [1, 3, 5] ++ xs)).all (excluded 1) = true := by decide
theorem q1_1_3_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 3, 6] ++ xs)).all (excluded 1) = true := by decide
theorem q1_1_3_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [1, 3, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_1_4_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [1, 4, 5] ++ xs)).all (excluded 1) = true := by decide
theorem q1_1_4_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 4, 6] ++ xs)).all (excluded 1) = true := by decide
theorem q1_1_4_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [1, 4, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_1_5_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 5, 6] ++ xs)).all (excluded 1) = true := by decide
theorem q1_1_5_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [1, 5, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_1_6_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [1, 6, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_2_3_4 : ((choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [2, 3, 4] ++ xs)).all (excluded 1) = true := by decide
theorem q1_2_3_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [2, 3, 5] ++ xs)).all (excluded 1) = true := by decide
theorem q1_2_3_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [2, 3, 6] ++ xs)).all (excluded 1) = true := by decide
theorem q1_2_3_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [2, 3, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_2_4_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [2, 4, 5] ++ xs)).all (excluded 1) = true := by decide
theorem q1_2_4_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [2, 4, 6] ++ xs)).all (excluded 1) = true := by decide
theorem q1_2_4_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [2, 4, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_2_5_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [2, 5, 6] ++ xs)).all (excluded 1) = true := by decide
theorem q1_2_5_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [2, 5, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_2_6_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [2, 6, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_3_4_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [3, 4, 5] ++ xs)).all (excluded 1) = true := by decide
theorem q1_3_4_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [3, 4, 6] ++ xs)).all (excluded 1) = true := by decide
theorem q1_3_4_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [3, 4, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_3_5_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [3, 5, 6] ++ xs)).all (excluded 1) = true := by decide
theorem q1_3_5_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [3, 5, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_3_6_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [3, 6, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_4_5_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [4, 5, 6] ++ xs)).all (excluded 1) = true := by decide
theorem q1_4_5_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [4, 5, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_4_6_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [4, 6, 7] ++ xs)).all (excluded 1) = true := by decide
theorem q1_5_6_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [5, 6, 7] ++ xs)).all (excluded 1) = true := by decide
def groups1 : List (List (List Nat)) := [
  (choose 4 [3, 4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 2] ++ xs),
  (choose 4 [4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 3] ++ xs),
  (choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 4] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 1, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [0, 1, 7] ++ xs),
  (choose 4 [4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 2, 3] ++ xs),
  (choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 2, 4] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 2, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 2, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [0, 2, 7] ++ xs),
  (choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 3, 4] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 3, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 3, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [0, 3, 7] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 4, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 4, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [0, 4, 7] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 5, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [0, 5, 7] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [0, 6, 7] ++ xs),
  (choose 4 [4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [1, 2, 3] ++ xs),
  (choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [1, 2, 4] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [1, 2, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 2, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [1, 2, 7] ++ xs),
  (choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [1, 3, 4] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [1, 3, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 3, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [1, 3, 7] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [1, 4, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 4, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [1, 4, 7] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 5, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [1, 5, 7] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [1, 6, 7] ++ xs),
  (choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [2, 3, 4] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [2, 3, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [2, 3, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [2, 3, 7] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [2, 4, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [2, 4, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [2, 4, 7] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [2, 5, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [2, 5, 7] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [2, 6, 7] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [3, 4, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [3, 4, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [3, 4, 7] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [3, 5, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [3, 5, 7] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [3, 6, 7] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [4, 5, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [4, 5, 7] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [4, 6, 7] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [5, 6, 7] ++ xs)
]
theorem cover1 : groups1.flatten = choose 7 dirs := by decide
theorem exclude1 : groups1.all (fun g => g.all (excluded 1)) = true := by
  simp only [groups1, List.all_cons, List.all_nil, q1_0_1_2, q1_0_1_3, q1_0_1_4, q1_0_1_5, q1_0_1_6, q1_0_1_7, q1_0_2_3, q1_0_2_4, q1_0_2_5, q1_0_2_6, q1_0_2_7, q1_0_3_4, q1_0_3_5, q1_0_3_6, q1_0_3_7, q1_0_4_5, q1_0_4_6, q1_0_4_7, q1_0_5_6, q1_0_5_7, q1_0_6_7, q1_1_2_3, q1_1_2_4, q1_1_2_5, q1_1_2_6, q1_1_2_7, q1_1_3_4, q1_1_3_5, q1_1_3_6, q1_1_3_7, q1_1_4_5, q1_1_4_6, q1_1_4_7, q1_1_5_6, q1_1_5_7, q1_1_6_7, q1_2_3_4, q1_2_3_5, q1_2_3_6, q1_2_3_7, q1_2_4_5, q1_2_4_6, q1_2_4_7, q1_2_5_6, q1_2_5_7, q1_2_6_7, q1_3_4_5, q1_3_4_6, q1_3_4_7, q1_3_5_6, q1_3_5_7, q1_3_6_7, q1_4_5_6, q1_4_5_7, q1_4_6_7, q1_5_6_7, Bool.true_and]

theorem q2_0_1_2 : ((choose 4 [3, 4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 2] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_1_3 : ((choose 4 [4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 3] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_1_4 : ((choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 4] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_1_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 5] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_1_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 1, 6] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_1_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [0, 1, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_2_3 : ((choose 4 [4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 2, 3] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_2_4 : ((choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 2, 4] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_2_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 2, 5] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_2_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 2, 6] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_2_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [0, 2, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_3_4 : ((choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 3, 4] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_3_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 3, 5] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_3_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 3, 6] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_3_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [0, 3, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_4_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 4, 5] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_4_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 4, 6] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_4_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [0, 4, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_5_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 5, 6] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_5_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [0, 5, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_0_6_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [0, 6, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_1_2_3 : ((choose 4 [4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [1, 2, 3] ++ xs)).all (excluded 2) = true := by decide
theorem q2_1_2_4 : ((choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [1, 2, 4] ++ xs)).all (excluded 2) = true := by decide
theorem q2_1_2_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [1, 2, 5] ++ xs)).all (excluded 2) = true := by decide
theorem q2_1_2_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 2, 6] ++ xs)).all (excluded 2) = true := by decide
theorem q2_1_2_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [1, 2, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_1_3_4 : ((choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [1, 3, 4] ++ xs)).all (excluded 2) = true := by decide
theorem q2_1_3_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [1, 3, 5] ++ xs)).all (excluded 2) = true := by decide
theorem q2_1_3_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 3, 6] ++ xs)).all (excluded 2) = true := by decide
theorem q2_1_3_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [1, 3, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_1_4_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [1, 4, 5] ++ xs)).all (excluded 2) = true := by decide
theorem q2_1_4_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 4, 6] ++ xs)).all (excluded 2) = true := by decide
theorem q2_1_4_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [1, 4, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_1_5_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 5, 6] ++ xs)).all (excluded 2) = true := by decide
theorem q2_1_5_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [1, 5, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_1_6_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [1, 6, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_2_3_4 : ((choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [2, 3, 4] ++ xs)).all (excluded 2) = true := by decide
theorem q2_2_3_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [2, 3, 5] ++ xs)).all (excluded 2) = true := by decide
theorem q2_2_3_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [2, 3, 6] ++ xs)).all (excluded 2) = true := by decide
theorem q2_2_3_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [2, 3, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_2_4_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [2, 4, 5] ++ xs)).all (excluded 2) = true := by decide
theorem q2_2_4_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [2, 4, 6] ++ xs)).all (excluded 2) = true := by decide
theorem q2_2_4_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [2, 4, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_2_5_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [2, 5, 6] ++ xs)).all (excluded 2) = true := by decide
theorem q2_2_5_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [2, 5, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_2_6_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [2, 6, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_3_4_5 : ((choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [3, 4, 5] ++ xs)).all (excluded 2) = true := by decide
theorem q2_3_4_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [3, 4, 6] ++ xs)).all (excluded 2) = true := by decide
theorem q2_3_4_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [3, 4, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_3_5_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [3, 5, 6] ++ xs)).all (excluded 2) = true := by decide
theorem q2_3_5_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [3, 5, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_3_6_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [3, 6, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_4_5_6 : ((choose 4 [7, 8, 9, 10, 11]).map (fun xs => [4, 5, 6] ++ xs)).all (excluded 2) = true := by decide
theorem q2_4_5_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [4, 5, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_4_6_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [4, 6, 7] ++ xs)).all (excluded 2) = true := by decide
theorem q2_5_6_7 : ((choose 4 [8, 9, 10, 11]).map (fun xs => [5, 6, 7] ++ xs)).all (excluded 2) = true := by decide
def groups2 : List (List (List Nat)) := [
  (choose 4 [3, 4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 2] ++ xs),
  (choose 4 [4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 3] ++ xs),
  (choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 4] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 1, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 1, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [0, 1, 7] ++ xs),
  (choose 4 [4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 2, 3] ++ xs),
  (choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 2, 4] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 2, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 2, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [0, 2, 7] ++ xs),
  (choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [0, 3, 4] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 3, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 3, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [0, 3, 7] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [0, 4, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 4, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [0, 4, 7] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [0, 5, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [0, 5, 7] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [0, 6, 7] ++ xs),
  (choose 4 [4, 5, 6, 7, 8, 9, 10, 11]).map (fun xs => [1, 2, 3] ++ xs),
  (choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [1, 2, 4] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [1, 2, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 2, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [1, 2, 7] ++ xs),
  (choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [1, 3, 4] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [1, 3, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 3, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [1, 3, 7] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [1, 4, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 4, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [1, 4, 7] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [1, 5, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [1, 5, 7] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [1, 6, 7] ++ xs),
  (choose 4 [5, 6, 7, 8, 9, 10, 11]).map (fun xs => [2, 3, 4] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [2, 3, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [2, 3, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [2, 3, 7] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [2, 4, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [2, 4, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [2, 4, 7] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [2, 5, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [2, 5, 7] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [2, 6, 7] ++ xs),
  (choose 4 [6, 7, 8, 9, 10, 11]).map (fun xs => [3, 4, 5] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [3, 4, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [3, 4, 7] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [3, 5, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [3, 5, 7] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [3, 6, 7] ++ xs),
  (choose 4 [7, 8, 9, 10, 11]).map (fun xs => [4, 5, 6] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [4, 5, 7] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [4, 6, 7] ++ xs),
  (choose 4 [8, 9, 10, 11]).map (fun xs => [5, 6, 7] ++ xs)
]
theorem cover2 : groups2.flatten = choose 7 dirs := by decide
theorem exclude2 : groups2.all (fun g => g.all (excluded 2)) = true := by
  simp only [groups2, List.all_cons, List.all_nil, q2_0_1_2, q2_0_1_3, q2_0_1_4, q2_0_1_5, q2_0_1_6, q2_0_1_7, q2_0_2_3, q2_0_2_4, q2_0_2_5, q2_0_2_6, q2_0_2_7, q2_0_3_4, q2_0_3_5, q2_0_3_6, q2_0_3_7, q2_0_4_5, q2_0_4_6, q2_0_4_7, q2_0_5_6, q2_0_5_7, q2_0_6_7, q2_1_2_3, q2_1_2_4, q2_1_2_5, q2_1_2_6, q2_1_2_7, q2_1_3_4, q2_1_3_5, q2_1_3_6, q2_1_3_7, q2_1_4_5, q2_1_4_6, q2_1_4_7, q2_1_5_6, q2_1_5_7, q2_1_6_7, q2_2_3_4, q2_2_3_5, q2_2_3_6, q2_2_3_7, q2_2_4_5, q2_2_4_6, q2_2_4_7, q2_2_5_6, q2_2_5_7, q2_2_6_7, q2_3_4_5, q2_3_4_6, q2_3_4_7, q2_3_5_6, q2_3_5_7, q2_3_6_7, q2_4_5_6, q2_4_5_7, q2_4_6_7, q2_5_6_7, Bool.true_and]

#print axioms quadratic_const_one
#print axioms quadratic_const_zero
#print axioms triple_newton
#print axioms triple_roots
#print axioms local_factor
#print axioms complex_cube
#print axioms cover0
#print axioms cover1
#print axioms cover2
#print axioms exclude0
#print axioms exclude1
#print axioms exclude2
end ElevenConcurrent83
