import Std

/-! Independent arithmetic of Thawinrak C6.3. The review proves the
literal rank-polytope/Ehrhart correspondence and the real-rootedness
implication in ordinary mathematics. No axiom or native_decide below. -/
namespace IndependentPolymatroid5
set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

-- Exact binomial row, without fixed-width padding.
def row (n k b : Nat) : Nat → List Int
  | 0 => [Int.ofNat b]
  | fuel+1 => Int.ofNat b :: row n (k+1) (b*(n-k)/(k+1)) fuel
def chooseRow (n : Nat) : List Int := row n 0 1 n

def add : List Int → List Int → List Int
  | [], bs => bs
  | as, [] => as
  | a::as, b::bs => (a+b)::add as bs
def sub (as bs : List Int) : List Int := add as (bs.map Int.neg)

def T (s : Nat) : List Int :=
  0 :: List.zipWith (· * ·) (chooseRow (s+1)).tail (chooseRow (1163-s))

-- Complement of the size-600 class consists of 561+3+1 coordinates.
-- Thus H=(1-z)J_(599,564)+sum_(s=561..564) T_s-sum_(s=0..2) T_s.
def coeffs : List Int :=
  let j := List.zipWith (· * ·) (chooseRow 599) (chooseRow 564)
  let r := ([561,562,563,564] : List Nat).foldl (fun h s => add h (T s)) (sub j (0::j))
  ([0,1,2] : List Nat).foldl (fun h s => sub h (T s)) r

-- One extra padded zero occurs in this anchor formula. Remove it only
-- after the exact shape check. In reciprocal order, the input h is the
-- descending coefficients of R(y)=sum h_j y^(564-j).
def h : List Int := coeffs.take 565

def powrow (a b : Int) : Nat → List Int
  | 0 => [b]
  | n+1 => b :: powrow a (a*b) n

-- Terms of v^d R(u/v), where d=564, u=-120341, v=79524000.
def terms : List Int :=
  List.zipWith (· * ·) h
    (List.zipWith (· * ·) (powrow (-120341) 1 564).reverse (powrow 79524000 1 564))

-- Multiply derivative sums by u and u^2 respectively: no divisions,
-- no reuse of the author's simultaneous Horner derivative recurrence.
def moments (e : Nat) : List Int → Int × Int × Int
  | [] => (0,0,0)
  | a::as =>
    let (p,s,t) := moments (e-1) as
    (p+a, s+Int.ofNat e*a, t+Int.ofNat (e*(e-1))*a)

def test := moments 564 terms

theorem exact_shape : coeffs.length = 566 ∧ coeffs.headD 0 = 1 ∧
    h.getLastD 0 = 154278020159555327732501953305232285288099477163116660878900 ∧
    coeffs.getLastD 1 = 0 := by decide

theorem strict_defect : let (p,s,t) := test
  0 < p ∧ 0 < t ∧ 1000000*s*s < p*t := by decide

#print axioms exact_shape
#print axioms strict_defect
end IndependentPolymatroid5
