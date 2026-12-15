import Std.Tactic

universe u

/-- Minimal algebraic interface for the three-increment argument;
    every integral domain of characteristic different from two supplies
    an instance. -/
class ThreeSliceCore (K : Type u) extends Add K, Mul K, Neg K, Zero K, OfNat K 2 where
  add_eq_zero : ∀ a b : K, a + b = 0 → a = -b
  add_neg_self : ∀ a : K, a + -a = 0
  zero_add : ∀ a : K, 0 + a = a
  mul_assoc : ∀ a b c : K, (a * b) * c = a * (b * c)
  mul_comm : ∀ a b : K, a * b = b * a
  mul_neg : ∀ a b : K, a * (-b) = -(a * b)
  mul_zero : ∀ a : K, a * 0 = 0
  mul_left_cancel : ∀ a b c : K, a ≠ 0 → a * b = a * c → b = c
  mul_eq_zero : ∀ a b : K, a * b = 0 → a = 0 ∨ b = 0
  two_mul : ∀ a : K, (2 : K) * a = a + a

instance : ThreeSliceCore Int where
  toAdd := inferInstance
  toMul := inferInstance
  toNeg := inferInstance
  toZero := inferInstance
  toOfNat := inferInstance
  add_eq_zero := by intro a b h; omega
  add_neg_self := by intro a; omega
  zero_add := Int.zero_add
  mul_assoc := Int.mul_assoc
  mul_comm := Int.mul_comm
  mul_neg := Int.mul_neg
  mul_zero := Int.mul_zero
  mul_left_cancel := by
    intro a b c ha hab
    have hsub : a * b - a * c = 0 := by omega
    have hmul : a * (b - c) = 0 := by
      simpa [Int.mul_add, Int.mul_neg, Int.sub_eq_add_neg] using hsub
    rcases Int.mul_eq_zero.mp hmul with hzero | hzero
    · exact False.elim (ha hzero)
    · omega
  mul_eq_zero := by intro a b h; exact Int.mul_eq_zero.mp h
  two_mul := Int.two_mul

/-- Three nonzero coordinate increments cannot satisfy all three
    mixed-difference cancellation identities unless all companion
    increments vanish. -/
theorem three_slice_increment_zero
    {K : Type u} [ThreeSliceCore K] (h2 : (2 : K) ≠ 0)
    {a b c u v w : K}
    (ha : a ≠ 0) (hb : b ≠ 0) (hc : c ≠ 0)
    (h₁ : a * v + b * u = 0)
    (h₂ : a * w + c * u = 0)
    (h₃ : b * w + c * v = 0) :
    u = 0 ∧ v = 0 ∧ w = 0 := by
  have h₁' : a * v = -(b * u) := ThreeSliceCore.add_eq_zero _ _ h₁
  have h₂' : a * w = -(c * u) := ThreeSliceCore.add_eq_zero _ _ h₂
  have h₃' : b * w = -(c * v) := ThreeSliceCore.add_eq_zero _ _ h₃
  have h1c : c * (a * v) = -(c * (b * u)) := by
    calc
      c * (a * v) = c * (-(b * u)) := congrArg (fun t : K => c * t) h₁'
      _ = -(c * (b * u)) := ThreeSliceCore.mul_neg _ _
  have h2b : b * (a * w) = -(b * (c * u)) := by
    calc
      b * (a * w) = b * (-(c * u)) := congrArg (fun t : K => b * t) h₂'
      _ = -(b * (c * u)) := ThreeSliceCore.mul_neg _ _
  have hcommon : c * (b * u) = b * (c * u) := by
    calc
      c * (b * u) = (c * b) * u := (ThreeSliceCore.mul_assoc _ _ _).symm
      _ = (b * c) * u := by rw [ThreeSliceCore.mul_comm c b]
      _ = b * (c * u) := ThreeSliceCore.mul_assoc _ _ _
  have hcross : a * (c * v) = a * (b * w) := by
    calc
      a * (c * v) = c * (a * v) := by
        calc
          a * (c * v) = (a * c) * v := (ThreeSliceCore.mul_assoc _ _ _).symm
          _ = (c * a) * v := by rw [ThreeSliceCore.mul_comm a c]
          _ = c * (a * v) := ThreeSliceCore.mul_assoc _ _ _
      _ = -(c * (b * u)) := h1c
      _ = -(b * (c * u)) := by rw [hcommon]
      _ = b * (a * w) := h2b.symm
      _ = a * (b * w) := by
        calc
          b * (a * w) = (b * a) * w := (ThreeSliceCore.mul_assoc _ _ _).symm
          _ = (a * b) * w := by rw [ThreeSliceCore.mul_comm b a]
          _ = a * (b * w) := ThreeSliceCore.mul_assoc _ _ _
  have hbw : c * v = b * w := ThreeSliceCore.mul_left_cancel _ _ _ ha hcross
  have hcvneg : c * v = -(c * v) := by
    calc
      c * v = b * w := hbw
      _ = -(c * v) := h₃'
  have hcvsum : c * v + c * v = 0 := by
    calc
      c * v + c * v = c * v + -(c * v) := congrArg (fun t : K => c * v + t) hcvneg
      _ = 0 := ThreeSliceCore.add_neg_self _
  have h2cv : (2 : K) * (c * v) = 0 := by
    calc
      (2 : K) * (c * v) = c * v + c * v := ThreeSliceCore.two_mul _
      _ = 0 := hcvsum
  have hcv : c * v = 0 := by
    rcases ThreeSliceCore.mul_eq_zero _ _ h2cv with hz | hz
    · exact False.elim (h2 hz)
    · exact hz
  have hv : v = 0 := (ThreeSliceCore.mul_eq_zero _ _ hcv).resolve_left hc
  have hbwzero : b * w = 0 := by
    calc
      b * w = c * v := hbw.symm
      _ = c * 0 := by rw [hv]
      _ = 0 := ThreeSliceCore.mul_zero _
  have hw : w = 0 := (ThreeSliceCore.mul_eq_zero _ _ hbwzero).resolve_left hb
  have hAw : a * w = 0 := by rw [hw]; exact ThreeSliceCore.mul_zero _
  have hcu : c * u = 0 := by
    have hz : a * w + c * u = 0 := h₂
    rw [hAw] at hz
    rw [ThreeSliceCore.zero_add] at hz
    exact hz
  have hu : u = 0 := (ThreeSliceCore.mul_eq_zero _ _ hcu).resolve_left hc
  exact ⟨hu, hv, hw⟩

