import Std

/-! Finite first-A transition classification for the two-Z coatom census.
The determinant congruence input is supplied by integral partial Fourier
inversion; the theorem below checks its algebraic use, not that analytic input. -/
namespace DeterminantCoatom50

theorem bbToAC (m d g : Int) (tr : m ∣ d+g) (dt : m ∣ d*g) : m ∣ g*g := by
  have h : m ∣ (d+g)*g := Int.dvd_mul_of_dvd_left tr
  rw [Int.add_mul] at h
  have hh := Int.dvd_sub h dt
  have e : d*g+g*g-d*g=g*g := by omega
  rwa [e] at hh

theorem bcToAA (m d g : Int) (tr : m ∣ 2*d-g) (dt : m ∣ d*d) : m ∣ g*g := by
  have h : m ∣ (2*d-g)*(2*d+g) := Int.dvd_mul_of_dvd_left tr
  have e : (2*d-g)*(2*d+g) = 4*(d*d)-g*g := by grind
  rw [e] at h
  have h4 : m ∣ 4*(d*d) := Int.dvd_mul_of_dvd_right dt
  have hh := Int.dvd_sub h4 h
  have e2 : 4*(d*d)-(4*(d*d)-g*g)=g*g := by omega
  rwa [e2] at hh

inductive Pair where
  | BB | BC | CC | AB | AC | AA
  deriving DecidableEq, Repr

def trace (d g : Int) : Pair → Int
  | .BB => 0 | .BC => g | .CC => 2*g
  | .AB => d | .AC => d+g | .AA => 2*d

def det (d g : Int) : Pair → Int
  | .CC => g*g | .AC => d*g | .AA => d*d | _ => 0

def hasA : Pair → Bool
  | .AB | .AC | .AA => true | _ => false

theorem firstAJump (m d g : Int) (old new : Pair)
    (before : hasA old = false) (after : hasA new = true)
    (tr : m ∣ trace d g new - trace d g old)
    (dt : m ∣ det d g new - det d g old)
    (square : ¬ m ∣ g*g) :
    let j := trace d g new - trace d g old
    j=d ∨ j=2*d ∨ j=d-g ∨ j=2*(d-g) := by
  cases old <;> cases new <;> simp [hasA, trace, det] at before after tr dt ⊢
  all_goals try omega
  · exact False.elim (square (bbToAC m d g tr dt))
  · exact False.elim (square (bcToAA m d g tr dt))
  · have h : m ∣ g*g := by
      have hh := Int.dvd_neg.mpr dt
      simpa using hh
    exact False.elim (square h)

#print axioms bbToAC
#print axioms bcToAA
#print axioms firstAJump
end DeterminantCoatom50
