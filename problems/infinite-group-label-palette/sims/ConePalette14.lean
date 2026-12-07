import Std

namespace ConePalette14

/-- Integer formulation: a common divisor of the three differences divides 1. -/
def Primitive (r b t : Int) : Prop :=
  ∀ c : Int, c ∣ r → c ∣ b → c ∣ t → c ∣ 1

theorem primitive_gcd (r b t : Int) :
    Primitive r b t ↔ r.gcd (↑(b.gcd t) : Int) = 1 := by
  rw [Int.gcd_eq_one_iff]
  constructor
  · intro h c hr hbt
    exact h c hr (Int.dvd_coe_gcd_iff.mp hbt).1 (Int.dvd_coe_gcd_iff.mp hbt).2
  · intro h c hr hb ht
    exact h c hr (Int.dvd_coe_gcd hb ht)

/-- Replace a coordinate by the sum of all three, and conversely. -/
theorem total_coordinate (r b g : Int) :
    Primitive r b g ↔ Primitive r b (r+b+g) := by
  constructor
  · intro h c hr hb ht
    apply h c hr hb
    have h' := Int.dvd_sub ht (Int.dvd_add hr hb)
    have he : r+b+g-(r+b) = g := by omega
    rwa [he] at h'
  · intro h c hr hb hg
    exact h c hr hb (Int.dvd_add (Int.dvd_add hr hb) hg)

theorem subtract_blue_from_total (r b t : Int) :
    Primitive r b (t+b) ↔ Primitive r b t := by
  constructor
  · intro h c hr hb ht
    exact h c hr hb (Int.dvd_add ht hb)
  · intro h c hr hb ht
    apply h c hr hb
    have h' := Int.dvd_sub ht hb
    have he : t+b-b = t := by omega
    rwa [he] at h'

theorem subtract_red_from_blue (r b t : Int) :
    Primitive r (b-r) t ↔ Primitive r b t := by
  constructor
  · intro h c hr hb ht
    exact h c hr (Int.dvd_sub hb hr) ht
  · intro h c hr hb ht
    apply h c hr _ ht
    have h' := Int.dvd_add hb hr
    have he : b-r+r = b := by omega
    rwa [he] at h'

/-- Spoke-only, red selected in the nonblue part, arbitrary selection bit. -/
theorem selected_nonblue (a b k d s : Int) :
    Primitive (k-s) b (a+b-d-1) ↔ Primitive (k-s) b (a-d-1) := by
  have he : a+b-d-1 = (a-d-1)+b := by omega
  rw [he]
  exact subtract_blue_from_total (k-s) b (a-d-1)

/-- Spoke-only, red selected in the nonblue part, blue vertex unchanged. -/
theorem blue_unchanged (a b k d : Int) :
    Primitive k (b-1) (a+b-d-1) ↔ Primitive k (b-1) (a-d) := by
  have he : a+b-d-1 = (a-d)+(b-1) := by omega
  rw [he]
  exact subtract_blue_from_total k (b-1) (a-d)

/-- Spoke-only, red selected in the blue part, nonblue vertex unchanged. -/
theorem nonblue_unchanged (a b k d : Int) :
    Primitive k (b-k) (a+b-d-1) ↔ Primitive k b (a-d-1) := by
  rw [subtract_red_from_blue]
  simpa using selected_nonblue a b k d 0

/-- Spoke-only, red selected in blue part, selected or unselected blue vertex. -/
theorem selected_blue (a b k d s : Int) :
    Primitive (k-s) (b-k-1+s) (a+b-d-1) ↔
    Primitive (k-s) (b-1) (a-d) := by
  have he : b-k-1+s = (b-1)-(k-s) := by omega
  rw [he, subtract_red_from_blue]
  exact blue_unchanged a b (k-s) d

theorem unit_red (b t : Int) : Primitive 1 b t := by
  intro c hr _ _
  exact hr

theorem unit_red_neg (b t : Int) : Primitive (-1) b t := by
  intro c hr _ _
  simpa using Int.dvd_neg.mpr hr

theorem unit_blue (r t : Int) : Primitive r 1 t := by
  intro c _ hb _
  exact hb

theorem two_and_odd_blue (j t : Int) : Primitive (-2) (2*j+1) t := by
  intro c hr hb _
  have h2 : c ∣ (2 : Int) := by simpa using Int.dvd_neg.mpr hr
  have hm := Int.dvd_mul_of_dvd_left h2 (c := j)
  have h' := Int.dvd_sub hb hm
  have he : 2*j+1-2*j = 1 := by omega
  rwa [he] at h'

theorem two_and_odd_total (b j : Int) : Primitive (-2) b (2*j+1) := by
  intro c hr hb ht
  exact two_and_odd_blue j b c hr ht hb

-- All cyclic-construction hub comparisons, with explicit coordinate witness.
theorem cycle_profile (r b t : Int)
    (h : r = 0 ∨ r = 2 ∨ (r = 3 ∧
          ((∃ j : Int, b = 2*j+1) ∨ ∃ j : Int, t = 2*j+1))) :
    Primitive (1-r) b t := by
  rcases h with h | h | ⟨h, hb | ht⟩
  · subst r; simpa using unit_red b t
  · subst r; simpa using unit_red_neg b t
  · subst r; obtain ⟨j,hj⟩ := hb; subst b
    simpa using two_and_odd_blue j t
  · subst r; obtain ⟨j,hj⟩ := ht; subst t
    simpa using two_and_odd_total b j

#print axioms primitive_gcd
#print axioms total_coordinate
#print axioms selected_nonblue
#print axioms blue_unchanged
#print axioms nonblue_unchanged
#print axioms selected_blue
#print axioms unit_blue
#print axioms cycle_profile

end ConePalette14
