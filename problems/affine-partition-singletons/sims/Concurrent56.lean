import Std
open List
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace Concurrent56

def pw (p x : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => x * pw p x n % p

def sub (p a b : Nat) := (a+p-b%p)%p
def neg (p a : Nat) := sub p 0 a
def inv (p a : Nat) := pw p a (p-2)
def vals (p : Nat) := List.range p
def nz (p : Nat) := (vals p).drop 1
def poly (p : Nat) (cs : List Nat) (x : Nat) := cs.reverse.foldl (fun r c => (r*x+c)%p) 0

def coeff (p : Nat) (cs ds : List Nat) (e : Nat) : Nat :=
  ((List.range (e+1)).map (fun i => (cs[i]?.getD 0) * (ds[e-i]?.getD 0))).sum % p

def mul (p : Nat) (cs ds : List Nat) : List Nat :=
  (vals (cs.length+ds.length-1)).map (coeff p cs ds)

def r11 (a b : Nat) : List Nat :=
  [1,a,b,neg 11 (a*b),sub 11 (a*a*b) (6*b*b)]

def r13 (a b : Nat) : List Nat :=
  let c := neg 13 (a*b)
  let d := sub 13 (a*a*b) (7*b*b)
  [1,a,b,c,d,neg 13 (a*d+b*c)]

def local11 (a b : Nat) : Bool :=
  let R := r11 a b
  let R2 := mul 11 R R
  if coeff 11 R2 R 9 == 0 then a==0 || b==0 || b==5*a*a%11 else true

def local13 (a b : Nat) : Bool :=
  let R := r13 a b
  let R2 := mul 13 R R
  if coeff 13 R2 R 10==0 && coeff 13 R2 R 11==0 && (coeff 13 R2 R2 5+coeff 13 R2 R2 17)%13==0 then
    b==0 || b==6*a*a%13 else true

theorem local_profile_11 : (vals 11).all (fun a => (vals 11).all (local11 a)) = true := by decide
theorem local_profile_13 : (vals 13).all (fun a => (vals 13).all (local13 a)) = true := by decide

-- Nonzero-C_h complex unit wing at parameter 1, with affine shear
-- chosen to kill its square coefficients h and h+1.
def cubeMiddle (p : Nat) (R : List Nat) : Nat :=
  let h := (p-1)/2
  let A := neg p (inv p 2 * coeff p R R h)
  let B := neg p (inv p 2 * (coeff p R R (h+1) + 2*A*R[1]!))
  neg p (((nz p).map (fun s => pw p s h * pw p ((A+B*s+pw p s h*poly p R s)%p) 3)).sum)

theorem complex_cube_11 : cubeMiddle 11 [1,1,5,6,9] = 1 := by decide
theorem complex_cube_13 : cubeMiddle 13 [1,1,6,7,1,9] = 1 := by decide

-- Projective coverage: normalize three distinct complement points to
-- 0, infinity, 1. Directions are 0,...,p-1 and p=infinity.
def reps11 : List (List Nat) := [[0,1,2,3,4,5,6],[0,1,2,3,4,5,8]]
def reps13 : List (List Nat) := [[0,1,2,3,4,5,6,7],[0,1,2,3,4,5,6,8],[0,1,2,3,4,5,6,9],[0,1,2,3,4,5,7,11],[0,1,2,3,4,5,8,10]]

def choose : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _, [] => []
  | n+1, x::xs => (choose n xs).map (x::·) ++ choose (n+1) xs

def det (p a b : Nat) := if a==p then (if b==p then 0 else p-1) else if b==p then 1 else sub p b a

def norm (p a b c t : Nat) : Nat :=
  if t==b then p else det p b c * det p a t * inv p (det p a c * det p b t % p) % p

def mask (xs : List Nat) := (xs.map (fun x => 2^x)).sum

def normMasks (p : Nat) (S : List Nat) : List Nat :=
  let T := (vals (p+1)).filter (fun t => !S.contains t)
  T.flatMap (fun a => T.flatMap (fun b => if a==b then [] else T.filterMap (fun c =>
    if c==a || c==b then none else some (mask (T.map (norm p a b c))))))

def coverage (p : Nat) (reps : List (List Nat)) : Bool :=
  let targets := (choose ((p-1)/2-3) ((vals p).drop 2)).map (fun R => mask (0::1::p::R))
  let image := reps.flatMap (normMasks p)
  targets.all (fun m => image.contains m)

theorem projective_cover_11 : coverage 11 reps11 = true := by decide
theorem projective_cover_13 : coverage 13 reps13 = true := by decide

-- Barycentric weights for the finite slope coordinates.
def weights (p : Nat) (S : List Nat) : List Nat := S.map (fun t =>
  inv p ((S.filter (· != t)).foldl (fun r u => r * sub p t u % p) 1))

def vanishes (p : Nat) (S cs : List Nat) (d : Nat) : Bool :=
  (vals (d+1)).all (fun a => ((S.zip cs).map (fun (t,c) => c * pw p t a)).sum % p == 0)

-- C_h=0, split type. A is removable; the normalized B is b/L
-- if L nonconstant, and b*t^2 if L=1.
def splitCase (p : Nat) (S W : List Nat) (u v b : Nat) : Bool :=
  let ls := S.map (fun t => (u+v*t)%p)
  if ls.any (· == 0) then true else
    let cs := (W.zip ls).map (fun (w,l) => w*l%p)
    let bs := (S.zip ls).map (fun (t,l) => if v==0 then b*t*t%p else b*inv p l%p)
    let cube := (cs.zip bs).map (fun (c,B) => (c*c*c+3*B*B*c)%p)
    !vanishes p S cube ((p-1)/2-3)

def splitAll (p : Nat) (S : List Nat) : Bool :=
  let W := weights p S
  let pairs := (vals p).map (fun v => (1,v)) ++ [(0,1)]
  pairs.all (fun (u,v) => (vals p).all (splitCase p S W u v))

theorem split_11_0 : splitAll 11 reps11[0]! = true := by decide
theorem split_11_1 : splitAll 11 reps11[1]! = true := by decide
theorem split_13_0 : splitAll 13 reps13[0]! = true := by decide
theorem split_13_1 : splitAll 13 reps13[1]! = true := by decide
theorem split_13_2 : splitAll 13 reps13[2]! = true := by decide
theorem split_13_3 : splitAll 13 reps13[3]! = true := by decide
theorem split_13_4 : splitAll 13 reps13[4]! = true := by decide

-- F11 exceptional even-in-s shape, Q quadratic, Q!=0. After the
-- square-coefficient gauge, the e=8 square coefficient is 4*w^2*Q^4.
def quadCase (S W : List Nat) (a b c : Nat) : Bool :=
  if a==0 && b==0 && c==0 then true else
  let cs := (S.zip W).map (fun (t,w) => w*w*pw 11 ((a+b*t+c*t*t)%11) 4 % 11)
  !vanishes 11 S cs 2

def quadAll (S : List Nat) : Bool :=
  let W := weights 11 S
  (vals 11).all (fun a => (vals 11).all (fun b => (vals 11).all (quadCase S W a b)))

theorem quad_11_0 : quadAll reps11[0]! = true := by decide
theorem quad_11_1 : quadAll reps11[1]! = true := by decide

-- F13 pure negative exponent -3: w would be a scalar times squares.
-- Pure negative exponent -2: the cubic moment forces w scalar cubes.
def mixed (p e : Nat) (S : List Nat) : Bool :=
  let c := (weights p S).map (fun w => pw p w e)
  c.any (· != c[0]!)

theorem negative_three : reps13.all (mixed 13 6) = true := by decide
theorem negative_two_first_four : (reps13.take 4).all (mixed 13 4) = true := by decide

def cart : List (List Nat) → List (List Nat)
  | [] => [[]]
  | cs::rest => cs.flatMap (fun c => (cart rest).map (c::·))

def negativeTwoLast (S : List Nat) : Bool :=
  let W := weights 13 S
  let scale := inv 13 W[0]!
  let choices := (W.drop 1).map (fun w => (nz 13).filter (fun c => pw 13 c 3 == w*scale%13))
  (cart choices).all (fun tail =>
    let C := 1::tail
    !vanishes 13 S C 2 || !vanishes 13 S (C.map (fun c => c*c%13)) 4)

theorem negative_two_last : negativeTwoLast reps13[4]! = true := by decide

#print axioms local_profile_11
#print axioms local_profile_13
#print axioms complex_cube_11
#print axioms complex_cube_13
#print axioms projective_cover_11
#print axioms projective_cover_13
#print axioms split_11_0
#print axioms split_11_1
#print axioms split_13_0
#print axioms split_13_1
#print axioms split_13_2
#print axioms split_13_3
#print axioms split_13_4
#print axioms quad_11_0
#print axioms quad_11_1
#print axioms negative_three
#print axioms negative_two_first_four
#print axioms negative_two_last
end Concurrent56
