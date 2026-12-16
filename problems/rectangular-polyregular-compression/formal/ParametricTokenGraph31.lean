import Std

/-! Supporting algebra for parameterized token graph moment reduction.
The paper proves finite template construction, local groupoid commutation,
regular payload regrouping, and the unsigned decision via stable moments.
These are algebraic lemmas, not a fully formalized membership theorem. -/
namespace ParametricTokenGraph31

variable {A M P : Type}
variable (add : A → A → A) (zero : A)
variable (mul : M → M → M) (one : M)
variable (exp : A → M) (log : P → A) (value : P → M)
variable (exp_zero : exp zero = one)
variable (exp_add : ∀ a b, exp (add a b) = mul (exp a) (exp b))
variable (exp_log : ∀ p, exp (log p) = value p)

def sumLog : List P → A
  | [] => zero
  | p :: ps => add (log p) (sumLog ps)

def prodValue : List P → M
  | [] => one
  | p :: ps => mul (value p) (prodValue ps)

include exp_zero exp_add exp_log in
theorem aggregate_log_moments (ps : List P) :
    exp (sumLog add zero log ps) = prodValue mul one value ps := by
  induction ps with
  | nil => exact exp_zero
  | cons p ps ih =>
    simp only [sumLog, prodValue, exp_add, exp_log, ih]

variable (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
variable (leftId : ∀ a, mul one a = a)
variable (comm : ∀ p q, mul (value p) (value q) = mul (value q) (value p))

include assoc leftId in
theorem population_append (ps qs : List P) :
    prodValue mul one value (ps ++ qs) =
      mul (prodValue mul one value ps) (prodValue mul one value qs) := by
  induction ps with
  | nil => simp [prodValue, leftId]
  | cons p ps ih => simp only [List.cons_append, prodValue, ih, assoc]

include assoc comm in
theorem population_permutation (ps qs : List P) (h : ps.Perm qs) :
    prodValue mul one value ps = prodValue mul one value qs := by
  induction h with
  | nil => rfl
  | cons p h ih => simp only [prodValue, ih]
  | swap p q ps =>
    simp only [prodValue]
    rw [← assoc, comm q p, assoc]
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

-- A finite collection of populations can be flattened in a prescribed order.
include assoc leftId in
theorem flatten_population_pair (ps qs rs : List P) :
    prodValue mul one value ((ps ++ qs) ++ rs) =
      mul (mul (prodValue mul one value ps) (prodValue mul one value qs))
        (prodValue mul one value rs) := by
  rw [population_append mul one value assoc leftId,
      population_append mul one value assoc leftId]

-- If two different actual parameter arguments give noncommuting actions,
-- checking only the identical-parameter specialization is insufficient.
theorem independent_parameter_obstruction (p q : P)
    (bad : mul (value p) (value q) ≠ mul (value q) (value p))
    (allCommute : ∀ u v, mul (value u) (value v) = mul (value v) (value u)) : False :=
  bad (allCommute p q)

#print axioms aggregate_log_moments
#print axioms population_append
#print axioms population_permutation
#print axioms flatten_population_pair
#print axioms independent_parameter_obstruction
end ParametricTokenGraph31
