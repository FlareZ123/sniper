import Std

/-! Independent finite-counting proof core for Fernando--Kousik 5.23.
Lists enumerate actual assignments (with image values repeated according to
fiber size). The field-theoretic cyclic-group bridge is analytic. -/
namespace FK523Review53

variable {A B : Type}

/-- Exact enumeration of a product of lists, including multiplicity. -/
def tuples : List (List A) -> List (List A)
  | [] => [[]]
  | xs :: xss => xs.flatMap (fun x => (tuples xss).map (List.cons x))

def countTuples : List (List A) -> (List A -> Bool) -> Nat
  | [], p => if p [] then 1 else 0
  | xs :: xss, p => (xs.map (fun x => countTuples xss (fun ys => p (x :: ys)))).sum

theorem countTuples_eq_literal (xss : List (List A)) (p : List A -> Bool) :
    countTuples xss p = (tuples xss).countP p := by
  induction xss generalizing p with
  | nil => simp [countTuples, tuples]
  | cons xs xss ih =>
    simp only [countTuples, tuples, List.countP_flatMap, List.countP_map,
      Function.comp_def, ih]

/-- Counting image tuples is the same as counting source tuples after
coordinatewise application of a map; repetitions are not discarded. -/
theorem countTuples_map (f : A -> B) (xss : List (List A)) (p : List B -> Bool) :
    countTuples (xss.map (List.map f)) p =
      countTuples xss (fun xs => p (xs.map f)) := by
  induction xss generalizing p with
  | nil => rfl
  | cons xs xss ih =>
    simp [countTuples, List.map_map, ih, Function.comp_def]

/-- A list has one exceptional value, and every other contribution occurs in
blocks of size d. This exact condition is supplied by the cyclic group fibers. -/
def Concentrated (d : Nat) (z : A) (xs : List A) : Prop :=
  ∀ f : A -> Nat, ∃ t, (xs.map f).sum = f z + d*t

