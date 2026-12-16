import Std
import Init.Grind.Ring.Field

/-! Independent semantic algebra for rational side-line contacts.
    `chi k` is evaluation of the k-th character at a primitive n-th root.
    No Mathlib or external computation; actual geometry and cyclotomic
    automorphism existence remain in the written argument. -/
namespace SupportingLines38
open Lean.Grind

variable {F : Type} [Field F]

def sumN (n : Nat) (f : Nat -> F) : F :=
  match n with
  | 0 => 0
  | k+1 => sumN k f + f k

theorem sumN_congr (n : Nat) (f g : Nat -> F)
    (h : ∀ j, j < n → f j = g j) : sumN n f = sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumN]
    rw [ih (fun j hj => h j (by omega)), h n (by omega)]

theorem sumN_zero (n : Nat) : sumN n (fun _ => (0:F)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN, ih]; grind

theorem sumN_add (n : Nat) (f g : Nat -> F) :
    sumN n (fun j => f j + g j) = sumN n f + sumN n g := by
  induction n with
  | zero => simp only [sumN]; grind
  | succ n ih => simp only [sumN, ih]; grind

theorem sumN_scale (n : Nat) (c : F) (f : Nat -> F) :
    sumN n (fun j => c * f j) = c * sumN n f := by
  induction n with
  | zero => simp only [sumN]; grind
  | succ n ih => simp only [sumN, ih]; grind

theorem geometric (a : F) (n : Nat) :
    (a-1) * sumN n (fun j => a^j) = a^n-1 := by
  induction n with
  | zero => simp only [sumN, Semiring.pow_zero]; grind
  | succ n ih => simp only [sumN, Semiring.pow_succ]; grind

-- A multiplicative character of the additive integers, as opposed to a
-- Boolean array of exponents. The primitivity assumption below is exact.
theorem character_pow (chi : Int -> F) (h0 : chi 0 = 1)
    (ha : ∀ a b, chi (a+b) = chi a * chi b) (e : Int) (j : Nat) :
    chi (e*(j:Int)) = (chi e)^j := by
  induction j with
  | zero => simp [h0, Semiring.pow_zero]
  | succ j ih =>
    have he : e*((j+1:Nat):Int) = e*(j:Int)+e := by grind
    rw [he, ha, ih, Semiring.pow_succ]

-- Exact coefficient extraction from evaluation at every n-th root.
theorem character_orthogonality (n : Nat) (chi : Int -> F)
    (h0 : chi 0 = 1) (ha : ∀ a b, chi (a+b) = chi a * chi b)
    (hp : ∀ e : Int, chi e = 1 ↔ e % (n:Int) = 0)
    (e : Int) :
    sumN n (fun j => chi (e*(j:Int))) =
      if e % (n:Int) = 0 then sumN n (fun _ => (1:F)) else 0 := by
  by_cases h : e % (n:Int) = 0
  · rw [ite_eq_left h]
    apply sumN_congr
    intro j hj
    rw [character_pow chi h0 ha, (hp e).mpr h]
    clear hj
    induction j with
    | zero => exact Semiring.pow_zero 1
    | succ j ih => rw [Semiring.pow_succ, ih, Semiring.mul_one]
  · rw [ite_eq_right h]
    have hne : chi e ≠ 1 := fun hh => h ((hp e).mp hh)
    have hpw : (chi e)^n = 1 := by
      rw [← character_pow chi h0 ha]
      apply (hp _).mpr
      simp
    have ge := geometric (chi e) n
    rw [hpw] at ge
    have hs : (chi e - 1) * sumN n (fun j => (chi e)^j) = 0 := by grind
    rcases Field.of_mul_eq_zero hs with hz | hz
    · exfalso; apply hne; grind
    · have hEq : sumN n (fun j => chi (e*(j:Int))) = sumN n (fun j => (chi e)^j) :=
        sumN_congr _ _ _ (fun j _ => character_pow chi h0 ha e j)
      rw [hEq, hz]

