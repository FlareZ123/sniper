import Std

-- Polynomial cancellation (a commutative-ring polynomial identity).
theorem fourPoint (a b c d t : Int) :
  (a*a+t*a*c+c*c) - (a*a+t*a*d+d*d) -
  (b*b+t*b*c+c*c) + (b*b+t*b*d+d*d) = t*(a-b)*(c-d) := by
  grind

-- Equal-size finite spaces have the equality-from-inclusion property.
-- This abstracts only that finite cardinality step; product closure is derived.
theorem normalizedProductClosure {K : Type} (mul : K → K → K) (one : K)
    (A B C : K → Prop) (ha : A one) (hb : B one)
    (hl : ∀ x, mul one x = x) (hr : ∀ x, mul x one = x)
    (hp : ∀ x y, A x → B y → C (mul x y))
    (ea : (∀ x, A x → C x) → ∀ x, C x → A x)
    (eb : (∀ x, B x → C x) → ∀ x, C x → B x) :
    C one ∧ (∀ x, A x ↔ C x) ∧ (∀ x, B x ↔ C x) ∧
    (∀ x y, C x → C y → C (mul x y)) := by
  have ac : ∀ x, A x → C x := by
    intro x h
    simpa [hr] using hp x one h hb
  have bc : ∀ x, B x → C x := by
    intro x h
    simpa [hl] using hp one x ha h
  exact ⟨ac one ha, fun x => ⟨ac x, ea ac x⟩,
    fun x => ⟨bc x, eb bc x⟩,
    fun x y hx hy => hp x y (ea ac x hx) (eb bc y hy)⟩

-- A proper positive divisor of d is at most d/2; in particular a
-- stabilizer subfield of dimension at least d-1 is the whole dimension.
theorem nearFullDivisor (d e : Nat) (hd : 3 ≤ d) (he : d-1 ≤ e)
    (hdiv : e ∣ d) : e = d := by
  obtain ⟨k, hk⟩ := hdiv
  have ep : 0 < e := by omega
  cases k with
  | zero => simp at hk; omega
  | succ k =>
    cases k with
    | zero => simpa using hk.symm
    | succ k =>
      have h2 : e*2 ≤ e*(k+1+1) := Nat.mul_le_mul_left e (by omega)
      omega

-- A power difference pays two units for each missing affine rank.
theorem powGap (q i j : Nat) (hq : 3 ≤ q) (hij : i ≤ j) :
    q^i + 2*(j-i) ≤ q^j := by
  induction j with
  | zero =>
    have h : i = 0 := by omega
    subst i
    simp
  | succ j ih =>
    by_cases h : i = j+1
    · simp [h]
    have h' : i ≤ j := by omega
    have H := ih h'
    have hp : 0 < q^j := Nat.pow_pos (by omega)
    have H2 : q^j * 3 ≤ q^j * q := Nat.mul_le_mul_left _ hq
    rw [Nat.pow_succ]
    omega

-- Improved rank-gap estimate when the larger exponent is at least two.
theorem powGapStrong (q i j : Nat) (hq : 3 ≤ q) (hj : 2 ≤ j) (hij : i < j) :
    q^i + 2*(j-i)+1 ≤ q^j := by
  have h0 := powGap q i (j-1) hq (by omega)
  have he : j = (j-1)+1 := by omega
  have hp : 1 ≤ q^(j-1) := Nat.succ_le_of_lt (Nat.pow_pos (by omega))
  have hpos : 1 ≤ j-1 := by omega
  have hpp : q ≤ q^(j-1) := by
    have h := Nat.pow_le_pow_right (by omega : 0 < q) hpos
    simpa using h
  have H2 : q^(j-1) * 3 ≤ q^(j-1) * q := Nat.mul_le_mul_left _ hq
  have hjp : q^j = q^(j-1)*q := by
    calc
      q^j = q^((j-1)+1) := by rw [show (j-1)+1=j by omega]
      _ = q^(j-1)*q := Nat.pow_succ _ _
  omega

-- Number of points in the sharp lower-bound family, and the extension degree
-- is not divisible by the prescribed subspace dimension.
theorem sharpExtension (d : Nat) (hd : 2 ≤ d) :
    2*d < (d-1)*(2*d+1) ∧ ¬ d ∣ (d-1)*(2*d+1) := by
  constructor
  · have h1 : 1 ≤ d-1 := by omega
    have h := Nat.mul_le_mul_right (2*d+1) h1
    simp at h
    omega
  · intro h
    have he : d-1+1=d := by omega
    have ht : 2*d-1+1=2*d := by omega
    have h1 : (d-1)*(2*d+1)+1 = d*(2*d-1) := by
      have hA : (d-1)*(2*d+1)+1 = (d-1)*(2*d) + d := by
        rw [Nat.mul_add]
        omega
      have hB : d*(2*d-1) + d = d*(2*d) := by
        rw [← Nat.mul_succ]; congr 1
      have hC : (d-1)*(2*d) + 2*d = d*(2*d) := by
        rw [← Nat.succ_mul]; congr 1
      omega
    have h2 : d ∣ d*(2*d-1) := ⟨2*d-1, rfl⟩
    have h3 := Nat.dvd_sub h2 h
    have h4 : d*(2*d-1) - (d-1)*(2*d+1) = 1 := by omega
    rw [h4] at h3
    have := Nat.le_of_dvd (by decide : 0 < 1) h3
    omega

#print axioms fourPoint
#print axioms normalizedProductClosure
#print axioms nearFullDivisor
#print axioms powGap
#print axioms powGapStrong
#print axioms sharpExtension
