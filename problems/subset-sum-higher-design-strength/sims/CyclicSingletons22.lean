import Std

/-! Independent finite arithmetic for the punctured cyclic singleton problem.
Only the finite scalar/cyclotomic checks are formalized. The analytic bridge
is stated and proved in the accompanying review. -/
namespace CyclicSingletons22

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def choose (n k : Nat) : Nat :=
  if k ≤ n then fac n / (fac k * fac (n-k)) else 0

def sign (s : Nat) : Int := if s % 2 = 0 then 1 else -1

def units (d t : Nat) : Nat :=
  ((List.range t).filter fun i => Nat.gcd (i+1) d == 1).length

def phi (d : Nat) : Nat := units d d

def divides (a b : Nat) : Bool := a != 0 && b % a == 0

def divisors (n : Nat) : List Nat :=
  ((List.range n).map (·+1)).filter (fun d => divides d n)

def prime (n : Nat) : Bool := n ≥ 2 && (divisors n).length == 2

def mu (n : Nat) : Int :=
  let ps := (divisors n).filter prime
  if ps.any (fun p => divides (p*p) n) then 0 else sign ps.length

def ram (e x : Nat) : Int :=
  ((divisors (Nat.gcd e x)).map fun (d : Nat) => Int.ofNat d * mu (e/d)).sum

def h (n k e d : Nat) : Int :=
  let m := n/e
  let s := k/e
  let r := k%e
  if m = 1 then (units d (k*d/e) : Int)
  else sign s * ((units d (r*d/e) : Int) * (choose (m-1) s : Int) -
     (phi d : Int) * (if s=0 then 0 else (choose (m-2) (s-1) : Int)))

def mom (n k x d : Nat) : Int :=
  (((divisors n).filter fun e => divides d e).map fun e => ram e x * h n k e d).sum

def eqAvg (n k x d : Nat) : Bool :=
  mom n k x d * (phi n : Int) == mom n k x n * (phi d : Int)

def evD (N k : Nat) : Nat := choose (N-2) ((k-1)/2)
def evE (N k : Nat) : Nat :=
  (((divisors N).filter fun a => a ≥ 2 && a ≤ k).map
    fun a => phi (2*a) * choose (N/a-2) ((k-a)/(2*a))).sum

def evGood (N k : Nat) : Bool := evD N k > evE N k + units (2*N) k

def evResidual : List (Nat × Nat) :=
  (((List.range 15).drop 4).flatMap fun N =>
    (((List.range N).drop 3).filter fun k => !evGood N k).map fun k => (N,k))

theorem even_residual_exact : evResidual = [(4,3),(6,3),(6,4),(6,5),(8,4)] := by decide

theorem even_residual_no_equal_average :
    evResidual.all (fun nk => (List.range (2*nk.1)).all fun x =>
      ((divisors (2*nk.1)).filter (· > 1)).any (fun d => !eqAvg (2*nk.1) nk.2 x d)) = true := by decide

-- Exact averaged scalar checks for n=27 (only the zero target survives at k=13).
theorem odd27_zero_avg :
    ((List.range 14).drop 9).filter (fun k => [3,9].all (eqAvg 27 k 0)) = [13] := by decide

-- n=45: after k>=15, M_3 cannot match M_45 unless H_{3,3}=0.
theorem odd45_avg_forces_balance :
    ((List.range 23).drop 15).all (fun k => (List.range 45).all fun x =>
      !(eqAvg 45 k x 3) || h 45 k 3 3 == 0) = true := by decide

-- Exact polynomial representation of S_a evaluated at zeta_n.
-- Each exponent r in [0,n) has a signed coefficient; a is the character index.
def weight (n k e i : Nat) : Int :=
  if i > k then 0 else
    let m := n/e
    let l := (k-i)/e
    if m=1 then 1 else sign l * (choose (m-2) l : Int)

def coeff (n k x a r : Nat) : Int :=
  (((List.range n).drop 1).filter (fun b => (n-(b*x)%n)%n == r)).map
    (fun b =>
      let e := n/Nat.gcd n b
      (((List.range e).drop 1).filter fun i => (i*b+a)%n == 0).map
        (fun i => weight n k e i) |>.sum) |>.sum

-- For n=p^a, a polynomial of degree <n vanishes at a primitive n-th
-- root iff coefficients are constant on the lift classes modulo n/p.
def eqPower (n p k x a b : Nat) : Bool :=
  let d := n/p
  (List.range d).all fun r =>
    let c := coeff n k x a r - coeff n k x b r
    (List.range p).all fun j =>
      coeff n k x a (r+j*d) - coeff n k x b (r+j*d) == c

-- The averaged test screens the finite n=27 corner before the
-- individual-character/cyclotomic check; this covers all reduced k>=3.
def survivors27 : List (Nat × Nat) :=
  ((List.range 14).drop 3).flatMap fun k =>
    ((List.range 27).filter fun x => [3,9].all (eqAvg 27 k x)).map fun x => (k,x)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem odd27_all :
    survivors27.filter (fun kx => ((List.range 27).drop 1).all
      (fun a => eqPower 27 3 kx.1 kx.2 a 1)) = [(13,0)] := by decide

-- Vandermonde's two small ternary rows; the larger rows have a symbolic proof.
theorem ternary_small_rows :
    [9,15].all (fun m => ((List.range ((m-1)/2+1)).drop (m/3)).all fun s =>
      choose (m-1-m/3) (s-s/3) >= (if m=9 then 10 else 126)) = true := by decide

#print axioms even_residual_exact
#print axioms even_residual_no_equal_average
#print axioms odd27_zero_avg
#print axioms odd45_avg_forces_balance
#print axioms odd27_all
#print axioms ternary_small_rows
end CyclicSingletons22
