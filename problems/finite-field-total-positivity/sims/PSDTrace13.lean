import Std

/- Integer recurrence obstruction for PSD counts. No analytic or finite-field
   theorem is asserted here. Given the pure weight-three Frobenius recurrence
   on any exponent progression, no rational-polynomial count is possible. -/
namespace PSDTrace13

abbrev Seq := Nat → Int

def poly (q : Int) : List Int → Seq
  | [] => fun _ => 0
  | c :: cs => fun n => c + q^n * poly q cs n

def zeroCoeffs : List Int → Prop
  | [] => True
  | c :: cs => c = 0 ∧ zeroCoeffs cs

def op (a b c : Int) (f : Seq) : Seq :=
  fun n => a * f n + b * f (n+1) + c * f (n+2)

def coeffOp (q a b c : Int) : List Int → List Int
  | [] => []
  | x :: xs => (a+b+c)*x :: coeffOp q a (b*q) (c*q^2) xs

theorem op_poly (q a b c : Int) (xs : List Int) :
    op a b c (poly q xs) = poly q (coeffOp q a b c xs) := by
  induction xs generalizing a b c with
  | nil => funext n; simp [op, poly, coeffOp]
  | cons x xs ih =>
    funext n
    have H := congrFun (ih a (b*q) (c*q^2)) n
    simp only [op, poly, coeffOp] at H ⊢
    rw [Int.pow_add q n 1, Int.pow_add q n 2, Int.pow_one]
    grind

theorem coeffOp_injective_zero (q a b c : Int) (xs : List Int)
    (h : ∀ i : Nat, a + b*q^i + c*(q^2)^i ≠ 0)
    (hz : zeroCoeffs (coeffOp q a b c xs)) : zeroCoeffs xs := by
  induction xs generalizing a b c with
  | nil => trivial
  | cons x xs ih =>
    simp only [coeffOp, zeroCoeffs] at hz ⊢
    have h0 := h 0
    simp at h0
    refine ⟨?_, ih a (b*q) (c*q^2) ?_ hz.2⟩
    · exact (Int.mul_eq_zero.mp hz.1).resolve_left h0
    · intro i
      have hi := h (i+1)
      rw [Int.pow_succ, Int.pow_succ] at hi
      grind

theorem poly_zero (q : Int) (xs : List Int) (hz : zeroCoeffs xs) :
    ∀ n, poly q xs n = 0 := by
  induction xs with
  | nil => simp [poly]
  | cons x xs ih =>
    simp only [zeroCoeffs] at hz
    intro n
    simp [poly, hz.1, ih hz.2 n]

-- A tail of zeros of a polynomial on exponentially growing integer arguments
-- forces its coefficients to vanish, by divisibility of the constant term.
theorem pow_ge_succ (q : Nat) (hq : 2 ≤ q) (n : Nat) : n+1 ≤ q^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Nat.pow_succ]
    have hm := Nat.mul_le_mul ih hq
    omega

theorem poly_tail_zero (q : Int) (hq : 2 ≤ q) (xs : List Int) (N : Nat)
    (h : ∀ n ≥ N, poly q xs n = 0) : zeroCoeffs xs := by
  induction xs with
  | nil => trivial
  | cons x xs ih =>
    have hqn : 2 ≤ q.natAbs := by omega
    have hxd : ∀ n ≥ N, q^n ∣ x := by
      intro n hn
      refine ⟨-poly q xs n, ?_⟩
      have hn' := h n hn
      simp only [poly] at hn'
      grind
    have hx : x = 0 := by
      by_cases hx : x = 0
      · exact hx
      · have hd := Int.natAbs_dvd_natAbs.mpr (hxd (N+x.natAbs) (by omega))
        have hpos : 0 < x.natAbs := Int.natAbs_pos.mpr hx
        have habs : (q^(N+x.natAbs)).natAbs = q.natAbs^(N+x.natAbs) := by
          induction (N+x.natAbs) with
          | zero => simp
          | succ m hm => rw [Int.pow_succ, Int.natAbs_mul, hm, Nat.pow_succ]
        rw [habs] at hd
        have hl := Nat.le_of_dvd hpos hd
        have hg := pow_ge_succ q.natAbs hqn (N+x.natAbs)
        omega
    refine ⟨hx, ih ?_⟩
    intro n hn
    have hh := h n hn
    simp only [poly, hx, Int.zero_add] at hh
    exact (Int.mul_eq_zero.mp hh).resolve_left (Int.ne_of_gt (Int.pow_pos (by omega)))

