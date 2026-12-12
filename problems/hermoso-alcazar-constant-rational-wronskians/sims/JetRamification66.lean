import Std

set_option maxHeartbeats 1000000

namespace JetRamification66

/-- Points in one column of a row-major interval differ by a multiple of M.
An interval of w <= l*M cannot contain points l or more rows apart. -/
theorem column_capacity (p w M l r s c : Nat)
    (hw : w <= l * M)
    (ha : p <= r * M + c)
    (hb : s * M + c < p + w)
    (hrs : r + l <= s) : False := by
  have h := Nat.mul_le_mul_right M hrs
  rw [Nat.add_mul] at h
  omega

/-- A residue class of a length q*M+r interval has q or q+1 elements.
Here a is the first point in its residue class at or after p, and h is the
number before the exclusive endpoint.  The endpoint conditions also handle h=0. -/
theorem residue_count (p M q r a h : Nat)
    (hp : p <= a) (ha : a < p + M) (hr : r < M)
    (hstop : p + q*M + r <= a + h*M)
    (hlast : 0 < h -> a + (h-1)*M < p + q*M + r) :
    q <= h ∧ h <= q+1 := by
  constructor
  · by_cases hn : q <= h
    · exact hn
    · have hh : h+1 <= q := by omega
      have hmul := Nat.mul_le_mul_right M hh
      rw [Nat.add_mul, Nat.one_mul] at hmul
      omega
  · by_cases hn : h <= q+1
    · exact hn
    · have hh : q+1 <= h-1 := by omega
      have hmul := Nat.mul_le_mul_right M hh
      rw [Nat.add_mul, Nat.one_mul] at hmul
      have hp' := hlast (by omega)
      omega

/-- Total size identifies the number of tall columns. -/
theorem sum_column_heights (q : Nat) (xs : List Nat)
    (hx : ∀ x ∈ xs, x=q ∨ x=q+1) :
    xs.sum = xs.length*q + xs.count (q+1) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx0 := hx x (by simp)
    have hxt : ∀ y ∈ xs, y=q ∨ y=q+1 := by
      intro y hy
      exact hx y (by simp [hy])
    have hi := ih hxt
    rcases hx0 with h|h
    · subst x
      simp [List.sum_cons, Nat.succ_ne_self, hi, Nat.add_mul]
      omega
    · subst x
      simp [List.sum_cons, hi, Nat.add_mul]
      omega

/-- The extra tall columns are exactly the remainder. -/
theorem tall_columns (q M r : Nat) (xs : List Nat)
    (hx : ∀ x ∈ xs, x=q ∨ x=q+1)
    (hl : xs.length=M) (hs : xs.sum=q*M+r) :
    xs.count (q+1)=r := by
  have h := sum_column_heights q xs hx
  rw [hl, hs, Nat.mul_comm M q] at h
  omega

/-- The column-rank filling is weakly increasing across rows, since the top
row of a skew column weakly decreases from left to right. -/
theorem weak_row (r topL topR : Nat) (ht : topR<=topL) :
    r-topL+1 <= r-topR+1 := by omega

/-- Every label >=2 has a predecessor directly above, with label one less. -/
theorem predecessor (r top label : Nat)
    (hr : top<=r) (he : label=r-top+1) (hl : 2<=label) :
    top<=r-1 ∧ (r-1)-top+1=label-1 := by omega

/-- Pluecker discriminant for degree-four Wronskians. The cleared quadratic
3*x^2-a2*x-a0*a4+a1*a3/4=0 has discriminant a2^2+12*a0*a4-3*a1*a3. -/
theorem discriminant_identity (a0 a1 a2 a3 a4 x : Int) :
    (6*x-a2)*(6*x-a2) - (a2*a2 + 12*a0*a4 - 3*a1*a3) =
      3*(12*x*x - 4*a2*x - 4*a0*a4 + a1*a3) := by
  grind

/-- The discriminant of the quartic is invariant under translation t -> t+b. -/
theorem translation_discriminant (a0 a1 a2 a3 a4 b : Int) :
    let c0 := a0+a1*b+a2*b*b+a3*b*b*b+a4*b*b*b*b
    let c1 := a1+2*a2*b+3*a3*b*b+4*a4*b*b*b
    let c2 := a2+3*a3*b+6*a4*b*b
    let c3 := a3+4*a4*b
    c2*c2 + 12*c0*a4 - 3*c1*c3 = a2*a2 + 12*a0*a4 - 3*a1*a3 := by
  grind

#print axioms column_capacity
#print axioms residue_count
#print axioms sum_column_heights
#print axioms tall_columns
#print axioms weak_row
#print axioms predecessor
#print axioms discriminant_identity
#print axioms translation_discriminant

end JetRamification66
