import Std
namespace AUOdd5Finite31

-- Polynomial bits are coefficients in GF(2)[X]. The independent verifier
-- uses repeated squarefree gcd stripping by degree, retaining multiplicity.
def pmod (a b : Nat) : Nat := Id.run do
  if b==0 then return a
  let mut x := a
  for _ in List.range (a.log2+1) do
    if x==0 || x.log2 < b.log2 then break
    x := x ^^^ (b <<< (x.log2-b.log2))
  return x

def pdiv (a b : Nat) : Nat := Id.run do
  if b==0 then return 0
  let mut x := a
  let mut q := 0
  for _ in List.range (a.log2+1) do
    if x==0 || x.log2 < b.log2 then break
    let k := x.log2-b.log2
    x := x ^^^ (b <<< k)
    q := q ^^^ (1 <<< k)
  return if x==0 then q else 0

def pgcd (a b : Nat) : Nat := Id.run do
  let mut x := a; let mut y := b
  for _ in List.range (a.log2+b.log2+3) do
    if y==0 then break
    let z := pmod x y
    x := y; y := z
  return x

def pmul (a b : Nat) : Nat := Id.run do
  let mut z := 0
  for i in List.range (b.log2+1) do
    if b.testBit i then z := z ^^^ (a <<< i)
  return z

def psq (a : Nat) : Nat := Id.run do
  let mut z := 0
  for i in List.range (a.log2+1) do
    if a.testBit i then z := z ^^^ (1 <<< (2*i))
  return z

def irreducible (f : Nat) : Bool := Id.run do
  if f<2 then return false
  let n := f.log2
  if n==1 then return true
  let mut x := 2
  for i in List.range n do
    x := pmod (psq x) f
    if 2*(i+1)≤n && pgcd (x ^^^ 2) f  !=  1 then return false
  return x==2

-- Each squarefree gcd contains exactly the as-yet-unstripped factors of
-- degree i. Repeat division to retain the multiplicity of every factor.
def degreeBits (f : Nat) : Option Nat := Id.run do
  if f==0 then return none
  let n := f.log2
  let mut g := f
  let mut z := pmod 2 g
  let mut bits := 1
  let mut total := 0
  for j in List.range n do
    let i := j+1
    if g==1 || 2*i>g.log2 then break
    z := pmod (psq z) g
    for _ in List.range (n+1) do
      let a := pgcd g (z ^^^ 2)
      if a==1 then break
      if a==0 || a.log2 % i  !=  0 then return none
      for _ in List.range (a.log2/i) do
        bits := bits ||| (bits <<< i)
        total := total+i
      g := pdiv g a
      if g==0 then return none
      if g==1 then break
      z := pmod z g
    if g==1 then break
  if g != 1 then
    bits := bits ||| (bits <<< g.log2)
    total := total+g.log2
  if total != n then return none
  return some bits

def witness (m p a : Nat) : Bool := Id.run do
  if m%2 != 1 || m<13 || p.log2 != m || !irreducible p then return false
  let h := (m+3)/2
  if a<2 || a.log2>h || !irreducible a then return false
  for i in List.range 15 do
    let f := a ^^^ (pmul p (i+1))
    match degreeBits f with
    | none => return false
    | some bits =>
      for j in List.range (h+1) do
        if f.log2≤j+h && bits.testBit j then return false
  return true

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
 theorem width27 : witness 27 0xace4477 0xb = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
 theorem width29 : witness 29 0x377c7a71 0xb = true := by decide +kernel

#print axioms width27
#print axioms width29
end AUOdd5Finite31
