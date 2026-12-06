import Std

namespace BoundedRankGirth70

-- A primary partition lists the positive exponents of its cyclic factors.
def torsExp (k : Nat) (es : List Nat) : Nat := (es.map (Nat.min k)).sum

def rankAt (k : Nat) (es : List Nat) : Nat := (es.filter (fun e => k ≤ e)).length

theorem min_step (k e : Nat) : Nat.min (k+1) e = Nat.min k e + (if k+1 ≤ e then 1 else 0) := by
  by_cases h : k+1 ≤ e
  · simp [Nat.min_eq_left h, Nat.min_eq_left (show k ≤ e by omega), h]
  · have h' : e ≤ k := by omega
    simp [Nat.min_eq_right h', Nat.min_eq_right (show e ≤ k+1 by omega), h]

theorem exponent_step (k : Nat) (es : List Nat) :
    torsExp (k+1) es = torsExp k es + rankAt (k+1) es := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    unfold torsExp rankAt at *
    simp only [List.map_cons, List.sum_cons, List.filter_cons]
    rw [min_step, ih]
    by_cases h : k+1 ≤ e <;> simp [h] <;> omega

theorem rank_bound (k : Nat) (es : List Nat) : rankAt k es ≤ es.length := by
  exact List.length_filter_le ..

theorem first_gap_bound (k R : Nat) (a b : List Nat)
    (ha : a.length ≤ R) (hb : b.length ≤ R) (he : torsExp k a = torsExp k b) :
    torsExp (k+1) a ≤ torsExp (k+1) b + R ∧
    torsExp (k+1) b ≤ torsExp (k+1) a + R := by
  have ar := rank_bound (k+1) a
  have br := rank_bound (k+1) b
  rw [exponent_step, exponent_step, he]
  omega

theorem pow_gap_factor (q : Int) (a b : Nat) (h : a ≤ b) :
    q^b - q^a = q^a * (q^(b-a)-1) := by
  have h' : b = a+(b-a) := by omega
  have hp : q^b = q^(a+(b-a)) := congrArg (fun n : Nat => q^n) h'
  rw [hp]
  rw [Int.pow_add, Int.mul_sub, Int.mul_one]

-- Horner evaluation from a nonzero leading coefficient. This is the exact
-- positive-integer root-exclusion argument, not a floating point estimate.
def horner (x : Int) (a : Int) : List Int → Int
  | [] => a
  | c::cs => horner x (a*x+c) cs

theorem horner_step (x B a c : Int) (hx : B+1 ≤ x) (hB : 0 ≤ B)
    (ha : a ≠ 0) (hc1 : -B ≤ c) (hc2 : c ≤ B) : a*x+c ≠ 0 := by
  have hx0 : 0 ≤ x := by omega
  rcases Int.lt_or_gt_of_ne ha with hn | hp
  · have ha' : a ≤ -1 := by omega
    have hm := Int.mul_le_mul_of_nonneg_right ha' hx0
    simp at hm
    omega
  · have ha' : 1 ≤ a := by omega
    have hm := Int.mul_le_mul_of_nonneg_right ha' hx0
    simp at hm
    omega

theorem horner_no_root (x B a : Int) (cs : List Int) (hx : B+1 ≤ x)
    (hB : 0 ≤ B) (ha : a ≠ 0) (hc : ∀ c ∈ cs, -B ≤ c ∧ c ≤ B) :
    horner x a cs ≠ 0 := by
  induction cs generalizing a with
  | nil => exact ha
  | cons c cs ih =>
    have hcc := hc c (by simp)
    exact ih (a*x+c) (horner_step x B a c hx hB ha hcc.1 hcc.2)
      (fun z hz => hc z (by simp [hz]))

-- The rational radial specialization at formal h=0 (Q=-1, R=-2).
abbrev Mat2 := Int × Int × Int × Int

def mm (A B : Mat2) : Mat2 :=
  (A.1*B.1+A.2.1*B.2.2.1,
   A.1*B.2.1+A.2.1*B.2.2.2,
   A.2.2.1*B.1+A.2.2.2*B.2.2.1,
   A.2.2.1*B.2.1+A.2.2.2*B.2.2.2)

def sm (a : Int) (M : Mat2) : Mat2 := (a*M.1,a*M.2.1,a*M.2.2.1,a*M.2.2.2)

def c0 : Mat2 := (0,1,-2,4)
def mPlus0 : Mat2 := (-2,3,-4,6)
def mMinus0 : Mat2 := (-1,1,-1,1)

theorem plus_rankone_specialization : mm mPlus0 mPlus0 = sm 4 mPlus0 := by decide

theorem minus_rankone_specialization : mm (mm mMinus0 c0) mMinus0 = mMinus0 := by decide

def commPoly (q t : Int) : Int := q^7-3*q^6+5*q^5-7*q^4+q^3*t+6*q^3-q^2*t^2+
    2*q^2*t-6*q^2-2*q*t^2+5*q*t-t^2

theorem comm_specialization (t : Int) : commPoly (-1) t = -4*(t+7) := by
  simp [commPoly, Int.pow_succ, Int.mul_add, Int.mul_sub, Int.add_mul, Int.sub_mul]
  omega

theorem comm_specialization_nonzero (t : Int) (ht : 0 ≤ t) : commPoly (-1) t ≠ 0 := by
  rw [comm_specialization]
  omega

-- The two specialized quadratic annihilators have discriminants 32 and 8;
-- their mutual difference is 4X+6. This is an exact resultant certificate.
def fPlus (x : Int) := x*x+8*x+8
def fMinus (x : Int) := x*x+4*x+2

theorem quadratic_difference (x : Int) : fPlus x-fMinus x=4*x+6 := by
  simp [fPlus,fMinus]; omega

theorem specialized_linear_tests :
    fPlus (-4) ≠ 0 ∧ fPlus (-2) ≠ 0 ∧ fMinus (-4) ≠ 0 ∧ fMinus (-2) ≠ 0 := by decide

theorem t3_coeff_nonzero (h : Int) : h*h-8*h+35 ≠ 0 := by
  have hs' : 0 ≤ (h-4)*(h-4) := by
    by_cases hh : 0 ≤ h-4
    · exact Int.mul_nonneg hh hh
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  rw [Int.sub_mul, Int.mul_sub, Int.mul_sub] at hs'
  simp [Int.mul_comm] at hs'
  omega

theorem t4_coeff_nonzero (h : Int) (hh : h ≠ 5) : 60*(h-5) ≠ 0 := by omega

theorem t5_coeff_nonzero (h : Int) : 78-12*h ≠ 0 := by omega

theorem t3_parity (h : Int) : (6*h*h-66*h+199)%2=1 := by
  have he : 6*h*h-66*h+199=2*(3*h*h-33*h+99)+1 := by
    simp [Int.mul_add, Int.mul_sub, ← Int.mul_assoc]; omega
  rw [he, Int.add_emod, Int.mul_emod]
  simp

#print axioms exponent_step
#print axioms first_gap_bound
#print axioms pow_gap_factor
#print axioms horner_step
#print axioms horner_no_root
#print axioms plus_rankone_specialization
#print axioms minus_rankone_specialization
#print axioms comm_specialization_nonzero
#print axioms quadratic_difference
#print axioms specialized_linear_tests
#print axioms t3_coeff_nonzero
#print axioms t4_coeff_nonzero
#print axioms t5_coeff_nonzero
#print axioms t3_parity

end BoundedRankGirth70