theorem replicated_blocks_sum (d : Nat) (xs : List A) (f : A -> Nat) :
    ((xs.flatMap (fun x => List.replicate d x)).map f).sum = d * (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp [List.flatMap_cons, List.map_append, List.map_replicate, List.sum_append,
      List.sum_replicate_nat, ih, Nat.mul_add]

theorem concentrated_blocks (d : Nat) (z : A) (xs : List A) :
    Concentrated d z (z :: xs.flatMap (fun x => List.replicate d x)) := by
  intro f
  refine ⟨(xs.map f).sum, ?_⟩
  simp [replicated_blocks_sum]

/-- For a product of concentrated distributions, reduction modulo d is
exactly the contribution of the unique all-exceptional tuple. -/
theorem tuple_count_concentrated (d : Nat) (z : A) (xss : List (List A))
    (h : ∀ xs ∈ xss, Concentrated d z xs) (p : List A -> Bool) :
    ∃ t, countTuples xss p = (if p (List.replicate xss.length z) then 1 else 0) + d*t := by
  induction xss generalizing p with
  | nil => exact ⟨0, by simp [countTuples]⟩
  | cons xs xss ih =>
    have hx : Concentrated d z xs := h xs (by simp)
    have hrest : ∀ ys ∈ xss, Concentrated d z ys := fun ys hy => h ys (by simp [hy])
    obtain ⟨t, ht⟩ := hx (fun x => countTuples xss (fun ys => p (x :: ys)))
    obtain ⟨u, hu⟩ := ih hrest (fun ys => p (z :: ys))
    refine ⟨u+t, ?_⟩
    simp only [countTuples, List.length_cons, List.replicate_succ]
    rw [ht, hu, Nat.mul_add, Nat.add_assoc]

theorem literal_nonexceptional_divisible (d : Nat) (z : A) (xss : List (List A))
    (h : ∀ xs ∈ xss, Concentrated d z xs) (p : List A -> Bool)
    (hp : p (List.replicate xss.length z) = false) :
    d ∣ (tuples xss).countP p := by
  rw [← countTuples_eq_literal]
  obtain ⟨t, ht⟩ := tuple_count_concentrated d z xss h p
  exact ⟨t, by simpa [hp] using ht⟩

theorem power_mod_one (Q d n : Nat) (hd : 1 < d) (hQ : Q % d = 1) :
    Q ^ n % d = 1 := by
  rw [Nat.pow_mod, hQ, Nat.one_pow, Nat.mod_eq_of_lt hd]

theorem block_balance_obstruction (Q d : Nat) (hd : 1 < d) (hQ : Q % d = 1)
    (z : A) (xss : List (List A)) (h : ∀ xs ∈ xss, Concentrated d z xs)
    (p : List A -> Bool) (hp : p (List.replicate xss.length z) = false) :
    (tuples xss).countP p ≠ Q ^ (xss.length - 1) := by
  intro he
  have hdiv := literal_nonexceptional_divisible d z xss h p hp
  rw [he] at hdiv
  have hz := Nat.mod_eq_zero_of_dvd hdiv
  rw [power_mod_one Q d (xss.length - 1) hd hQ] at hz
  omega

/-- Explicit form of the obstruction for a coordinate power map. Here the
input list may be ordered by fibers, but it contains each actual field input
exactly once in the analytic application. -/
theorem diagonal_necessary (Q d k : Nat) (hd : 1 < d) (hQ : Q % d = 1)
    (xs : List A) (pow : A -> B) (z : B) (hpow : Concentrated d z (xs.map pow))
    (out : List B -> B) (b : B) [DecidableEq B]
    (hb : out (List.replicate k z) ≠ b) :
    countTuples (List.replicate k xs) (fun us => decide (out (us.map pow) = b)) ≠
      Q ^ (k-1) := by
  rw [← countTuples_map pow (List.replicate k xs) (fun us => decide (out us = b))]
  simp only [List.map_replicate]
  have hmem : ∀ ys ∈ List.replicate k (xs.map pow), Concentrated d z ys := by
    intro ys hy
    have he := List.eq_of_mem_replicate hy
    simpa [he] using hpow
  have hfalse : (fun us => decide (out us = b)) (List.replicate (List.replicate k (xs.map pow)).length z) = false := by
    simp [hb]
  have h := block_balance_obstruction Q d hd hQ z (List.replicate k (xs.map pow)) hmem
    (fun us => decide (out us = b)) hfalse
  rw [← countTuples_eq_literal] at h
  simpa using h

/-- Summing a constant over a finite list gives the length times the constant. -/
theorem constant_sum (xs : List A) (c : Nat) : (xs.map (fun _ => c)).sum = xs.length*c := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.add_mul, Nat.add_comm]

theorem indicator_sum (xs : List A) (p : A -> Bool) :
    (xs.map (fun x => if p x then 1 else 0)).sum = xs.countP p := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [List.countP_cons, ih, Nat.add_comm]

/-- A uniquely solvable last coordinate gives exact balance, not just a
congruence. The hypothesis counts the last-coordinate fiber for every prefix. -/
theorem unique_last_count (pre : List (List A)) (last : List A)
    (p : List A -> Bool)
    (h : ∀ us : List A, us.length = pre.length ->
          (last.countP (fun x => p (us ++ [x]))) = 1) :
    countTuples (pre ++ [last]) p = (pre.map List.length).prod := by
  induction pre generalizing p with
  | nil =>
    have h0 := h [] rfl
    simp only [List.nil_append, countTuples, List.map_nil, List.prod_nil] at *
    rw [indicator_sum]
    exact h0
  | cons xs xss ih =>
    simp only [List.cons_append, countTuples, List.map_cons, List.prod_cons]
    have he : ∀ x : A, countTuples (xss ++ [last]) (fun ys => p (x :: ys)) =
          (xss.map List.length).prod := by
      intro x
      apply ih
      intro us hu
      simpa using h (x :: us) (by simp [hu])
    simp only [he]
    exact constant_sum xs _