abbrev Term (F : Type) := Int × F

def eval (chi : Int -> F) (j : Nat) : List (Term F) -> F
  | [] => 0
  | (e,c)::ts => c * chi (e*(j:Int)) + eval chi j ts

def coeff (n : Nat) (e0 : Int) : List (Term F) -> F
  | [] => 0
  | (e,c)::ts => (if (e-e0) % (n:Int) = 0 then c else 0) + coeff n e0 ts

theorem extract (n : Nat) (chi : Int -> F)
    (h0 : chi 0 = 1) (ha : ∀ a b, chi (a+b) = chi a * chi b)
    (hp : ∀ e : Int, chi e = 1 ↔ e % (n:Int) = 0)
    (e0 : Int) (ts : List (Term F)) :
    sumN n (fun j => chi (-e0*(j:Int)) * eval chi j ts) =
      coeff n e0 ts * sumN n (fun _ => (1:F)) := by
  induction ts with
  | nil =>
    simp only [eval, coeff, Semiring.mul_zero, Semiring.zero_mul]
    exact sumN_zero n
  | cons t ts ih =>
    rcases t with ⟨e,c⟩
    simp only [eval, coeff]
    have heval : ∀ j : Nat, chi (-e0*(j:Int)) * (c * chi (e*(j:Int)) + eval chi j ts) =
        c * chi ((e-e0)*(j:Int)) + chi (-e0*(j:Int)) * eval chi j ts := by
      intro j
      have he : (e-e0)*(j:Int) = (-e0*(j:Int)) + e*(j:Int) := by grind
      rw [he, ha]
      grind
    rw [sumN_congr n _ _ (fun j _ => heval j), sumN_add, sumN_scale, ih,
      character_orthogonality n chi h0 ha hp]
    split <;> grind

theorem vanishing_implies_coefficient_zero (n : Nat) (chi : Int -> F)
    (h0 : chi 0 = 1) (ha : ∀ a b, chi (a+b) = chi a * chi b)
    (hp : ∀ e : Int, chi e = 1 ↔ e % (n:Int) = 0)
    (hN : sumN n (fun _ => (1:F)) ≠ 0)
    (e0 : Int) (ts : List (Term F))
    (hz : ∀ j, j < n → eval chi j ts = 0) : coeff n e0 ts = 0 := by
  have h := extract n chi h0 ha hp e0 ts
  have hsum : sumN n (fun j => chi (-e0*(j:Int)) * eval chi j ts) = 0 := by
    rw [sumN_congr n _ (fun _ => (0:F)) (fun j hj => by rw [hz j hj, Semiring.mul_zero]), sumN_zero]
  rw [hsum] at h
  rcases Field.of_mul_eq_zero h.symm with h | h
  · exact h
  · exact False.elim (hN h)

-- The three-by-three determinant of rows with a third column in the
-- span of the first two vanishes. This identity is universal in F.
def det3 (a b c d e f g h i : F) : F :=
  a*e*i + b*f*g + c*d*h - c*e*g - b*d*i - a*f*h

theorem det3_column_span (a b d e g h z Z : F) :
    det3 a b (a*z+b*Z) d e (d*z+e*Z) g h (g*z+h*Z) = 0 := by
  unfold det3; grind

-- The Laurent terms of a determinant with three rows indexed p,q,r.
-- Each row's last entry is 2 + u_h chi(-h*j) + U_h chi(h*j).
def determinantTerms (p q r : Int)
    (bp Bp bq Bq br Br up Up uq Uq ur Ur : F) : List (Term F) :=
  [(q-p, 2*bp*Bq), (r-q, 2*bq*Br), (p-r, 2*br*Bp),
   (p-q, -(2*bq*Bp)), (q-r, -(2*br*Bq)), (r-p, -(2*bp*Br)),
   (q-p-r, bp*Bq*ur), (q-p+r, bp*Bq*Ur),
   (p-r-q, br*Bp*uq), (p-r+q, br*Bp*Uq),
   (r-q-p, bq*Br*up), (r-q+p, bq*Br*Up),
   (q-r-p, -(br*Bq*up)), (q-r+p, -(br*Bq*Up)),
   (p-q-r, -(bq*Bp*ur)), (p-q+r, -(bq*Bp*Ur)),
   (r-p-q, -(bp*Br*uq)), (r-p+q, -(bp*Br*Uq))]

