import Std
open Lean.Grind
namespace Pos53
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Integer-polynomial certificate with coefficients in ascending order.
def ev (x : Int) : List Int → Int
  | [] => 0
  | a::as => a+x*ev x as

def add : List Int → List Int → List Int
  | [],b => b
  | a,[] => a
  | a::as,b::bs => (a+b)::add as bs

def scale (c : Int) : List Int → List Int
  | [] => []
  | a::as => (c*a)::scale c as

def mul : List Int → List Int → List Int
  | [],_ => []
  | a::as,b => add (scale a b) (0::mul as b)

def pow (a : List Int) : Nat → List Int
  | 0 => [1]
  | n+1 => mul a (pow a n)

def sub (a b : List Int) := add a (scale (-1) b)

def compose (a : List Int) : List Int → List Int
  | [] => []
  | b::bs => add [b] (mul a (compose a bs))

theorem ev_add (x : Int) (a b : List Int) : ev x (add a b)=ev x a+ev x b := by
  induction a generalizing b with
  | nil => simp [add,ev]
  | cons a as ih =>
    cases b with
    | nil => simp [add,ev]
    | cons b bs => simp [add,ev,ih]; grind

theorem ev_scale (x c : Int) (a : List Int) : ev x (scale c a)=c*ev x a := by
  induction a with
  | nil => simp [scale,ev]
  | cons a as ih => simp [scale,ev,ih]; grind

theorem ev_mul (x : Int) (a b : List Int) : ev x (mul a b)=ev x a*ev x b := by
  induction a with
  | nil => simp [mul,ev]
  | cons a as ih => simp [mul,ev,ev_add,ev_scale,ih]; grind

theorem ev_pow (x : Int) (a : List Int) (n : Nat) : ev x (pow a n)=(ev x a)^n := by
  induction n with
  | zero => simp [pow,ev]
  | succ n ih => simp [pow,ev_mul,ih,Int.pow_succ]; grind

theorem ev_sub (x : Int) (a b : List Int) : ev x (sub a b)=ev x a-ev x b := by
  simp [sub,ev_add,ev_scale]; grind

theorem ev_compose (x : Int) (a b : List Int) : ev x (compose a b)=ev (ev x a) b := by
  induction b with
  | nil => simp [compose,ev]
  | cons b bs ih => simp [compose,ev_add,ev_mul,ih,ev]

theorem ev_nonneg (x : Int) (h : 0 ≤ x) (a : List Int)
    (ha : ∀ c ∈ a, 0 ≤ c) : 0 ≤ ev x a := by
  induction a with
  | nil => simp [ev]
  | cons a as ih =>
    have h1 : 0 ≤ a := ha a (by simp)
    have h2 : ∀ c ∈ as, 0 ≤ c := by intro c hc; exact ha c (by simp [hc])
    have h3 := ih h2
    simp [ev]
    exact Int.add_nonneg h1 (Int.mul_nonneg h h3)

def coeff : List Int := [0,0,0,3,13,29,24,-4,-70,-128,-148,-65,118,370,600,712,609,211,-444,-1290,-2101,-2672,-2750,-2290,-1373,-297,606,1024,859,196,-715,-1570,-2136,-2324,-2141,-1742,-1263,-826,-481,-259,-124,-55,-23,-9,2]

def shifted := compose [7,1] coeff

theorem shift_certificate : shifted.head? = some 185429398666804607720495235962384064 ∧
  shifted.all (fun c => decide (0 ≤ c)) = true := by decide +kernel

theorem positive (q : Int) (hq : 7 ≤ q) : 0 < ev q coeff := by
  have h : 0 ≤ q-7 := by omega
  have hs : ev (q-7) shifted = ev q coeff := by
    unfold shifted
    rw [ev_compose]
    have hv : ev (q-7) [7,1] = q := by simp [ev]; omega
    rw [hv]
  rw [← hs]
  have hc := shift_certificate
  generalize he : shifted = s at hc ⊢
  cases s with
  | nil => simp at hc
  | cons a as =>
    have ha : a = 185429398666804607720495235962384064 := by simpa using hc.1
    have hb : ∀ c ∈ as, 0 ≤ c := by
      intro c hm
      have hh := (List.all_eq_true.mp hc.2) c (by simp [hm])
      exact of_decide_eq_true hh
    have h0 := ev_nonneg (q-7) h as hb
    simp [ev]
    have h1 := Int.mul_nonneg h h0
    omega

-- Compute the cleared lower-bound numerator from the counting formula.
def X : List Int := [0,1]
def one : List Int := [1]
def pg (n : Nat) : List Int := List.replicate n 1
def G52 : List Int := [1,1,2,2,2,1,1]
def G42 : List Int := [1,1,2,1,1]
def Q := pow X 11
def L := pg 5
def M := mul (sub (pow X 4) one) (mul X (pg 3))
def N := add G52 (mul L M)
def nD2 := mul X (sub (pow X 2) one)
def nD3 := mul (sub (pow X 3) one) (mul X (pg 2))
def n3 := mul (pg 3) (add one nD2)
def n2 := add one (mul (pg 2) (pow X 2))
def n1 := pg 3
def nh := sub (add one L) (pg 2)
def n4 := add G42 (mul (pg 4) (pg 6))
def c2x2 (a : List Int) := mul a (sub a one)
def c3x6 (a : List Int) := mul (c2x2 a) (sub a [2])
-- Six times the span-three bound, twice the pair bounds, six times the
-- common-line triple bound, twice the span-four bound.
def C3x6 := add (mul G52 (add (c3x6 n3) (mul nD3 (c3x6 n2))))
  (mul (mul L (c2x2 M)) (sub n1 [2]))
def Pnx2 := mul G52 (add (mul nD2 (c2x2 nh)) (c2x2 n3))
def Ccx6 := mul G52 (add (mul nD2 (c3x6 nh)) (c3x6 n3))
def Prx2 := mul L (c2x2 (add M (pg 4)))
def C4x2 := add (mul (c2x2 N) n4) (mul (add Pnx2 Prx2) (sub N [2]))
def first := sub (sub (add (sub (scale 6 (pow Q 3)) (scale 6 (mul N (pow Q 2))))
  (scale 3 (mul (c2x2 N) Q))) (c3x6 N)) (mul C3x6 Q)
def second := add (add (scale 3 (mul (add Q one) C4x2)) (c3x6 N))
  (add (scale 3 (mul (mul Pnx2 (sub N [2])) Q)) (mul Ccx6 (pow Q 2)))
def numerator := sub (mul (sub Q L) first) second
-- Operations may retain trailing zero coefficients; compare evaluation
-- coefficientwise up to the exact maximal computed length.
def trim (a : List Int) := (a.reverse.dropWhile (· == 0)).reverse

theorem expansion : numerator = coeff := by decide +kernel

theorem numerator_positive (q : Int) (hq : 7 ≤ q) : 0 < ev q numerator := by
  rw [expansion]
  exact positive q hq


#print axioms ev_add
#print axioms ev_scale
#print axioms ev_mul
#print axioms ev_pow
#print axioms ev_sub
#print axioms ev_compose
#print axioms ev_nonneg
#print axioms shift_certificate
#print axioms positive
#print axioms expansion
#print axioms numerator_positive
end Pos53
