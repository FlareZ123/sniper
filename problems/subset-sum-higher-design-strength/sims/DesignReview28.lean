import Std

namespace DesignReview28

-- A coefficient series in the cardinality variable, indexed by the
-- required sum.  No quotient rings, roots of unity or finite enumeration
-- are needed in the cancellation argument.
abbrev Series (G : Type) := Nat → G → Int

def plus {G} (f g : Series G) : Series G := fun n x => f n x + g n x
def minus {G} (f g : Series G) : Series G := fun n x => f n x - g n x
def neg {G} (f : Series G) : Series G := fun n x => -f n x
def zero {G} : Series G := fun _ _ => 0

def step {G} (sub : G → G → G) (a : G) (f : Series G) : Series G
  | 0, _ => 0
  | n+1, x => f n (sub x a)

def dropPoint {G} (sub : G → G → G) (a : G) (f : Series G) : Series G
  | 0, x => f 0 x
  | n+1, x => f (n+1) x - dropPoint sub a f n (sub x a)

def force {G} (sub : G → G → G) (a : G) (f : Series G) : Series G :=
  step sub a (dropPoint sub a f)

theorem step_plus {G} (sub : G → G → G) (a : G) (f g : Series G) :
    step sub a (plus f g) = plus (step sub a f) (step sub a g) := by
  funext n x; cases n <;> simp [step, plus]

theorem step_minus {G} (sub : G → G → G) (a : G) (f g : Series G) :
    step sub a (minus f g) = minus (step sub a f) (step sub a g) := by
  funext n x; cases n <;> simp [step, minus]

theorem step_neg {G} (sub : G → G → G) (a : G) (f : Series G) :
    step sub a (neg f) = neg (step sub a f) := by
  funext n x; cases n <;> simp [step, neg]

theorem step_zero {G} (sub : G → G → G) (a : G) :
    step sub a (zero : Series G) = zero := by
  funext n x; cases n <;> rfl

theorem omit_plus {G} (sub : G → G → G) (a : G) (f g : Series G) :
    dropPoint sub a (plus f g) = plus (dropPoint sub a f) (dropPoint sub a g) := by
  funext n x
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    simp only [dropPoint, plus, ih]
    omega

theorem omit_minus {G} (sub : G → G → G) (a : G) (f g : Series G) :
    dropPoint sub a (minus f g) = minus (dropPoint sub a f) (dropPoint sub a g) := by
  funext n x
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    simp only [dropPoint, minus, ih]
    omega

theorem force_plus {G} (sub : G → G → G) (a : G) (f g : Series G) :
    force sub a (plus f g) = plus (force sub a f) (force sub a g) := by
  simp only [force, omit_plus, step_plus]

theorem force_minus {G} (sub : G → G → G) (a : G) (f g : Series G) :
    force sub a (minus f g) = minus (force sub a f) (force sub a g) := by
  simp only [force, omit_minus, step_minus]

theorem omit_inverse {G} (sub : G → G → G) (a : G) (f : Series G) :
    dropPoint sub a (plus f (step sub a f)) = f := by
  funext n x
  induction n generalizing x with
  | zero => simp [dropPoint, plus, step]
  | succ n ih => simp only [dropPoint, plus, step, ih]; omega

theorem step_comm {G} (sub : G → G → G)
    (hc : ∀ x a b, sub (sub x a) b = sub (sub x b) a)
    (a b : G) (f : Series G) :
    step sub a (step sub b f) = step sub b (step sub a f) := by
  funext n x
  cases n with
  | zero => rfl
  | succ n => cases n <;> simp [step, hc]

theorem omit_step_comm {G} (sub : G → G → G)
    (hc : ∀ x a b, sub (sub x a) b = sub (sub x b) a)
    (a b : G) (f : Series G) :
    dropPoint sub a (step sub b f) = step sub b (dropPoint sub a f) := by
  funext n x
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    cases n with
    | zero => simp [step, dropPoint]
    | succ n =>
      change f (n+1) (sub x b) - dropPoint sub a (step sub b f) (n+1) (sub x a) =
        f (n+1) (sub x b) - dropPoint sub a f n (sub (sub x b) a)
      rw [ih]
      change f (n+1) (sub x b) - dropPoint sub a f n (sub (sub x a) b) = _
      rw [hc x a b]

