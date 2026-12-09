import Std
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace AUGF16Scalar87

def mulStep (a : Nat) : Nat :=
  let t := a <<< 1
  if t.testBit 4 then t ^^^ 19 else t

def mulAux : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, c => c
  | n+1, a, b, c =>
      mulAux n (mulStep a) (b >>> 1) (if b.testBit 0 then c ^^^ a else c)

def mul (a b : Nat) : Nat := mulAux 4 a b 0

def inv (a : Nat) : Nat := ((List.range 16).find? fun b => mul a b == 1).getD 0

def tr (a : Nat) : Nat :=
  let b := mul a a
  let c := mul b b
  let d := mul c c
  a ^^^ b ^^^ c ^^^ d

theorem literal_field : ((List.range 15).map (·+1)).all (fun a => mul a (inv a) == 1) = true := by decide

def points : List Nat :=
  ((List.range 16).flatMap fun b => (List.range 16).map fun c => 1 + 16*b + 256*c) ++
  ((List.range 16).map fun c => 16 + 256*c) ++ [256]

def coeff (v j : Nat) : Nat := (v >>> (4*j)) &&& 15

def eval (v p : Nat) : Nat :=
  (if p.testBit 1 then coeff v 0 else 0) ^^^
  (if p.testBit 2 then coeff v 1 else 0) ^^^
  (if p.testBit 3 then coeff v 2 else 0)

def nz : List Nat := (List.range 15).map (·+1)

def pairs : List (Nat × Nat) := nz.flatMap fun p => (nz.filter (p < ·)).map fun s => (p,s)

def scattered (v : Nat) : Bool := pairs.all fun (p,s) => mul s (eval v p) != mul p (eval v s)

theorem projective_count : points.length = 273 := by decide

theorem scattered_functions : points.filter scattered = [3937,3185] := by decide

def ratioSet (e : Nat) : List Nat := ([1,e,e^^^1].flatMap fun a => [1,e,e^^^1].map fun b => mul a (inv b)).eraseDups

def ratioCanonical (e : Nat) : Nat := (ratioSet e |>.filter (· != 1)).foldl min 16

theorem ratio_types : (((List.range 14).map (·+2)).map ratioCanonical).eraseDups = [2,4,6] := by decide

theorem ratio_intersection : (ratioSet 2 |>.filter fun x => (ratioSet 6).contains x) = [1] := by decide

def noRoot (a b c : Nat) : Bool := (List.range 16).all fun t => (a ^^^ mul b t ^^^ mul c (mul t t)) != 0

def traceCriterion (a b c : Nat) : Bool := (b != 0) && (tr (mul (mul a c) (mul (inv b) (inv b))) == 1)

def checkTrace (a : Nat) : Bool := nz.all fun c => (List.range 16).all fun b => noRoot a b c == traceCriterion a b c

theorem trace_criterion_all : nz.all checkTrace = true := by decide

def rankAux : Nat → List Nat → Nat
  | 0, _ => 0
  | n+1, rows =>
      match rows.find? (fun r => r.testBit n) with
      | none => rankAux n rows
      | some p => 1 + rankAux n ((rows.erase p).map (fun r => if r.testBit n then r ^^^ p else r))

def shiftRows (l : List Nat) : List Nat := l.flatMap fun a => [a,a <<< 4, mul a 2 ||| (mul a 4 <<< 4)]

def lambdas (f : Nat) : List Nat := [mul 2 (eval f 4) ^^^ mul 4 (eval f 2), eval f 4, eval f 2]

theorem fixed_bottom_triple : lambdas 3937 = [8,6,1] ∧ lambdas 3185 = [10,7,1] := by decide

theorem full_shift_rank : rankAux 8 (shiftRows (lambdas 3937)) = 8 ∧ rankAux 8 (shiftRows (lambdas 3185)) = 8 := by decide

#print axioms literal_field
#print axioms projective_count
#print axioms scattered_functions
#print axioms ratio_types
#print axioms ratio_intersection
#print axioms trace_criterion_all
#print axioms fixed_bottom_triple
#print axioms full_shift_rank
end AUGF16Scalar87
