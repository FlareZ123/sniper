import Std

/-! Independent exact integer finite checker for the long-cycle descent
classification. The mathematical bridge from necklaces to descents and from
positive signed remainder chains to interlacing is in classification-agent23.md.
No approximation or external coefficient data are used. -/
namespace LongCycleFinite23
abbrev Poly := Array Int

def indices (n : Nat) : Array Nat := Array.range n

def sumInt (xs : Array Int) : Int := xs.foldl (· + ·) 0

def mobius (n : Nat) : Int := Id.run do
  let mut m := n
  let mut s : Int := 1
  for p in [2:n+1] do
    if m % p == 0 then
      m := m / p
      if m % p == 0 then return 0
      s := -s
  return s

def necklaceNumer (q j : Nat) : Int :=
  sumInt ((indices j).map fun i =>
    let e := i+1
    if j % e == 0 then mobius e * (Int.ofNat q)^(j/e) else 0)

def kernelAt (q k i : Nat) : Int :=
  sumInt ((indices i).map fun j =>
    let d := j+1
    if k ≤ d && i % d == 0 then necklaceNumer q d else 0)

-- Computes n F_n = sum_{i=1}^n B_i F_{n-i}, checking integrality.
def alphabetRow (q k N : Nat) : Array Int × Bool := Id.run do
  let b := (indices (N+1)).map fun i => kernelAt q k i
  let mut f : Array Int := #[1]
  let mut ok := true
  for n in [1:N+1] do
    let numer := sumInt ((indices n).map fun j => b[j+1]! * f[n-j-1]!)
    ok := ok && numer % (Int.ofNat n) == 0
    f := f.push (numer / (Int.ofNat n))
  return (f,ok)

def choose (n k : Nat) : Nat := Id.run do
  let mut c := 1
  for j in [0:k] do
    c := (c * (n-j))/(j+1)
  return c

def sign (j : Nat) : Int := if j%2 == 0 then 1 else -1

def trim (p : Poly) : Poly := Id.run do
  let mut a := p
  for _ in [0:p.size] do
    if a.isEmpty || a.back! != 0 then return a
    a := a.pop
  return a

def primitive (p : Poly) : Poly :=
  let g := p.foldl (fun g z => Nat.gcd g z.natAbs) 0
  if g > 1 then p.map (fun x => x / Int.ofNat g) else p

def coefficient (f : Array (Array Int)) (n i : Nat) : Int :=
  sumInt ((indices (i+1)).map fun j =>
    sign j * Int.ofNat (choose (n+1) j) * f[i-j]![n]!)

-- Return both exact untrimmed polynomials and division-integrality status.
def descentRows (k N : Nat) : Array Poly × Bool := Id.run do
  let qs := (indices N).map fun i => alphabetRow (i+1) k N
  let f := qs.map Prod.fst
  let p := (indices (N+1)).map fun n =>
    if n < k then #[] else (indices n).map (coefficient f n)
  return (p, qs.all Prod.snd)

-- A positive scalar multiple of the ordinary rational remainder.
def posRem (a b : Poly) : Poly := Id.run do
  let mut a := a
  if b.isEmpty then return a
  for _ in [0:a.size] do
    if a.size < b.size then return a
    let d := a.size - b.size
    let y := b.back!
    let x := a.back! * (if y < 0 then -1 else 1)
    let z := Int.ofNat y.natAbs
    let next := (indices a.size).map fun j =>
      z * a[j]! - (if d ≤ j && j-d < b.size then x*b[j-d]! else 0)
    a := primitive (trim next)
  return a

inductive Verdict where
  | strict | weak | failure | invalid
  deriving DecidableEq, BEq, Repr

def checkChain (f g : Poly) : Verdict := Id.run do
  if f.isEmpty || g.size != f.size+1 || f.back! ≤ 0 || g.back! ≤ 0 then
    return .invalid
  let mut a := primitive g
  let mut b := primitive f
  for _ in [0:g.size] do
    let c := (posRem a b).map Neg.neg
    if c.isEmpty then
      if b.size == 1 then return .strict
      if primitive b == #[1,1] then return .weak
      return .invalid
    if c.size + 1 != b.size || c.back! ≤ 0 then return .failure
    a := b
    b := c
  return .invalid

def expected (n k : Nat) : Verdict :=
  if n == 5 && (k == 4 || k == 5) then .failure
  else if (n == 4 && (k == 3 || k == 4)) || (n == 5 && k == 3) then .weak
  else .strict

def strip (a : Poly) : Poly := trim (a.extract 1 a.size)

def shape (n : Nat) (a : Poly) : Bool :=
  let p := strip a
  a[0]! == 0 && p.size == n-2 && p[0]! > 0 && p.all (fun z => z ≥ 0)

def checkCutoff (k N : Nat) : Bool := Id.run do
  let (rows,ok) := descentRows k N
  if !ok then return false
  for n in [k:N+1] do
    if !shape n rows[n]! then return false
  for n in [k:N] do
    if checkChain (strip rows[n]!) (strip rows[n+1]!) != expected n k then
      return false
  return true

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Executable independent checker: all 703 pairs (3 <= k <= n < 40).
-- This is an evaluation, not a theorem asserting correctness of the bridge.
#eval (Array.range 37).all (fun i => checkCutoff (i+3) 40)

-- Small independent finite certificate reduced in the kernel.
theorem kernel_cutoff3 : checkCutoff 3 12 = true := by decide +kernel
theorem kernel_other_small : (Array.range 5).all (fun i => checkCutoff (i+4) 9) = true := by decide +kernel
#print axioms kernel_cutoff3
#print axioms kernel_other_small
end LongCycleFinite23
