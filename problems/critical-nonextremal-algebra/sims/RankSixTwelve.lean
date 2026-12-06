import Std

/- Integer dimension bookkeeping for the rank-six two-ended obstruction.
   The tensor and matrix-space lemmas supplying the hypotheses are analytic. -/
namespace RankSixTwelve

 theorem lineCases (d e c t : Int)
    (hd : 12 ≤ d) (he : 2 ≤ e) (hL : d ≤ e + 10)
    (ht : 1 ≤ t) (ht6 : t ≤ 6) (hc : c ≤ 6)
    (hprod : c = e*t) (hQ : d-t ≤ 5*(6-c)) :
    (e=2 ∧ t=1) ∨ (e=2 ∧ t=2) ∨ (e=3 ∧ t=1) := by
  have ht' : t=1 ∨ t=2 ∨ t=3 ∨ t=4 ∨ t=5 ∨ t=6 := by omega
  rcases ht' with h|h|h|h|h|h <;> subst t <;> simp_all <;> omega

 theorem lineAlternating (d e c t w : Int)
    (hd : 12 ≤ d) (hc : c ≤ 6) (hW : 0 ≤ w) (hw : w ≤ 5)
    (hprod : c=e*t)
    (cases : (e=2 ∧ t=1) ∨ (e=2 ∧ t=2) ∨ (e=3 ∧ t=1))
    (hQ : d-t ≤ (6-c)*w) :
    9 ≤ d-e ∧ 2 ≤ c ∧ 3 ≤ w ∧ w < d-t := by
  rcases cases with h|h|h <;> rcases h with ⟨rfl,rfl⟩ <;> simp_all <;> omega

 theorem planeCases (d e c t : Int)
    (hd : 12 ≤ d) (he : 6 ≤ e) (hc : c ≤ 6)
    (hL : d ≤ e+6) (hec : e ≤ 2*c) (ht : t ≤ c) (hQ : d-t ≤ 4*(6-c)) :
    (c=3 ∧ d=12 ∧ e=6) ∨ (c=4 ∧ d=12 ∧ t=4 ∧ e≤8) := by
  omega

 theorem planeAlternating (d e c t w : Int)
    (hd : 12 ≤ d) (he : 6 ≤ e) (hW : 0 ≤ w) (hw : w ≤ 4)
    (hQ : d-t ≤ (6-c)*w)
    (cases : (c=3 ∧ d=12 ∧ e=6 ∧ t=1) ∨
             (c=4 ∧ d=12 ∧ t=4 ∧ e≤7)) :
    5 ≤ d-e ∧ 3 ≤ c ∧ 3 ≤ w ∧ w < d-t := by
  rcases cases with h|h
  · rcases h with ⟨rfl,rfl,rfl,rfl⟩; simp_all; omega
  · rcases h with ⟨rfl,rfl,rfl,he7⟩; simp_all; omega

 theorem stopThree (d e c t : Int)
    (hd : 12 ≤ d) (he : 9 ≤ e) (hc : c ≤ 6)
    (cases : (e ≤ 2*c ∧ t ≤ c ∧ d-t ≤ 4*(6-c)) ∨
      (t ≤ 3*c-e ∧ d-t ≤ 3*(6-c)) ∨
      (e ≤ 3*c ∧ t ≤ c ∧ d-t ≤ 3*(6-c))) :
    c=3 ∧ d=12 ∧ e=9 ∧ t=3 := by omega

 theorem stopThreeSaturation (d c t : Int)
    (hd : 12 ≤ d) (hc : c=3) (ht : t=1)
    (hQ : d-t ≤ 3*(6-c)) : False := by omega

 theorem stopFour (d e c t : Int)
    (hd : 12 ≤ d) (he : 11 ≤ e) (hc : c ≤ 6)
    (cases : (e ≤ 2*c ∧ t ≤ c ∧ d-t ≤ 4*(6-c)) ∨
      (t ≤ 3*c-e ∧ d-t ≤ 3*(6-c)) ∨
      (e ≤ 3*c ∧ t ≤ c ∧ d-t ≤ 3*(6-c)) ∨
      (2*t ≤ 5*c-e ∧ d-t ≤ 2*(6-c)) ∨
      (e ≤ 4*c ∧ t ≤ c ∧ d-t ≤ 2*(6-c))) : False := by omega

 theorem codimOneTwo (e c t s : Int) (h1 : t-c ≤ s) (h2 : e ≤ 2*c-s) :
     t ≤ 3*c-e := by omega
 theorem codimOneThree (e c t s : Int) (h1 : t-c ≤ s) (h2 : e ≤ 3*c-2*s) :
     2*t ≤ 5*c-e := by omega

 theorem planeInactive (d e c t : Int) (hd : 12 ≤ d) (he : 6 ≤ e)
    (hc : c ≤ 6) (ht : 1 ≤ t) (ht6 : t ≤ 6) (hprod : c=e*t)
    (hQ : d-t ≤ 5*(6-c)) : False := by
  have ht' : t=1 ∨ t=2 ∨ t=3 ∨ t=4 ∨ t=5 ∨ t=6 := by omega
  rcases ht' with h|h|h|h|h|h <;> subst t <;> simp_all <;> omega

 theorem rankTwoLargeDomain (e c : Int) (he : 11 ≤ e) (hc : c ≤ 6)
    (hQ : e-1 ≤ c) : False := by omega

 theorem improvedSum (n : Int) (hn : 12 ≤ n) :
     n+7*(n-7)+6+5+4+3+2+1 = 8*n-28 := by omega

#print axioms lineCases
#print axioms lineAlternating
#print axioms planeCases
#print axioms planeAlternating
#print axioms stopThree
#print axioms stopThreeSaturation
#print axioms stopFour
#print axioms codimOneTwo
#print axioms codimOneThree
#print axioms planeInactive
#print axioms rankTwoLargeDomain
#print axioms improvedSum
end RankSixTwelve
