import Std

namespace ScherbakDiscrepancy11

/-- The arithmetic lane condition; e=1 imposes no parity restriction. -/
def Lane (e a : Nat) : Prop := e = 1 ∨ (e = 2 ∧ a % 2 = 1)

/-- A common factor assigned to the same member of each consecutive pair. -/
def SameSide (k e a b : Nat) : Prop :=
  (k ∣ a ∧ k ∣ b) ∨ (k ∣ a + e ∧ k ∣ b + e)

/-- Opposite assignment, in the indicated order. -/
def OppSide (k e a b : Nat) : Prop :=
  (k ∣ a ∧ k ∣ b + e) ∨ (k ∣ a + e ∧ k ∣ b)

theorem sameSide_sub {k e a b : Nat} (hs : SameSide k e a b) : k ∣ b-a := by
  rcases hs with ⟨ha,hb⟩ | ⟨ha,hb⟩
  · exact Nat.dvd_sub hb ha
  · have hh := Nat.dvd_sub hb ha
    have he : b+e-(a+e)=b-a := by omega
    rwa [he] at hh

theorem oppSide_add {k e a b : Nat} (hs : OppSide k e a b) : k ∣ a+b+e := by
  rcases hs with ⟨ha,hb⟩ | ⟨ha,hb⟩
  · have hh := Nat.dvd_add ha hb
    have he : a+(b+e)=a+b+e := by omega
    rwa [he] at hh
  · have hh := Nat.dvd_add ha hb
    have he : a+e+b=a+b+e := by omega
    rwa [he] at hh

theorem lane_sub {e a b : Nat} (ha : Lane e a) (hb : Lane e b) : e ∣ b-a := by
  rcases ha with he | ⟨he,ha⟩
  · simp [he]
  · rcases hb with hh | ⟨_,hb⟩
    · omega
    · subst e
      apply Nat.dvd_of_mod_eq_zero
      omega

theorem lane_add {e a b : Nat} (ha : Lane e a) (hb : Lane e b) : e ∣ a+b+e := by
  rcases ha with he | ⟨he,ha⟩
  · simp [he]
  · rcases hb with hh | ⟨_,hb⟩
    · omega
    · subst e
      apply Nat.dvd_of_mod_eq_zero
      omega

/-- Within one interval shorter than e*p*q a CRT assignment has at most one
    positive representative. No primality assumption is hidden in this lemma:
    the caller supplies the two coprimality hypotheses. -/
theorem same_assignment_injective {p q e a b : Nat}
    (hpq : p.Coprime q) (he : e.Coprime (p*q))
    (ha : Lane e a) (hb : Lane e b)
    (hp : SameSide p e a b) (hq : SameSide q e a b)
    (hab : a ≤ b) (hbnd : b-a < e*(p*q)) : a=b := by
  have hn := hpq.mul_dvd_of_dvd_of_dvd (sameSide_sub hp) (sameSide_sub hq)
  have hd := he.mul_dvd_of_dvd_of_dvd (lane_sub ha hb) hn
  by_cases hnab : a = b
  · exact hnab
  · have hpos : 0 < b-a := by omega
    have hle := Nat.le_of_dvd hpos hd
    omega

/-- The two nontrivial CRT signatures are complementary. They cannot both
    occur below half of the lifted modulus, after accounting for shift e. -/
theorem opposite_assignment_excluded {p q e a b : Nat}
    (hpq : p.Coprime q) (he : e.Coprime (p*q))
    (ha : Lane e a) (hb : Lane e b)
    (hp : OppSide p e a b) (hq : OppSide q e a b)
    (hapos : 0<a) (hbound : a+b+e < e*(p*q)) : False := by
  have hn := hpq.mul_dvd_of_dvd_of_dvd (oppSide_add hp) (oppSide_add hq)
  have hd := he.mul_dvd_of_dvd_of_dvd (lane_add ha hb) hn
  have hpos : 0 < a+b+e := by omega
  have hle := Nat.le_of_dvd hpos hd
  omega

