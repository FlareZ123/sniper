import Std

/-! Finite-state certificate for Dobbertin vertical parity in every dimension 10r.
The 5 coordinates of a monomial are packed in radix 11; all polynomial
products use XOR addition. Every factor is given literally in `cExps`.
Matrix rows are packed bit sets on the 4^5 carry states. -/
namespace DobbertinVertical
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def N : Nat := 1024
def stride (j : Nat) : Nat := 11^j
def pExp : Nat := (List.range 5).foldl (fun a j => a+stride j) 0
def qExps : List Nat := (List.range 32).map (fun b =>
  (List.range 5).foldl (fun a j => if b.testBit j then a+stride j else a) 0)
def mulSparse (p : Nat) (es : List Nat) : Nat :=
  es.foldl (fun a e => Nat.xor a (Nat.shiftLeft p e)) 0
-- C_j = X_j^4+X_j^2 + P + P X_j^2 + Q X_j^2.
def cExps (j : Nat) : List Nat :=
  [4*stride j, 2*stride j, pExp, pExp+2*stride j] ++
  qExps.map (fun e => e+2*stride j)
def polynomial : Nat := (List.range 5).foldl (fun p j => mulSparse p (cExps j))
  (mulSparse (Nat.shiftLeft 1 pExp) qExps)

def digit (i j : Nat) : Nat := (i / 4^(4-j)) % 4
def expIndex (s t shift : Nat) : Option Nat :=
  (List.range 5).foldl (fun a j => do
    let k <- a
    let v := digit s j + (if j=0 then shift else 0)
    let w := 4*digit t j
    if v <= w && w-v <= 10 then some (k+(w-v)*stride j) else none) (some 0)
def rowFromH (H s shift : Nat) : Nat :=
  (List.range N).foldl (fun a t => match expIndex s t shift with
    | none => a
    | some e => if H.testBit e then Nat.xor a (Nat.shiftLeft 1 t) else a) 0
def matrix (shift : Nat) : Array Nat :=
  let H := polynomial
  ((List.range N).map (fun s => rowFromH H s shift)).toArray

def A : Array Nat := matrix 0
def B : Array Nat := matrix 1

-- Sparse row product: clear the highest set bit at every step.
def mulRow (M : Array Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | fuel+1, b => if b=0 then 0 else
    let j := b.log2
    Nat.xor M[j]! (mulRow M fuel (Nat.xor b (Nat.shiftLeft 1 j)))
def mul (M R : Array Nat) : Array Nat := M.map (mulRow R N)
def zero : Array Nat := Array.replicate N 0
def rot (i : Nat) : Nat := (i % 256)*4 + i/256
def trace (M : Array Nat) : Bool :=
  (List.range N).foldl (fun a i => Bool.xor a (M[i]!.testBit (rot i))) false

def B2 := mul B A
def B3 := mul B2 A

-- Finite computational claims. We use native_decide for these three
-- large fixed checks; the compiler trust is stated in #print axioms.
theorem first_trace : trace B = false := by native_decide
theorem second_trace : trace B2 = false := by native_decide
theorem third_zero : B3 = zero := by native_decide

-- A second exact implementation of the matrix check using exponent enumeration,
-- not row scans, can be compared outside the kernel (see Python reproduction).

def run : Nat → Array Nat
  | 0 => B
  | k+1 => mul (run k) A

theorem mulRow_zero (M : Array Nat) (fuel : Nat) : mulRow M fuel 0 = 0 := by
  cases fuel <;> simp [mulRow]

theorem mul_zero (M : Array Nat) : mul zero M = zero := by
  simp [mul, zero, mulRow_zero]

theorem run_ge_two (k : Nat) : run (k+2) = zero := by
  induction k with
  | zero => exact third_zero
  | succ k ih =>
    rw [show k+1+2 = (k+2)+1 by omega, run, ih, mul_zero]

theorem trace_zero : trace zero = false := by native_decide

theorem all_traces (k : Nat) : trace (run k) = false := by
  cases k with
  | zero => exact first_trace
  | succ k =>
    cases k with
    | zero => exact second_trace
    | succ k =>
      rw [show k+1+1 = k+2 by omega, run_ge_two, trace_zero]

#print axioms first_trace
#print axioms second_trace
#print axioms third_zero
#print axioms all_traces
end DobbertinVertical
