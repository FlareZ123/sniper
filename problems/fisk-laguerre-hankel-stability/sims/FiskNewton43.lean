import Std

namespace FiskNewton43

/-- Falling product, with integer base; no divisions. -/
def fall (x : Int) : Nat → Int
  | 0 => 1
  | r+1 => fall x r * (x - (r : Int))

/-- Positive factorial, used to clear the linearization denominator. -/
def fact : Nat → Int
  | 0 => 1
  | r+1 => fact r * (r+1 : Nat)

/-- The basis f_i(B) = product_{a=0}^{i-1}(B-a(a+1)). -/
def basis (B : Int) : Nat → Int
  | 0 => 1
  | i+1 => basis B i * (B-(i : Int)*((i : Int)+1))

/-- Overlap recurrence for coefficients of f_i f_j. -/
def lin : Nat → Nat → Nat → Int
  | 0, _, 0 => 1
  | 0, _, _+1 => 0
  | _+1, _, 0 => 1
  | i+1, j, r+1 => lin i j (r+1) +
      (((i : Int)+(j : Int)-(r : Int))*((i : Int)+(j : Int)-(r : Int)+1)
        -(i : Int)*((i : Int)+1))*lin i j r

theorem fact_pos (r : Nat) : 0 < fact r := by
  induction r with
  | zero => decide
  | succ r ih => simp only [fact]; exact Int.mul_pos ih (by omega)

theorem fall_left (x : Int) (r : Nat) : fall (x+1) (r+1) = (x+1)*fall x r := by
  induction r with
  | zero => simp [fall]
  | succ r ih =>
    change fall (x+1) (r+1) * (x+1-((r+1 : Nat):Int)) = (x+1)*(fall x r*(x-(r:Int)))
    rw [ih]
    grind

theorem fall_zero (x r : Nat) (h : x < r) : fall (x : Int) r = 0 := by
  induction r with
  | zero => omega
  | succ r ih =>
    by_cases h' : x < r
    · simp [fall, ih h']
    · have he : x = r := by omega
      subst r
      simp [fall]

theorem fall_nonneg (x r : Nat) : 0 ≤ fall (x : Int) r := by
  induction r with
  | zero => simp [fall]
  | succ r ih =>
    by_cases h : x < r+1
    · rw [fall_zero x (r+1) h]; simp
    · simp only [fall]; exact Int.mul_nonneg ih (by omega)

/-- Exactly the cancellation that verifies the overlap recurrence. -/
theorem recurrence_ring (i j r : Int) :
    (i+1)*(i+j+1)*(j-r) =
    (i-r)*(j-r)*(i+j-r)+(r+1)*((i+j-r)*(i+j-r+1)-i*(i+1)) := by
  grind

/-- Closed factorial coefficient formula, without a division operation. -/
theorem lin_closed (i j r : Nat) :
    fact r * lin i j r = fall (i : Int) r * fall (j : Int) r * fall ((i : Int)+(j : Int)) r := by
  induction i generalizing r with
  | zero =>
    cases r with
    | zero => simp [fact, lin, fall]
    | succ r =>
      have hz : fall (0:Int) (r+1)=0 := fall_zero 0 (r+1) (by omega)
      simp [lin, hz]
  | succ i ih =>
    cases r with
    | zero => simp [fact, lin, fall]
    | succ r =>
      have h := ih r
      have hs := ih (r+1)
      simp only [fact, fall, Int.natCast_succ] at hs
      simp only [lin, Int.natCast_succ, fall_left, fact]
      -- Expand just the left factor at r+1 and regroup with the induction hypotheses.
      change (fact r * ((r : Int)+1)) * (lin i j (r+1) + _ * lin i j r) = _
      rw [Int.mul_add]
      have hs' : fact r * ((r : Int)+1) * lin i j (r+1) =
        (fall (i : Int) r * ((i : Int)-(r : Int))) *
        (fall (j : Int) r * ((j : Int)-(r : Int))) *
        (fall ((i : Int)+(j : Int)) r * ((i : Int)+(j : Int)-(r : Int))) := hs
      rw [hs']
      have hreg : (fact r * ((r : Int)+1)) *
          ((((i : Int)+(j : Int)-(r : Int))*((i : Int)+(j : Int)-(r : Int)+1)
          -(i : Int)*((i : Int)+1))*lin i j r) =
          ((r : Int)+1)*(((i : Int)+(j : Int)-(r : Int))*((i : Int)+(j : Int)-(r : Int)+1)
          -(i : Int)*((i : Int)+1))*(fact r*lin i j r) := by grind
      rw [hreg, h]
      rw [show (i : Int)+1+(j : Int) = (i : Int)+(j : Int)+1 by omega, fall_left]
      simp only [fall]
      -- recurrence_ring clears all factorial factors.
      have hc := recurrence_ring (i : Int) (j : Int) (r : Int)
      grind

theorem lin_nonneg (i j r : Nat) : 0 ≤ lin i j r := by
  have h := lin_closed i j r
  have hp := fact_pos r
  have h0 := fall_nonneg i r
  have h1 := fall_nonneg j r
  have h2 := fall_nonneg (i+j) r
  simp only [Int.natCast_add] at h2
  have hn := Int.mul_nonneg (Int.mul_nonneg h0 h1) h2
  rw [← h] at hn
  exact Int.nonneg_of_mul_nonneg_right hn hp

theorem lin_vanish (i j r : Nat) (h : i < r) : lin i j r = 0 := by
  have h0 := lin_closed i j r
  rw [fall_zero i r h] at h0
  have hp := fact_pos r
  simp only [Int.zero_mul] at h0
  exact (Int.mul_eq_zero.mp h0).resolve_left (by omega)

/-- Finite sum over 0 <= r < n. -/
def sumN (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sumN_congr (f g : Nat → Int) (n : Nat) (h : ∀ r, r<n → f r = g r) : sumN f n = sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN]; rw [ih (fun r hr => h r (by omega)), h n (by omega)]

theorem sumN_add (f g : Nat → Int) (n : Nat) : sumN (fun r => f r+g r) n = sumN f n+sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN, ih]; grind

theorem sumN_mul (a : Int) (f : Nat → Int) (n : Nat) : a*sumN f n = sumN (fun r => a*f r) n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN, Int.mul_add, ih]

