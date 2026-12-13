import Std

/-! Independent arithmetic and finite class-rank interface for Thawinrak 6.3.
The Ehrhart identification, passage from finite class masks to arbitrary subsets,
and real-root factor argument are mathematical lemmas in the companion review.
No external libraries or trusted native evaluation are used. -/
namespace IndependentPolymatroid14
set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

-- A class mask records which of three parallel classes a subset intersects.
def rank3 (a : Fin 8) : Nat :=
  if a.val == 0 then 0 else
  if a.val == 1 || a.val == 2 || a.val == 4 then 1 else 2

def joinMask (a b : Fin 8) : Fin 8 := ⟨(a.val ||| b.val) % 8, by omega⟩
def meetMask (a b : Fin 8) : Fin 8 := ⟨(a.val &&& b.val) % 8, by omega⟩

theorem rank_normalized : rank3 0 = 0 := by decide

theorem rank_monotone : ∀ a b : Fin 8, meetMask a b = a → rank3 a ≤ rank3 b := by decide

theorem rank_submodular : ∀ a b : Fin 8,
    rank3 (joinMask a b) + rank3 (meetMask a b) ≤ rank3 a + rank3 b := by decide

-- Coefficient calculation anchored at the size-600 class (not A31's size-561).
-- For row n, append C(n,k+1) = C(n,k)*(n-k)/(k+1).
def row (n : Nat) : List Nat :=
  ((List.range n).foldl (fun (l : List Nat) k =>
    (l.headD 0 * (n-k)/(k+1)) :: l) [1]).reverse

def iprod (l r : List Nat) : List Int :=
  List.zipWith (fun a b => Int.ofNat (a*b)) l r

def J (a b : Nat) : List Int := iprod (row a) (row b)
def T (s n : Nat) : List Int := 0 :: iprod (row (s+1)).tail (row (n-s-2))

def plus (a b : List Int) : List Int :=
  match a,b with
  | [], q => q
  | p, [] => p
  | x::p, y::q => (x+y)::plus p q

def minus (a b : List Int) : List Int := plus a (b.map (fun x => -x))

def numeratorPadded : List Int :=
  let j := J 599 564
  let p := minus j (0::j)
  let p := ([561,562,563,564] : List Nat).foldl (fun h s => plus h (T s 1165)) p
  ([0,1,2] : List Nat).foldl (fun h s => minus h (T s 1165)) p

def H : List Int := numeratorPadded.take 565

theorem padded_length : numeratorPadded.length = 566 := by decide
theorem padded_last_zero : numeratorPadded.getLastD 1 = 0 := by decide
theorem actual_degree : H.length = 565 ∧ H.getLastD 0 > 0 := by decide
theorem constant_one : H.headD 0 = 1 := by decide
theorem leading_exact : H.getLastD 0 =
  154278020159555327732501953305232285288099477163116660878900 := by decide

-- H is in increasing order for the h-star polynomial, so it is in decreasing
-- order for its reciprocal. Differentiate this descending coefficient list.
def deriv (p : List Int) : List Int :=
  List.zipWith (fun c k => c * Int.ofNat k) p (List.range p.length).reverse |>.take (p.length-1)

-- A separate homogeneous Horner evaluation for each derivative polynomial.
def homogeneous (p : List Int) (u v : Int) : Int :=
  ((p.tail).foldl (fun (a,power) c =>
    let q := power*v
    (a*u+c*q,q)) (p.headD 0,1)).1

def U : Int := -120341
def V : Int := 79524000
def A : Int := homogeneous H U V
def B : Int := homogeneous (deriv H) U V
def D : Int := homogeneous (deriv (deriv H)) U V

theorem exact_laguerre_violation : B*B < A*D := by decide
theorem strong_margin : 1000000*B*B < A*D := by decide
theorem positive_value_curvature : A>0 ∧ D>0 := by decide

#print axioms rank_normalized
#print axioms rank_monotone
#print axioms rank_submodular
#print axioms padded_length
#print axioms padded_last_zero
#print axioms actual_degree
#print axioms constant_one
#print axioms leading_exact
#print axioms exact_laguerre_violation
#print axioms strong_margin
#print axioms positive_value_curvature
end IndependentPolymatroid14
