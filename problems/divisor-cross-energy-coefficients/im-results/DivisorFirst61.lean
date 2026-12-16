import Std

namespace DivisorFirst61
open Std Lean.Grind

variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]
attribute [local instance] Semiring.natCast

-- Elementary symmetric polynomials; this works in any linearly ordered field
-- (only an ordered commutative ring is needed for the moment inequalities).
def es (xs : List R) (k : Nat) : R :=
  match xs, k with
  | _, 0 => 1
  | [], _+1 => 0
  | x::ys, j+1 => es ys (j+1) + x * es ys j

theorem sum_nonneg (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x ys ih =>
    have hx := h x (by simp)
    have hy := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons]
    grind

theorem es_nonneg (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x) (k : Nat) : 0 ≤ es xs k := by
  induction xs generalizing k with
  | nil => cases k <;> simp [es] <;> grind
  | cons x ys ih =>
    cases k with
    | zero => simp [es]; grind
    | succ k =>
      have hx := h x (by simp)
      have hy : ∀ y ∈ ys, 0 ≤ y := fun y hy => h y (by simp [hy])
      have h1 := ih hy (k+1)
      have h0 := ih hy k
      have hp := OrderedRing.mul_nonneg hx h0
      simp only [es]
      grind

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
theorem es_one (xs : List R) : es xs 1 = xs.sum := by
  induction xs with
  | nil => rfl
  | cons x ys ih => simp [es,ih,Semiring.mul_one]; grind

-- Standard elementary-symmetric ratio: (k+1)e_{k+1} <= S e_k.
theorem es_ratio (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x) (k : Nat) :
    ((k+1 : Nat) : R) * es xs (k+1) ≤ xs.sum * es xs k := by
  induction xs generalizing k with
  | nil => cases k <;> simp [es,Semiring.mul_zero] <;> grind
  | cons x ys ih =>
    have hx := h x (by simp)
    have hy : ∀ y ∈ ys, 0 ≤ y := fun y hy => h y (by simp [hy])
    cases k with
    | zero => simp [es_one,es,Semiring.natCast_one,Semiring.one_mul,Semiring.mul_one] <;> grind
    | succ j =>
      have hS := sum_nonneg ys hy
      have h0 := es_nonneg ys hy j
      have h1 := es_nonneg ys hy (j+1)
      have h2 := es_nonneg ys hy (j+2)
      have hi1 := ih hy (j+1)
      have hi0 := ih hy j
      have hi0x := OrderedRing.mul_le_mul_of_nonneg_left hi0 hx
      have hx2 := OrderedRing.mul_nonneg hx (OrderedRing.mul_nonneg hx h0)
      simp only [es,List.sum_cons,Semiring.natCast_succ] at *
      grind

-- Once S<=1, every adjacent pair of tail coefficients from k>=2 has
-- 3 e_{k+1}<=e_k.  This makes every paired alternating moment nonnegative.
theorem es_tail_ratio (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x) (hs : xs.sum ≤ 1)
    (k : Nat) (hk : 2 ≤ k) : 3 * es xs (k+1) ≤ es xs k := by
  have h0 := es_nonneg xs h k
  have h1 := es_nonneg xs h (k+1)
  have hr := es_ratio xs h k
  have hcast : (3:R) ≤ ((k+1:Nat):R) := by
    have h := OrderedRing.natCast_le_natCast_of_le (R := R) 3 (k+1) (by omega)
    grind
  have hmul := OrderedRing.mul_le_mul_of_nonneg_right hcast h1
  have hmul2 := OrderedRing.mul_le_mul_of_nonneg_right hs h0
  grind

-- Alternating tails begin with the positive coefficient at index k.
def alt (e mu : Nat → R) (n : Nat) : Nat → Nat → R
  | 0, _ => 0
  | 1, k => e k * mu (n-k)
  | l+2, k => e k * mu (n-k) - e (k+1) * mu (n-k-1) + alt e mu n l (k+2)