theorem force_step_comm {G} (sub : G → G → G)
    (hc : ∀ x a b, sub (sub x a) b = sub (sub x b) a)
    (a b : G) (f : Series G) :
    force sub a (step sub b f) = step sub b (force sub a f) := by
  simp only [force, omit_step_comm sub hc, step_comm sub hc a b]

-- Literal subset-count recurrence on a list of distinct ground points.
def delta {G} [DecidableEq G] (z : G) : Series G :=
  fun n x => if n = 0 ∧ x = z then 1 else 0

def count {G} [DecidableEq G] (sub : G → G → G) (z : G) : List G → Series G
  | [] => delta z
  | a::xs => plus (count sub z xs) (step sub a (count sub z xs))

def forceList {G} (sub : G → G → G) : List G → Series G → Series G
  | [], f => f
  | a::xs, f => force sub a (forceList sub xs f)

def shiftList {G} (sub : G → G → G) : List G → Series G → Series G
  | [], f => f
  | a::xs, f => step sub a (shiftList sub xs f)

theorem forceList_plus {G} (sub : G → G → G) (xs : List G) (f g : Series G) :
    forceList sub xs (plus f g) = plus (forceList sub xs f) (forceList sub xs g) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [forceList, ih, force_plus]

theorem forceList_minus {G} (sub : G → G → G) (xs : List G) (f g : Series G) :
    forceList sub xs (minus f g) = minus (forceList sub xs f) (forceList sub xs g) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [forceList, ih, force_minus]

theorem forceList_step_comm {G} (sub : G → G → G)
    (hc : ∀ x a b, sub (sub x a) b = sub (sub x b) a)
    (xs : List G) (b : G) (f : Series G) :
    forceList sub xs (step sub b f) = step sub b (forceList sub xs f) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [forceList, ih, force_step_comm sub hc]

theorem literal_forced_count {G} [DecidableEq G] (sub : G → G → G)
    (hc : ∀ x a b, sub (sub x a) b = sub (sub x b) a)
    (z : G) (ts rest : List G) :
    forceList sub ts (count sub z (ts ++ rest)) = shiftList sub ts (count sub z rest) := by
  induction ts with
  | nil => rfl
  | cons a ts ih =>
    simp only [List.cons_append, count, forceList, forceList_plus,
      forceList_step_comm sub hc, ih, force, omit_inverse, shiftList]

-- The literal count does not depend on the listing order.  Distinctness
-- of actual points is the separate hypothesis linking lists to sets.
theorem count_perm {G} [DecidableEq G] (sub : G → G → G)
    (hc : ∀ x a b, sub (sub x a) b = sub (sub x b) a)
    (z : G) {xs ys : List G} (h : xs.Perm ys) : count sub z xs = count sub z ys := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [count, ih]
  | swap a b xs =>
    simp only [count, step_plus]
    rw [step_comm sub hc a b]
    funext n x
    simp only [plus]
    omega
  | trans h₁ h₂ ih₁ ih₂ => exact ih₁.trans ih₂

-- Uniform in the sum coordinate: forcing equally many points produces
-- the same uniform contribution, regardless of which points they are.
def uniform {G} (f : Nat → Int) : Series G := fun n _ => f n

def scalarOmit (f : Nat → Int) : Nat → Int
  | 0 => f 0
  | n+1 => f (n+1) - scalarOmit f n

