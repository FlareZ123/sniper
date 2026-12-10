import Std

namespace SliceMoment106

/-- The selected entries are positional: equal values at different positions
    occur with their full multiplicities. -/
def selections (k : Nat) (xs : List Int) : List (List Int) :=
  match xs, k with
  | _, 0 => [[]]
  | [], _+1 => []
  | x::xs, k+1 => selections (k+1) xs ++ (selections k xs).map (x :: ·)

def elementary (k : Nat) (xs : List Int) : Int :=
  ((selections k xs).map List.prod).sum

theorem sum_scale (a : Int) (xs : List Int) :
    (xs.map (a * ·)).sum = a * xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; grind

/-- Unnormalized without-replacement k-th moment: the exact recurrence for
    the coefficient of z^k in the product of linear factors. -/
theorem elementary_succ (x : Int) (xs : List Int) (k : Nat) :
    elementary (k+1) (x::xs) = elementary (k+1) xs + x * elementary k xs := by
  simp only [elementary, selections, List.map_append, List.sum_append, List.map_map]
  rw [← sum_scale]
  simp [Function.comp_def, List.prod_cons]

@[simp] theorem elementary_zero (xs : List Int) : elementary 0 xs = 1 := by
  cases xs <;> simp [elementary, selections]

/-- A coefficient table, with linear-factor multiplication represented
    exactly by the elementary-symmetric recurrence. -/
def coeffs : List Int → List Int
  | [] => [1]
  | x::xs =>
    let cs := coeffs xs
    (cs ++ [0]).zipWith (· + ·) (0 :: cs.map (x * ·))

-- Horner evaluation for finite integer polynomials.
def eval (z : Int) : List Int → Int
  | [] => 0
  | a::as => a + z * eval z as

theorem eval_append_zero (z : Int) (xs : List Int) : eval z (xs ++ [0]) = eval z xs := by
  induction xs with
  | nil => simp [eval]
  | cons x xs ih => simp [eval, ih]

theorem eval_scale (z a : Int) (xs : List Int) : eval z (xs.map (a * ·)) = a * eval z xs := by
  induction xs with
  | nil => simp [eval]
  | cons x xs ih => simp only [List.map_cons, eval, ih]; grind