theorem sumN_head (f : Nat → Int) (n : Nat) : sumN f (n+1) = f 0+sumN (fun r => f (r+1)) n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    change sumN f (n+1)+f (n+1) = f 0 + (sumN (fun r => f (r+1)) n + f (n+1))
    rw [ih]
    grind

/-- Full finite polynomial product identity, valid at every integer B. -/
theorem basis_linearization (B : Int) (i j : Nat) :
    basis B i * basis B j = sumN (fun r => lin i j r * basis B (i+j-r)) (i+1) := by
  induction i with
  | zero => simp [basis, sumN, lin]
  | succ i ih =>
    let d := fun r : Nat => ((i : Int)+(j : Int)-(r : Int))*((i : Int)+(j : Int)-(r : Int)+1)-(i : Int)*((i : Int)+1)
    let a := B-(i : Int)*((i : Int)+1)
    have he : basis B (i+1) * basis B j = a*(basis B i * basis B j) := by simp only [basis, a]; grind
    rw [he, ih, sumN_mul]
    let u := fun r : Nat => lin i j r * basis B (i+j+1-r)
    let v := fun r : Nat => d r * lin i j r * basis B (i+j-r)
    have hs : sumN (fun r => a*(lin i j r*basis B (i+j-r))) (i+1) = sumN (fun r => u r+v r) (i+1) := by
      apply sumN_congr
      intro r hr
      have hle : r ≤ i+j := by omega
      have hi : i+j+1-r=(i+j-r)+1 := by omega
      simp only [u,v,a,d,hi,basis,Int.ofNat_sub hle,Int.natCast_add]
      grind
    rw [hs, sumN_add]
    have hu : sumN u (i+1) = sumN u (i+2) := by
      simp only [sumN]
      have hvan := lin_vanish i j (i+1) (by omega)
      simp [u,hvan]
    rw [hu, sumN_head u (i+1)]
    rw [show i+1+j=i+j+1 by omega]
    rw [sumN_head (fun r => lin (i+1) j r*basis B (i+j+1-r)) (i+1)]
    have hh : u 0 = lin (i+1) j 0*basis B (i+j+1-0) := by cases i <;> simp [u, lin]
    rw [hh]
    have hm : sumN (fun r => u (r+1)) (i+1)+sumN v (i+1) =
        sumN (fun r => lin (i+1) j (r+1)*basis B (i+j+1-(r+1))) (i+1) := by
      rw [← sumN_add]
      apply sumN_congr
      intro r hr
      simp only [u,v,d,lin]
      rw [show i+j+1-(r+1)=i+j-r by omega]
      grind
    omega

/-- Exact beta-binomial pair moment excess, cleared of its denominator. -/
theorem pair_excess (k r : Int) :
    (r+1)*(8*r*(k-r)-k*(k-1))+(k-2*r)*(k-2*r-1)*(2*r+1) = r*(k+1)*(k+2) := by
  grind

#print axioms recurrence_ring
#print axioms lin_closed
#print axioms lin_nonneg
#print axioms lin_vanish
#print axioms basis_linearization
#print axioms pair_excess

end FiskNewton43
