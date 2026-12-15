import Std
namespace PerpendicularArcs29
set_option maxHeartbeats 0
set_option maxRecDepth 100000

structure HP where
  x : Int
  y : Int
  z : Int
  d : Int

def dotAt (p q r : HP) : Int :=
  (q.x*p.d-p.x*q.d)*(r.x*p.d-p.x*r.d) +
  (q.y*p.d-p.y*q.d)*(r.y*p.d-p.y*r.d) +
  (q.z*p.d-p.z*q.d)*(r.z*p.d-p.z*r.d)

def acute (p q r : HP) : Prop :=
  0 < dotAt p q r ∧ 0 < dotAt q p r ∧ 0 < dotAt r p q

def a (D t : Int) : HP := ⟨2*D*t,0,2*t*t,D*D+t*t⟩
def b (D t : Int) : HP := ⟨0,2*D*t,D*D-t*t,D*D+t*t⟩

theorem at_a_first (D j k l : Int) :
    dotAt (a D j) (a D k) (b D l) =
      2*D*D*(D*D+j*j)*(k-j)*(D*D*(k-j)-(3*j+k)*l*l) := by
  simp [dotAt,a,b]
  grind

theorem at_a_second (D j k l : Int) :
    dotAt (a D k) (a D j) (b D l) =
      2*D*D*(D*D+k*k)*(k-j)*(D*D*(k-j)+(j+3*k)*l*l) := by
  simp [dotAt,a,b]
  grind

theorem denominator_pos (D t : Int) (hD : 0 < D) : 0 < (a D t).d := by
  simp [a]
  have h1 := Int.mul_pos hD hD
  have h2 : 0 ≤ t*t := by
    by_cases ht : 0 ≤ t
    · exact Int.mul_nonneg ht ht
    · exact Int.le_of_lt (Int.mul_pos_of_neg_of_neg (by omega) (by omega))
  omega

theorem opposite_z (D j l : Int) (hD : 0 < D)
    (hj : 3*j*j < D*D) (hl : 3*l*l < D*D) :
    (a D j).z*(b D l).d-(b D l).z*(a D j).d < 0 := by
  have hdj : 0 < D*D+j*j := denominator_pos D j hD
  have hdl : 0 < D*D+l*l := denominator_pos D l hD
  have h1 : 2*(2*j*j) < D*D+j*j := by grind
  have h2 : D*D+l*l < 2*(D*D-l*l) := by grind
  have h3 := Int.mul_lt_mul_of_pos_right h1 hdl
  have h4 := Int.mul_lt_mul_of_pos_right h2 hdj
  simp [a,b]
  grind

theorem at_b_positive (D j k l : Int) (hD : 0 < D)
    (hj : 0 ≤ j) (hk : 0 ≤ k) (hl : 0 ≤ l)
    (hj2 : 3*j*j < D*D) (hk2 : 3*k*k < D*D) (hl2 : 3*l*l < D*D) :
    0 < dotAt (b D l) (a D j) (a D k) := by
  have hdj : 0 < D*D+j*j := denominator_pos D j hD
  have hdk : 0 < D*D+k*k := denominator_pos D k hD
  have hdl : 0 < D*D+l*l := denominator_pos D l hD
  have hx1 : 0 ≤ (2*D*j)*(D*D+l*l) :=
    Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) (by omega)) hj) (by omega)
  have hx2 : 0 ≤ (2*D*k)*(D*D+l*l) :=
    Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) (by omega)) hk) (by omega)
  have hy1 : 0 ≤ (2*D*l)*(D*D+j*j) :=
    Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) (by omega)) hl) (by omega)
  have hy2 : 0 ≤ (2*D*l)*(D*D+k*k) :=
    Int.mul_nonneg (Int.mul_nonneg (Int.mul_nonneg (by decide) (by omega)) hl) (by omega)
  have hz1 := opposite_z D j l hD hj2 hl2
  have hz2 := opposite_z D k l hD hk2 hl2
  have hx := Int.mul_nonneg hx1 hx2
  have hy := Int.mul_nonneg hy1 hy2
  have hz := Int.mul_pos_of_neg_of_neg hz1 hz2
  simp [dotAt,a,b] at *
  grind

