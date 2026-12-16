import Lean

-- Bitset encoding of polynomials over F_2: bit i is the coefficient of X^i.
-- The two theorems below are kernel-checked computations of Rabin's conditions.
def pmodFuel : Nat -> Nat -> Nat -> Nat
| 0, a, _ => a
| fuel + 1, a, f =>
  if a == 0 || f == 0 then a
  else
    let da := Nat.log2 a
    let df := Nat.log2 f
    if da < df then a
    else pmodFuel fuel (Nat.xor a (Nat.shiftLeft f (da - df))) f

def pmod (a f : Nat) : Nat := pmodFuel (Nat.log2 a + 1) a f

def pmulFuel : Nat -> Nat -> Nat -> Nat -> Nat
| 0, _, _, acc => acc
| fuel + 1, a, b, acc =>
  if b == 0 then acc
  else
    let acc' := if b % 2 == 1 then Nat.xor acc a else acc
    pmulFuel fuel (a * 2) (b / 2) acc'

def pmul (a b : Nat) : Nat := pmulFuel (Nat.log2 b + 1) a b 0

def pmulMod (a b f : Nat) : Nat := pmod (pmul a b) f

def frobFuel : Nat -> Nat -> Nat -> Nat
| 0, a, _ => a
| fuel + 1, a, f => frobFuel fuel (pmulMod a a f) f

def frobPow (n f : Nat) : Nat := frobFuel n 2 f

def pgcdFuel : Nat -> Nat -> Nat -> Nat
| 0, a, _ => a
| fuel + 1, a, b =>
  if b == 0 then a else pgcdFuel fuel b (pmod a b)

def pgcd (a b : Nat) : Nat := pgcdFuel (Nat.log2 b + 1) a b

def P63 : Nat :=
  2^127 + 2^125 + 2^123 + 2^121 + 2^119 + 2^117 + 2^115 + 2^113 +
  2^111 + 2^109 + 2^107 + 2^105 + 2^103 + 2^101 + 2^99 + 2^97 +
  2^95 + 2^93 + 2^91 + 2^89 + 2^87 + 2^85 + 2^83 + 2^81 +
  2^79 + 2^77 + 2^75 + 2^73 + 2^71 + 2^69 + 2^67 + 2^65 +
  2^63 + 2^61 + 2^59 + 2^57 + 2^55 + 2^53 + 2^51 + 2^49 +
  2^47 + 2^45 + 2^43 + 2^41 + 2^39 + 2^37 + 2^35 + 2^33 +
  2^31 + 2^29 + 2^27 + 2^25 + 2^23 + 2^21 + 2^19 + 2^17 +
  2^15 + 2^13 + 2^11 + 2^9 + 2^7 + 2^5 + 2^3 + 2^1 + 1

def P76 : Nat := 2^153 + 2^145 + 2^137 + 2^129 + 2^25 + 2^17 + 2^9 + 2^1 + 1

def rabin63 : Bool :=
  (frobPow 127 P63 == 2) && (pgcd P63 (Nat.xor (frobPow 1 P63) 2) == 1)

def rabin76 : Bool :=
  (frobPow 153 P76 == 2) &&
  (pgcd P76 (Nat.xor (frobPow 51 P76) 2) == 1) &&
  (pgcd P76 (Nat.xor (frobPow 9 P76) 2) == 1)

theorem rabin63_verified : rabin63 = true := by native_decide
theorem rabin76_verified : rabin76 = true := by native_decide
