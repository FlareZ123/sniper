import Std

namespace UnitCircle96

-- Dense exact trivariate integer coefficients: x=q-2, v=E-2, t=2-lambda.
abbrev U := List Int
abbrev V := List U
abbrev W := List V

def addU : U → U → U
  | [], b => b
  | a, [] => a
  | a::as, b::bs => (a+b)::addU as bs
def negU (a : U) : U := a.map (-·)
def scaleU (a : Int) (b : U) : U := b.map (a*·)
def mulU : U → U → U
  | [], _ => []
  | a::as, b => addU (scaleU a b) (0::mulU as b)
def trimU : U → U
  | [] => []
  | a::as => let bs := trimU as; if a == 0 && bs.isEmpty then [] else a::bs

def addV : V → V → V
  | [], b => b
  | a, [] => a
  | a::as, b::bs => addU a b :: addV as bs
def negV (a : V) : V := a.map negU
def mulV : V → V → V
  | [], _ => []
  | a::as, b => addV (b.map (mulU a)) ([]::mulV as b)
def trimV : V → V
  | [] => []
  | a::as => let b := trimU a; let bs := trimV as
             if b.isEmpty && bs.isEmpty then [] else b::bs

def addW : W → W → W
  | [], b => b
  | a, [] => a
  | a::as, b::bs => addV a b :: addW as bs
def mulW : W → W → W
  | [], _ => []
  | a::as, b => addW (b.map (mulV a)) ([]::mulW as b)
def trimW : W → W
  | [] => []
  | a::as => let b := trimV a; let bs := trimW as
             if b.isEmpty && bs.isEmpty then [] else b::bs

structure P where
  rows : W
  deriving DecidableEq

def addP (a b : P) : P := ⟨trimW (addW a.rows b.rows)⟩
def negP (a : P) : P := ⟨a.rows.map negV⟩
def mulP (a b : P) : P := ⟨trimW (mulW a.rows b.rows)⟩
def constP (n : Int) : P := ⟨if n == 0 then [] else [[[n]]]⟩
def powP (a : P) : Nat → P
  | 0 => constP 1
  | n+1 => mulP a (powP a n)
instance : Add P := ⟨addP⟩
instance : Neg P := ⟨negP⟩
instance : Sub P := ⟨fun a b => addP a (negP b)⟩
instance : Mul P := ⟨mulP⟩
instance : Pow P Nat := ⟨powP⟩
instance (n : Nat) : OfNat P n := ⟨constP (Int.ofNat n)⟩

def x : P := ⟨[[],[[1]]]⟩
def v : P := ⟨[[[],[1]]]⟩
def t : P := ⟨[[[0,1]]]⟩
def q := x+2
def E := v+2
def lam := 2-t

-- (T_(n-1),T_n), with n indexed from 1.
def rankPair : Nat → P × P
  | 0 => (1,v+t-1)
  | n+1 => let (a,b) := rankPair n
           let d := (E-1)*q^(n+1)-lam
           let e := (q^(n+1)-1)*(1+E*q^n)
           (b,d*b+e*a)
def T : Nat → P
  | 0 => 1
  | n+1 => (rankPair n).2

def row (p : P) (i : Nat) : V := p.rows[i]?.getD []
def coV (p : V) (j k : Nat) : Int := (p[j]?.getD [])[k]?.getD 0
def coef (p : P) (i j k : Nat) : Int := coV (row p i) j k
def nnV (p : V) : Bool := p.all (fun r => r.all (fun c => decide (0 ≤ c)))
def nn (p : P) : Bool := p.rows.all nnV

-- Each fold is pointwise downward for 0 <= t <= 1:
-- negative t^k, k>=2, becomes t; then remaining negative t becomes 1.
def foldU (p : U) : U :=
  let c0 := p[0]?.getD 0
  let c1 := p[1]?.getD 0 + (p.drop 2).foldl (fun s a => s + min a 0) 0
  (c0 + min c1 0) :: max c1 0 :: (p.drop 2).map (fun a => max a 0)
def foldV (p : V) : V := p.map foldU

def dominance (p : P) (i : Nat) (a b : Int) : V :=
  foldV (addV (mulV [[b]] (row p (i+1))) (negV (mulV [[a]] (row p i))))

def posDerivs (p : P) : Bool :=
  (p.rows.all fun r => (r.drop 1).all (fun u => u.all (fun a => decide (0 ≤ a))) &&
    r.all (fun u => (u.drop 1).all (fun a => decide (0 ≤ a)))) &&
  decide (0 < coef p 0 1 0 ∧ 0 < coef p 0 0 1)