-- A tail beginning at k>=2 is positive in the precise quantitative sense
-- e_k mu_{n-k} <= 3 tail, whenever it is nonempty.
theorem alt_bound (e mu : Nat → R) (n l k : Nat)
    (he : ∀ j, 0 ≤ e j) (hm : ∀ j, 0 < mu j)
    (hr : ∀ j, mu j ≤ 2 * mu (j+1))
    (hc : ∀ j, 2 ≤ j → 3 * e (j+1) ≤ e j)
    (hk : 2 ≤ k) (hkn : k+l ≤ n+1) :
    0 ≤ alt e mu n l k ∧ (0 < l → e k * mu (n-k) ≤ 3 * alt e mu n l k) := by
  induction l, k using alt.induct with
  | case1 k => simp [alt]
  | case2 k =>
    have hp := OrderedRing.mul_nonneg (he k) (Std.le_of_lt (hm (n-k)))
    simp only [alt]
    grind
  | case3 l k ih =>
    have hi := ih (by omega) (by omega)
    have hmp := Std.le_of_lt (hm (n-k-1))
    have hm' := hr (n-k-1)
    have hidx : n-k-1+1 = n-k := by omega
    rw [hidx] at hm'
    have h1 := OrderedRing.mul_le_mul_of_nonneg_right (hc k hk) hmp
    have h2 := OrderedRing.mul_le_mul_of_nonneg_left hm' (he k)
    have h3 := OrderedRing.mul_nonneg (he k) (Std.le_of_lt (hm (n-k)))
    simp only [alt]
    grind

-- Algebraic moment of the monic product, as the alternating elementary-
-- symmetric expansion.  In the application mu_j is the arcsine moment.
def moment (xs : List R) (mu : Nat → R) : R :=
  mu xs.length - xs.sum * mu (xs.length-1) + alt (es xs) mu xs.length (xs.length-1) 2

-- All-order sharp bound, including equality tail rigidity. The stated moment
-- assumptions are exactly the elementary arcsine recurrence and positivity.
theorem sharp_moment (xs : List R) (mu : Nat → R)
    (h : ∀ x ∈ xs, 0 ≤ x) (hn : 1 ≤ xs.length)
    (hm : ∀ j, 0 < mu j) (hr : ∀ j, mu j ≤ 2 * mu (j+1))
    (hrec : (2*(xs.length:R)) * mu xs.length =
      (2*(xs.length:R)-1) * mu (xs.length-1))
    (hz : moment xs mu = 0) :
    2*(xs.length:R)-1 ≤ (2*(xs.length:R))*xs.sum := by
  have hnR : (1:R) ≤ (xs.length:R) := by
    have h := OrderedRing.natCast_le_natCast_of_le (R := R) 1 xs.length hn
    grind
  by_cases hs : xs.sum ≤ 1
  · have hb := alt_bound (es xs) mu xs.length (xs.length-1) 2
      (es_nonneg xs h) hm hr (es_tail_ratio xs h hs) (by omega) (by omega)
    have hmu : mu xs.length ≤ xs.sum * mu (xs.length-1) := by
      unfold moment at hz
      grind
    have hpos : 0 ≤ 2*(xs.length:R) := by grind
    have hmul := OrderedRing.mul_le_mul_of_nonneg_left hmu hpos
    apply Classical.byContradiction
    intro hbad
    have hstrict : (2*(xs.length:R))*xs.sum < 2*(xs.length:R)-1 := by grind
    have hcontra := OrderedRing.mul_lt_mul_of_pos_right hstrict (hm (xs.length-1))
    grind
  · have hnneg : 0 ≤ 2*(xs.length:R) := by grind
    have hmul := OrderedRing.mul_le_mul_of_nonneg_left (show 1 ≤ xs.sum by grind) hnneg
    grind

-- At equality (n>=2) e_2 vanishes, and near equality this tail estimate gives
-- a quantitative control on the product of every pair of shifted roots.
theorem rigidity (xs : List R) (mu : Nat → R)
    (h : ∀ x ∈ xs, 0 ≤ x) (hn : 2 ≤ xs.length)
    (hm : ∀ j, 0 < mu j) (hr : ∀ j, mu j ≤ 2 * mu (j+1))
    (hs : xs.sum ≤ 1) (hz : moment xs mu = 0) :
    es xs 2 * mu (xs.length-2) ≤ 3*(xs.sum*mu (xs.length-1)-mu xs.length) := by
  have hb := alt_bound (es xs) mu xs.length (xs.length-1) 2
    (es_nonneg xs h) hm hr (es_tail_ratio xs h hs) (by omega) (by omega)
  have hb' := hb.2 (by omega)
  unfold moment at hz
  grind