theorem determinant_expansion (chi : Int -> F)
    (ha : ∀ a b, chi (a+b) = chi a * chi b)
    (j : Nat) (p q r : Int)
    (bp Bp bq Bq br Br up Up uq Uq ur Ur : F) :
    eval chi j (determinantTerms p q r bp Bp bq Bq br Br up Up uq Uq ur Ur) =
      det3 (bp*chi (-p*(j:Int))) (Bp*chi (p*(j:Int)))
        (2+up*chi (-p*(j:Int))+Up*chi (p*(j:Int)))
        (bq*chi (-q*(j:Int))) (Bq*chi (q*(j:Int)))
        (2+uq*chi (-q*(j:Int))+Uq*chi (q*(j:Int)))
        (br*chi (-r*(j:Int))) (Br*chi (r*(j:Int)))
        (2+ur*chi (-r*(j:Int))+Ur*chi (r*(j:Int))) := by
  simp only [determinantTerms, eval, det3]
  -- Replace every exponent by the sum of its row exponents.
  have two (a b : Int) : chi ((b-a)*(j:Int)) = chi (-a*(j:Int))*chi (b*(j:Int)) := by
    rw [show (b-a)*(j:Int) = -a*(j:Int)+b*(j:Int) by grind, ha]
  have threeSub (a b c : Int) : chi ((b-a-c)*(j:Int)) = chi (-a*(j:Int))*chi (b*(j:Int))*chi (-c*(j:Int)) := by
    rw [show (b-a-c)*(j:Int) = (-a*(j:Int)+b*(j:Int))+-c*(j:Int) by grind, ha, ha]
  have threeAdd (a b c : Int) : chi ((b-a+c)*(j:Int)) = chi (-a*(j:Int))*chi (b*(j:Int))*chi (c*(j:Int)) := by
    rw [show (b-a+c)*(j:Int) = (-a*(j:Int)+b*(j:Int))+c*(j:Int) by grind, ha, ha]
  simp only [threeSub, threeAdd, two]
  grind

-- A nonzero integer of magnitude smaller than n is not zero modulo n.
theorem mod_ne_zero_small (d : Int) (n : Nat)
    (hlo : -(n:Int) < d) (hhi : d < (n:Int)) (hd : d ≠ 0) :
    d % (n:Int) ≠ 0 := by
  by_cases h : 0 ≤ d
  · rw [Int.emod_eq_of_lt h hhi]
    exact hd
  · rw [Int.emod_eq_add_self_emod, Int.emod_eq_of_lt (by omega) (by omega)]
    omega

-- The actual coefficient of the entire 18-term determinant.
theorem odd_coefficient (n : Nat) (hn : 9 ≤ n)
    (bp Bp bq Bq br Br up Up uq Uq ur Ur : F) :
    coeff n 2 (determinantTerms 1 2 4 bp Bp bq Bq br Br up Up uq Uq ur Ur) = 2*bq*Br := by
  simp only [determinantTerms, coeff]
  have h1 := mod_ne_zero_small 1 n (by omega) (by omega) (by decide)
  have h3 := mod_ne_zero_small 3 n (by omega) (by omega) (by decide)
  have hn1 := mod_ne_zero_small (-1) n (by omega) (by omega) (by decide)
  have hn3 := mod_ne_zero_small (-3) n (by omega) (by omega) (by decide)
  have hn4 := mod_ne_zero_small (-4) n (by omega) (by omega) (by decide)
  have hn5 := mod_ne_zero_small (-5) n (by omega) (by omega) (by decide)
  have hn7 := mod_ne_zero_small (-7) n (by omega) (by omega) (by decide)
  simp (config := {decide := true}) [h1,h3,hn1,hn3,hn4,hn5,hn7,Semiring.add_zero]
  grind

