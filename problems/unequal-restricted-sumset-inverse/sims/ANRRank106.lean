import Std
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace ANR106

def det3 (a b c d e f g h i : Int) : Int :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

def F (b w j : Int) : Int := 6*b+2*j*w-8*j+w*w-3*w+8

def rankDet (b w j : Int) : Int :=
  let a := b+w
  det3
    (w+2*j-1) (w-1) (w+j-1)
    ((w+2*j-3)*(a+j-1)*(b+1)) ((w-3)*(b-j+1)*(a-1)) ((w+j-3)*(a-1)*(b+1))
    ((w+2*j-5)*(a+j-1)*(a+j-2)*(b+1)*(b+2))
    ((w-5)*(b-j+1)*(b-j+2)*(a-1)*(a-2))
    ((w+j-5)*(a-1)*(a-2)*(b+1)*(b+2))

theorem exactRankDet (b w j : Int) :
  rankDet b w j = j*j*(b+1)*(j+1)*(b+w-1)*(2*b+w-1)*(j+w-3)*F b w j := by
  unfold rankDet det3 F
  grind

theorem shiftedF (b w j t : Int) :
  F (b+t) (w-2*t) j = F b w j+4*t*(3-j-w+t) := by
  unfold F
  grind

def shiftedProduct (b w j t : Int) : Int :=
  (j+w-3-2*t)*(F b w j+4*t*(3-j-w+t))

theorem thirdDifference (b w j : Int) :
    shiftedProduct b w j 3 - 3*shiftedProduct b w j 2 +
      3*shiftedProduct b w j 1 - shiftedProduct b w j 0 = -48 := by
  unfold shiftedProduct F
  grind

theorem secondDifference (b w j : Int) :
    F (b+2) (w-4) j - 2*F (b+1) (w-2) j + F b w j = 8 := by
  unfold F
  grind

theorem fourthWeightShift (b w : Int) :
    F (b+1) (w-2) 4 - F b w 4 = -4*w := by
  unfold F
  grind

theorem weightTwoTail (j n : Int) :
    n*(n-2) - (n+j-2)*n = -j*n := by grind

-- A finite-difference proof of the rank step avoids a generic polynomial-root lemma.
theorem fourShifts (p b w j : Int) (hp : ¬ p ∣ (48 : Int)) :
    ¬ (p ∣ shiftedProduct b w j 0 ∧ p ∣ shiftedProduct b w j 1 ∧
       p ∣ shiftedProduct b w j 2 ∧ p ∣ shiftedProduct b w j 3) := by
  intro h
  have h2 := Int.dvd_mul_of_dvd_right (b := 3) h.2.2.1
  have h1 := Int.dvd_mul_of_dvd_right (b := 3) h.2.1
  have hh := Int.dvd_sub (Int.dvd_add (Int.dvd_sub h.2.2.2 h2) h1) h.1
  rw [thirdDifference] at hh
  exact hp (Int.dvd_neg.mp hh)

theorem threeShifts (p b w j : Int) (hp : ¬ p ∣ (8 : Int)) :
    ¬ (p ∣ F b w j ∧ p ∣ F (b+1) (w-2) j ∧ p ∣ F (b+2) (w-4) j) := by
  intro h
  have h1 := Int.dvd_mul_of_dvd_right (b := 2) h.2.1
  have hh := Int.dvd_add (Int.dvd_sub h.2.2 h1) h.1
  rw [secondDifference] at hh
  exact hp hh

-- Gap-one interpolation: the last fictitious column determinant factors.
theorem gapOneLast (a : Int) :
  F a (-1) a = -4*(a-3) ∧ a+(-1)-3 = a-4 := by
  unfold F
  constructor <;> grind

-- Finite-field arithmetic gates, literal residue conditions.
def bE (p : Nat) [NeZero p] (w : Fin p) : Fin p :=
  (1+2*w-w*w) * Fin.ofNat p ((p+1)/2)
def L {p : Nat} [NeZero p] (w : Fin p) : Fin p := 2*w^3+3*w^2-54*w+73
def H {p : Nat} [NeZero p] (w : Fin p) : Fin p :=
  2*w^8-11*w^7-27*w^6+285*w^5-519*w^4-69*w^3+739*w^2-877*w+1053
def Q {p : Nat} [NeZero p] (w : Fin p) : Fin p := 2*w^2-9*w+13
def P {p : Nat} [NeZero p] (w : Fin p) : Fin p :=
  -w^8+19*w^7-139*w^6+475*w^5-681*w^4+53*w^3+515*w^2-19*w-30

abbrev admissible (p : Nat) [NeZero p] (w b : Fin p) : Prop :=
  3 ≤ w.val ∧ 5 ≤ b.val ∧ 2*b.val+w.val ≤ p-1

theorem E17 : ∀ w : Fin 17, ¬ (admissible 17 w (bE 17 w) ∧ L w = 0 ∧ H w = 0) := by decide
theorem E59 : ∀ w : Fin 59, ¬ (admissible 59 w (bE 59 w) ∧ L w = 0 ∧ H w = 0) := by decide
theorem E277 : ∀ w : Fin 277, ¬ (admissible 277 w (bE 277 w) ∧ L w = 0 ∧ H w = 0) := by decide

theorem I41 : ∀ w : Fin 41, ¬ (admissible 41 w (bE 41 w) ∧ P w = 0 ∧ Q w = 0) := by decide
theorem I47 : ∀ w : Fin 47, ¬ (admissible 47 w (bE 47 w) ∧ P w = 0 ∧ Q w = 0) := by decide

abbrev ezeroBad (p : Nat) [NeZero p] (w : Fin p) : Prop :=
  admissible p w (bE p w) ∧ 3*w=7 ∧ 9*bE p w=1

theorem EZ17 : ∀ w : Fin 17, ¬ ezeroBad 17 w := by decide
theorem EZ19 : ∀ w : Fin 19, ¬ ezeroBad 19 w := by decide
theorem EZ23 : ∀ w : Fin 23, ¬ ezeroBad 23 w := by decide
theorem EZ29 : ∀ w : Fin 29, ¬ ezeroBad 29 w := by decide
theorem EZ31 : ∀ w : Fin 31, ¬ ezeroBad 31 w := by decide
theorem EZ67 : ∀ w : Fin 67, ¬ ezeroBad 67 w := by decide

theorem F5_17 : ∀ w : Fin 17, ¬ (admissible 17 w (5 : Fin 17) ∧ w*w+3*w+14=0 ∧ 3*w-41=0) := by decide

#print axioms exactRankDet
#print axioms shiftedF
#print axioms thirdDifference
#print axioms secondDifference
#print axioms fourthWeightShift
#print axioms weightTwoTail
#print axioms fourShifts
#print axioms threeShifts
#print axioms gapOneLast
#print axioms E17
#print axioms E59
#print axioms E277
#print axioms I41
#print axioms I47
#print axioms EZ17
#print axioms EZ19
#print axioms EZ23
#print axioms EZ29
#print axioms EZ31
#print axioms EZ67
#print axioms F5_17
end ANR106
