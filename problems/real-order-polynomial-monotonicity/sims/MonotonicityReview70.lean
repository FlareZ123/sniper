import Std
import Lean

/-! Independent Agent 70 certificates. Build the star polynomial from its
literal power-sum samples, not the author's coefficient list. Validate all
coefficients of the polynomial difference recurrence and normalized
first derivative. Also check the generic simplex count and literal
four-dimensional cube witnesses. -/
set_option warningAsError true
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace MonotonicityReview70

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def choose : Nat → Nat → Nat
  | _,0 => 1
  | 0,_+1 => 0
  | n+1,k+1 => choose n k + choose n (k+1)

def polyAdd : List Int → List Int → List Int
  | [], ys => ys
  | xs, [] => xs
  | x::xs, y::ys => (x+y)::polyAdd xs ys

def falling : Nat → List Int
  | 0 => [1]
  | n+1 => polyAdd (0::falling n) ((falling n).map ((-Int.ofNat n)*·))

def delta (xs : List Int) : List Int := (xs.zip xs.tail).map fun (a,b) => b-a

def deltaHead : Nat → List Int → Int
  | 0,xs => xs.headD 0
  | n+1,xs => deltaHead n (delta xs)

def powerSum (m t : Nat) : Int :=
  ((List.range t).map fun j => Int.ofNat ((j+1)^m)).sum

def starSamples (m : Nat) : List Int :=
  (List.range (m+2)).map fun j => powerSum m (j+1)

def starPoly (m : Nat) : List Int :=
  ((List.range (m+2)).map fun j =>
    let c := Int.ofNat (fact (m+1)/fact j) * deltaHead j (starSamples m)
    (falling j).map (c*·)).foldl polyAdd []

def coeff (p : List Int) (j : Nat) : Int := p[j]?.getD 0

def shifted (p : List Int) (j : Nat) : Int :=
  ((List.range p.length).map fun i => coeff p i * Int.ofNat (choose i j)).sum

def recurrenceCheck (m : Nat) : Bool :=
  let p := starPoly m
  (coeff p 0 == Int.ofNat (fact (m+1))) &&
  (List.range (m+2)).all fun j =>
    shifted p j - coeff p j == Int.ofNat (fact (m+1)*choose m j*2^(m-j))

def derivNum (m : Nat) : List Int :=
  let p := starPoly m
  (List.range (m+2)).map fun j =>
    (Int.ofNat j-Int.ofNat (m+1))*coeff p j + Int.ofNat (j+1)*coeff p (j+1)

theorem recurrence_all : (List.range 15).all recurrenceCheck = true := by decide

theorem small_stars_derivative_nonpositive :
    (List.range 14).all (fun m => (derivNum m).all (fun a => a ≤ 0)) = true := by decide

theorem star14_derivative : coeff (derivNum 14) 0 = 217945728000 := by decide

def homogeneous (p : List Int) (n : Nat) (u v : Int) : Int :=
  ((List.range (n+1)).map fun j => coeff p j * u^j * v^(n-j)).sum

theorem star14_rational_violation :
    homogeneous (starPoly 14) 15 1 100 > Int.ofNat (fact 15) * 101^15 := by decide

-- Weak-composition count: choose d coordinates nonnegative with sum ≤ s.
def sumRange (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumRange f n + f n

theorem sumRange_congr (f g : Nat → Nat) (n : Nat) (h : ∀ i, i<n → f i=g i) :
    sumRange f n = sumRange g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumRange]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem choose_eq_zero (n k : Nat) (h : n<k) : choose n k = 0 := by
  induction n generalizing k with
  | zero => cases k <;> simp_all [choose]
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => simp only [choose]; rw [ih k (by omega), ih (k+1) (by omega)]

theorem hockey (d n : Nat) : sumRange (fun i => choose (i+d) d) n = choose (n+d) (d+1) := by
  induction n with
  | zero =>
    change 0 = choose (0+d) (d+1)
    rw [choose_eq_zero (0+d) (d+1) (by omega)]
  | succ n ih =>
    change sumRange (fun i => choose (i+d) d) n + choose (n+d) d = choose (n+1+d) (d+1)
    rw [ih]
    have he : n+1+d = n+d+1 := by omega
    rw [he, choose]
    omega

def simplexCount : Nat → Nat → Nat
  | 0, _ => 1
  | d+1,s => sumRange (simplexCount d) (s+1)

theorem simplexCount_formula (d s : Nat) : simplexCount d s = choose (s+d) d := by
  induction d generalizing s with
  | zero => simp [simplexCount, choose]
  | succ d ih =>
    simp only [simplexCount]
    rw [sumRange_congr (simplexCount d) (fun i => choose (i+d) d) (s+1) (fun i _ => ih i), hockey]
    congr 1 <;> omega

-- Literal lattice enumeration, independent of stars-and-bars.
def fourCount (s : Nat) : Nat :=
  ((List.range (s+1)).flatMap fun a =>
    (List.range (s+1)).flatMap fun b =>
      (List.range (s+1)).flatMap fun c =>
        (List.range (s+1)).filter fun d => a+b+c+d ≤ 3*s).length

theorem four_counts : fourCount 1 = 15 ∧ fourCount 2 = 76 ∧ fourCount 3 = 241 := by decide

theorem four_violations :
    fourCount 1 * 3^4 < fourCount 2 * 2^4 ∧
    fourCount 1 * 4^4 < fourCount 3 * 2^4 := by decide

-- For the literal (unbounded-width) one-dimensional integral corner
-- polytope [0,L], the count at dilation k is L*k+1.
theorem interval_increase (L k : Nat) (h : 2 ≤ L) :
    (L*k+1)*(k+2) < (L*(k+1)+1)*(k+1) := by
  have he : (L*(k+1)+1)*(k+1) = (L*k+1)*(k+2) + (L-1) := by
    have hl : L-1+1=L := by omega
    grind
  omega

#print axioms recurrence_all
#print axioms small_stars_derivative_nonpositive
#print axioms star14_derivative
#print axioms star14_rational_violation
#print axioms simplexCount_formula
#print axioms four_counts
#print axioms four_violations
#print axioms interval_increase
end MonotonicityReview70
