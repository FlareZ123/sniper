import Std

namespace FirstWrap

/-- Canonical residue of a two-generated numerical monoid. -/
def remaining (m b B : Nat) : Nat := (m-1-B)/b

theorem remaining_le (m b B : Nat) : remaining m b B <= remaining m b 0 := by
  unfold remaining
  exact Nat.div_le_div_right (by omega)

theorem before_wrap_remaining (m b B : Nat) (hb : b > 0) (h : B+b<m) :
    remaining m b B = remaining m b (B+b) + 1 := by
  unfold remaining
  have hsplit : m-1-B = (m-1-(B+b))+b := by omega
  rw [hsplit, Nat.add_div_right _ hb]

theorem at_wrap_remaining (m b B : Nat) (_hb : b > 0) (hB : B<m)
    (h : m<=B+b) : remaining m b B=0 := by
  unfold remaining
  exact Nat.div_eq_of_lt (by omega)

/-- The nonnegative canonical coordinate after each step; a wrap adds w. -/
def step (m w b d : Nat) (p : Nat × Nat) : Nat × Nat :=
  if p.2+b<m then (p.1-d,p.2+b) else (p.1+w-d,p.2+b-m)

def Safe (m b d : Nat) (p : Nat × Nat) : Prop :=
  p.2<m ∧ d * remaining m b p.2 <= p.1

/-- The invariant proves all future memberships once a start reaches the
first-wrap threshold.  In each step the true (integer) coordinate stays
nonnegative, so the natural subtraction in step is exact. -/
theorem safe_step (m w b d : Nat) (hb : 0<b) (hbm : b<m)
    (_hd : 0<d) (hw : d * (remaining m b 0 + 1) <= w)
    (p : Nat × Nat) (hp : Safe m b d p) :
    (if p.2+b<m then d<=p.1 else d<=p.1+w) ∧ Safe m b d (step m w b d p) := by
  rcases p with ⟨A,B⟩
  rcases hp with ⟨hB,hA⟩
  unfold step Safe at *
  simp only at *
  split
  · rename_i h
    have he := before_wrap_remaining m b B hb h
    rw [he, Nat.mul_add, Nat.mul_one] at hA
    exact ⟨by omega, h, by dsimp; omega⟩
  · rename_i h
    have H := Nat.mul_le_mul_left d (remaining_le m b (B+b-m))
    rw [Nat.mul_add, Nat.mul_one] at hw
    exact ⟨by omega, by omega, by dsimp; omega⟩

/-- No-wrap factorization count is sharp once every heavy term costs d and
  every light term consumes L>m/2 residues. This arithmetic upper bound
  excludes all carries. -/
theorem count_carry_bound (m w d L A B c H J : Nat)
    (hd : d>0) (hL : L>0) (hLm : m<2*L) (hB : B<m)
    (hw : 2*d<=w)
    (ha : d*H+w*c<=A) (hb : L*J<=B+m*c) :
    H+J <= A/d + (if L<=B then 1 else 0) := by
  have hdw : d*2<=w := by omega
  have hc := Nat.mul_le_mul_right c hdw
  rw [Nat.mul_assoc] at hc
  have hh : d*(H+2*c)<=A := by rw [Nat.mul_add]; omega
  have hdiv : H+2*c<=A/d := (Nat.le_div_iff_mul_le hd).2 (by simpa [Nat.mul_comm] using hh)
  have hlc : m*c<=L*(2*c) := by
    rw [← Nat.mul_assoc]
    apply Nat.mul_le_mul_right
    omega
  have hJ : J<=B/L+2*c := by
    have hb' : L*J<=B+L*(2*c) := by omega
    have hdiv' := (Nat.le_div_iff_mul_le hL).2 (by simpa [Nat.mul_comm] using hb')
    rw [Nat.add_mul_div_left _ _ hL] at hdiv'
    omega
  have hBdiv : B/L = (if L<=B then 1 else 0) := by
    split
    · rename_i h
      apply Nat.div_eq_of_lt_le
      · omega
      · omega
    · rename_i h
      apply Nat.div_eq_of_lt
      omega
  omega

#print axioms remaining_le
#print axioms before_wrap_remaining
#print axioms at_wrap_remaining
#print axioms safe_step
#print axioms count_carry_bound

end FirstWrap