theorem equality_es2 (xs : List R) (mu : Nat → R)
    (h : ∀ x ∈ xs, 0 ≤ x) (hn : 2 ≤ xs.length)
    (hm : ∀ j, 0 < mu j) (hr : ∀ j, mu j ≤ 2 * mu (j+1))
    (hrec : (2*(xs.length:R))*mu xs.length =
      (2*(xs.length:R)-1)*mu (xs.length-1))
    (hz : moment xs mu = 0)
    (heq : (2*(xs.length:R))*xs.sum = 2*(xs.length:R)-1) : es xs 2 = 0 := by
  have hnR : (2:R) ≤ (xs.length:R) := by
    have h := OrderedRing.natCast_le_natCast_of_le (R := R) 2 xs.length hn
    grind
  have hnpos : 0 < 2*(xs.length:R) := by grind
  have hs : xs.sum ≤ 1 := by
    apply Classical.byContradiction
    intro hb
    have hlt : 1 < xs.sum := by grind
    have hm := OrderedRing.mul_lt_mul_of_pos_left hlt hnpos
    grind
  have hr0 := rigidity xs mu h hn hm hr hs hz
  have he2 := es_nonneg xs h 2
  have heq0 : mu xs.length = xs.sum * mu (xs.length-1) := by
    apply Classical.byContradiction
    intro hn
    by_cases hlt : mu xs.length < xs.sum * mu (xs.length-1)
    · have hlt' := OrderedRing.mul_lt_mul_of_pos_left hlt hnpos
      grind
    · have hgt : xs.sum * mu (xs.length-1) < mu xs.length := by grind
      have hlt' := OrderedRing.mul_lt_mul_of_pos_left hgt hnpos
      grind
  apply Classical.byContradiction
  intro hne
  have hpos : 0 < es xs 2 := by grind
  have hmul := OrderedRing.mul_pos hpos (hm (xs.length-2))
  grind

-- Equality in the bound implies that at most one shifted root is nonzero.
theorem sum_zero_all_zero (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x)
    (hz : xs.sum = 0) : ∀ x ∈ xs, x = 0 := by
  induction xs with
  | nil => simp
  | cons x ys ih =>
    have hx := h x (by simp)
    have hy : ∀ y ∈ ys, 0 ≤ y := fun y hy => h y (by simp [hy])
    have hsum := sum_nonneg ys hy
    simp only [List.sum_cons] at hz
    have hx0 : x = 0 := by grind
    have hy0 : ys.sum = 0 := by grind
    intro y hy'
    rcases List.mem_cons.mp hy' with heq | hm
    · grind
    · exact ih hy hy0 y hm

theorem es2_zero_pairwise (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x)
    (hz : es xs 2 = 0) : xs.Pairwise (fun x y => x = 0 ∨ y = 0) := by
  induction xs with
  | nil => simp
  | cons x ys ih =>
    have hx := h x (by simp)
    have hy : ∀ y ∈ ys, 0 ≤ y := fun y hy => h y (by simp [hy])
    have he := es_nonneg ys hy 2
    have hs := sum_nonneg ys hy
    have hp := OrderedRing.mul_nonneg hx hs
    simp only [es,es_one] at hz
    have hey : es ys 2 = 0 := by grind
    have hp0 : x * ys.sum = 0 := by grind
    apply List.pairwise_cons.mpr
    refine ⟨?_, ih hy hey⟩
    intro y hm
    by_cases hx0 : x = 0
    · exact Or.inl hx0
    · have hsy0 : ys.sum = 0 := by
        by_cases hsy : ys.sum = 0
        · exact hsy
        · have hxpos : 0 < x := by grind
          have hspos : 0 < ys.sum := by grind
          have hpp := OrderedRing.mul_pos hxpos hspos
          grind
      exact Or.inr (sum_zero_all_zero ys hy hsy0 y hm)

-- Scaled version of the Chebyshev/Vieta coefficient bound (no division).
theorem first_bound (n S : R) (h : 2*n-1 ≤ 2*n*S) :
    n*(2*n-4*S) ≤ 2*(n-1)*(n-1) := by grind