def signs (p : P) : Bool := nn p && decide (0 < coef p 0 0 0)

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem rank_two_identity : T 2 = 3-v-t+2*v*v+3*v*t+t*t+x*(2+v+t+v*v+v*t) := by decide

theorem rank_four_positive : signs (T 4) = true := by decide
theorem rank_six_positive : signs (T 6) = true := by decide
theorem rank_seven_positive : signs (T 7) = true := by decide

theorem rank_three_derivatives : posDerivs (T 3) = true := by decide
theorem rank_five_derivatives : posDerivs (T 5) = true := by decide

theorem rank_three_negative_part : nn (T 3+9+10*x+2*x*x) = true ∧
    coef (T 3) 0 0 0 = -9 ∧ coef (T 3) 1 0 0 = -10 ∧ coef (T 3) 2 0 0 = -2 := by decide

theorem rank_five_negative_part : nn (T 5+405+66*x) = true ∧
    coef (T 5) 0 0 0 = -405 ∧ coef (T 5) 1 0 0 = -66 := by decide

theorem rank_three_degree : (T 3).rows.length = 4 ∧
    coef (T 3) 3 0 0 = 0 ∧ 0 < coef (T 3) 3 1 0 ∧ 0 < coef (T 3) 3 0 1 := by decide

def dom3 (i : Nat) (a b : Int) : Bool :=
  let p := dominance (T 3) i a b
  nnV p && decide (0 < coV p 0 0)

theorem rank_three_dominance : dom3 0 5 4 = true ∧ dom3 1 1 4 = true ∧
    dom3 2 1 10 = true := by decide

theorem rank_five_high_rows : (T 5).rows.length = 11 ∧
    (List.range 9).all (fun j => nnV (row (T 5) (j+2)) &&
      decide (0 < coef (T 5) (j+2) 0 0)) = true := by decide

theorem rank_five_dominance : let p := dominance (T 5) 0 66 405
    nnV p = true ∧ coV p 0 0 = 0 ∧ 0 < coV p 1 0 ∧ 0 < coV p 0 1 := by decide

-- Exact q derivative of the rank-five normalized central Fourier symbol.
def scaleV (n : Int) (p : V) : V := p.map (scaleU n)
def derivW : W → Nat → W
  | [], _ => []
  | a::as, n => scaleV (Int.ofNat n) a :: derivW as (n+1)
def dx (p : P) : P := ⟨trimW (derivW (p.rows.drop 1) 1)⟩
def G5 := (1+x)*dx (T 5)-T 5

theorem rank_five_q_symbol : nn (G5+t^5) = true ∧
    coef G5 0 0 5 = -1 ∧ coef G5 0 0 0 = 339 ∧ 4 ≤ coef G5 0 0 4 := by decide

def strictSeed (d : Nat) : Bool :=
  decide (0 < coef (T d) 1 0 0 ∧ 0 < coef (T d) 0 1 0 ∧ 0 < coef (T d) 0 0 1)
theorem strict_seed_derivatives : strictSeed 4 = true ∧ strictSeed 6 = true ∧
    strictSeed 7 = true := by decide

-- Homogenized integer evaluations of the intercept polynomials.
def homX (p : P) (n d : Int) (deg : Nat) : Int :=
  (List.range (deg+1)).foldl (fun s i => s + coef p i 0 0*n^i*d^(deg-i)) 0
def homV (p : P) (n d : Int) (deg : Nat) : Int :=
  (List.range (deg+1)).foldl (fun s i => s + coef p 0 i 0*n^i*d^(deg-i)) 0

theorem rank_five_intercept_brackets :
    homX (T 5) 21920 100000 10 < 0 ∧ 0 < homX (T 5) 21921 100000 10 ∧
    homV (T 5) 5529 100000 5 < 0 ∧ 0 < homV (T 5) 5530 100000 5 := by decide

#print axioms rank_two_identity
#print axioms rank_four_positive
#print axioms rank_six_positive
#print axioms rank_seven_positive
#print axioms rank_three_derivatives
#print axioms rank_five_derivatives
#print axioms rank_three_negative_part
#print axioms rank_five_negative_part
#print axioms rank_three_degree
#print axioms rank_three_dominance
#print axioms rank_five_high_rows
#print axioms rank_five_dominance
#print axioms rank_five_q_symbol
#print axioms strict_seed_derivatives
#print axioms rank_five_intercept_brackets

end UnitCircle96
