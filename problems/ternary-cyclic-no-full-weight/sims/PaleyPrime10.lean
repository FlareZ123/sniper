import Std

/- Exact compressed Paley arithmetic for four new prime lengths.
   The character-sum, Fourier and coset-expansion bridges are analytic. -/
namespace PaleyPrime10
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

def orbit (n g : Nat) : Nat → Nat → List Nat
  | 0, _ => []
  | k+1, a => a :: orbit n g k (a*g % n)

def primeCheck (n : Nat) : Bool :=
  1 < n && (List.range (n-2)).all (fun i => n % (i+2) != 0)

def orderCheck (n f : Nat) : Bool :=
  let p := orbit n 3 f (3%n)
  p.getLast? == some 1 && p.count 1 == 1

def arith (n f h : Nat) : Bool :=
  primeCheck n && orderCheck n f && n == 4*f+1 && f%2 == 1 &&
  n%12 == 1 && (n-1)%h == 0 && h%2 == 0

def cosets (n h g : Nat) : List (List Nat) :=
  (orbit n g h 1).map (fun r => orbit n (g^h%n) ((n-1)/h) r)

def listBits (xs : List Nat) : Nat :=
  xs.foldl (fun b j => b ||| (1 <<< j)) 0

def coverageCheck (n h g : Nat) : Bool :=
  let cs := (cosets n h g).flatten
  cs.length == n-1 && listBits cs == 2^n-2

def qrBits (n : Nat) : Nat :=
  listBits ((List.range ((n-1)/2)).map (fun i => (i+1)*(i+1)%n))

def phi (n mask a : Nat) : Nat :=
  if a%n == 0 then 0 else if mask.testBit (a%n) then 1 else 2

def kernel (n h g : Nat) : List Nat :=
  let m := qrBits n
  (cosets n h g).map (fun c => (c.map (fun a => phi n m (1+n-a))).sum % 3)

def e (j : Nat) : Nat := if j%2 == 0 then 1 else 2

def sign (b : List Nat) (j : Nat) : Nat := 1+b[j]!

def rowsCheck (n h : Nat) (t b : List Nat) : Bool :=
  let d := (n-1)/h
  let js := List.range h
  t.length == h && b.length == h && t.all (fun a => a < 3) && b.all (fun a => a < 2) &&
  (1+d*(js.map (sign b)).sum)%3 == 0 &&
  (d*(js.map (fun j => e j * sign b j)).sum)%3 == 1 &&
  js.all (fun i => (e i*(1+(js.map (fun j => t[(j+h-i)%h]! * sign b j)).sum))%3 == sign b i)

def t3229 : List Nat := [0,0,1,0,1,0]
def b3229 : List Nat := [1,1,1,0,1,1]
theorem arith3229 : arith 3229 807 6 = true := by decide
theorem cover3229 : coverageCheck 3229 6 6 = true := by decide
theorem kernel3229 : kernel 3229 6 6 = t3229 := by decide
theorem rows3229 : rowsCheck 3229 6 t3229 b3229 = true := by decide

def t3637 : List Nat := [1,0,2,1,0,1,1,1,2,1,2,2,2,0,2,2,2,2,2,1,2,1,2,0,2,1,2,2,2,2,1,2,0,2,2,0]
def b3637 : List Nat := [1,1,0,0,0,0,1,1,0,1,0,1,1,1,1,0,0,1,0,0,0,0,0,1,0,0,0,0,1,0,0,1,0,1,1,1]
theorem arith3637 : arith 3637 909 36 = true := by decide
theorem cover3637 : coverageCheck 3637 36 2 = true := by decide
theorem kernel3637 : kernel 3637 36 2 = t3637 := by decide
theorem rows3637 : rowsCheck 3637 36 t3637 b3637 = true := by decide

def t4021 : List Nat := [2,2,1,1,0,0,0,1,2,1,2,2,1,1,0,0,0,2,1,1,2,2,2,2,0,0,0,2,1,1]
def b4021 : List Nat := [0,1,0,0,1,0,0,1,1,1,1,1,0,0,1,0,0,0,1,0,0,1,0,0,0,1,0,1,1,0]
theorem arith4021 : arith 4021 1005 30 = true := by decide
theorem cover4021 : coverageCheck 4021 30 2 = true := by decide
theorem kernel4021 : kernel 4021 30 2 = t4021 := by decide
theorem rows4021 : rowsCheck 4021 30 t4021 b4021 = true := by decide

def t4909 : List Nat := [1,0,2,0,2,0]
def b4909 : List Nat := [1,1,1,0,1,0]
theorem arith4909 : arith 4909 1227 6 = true := by decide
theorem cover4909 : coverageCheck 4909 6 6 = true := by decide
theorem kernel4909 : kernel 4909 6 6 = t4909 := by decide
theorem rows4909 : rowsCheck 4909 6 t4909 b4909 = true := by decide

#print axioms arith3229
#print axioms cover3229
#print axioms kernel3229
#print axioms rows3229
#print axioms arith3637
#print axioms cover3637
#print axioms kernel3637
#print axioms rows3637
#print axioms arith4021
#print axioms cover4021
#print axioms kernel4021
#print axioms rows4021
#print axioms arith4909
#print axioms cover4909
#print axioms kernel4909
#print axioms rows4909
end PaleyPrime10