theorem eval_zip_add (z : Int) (xs ys : List Int) (h : xs.length = ys.length) :
    eval z (xs.zipWith (· + ·) ys) = eval z xs + eval z ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all [eval]
  | cons x xs ih =>
    cases ys with
    | nil => simp at h
    | cons y ys =>
      have h' : xs.length = ys.length := by simpa using h
      simp only [List.zipWith_cons_cons, eval, ih ys h']
      grind

/-- The exact generating polynomial for all without-replacement moments. -/
theorem eval_coeffs (z : Int) (xs : List Int) :
    eval z (coeffs xs) = (xs.map (fun x => 1 + x*z)).prod := by
  induction xs with
  | nil => simp [eval, coeffs]
  | cons x xs ih =>
    simp only [coeffs, List.map_cons, List.prod_cons]
    rw [eval_zip_add z _ _ (by simp)]
    simp only [eval_append_zero, eval, Int.zero_add, eval_scale, ih]
    grind

/-- Coefficient lookup is zero outside the finite table. -/
def at0 : List Int → Nat → Int
  | [], _ => 0
  | x::_, 0 => x
  | _::xs, k+1 => at0 xs k

theorem at0_append_zero (xs : List Int) (k : Nat) : at0 (xs ++ [0]) k = at0 xs k := by
  induction xs generalizing k with
  | nil => cases k <;> simp [at0]
  | cons x xs ih => cases k <;> simp [at0, ih]

theorem at0_map_scale (xs : List Int) (a : Int) (k : Nat) :
    at0 (xs.map (a * ·)) k = a * at0 xs k := by
  induction xs generalizing k with
  | nil => simp [at0]
  | cons x xs ih => cases k <;> simp [at0, ih]

theorem at0_zip_add (xs ys : List Int) (k : Nat) (h : xs.length = ys.length) :
    at0 (xs.zipWith (· + ·) ys) k = at0 xs k + at0 ys k := by
  induction xs generalizing ys k with
  | nil => cases ys <;> simp_all [at0]
  | cons x xs ih =>
    cases ys with
    | nil => simp at h
    | cons y ys =>
      have h' : xs.length = ys.length := by simpa using h
      cases k with
      | zero => simp [at0]
      | succ k => simpa [at0] using ih ys k h'

theorem at0_cons_zero (xs : List Int) (k : Nat) : at0 (0::xs) (k+1) = at0 xs k := by
  simp [at0]

/-- The finite polynomial coefficients are literally the sums of products
    over k-subsets, not just a polynomial with the same evaluation. -/
theorem coeffs_elementary (xs : List Int) (k : Nat) : at0 (coeffs xs) k = elementary k xs := by
  induction xs generalizing k with
  | nil => cases k <;> simp [at0, coeffs, elementary, selections]
  | cons x xs ih =>
    simp only [coeffs]
    rw [at0_zip_add _ _ _ (by simp), at0_append_zero]
    cases k with
    | zero => simp [at0, elementary_zero] at *; simpa [at0] using ih 0
    | succ k =>
      rw [at0_cons_zero, at0_map_scale, ih, ih, elementary_succ]

/-- Clearing denominators by N in a size-N slice, with m marked entries.
    a is the remaining success count and b the remaining failure count. -/
def population (N m a b : Nat) : List Int :=
  List.replicate a ((N:Int) - m) ++ List.replicate b (-(m:Int))

theorem prod_replicate (k : Nat) (x : Int) : (List.replicate k x).prod = x^k := by
  induction k with
  | zero => simp
  | succ k ih => simp only [List.replicate_succ, List.prod_cons, ih, Int.pow_succ]; grind

theorem sum_replicate (k : Nat) (x : Int) : (List.replicate k x).sum = (k:Int)*x := by
  induction k with
  | zero => simp
  | succ k ih => simp only [List.replicate_succ, List.sum_cons, ih, Int.natCast_succ]; grind

theorem population_gen (N m a b : Nat) (z : Int) :
    eval z (coeffs (population N m a b)) =
      (1+((N:Int)-m)*z)^a * (1-(m:Int)*z)^b := by
  rw [eval_coeffs]
  simp only [population, List.map_append, List.prod_append, List.map_replicate,
    prod_replicate, Int.neg_mul, Int.sub_eq_add_neg]

theorem population_sum (N m a b : Nat) :
    (population N m a b).sum = (a:Int)*N - ((a:Int)+b)*m := by
  simp only [population, List.sum_append, sum_replicate]
  grind

/-- Conditioning on h previously exposed coordinates with j successes
    gives the exact remaining linear term after clearing by N. -/
theorem population_conditional_sum (N m a b h j : Nat)
    (ha : a+j=m) (hb : a+b+h=N) :
    (population N m a b).sum = (h:Int)*m-(j:Int)*N := by
  rw [population_sum]
  have h1 : (a:Int)+j=m := by exact_mod_cast ha
  have h2 : (a:Int)+b+h=N := by exact_mod_cast hb
  grind

/-- At the unconditioned slice the linear coefficient vanishes exactly. -/
theorem centered_population_sum (N m b : Nat) (h : m+b=N) :
    (population N m m b).sum = 0 := by
  rw [population_sum]
  have h' : (m:Int)+b=N := by exact_mod_cast h
  grind

/-- Pascal recurrence for the number of k-subsets of an n-set. -/
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n (k+1) + choose n k

/-- The unordered sampling multiplicity is the binomial coefficient. -/
theorem selections_length (xs : List Int) (k : Nat) :
    (selections k xs).length = choose xs.length k := by
  induction xs generalizing k with
  | nil => cases k <;> simp [selections, choose]
  | cons x xs ih =>
    cases k with
    | zero => simp [selections, choose]
    | succ k => simp [selections, ih, choose]

/-- The two triple supports have s,t edges (two or three). c is the number
    of common vertices, f the number of common edges. The net n-exponent
    after summing arbitrary paired atoms is 2-c-s-t+2f, at most -1. -/
theorem triple_overlap_loss (s t c f : Nat)
    (hs : 2 ≤ s) (ht : 2 ≤ t) (hfs : f ≤ s) (hft : f ≤ t)
    (h1 : f > 0 → c ≥ 2) (h2 : f ≥ 2 → c ≥ 3) :
    (2:Int) - c - s - t + 2*f ≤ -1 := by
  by_cases z : f=0
  · omega
  by_cases o : f=1
  · have := h1 (by omega); omega
  · have := h2 (by omega); omega

/-- Count powers of n in the unrestricted matching overcount: l ordinary
    shared edges; x,y ordinary unmatched edges; a,b cross-matches into the
    other triple. k0 is the remaining unmatched triple-edge count. -/
theorem exponent_cancel (c s t f a b l x y k0 : Int)
    (hk : k0=s+t-2*f-a-b) :
    (6-c)+2*(l+x+y)-(a+b+2*l+x+y+4)-(k0+x+y)
      = 2-c-s-t+2*f := by omega

#print axioms elementary_succ
#print axioms coeffs_elementary
#print axioms population_gen
#print axioms population_conditional_sum
#print axioms centered_population_sum
#print axioms selections_length
#print axioms triple_overlap_loss
#print axioms exponent_cancel

end SliceMoment106