-- Operators commute; each is linear and respects equality on a tail.
theorem op_comm (a b c d e f : Int) (v : Seq) :
    op a b c (op d e f v) = op d e f (op a b c v) := by
  funext n
  simp only [op]
  have h1 : n+1+2 = n+2+1 := by omega
  rw [h1]
  grind

theorem op_add (a b c : Int) (u v : Seq) :
    op a b c (fun n => u n + v n) = fun n => op a b c u n + op a b c v n := by
  funext n; simp only [op]; grind

theorem op_scale (a b c d : Int) (u : Seq) :
    op a b c (fun n => d*u n) = fun n => d*op a b c u n := by
  funext n; simp only [op]; grind

theorem op_zero (a b c : Int) : op a b c (fun _ => 0) = fun _ => 0 := by
  funext n; simp [op]

theorem op_tail (a b c : Int) (u v : Seq) (N : Nat)
    (h : ∀ n ≥ N, u n = v n) : ∀ n ≥ N, op a b c u n = op a b c v n := by
  intro n hn
  simp only [op]
  rw [h n hn, h (n+1) (by omega), h (n+2) (by omega)]

-- Let q be the base on the selected progression. For j=0,1,2,3,
-- multiplying the weight-three recurrence by q^(jn) shifts its two roots.
def recOp (q a : Int) (j : Nat) (v : Seq) : Seq :=
  op (q^3 * (q^j)^2) (-a*q^j) 1 v

def scaled (q : Int) (j : Nat) (v : Seq) : Seq := fun n => (q^j)^n * v n

theorem recOp_scaled (q a : Int) (j : Nat) (v : Seq)
    (h : ∀ n, v (n+2) = a*v (n+1) - q^3*v n) :
    recOp q a j (scaled q j v) = fun _ => 0 := by
  funext n
  simp only [recOp, op, scaled]
  rw [Int.pow_add _ n 1, Int.pow_add _ n 2, Int.pow_one, h n]
  grind

def fourOps (q a : Int) (v : Seq) : Seq :=
  recOp q a 0 (recOp q a 1 (recOp q a 2 (recOp q a 3 v)))

theorem fourOps_scaled (q a : Int) (j : Nat) (v : Seq)
    (hj : j ≤ 3) (h : ∀ n, v (n+2) = a*v (n+1) - q^3*v n) :
    fourOps q a (scaled q j v) = fun _ => 0 := by
  have hz := recOp_scaled q a j v h
  have hcomm (i k : Nat) (w : Seq) : recOp q a i (recOp q a k w) = recOp q a k (recOp q a i w) :=
    op_comm _ _ _ _ _ _ w
  have hzero (i : Nat) : recOp q a i (fun _ => 0) = fun _ => 0 := op_zero _ _ _
  have hj' : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
  rcases hj' with rfl | rfl | rfl | rfl
  · unfold fourOps
    rw [hcomm 0 1, hcomm 0 2, hcomm 0 3, hz, hzero, hzero, hzero]
  · unfold fourOps
    rw [hcomm 1 2, hcomm 1 3, hz, hzero, hzero, hzero]
  · unfold fourOps
    rw [hcomm 2 3, hz, hzero, hzero, hzero]
  · unfold fourOps
    rw [hz, hzero, hzero, hzero]

theorem fourOps_add (q a : Int) (u v : Seq) :
    fourOps q a (fun n => u n + v n) = fun n => fourOps q a u n + fourOps q a v n := by
  unfold fourOps recOp
  rw [op_add, op_add, op_add, op_add]

theorem fourOps_scale (q a d : Int) (u : Seq) :
    fourOps q a (fun n => d*u n) = fun n => d*fourOps q a u n := by
  unfold fourOps recOp
  rw [op_scale, op_scale, op_scale, op_scale]