/-- Four zero products in an additive two-coordinate rectangle force
    the mixed-difference identity. -/
theorem mixed_diff_zero_int
    (a0 a1 b0 b1 r d0 d1 e0 e1 s : Int)
    (h00 : (a0 + b0 + r) * (d0 + e0 + s) = 0)
    (h10 : (a1 + b0 + r) * (d1 + e0 + s) = 0)
    (h01 : (a0 + b1 + r) * (d0 + e1 + s) = 0)
    (h11 : (a1 + b1 + r) * (d1 + e1 + s) = 0) :
    (a1 - a0) * (e1 - e0) + (b1 - b0) * (d1 - d0) = 0 := by
  have hpoly :
      (a1 + b1 + r) * (d1 + e1 + s) + (a0 + b0 + r) * (d0 + e0 + s) -
        (a1 + b0 + r) * (d1 + e0 + s) - (a0 + b1 + r) * (d0 + e1 + s) =
        (a1 - a0) * (e1 - e0) + (b1 - b0) * (d1 - d0) := by
    simp only [Int.mul_add, Int.add_mul, Int.sub_eq_add_neg, Int.mul_neg, Int.neg_mul]
    omega
  rw [h11, h00, h10, h01] at hpoly
  omega

/-- If two functions are additive across four independent coordinates,
    their pointwise product cannot vanish everywhere while the second
    function is nonzero if the first varies in three coordinates.

    This is the three-coordinate obstruction used to generalize the
    complementary two-slice argument. The fourth coordinate is an
    arbitrary residual term. For rational-valued functions on a finite
    domain, clearing a common denominator reduces to this integer case. -/