theorem seven_coefficient (bp Bp bq Bq br Br up Up uq Uq ur Ur : F) :
    coeff 7 1 (determinantTerms 1 2 6 bp Bp bq Bq br Br up Up uq Uq ur Ur) = 2*bp*Bq := by
  simp (config := {decide := true}) [determinantTerms, coeff, Semiring.add_zero] <;> grind

theorem ten_coefficient (bp Bp bq Bq br Br up Up uq Uq ur Ur : F) :
    coeff 10 2 (determinantTerms 1 3 7 bp Bp bq Bq br Br up Up uq Uq ur Ur) = 2*bp*Bq := by
  simp (config := {decide := true}) [determinantTerms, coeff, Semiring.add_zero] <;> grind

theorem twentyfour_coefficient (bp Bp bq Bq br Br up Up uq Uq ur Ur : F) :
    coeff 24 4 (determinantTerms 1 5 13 bp Bp bq Bq br Br up Up uq Uq ur Ur) = 2*bp*Bq := by
  simp (config := {decide := true}) [determinantTerms, coeff, Semiring.add_zero] <;> grind

theorem sixteen_coefficient (bp Bp bq Bq br Br : F) :
    coeff 16 8 (determinantTerms 1 5 9 bp Bp bq Bq br Br 0 0 0 0 0 0) = 2*br*Bp-2*bp*Br := by
  simp (config := {decide := true}) [determinantTerms, coeff, Semiring.add_zero] <;> grind

theorem five_centered_coefficient (bp Bp bq Bq br Br : F) :
    coeff 5 2 (determinantTerms 1 2 3 bp Bp bq Bq br Br 0 0 0 0 0 0) = -(2*bp*Br) := by
  simp (config := {decide := true}) [determinantTerms, coeff, Semiring.add_zero] <;> grind

-- Semantic input: at each root a common pair of contact coordinates
-- solves all three conjugate line equations.  We do not assume Z=bar(z),
-- making the obstruction even stronger than the geometric application.
def ThreeRows (n : Nat) (chi : Int -> F) (p q r : Int)
    (bp Bp bq Bq br Br up Up uq Uq ur Ur : F) : Prop :=
  ∀ j : Nat, j < n → ∃ z Z : F,
    bp*chi (-p*(j:Int))*z + Bp*chi (p*(j:Int))*Z = 2+up*chi (-p*(j:Int))+Up*chi (p*(j:Int)) ∧
    bq*chi (-q*(j:Int))*z + Bq*chi (q*(j:Int))*Z = 2+uq*chi (-q*(j:Int))+Uq*chi (q*(j:Int)) ∧
    br*chi (-r*(j:Int))*z + Br*chi (r*(j:Int))*Z = 2+ur*chi (-r*(j:Int))+Ur*chi (r*(j:Int))