/-- Trivial CRT signatures vanish below n-e, in either allowed lane. -/
theorem trivial_assignment_excluded {p q e a : Nat}
    (hpq : p.Coprime q) (ha : 0<a) (hbound : a+e < p*q)
    (h : (p ∣ a ∧ q ∣ a) ∨ (p ∣ a+e ∧ q ∣ a+e)) : False := by
  rcases h with ⟨hp,hq⟩ | ⟨hp,hq⟩
  · have hd := hpq.mul_dvd_of_dvd_of_dvd hp hq
    have hle := Nat.le_of_dvd ha hd
    omega
  · have hd := hpq.mul_dvd_of_dvd_of_dvd hp hq
    have hpos : 0 < a+e := by omega
    have hle := Nat.le_of_dvd hpos hd
    omega

/-- The two mixed assignments, independent of how the CRT root was computed. -/
def Mixed (p q e a : Nat) : Prop := (p ∣ a ∧ q ∣ a+e) ∨ (p ∣ a+e ∧ q ∣ a)

theorem low_lane_unique {p q e a b : Nat}
    (hpq : p.Coprime q) (he : e.Coprime (p*q))
    (ha : Lane e a) (hb : Lane e b)
    (hpa : 0<a) (_hpb : 0<b) (hab : a ≤ b)
    (hbound : a+b+e < e*(p*q))
    (hma : Mixed p q e a) (hmb : Mixed p q e b) : a=b := by
  have hdiff : b-a < e*(p*q) := by omega
  rcases hma with ⟨hpa1,hqa1⟩ | ⟨hpa1,hqa1⟩ <;>
    rcases hmb with ⟨hpb1,hqb1⟩ | ⟨hpb1,hqb1⟩
  · exact same_assignment_injective hpq he ha hb (Or.inl ⟨hpa1,hpb1⟩) (Or.inr ⟨hqa1,hqb1⟩) hab hdiff
  · exact False.elim (opposite_assignment_excluded hpq he ha hb (Or.inl ⟨hpa1,hpb1⟩) (Or.inr ⟨hqa1,hqb1⟩) hpa hbound)
  · exact False.elim (opposite_assignment_excluded hpq he ha hb (Or.inr ⟨hpa1,hpb1⟩) (Or.inl ⟨hqa1,hqb1⟩) hpa hbound)
  · exact same_assignment_injective hpq he ha hb (Or.inr ⟨hpa1,hpb1⟩) (Or.inl ⟨hqa1,hqb1⟩) hab hdiff

/-- The divisor splitting used for prime p and q is passed in literal Euclid
    form. In particular no stronger assertion that arbitrary coprime factors
    split a product into only four idempotents is made. -/
def EuclidPrime (p : Nat) : Prop := ∀ u v : Nat, p ∣ u*v → p ∣ u ∨ p ∣ v

theorem mixed_of_admissible_low {p q e a : Nat}
    (hpq : p.Coprime q) (hp : EuclidPrime p) (hq : EuclidPrime q)
    (ha : 0<a) (hbound : a+e < p*q) (h : p*q ∣ a*(a+e)) : Mixed p q e a := by
  have hp0 : p ∣ a*(a+e) := Nat.dvd_trans (Nat.dvd_mul_right p q) h
  have hq0 : q ∣ a*(a+e) := Nat.dvd_trans (by rw [Nat.mul_comm]; exact Nat.dvd_mul_right q p) h
  rcases hp a (a+e) hp0 with hp1 | hp1 <;> rcases hq a (a+e) hq0 with hq1 | hq1
  · exact False.elim (trivial_assignment_excluded hpq ha hbound (Or.inl ⟨hp1,hq1⟩))
  · exact Or.inl ⟨hp1,hq1⟩
  · exact Or.inr ⟨hp1,hq1⟩
  · exact False.elim (trivial_assignment_excluded hpq ha hbound (Or.inr ⟨hp1,hq1⟩))

theorem literal_low_lane_at_most_one {p q e a b : Nat}
    (hpq : p.Coprime q) (he : e.Coprime (p*q)) (hp : EuclidPrime p) (hq : EuclidPrime q)
    (ha : Lane e a) (hb : Lane e b)
    (hpa : 0<a) (hpb : 0<b) (hab : a ≤ b)
    (ha1 : a+e<p*q) (hb1 : b+e<p*q)
    (hbound : a+b+e < e*(p*q))
    (hda : p*q ∣ a*(a+e)) (hdb : p*q ∣ b*(b+e)) : a=b := by
  exact low_lane_unique hpq he ha hb hpa hpb hab hbound
    (mixed_of_admissible_low hpq hp hq hpa ha1 hda)
    (mixed_of_admissible_low hpq hp hq hpb hb1 hdb)

