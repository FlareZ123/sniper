import Std

namespace TripleCritical85

def poly (r s y z : Int) : Prop :=
  -s ≤ y ∧ y ≤ r ∧ -s ≤ z ∧ z ≤ r ∧ -s ≤ y+z ∧ y+z ≤ r

def strip (h a b : Int) : Prop :=
  0 ≤ a ∧ a ≤ 2*h ∧ 0 ≤ b ∧ b ≤ 2*h ∧ -h ≤ a-b ∧ a-b ≤ h

-- The endpoint deficit change of coordinates is an exact equivalence.
theorem endpoint_coords (h y z : Int) :
    poly h h y z ↔ strip h (h-z) (h-y-z) := by
  unfold poly strip
  omega

theorem endpoint_inverse (h a b : Int) :
    strip h a b ↔ poly h h (a-b) (h-a) := by
  unfold poly strip
  omega

theorem deficit_value (h a b y z : Int) :
    h*(a+b) - (a*y + (a+b)*z) = b*(h-z) + a*(h-y-z) := by
  simp only [Int.mul_add, Int.mul_sub, Int.add_mul]
  rw [Int.mul_comm h a, Int.mul_comm h b]
  omega

-- A shift by one primitive step preserves every endpoint deficit.
theorem shift_left (a b x y : Int) :
    b*(x-a)+a*(y+b) = b*x+a*y := by
  simp only [Int.mul_add, Int.mul_sub]
  rw [Int.mul_comm b a]
  omega

theorem shift_right (a b x y : Int) :
    b*(x+a)+a*(y-b) = b*x+a*y := by
  simp only [Int.mul_add, Int.mul_sub]
  rw [Int.mul_comm b a]
  omega

-- Balancing all nonnegative representations, without assuming coprimality.
-- Recursion strictly decreases the absolute coordinate difference.
theorem balance (a b h x y : Int) (ha : 0 < a) (hb : 0 < b)
    (hh : 0 ≤ h) (hav : a ≤ h+1) (hbv : b ≤ h+1) (hs : a+b ≤ 2*h+1)
    (hx : 0 ≤ x) (hy : 0 ≤ y) :
    ∃ X Y : Int, 0 ≤ X ∧ 0 ≤ Y ∧ -h ≤ X-Y ∧ X-Y ≤ h ∧
      b*X+a*Y = b*x+a*y := by
  by_cases hp : h < x-y
  · have hx' : 0 ≤ x-a := by omega
    have hy' : 0 ≤ y+b := by omega
    obtain ⟨X,Y,HX,HY,Hl,Hu,He⟩ := balance a b h (x-a) (y+b) ha hb hh hav hbv hs hx' hy'
    exact ⟨X,Y,HX,HY,Hl,Hu,He.trans (shift_left a b x y)⟩
  · by_cases hn : x-y < -h
    · have hx' : 0 ≤ x+a := by omega
      have hy' : 0 ≤ y-b := by omega
      obtain ⟨X,Y,HX,HY,Hl,Hu,He⟩ := balance a b h (x+a) (y-b) ha hb hh hav hbv hs hx' hy'
      exact ⟨X,Y,HX,HY,Hl,Hu,He.trans (shift_right a b x y)⟩
    · exact ⟨x,y,hx,hy,by omega,by omega,rfl⟩
termination_by (x-y).natAbs
decreasing_by all_goals omega

-- At or below the half-range, balance also bounds each coordinate by 2h.
theorem balanced_bounds (a b h x y : Int) (ha : 0 < a) (hb : 0 < b)
    (hh : 0 ≤ h) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (hl : -h ≤ x-y) (hu : x-y ≤ h) (hv : b*x+a*y ≤ h*(a+b)) :
    strip h x y := by
  have H : h*(a+b) = b*h+a*h := by
    rw [Int.mul_add, Int.mul_comm h a, Int.mul_comm h b, Int.add_comm]
  have bx : x ≤ 2*h := by
    by_cases hn : x ≤ 2*h
    · exact hn
    exfalso
    have hxh : h < x := by omega
    have hyh : h < y := by omega
    have l := Int.mul_lt_mul_of_pos_left hxh hb
    have r := Int.mul_lt_mul_of_pos_left hyh ha
    omega
  have by' : y ≤ 2*h := by
    by_cases hn : y ≤ 2*h
    · exact hn
    exfalso
    have hxh : h < x := by omega
    have hyh : h < y := by omega
    have l := Int.mul_lt_mul_of_pos_left hxh hb
    have r := Int.mul_lt_mul_of_pos_left hyh ha
    omega
  exact ⟨hx,bx,hy,by',hl,hu⟩

