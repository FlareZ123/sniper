import Std

set_option warningAsError true
set_option maxHeartbeats 1500000
namespace GapCoefficient102

/-- Evaluate a product of nonnegative affine intercepts at repetition count k. -/
def interceptProduct (k : Nat) : List (Nat × Nat) → Nat
  | [] => 1
  | (e,a)::xs => (e+k*a)*interceptProduct k xs

theorem product_mono (xs : List (Nat × Nat)) {k l : Nat} (h : k ≤ l) :
    interceptProduct k xs ≤ interceptProduct l xs := by
  induction xs with
  | nil => simp [interceptProduct]
  | cons p xs ih =>
    rcases p with ⟨e,a⟩
    simp only [interceptProduct]
    exact Nat.mul_le_mul (Nat.add_le_add_left (Nat.mul_le_mul_right a h) e) ih

/-- A positive product constant from k=1 to k=2 already has its k=0 value. -/
theorem product_flat (xs : List (Nat × Nat))
    (h : interceptProduct 1 xs = interceptProduct 2 xs) :
    interceptProduct 1 xs = interceptProduct 0 xs := by
  induction xs with
  | nil => rfl
  | cons p xs ih =>
    rcases p with ⟨e,a⟩
    simp only [interceptProduct, Nat.one_mul, Nat.zero_mul, Nat.add_zero] at h ⊢
    have hp := product_mono xs (show 1 ≤ 2 by decide)
    have hz := product_mono ((e,a)::xs) (show 0 ≤ 1 by decide)
    simp only [interceptProduct, Nat.zero_mul, Nat.add_zero, Nat.one_mul] at hz
    by_cases h0 : (e+a)*interceptProduct 1 xs = 0
    · omega
    · have hp1 : 0 < interceptProduct 1 xs := by
        by_cases hbad : interceptProduct 1 xs = 0
        · simp [hbad] at h0
        · omega
      have hea : 0 < e+a := by
        by_cases hbad : e+a = 0
        · simp [hbad] at h0
        · omega
      have ha : a = 0 := by
        by_cases hbad : a = 0
        · exact hbad
        · have hs : e+a < e+2*a := by omega
          have hs1 := Nat.mul_lt_mul_of_pos_right hs hp1
          have hs2 := Nat.mul_le_mul_left (e+2*a) hp
          omega
      have htail : interceptProduct 1 xs = interceptProduct 2 xs := by
        by_cases hbad : interceptProduct 1 xs = interceptProduct 2 xs
        · exact hbad
        · have hlt : interceptProduct 1 xs < interceptProduct 2 xs := by omega
          have hlt' := Nat.mul_lt_mul_of_pos_left hlt hea
          simp [ha] at h hlt'
          omega
      rw [ih htail,ha,Nat.add_zero]

/-- A term is a nonnegative coefficient times a product of intercepts. -/
abbrev Term := Nat × List (Nat × Nat)

def evalTerm (k : Nat) (t : Term) : Nat := t.1 * interceptProduct k t.2

def evalTerms (k : Nat) : List Term → Nat
  | [] => 0
  | t::ts => evalTerm k t + evalTerms k ts

theorem term_mono (t : Term) {k l : Nat} (h : k ≤ l) :
    evalTerm k t ≤ evalTerm l t := by
  exact Nat.mul_le_mul_left t.1 (product_mono t.2 h)

theorem term_flat (t : Term) (h : evalTerm 1 t = evalTerm 2 t) :
    evalTerm 1 t = evalTerm 0 t := by
  rcases t with ⟨c,xs⟩
  simp only [evalTerm] at h ⊢
  by_cases hc : c = 0
  · simp [hc]
  · have hmono := product_mono xs (show 1 ≤ 2 by decide)
    have heq : interceptProduct 1 xs = interceptProduct 2 xs := by
      by_cases hh : interceptProduct 1 xs = interceptProduct 2 xs
      · exact hh
      · have hlt : interceptProduct 1 xs < interceptProduct 2 xs := by omega
        have hs := Nat.mul_lt_mul_of_pos_left hlt (show 0 < c by omega)
        omega
    rw [product_flat xs heq]

theorem terms_mono (ts : List Term) {k l : Nat} (h : k ≤ l) :
    evalTerms k ts ≤ evalTerms l ts := by
  induction ts with
  | nil => simp [evalTerms]
  | cons t ts ih =>
    simp only [evalTerms]
    exact Nat.add_le_add (term_mono t h) ih

/-- Core boundedness gate: if a nonnegative sum of affine-intercept products
    is unchanged by duplicating an interior block, it equals its outside-only
    value. No cancellation, asymptotics, or degree bound is needed. -/
theorem terms_flat (ts : List Term)
    (h : evalTerms 1 ts = evalTerms 2 ts) :
    evalTerms 1 ts = evalTerms 0 ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
    simp only [evalTerms] at h ⊢
    have h1 := term_mono t (show 1 ≤ 2 by decide)
    have h2 := terms_mono ts (show 1 ≤ 2 by decide)
    have he1 : evalTerm 1 t = evalTerm 2 t := by omega
    have he2 : evalTerms 1 ts = evalTerms 2 ts := by omega
    rw [term_flat t he1,ih he2]

/-- Coefficient expansion of a product of affine forms. A factor can be used
    as an intercept or supply exactly one squarefree marked role. -/
