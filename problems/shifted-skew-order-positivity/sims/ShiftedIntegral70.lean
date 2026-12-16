import Std
import Lean

/-! Agent 70: integer-polynomial evaluation and bounded lower-row pattern
certificates. The analytic beta-moment reduction is in the manuscript. -/
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace ShiftedIntegral70

def eval (x : Int) : List Int → Int
  | [] => 0
  | a::p => a+x*eval x p

def add : List Int → List Int → List Int
  | [], q => q
  | p, [] => p
  | a::p,b::q => (a+b)::add p q

def scale (c : Int) (p : List Int) : List Int := p.map (c*·)

def mulLinear (c : Int) (p : List Int) : List Int := add (scale c p) (0::p)

theorem eval_add (x : Int) (p q : List Int) : eval x (add p q) = eval x p + eval x q := by
  induction p generalizing q with
  | nil => simp [add,eval]
  | cons a p ih =>
    cases q with
    | nil => simp [add,eval]
    | cons b q => simp [add,eval,ih]; grind

theorem eval_scale (x c : Int) (p : List Int) : eval x (scale c p) = c*eval x p := by
  induction p with
  | nil => simp [scale,eval]
  | cons a p ih => simp [scale,eval] at ih ⊢; grind

theorem eval_mulLinear (x c : Int) (p : List Int) : eval x (mulLinear c p) = (x+c)*eval x p := by
  simp [mulLinear,eval_add,eval_scale,eval]; grind

theorem eval_nonnegative (x : Int) (hx : 0 ≤ x) (p : List Int) (hp : ∀ a ∈ p, 0 ≤ a) : 0 ≤ eval x p := by
  induction p with
  | nil => simp [eval]
  | cons a p ih =>
    have ha := hp a (by simp)
    have hb := ih (fun b h => hp b (by simp [h]))
    simp [eval]
    exact Int.add_nonneg ha (Int.mul_nonneg hx hb)

theorem eval_positive (x a : Int) (hx : 0 ≤ x) (ha : 0 < a) (p : List Int) (hp : ∀ b ∈ p, 0 ≤ b) : 0 < eval x (a::p) := by
  have h := eval_nonnegative x hx p hp
  simp [eval]
  have hh := Int.mul_nonneg hx h
  omega

def factors (cs : List Int) : List Int := cs.foldl (fun p c => mulLinear c p) [1]

theorem eval_factorsAux (x : Int) (cs : List Int) (p : List Int) :
  eval x (cs.foldl (fun p c => mulLinear c p) p) = eval x p * (cs.map (x+·)).prod := by
  induction cs generalizing p with
  | nil => simp
  | cons c cs ih => simp [List.foldl_cons,ih,eval_mulLinear]; grind

theorem eval_factors (x : Int) (cs : List Int) : eval x (factors cs) = (cs.map (x+·)).prod := by
  simp [factors,eval_factorsAux,eval]

def choose : Nat → Nat → Nat
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => choose n k + choose n (k+1)

def ch (n k : Nat) : Int := Int.ofNat (choose n k)

def sg (n : Nat) : Int := if n%2==0 then 1 else -1

def subsets : List Nat → List (List Nat)
  | [] => [[]]
  | x::xs => subsets xs ++ (subsets xs).map (x::·)

-- All positive strict inner parts fitting the connected lower-row overlap.
-- At least two zero-inner rows remain.
def inners (prev : Nat) : List Nat → List (List Nat)
  | [] => [[]]
  | [_] => [[]]
  | b::c::bs => [[]] ++ ((List.range (min (prev-1) b)).map (·+1)).flatMap fun m =>
    (inners m (c::bs)).map (m::·)

def get (xs : List Nat) (i : Nat) : Nat := xs[i]?.getD 0

def matrix (lam mu : List Nat) (i j : Nat) : Int :=
  if j < mu.length then
    if get mu j ≤ get lam i then ch (get lam i - get mu j + i-j-1) (i-j-1) else 0
  else ch (get lam i+i-j-2) (get lam i-1)

def ell (lam mu : List Nat) : List Int :=
  ((List.range (lam.length-1)).reverse.foldl (fun e j =>
    let rhs := if j<mu.length then 0 else sg j
    let v := rhs - ((List.range (lam.length-j-2)).map (fun k =>
      let i := j+2+k
      e[i]?.getD 0 * matrix lam mu i j)).sum
    e.set (j+1) v) (List.replicate lam.length 0))