-- Exact arithmetic for the 16 x 16 dyadic block partition. Coordinates are
-- scaled by 16, where x in [4,8] and y in [1,2].
def cells : List (Nat × Nat) := (List.range 16).flatMap (fun i => (List.range 16).map (fun j => (i,j)))
def leftX (i : Nat) := 64+4*i
def leftY (j : Nat) := 16+j
def alphaDen (x y : Nat) := x*x*y*(x-y)
def highCell (ij : Nat × Nat) : Bool :=
  decide (49^2 * alphaDen (leftX ij.1) (leftY ij.2) < 48*16^4*10000)
def milliValues : List Nat := [
  885, 869, 854, 841, 830, 819, 810, 802, 795, 789, 783, 779, 775, 772, 770, 768,
  805, 790, 776, 763, 752, 742, 733, 725, 718, 712, 706, 701, 697, 693, 690, 688,
  736, 722, 709, 697, 686, 677, 668, 660, 653, 647, 641, 636, 632, 628, 624, 621,
  677, 663, 651, 640, 629, 620, 612, 604, 597, 591, 586, 581, 576, 572, 568, 565,
  625, 612, 600, 590, 580, 571, 563, 556, 549, 543, 538, 533, 528, 524, 520, 517,
  580, 567, 556, 546, 537, 528, 521, 514, 507, 501, 496, 491, 487, 483, 479, 476,
  539, 528, 517, 508, 499, 491, 483, 477, 471, 465, 460, 455, 451, 447, 443, 439,
  504, 493, 483, 473, 465, 457, 450, 444, 438, 433, 428, 423, 419, 415, 411, 408,
  472, 461, 452, 443, 435, 428, 421, 415, 409, 404, 399, 395, 390, 387, 383, 380,
  443, 433, 424, 416, 408, 401, 395, 389, 383, 378, 374, 369, 365, 361, 358, 355,
  417, 408, 399, 391, 384, 377, 371, 365, 360, 355, 351, 346, 343, 339, 336, 333,
  394, 384, 376, 369, 362, 355, 350, 344, 339, 334, 330, 326, 322, 319, 316, 312,
  372, 364, 356, 348, 342, 336, 330, 325, 320, 316, 311, 308, 304, 301, 297, 294,
  353, 344, 337, 330, 324, 318, 312, 307, 303, 298, 294, 291, 287, 284, 281, 278,
  335, 327, 320, 313, 307, 301, 296, 291, 287, 283, 279, 275, 272, 269, 266, 263,
  318, 311, 304, 298, 292, 286, 281, 277, 273, 269, 265, 261, 258, 255, 252, 250]
def validLower (entry : (Nat × Nat) × Nat) : Bool :=
  let (ij,k) := entry
  decide (k^2 * alphaDen (leftX ij.1+4) (leftY ij.2+1) ≤ 48*16^4*1000^2)
def highCount : Nat := (cells.filter highCell).length
def milliSum : Nat := milliValues.sum

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_grid : cells.length = 256 ∧ highCount = 119 ∧ milliSum = 120668 ∧
    milliValues.length = cells.length ∧ (cells.zip milliValues).all validLower = true := by decide

/-- For PNT equidistribution of the two odd-prime residue classes, the expected
    upper count in a cell is 3/2 for low and 4 for high. The main term is
    at least 6*lowerMilli/1000. Their difference divided by 256 is
    strictly below -4/25, the claimed safe margin. -/
theorem grid_margin : 1000*(3*256 + 5*highCount) + 2*1000*256*4/25 < 12*milliSum := by
  rw [exact_grid.2.1, exact_grid.2.2.1]
  decide

#print axioms same_assignment_injective
#print axioms opposite_assignment_excluded
#print axioms literal_low_lane_at_most_one
#print axioms exact_grid
#print axioms grid_margin
end ScherbakDiscrepancy11