theorem mixed_a (D j k l : Int) (hD : 0 < D)
    (hj : 0 ≤ j) (hjk : j < k) (hl : 0 ≤ l)
    (hj2 : 3*j*j < D*D) (hk2 : 3*k*k < D*D) (hl2 : 3*l*l < D*D)
    (hscale : (3*j+k)*l*l < D*D*(k-j)) :
    acute (a D j) (a D k) (b D l) := by
  have hdj : 0 < D*D+j*j := denominator_pos D j hD
  have hdk : 0 < D*D+k*k := denominator_pos D k hD
  have hdd := Int.mul_pos hD hD
  have htwo : 0 < 2*D*D := Int.mul_pos (Int.mul_pos (by decide) hD) hD
  have hjk' : 0 < k-j := by omega
  have hfirst : 0 < D*D*(k-j)-(3*j+k)*l*l := by omega
  have hsecond' : 0 ≤ (j+3*k)*l*l :=
    Int.mul_nonneg (Int.mul_nonneg (by omega) hl) hl
  have hsecond : 0 < D*D*(k-j)+(j+3*k)*l*l := by
    have := Int.mul_pos hdd hjk'
    omega
  refine ⟨?_,?_,at_b_positive D j k l hD hj (by omega) hl hj2 hk2 hl2⟩
  · rw [at_a_first]; exact Int.mul_pos (Int.mul_pos (Int.mul_pos htwo hdj) hjk') hfirst
  · rw [at_a_second]; exact Int.mul_pos (Int.mul_pos (Int.mul_pos htwo hdk) hjk') hsecond

def flip (p : HP) : HP := ⟨p.y,p.x,p.d-p.z,p.d⟩

theorem flip_a (D j : Int) : flip (a D j) = b D j := by
  simp [flip,a,b]
  grind
theorem flip_b (D j : Int) : flip (b D j) = a D j := by
  simp [flip,a,b]
  grind
theorem flip_dot (p q r : HP) : dotAt (flip p) (flip q) (flip r) = dotAt p q r := by
  simp [dotAt,flip]
  grind
theorem flip_acute (p q r : HP) (h : acute p q r) : acute (flip p) (flip q) (flip r) := by
  simpa [acute,flip_dot] using h

theorem mixed_b (D j k l : Int) (hD : 0 < D)
    (hj : 0 ≤ j) (hjk : j < k) (hl : 0 ≤ l)
    (hj2 : 3*j*j < D*D) (hk2 : 3*k*k < D*D) (hl2 : 3*l*l < D*D)
    (hscale : (3*j+k)*l*l < D*D*(k-j)) :
    acute (b D j) (b D k) (a D l) := by
  simpa [flip_a,flip_b] using flip_acute (a D j) (a D k) (b D l)
    (mixed_a D j k l hD hj hjk hl hj2 hk2 hl2 hscale)

#print axioms mixed_a
#print axioms mixed_b

-- Uniform integer scale 4m².  Every two distinct members of either arc and
-- every member of the other form an acute triangle, for every m>=1.
def scale (m : Int) : Int := 4*m*m

theorem scale_bounds (m j k l : Int) (hm : 1 ≤ m)
    (hj : 0 ≤ j) (hjk : j < k) (hk : k < m) (hl : 0 ≤ l) (hlm : l < m) :
    0 < scale m ∧
    3*j*j < scale m*scale m ∧ 3*k*k < scale m*scale m ∧
    3*l*l < scale m*scale m ∧
    (3*j+k)*l*l < scale m*scale m*(k-j) := by
  have hm0 : 0 < m := by omega
  have hm2 : 0 < m*m := Int.mul_pos hm0 hm0
  have hd : 0 < scale m := Int.mul_pos (Int.mul_pos (by decide) hm0) hm0
  have hm2ge : m ≤ m*m := by
    have := Int.mul_le_mul_of_nonneg_left hm (by omega : 0 ≤ m)
    simpa using this
  have hm2ge1 : 1 ≤ m*m := by omega
  have hm3ge : m*m*m ≤ (m*m)*(m*m) :=
    Int.mul_le_mul_of_nonneg_left hm2ge (by omega)
  have hm4ge : m*m ≤ (m*m)*(m*m) := by
    have := Int.mul_le_mul_of_nonneg_left hm2ge1 (by omega : 0 ≤ m*m)
    simpa using this
  have hjj : j*j ≤ m*m := Int.mul_self_le_mul_self hj (by omega)
  have hkk : k*k ≤ m*m := Int.mul_self_le_mul_self (by omega) (by omega)
  have hll : l*l ≤ m*m := Int.mul_self_le_mul_self hl (by omega)
  have hsj : 3*j*j < scale m*scale m := by
    simp [scale]
    grind
  have hsk : 3*k*k < scale m*scale m := by
    simp [scale]
    grind
  have hsl : 3*l*l < scale m*scale m := by
    simp [scale]
    grind
  have hll0 : 0 ≤ l*l := Int.mul_nonneg hl hl
  have hterm1 : (3*j+k)*(l*l) ≤ (4*m)*(l*l) :=
    Int.mul_le_mul_of_nonneg_right (by omega) hll0
  have hterm2 : (4*m)*(l*l) ≤ (4*m)*(m*m) :=
    Int.mul_le_mul_of_nonneg_left hll (by omega)
  have hterm3 : 1 ≤ k-j := by omega
  have hterm4 : scale m*scale m ≤ (scale m*scale m)*(k-j) := by
    have hdsq : 0 ≤ scale m*scale m := Int.mul_nonneg (by omega) (by omega)
    have := Int.mul_le_mul_of_nonneg_left hterm3 hdsq
    simpa using this
  have hstrict : (4*m)*(m*m) < scale m*scale m := by
    simp [scale]
    grind
  refine ⟨hd,hsj,hsk,hsl,?_⟩
  grind

theorem all_mixed_a (m j k l : Int) (hm : 1 ≤ m)
    (hj : 0 ≤ j) (hjk : j < k) (hk : k < m) (hl : 0 ≤ l) (hlm : l < m) :
    acute (a (scale m) j) (a (scale m) k) (b (scale m) l) := by
  obtain ⟨hd,hj2,hk2,hl2,hs⟩ := scale_bounds m j k l hm hj hjk hk hl hlm
  exact mixed_a _ _ _ _ hd hj hjk hl hj2 hk2 hl2 hs

theorem all_mixed_b (m j k l : Int) (hm : 1 ≤ m)
    (hj : 0 ≤ j) (hjk : j < k) (hk : k < m) (hl : 0 ≤ l) (hlm : l < m) :
    acute (b (scale m) j) (b (scale m) k) (a (scale m) l) := by
  obtain ⟨hd,hj2,hk2,hl2,hs⟩ := scale_bounds m j k l hm hj hjk hk hl hlm
  exact mixed_b _ _ _ _ hd hj hjk hl hj2 hk2 hl2 hs

theorem middle_dot (D j k l : Int) :
    dotAt (a D k) (a D j) (a D l) =
      -(4*D*D*(D*D+k*k)*(D*D+j*l)*(k-j)*(l-k)) := by
  simp [dotAt,a]
  grind

theorem monochromatic_a_not_acute (D j k l : Int) (hD : 0 < D)
    (hj : 0 ≤ j) (hjk : j < k) (hkl : k < l) :
    ¬ acute (a D j) (a D k) (a D l) := by
  have hdd := Int.mul_pos hD hD
  have hd : 0 < D*D+k*k := denominator_pos D k hD
  have hnon : 0 ≤ j*l := Int.mul_nonneg hj (by omega)
  have hpos : 0 < D*D+j*l := by omega
  have h4 : 0 < 4*D*D := Int.mul_pos (Int.mul_pos (by decide) hD) hD
  have hprod := Int.mul_pos (Int.mul_pos (Int.mul_pos (Int.mul_pos h4 hd) hpos)
    (by omega : 0 < k-j)) (by omega : 0 < l-k)
  intro h
  have ht := h.2.1
  rw [middle_dot] at ht
  omega

theorem monochromatic_b_not_acute (D j k l : Int) (hD : 0 < D)
    (hj : 0 ≤ j) (hjk : j < k) (hkl : k < l) :
    ¬ acute (b D j) (b D k) (b D l) := by
  intro h
  apply monochromatic_a_not_acute D j k l hD hj hjk hkl
  simpa [flip_b] using flip_acute _ _ _ h

theorem count_crossmul (m : Nat) :
    4*m*(6*m*m*(m-1)) = 3*(m-1)*(2*m)^3 := by
  grind

#print axioms scale_bounds
#print axioms all_mixed_a
#print axioms all_mixed_b
#print axioms monochromatic_a_not_acute
#print axioms monochromatic_b_not_acute
#print axioms count_crossmul

-- Label-level statement: every ordering is covered, not just sorted indices.
theorem dotAt_comm (p q r : HP) : dotAt p q r = dotAt p r q := by
  simp [dotAt]
  grind

theorem swap12 (p q r : HP) : acute p q r ↔ acute q p r := by
  unfold acute
  rw [dotAt_comm r p q]
  grind

theorem swap23 (p q r : HP) : acute p q r ↔ acute p r q := by
  unfold acute
  rw [dotAt_comm p q r]
  grind

theorem repeated (p q : HP) : ¬ acute p p q := by
  simp [acute,dotAt]

theorem same_aab_iff (m j k l : Int) (hm : 1 ≤ m)
    (hj : 0 ≤ j) (hjm : j<m) (hk : 0 ≤ k) (hkm : k<m)
    (hl : 0 ≤ l) (hlm : l<m) :
    acute (a (scale m) j) (a (scale m) k) (b (scale m) l) ↔ j ≠ k := by
  constructor
  · intro h eq
    subst k
    exact repeated _ _ h
  · intro h
    rcases (show j<k ∨ k<j by omega) with hlt | hgt
    · exact all_mixed_a m j k l hm hj hlt hkm hl hlm
    · exact (swap12 _ _ _).mpr (all_mixed_a m k j l hm hk hgt hjm hl hlm)

theorem same_bba_iff (m j k l : Int) (hm : 1 ≤ m)
    (hj : 0 ≤ j) (hjm : j<m) (hk : 0 ≤ k) (hkm : k<m)
    (hl : 0 ≤ l) (hlm : l<m) :
    acute (b (scale m) j) (b (scale m) k) (a (scale m) l) ↔ j ≠ k := by
  constructor
  · intro h eq
    subst k
    exact repeated _ _ h
  · intro h
    rcases (show j<k ∨ k<j by omega) with hlt | hgt
    · exact all_mixed_b m j k l hm hj hlt hkm hl hlm
    · exact (swap12 _ _ _).mpr (all_mixed_b m k j l hm hk hgt hjm hl hlm)

theorem mono_a (D j k l : Int) (hD : 0 < D)
    (hj : 0 ≤ j) (hk : 0 ≤ k) (hl : 0 ≤ l) :
    ¬ acute (a D j) (a D k) (a D l) := by
  intro h
  rcases (show j=k ∨ j=l ∨ k=l ∨
    (j<k ∧ k<l) ∨ (j<l ∧ l<k) ∨ (k<j ∧ j<l) ∨
    (k<l ∧ l<j) ∨ (l<j ∧ j<k) ∨ (l<k ∧ k<j) by omega)
    with he | he | he | hs | hs | hs | hs | hs | hs
  · subst k; exact repeated _ _ h
  · subst l; exact repeated _ _ ((swap23 _ _ _).mp h)
  · subst l; exact repeated _ _ ((swap12 _ _ _).mp ((swap23 _ _ _).mp ((swap12 _ _ _).mp h)))
  · exact monochromatic_a_not_acute D j k l hD hj hs.1 hs.2 h
  · exact monochromatic_a_not_acute D j l k hD hj hs.1 hs.2 ((swap23 _ _ _).mp h)
  · exact monochromatic_a_not_acute D k j l hD hk hs.1 hs.2 ((swap12 _ _ _).mp h)
  · exact monochromatic_a_not_acute D k l j hD hk hs.1 hs.2
      ((swap23 _ _ _).mp ((swap12 _ _ _).mp h))
  · exact monochromatic_a_not_acute D l j k hD hl hs.1 hs.2
      ((swap12 _ _ _).mp ((swap23 _ _ _).mp h))
  · exact monochromatic_a_not_acute D l k j hD hl hs.1 hs.2
      ((swap12 _ _ _).mp ((swap23 _ _ _).mp ((swap12 _ _ _).mp h)))

theorem mono_b (D j k l : Int) (hD : 0 < D)
    (hj : 0 ≤ j) (hk : 0 ≤ k) (hl : 0 ≤ l) :
    ¬ acute (b D j) (b D k) (b D l) := by
  intro h
  apply mono_a D j k l hD hj hk hl
  simpa [flip_b] using flip_acute _ _ _ h

abbrev Label (m : Nat) := Bool × Fin m
def point (m : Nat) (p : Label m) : HP :=
  if p.1 then b (scale m) p.2.val else a (scale m) p.2.val

def mixedDistinct {m : Nat} (p q r : Label m) : Prop :=
  (p.1=q.1 ∧ p.1≠r.1 ∧ p.2≠q.2) ∨
  (p.1=r.1 ∧ p.1≠q.1 ∧ p.2≠r.2) ∨
  (q.1=r.1 ∧ q.1≠p.1 ∧ q.2≠r.2)

theorem exact_classification (m : Nat) (p q r : Label m) :
    acute (point m p) (point m q) (point m r) ↔ mixedDistinct p q r := by
  rcases p with ⟨p,i⟩
  rcases q with ⟨q,j⟩
  rcases r with ⟨r,k⟩
  have hm : 1 ≤ (m:Int) := by have := i.isLt; omega
  have hD : 0 < scale (m:Int) := Int.mul_pos (Int.mul_pos (by decide) (by omega)) (by omega)
  have hi : 0 ≤ (i.val:Int) := by omega
  have hj : 0 ≤ (j.val:Int) := by omega
  have hk : 0 ≤ (k.val:Int) := by omega
  have him : (i.val:Int) < m := by have := i.isLt; omega
  have hjm : (j.val:Int) < m := by have := j.isLt; omega
  have hkm : (k.val:Int) < m := by have := k.isLt; omega
  have fa (s t u : Fin m) :
      acute (a (scale m) s.val) (a (scale m) t.val) (b (scale m) u.val) ↔ s≠t := by
    have hs := s.isLt
    have ht := t.isLt
    have hu := u.isLt
    rw [same_aab_iff _ _ _ _ hm (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)]
    constructor
    · intro h hst; subst t; omega
    · intro h hst; apply h; apply Fin.ext; omega
  have fb (s t u : Fin m) :
      acute (b (scale m) s.val) (b (scale m) t.val) (a (scale m) u.val) ↔ s≠t := by
    have hs := s.isLt
    have ht := t.isLt
    have hu := u.isLt
    rw [same_bba_iff _ _ _ _ hm (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)]
    constructor
    · intro h hst; subst t; omega
    · intro h hst; apply h; apply Fin.ext; omega
  cases p <;> cases q <;> cases r <;> simp [point,mixedDistinct]
  · exact mono_a _ _ _ _ hD hi hj hk
  · exact fa i j k
  · exact (swap23 _ _ _).trans (fa i k j)
  · exact (swap12 _ _ _).trans ((swap23 _ _ _).trans (fb j k i))
  · exact (swap12 _ _ _).trans ((swap23 _ _ _).trans (fa j k i))
  · exact (swap23 _ _ _).trans (fb i k j)
  · exact fb i j k
  · exact mono_b _ _ _ _ hD hi hj hk

#print axioms exact_classification
end PerpendicularArcs29
