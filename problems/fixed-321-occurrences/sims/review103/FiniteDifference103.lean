import Std
namespace Fixed321Arithmetic103
set_option maxRecDepth 8192
set_option maxHeartbeats 0

def fact : Nat → Int
  | 0 => 1
  | n+1 => (Int.ofNat (n+1)) * fact n

def weights : List (Fin 18 × Int) :=
  (List.finRange 18).zip [-1, 17, -136, 680, -2380, 6188, -12376, 19448, -24310, 24310, -19448, 12376, -6188, 2380, -680, 136, -17, 1]

def ws (w : List (Fin 18 × Int)) (f : Fin 18 → Int) : Int :=
  match w with
  | [] => 0
  | (i,c)::rest => c*f i + ws rest f

theorem ws_add (w : List (Fin 18 × Int)) (f g : Fin 18 → Int) :
    ws w (fun i => f i + g i) = ws w f + ws w g := by
  induction w with
  | nil => simp [ws]
  | cons p rest ih =>
    rcases p with ⟨i,c⟩
    simp only [ws, Int.mul_add, ih]
    omega

theorem ws_scale (w : List (Fin 18 × Int)) (c : Int) (f : Fin 18 → Int) :
    ws w (fun i => c*f i) = c*ws w f := by
  induction w with
  | nil => simp [ws]
  | cons p rest ih =>
    rcases p with ⟨i,d⟩
    simp only [ws, ih, Int.mul_add, Int.mul_left_comm]

def monomial (e : Nat) (i : Fin 18) : Int :=
  (Int.ofNat (i.val+8))^e

theorem annihilate_monomials : ∀ e : Fin 17, ws weights (monomial e.val) = 0 := by
  decide

def polynomial (coeff : List Int) (e : Nat) (i : Fin 18) : Int :=
  match coeff with
  | [] => 0
  | c::rest => c*monomial e i + polynomial rest (e+1) i

theorem ws_zero (w : List (Fin 18 × Int)) : ws w (fun _ => 0) = 0 := by
  induction w with
  | nil => rfl
  | cons p rest ih =>
    rcases p with ⟨i,c⟩
    simp [ws, ih]

theorem annihilate_polynomial (coeff : List Int) (e : Nat)
    (h : e+coeff.length ≤ 17) : ws weights (polynomial coeff e) = 0 := by
  induction coeff generalizing e with
  | nil => exact ws_zero weights
  | cons c rest ih =>
    simp only [List.length_cons] at h
    change ws weights (fun i => c*monomial e i + polynomial rest (e+1) i) = 0
    rw [ws_add, ws_scale, ih (e+1) (by omega)]
    have hm := annihilate_monomials ⟨e, by omega⟩
    simp only [hm, Int.mul_zero, Int.add_zero]

def counts8 : List Int := [2389, 18096, 120197, 730182, 4158993, 22555348, 117666162, 594734142, 2928042741, 14099059425, 66613246311, 309610759498, 1418664576445, 6419748595126, 28732550148622, 127348286412346, 559551599501744, 2439581886004399]
def norm8 : List Int := [919054583172562636800000, 2011122762496432865280000, 5464739330022841989120000, 15321978316909504880640000, 42181173470430978407424000, 112137232271333991321600000, 286339482885050597882880000, 701711448130900129628160000, 1652258337740127483125760000, 3745404699552312224440320000, 8192481283645757626429440000, 17331926433245655232167936000, 35545269789058094264263680000, 70819719634268961492584448000, 137351198440087781158827417600, 259786940322230166997831680000, 480002602462641923264151552000, 867728606662493738052194304000]
def observed (i : Fin 18) : Int := norm8.getD i.val 0

theorem normalization_checked : ∀ i : Fin 18,
    observed i * fact (2*(i.val+8)-8) =
      counts8.getD i.val 0 * fact (i.val+25) * fact i.val := by decide

theorem denominator_nonzero : ∀ i : Fin 18, fact (2*(i.val+8)-8) ≠ 0 := by decide

theorem finite_difference : ws weights observed = -12371677337878290432000 := by decide

/-- No integer polynomial of degree at most 16 can satisfy the exact
factorial normalization on these 18 supplied counts. Counts are separate
enumeration evidence, not assumed kernel-enumerated by this theorem. -/
theorem no_degree16 (coeff : List Int) (hlen : coeff.length ≤ 17)
    (h : ∀ i : Fin 18, polynomial coeff 0 i * fact (2*(i.val+8)-8) =
      counts8.getD i.val 0 * fact (i.val+25) * fact i.val) : False := by
  have he : polynomial coeff 0 = observed := by
    funext i
    exact Int.eq_of_mul_eq_mul_right (denominator_nonzero i) ((h i).trans (normalization_checked i).symm)
  have hz := annihilate_polynomial coeff 0 (by simpa using hlen)
  rw [he, finite_difference] at hz
  contradiction

#print axioms annihilate_monomials
#print axioms annihilate_polynomial
#print axioms normalization_checked
#print axioms finite_difference
#print axioms no_degree16
end Fixed321Arithmetic103