theorem three_additive_axes_forbidden
    {X Y Z W : Type}
    (A : X → Int) (B : Y → Int) (C : Z → Int) (R : W → Int)
    (D : X → Int) (E : Y → Int) (H : Z → Int) (S : W → Int)
    (hA : ∃ x x', A x ≠ A x')
    (hB : ∃ y y', B y ≠ B y')
    (hC : ∃ z z', C z ≠ C z')
    (hprod : ∀ x y z w,
      (A x + B y + C z + R w) * (D x + E y + H z + S w) = 0)
    (hG : ∃ x y z w, D x + E y + H z + S w ≠ 0) : False := by
  obtain ⟨x0, x1, hx⟩ := hA
  obtain ⟨y0, y1, hy⟩ := hB
  obtain ⟨z0, z1, hz⟩ := hC
  obtain ⟨xg, yg, zg, wg, hnonzero⟩ := hG
  have ha : A x1 - A x0 ≠ 0 := by omega
  have hb : B y1 - B y0 ≠ 0 := by omega
  have hc : C z1 - C z0 ≠ 0 := by omega
  have hAB : (A x1 - A x0) * (E y1 - E y0) +
      (B y1 - B y0) * (D x1 - D x0) = 0 := by
    apply mixed_diff_zero_int (r := C z0 + R wg) (s := H z0 + S wg)
    · simpa [Int.add_assoc] using hprod x0 y0 z0 wg
    · simpa [Int.add_assoc] using hprod x1 y0 z0 wg
    · simpa [Int.add_assoc] using hprod x0 y1 z0 wg
    · simpa [Int.add_assoc] using hprod x1 y1 z0 wg
  have hAC : (A x1 - A x0) * (H z1 - H z0) +
      (C z1 - C z0) * (D x1 - D x0) = 0 := by
    apply mixed_diff_zero_int (r := B y0 + R wg) (s := E y0 + S wg)
    · simpa [Int.add_assoc, Int.add_comm, Int.add_left_comm] using hprod x0 y0 z0 wg
    · simpa [Int.add_assoc, Int.add_comm, Int.add_left_comm] using hprod x1 y0 z0 wg
    · simpa [Int.add_assoc, Int.add_comm, Int.add_left_comm] using hprod x0 y0 z1 wg
    · simpa [Int.add_assoc, Int.add_comm, Int.add_left_comm] using hprod x1 y0 z1 wg
  have hBC : (B y1 - B y0) * (H z1 - H z0) +
      (C z1 - C z0) * (E y1 - E y0) = 0 := by
    apply mixed_diff_zero_int (r := A x0 + R wg) (s := D x0 + S wg)
    · simpa [Int.add_assoc, Int.add_comm, Int.add_left_comm] using hprod x0 y0 z0 wg
    · simpa [Int.add_assoc, Int.add_comm, Int.add_left_comm] using hprod x0 y1 z0 wg
    · simpa [Int.add_assoc, Int.add_comm, Int.add_left_comm] using hprod x0 y0 z1 wg
    · simpa [Int.add_assoc, Int.add_comm, Int.add_left_comm] using hprod x0 y1 z1 wg
  have hinc := three_slice_increment_zero (K := Int) (by omega) ha hb hc hAB hAC hBC
  have hDxEq : ∀ x x', A x ≠ A x' → D x = D x' := by
    intro x x' hxx
    have hABx : (A x' - A x) * (E y1 - E y0) +
        (B y1 - B y0) * (D x' - D x) = 0 := by
      apply mixed_diff_zero_int (r := C z0 + R wg) (s := H z0 + S wg)
      · simpa [Int.add_assoc] using hprod x y0 z0 wg
      · simpa [Int.add_assoc] using hprod x' y0 z0 wg
      · simpa [Int.add_assoc] using hprod x y1 z0 wg
      · simpa [Int.add_assoc] using hprod x' y1 z0 wg
    have hACx : (A x' - A x) * (H z1 - H z0) +
        (C z1 - C z0) * (D x' - D x) = 0 := by
      apply mixed_diff_zero_int (r := B y0 + R wg) (s := E y0 + S wg)
      · simpa [Int.add_assoc, Int.add_comm, Int.add_left_comm] using hprod x y0 z0 wg
      · simpa [Int.add_assoc, Int.add_comm, Int.add_left_comm] using hprod x' y0 z0 wg
      · simpa [Int.add_assoc, Int.add_comm, Int.add_left_comm] using hprod x y0 z1 wg
      · simpa [Int.add_assoc, Int.add_comm, Int.add_left_comm] using hprod x' y0 z1 wg
    have hincx := three_slice_increment_zero (K := Int) (by omega)
      (by omega) hb hc hABx hACx hBC
    have hdiff : D x' - D x = 0 := hincx.1
    omega
  have hDconst : ∀ x x', D x = D x' := by
    intro x x'
    by_cases hEq : A x = A x'
    · by_cases hx0 : A x = A x0
      · have hleft := hDxEq x x1 (by omega)
        have hright := hDxEq x' x1 (by omega)
        omega
      · have hleft := hDxEq x x0 hx0
        have hright := hDxEq x' x0 (by omega)
        omega
    · exact hDxEq x x' hEq
  have hconst : D xg = D x0 := hDconst xg x0
  have hbase : (A x0 + B yg + C zg + R wg) *
      (D x0 + E yg + H zg + S wg) = 0 := hprod x0 yg zg wg
  have hother : (A x1 + B yg + C zg + R wg) *
      (D x0 + E yg + H zg + S wg) = 0 := by
    have h := hprod x1 yg zg wg
    rw [hDconst x1 x0] at h
    exact h
  have hfactor : (A x1 - A x0) * (D x0 + E yg + H zg + S wg) = 0 := by
    have hpoly : (A x1 + (B yg + C zg + R wg)) *
          (D x0 + E yg + H zg + S wg) -
        (A x0 + (B yg + C zg + R wg)) *
          (D x0 + E yg + H zg + S wg) =
        (A x1 - A x0) * (D x0 + E yg + H zg + S wg) := by
      simp only [Int.add_mul, Int.sub_eq_add_neg, Int.neg_mul]
      omega
    have h0 : (A x0 + (B yg + C zg + R wg)) *
        (D x0 + E yg + H zg + S wg) = 0 := by
      simpa [Int.add_assoc] using hbase
    have h1 : (A x1 + (B yg + C zg + R wg)) *
        (D x0 + E yg + H zg + S wg) = 0 := by
      simpa [Int.add_assoc] using hother
    rw [h1, h0] at hpoly
    omega
  have hval : D x0 + E yg + H zg + S wg = 0 := by
    rcases Int.mul_eq_zero.mp hfactor with hzero | hzero
    · exact False.elim (ha hzero)
    · exact hzero
  have hGzero : D xg + E yg + H zg + S wg = 0 := by
    rw [hconst]
    exact hval
  exact hnonzero hGzero

#print axioms three_slice_increment_zero
#print axioms mixed_diff_zero_int
#print axioms three_additive_axes_forbidden