theorem fourOps_trace (q a d : Int) (v : Seq)
    (h : ∀ n, v (n+2) = a*v (n+1) - q^3*v n) :
    fourOps q a (fun n => d*(q^n-1)^3*v n) = fun _ => 0 := by
  have H : (fun n => d*(q^n-1)^3*v n) =
      (fun n => (-d)*scaled q 0 v n + (3*d)*scaled q 1 v n + (-3*d)*scaled q 2 v n + d*scaled q 3 v n) := by
    funext n
    simp only [scaled, Int.pow_zero, Int.one_pow, Int.pow_one]
    rw [← Int.pow_mul, ← Int.pow_mul, Nat.mul_comm 2 n, Nat.mul_comm 3 n, Int.pow_mul, Int.pow_mul]
    grind
  rw [H, fourOps_add, fourOps_add, fourOps_add, fourOps_scale, fourOps_scale, fourOps_scale, fourOps_scale]
  rw [fourOps_scaled q a 0 v (by omega) h, fourOps_scaled q a 1 v (by omega) h,
      fourOps_scaled q a 2 v (by omega) h, fourOps_scaled q a 3 v (by omega) h]
  funext n; simp

-- The coefficient multiplier for a monomial of any integer degree i is
-- never zero. In the repeated-root case the parity of the weight is decisive.
theorem square_nonneg (x : Int) : 0 ≤ x^2 := by
  by_cases hx : 0 ≤ x
  · exact Int.pow_nonneg hx
  · have hn : 0 ≤ -x := by omega
    have H := Int.pow_nonneg (m := 2) hn
    grind

theorem discriminant_eq (X Y A B : Int) (hy : 0 < Y)
    (ha : A^2 ≤ 4*B) (he : B*Y^2 + (-A*Y)*X + X^2 = 0) :
    X^2 = B*Y^2 := by
  have hsum : (2*X-A*Y)^2 + (4*B-A^2)*Y^2 = 0 := by grind
  have hs : 0 ≤ (2*X-A*Y)^2 := square_nonneg _
  have ht : 0 ≤ (4*B-A^2)*Y^2 := Int.mul_nonneg (by omega) (square_nonneg _)
  have hzero : (2*X-A*Y)^2 = 0 := by omega
  have h1 : 2*X=A*Y := by
    have hmul : (2*X-A*Y)*(2*X-A*Y)=0 := by grind
    have hz : 2*X-A*Y=0 := (Int.mul_eq_zero.mp hmul).elim id id
    omega
  have hzero2 : (4*B-A^2)*Y^2=0 := by omega
  have hY : Y^2 ≠ 0 := Int.ne_of_gt (Int.pow_pos hy)
  have h2 : A^2=4*B := by
    have := (Int.mul_eq_zero.mp hzero2).resolve_right hY
    omega
  grind

theorem root_excluded (q a : Int) (hq : 2 ≤ q) (ha : a^2 ≤ 4*q^3) (i j : Nat) :
    q^3 * (q^j)^2 + (-a*q^j)*q^i + (q^2)^i ≠ 0 := by
  intro he
  have hpow : (q^2)^i = (q^i)^2 := by rw [← Int.pow_mul, Nat.mul_comm, Int.pow_mul]
  rw [hpow] at he
  have hy : 0 < q^j := Int.pow_pos (by omega)
  have h3 := discriminant_eq (q^i) (q^j) a (q^3) hy ha he
  rw [← Int.pow_mul, ← Int.pow_mul, ← Int.pow_add] at h3
  have hnat : q.natAbs^(i*2) = q.natAbs^(3+j*2) := by
    have habs (n : Nat) : (q^n).natAbs = q.natAbs^n := by
      induction n with
      | zero => simp
      | succ n ih => rw [Int.pow_succ, Int.natAbs_mul, ih, Nat.pow_succ]
    exact (habs (i*2)).symm.trans ((congrArg Int.natAbs h3).trans (habs (3+j*2)))
  have hq' : 1 < q.natAbs := by omega
  have hneq : i*2 ≠ 3+j*2 := by omega
  rcases Nat.lt_or_gt_of_ne hneq with hl | hl
  · have := Nat.pow_lt_pow_right hq' hl
    omega
  · have := Nat.pow_lt_pow_right hq' hl
    omega

-- Applying all four recurrence operators to a polynomial tail is injective
-- on its coefficients; no denominator clearing can hide the obstruction.
def fourCoeffs (q a : Int) (xs : List Int) : List Int :=
  coeffOp q (q^3 * (q^0)^2) (-a*q^0) 1
    (coeffOp q (q^3 * (q^1)^2) (-a*q^1) 1
      (coeffOp q (q^3 * (q^2)^2) (-a*q^2) 1
        (coeffOp q (q^3 * (q^3)^2) (-a*q^3) 1 xs)))