structure Affine where
  e : Nat
  a : Nat
  slope : Nat → Nat

def scaleTerms (c : Nat) (ts : List Term) : List Term :=
  ts.map (fun t => (c*t.1,t.2))

def addIntercept (p : Nat × Nat) (ts : List Term) : List Term :=
  ts.map (fun t => (t.1,p::t.2))

def expandProduct : List Affine → List Nat → List Term
  | [], roles => if roles.isEmpty then [(1,[])] else []
  | f::fs, roles =>
      addIntercept (f.e,f.a) (expandProduct fs roles) ++
      roles.flatMap (fun j => scaleTerms (f.slope j) (expandProduct fs (roles.erase j)))

def mixedCoefficient (k : Nat) : List Affine → List Nat → Nat
  | [], roles => if roles.isEmpty then 1 else 0
  | f::fs, roles =>
      (f.e+k*f.a)*mixedCoefficient k fs roles +
      (roles.map (fun j => f.slope j * mixedCoefficient k fs (roles.erase j))).sum

theorem eval_append (k : Nat) (xs ys : List Term) :
    evalTerms k (xs++ys) = evalTerms k xs + evalTerms k ys := by
  induction xs with
  | nil => simp [evalTerms]
  | cons t xs ih => simp only [List.cons_append,evalTerms,ih]; omega

theorem eval_scale (k c : Nat) (ts : List Term) :
    evalTerms k (scaleTerms c ts) = c*evalTerms k ts := by
  induction ts with
  | nil => simp [scaleTerms,evalTerms]
  | cons t ts ih =>
    simp only [scaleTerms,List.map_cons,evalTerms,evalTerm] at ih ⊢
    rw [ih]
    grind

theorem eval_add_intercept (k : Nat) (p : Nat × Nat) (ts : List Term) :
    evalTerms k (addIntercept p ts) = (p.1+k*p.2)*evalTerms k ts := by
  induction ts with
  | nil => simp [addIntercept,evalTerms]
  | cons t ts ih =>
    rcases p with ⟨e,a⟩
    simp only [addIntercept,List.map_cons,evalTerms,evalTerm,interceptProduct] at ih ⊢
    rw [ih]
    grind

theorem eval_flatMap (k : Nat) (rs : List Nat) (f : Nat → List Term) :
    evalTerms k (rs.flatMap f) = (rs.map (fun j => evalTerms k (f j))).sum := by
  induction rs with
  | nil => rfl
  | cons j rs ih => simp only [List.flatMap_cons, List.map_cons,List.sum_cons,eval_append,ih]

/-- Literal coefficient expansion, for a list of distinct required roles
    (the equality of these two recursive expressions actually holds for all lists). -/
theorem expand_correct (k : Nat) (fs : List Affine) (roles : List Nat) :
    evalTerms k (expandProduct fs roles) = mixedCoefficient k fs roles := by
  induction fs generalizing roles with
  | nil => simp only [expandProduct,mixedCoefficient]; split <;> simp [evalTerms,evalTerm,interceptProduct]
  | cons f fs ih =>
    simp only [expandProduct,mixedCoefficient,eval_append,eval_add_intercept,eval_flatMap,eval_scale,ih]

theorem mixed_flat (fs : List Affine) (roles : List Nat)
    (h : mixedCoefficient 1 fs roles = mixedCoefficient 2 fs roles) :
    mixedCoefficient 1 fs roles = mixedCoefficient 0 fs roles := by
  rw [← expand_correct 1 fs roles, ← expand_correct 2 fs roles] at h
  rw [← expand_correct 1 fs roles, ← expand_correct 0 fs roles]
  exact terms_flat _ h

/-- A nonnegative polynomial is a sum of products of affine forms. -/
def expandPolynomial (ps : List (Nat × List Affine)) (roles : List Nat) : List Term :=
  ps.flatMap (fun p => scaleTerms p.1 (expandProduct p.2 roles))

def polynomialCoefficient (k : Nat) (ps : List (Nat × List Affine)) (roles : List Nat) : Nat :=
  (ps.map (fun p => p.1 * mixedCoefficient k p.2 roles)).sum

theorem polynomial_expand_correct (k : Nat) (ps : List (Nat × List Affine)) (roles : List Nat) :
    evalTerms k (expandPolynomial ps roles) = polynomialCoefficient k ps roles := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    simp only [expandPolynomial,polynomialCoefficient,List.flatMap_cons,List.map_cons,List.sum_cons,
      eval_append,eval_scale,expand_correct] at ih ⊢
    rw [ih]

theorem polynomial_flat (ps : List (Nat × List Affine)) (roles : List Nat)
    (h : polynomialCoefficient 1 ps roles = polynomialCoefficient 2 ps roles) :
    polynomialCoefficient 1 ps roles = polynomialCoefficient 0 ps roles := by
  rw [← polynomial_expand_correct 1 ps roles, ← polynomial_expand_correct 2 ps roles] at h
  rw [← polynomial_expand_correct 1 ps roles, ← polynomial_expand_correct 0 ps roles]
  exact terms_flat _ h

#print axioms product_mono
#print axioms product_flat
#print axioms terms_mono
#print axioms terms_flat
#print axioms expand_correct
#print axioms mixed_flat
#print axioms polynomial_expand_correct
#print axioms polynomial_flat
end GapCoefficient102
