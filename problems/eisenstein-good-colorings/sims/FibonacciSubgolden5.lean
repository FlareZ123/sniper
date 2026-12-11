import Std

/- Arithmetic certificates used in the subgolden classification and metric bound.
   The planar lift, graph argument and real derivative estimates are not formalized. -/
namespace FibonacciSubgolden5

def normSq (a b : Int) : Int := a*a+a*b+b*b

def foldCount (a b d : Int) : Int := 4*a+6*b+2*d-3

def test (a b d : Int) : Int := (foldCount a b d)^2-18*normSq a b

def belowCertificate (a b d : Int) : Prop :=
  0 ≤ test a b d ∧ (test a b d)^2 < 320*(normSq a b)^2

def aboveCertificate (a b d : Int) : Prop :=
  0 ≤ test a b d ∧ 320*(normSq a b)^2 < (test a b d)^2

theorem subgolden_seed_one : belowCertificate 1 3 1 := by unfold belowCertificate test foldCount normSq; decide

theorem subgolden_seed_two : belowCertificate 2 5 1 := by unfold belowCertificate test foldCount normSq; decide

theorem supergolden_seed_one : aboveCertificate 7 10 2 := by unfold aboveCertificate test foldCount normSq; decide

theorem supergolden_seed_two : aboveCertificate 8 11 2 := by unfold aboveCertificate test foldCount normSq; decide

theorem tail_bound_d1 : 6*5*9 < 5*8*8 := by decide

theorem tail_bound_d2 : 6*5*5*7 < 5*8*8*5 := by decide

theorem no_late_left (a b d : Int) (ha : 3 ≤ a) (_hab : 1 ≤ b-a) (hd : 1 ≤ d) :
    3 < d+(a+b)-b := by omega

theorem right_gap (a b : Int) : (a+b)-b=a := by omega

theorem left_gap (a b : Int) : (a+b)-a=b := by omega

theorem metric_domination (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    (a+b)^2 ≤ 3*normSq a b := by
  have h : 0 ≤ a*a := Int.mul_nonneg ha ha
  have h2 : 0 ≤ b*b := Int.mul_nonneg hb hb
  have h3 : 0 ≤ a*b := Int.mul_nonneg ha hb
  unfold normSq
  grind

theorem strict_metric_domination (a b : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hs : 0 < a+b) :
    (a+b)^2 < 3*normSq a b := by
  have h1 : 0 ≤ a*a := Int.mul_nonneg ha ha
  have h2 : 0 ≤ b*b := Int.mul_nonneg hb hb
  have h3 : 0 ≤ a*b := Int.mul_nonneg ha hb
  unfold normSq
  by_cases h : 0 < a
  · have h4 : 0 < a*a := Int.mul_pos h h
    grind
  · have hp : 0 < b := by omega
    have h4 : 0 < b*b := Int.mul_pos hp hp
    grind

theorem norm_mod_three (x y : Int) : normSq x y % 3 ≠ 2 := by
  have he : normSq x y = (x-y)^2+3*x*y := by unfold normSq; grind
  rw [he]
  have he2 : ((x-y)^2+3*x*y)%3 = ((x-y)^2)%3 := by
    rw [Int.add_emod]
    have h : 3*x*y=3*(x*y) := by grind
    rw [h,Int.mul_emod]; simp
  rw [he2]
  have h : (x-y)^2=(x-y)*(x-y) := by grind
  rw [h,Int.mul_emod]
  have h0 := Int.emod_nonneg (x-y) (by decide : (3:Int) ≠ 0)
  have h1 := Int.emod_lt_of_pos (x-y) (by decide : (0:Int)<3)
  have hc : (x-y)%3=0 ∨ (x-y)%3=1 ∨ (x-y)%3=2 := by omega
  rcases hc with hz|ho|ht
  · simp [hz]
  · simp [ho]
  · simp [ht]

#print axioms subgolden_seed_one
#print axioms subgolden_seed_two
#print axioms supergolden_seed_one
#print axioms supergolden_seed_two
#print axioms tail_bound_d1
#print axioms tail_bound_d2
#print axioms no_late_left
#print axioms strict_metric_domination
#print axioms norm_mod_three
end FibonacciSubgolden5