theorem rows_coefficient_zero (n : Nat) (chi : Int -> F)
    (h0 : chi 0 = 1) (ha : ∀ a b, chi (a+b) = chi a * chi b)
    (hp : ∀ e : Int, chi e = 1 ↔ e % (n:Int) = 0)
    (hN : sumN n (fun _ => (1:F)) ≠ 0)
    (p q r e0 : Int) (bp Bp bq Bq br Br up Up uq Uq ur Ur : F)
    (hr : ThreeRows n chi p q r bp Bp bq Bq br Br up Up uq Uq ur Ur) :
    coeff n e0 (determinantTerms p q r bp Bp bq Bq br Br up Up uq Uq ur Ur) = 0 := by
  apply vanishing_implies_coefficient_zero n chi h0 ha hp hN
  intro j hj
  obtain ⟨z,Z,hp',hq',hr'⟩ := hr j hj
  rw [determinant_expansion chi ha, ← hp', ← hq', ← hr']
  apply det3_column_span

theorem two_mul_ne_zero (a b : F) (h2 : (2:F) ≠ 0) (ha : a ≠ 0) (hb : b ≠ 0) :
    2*a*b ≠ 0 := by
  intro h
  rcases Field.of_mul_eq_zero h with h | h
  · rcases Field.of_mul_eq_zero h with h | h
    · exact h2 h
    · exact ha h
  · exact hb h

theorem odd_obstruction (n : Nat) (hn : 9 ≤ n) (chi : Int -> F)
    (h0 : chi 0 = 1) (ha : ∀ a b, chi (a+b) = chi a * chi b)
    (hp : ∀ e : Int, chi e = 1 ↔ e % (n:Int) = 0)
    (hN : sumN n (fun _ => (1:F)) ≠ 0) (h2 : (2:F) ≠ 0)
    (bp Bp bq Bq br Br up Up uq Uq ur Ur : F) (hbq : bq ≠ 0) (hBr : Br ≠ 0) :
    ¬ ThreeRows n chi 1 2 4 bp Bp bq Bq br Br up Up uq Uq ur Ur := by
  intro hr
  have h := rows_coefficient_zero n chi h0 ha hp hN 1 2 4 2 bp Bp bq Bq br Br up Up uq Uq ur Ur hr
  rw [odd_coefficient n hn] at h
  exact two_mul_ne_zero bq Br h2 hbq hBr h

theorem seven_obstruction (chi : Int -> F)
    (h0 : chi 0 = 1) (ha : ∀ a b, chi (a+b) = chi a * chi b)
    (hp : ∀ e : Int, chi e = 1 ↔ e % 7 = 0)
    (hN : sumN 7 (fun _ => (1:F)) ≠ 0) (h2 : (2:F) ≠ 0)
    (bp Bp bq Bq br Br up Up uq Uq ur Ur : F) (hbp : bp ≠ 0) (hBq : Bq ≠ 0) :
    ¬ ThreeRows 7 chi 1 2 6 bp Bp bq Bq br Br up Up uq Uq ur Ur := by
  intro hr
  have h := rows_coefficient_zero 7 chi h0 ha hp hN 1 2 6 1 bp Bp bq Bq br Br up Up uq Uq ur Ur hr
  rw [seven_coefficient] at h
  exact two_mul_ne_zero bp Bq h2 hbp hBq h

theorem ten_obstruction (chi : Int -> F)
    (h0 : chi 0 = 1) (ha : ∀ a b, chi (a+b) = chi a * chi b)
    (hp : ∀ e : Int, chi e = 1 ↔ e % 10 = 0)
    (hN : sumN 10 (fun _ => (1:F)) ≠ 0) (h2 : (2:F) ≠ 0)
    (bp Bp bq Bq br Br up Up uq Uq ur Ur : F) (hbp : bp ≠ 0) (hBq : Bq ≠ 0) :
    ¬ ThreeRows 10 chi 1 3 7 bp Bp bq Bq br Br up Up uq Uq ur Ur := by
  intro hr
  have h := rows_coefficient_zero 10 chi h0 ha hp hN 1 3 7 2 bp Bp bq Bq br Br up Up uq Uq ur Ur hr
  rw [ten_coefficient] at h
  exact two_mul_ne_zero bp Bq h2 hbp hBq h

theorem twentyfour_obstruction (chi : Int -> F)
    (h0 : chi 0 = 1) (ha : ∀ a b, chi (a+b) = chi a * chi b)
    (hp : ∀ e : Int, chi e = 1 ↔ e % 24 = 0)
    (hN : sumN 24 (fun _ => (1:F)) ≠ 0) (h2 : (2:F) ≠ 0)
    (bp Bp bq Bq br Br up Up uq Uq ur Ur : F) (hbp : bp ≠ 0) (hBq : Bq ≠ 0) :
    ¬ ThreeRows 24 chi 1 5 13 bp Bp bq Bq br Br up Up uq Uq ur Ur := by
  intro hr
  have h := rows_coefficient_zero 24 chi h0 ha hp hN 1 5 13 4 bp Bp bq Bq br Br up Up uq Uq ur Ur hr
  rw [twentyfour_coefficient] at h
  exact two_mul_ne_zero bp Bq h2 hbp hBq h

theorem five_centered_obstruction (chi : Int -> F)
    (h0 : chi 0 = 1) (ha : ∀ a b, chi (a+b) = chi a * chi b)
    (hp : ∀ e : Int, chi e = 1 ↔ e % 5 = 0)
    (hN : sumN 5 (fun _ => (1:F)) ≠ 0) (h2 : (2:F) ≠ 0)
    (bp Bp bq Bq br Br : F) (hbp : bp ≠ 0) (hBr : Br ≠ 0) :
    ¬ ThreeRows 5 chi 1 2 3 bp Bp bq Bq br Br 0 0 0 0 0 0 := by
  intro hr
  have h := rows_coefficient_zero 5 chi h0 ha hp hN 1 2 3 2 bp Bp bq Bq br Br 0 0 0 0 0 0 hr
  rw [five_centered_coefficient] at h
  exact two_mul_ne_zero bp Br h2 hbp hBr (by grind)

theorem sixteen_centered_obstruction (chi : Int -> F)
    (h0 : chi 0 = 1) (ha : ∀ a b, chi (a+b) = chi a * chi b)
    (hp : ∀ e : Int, chi e = 1 ↔ e % 16 = 0)
    (hN : sumN 16 (fun _ => (1:F)) ≠ 0) (h2 : (2:F) ≠ 0)
    (bp Bp bq Bq br Br : F) (hbp : bp ≠ 0) :
    ¬ ThreeRows 16 chi 1 5 9 bp Bp bq Bq br Br 0 0 0 0 0 0 := by
  intro hr
  have h := rows_coefficient_zero 16 chi h0 ha hp hN 1 5 9 8 bp Bp bq Bq br Br 0 0 0 0 0 0 hr
  rw [sixteen_coefficient] at h
  have hprod : br*Bp = bp*Br := by
    have hz : (2:F)*(br*Bp-bp*Br)=0 := by grind
    rcases Field.of_mul_eq_zero hz with hz | hz
    · exact False.elim (h2 hz)
    · grind
  obtain ⟨z0,Z0,hp0,hq0,hr0⟩ := hr 0 (by decide)
  simp (config := {decide := true}) [h0, Semiring.mul_zero, Semiring.add_zero, Semiring.mul_one] at hp0 hr0
  have hsame : br = bp := by
    have hh : (2:F)*(br-bp)=0 := by grind
    rcases Field.of_mul_eq_zero hh with hh | hh
    · exact False.elim (h2 hh)
    · grind
  have hBsame : Br = Bp := by
    rw [hsame] at hprod
    have hh : bp*(Bp-Br)=0 := by grind
    rcases Field.of_mul_eq_zero hh with hh | hh
    · exact False.elim (hbp hh)
    · grind
  have h8 : chi 8 = -(1:F) := by
    have hh : chi 8 * chi 8 = 1 := by
      rw [← ha]; exact (hp 16).mpr (by decide)
    have hz : (chi 8 - 1)*(chi 8 + 1) = 0 := by grind
    rcases Field.of_mul_eq_zero hz with hz | hz
    · have hbad : chi 8 = 1 := by grind
      exact False.elim ((by decide : (8:Int)%16 ≠ 0) ((hp 8).mp hbad))
    · grind
  have hneg8 : chi (-8) = -(1:F) := by
    have hh : chi (-8) * chi 8 = 1 := by rw [← ha]; exact h0
    rw [h8] at hh
    grind
  have h9 : chi 9 = -chi 1 := by
    have hh := ha 1 8
    rw [h8] at hh
    change chi 9 = chi 1 * -(1:F) at hh
    grind
  have hneg9 : chi (-9) = -chi (-1) := by
    have hh := ha (-1) (-8)
    rw [hneg8] at hh
    change chi (-9) = chi (-1) * -(1:F) at hh
    grind
  obtain ⟨z1,Z1,hp1,hq1,hr1⟩ := hr 1 (by decide)
  simp (config := {decide := true}) [Semiring.zero_mul, Semiring.add_zero] at hp1 hr1
  rw [hsame,hBsame,h9,hneg9] at hr1
  have hh : (2:F)*2=0 := by grind
  exact two_mul_ne_zero 2 1 h2 h2 (by grind) (by grind)

theorem seven_centered_coefficient (bp Bp bq Bq br Br : F) :
    coeff 7 1 (determinantTerms 1 2 4 bp Bp bq Bq br Br 0 0 0 0 0 0) = 2*bp*Bq := by
  simp (config := {decide := true}) [determinantTerms, coeff, Semiring.add_zero] <;> grind

theorem seven_centered_obstruction (chi : Int -> F)
    (h0 : chi 0 = 1) (ha : ∀ a b, chi (a+b) = chi a * chi b)
    (hp : ∀ e : Int, chi e = 1 ↔ e % 7 = 0)
    (hN : sumN 7 (fun _ => (1:F)) ≠ 0) (h2 : (2:F) ≠ 0)
    (bp Bp bq Bq br Br : F) (hbp : bp ≠ 0) (hBq : Bq ≠ 0) :
    ¬ ThreeRows 7 chi 1 2 4 bp Bp bq Bq br Br 0 0 0 0 0 0 := by
  intro hr
  have h := rows_coefficient_zero 7 chi h0 ha hp hN 1 2 4 1 bp Bp bq Bq br Br 0 0 0 0 0 0 hr
  rw [seven_centered_coefficient] at h
  exact two_mul_ne_zero bp Bq h2 hbp hBq h

-- A new positive certificate: all five supporting lines have *distinct*
-- collinear rational contacts 0,1,7,3,5.  No choice of imaginary quadratic
-- field is needed.  The four quantities are 19 times b, bar b, u, bar u.
def b5 (t : F) : F := -17-16*t-4*t^2-8*t^3
def B5 (t : F) : F := -1+16*t+8*t^2+12*t^3
def u5 (t : F) : F := -45-52*t-10*t^2-42*t^3
def U5 (t : F) : F := 7+52*t+10*t^2+42*t^3

theorem pentagon_distinct_contacts (t : F)
    (_h5 : t^5 = 1) (hphi : 1+t+t^2+t^3+t^4 = 0) :
    -u5 t-U5 t = 38 ∧
    (b5 t-u5 t)*t^4+(B5 t-U5 t)*t = 38 ∧
    (7*b5 t-u5 t)*t^3+(7*B5 t-U5 t)*t^2 = 38 ∧
    (3*b5 t-u5 t)*t^2+(3*B5 t-U5 t)*t^3 = 38 ∧
    (5*b5 t-u5 t)*t+(5*B5 t-U5 t)*t^4 = 38 := by
  unfold b5 B5 u5 U5
  grind

theorem pentagon_conjugate_coefficients (t : F)
    (_h5 : t^5 = 1) (hphi : 1+t+t^2+t^3+t^4 = 0) :
    b5 (t^4) = B5 t ∧ u5 (t^4) = U5 t := by
  unfold b5 B5 u5 U5
  grind

#print axioms character_orthogonality
#print axioms vanishing_implies_coefficient_zero
#print axioms determinant_expansion
#print axioms odd_coefficient
#print axioms seven_coefficient
#print axioms ten_coefficient
#print axioms twentyfour_coefficient
#print axioms sixteen_coefficient
#print axioms five_centered_coefficient
#print axioms rows_coefficient_zero
#print axioms odd_obstruction
#print axioms seven_obstruction
#print axioms ten_obstruction
#print axioms twentyfour_obstruction
#print axioms five_centered_obstruction
#print axioms sixteen_centered_obstruction
#print axioms seven_centered_obstruction
#print axioms pentagon_distinct_contacts
#print axioms pentagon_conjugate_coefficients
end SupportingLines38
