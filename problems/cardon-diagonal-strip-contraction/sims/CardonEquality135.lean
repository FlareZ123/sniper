import Std

/- Arithmetic cores for the Cardon equality and quadratic-stability
   companion. All statements below are exact for rational/integer data.
   No spectral theorem or AM-GM inequality is claimed formalized. -/
namespace CardonEquality135

/-- The strict two-coordinate box improvement. -/
theorem pair_push_identity (x y h : Int) :
    (x-h)^2+(y+h)^2-x^2-y^2 = 2*h*(y-x+h) := by
  grind

theorem pair_push_strict (x y h : Int) (hxy : x ≤ y) (hh : 0 < h) :
    x^2+y^2 < (x-h)^2+(y+h)^2 := by
  have hpos : 0 < 2*h*(y-x+h) :=
    Int.mul_pos (Int.mul_pos (by decide) hh) (by omega)
  have he := pair_push_identity x y h
  omega

/-- A positive inward pair move preserves box and total. -/
theorem pair_push_box (r x y h : Int)
    (_hx : -r ≤ x) (hxy : x ≤ y) (_hy : y ≤ r)
    (hh : 0 ≤ h) (hl : h ≤ x+r) (hu : h ≤ r-y) :
    -r ≤ x-h ∧ x-h ≤ r ∧ -r ≤ y+h ∧ y+h ≤ r ∧
      (x-h)+(y+h)=x+y := by
  omega

/-- Second Newton sum, assuming the elementary identity. -/
theorem newton_second (c d s q e : Int) (h : 2*e = s^2-q) :
    (c*s)^2-2*d*e = (c^2-d)*s^2+d*q := by
  grind

/-- The quadratic-form upper bound used for the sharp l2 norm. -/
theorem quadratic_bound (a d n s q : Int)
    (ha : 0 ≤ a) (hc : s^2 ≤ n*q) :
    a*s^2+d*q ≤ (n*a+d)*q := by
  have hh := Int.mul_le_mul_of_nonneg_left hc ha
  grind

/-- Uniform input realizes equality in the quadratic-form bound. -/
theorem quadratic_uniform (a d n x : Int) :
    a*(n*x)^2 + d*(n*x^2) = (n*a+d)*(n*x^2) := by
  grind

/-- The rank-two discriminant after clearing N(N-1) denominators.
    S is the sum and Q is the sum of squares. -/
theorem rank_two_discriminant (n a b s q : Int) :
    ((a+b)^2*(n-1)-4*a*b*n)*s^2 + 4*a*b*n*q =
    (n-1)*(a-b)^2*s^2+4*a*b*(n*q-s^2) := by
  grind

/-- A listwise positive strict product inequality.  This is the
    algebraic step after strict AM-GM on elementary products. -/
theorem strict_product_nonempty (xs : List (Int × Int))
    (hne : xs ≠ []) (h : ∀ p ∈ xs, 0 < p.2 ∧ p.2 < p.1) :
    (xs.map Prod.snd).prod < (xs.map Prod.fst).prod := by
  induction xs with
  | nil => exact False.elim (hne rfl)
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht : ∀ z ∈ ps, 0 < z.2 ∧ z.2 < z.1 := by
      intro z hz
      exact h z (by simp [hz])
    cases ps with
    | nil => simpa using hp.2
    | cons q qs =>
      have hi := ih (by simp) ht
      have hpos : 0 < ((q::qs).map Prod.snd).prod := by
        have aux : ∀ ys : List (Int × Int), (∀ z ∈ ys, 0 < z.2) →
            0 < (ys.map Prod.snd).prod := by
          intro ys
          induction ys with
          | nil => simp
          | cons z zs hz =>
            intro hh
            simp only [List.map_cons, List.prod_cons]
            exact Int.mul_pos (hh z (by simp)) (hz (by
              intro y hy
              exact hh y (by simp [hy])))
        exact aux (q::qs) (by intro z hz; exact (ht z hz).1)
      have hpos1 : 0 < p.1 := by omega
      have h1 := Int.mul_lt_mul_of_pos_right hp.2 hpos
      have h2 := Int.mul_lt_mul_of_pos_left hi hpos1
      simp only [List.map_cons, List.prod_cons] at *
      omega

/-- The sum of exponent complements for a list of group sizes. -/
theorem complement_exponents (n : Int) (ms : List Int) :
    (ms.map (fun m => n-m)).sum = Int.ofNat ms.length*n-ms.sum := by
  induction ms with
  | nil => simp
  | cons m ms ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    have he : Int.ofNat (ms.length+1) = Int.ofNat ms.length+1 := Int.natCast_succ ms.length
    rw [ih, he, Int.add_mul, Int.one_mul]
    omega

/-- If group sizes partition n, the total complement exponent is
    (number of groups minus one) times n. -/
theorem partition_complement (n : Int) (ms : List Int) (h : ms.sum=n) :
    (ms.map (fun m => n-m)).sum = (Int.ofNat ms.length-1)*n := by
  rw [complement_exponents, h, Int.sub_mul, Int.one_mul]

#print axioms pair_push_identity
#print axioms pair_push_strict
#print axioms pair_push_box
#print axioms newton_second
#print axioms quadratic_bound
#print axioms quadratic_uniform
#print axioms rank_two_discriminant
#print axioms strict_product_nonempty
#print axioms complement_exponents
#print axioms partition_complement
end CardonEquality135