theorem first_equality (n S : R) (h : n*(2*n-4*S) = 2*(n-1)*(n-1)) :
    2*n*S = 2*n-1 := by grind

-- The positive arcsine moment sequence satisfies this one-step recurrence.
-- Here the recurrence alone, together with mu_0>0, gives all sign/ratio
-- assumptions used above (no division is needed).
theorem recurrence_properties (mu : Nat → R) (h0 : 0 < mu 0)
    (hr : ∀ j : Nat, (2*((j+1:Nat):R))*mu (j+1) =
      (2*((j+1:Nat):R)-1)*mu j) :
    (∀ j, 0 < mu j) ∧ (∀ j, mu j ≤ 2*mu (j+1)) := by
  have hpos : ∀ j, 0 < mu j := by
    intro j
    induction j with
    | zero => exact h0
    | succ j ih =>
      have hn : (1:R) ≤ ((j+1:Nat):R) := by
        have hcast := OrderedRing.natCast_le_natCast_of_le (R := R) 1 (j+1) (by omega)
        grind
      have hp1 : 0 < 2*((j+1:Nat):R)-1 := by grind
      have hp2 : 0 ≤ 2*((j+1:Nat):R) := by grind
      have hp3 := OrderedRing.mul_pos hp1 ih
      have hrec := hr j
      apply Classical.byContradiction
      intro hbad
      have hle : mu (j+1) ≤ 0 := by grind
      have hmul := OrderedRing.mul_le_mul_of_nonneg_left hle hp2
      grind
  refine ⟨hpos, ?_⟩
  intro j
  have hn : (1:R) ≤ ((j+1:Nat):R) := by
    have hcast := OrderedRing.natCast_le_natCast_of_le (R := R) 1 (j+1) (by omega)
    grind
  have hnpos : 0 < 2*((j+1:Nat):R) := by grind
  have hle : 2*((j+1:Nat):R) ≤ 2*(2*((j+1:Nat):R)-1) := by grind
  have hp := OrderedRing.mul_le_mul_of_nonneg_right hle (Std.le_of_lt (hpos j))
  have hrec := hr j
  apply Classical.byContradiction
  intro hbad
  have hlt : 2*mu (j+1) < mu j := by grind
  have hm := OrderedRing.mul_lt_mul_of_pos_left hlt hnpos
  grind

-- Combined all-degree coefficient theorem for the shifted-root/arcsine model.
-- Vieta gives c = 2N-4 sum(xs), after normalizing the leading coefficient.
theorem coefficient_bound (xs : List R) (mu : Nat → R) (c : R)
    (h : ∀ x ∈ xs, 0 ≤ x) (hn : 2 ≤ xs.length)
    (h0 : 0 < mu 0)
    (hr : ∀ j : Nat, (2*((j+1:Nat):R))*mu (j+1) =
      (2*((j+1:Nat):R)-1)*mu j)
    (hz : moment xs mu = 0) (hc : c = 2*(xs.length:R)-4*xs.sum) :
    (xs.length:R)*c ≤ 2*((xs.length:R)-1)*((xs.length:R)-1) ∧
    ((xs.length:R)*c = 2*((xs.length:R)-1)*((xs.length:R)-1) →
      xs.Pairwise (fun x y => x = 0 ∨ y = 0)) := by
  have hp := recurrence_properties mu h0 hr
  have hrec := hr (xs.length-1)
  have hn1 : xs.length-1+1 = xs.length := by omega
  rw [hn1] at hrec
  have hb := sharp_moment xs mu h (by omega) hp.1 hp.2 hrec hz
  have hcb := first_bound (xs.length:R) xs.sum hb
  rw [hc]
  refine ⟨hcb, ?_⟩
  intro heq
  have he := first_equality (xs.length:R) xs.sum heq
  exact es2_zero_pairwise xs h (equality_es2 xs mu h hn hp.1 hp.2 hrec hz he)

#print axioms es_ratio
#print axioms es_tail_ratio
#print axioms alt_bound
#print axioms sharp_moment
#print axioms rigidity
#print axioms equality_es2
#print axioms es2_zero_pairwise
#print axioms first_bound
#print axioms first_equality
#print axioms recurrence_properties
#print axioms coefficient_bound

end DivisorFirst61
