import Std

namespace Q62Direct9

-- Coefficient masks, with shift-and-reduce field multiplication.
def mulAux (m p : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | k+1, a, b =>
    let t := a <<< 1
    let a' := if t.testBit m then t ^^^ p else t
    (if b.testBit 0 then a else 0) ^^^ mulAux m p k a' (b >>> 1)

def mul (m p a b : Nat) : Nat := mulAux m p m a b

def rem : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b => if a = 0 || a.log2 < b.log2 then a
    else rem k (a ^^^ (b <<< (a.log2-b.log2))) b

def irreducibleCheck (e p : Nat) : Bool :=
  (List.range (2^(e+1)-2)).all fun d => rem (2*e+1) p (d+2) != 0

structure Poly4 where
  c0 : Nat
  c1 : Nat
  c2 : Nat
  c3 : Nat
  deriving Repr, DecidableEq

-- Exact multiplication modulo U^4+U+x, over the given coefficient field.
def qm (m p x : Nat) (a b : Poly4) : Poly4 :=
  let M := mul m p
  let c0 := M a.c0 b.c0
  let c1 := M a.c0 b.c1 ^^^ M a.c1 b.c0
  let c2 := M a.c0 b.c2 ^^^ M a.c1 b.c1 ^^^ M a.c2 b.c0
  let c3 := M a.c0 b.c3 ^^^ M a.c1 b.c2 ^^^ M a.c2 b.c1 ^^^ M a.c3 b.c0
  let c4 := M a.c1 b.c3 ^^^ M a.c2 b.c2 ^^^ M a.c3 b.c1
  let c5 := M a.c2 b.c3 ^^^ M a.c3 b.c2
  let c6 := M a.c3 b.c3
  ⟨c0 ^^^ M x c4, c1 ^^^ c4 ^^^ M x c5, c2 ^^^ c5 ^^^ M x c6, c3 ^^^ c6⟩

def qs (m p x : Nat) (a : Poly4) : Poly4 :=
  let M := mul m p
  let b0 := M a.c0 a.c0
  let b1 := M a.c1 a.c1
  let b2 := M a.c2 a.c2
  let b3 := M a.c3 a.c3
  ⟨b0 ^^^ M x b2, b2, b1 ^^^ M x b3, b3⟩

def qpow (m p x : Nat) : Nat → Nat → Poly4 → Poly4 → Poly4
  | 0, _, _, b => b
  | fuel+1, n, a, b =>
    if n = 0 then b else
      qpow m p x fuel (n >>> 1) (qs m p x a)
        (if n.testBit 0 then qm m p x a b else b)

def exponent (e : Nat) : Nat := 1+4^(e-2)+4^(e-1)+2*4^e

def originalG (e p x : Nat) : Nat :=
  (qpow (2*e) p x (2*e+3) (exponent e) ⟨0,1,0,0⟩ ⟨1,0,0,0⟩).c3

set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- Reciprocal moduli, checked against every possible small-degree monic divisor.
theorem moduli : irreducibleCheck 3 97 = true ∧
  irreducibleCheck 5 1153 = true ∧ irreducibleCheck 7 16897 = true := by decide

def values6 := (List.range 64).map (originalG 3 97)

theorem original_permutation : values6.Nodup ∧
  values6.all (fun a => a < 64) = true ∧ values6.length = 64 := by decide

theorem original_collision5 : 14 < 55 ∧ 55 < 4^5 ∧
  originalG 5 1153 14 = 611 ∧ originalG 5 1153 55 = 611 := by decide

theorem original_collision7 : 18 < 217 ∧ 217 < 4^7 ∧
  originalG 7 16897 18 = 7787 ∧ originalG 7 16897 217 = 7787 := by decide

#print axioms moduli
#print axioms original_permutation
#print axioms original_collision5
#print axioms original_collision7
end Q62Direct9