theorem fourOps_poly (q a : Int) (xs : List Int) :
    fourOps q a (poly q xs) = poly q (fourCoeffs q a xs) := by
  unfold fourOps recOp fourCoeffs
  rw [op_poly, op_poly, op_poly, op_poly]

theorem fourCoeffs_inj (q a : Int) (hq : 2 ≤ q) (ha : a^2 ≤ 4*q^3) (xs : List Int)
    (hz : zeroCoeffs (fourCoeffs q a xs)) : zeroCoeffs xs := by
  unfold fourCoeffs at hz
  have H (j i : Nat) : q^3 * (q^j)^2 + (-a*q^j)*q^i + 1*(q^2)^i ≠ 0 := by
    rw [Int.one_mul]
    exact root_excluded q a hq ha i j
  exact coeffOp_injective_zero q _ _ _ _ (H 3) (coeffOp_injective_zero q _ _ _ _ (H 2)
      (coeffOp_injective_zero q _ _ _ _ (H 1) (coeffOp_injective_zero q _ _ _ _ (H 0) hz)))

theorem fourOps_tail (q a : Int) (u v : Seq) (N : Nat)
    (h : ∀ n ≥ N, u n = v n) : ∀ n ≥ N, fourOps q a u n = fourOps q a v n := by
  unfold fourOps recOp
  apply op_tail
  apply op_tail
  apply op_tail
  exact op_tail _ _ _ _ _ N h

-- Main statement: after clearing rational polynomial denominators, the
-- hypothesized count would give exactly such a tail agreement, with d nonzero.
theorem no_polynomial_trace (q a d : Int) (hq : 2 ≤ q) (ha : a^2 ≤ 4*q^3) (hd : d ≠ 0)
    (u : Seq) (hu : u 0 = 2) (hrec : ∀ n, u (n+2) = a*u (n+1) - q^3*u n)
    (xs : List Int) (N : Nat)
    (hpoly : ∀ n ≥ N, poly q xs n = d*(q^n-1)^3*u n) : False := by
  have H := fourOps_tail q a (poly q xs) (fun n => d*(q^n-1)^3*u n) N hpoly
  rw [fourOps_poly, fourOps_trace q a d u hrec] at H
  have hz := poly_tail_zero q hq (fourCoeffs q a xs) N H
  have hzs := fourCoeffs_inj q a hq ha xs hz
  have htail : ∀ n ≥ N+1, u n = 0 := by
    intro n hn
    have hp := hpoly n (by omega)
    rw [poly_zero q xs hzs n] at hp
    have hqn : 2 ≤ q^n := by
      have hpos : n ≠ 0 := by omega
      cases n with
      | zero => contradiction
      | succ n =>
        rw [Int.pow_succ]
        have hp : 1 ≤ q^n := by
          have : 0 < q^n := Int.pow_pos (by omega)
          omega
        have hm := Int.mul_le_mul_of_nonneg_right hp (show 0 ≤ q by omega)
        omega
    have hf : (q^n-1)^3 ≠ 0 := Int.ne_of_gt (Int.pow_pos (by omega))
    have he : d*(q^n-1)^3*u n = 0 := hp.symm
    exact (Int.mul_eq_zero.mp he).resolve_left (fun h => (Int.mul_eq_zero.mp h).elim hd hf)
  -- A nonzero constant coefficient in the recurrence permits backward propagation.
  have hback : ∀ m : Nat, u m = 0 → u (m+1) = 0 → ∀ i ≤ m, u i = 0 := by
    intro m
    induction m with
    | zero =>
      intro hm _ i hi
      have hi0 : i = 0 := by omega
      rw [hi0]
      exact hm
    | succ m ih =>
      intro hm hm1 i hi
      have hr := hrec m
      have hq3 : q^3 ≠ 0 := Int.ne_of_gt (Int.pow_pos (by omega))
      have hm0 : u m = 0 := by
        have hp : q^3*u m=0 := by grind
        exact (Int.mul_eq_zero.mp hp).resolve_left hq3
      by_cases hii : i = m+1
      · simpa [hii] using hm
      · exact ih hm0 hm i (by omega)
  have h0 := hback (N+1) (htail (N+1) (by omega)) (htail (N+2) (by omega)) 0 (by omega)
  omega

#print axioms op_poly
#print axioms coeffOp_injective_zero
#print axioms poly_tail_zero
#print axioms recOp_scaled
#print axioms fourOps_trace
#print axioms root_excluded
#print axioms no_polynomial_trace

end PSDTrace13
