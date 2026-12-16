import Std
open Lean.Grind Std
namespace EqualDiameter49
section Ordered
variable {R : Type} [CommRing R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

def chordSq (c x y : R) : R := x*x+y*y-2*c*x*y

theorem chord_difference (c x z y : R) :
    chordSq c z y - chordSq c x y = (z-x)*(z+x-2*c*y) := by
  unfold chordSq
  grind

theorem chord_monotone (c x z y D : R) (hc0 : 0 ≤ c) (hc1 : c ≤ 1)
    (hy0 : 0 ≤ y) (hyD : y ≤ D) (hDx : D ≤ x) (hxz : x ≤ z) :
    chordSq c x y ≤ chordSq c z y := by
  have hy : c*y ≤ y := by
    have h := OrderedRing.mul_le_mul_of_nonneg_right hc1 hy0
    grind
  have hp : 0 ≤ z-x := by grind
  have hq : 0 ≤ z+x-2*c*y := by grind
  have h := OrderedRing.mul_nonneg hp hq
  rw [← chord_difference] at h
  grind

-- The square-root root construction is represented by its defining
-- polynomial and its nonnegative branch, not by a free real sqrt axiom.
theorem chord_root (c x q D : R)
    (hq : q*q = D*D - (1-c*c)*x*x) :
    chordSq c x (c*x-q) = D*D := by
  unfold chordSq
  grind

theorem branch_radical_positive (c L x D h : R)
    (hx : 0 ≤ x) (hL : x ≤ L) (hc0 : 0 ≤ c) (hc1 : c ≤ 1)
    (hh : h < L*c) (hD : D*D = L*L+h*h-2*L*c*h) :
    0 < D*D-(1-c*c)*x*x := by
  have hL0 : 0 ≤ L := by grind
  have hc : c*c ≤ 1 := by
    have h1 := OrderedRing.mul_le_mul_of_nonneg_right hc1 hc0
    grind
  have hxx : x*x ≤ L*L := by
    have h1 := OrderedRing.mul_le_mul_of_nonneg_right hL hx
    have h2 := OrderedRing.mul_le_mul_of_nonneg_left hL hL0
    grind
  have hz : 0 ≤ 1-c*c := by grind
  have hm := OrderedRing.mul_le_mul_of_nonneg_left hxx hz
  have hd : 0 < L*c-h := by grind
  have hs := OrderedRing.mul_pos hd hd
  have he : D*D-(1-c*c)*L*L = (L*c-h)*(L*c-h) := by grind
  grind

-- h is 7 L / 16; eliminate division so this is valid in every ordered ring.
theorem prescribed_endpoint (c L h : R) (hL : 0 < L) (hc : 6 ≤ 7*c)
    (hh : 16*h = 7*L) : 9*(L*L+h*h-2*L*c*h) < 4*L*L := by
  have hLL := OrderedRing.mul_pos hL hL
  have h2 : 0 ≤ L*L := by grind
  have h3 := OrderedRing.mul_le_mul_of_nonneg_right hc h2
  have h4 : 256*(L*L+h*h-2*L*c*h) = (305-224*c)*L*L := by grind
  have h5 : 256*(L*L+h*h-2*L*c*h) ≤ 113*L*L := by grind
  grind
-- Scale all counts to avoid division. The hypotheses are the elementary
-- consequences of the two integer floor choices in the geometric proof.
theorem per_fan_count (d l a k m : R) (hd : 0 < d) (hk : 0 ≤ k)
    (hl : 0 ≤ l) (hkl : 6*d*k ≤ l)
    (hm : 12*d*k*m ≤ 12*d*k + l) (hka : 6*d*k ≤ 6*d+a) :
    12*d*d*(2*k*k*m) ≤ 6*d*l+a*l := by
  have hdk : 0 ≤ d*k := OrderedRing.mul_nonneg (by grind) hk
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hm hdk
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right hkl hdk
  have h3 := OrderedRing.mul_le_mul_of_nonneg_right hka hl
  grind

theorem aggregate_count (d l n t : R) (hd : 0 < d)
    (hL : l = 12*d*(n-1))
    (ht : 12*d*d*t ≤ 6*d*n*l+4*l*l) :
    t ≤ 6*n*(n-1)+48*(n-1)*(n-1) := by
  have hd2 : 0 < 12*d*d := by
    have h := OrderedRing.mul_pos hd hd
    grind
  have he : 6*d*n*l+4*l*l = 12*d*d*(6*n*(n-1)+48*(n-1)*(n-1)) := by
    rw [hL]
    grind
  rw [he] at ht
  by_cases hn : t ≤ 6*n*(n-1)+48*(n-1)*(n-1)
  · exact hn
  · have hh : 6*n*(n-1)+48*(n-1)*(n-1) < t := by grind
    have h := OrderedRing.mul_lt_mul_of_pos_left hh hd2
    grind

theorem final_quadratic_bound (n t : R) (hn : 1 ≤ n)
    (ht : t ≤ 6*n*(n-1)+48*(n-1)*(n-1)) :
    3456*t ≤ 186624*n*(n-1) := by
  have h0 : 0 ≤ n-1 := by grind
  have h1 : n-1 ≤ n := by grind
  have h2 := OrderedRing.mul_le_mul_of_nonneg_right h1 h0
  grind
end Ordered
end EqualDiameter49
#print axioms EqualDiameter49.chord_difference
#print axioms EqualDiameter49.chord_monotone
#print axioms EqualDiameter49.chord_root
#print axioms EqualDiameter49.branch_radical_positive
#print axioms EqualDiameter49.prescribed_endpoint

#print axioms EqualDiameter49.per_fan_count
#print axioms EqualDiameter49.aggregate_count
#print axioms EqualDiameter49.final_quadratic_bound