def scalarForce (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => scalarOmit f n

theorem omit_uniform {G} (sub : G → G → G) (a : G) (f : Nat → Int) :
    dropPoint sub a (uniform f) = uniform (scalarOmit f) := by
  funext n x
  induction n generalizing x with
  | zero => rfl
  | succ n ih => simp only [dropPoint, uniform, scalarOmit, ih]

theorem force_uniform {G} (sub : G → G → G) (a : G) (f : Nat → Int) :
    force sub a (uniform f) = uniform (scalarForce f) := by
  unfold force
  rw [omit_uniform]
  funext n x; cases n <;> rfl

def scalarForceN : Nat → (Nat → Int) → Nat → Int
  | 0, f => f
  | n+1, f => scalarForce (scalarForceN n f)

theorem forceList_uniform {G} (sub : G → G → G) (ts : List G) (f : Nat → Int) :
    forceList sub ts (uniform f) = uniform (scalarForceN ts.length f) := by
  induction ts with
  | nil => rfl
  | cons a ts ih => simp only [forceList, List.length_cons, scalarForceN, ih, force_uniform]

-- Geometric finite inverse, with signs kept as an involution instead
-- of needing a polynomial library.
def alt {G} : Nat → Series G → Series G
  | 0, f => f
  | n+1, f => neg (alt n f)

def powStep {G} (sub : G → G → G) (a : G) : Nat → Series G → Series G
  | 0, f => f
  | n+1, f => step sub a (powStep sub a n f)

def geom {G} (sub : G → G → G) (a : G) : Nat → Series G → Series G
  | 0, _ => zero
  | n+1, f => minus f (step sub a (geom sub a n f))

theorem step_alt {G} (sub : G → G → G) (a : G) (n : Nat) (f : Series G) :
    step sub a (alt n f) = alt n (step sub a f) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [alt, step_neg, ih]

theorem geom_identity {G} (sub : G → G → G) (a : G) (n : Nat) (f : Series G) :
    plus (geom sub a n f) (step sub a (geom sub a n f)) =
      minus f (alt n (powStep sub a n f)) := by
  induction n with
  | zero =>
    simp only [geom, step_zero, powStep, alt]
    funext k x; simp [plus, minus, zero]
  | succ n ih =>
    simp only [geom, step_minus, powStep, alt]
    have hh := congrArg (step sub a) ih
    rw [step_plus, step_minus, step_alt] at hh
    funext k x
    have h := congrFun (congrFun hh k) x
    simp only [plus, minus, neg] at h ⊢
    omega

-- Degree shift and iterated spatial subtraction.
def degShift {G} (p : Nat) (f : Series G) : Series G :=
  fun n x => if p ≤ n then f (n-p) x else 0

def subN {G} (sub : G → G → G) (a : G) : Nat → G → G
  | 0, x => x
  | n+1, x => subN sub a n (sub x a)

theorem powStep_value {G} (sub : G → G → G) (a : G) (p : Nat) (f : Series G)
    (n : Nat) (x : G) :
    powStep sub a p f n x = if p ≤ n then f (n-p) (subN sub a p x) else 0 := by
  induction p generalizing n x with
  | zero => simp [powStep, subN]
  | succ p ih =>
    cases n with
    | zero => simp [powStep, step]
    | succ n =>
      simp only [powStep, step, ih, subN]
      have h : p+1 ≤ n+1 ↔ p ≤ n := by omega
      have hh : n+1-(p+1)=n-p := by omega
      simp only [h, hh]

theorem periodic_powStep {G} (sub : G → G → G) (a : G) (p : Nat)
    (hp : ∀ x, subN sub a p x = x) (f : Series G) :
    powStep sub a p f = degShift p f := by
  funext n x; simp [powStep_value, hp, degShift]

def period {G} (p : Nat) (f : Series G) : Series G := minus f (alt p (degShift p f))

def numerator {G} (sub : G → G → G) (a : G) (p : Nat) (f : Series G) : Series G :=
  step sub a (geom sub a p f)

theorem force_period_cancel {G} (sub : G → G → G) (a : G) (p : Nat)
    (hp : ∀ x, subN sub a p x = x) (f : Series G) :
    force sub a (period p f) = numerator sub a p f := by
  have h := geom_identity sub a p f
  rw [periodic_powStep sub a p hp] at h
  have h' : period p f = plus (geom sub a p f) (step sub a (geom sub a p f)) := h.symm
  rw [h']
  simp only [force, numerator, omit_inverse]

-- Force commutes with the common scalar period factor.  The zero element
-- is used only to realize pure degree shifts as repeated zero shifts.
theorem force_neg {G} (sub : G → G → G) (a : G) (f : Series G) :
    force sub a (neg f) = neg (force sub a f) := by
  have h : neg f = minus zero f := by funext n x; simp [neg, minus, zero]
  have hz : force sub a (zero : Series G) = zero := by
    have h : plus zero (step sub a (zero : Series G)) = zero := by rw [step_zero]; rfl
    calc
      force sub a (zero : Series G) = force sub a (plus zero (step sub a zero)) := congrArg (force sub a) h.symm
      _ = zero := by unfold force; rw [omit_inverse, step_zero]
  rw [h, force_minus, hz]
  funext n x; simp [minus, neg, zero]

theorem force_alt {G} (sub : G → G → G) (a : G) (p : Nat) (f : Series G) :
    force sub a (alt p f) = alt p (force sub a f) := by
  induction p with
  | zero => rfl
  | succ p ih => simp only [alt, force_neg, ih]

theorem zero_periodic {G} (sub : G → G → G) (z : G) (hz : ∀ x, sub x z = x)
    (p : Nat) (x : G) : subN sub z p x = x := by
  induction p with
  | zero => rfl
  | succ p ih => simp only [subN, hz, ih]

theorem force_powStep {G} (sub : G → G → G)
    (hc : ∀ x a b, sub (sub x a) b = sub (sub x b) a)
    (a b : G) (p : Nat) (f : Series G) :
    force sub a (powStep sub b p f) = powStep sub b p (force sub a f) := by
  induction p with
  | zero => rfl
  | succ p ih => simp only [powStep, force_step_comm sub hc, ih]

theorem force_period_comm {G} (sub : G → G → G)
    (hc : ∀ x a b, sub (sub x a) b = sub (sub x b) a)
    (z : G) (hz : ∀ x, sub x z = x) (a : G) (p : Nat) (f : Series G) :
    force sub a (period p f) = period p (force sub a f) := by
  simp only [period, force_minus, force_alt]
  rw [← periodic_powStep sub z p (zero_periodic sub z hz p), force_powStep sub hc,
    periodic_powStep sub z p (zero_periodic sub z hz p)]

theorem forceList_period_comm {G} (sub : G → G → G)
    (hc : ∀ x a b, sub (sub x a) b = sub (sub x b) a)
    (z : G) (hz : ∀ x, sub x z = x) (ts : List G) (p : Nat) (f : Series G) :
    forceList sub ts (period p f) = period p (forceList sub ts f) := by
  induction ts with
  | nil => rfl
  | cons a ts ih => simp only [forceList, ih, force_period_comm sub hc z hz]

def periodN {G} (p : Nat) : Nat → Series G → Series G
  | 0, f => f
  | n+1, f => period p (periodN p n f)

def numeratorList {G} (sub : G → G → G) (p : Nat) : List G → Series G → Series G
  | [], f => f
  | a::ts, f => numerator sub a p (numeratorList sub p ts f)

theorem forceList_cancel {G} (sub : G → G → G)
    (hc : ∀ x a b, sub (sub x a) b = sub (sub x b) a)
    (z : G) (hz : ∀ x, sub x z = x) (p : Nat)
    (hp : ∀ a x, subN sub a p x = x) (ts : List G) (f : Series G) :
    forceList sub ts (periodN p ts.length f) = numeratorList sub p ts f := by
  induction ts with
  | nil => rfl
  | cons a ts ih =>
    simp only [List.length_cons, periodN, forceList, forceList_period_comm sub hc z hz,
      force_period_cancel sub a p (hp a), ih, numeratorList]

theorem periodN_add {G} (p a b : Nat) (f : Series G) :
    periodN p (a+b) f = periodN p a (periodN p b f) := by
  induction a with
  | zero => simp [periodN]
  | succ a ih => rw [Nat.succ_add]; simp only [periodN, ih]

-- Main formal incidence identity. The hypothesis on the full count is
-- the independently proved one-dimensional projection formula. This
-- theorem removes all forced-point and geometric-inverse assumptions.
theorem literal_incidence_difference {G} [DecidableEq G]
    (sub : G → G → G) (z : G)
    (hc : ∀ x a b, sub (sub x a) b = sub (sub x b) a)
    (hz : ∀ x, sub x z = x) (p m : Nat)
    (hp : ∀ a x, subN sub a p x = x)
    (ts rs ts' rs' : List G) (hl : ts.length = ts'.length)
    (hm : ts.length ≤ m) (hperm : (ts ++ rs).Perm (ts' ++ rs'))
    (u : Nat → Int)
    (hfull : count sub z (ts ++ rs) = plus (uniform u) (periodN p m (delta z))) :
    minus (shiftList sub ts (count sub z rs)) (shiftList sub ts' (count sub z rs')) =
      minus (numeratorList sub p ts (periodN p (m-ts.length) (delta z)))
        (numeratorList sub p ts' (periodN p (m-ts.length) (delta z))) := by
  have hfull' := (count_perm sub hc z hperm).symm.trans hfull
  rw [← literal_forced_count sub hc z ts rs, ← literal_forced_count sub hc z ts' rs',
    hfull, hfull', forceList_plus, forceList_plus, forceList_uniform, forceList_uniform]
  have he : m = ts.length + (m-ts.length) := by omega
  rw [he, periodN_add, forceList_cancel sub hc z hz p hp]
  -- Replace the second length without rewriting the remaining exponent.
  have hb : forceList sub ts' (periodN p ts.length (periodN p (m-ts.length) (delta z))) =
      numeratorList sub p ts' (periodN p (m-ts.length) (delta z)) := by
    rw [hl, forceList_cancel sub hc z hz p hp]
  -- Avoid dependent rewriting of the arithmetic in the residual exponent.
  simp only [Nat.add_sub_cancel_left] at *
  rw [hb]
  funext n x
  simp only [minus, plus, uniform, hl]
  omega

-- Explicit enumeration of all order-preserving sublists, interpreted as
-- subsets when the ground list is nodup.
def subsets {G : Type} : List G → List (List G)
  | [] => [[]]
  | a::xs => subsets xs ++ (subsets xs).map (List.cons a)

theorem mem_subsets {G : Type} (xs ys : List G) :
    ys ∈ subsets xs ↔ ys.Sublist xs := by
  induction xs generalizing ys with
  | nil => simp [subsets]
  | cons a xs ih =>
    simp only [subsets, List.mem_append, List.mem_map, List.sublist_cons_iff]
    constructor
    · intro h
      rcases h with h | ⟨r, hr, e⟩
      · exact Or.inl ((ih ys).mp h)
      · exact Or.inr ⟨r, e.symm, (ih r).mp hr⟩
    · intro h
      rcases h with h | ⟨r, e, hr⟩
      · exact Or.inl ((ih ys).mpr h)
      · exact Or.inr ⟨r, (ih r).mpr hr, e.symm⟩

theorem map_cons_nodup {G : Type} (a : G) (xs : List (List G))
    (h : xs.Nodup) : (xs.map (List.cons a)).Nodup := by
  induction xs with
  | nil => simp
  | cons b xs ih =>
    simp only [List.nodup_cons] at h
    simp only [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨c, hc, he⟩ := List.mem_map.mp hm
      have he' : c = b := List.cons.inj he |>.2
      exact h.1 (he' ▸ hc)
    · exact ih h.2

theorem subsets_nodup {G : Type} (xs : List G) (h : xs.Nodup) :
    (subsets xs).Nodup := by
  induction xs with
  | nil => simp [subsets]
  | cons a xs ih =>
    have hh := List.nodup_cons.mp h
    simp only [subsets, List.nodup_append]
    refine ⟨ih hh.2, map_cons_nodup a _ (ih hh.2), ?_⟩
    intro b hb c hc e
    obtain ⟨d, _, ed⟩ := List.mem_map.mp hc
    have hs := (mem_subsets xs b).mp hb
    have ha : a ∈ b := by rw [e, ← ed]; simp
    exact hh.1 (hs.subset ha)

def enumerated {G : Type} [DecidableEq G] (sub : G → G → G) (z : G)
    (xs : List G) (n : Nat) (x : G) : Int :=
  ((subsets xs).countP (fun ys => (ys.length == n) && (ys.foldl sub x == z)) : Int)

theorem literal_count_equals_enumeration {G : Type} [DecidableEq G]
    (sub : G → G → G) (z : G) (xs : List G) :
    count sub z xs = enumerated sub z xs := by
  induction xs with
  | nil =>
    funext n x
    cases n <;> by_cases h : x = z <;> simp [count, delta, enumerated, subsets, h]
  | cons a xs ih =>
    funext n x
    simp only [count, ih, plus, enumerated, subsets, List.countP_append,
      List.countP_map, Int.natCast_add]
    cases n with
    | zero => simp [step, Function.comp_def]
    | succ n => simp [step, enumerated, Function.comp_def]

-- Full formal bridge from enumerated incidences to the geometric
-- numerator identity. It assumes only the full-count scalar formula,
-- not any forced-point incidence formula.
theorem enumerated_incidence_difference {G} [DecidableEq G]
    (sub : G → G → G) (z : G)
    (hc : ∀ x a b, sub (sub x a) b = sub (sub x b) a)
    (hz : ∀ x, sub x z = x) (p m : Nat)
    (hp : ∀ a x, subN sub a p x = x)
    (ts rs ts' rs' : List G) (hl : ts.length = ts'.length)
    (hm : ts.length ≤ m) (hperm : (ts ++ rs).Perm (ts' ++ rs'))
    (u : Nat → Int)
    (hfull : enumerated sub z (ts ++ rs) = plus (uniform u) (periodN p m (delta z))) :
    minus (shiftList sub ts (enumerated sub z rs)) (shiftList sub ts' (enumerated sub z rs')) =
      minus (numeratorList sub p ts (periodN p (m-ts.length) (delta z)))
        (numeratorList sub p ts' (periodN p (m-ts.length) (delta z))) := by
  rw [← literal_count_equals_enumeration] at hfull
  simp only [← literal_count_equals_enumeration]
  exact literal_incidence_difference sub z hc hz p m hp ts rs ts' rs' hl hm hperm u hfull

-- Scalar binomial coefficients with zero extension, defined by Pascal.
def choose : Nat → Nat → Int
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

theorem choose_zero_right (n : Nat) : choose n 0 = 1 := by cases n <;> rfl

theorem choose_nonneg (n k : Nat) : 0 ≤ choose n k := by
  induction n generalizing k with
  | zero => cases k <;> simp [choose]
  | succ n ih => cases k with
    | zero => simp [choose]
    | succ k => simp only [choose]; have h1 := ih k; have h2 := ih (k+1); omega

theorem choose_positive (n k : Nat) (hk : k ≤ n) : 0 < choose n k := by
  induction n generalizing k with
  | zero =>
    have e : k = 0 := by omega
    subst k
    decide
  | succ n ih =>
    cases k with
    | zero => simp [choose]
    | succ k =>
      simp only [choose]
      have h := ih k (by omega)
      have hh := choose_nonneg n (k+1)
      omega

theorem choose_zero (n k : Nat) (hk : n < k) : choose n k = 0 := by
  induction n generalizing k with
  | zero => cases k <;> simp_all [choose]
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => simp only [choose, ih k (by omega), ih (k+1) (by omega)]; decide

theorem alt_value {G} (p : Nat) (f : Series G) (k : Nat) (x : G) :
    alt p f k x = if p % 2 = 0 then f k x else - f k x := by
  induction p with
  | zero => simp [alt]
  | succ p ih =>
    simp only [alt, neg, ih]
    have h : (p+1)%2=0 ↔ ¬ p%2=0 := by omega
    simp only [h]
    by_cases h : p%2=0 <;> simp [h]

def coeffSign (p s : Nat) : Int := if p % 2 = 1 ∨ s % 2 = 0 then 1 else -1

theorem coeffSign_zero (p : Nat) : coeffSign p 0 = 1 := by simp [coeffSign]

theorem coeffSign_step (p s : Nat) :
    coeffSign p (s+1) = if p%2=0 then -coeffSign p s else coeffSign p s := by
  unfold coeffSign
  have h : (s+1)%2=0 ↔ ¬s%2=0 := by omega
  by_cases hp : p%2=0
  · have hh : ¬p%2=1 := by omega
    simp only [hp, hh, false_or, h, if_true]
    by_cases hs : s%2=0 <;> simp [hs]
  · have hh : p%2=1 := by omega
    simp [hp, hh]

-- Coefficient at a multiple of the characteristic.
theorem period_coeff_multiple {G} [DecidableEq G] (z x : G) (p n s : Nat)
    (hp : 0 < p) : periodN p n (delta z) (p*s) x =
      if x=z then coeffSign p s * choose n s else 0 := by
  induction n generalizing s with
  | zero =>
    cases s with
    | zero => simp [periodN, delta, coeffSign, choose]
    | succ s =>
      have h : p*(s+1) ≠ 0 := Nat.ne_of_gt (Nat.mul_pos hp (by omega))
      simp [periodN, delta, h, choose]
  | succ n ih =>
    cases s with
    | zero =>
      simp only [Nat.mul_zero, periodN, period, minus, alt_value, degShift]
      have hn : ¬p ≤ 0 := by omega
      have hh := ih 0
      simp only [Nat.mul_zero, choose, coeffSign_zero, Int.one_mul] at hh
      simp [hn, hh, choose_zero_right, coeffSign_zero]
    | succ s =>
      have hle : p ≤ p*(s+1) := by simp [Nat.mul_add]
      have hsub : p*(s+1)-p=p*s := by simp [Nat.mul_add]
      simp only [periodN, period, minus, alt_value, degShift, hle, if_true, hsub, ih, choose]
      rw [coeffSign_step]
      by_cases hx : x=z
      · simp only [hx, if_true]
        by_cases hpar : p%2=0 <;> simp [hpar, Int.mul_add, Int.neg_mul] <;> omega
      · simp [hx]

-- Away from multiples of p every coefficient vanishes.
theorem period_coeff_other {G} [DecidableEq G] (z x : G) (p n k : Nat)
    (hp : 0 < p) (hdiv : ¬p ∣ k) : periodN p n (delta z) k x = 0 := by
  induction n generalizing k with
  | zero =>
    have hk : k ≠ 0 := by intro e; subst k; exact hdiv (Nat.dvd_zero p)
    simp [periodN, delta, hk]
  | succ n ih =>
    simp only [periodN, period, minus, alt_value, degShift, ih k hdiv, Int.zero_sub]
    by_cases hle : p≤k
    · have hnot : ¬p ∣ k-p := by
        intro h
        have hh := Nat.dvd_add h (Nat.dvd_refl p)
        have e : k-p+p=k := by omega
        rw [e] at hh
        exact hdiv hh
      simp [hle, ih (k-p) hnot]
    · simp [hle]

#print axioms choose_positive
#print axioms period_coeff_multiple
#print axioms period_coeff_other

#print axioms mem_subsets
#print axioms subsets_nodup
#print axioms literal_count_equals_enumeration
#print axioms enumerated_incidence_difference

#print axioms literal_forced_count
#print axioms count_perm
#print axioms forceList_uniform
#print axioms geom_identity
#print axioms periodic_powStep
#print axioms force_period_cancel
#print axioms forceList_cancel
#print axioms literal_incidence_difference

end DesignReview28
