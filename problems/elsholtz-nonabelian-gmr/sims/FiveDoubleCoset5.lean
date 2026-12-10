import Std

namespace FiveDoubleCoset5

-- Integer coefficient certificate. (c,d) represents c+d*t.
abbrev Lin := Int × Int
abbrev W := Lin × Lin × Lin × Lin

def plus (u v : Lin) : Lin := (u.1+v.1,u.2+v.2)
def neg (u : Lin) : Lin := (-u.1,-u.2)
def minus (u v : Lin) : Lin := plus u (neg v)
def timesT (u : Lin) : Lin := (0,u.1)
def oneW : W := ((1,0),(0,0),(0,0),(0,0))

-- Right multiplication by A and B in the basis (1,A,B,AB),
-- with trace(A)=trace(B)=-1 and trace(AB)=t.
-- Option rejects any multiplication where a quadratic coefficient
-- would be discarded, so the certificate checks affine exactness.
def mulA (w : W) : Option W :=
  let (c,d,e,f) := w
  if e.2 == 0 && f.2 == 0 then
    some (plus (minus (neg d) e) (plus (timesT e) f),
          plus (minus (minus c d) e) (timesT f),
          minus f e, neg e)
  else none

def mulB (w : W) : W :=
  let (c,d,e,f) := w
  (neg e,neg f,minus c e,minus d f)

def powA : Nat → W → Option W
  | 0,w => some w
  | n+1,w => do powA n (← mulA w)

def powB : Nat → W → W
  | 0,w => w
  | n+1,w => powB n (mulB w)

def makeW (i r s : Nat) : Option W := do
  let w ← powA r oneW
  let w ← if i == 0 then some w else
    powA (1+(i-1)%2) (powB (1+(i-1)/2) w)
  pure (powB s w)

def options : List (Option W) :=
  (List.range 5).flatMap fun i =>
    (List.range 3).flatMap fun r =>
      (List.range 3).map fun s => makeW i r s

def words : List W := options.filterMap id

def parts (w : W) : List Lin := [w.1,w.2.1,w.2.2.1,w.2.2.2]

def scale (s : Int) (x : Lin) : Lin := (s*x.1,s*x.2)
def differences (u v : W) (s : Int) : List Lin :=
  List.zipWith (fun x y => minus x (scale s y)) (parts u) (parts v)

-- p=0 denotes arbitrary characteristic other than 2,3 (including zero).
def unit (p : Int) (a : Int) : Bool :=
  if p == 0 then [1,2,3,4,6,8,9].contains a.natAbs
  else a % p != 0

def vanishes (p a : Int) : Bool :=
  if p == 0 then a == 0 else a % p == 0

-- One nonzero constant; or a nonzero 2x2 determinant; or an equation
-- forcing t to belong to {-1,0,1,2}. Each alternative is a universal
-- obstruction to equality in any field of the indicated characteristic.
def separates (p : Int) (d : List Lin) : Bool :=
  d.any (fun x => vanishes p x.2 && unit p x.1) ||
  d.any (fun x => d.any (fun y => unit p (x.1*y.2-x.2*y.1))) ||
  d.any (fun x => unit p x.2 && [-1,0,1,2].any (fun r => vanishes p (x.1+r*x.2)))

def allPairs (p : Int) : Bool :=
  (List.range words.length).all fun i =>
    (List.range words.length).all fun j =>
      if i < j then
        let u := words[i]!
        let v := words[j]!
        separates p (differences u v 1) && separates p (differences u v (-1))
      else true

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_affine : options.length = 45 ∧ options.all Option.isSome = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem separation_generic : allPairs 0 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem separation_char2 : allPairs 2 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem separation_char3 : allPairs 3 = true := by decide

-- Direct PSL(3,3) witness. All arithmetic is exact on F_3 matrices.
abbrev Mat := Fin 3 → Fin 3 → Fin 3

def I : Mat := fun i j => if i == j then 1 else 0
def A : Mat := fun i j => if i == j || (i == 0 && j == 1) || (i == 1 && j == 2) then 1 else 0
def B : Mat := fun i j => if i == j || (i == 1 && j == 0) || (i == 2 && j == 1) then 1 else 0

def mul (a b : Mat) : Mat := fun i j => a i 0*b 0 j + a i 1*b 1 j + a i 2*b 2 j

def power (a : Mat) : Nat → Mat
  | 0 => I
  | n+1 => mul (power a n) a

def encode (a : Mat) : List Nat :=
  (List.finRange 3).flatMap fun i => (List.finRange 3).map fun j => (a i j).val

def mats : List (List Nat) := (List.range 5).flatMap fun i =>
    (List.range 3).flatMap fun r =>
      (List.range 3).map fun s =>
        let x := if i == 0 then I else mul (power B (1+(i-1)/2)) (power A (1+(i-1)%2))
        encode (mul (mul (power A r) x) (power B s))

theorem orderA : encode (power A 3) = encode I ∧ encode A ≠ encode I := by decide
theorem orderB : encode (power B 3) = encode I ∧ encode B ≠ encode I := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem psl3_distinct : mats.length = 45 ∧ mats.eraseDups.length = 45 := by decide

-- Order-155 GMR witness: distinct nonzero K-orbits of six differences.
def orbit (d : Nat) : List Nat := [1,2,4,8,16].map (fun k => d*k%31)
def diffs : List Nat := [1,6,5,30,25,26]
def allOrbits : List Nat := diffs.flatMap orbit
theorem all_nonzero : allOrbits.eraseDups.length = 30 ∧ !(allOrbits.contains 0) = true := by decide
theorem order155_strict : 155^3 > 35^2*55^2 := by decide

#print axioms exact_affine
#print axioms separation_generic
#print axioms separation_char2
#print axioms separation_char3
#print axioms orderA
#print axioms orderB
#print axioms psl3_distinct
#print axioms all_nonzero
#print axioms order155_strict

end FiveDoubleCoset5