/-- The nonzero cyclic-field indices are exhausted by these disjoint blocks. -/
theorem exponent_decomposition (d m n : Nat) (hm : 0 < m) (hn : n < d*m) :
    ∃ a t : Nat, a < m /\ t < d /\ n = a + t*m := by
  refine ⟨n % m, n / m, Nat.mod_lt _ hm, (Nat.div_lt_iff_lt_mul hm).2 hn, ?_⟩
  exact (Nat.mod_add_div' n m).symm

theorem exponent_decomposition_unique (m a b t u : Nat) (hm : 0 < m)
    (ha : a < m) (hb : b < m) (he : a + t*m = b + u*m) : a = b /\ t = u := by
  have hmod := congrArg (fun x => x % m) he
  simp [Nat.mod_eq_of_lt ha, Nat.mod_eq_of_lt hb] at hmod
  subst b
  exact ⟨rfl, Nat.eq_of_mul_eq_mul_right hm (Nat.add_left_cancel he)⟩

theorem exponent_decomposition_bound (d m a t : Nat) (ha : a < m) (ht : t < d) :
    a+t*m < d*m := by
  calc
    a+t*m < m+t*m := Nat.add_lt_add_right ha _
    _ = (t+1)*m := by rw [Nat.add_mul, Nat.one_mul, Nat.add_comm]
    _ ≤ d*m := Nat.mul_le_mul_right m (by omega)

/-- In a cyclic multiplicative group of order d*m, the d indices in each
block have the same (d*l)-th power. -/
theorem power_index_period (d m l a t : Nat) :
    ((d*l)*(a+t*m)) % (d*m) = ((d*l)*a) % (d*m) := by
  rw [Nat.mul_add]
  have he : d*l*(t*m) = (d*m)*(l*t) := by ac_rfl
  rw [he, Nat.add_mul_mod_self_left]

/-- Option.none is field zero, Option.some i is the i-th power of a
chosen multiplicative generator. The index list is literal. -/
def cyclicInputs (d m : Nat) : List (Option Nat) :=
  none :: (List.range m).flatMap (fun a => (List.range d).map (fun t => some (a+t*m)))

def cyclicPower (d m l : Nat) : Option Nat -> Option Nat
  | none => none
  | some a => some ((d*l*a) % (d*m))

theorem cyclic_power_blocks (d m l : Nat) :
    (cyclicInputs d m).map (cyclicPower d m l) =
      none :: (((List.range m).map (fun a => some ((d*l*a) % (d*m)))).flatMap
        (fun a => List.replicate d a)) := by
  simp only [cyclicInputs, List.map_cons, cyclicPower, List.map_flatMap, List.map_map,
    Function.comp_def, List.flatMap_map]
  congr 1
  apply congrArg List.flatten
  apply List.map_congr_left
  intro a ha
  simp only [power_index_period, List.map_const', List.length_range]

theorem cyclic_power_concentrated (d m l : Nat) :
    Concentrated d none ((cyclicInputs d m).map (cyclicPower d m l)) := by
  rw [cyclic_power_blocks]
  exact concentrated_blocks _ _ _

/-- Arithmetic-index form of the necessary direction, with the exact
cyclic-input list and output power map, not an assumed block property. -/
theorem cyclic_diagonal_necessary (d m l k : Nat) (hd : 1 < d)
    (out : List (Option Nat) -> Option Nat) (b : Option Nat)
    (hb : out (List.replicate k none) ≠ b) :
    countTuples (List.replicate k (cyclicInputs d m))
      (fun us => decide (out (us.map (cyclicPower d m l)) = b)) ≠ (d*m+1)^(k-1) := by
  have hmod : (d*m+1) % d = 1 := by
    rw [Nat.add_comm, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hd]
  exact diagonal_necessary (d*m+1) d k hd hmod _ _ none
    (cyclic_power_concentrated d m l) out b hb

/-- Multiplication by a unit is injective on the cyclic index set. -/
theorem coprime_power_index_injective (n l a b : Nat) (hc : Nat.Coprime n l)
    (ha : a < n) (hb : b < n) (he : (l*a)%n = (l*b)%n) : a = b := by
  have step : ∀ a b : Nat, a ≤ b -> b < n -> (l*a)%n = (l*b)%n -> a = b := by
    intro a b hab hbn hm
    have hle : l*a ≤ l*b := Nat.mul_le_mul_left l hab
    have h1 : n ∣ l*a - (l*a)%n := Nat.dvd_sub_mod _
    have h2 : n ∣ l*b - (l*b)%n := Nat.dvd_sub_mod _
    have h3 := Nat.dvd_sub h2 h1
    have hmoda := Nat.mod_le (l*a) n
    have hmodb := Nat.mod_le (l*b) n
    have hx : (l*b-(l*b)%n)-(l*a-(l*a)%n) = l*b-l*a := by omega
    rw [hx, ← Nat.mul_sub] at h3
    have hd := hc.dvd_of_dvd_mul_left h3
    have hzero : b-a = 0 := by
      apply Classical.byContradiction
      intro hn
      have hp : 0 < b-a := by omega
      have hbound := Nat.le_of_dvd hp hd
      omega
    omega
  by_cases hab : a ≤ b
  · exact step a b hab hb he
  · exact (step b a (by omega) ha he.symm).symm

theorem finite_injective_surjective (xs : List A) (nd : xs.Nodup)
    (all : ∀ x : A, x ∈ xs) (f : A -> A)
    (hi : ∀ a b, f a = f b -> a = b) : ∀ b, ∃ a, f a = b := by
  intro b
  classical
  apply Classical.byContradiction
  intro hn
  have hnd : (xs.map f).Nodup := by
    rw [List.Nodup, List.pairwise_map]
    exact nd.imp (fun h he => h (hi _ _ he))
  have hmiss : b ∉ xs.map f := by
    intro h
    obtain ⟨a, ha, he⟩ := List.mem_map.mp h
    exact hn ⟨a, he⟩
  have hnd2 : (b :: xs.map f).Nodup := List.nodup_cons.mpr ⟨hmiss,hnd⟩
  have hlen := hnd2.length_le_of_subset (fun x hx => all x)
  simp at hlen
  omega

theorem finite_surjective_injective (xs : List A) (nd : xs.Nodup)
    (all : ∀ x : A, x ∈ xs) (f : A -> A)
    (hs : ∀ b, ∃ a, f a = b) : ∀ a b, f a = f b -> a = b := by
  classical
  let g : A -> A := fun b => Classical.choose (hs b)
  have hg : ∀ b, f (g b) = b := fun b => Classical.choose_spec (hs b)
  have hi : ∀ a b, g a = g b -> a = b := by
    intro a b h
    have he := congrArg f h
    simpa [hg] using he
  have hgs := finite_injective_surjective xs nd all g hi
  intro a b he
  obtain ⟨u, hu⟩ := hgs a
  obtain ⟨v, hv⟩ := hgs b
  have huv : u = v := by rw [← hg u, ← hg v, hu, hv, he]
  rw [← hu, ← hv, huv]

/-- A uniquely satisfied predicate has count one on a complete duplicate-free list. -/
theorem unique_predicate_count [DecidableEq A] (xs : List A) (nd : xs.Nodup)
    (all : ∀ x : A, x ∈ xs) (p : A -> Bool) (a : A)
    (h : ∀ x, p x ↔ x = a) : xs.countP p = 1 := by
  have hc : xs.countP p = xs.countP (fun x => x == a) := by
    apply List.countP_congr
    intro x hx
    simpa using h x
  rw [hc, ← List.count_eq_countP]
  exact nd.count_of_mem (all a)

def Bijective (f : A -> A) : Prop :=
  (∀ a b, f a = f b -> a = b) /\ (∀ b, ∃ a, f a = b)

def Balanced [DecidableEq A] (xs : List A) (k : Nat) (F : List A -> A) : Prop :=
  ∀ b, countTuples (List.replicate k xs) (fun us => decide (F us = b)) = xs.length^(k-1)

theorem balanced_composite_surjective [DecidableEq A] (xs : List A)
    (hpos : 0 < xs.length) (k : Nat) (F : List A -> A) (f : A -> A)
    (h : Balanced xs k (fun us => f (F us))) : ∀ b, ∃ a, f a = b := by
  intro b
  have hc := h b
  have hp : 0 < xs.length^(k-1) := Nat.pow_pos hpos
  rw [countTuples_eq_literal] at hc
  have hcount : 0 < (tuples (List.replicate k xs)).countP (fun us => decide (f (F us) = b)) := by rwa [hc]
  obtain ⟨us, hum, hval⟩ := List.countP_pos_iff.mp hcount
  exact ⟨F us, of_decide_eq_true hval⟩

/-- Literal sufficiency: solve the last coordinate through the three bijections
power, left translation, and f. No group action or analytic count is assumed. -/
theorem diagonal_sufficient [DecidableEq A] (xs : List A) (nd : xs.Nodup)
    (all : ∀ x : A, x ∈ xs) (n : Nat) (z : A) (add : A -> A -> A)
    (pow f : A -> A) (hp : Bijective pow) (hf : Bijective f)
    (hadd : ∀ a, Bijective (add a)) :
    Balanced xs (n+1) (fun us => f ((us.map pow).foldl add z)) := by
  intro b
  have hlist : List.replicate (n+1) xs = List.replicate n xs ++ [xs] := by
    exact List.replicate_succ'
  rw [hlist]
  have he := unique_last_count (List.replicate n xs) xs
    (fun us => decide (f ((us.map pow).foldl add z) = b)) ?_
  · simpa [List.map_replicate, List.prod_replicate_nat] using he
  · intro us hu
    let a := (us.map pow).foldl add z
    obtain ⟨v, hv⟩ := hf.2 b
    obtain ⟨w, hw⟩ := (hadd a).2 v
    obtain ⟨x, hx⟩ := hp.2 w
    apply unique_predicate_count xs nd all _ x
    intro y
    simp only [List.map_append, List.map_cons, List.map_nil, List.foldl_append,
      List.foldl_cons, List.foldl_nil, decide_eq_true_eq]
    change f (add a (pow y)) = b ↔ y = x
    constructor
    · intro hy
      apply hp.1
      rw [hx]
      apply (hadd a).1
      rw [hw]
      apply hf.1
      rwa [hv]
    · intro hy
      rw [hy, hx, hw, hv]

/-- Abstract finite-field diagonal criterion. The hypotheses hblocks and hunit
are exactly the two cyclic multiplicative-group cases; field addition supplies
bijective translations. The source polynomial is an arbitrary function f. -/
theorem diagonal_criterion [DecidableEq A] (xs : List A) (nd : xs.Nodup)
    (all : ∀ x : A, x ∈ xs) (hsize : 1 < xs.length)
    (d n : Nat) (hd : 0 < d) (hmod : 1 < d -> xs.length % d = 1)
    (z : A) (add : A -> A -> A) (pow f : A -> A)
    (hblocks : 1 < d -> Concentrated d z (xs.map pow))
    (hunit : d = 1 -> Bijective pow) (hadd : ∀ a, Bijective (add a))
    (hne : ∀ a : A, ∃ b, a ≠ b) :
    Balanced xs (n+1) (fun us => f ((us.map pow).foldl add z)) ↔
      d = 1 /\ Bijective f := by
  constructor
  · intro h
    have hd1 : d = 1 := by
      apply Classical.byContradiction
      intro hno
      have hgt : 1 < d := by omega
      let out : List A -> A := fun us => f (us.foldl add z)
      obtain ⟨b, hb⟩ := hne (out (List.replicate (n+1) z))
      have hn := diagonal_necessary xs.length d (n+1) hgt (hmod hgt) xs pow z
        (hblocks hgt) out b hb
      exact hn (h b)
    have hs := balanced_composite_surjective xs (by omega) (n+1)
      (fun us => (us.map pow).foldl add z) f h
    exact ⟨hd1, finite_surjective_injective xs nd all f hs, hs⟩
  · rintro ⟨hd1,hf⟩
    exact diagonal_sufficient xs nd all n z add pow f (hunit hd1) hf hadd

#print axioms coprime_power_index_injective
#print axioms finite_injective_surjective
#print axioms finite_surjective_injective
#print axioms unique_predicate_count
#print axioms balanced_composite_surjective
#print axioms diagonal_sufficient
#print axioms diagonal_criterion

#print axioms exponent_decomposition
#print axioms exponent_decomposition_unique
#print axioms exponent_decomposition_bound
#print axioms power_index_period
#print axioms cyclic_power_blocks
#print axioms cyclic_power_concentrated
#print axioms cyclic_diagonal_necessary

#print axioms countTuples_eq_literal
#print axioms countTuples_map
#print axioms replicated_blocks_sum
#print axioms concentrated_blocks
#print axioms tuple_count_concentrated
#print axioms literal_nonexceptional_divisible
#print axioms power_mod_one
#print axioms block_balance_obstruction
#print axioms diagonal_necessary
#print axioms unique_last_count

end FK523Review53