def J (lam mu : List Nat) (e : List Int) (j : Nat) : Int :=
  sg (mu.length+j) * ch (mu.length+j) j *
    ((List.range (lam.length-1)).map (fun k =>
      let i := k+1
      let b := get lam i
      if j < b then e[i]?.getD 0 * ch (b+i-1) (b-1-j) else 0)).sum

def numerator (tail mu : List Nat) : List Int :=
  let B := tail.headD 0
  let lam := (B+1)::tail
  let e := ell lam mu
  ((List.range B).map (fun j =>
    let K := 2*Int.ofNat (j+mu.length+1)*J lam mu e j - Int.ofNat (j+1)*J lam mu e (j+1)
    scale K (factors (((List.range B).filter (· != j)).map (fun k => Int.ofNat (B+k+2)))))).foldl add []

def patterns (B : Nat) : List (List Nat × List Nat) :=
  (subsets ((List.range (B-1)).map (·+1)).reverse).flatMap fun xs =>
    let tail := B::xs
    (inners (B+1) tail).map (fun mu => (tail,mu))

def check (B : Nat) : Bool :=
  (patterns B).all fun (tail,mu) =>
    let p := numerator tail mu
    (p.headD 0 > 0) && p.all (fun a => a ≥ 0)

theorem counts_small : ((List.range 5).map (fun k => (patterns (k+1)).length)) = [1,4,16,63,246] := by decide
theorem sign_small : (List.range 5).all (fun k => check (k+1)) = true := by decide

-- Literal grid linear extensions for the eight-cell deletion obstruction.
def cells (lam mu : List Nat) : List (Nat × Nat) :=
  (lam.zipIdx).flatMap fun (a,i) =>
    (List.range a).filterMap fun j =>
      if get mu i ≤ j then some (i,i+j) else none

def below (x y : Nat × Nat) : Bool := x.1 ≤ y.1 && x.2 ≤ y.2

def exts (grid : List (Nat × Nat)) : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | n+1, xs => xs.flatMap fun i =>
    if xs.all (fun j => j==i || !below (grid[j]?.getD (0,0)) (grid[i]?.getD (0,0))) then
      (exts grid n (xs.filter (· != i))).map (i::·)
    else []

def desc (xs : List Nat) : Nat := ((xs.zip xs.tail).filter (fun (i,j) => i>j)).length
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def linearScaled (lam mu : List Nat) : Int :=
  let grid := cells lam mu
  let n := grid.length
  ((exts grid n (List.range n)).map fun xs =>
    let j := desc xs
    sg j * Int.ofNat (fact j * fact (n-j-1))).sum

theorem deletion_obstruction : linearScaled [5,2,1] [] = 1536 ∧
  linearScaled [5,2,1] [1] = 180 ∧ (1536 : Nat)*fact 7 > 180*fact 8 := by decide

-- Checkerboard signs imply that every staircase-tail contribution has
-- the same sign; the predicted leading coefficient is strictly positive.
def leadingCheck (B : Nat) : Bool :=
  (patterns B).all fun (tail,mu) =>
    let lam := (B+1)::tail
    let r := lam.length
    let d := r-mu.length
    let e := ell lam mu
    let E := ((List.range (r-1)).map fun k =>
      let i := k+1
      if get lam i == r-i then (e[i]?.getD 0).natAbs else 0).sum
    let p := numerator tail mu
    let deg := B+1-d
    let expected := Int.ofNat (fact (d-1)*choose (r-1) (d-1)*(1+E))
    (d-1 ≤ B) &&
    ((List.range (r-1)).all fun k => sg k * e[k+1]?.getD 0 ≥ 0) &&
    (p[deg]?.getD 0 == expected) &&
    ((p.drop (deg+1)).all (· == 0))

theorem leading_small : (List.range 5).all (fun k => leadingCheck (k+1)) = true := by decide

#print axioms leading_small
#print axioms deletion_obstruction
#print axioms eval_add
#print axioms eval_mulLinear
#print axioms eval_positive
#print axioms eval_factors
#print axioms counts_small
#print axioms sign_small
end ShiftedIntegral70
