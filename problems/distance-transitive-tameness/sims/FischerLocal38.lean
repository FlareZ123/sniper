import Std

namespace FischerLocal38

def squares (xs : List Int) : Int := (xs.map fun x => x*x).sum

def deviations (xs : List Int) (a : Int) : Int := (xs.map fun x => (x-a)*(x-a)).sum

theorem sq_nonneg (z : Int) : 0 ≤ z*z := by
  by_cases h : 0 ≤ z
  · exact Int.mul_nonneg h h
  · have hn : 0 ≤ -z := by omega
    have H := Int.mul_nonneg hn hn
    grind

theorem deviations_nonneg (xs : List Int) (a : Int) : 0 ≤ deviations xs a := by
  induction xs with
  | nil => simp [deviations]
  | cons x xs ih =>
    simp [deviations] at ih ⊢
    have h := sq_nonneg (x-a)
    omega

theorem deviations_identity (xs : List Int) (a : Int) :
    deviations xs a = squares xs - 2*a*xs.sum + (Int.ofNat xs.length)*a*a := by
  induction xs with
  | nil => simp [deviations,squares]
  | cons x xs ih =>
    simp [deviations,squares] at ih ⊢
    grind

theorem deviations_zero (xs : List Int) (a : Int) (h : deviations xs a = 0) :
    ∀ x ∈ xs, x = a := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := sq_nonneg (x-a)
    have ht := deviations_nonneg xs a
    have he : deviations (x::xs) a = (x-a)*(x-a) + deviations xs a := by
      simp [deviations]
    have hz : (x-a)*(x-a) = 0 := by omega
    have htail : deviations xs a = 0 := by omega
    have hxa : x = a := by
      rcases Int.mul_eq_zero.mp hz with h | h <;> omega
    intro y hy
    rcases List.mem_cons.mp hy with hy | hy
    · exact hy.trans hxa
    · exact ih htail y hy

theorem constant_from_moments (xs : List Int) (a : Int)
    (hs : xs.sum = (Int.ofNat xs.length)*a)
    (hq : squares xs = (Int.ofNat xs.length)*a*a) :
    ∀ x ∈ xs, x = a := by
  apply deviations_zero
  rw [deviations_identity, hs, hq]
  grind

-- The two moments of the common-neighbour degrees on the complement of C
-- in a local SRG; the graph double-count bridge is proved in the manuscript.
def first (mu l delta : Int) : Int := mu*(l-delta)
def second (mu l alpha beta delta : Int) : Int :=
  mu*(l-beta)+(alpha-beta)*mu*delta+beta*mu*mu-mu*delta*delta

def crossEdge (mu beta : Int) : Int := mu-beta-1
def crossNonedge (mu t : Int) : Int := mu-t

theorem Fi22_moments :
    first 126 180 45 = 567*30 ∧ second 126 180 51 45 45 = 567*30*30 ∧
    crossEdge 126 45 = 80 ∧ crossNonedge 126 30 = 96 := by decide

theorem Fi23_moments :
    first 351 693 126 = 3159*63 ∧ second 351 693 180 126 126 = 3159*63*63 ∧
    crossEdge 351 126 = 224 ∧ crossNonedge 351 63 = 288 := by decide

theorem Fi24_moments :
    first 3240 3510 351 = 28431*360 ∧ second 3240 3510 693 351 351 = 28431*360*360 ∧
    crossEdge 3240 351 = 2888 ∧ crossNonedge 3240 360 = 2880 := by decide

theorem Fi22_degrees (xs : List Int) (hl : xs.length = 567)
    (hs : xs.sum = first 126 180 45) (hq : squares xs = second 126 180 51 45 45) :
    ∀ x ∈ xs, x = 30 := by
  apply constant_from_moments
  · rw [hl,hs,Fi22_moments.1] <;> decide
  · rw [hl,hq,Fi22_moments.2.1] <;> decide

theorem Fi23_degrees (xs : List Int) (hl : xs.length = 3159)
    (hs : xs.sum = first 351 693 126) (hq : squares xs = second 351 693 180 126 126) :
    ∀ x ∈ xs, x = 63 := by
  apply constant_from_moments
  · rw [hl,hs,Fi23_moments.1] <;> decide
  · rw [hl,hq,Fi23_moments.2.1] <;> decide

theorem Fi24_degrees (xs : List Int) (hl : xs.length = 28431)
    (hs : xs.sum = first 3240 3510 351) (hq : squares xs = second 3240 3510 693 351 351) :
    ∀ x ∈ xs, x = 360 := by
  apply constant_from_moments
  · rw [hl,hs,Fi24_moments.1] <;> decide
  · rw [hl,hq,Fi24_moments.2.1] <;> decide

theorem all_positive_cross_degrees :
    0 < (80:Int) ∧ 80 < 512 ∧ 0 < (96:Int) ∧ 96 < 567 ∧
    0 < (224:Int) ∧ 224 < 2816 ∧ 0 < (288:Int) ∧ 288 < 3159 ∧
    0 < (2888:Int) ∧ 2888 < 28160 ∧ 0 < (2880:Int) ∧ 2880 < 28431 := by decide

#print axioms constant_from_moments
#print axioms Fi22_moments
#print axioms Fi23_moments
#print axioms Fi24_moments
#print axioms Fi22_degrees
#print axioms Fi23_degrees
#print axioms Fi24_degrees
#print axioms all_positive_cross_degrees

end FischerLocal38