-- Every semigroup deficit below the half-range is realized in the hexagon
-- once the balance assumptions hold (the core stabilization implication).
theorem semigroup_realized (a b h d : Int) (ha : 0 < a) (hb : 0 < b)
    (hh : 0 ≤ h) (hav : a ≤ h+1) (hbv : b ≤ h+1) (hs : a+b ≤ 2*h+1)
    (hd : d ≤ h*(a+b)) :
    (∃ x y : Int, 0 ≤ x ∧ 0 ≤ y ∧ d = b*x+a*y) ↔
    (∃ y z : Int, poly h h y z ∧ d = h*(a+b)-(a*y+(a+b)*z)) := by
  constructor
  · rintro ⟨x,y,hx,hy,he⟩
    obtain ⟨X,Y,HX,HY,Hl,Hu,He⟩ := balance a b h x y ha hb hh hav hbv hs hx hy
    have hv : b*X+a*Y ≤ h*(a+b) := by omega
    have hh' := balanced_bounds a b h X Y ha hb hh HX HY Hl Hu hv
    refine ⟨X-Y,h-X,(endpoint_inverse h X Y).mp hh',?_⟩
    rw [deficit_value]
    have ex : h-(h-X) = X := by omega
    have ey : h-(X-Y)-(h-X) = Y := by omega
    rw [ex,ey]
    omega
  · rintro ⟨y,z,H,He⟩
    have H' := (endpoint_coords h y z).mp H
    exact ⟨h-z,h-y-z,H'.1,H'.2.2.1,He.trans (deficit_value h a b y z)⟩

-- Overlap rectangle after translation; these are all six inequalities.
theorem overlap_coords (r s u v Y Z : Int) (hu : 0 ≤ u) (hv : u ≤ v) :
    (poly r s (Y+v-s) (Z-s) ∧ poly r s (Y-s) (Z-s+u)) ↔
    (0 ≤ Y ∧ Y ≤ r+s-v ∧ 0 ≤ Z ∧ Z ≤ r+s-u ∧
       s-u ≤ Y+Z ∧ Y+Z ≤ r+2*s-v) := by
  unfold poly
  omega

-- Coprimality forces a unique nonnegative representation of b*m for m<a.
theorem unique_small_deficit (a b m x y : Int) (ha : 0 < a) (hb : 0 < b)
    (hg : a.gcd b = 1) (hm : 0 ≤ m) (hml : m < a)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (he : b*x+a*y = b*m) : x = m ∧ y = 0 := by
  have xle : x ≤ m := by
    by_cases H : x ≤ m
    · exact H
    exfalso
    have H' := Int.mul_lt_mul_of_pos_left (show m < x by omega) hb
    have H'' := Int.mul_nonneg (show 0 ≤ a by omega) hy
    omega
  have H : a ∣ b*(x-m) := by
    refine ⟨-y, ?_⟩
    rw [Int.mul_sub, Int.mul_neg]
    omega
  have H' := (Int.dvd_gcd_mul_iff_dvd_mul (k:=a) (n:=b) (m:=x-m)).mpr H
  have H'' : a ∣ x-m := by simpa [hg] using H'
  have heq : x-m = 0 := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs H'' (by omega)
  have ex : x = m := by omega
  subst x
  have hzero : a*y = 0 := by omega
  have ey : y = 0 := (Int.mul_eq_zero.mp hzero).resolve_left (by omega)
  exact ⟨rfl,ey⟩

