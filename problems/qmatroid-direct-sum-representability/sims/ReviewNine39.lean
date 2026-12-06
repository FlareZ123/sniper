import Std

/-! Independent finite field certificate for binary degree-nine equal-height four.
    Integers encode polynomials over F2; no discrete logarithms are used.
    The modulus is X^9 + X + 1 (515), unlike A20's X^9 + X^4 + 1.
    The semantic identification with F_512 and the high-pivot basis coverage
    are proved in the companion manuscript. Native computations are explicitly
    audited separately from the elementary kernel proofs. -/
namespace ReviewNine39
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def polyRemAux (q : Nat) : Nat → Nat → Nat
  | 0, r => r
  | k+1, r => if r != 0 && r.log2 >= q.log2 then
      polyRemAux q k (r ^^^ (q <<< (r.log2 - q.log2))) else r

def polyRem (p q : Nat) : Nat := polyRemAux q 10 p

def irreducibility : Bool :=
  (List.range 30).all fun i => polyRem 515 (i+2) != 0

-- All monic possible factors of degrees 1 through 4.
theorem modulus_irreducible_certificate : irreducibility = true := by decide

def mul (a b : Nat) : Nat := Id.run do
  let mut x := a
  let mut y := b
  let mut z := 0
  for _ in [:9] do
    if y &&& 1 == 1 then z := z ^^^ x
    y := y >>> 1
    x := x <<< 1
    if x &&& 512 != 0 then x := x ^^^ 515
  return z

def power (a k : Nat) : Nat := Id.run do
  let mut x := a
  let mut e := k
  let mut z := 1
  for _ in [:9] do
    if e &&& 1 == 1 then z := mul z x
    e := e >>> 1
    x := mul x x
  return z

def inverses : Array Nat := (List.range 512).toArray.map fun a => power a 510

def lineMin (x : Nat) : Nat :=
  let ix := inverses[x]!
  let iy := inverses[x ^^^ 1]!
  min x (min (x ^^^ 1) (min ix (min (ix ^^^ 1) (min iy (iy ^^^ 1)))))

def lineTypes : Array Nat := (List.range 512).toArray.filter fun x => x >= 2 && lineMin x == x

def classTable : Array Nat := (List.range 512).toArray.map lineMin

def pairTable : Array Nat := Id.run do
  let mut table := #[]
  for a in [:512] do
    for b in [:512] do
      table := table.push (if a == 0 || b == 0 || a == b then 0 else
        1 <<< classTable[mul b inverses[a]!]!)
  return table

def span (a b c : Nat) : Array Nat := (List.range 15).toArray.map fun i =>
  let k := i+1
  (if k &&& 1 != 0 then 1 else 0) ^^^
  (if k &&& 2 != 0 then a else 0) ^^^
  (if k &&& 4 != 0 then b else 0) ^^^
  (if k &&& 8 != 0 then c else 0)

def spectrum (a b c : Nat) : Nat := Id.run do
  let S := span a b c
  let mut mask := 0
  for x in S do
    for y in S do
      if x < y && y < (x ^^^ y) then mask := mask ||| pairTable[x*512+y]!
  return mask

-- Unique high-pivot normalized four-space basis: first row 1;
-- successive rows have leading positions p<q<r and zero earlier pivot bits.
def allSpectra : Nat × Array Nat := Id.run do
  let mut count := 0
  let mut seen : Std.HashSet Nat := {}
  let mut arr : Array Nat := #[]
  for p in [1:9] do
    for q in [p+1:9] do
      for r in [q+1:9] do
        for a in [(1<<<p):(1<<<(p+1))] do
          if a &&& 1 == 0 then
            for b in [(1<<<q):(1<<<(q+1))] do
              if b &&& (1 ||| (1<<<p)) == 0 then
                for c in [(1<<<r):(1<<<(r+1))] do
                  if c &&& (1 ||| (1<<<p) ||| (1<<<q)) == 0 then
                    count := count+1
                    let s := spectrum a b c
                    if !seen.contains s then
                      seen := seen.insert s
                      arr := arr.push s
  return (count,arr)

def spectra : Array Nat := allSpectra.2

def postings : Array Nat := Id.run do
  let mut out := Array.replicate 512 0
  for i in [:spectra.size] do
    for t in lineTypes do
      if spectra[i]!.testBit t then
        out := out.set! t (out[t]! ||| (1 <<< i))
  return out

def hits (mask : Nat) : Nat := Id.run do
  let mut out := 0
  for t in lineTypes do
    if mask.testBit t then out := out ||| postings[t]!
  return out

def postingCheck : Bool := spectra.all fun mask => hits mask == ((1 <<< spectra.size) - 1)

def overlapCheck : Bool := spectra.all fun a => spectra.all fun b => (a &&& b) != 0

def directRatios (a b c : Nat) : Nat := Id.run do
  let S := span a b c
  let mut out := 0
  for x in S do
    for y in S do
      out := out ||| (1 <<< mul x inverses[y]!)
  return out

def countBits (x : Nat) : Nat := ((List.range 512).filter fun t => x.testBit t).length

-- One native declaration so the shared large computation is not recompiled
-- independently for each statistic. The theorem below gives a propositional
-- consequence for arbitrary spectra in the exact enumeration.
theorem complete_native_certificate :
    ((List.range 511).all fun i => mul (i+1) inverses[i+1]! == 1) = true ∧
    lineTypes.size = 85 ∧ allSpectra.1 = 97155 ∧ spectra.size = 6477 ∧
    postingCheck = true ∧ overlapCheck = true ∧
    countBits (directRatios 10 52 400 &&& directRatios 2 200 352) = 7 := by native_decide

theorem encoded_spectra_overlap (i j : Nat) (hi : i < spectra.size) (hj : j < spectra.size) :
    spectra[i] &&& spectra[j] ≠ 0 := by
  have h : overlapCheck = true := complete_native_certificate.2.2.2.2.2.1
  unfold overlapCheck at h
  have h₁ := Array.all_eq_true.mp h i hi
  have h₂ := Array.all_eq_true.mp h₁ j hj
  simpa using h₂

theorem shared_line_type (i j : Nat) (hi : i < spectra.size) (hj : j < spectra.size) :
    ∃ t, spectra[i].testBit t = true ∧ spectra[j].testBit t = true := by
  obtain ⟨t, ht⟩ := Nat.exists_testBit_of_ne_zero (encoded_spectra_overlap i j hi hj)
  exact ⟨t, by simpa [Nat.testBit_and] using ht⟩

-- Fully general logical bridge, kernel-only and independent of the census.
theorem nonzero_intersection_shares_bit (a b : Nat) (h : a &&& b ≠ 0) :
    ∃ t, a.testBit t = true ∧ b.testBit t = true := by
  obtain ⟨t, ht⟩ := Nat.exists_testBit_of_ne_zero h
  exact ⟨t, by simpa [Nat.testBit_and] using ht⟩

#print axioms modulus_irreducible_certificate
#print axioms complete_native_certificate
#print axioms encoded_spectra_overlap
#print axioms shared_line_type
#print axioms nonzero_intersection_shares_bit
end ReviewNine39
