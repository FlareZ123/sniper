import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace AU8SemiK49

-- Literal polynomial-basis arithmetic in GF(16), modulus X^4+X+1.
def gstep (a : Nat) : Nat :=
  let b := a <<< 1
  if b.testBit 4 then b ^^^ 19 else b

def mul (a b : Nat) : Nat :=
  (List.range 4).foldl (fun (z,p) i =>
    (if b.testBit i then z ^^^ p else z, gstep p)) (0,a) |>.1

def gp (a : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => mul a (gp a k)

def inv (a : Nat) : Nat := ([0, 1, 9, 14, 13, 11, 7, 6, 15, 2, 12, 5, 10, 4, 3, 8] : List Nat)[a]!

def frob (a : Nat) : Nat → Nat
  | 0 => a
  | i+1 => let x := frob a i; mul x x

def mob (a : Nat) : List Nat :=
  [a, a ^^^ 1, inv a, inv a ^^^ 1, inv (a ^^^ 1), inv (a ^^^ 1) ^^^ 1]

def alphaOrbit := (List.range 4).flatMap (fun i => mob (frob 2 i))

theorem fieldInverses : (List.range 15).all (fun i => mul (i+1) (inv (i+1)) == 1) = true := by decide

theorem alphaOrbitComplete : (List.range 16).all (fun a =>
    (alphaOrbit.contains a) == (frob a 2 != a)) = true := by decide

theorem betaOrbitsComplete : (List.range 14).all (fun i =>
    ((mob 2 ++ mob 4 ++ mob 6).contains (i+2))) = true := by decide

-- The semisimple trace equations are L1(x)=0, after the radical forces tau=0.
def l1 (beta x : Nat) : Nat :=
  [1,2,3].foldl (fun z i => z ^^^ mul (mul (frob beta i ^^^ beta)
    (inv (frob 2 i ^^^ 2))) (frob x i)) 0

theorem traceBeta2 : (List.range 16).all (fun x => (l1 2 x == 0) == (x == 0)) = true := by decide
theorem traceBeta4 : (List.range 16).all (fun x => (l1 4 x == 0) == (x < 4)) = true := by decide
theorem traceBeta6 : (List.range 16).all (fun x => (l1 6 x == 0) == (x == 0)) = true := by decide

-- A 14-bit word is [[a,b],[c,a+trace]], with trace in span(1,alpha).
abbrev Mat := Nat × Nat × Nat × Nat
def dec (v : Nat) : Mat := (v &&& 15, (v >>> 4) &&& 15, (v >>> 8) &&& 15, (v &&& 15) ^^^ (v >>> 12))
def mm (X Y : Mat) : Mat :=
  let (a,b,c,d) := X
  let (e,f,g,h) := Y
  (mul a e ^^^ mul b g, mul a f ^^^ mul b h, mul c e ^^^ mul d g, mul c f ^^^ mul d h)
def check (bs : List Nat) : Bool :=
  (bs.head! == 1) && (bs.all (fun a => bs.all (fun b => mm (dec a) (dec b) == mm (dec b) (dec a))))

theorem commute0 : check [1, 2, 4, 8, 8720, 13184] = true := by decide
theorem commute1 : check [1, 2, 4, 8, 13072, 4576] = true := by decide
theorem commute2 : check [1, 2, 4, 8, 8848, 13120] = true := by decide
theorem commute3 : check [1, 2, 4, 8, 8784, 13280] = true := by decide
theorem commute4 : check [1, 2, 4, 8, 8912, 13088] = true := by decide
theorem commute5 : check [1, 2, 4, 8, 8880, 4544] = true := by decide
theorem commute6 : check [1, 2, 4, 8, 13264, 4512] = true := by decide
theorem commute7 : check [1, 2, 4, 8, 8752, 4480] = true := by decide

#print axioms fieldInverses
#print axioms alphaOrbitComplete
#print axioms betaOrbitsComplete
#print axioms traceBeta2
#print axioms traceBeta4
#print axioms traceBeta6
#print axioms commute0
#print axioms commute1
#print axioms commute2
#print axioms commute3
#print axioms commute4
#print axioms commute5
#print axioms commute6
#print axioms commute7
end AU8SemiK49
