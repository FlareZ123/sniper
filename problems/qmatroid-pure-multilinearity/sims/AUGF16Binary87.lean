import Std
set_option maxRecDepth 1000000
set_option maxHeartbeats 0
namespace AUGF16Binary87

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

def coeff (v j : Nat) : Nat := (v >>> (4*j)) &&& 15

def eval (v p : Nat) : Nat :=
  (if p.testBit 1 then coeff v 0 else 0) ^^^
  (if p.testBit 2 then coeff v 1 else 0) ^^^
  (if p.testBit 3 then coeff v 2 else 0)

def ell (v p s : Nat) : Nat := mul s (eval v p) ^^^ mul p (eval v s)

def topE (x : Nat) : List Nat := if x == 0 then [0,1,4,5] else [0,1,2,3]

def shiftSpace (x p s : Nat) : List Nat :=
  ((topE x).flatMap fun a => (topE x).map fun b => mul s a ^^^ mul p b).eraseDups

def annihilates (x p s b : Nat) : Bool :=
  (b != 0) && ((shiftSpace x p s).all fun z => tr (mul b z) == 0)

def formMask (p s b : Nat) : Nat :=
  (List.range 12).foldl (fun r j => if tr (mul b (ell (1 <<< j) p s)) == 1 then r ||| (1 <<< j) else r) 0

def validRow (x f : Nat) (r : Nat × Nat × Nat) : Bool :=
  let (p,s,b) := r
  p != 0 && p < s && s < 16 && ell f p s == 0 &&
  (shiftSpace x p s).length == 8 && annihilates x p s b

def validCert (c : Nat × Nat × List (Nat × Nat × Nat)) : Bool :=
  let (x,f,rows) := c
  rows.length == 3 && rows.all (validRow x f) &&
  (rows.foldl (fun r (p,s,b) => r ^^^ formMask p s b) 0) == 0

def certs : List (Nat × Nat × List (Nat × Nat × Nat)) := [
  (0, 337, [(1,10,5), (3,12,14), (6,8,15)]),
  (0, 417, [(1,10,5), (5,9,10), (7,8,6)]),
  (0, 433, [(1,10,5), (2,5,11), (3,13,3)]),
  (0, 465, [(1,10,5), (3,4,13), (6,9,8)]),
  (0, 977, [(3,4,13), (5,9,10), (6,8,15)]),
  (0, 1025, [(1,4,1), (2,8,9), (3,12,14)]),
  (0, 1089, [(1,12,4), (2,8,9), (6,9,8)]),
  (0, 1233, [(2,8,9), (3,4,13), (6,11,7)]),
  (0, 1249, [(2,8,9), (3,13,3), (5,9,10)]),
  (0, 1281, [(1,4,1), (6,11,7), (7,8,6)]),
  (0, 2225, [(2,5,11), (4,10,12), (6,9,8)]),
  (0, 2561, [(1,4,1), (3,13,3), (6,9,8)]),
  (0, 2993, [(1,12,4), (2,5,11), (6,8,15)]),
  (0, 3265, [(1,12,4), (4,10,12), (7,8,6)]),
  (0, 3329, [(1,4,1), (2,9,2), (6,8,15)]),
  (0, 3441, [(2,9,2), (3,13,3), (7,8,6)]),
  (0, 3473, [(2,9,2), (3,12,14), (4,10,12)]),
  (0, 3537, [(1,12,4), (2,9,2), (3,4,13)]),
  (0, 3681, [(4,10,12), (5,9,10), (6,11,7)]),
  (0, 4017, [(2,5,11), (3,12,14), (6,11,7)]),
  (1, 49, [(1,8,2), (3,5,14), (7,10,12)]),
  (1, 784, [(1,2,1), (6,10,7), (7,9,6)]),
  (1, 801, [(1,14,3), (2,4,9), (7,11,10)]),
  (1, 2369, [(3,8,15), (4,9,4), (5,10,11)]),
  (1, 2641, [(2,13,8), (4,8,13), (5,11,5)])
]

theorem all_certificates : certs.all validCert = true := by decide

theorem certificate_count : certs.length = 25 := by decide

-- A three-row XOR dependence with all right sides 1 is inconsistent.
theorem odd_three_inconsistent (a b c : Bool) (ha : a = true) (hb : b = true)
    (hc : c = true) (h : xor (xor a b) c = false) : False := by
  simp [ha,hb,hc] at h

#print axioms literal_field
#print axioms all_certificates
#print axioms certificate_count
#print axioms odd_three_inconsistent
end AUGF16Binary87