-- If the larger gap exceeds h+1, the explicit semigroup deficit b*(h+1)
-- is missing from the half-range. This is the sharp obstruction.
theorem missing_deficit (a b h : Int) (ha : 0 < a) (hb : 0 < b)
    (hg : a.gcd b = 1) (hh : 1 ≤ h) (hab : b ≤ a) (hl : h+1 < a) :
    0 ≤ b*(h+1) ∧ b*(h+1) ≤ h*(a+b) ∧
    (∃ x y : Int, 0 ≤ x ∧ 0 ≤ y ∧ b*(h+1) = b*x+a*y) ∧
    ¬ (∃ x y : Int, strip h x y ∧ b*(h+1) = b*x+a*y) := by
  have H := Int.mul_le_mul_of_nonneg_right hh (show 0 ≤ a by omega)
  simp only [Int.one_mul] at H
  refine ⟨Int.mul_nonneg (by omega) (by omega),?_,⟨h+1,0,by omega,by omega,by simp⟩,?_⟩
  · rw [Int.mul_add, Int.mul_add, Int.mul_one, Int.mul_comm b h]
    omega
  · rintro ⟨x,y,H,He⟩
    obtain ⟨ex,ey⟩ := unique_small_deficit a b (h+1) x y ha hb hg (by omega) hl H.1 H.2.2.1 He.symm
    have hu := H.2.2.2.2.2
    omega

-- Full iff stabilization in the integer polygon, for positive coprime gaps.
theorem exact_stabilization (a b h : Int) (ha : 0 < a) (hb : 0 < b)
    (hg : a.gcd b = 1) (hh : 1 ≤ h) :
    (∀ d : Int, d ≤ h*(a+b) →
      ((∃ x y : Int, 0 ≤ x ∧ 0 ≤ y ∧ d = b*x+a*y) ↔
       (∃ y z : Int, poly h h y z ∧ d = h*(a+b)-(a*y+(a+b)*z)))) ↔
    (a ≤ h+1 ∧ b ≤ h+1) := by
  constructor
  · intro H
    by_cases hab : b ≤ a
    · by_cases hal : a ≤ h+1
      · exact ⟨hal,by omega⟩
      obtain ⟨_,hd,hs,hn⟩ := missing_deficit a b h ha hb hg hh hab (by omega)
      obtain ⟨y,z,Hyz,He⟩ := (H (b*(h+1)) hd).mp hs
      exact False.elim (hn ⟨h-z,h-y-z,(endpoint_coords h y z).mp Hyz,He.trans (deficit_value h a b y z)⟩)
    · by_cases hbl : b ≤ h+1
      · exact ⟨by omega,hbl⟩
      have hg' : b.gcd a = 1 := by rw [Int.gcd_comm]; exact hg
      obtain ⟨_,hd,hs,hn⟩ := missing_deficit b a h hb ha hg' hh (by omega) (by omega)
      obtain ⟨x,y,hx,hy,he⟩ := hs
      have hd' : a*(h+1) ≤ h*(a+b) := by simpa [Int.add_comm] using hd
      have hs' : ∃ x y : Int, 0 ≤ x ∧ 0 ≤ y ∧ a*(h+1) = b*x+a*y :=
        ⟨y,x,hy,hx,by omega⟩
      obtain ⟨y',z',Hp,He⟩ := (H (a*(h+1)) hd').mp hs'
      have Hs := (endpoint_coords h y' z').mp Hp
      have Hval := He.trans (deficit_value h a b y' z')
      apply False.elim
      apply hn
      refine ⟨h-y'-z',h-z',?_,?_⟩
      · unfold strip at *; omega
      · omega
  · rintro ⟨hav,hbv⟩ d hd
    have hs : a+b ≤ 2*h+1 := by
      by_cases hs' : a+b ≤ 2*h+1
      · exact hs'
      have e : a = b := by omega
      rw [e,Int.gcd_self] at hg
      omega
    exact semigroup_realized a b h d ha hb (by omega) hav hbv hs hd

#print axioms endpoint_coords
#print axioms endpoint_inverse
#print axioms deficit_value
#print axioms shift_left
#print axioms shift_right
#print axioms balance
#print axioms balanced_bounds
#print axioms semigroup_realized
#print axioms overlap_coords
#print axioms unique_small_deficit
#print axioms missing_deficit
#print axioms exact_stabilization

end TripleCritical85
