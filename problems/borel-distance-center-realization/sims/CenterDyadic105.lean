import Std

namespace CenterDyadic105

-- Hole coordinates are integral; t is twice the missing distance.
def shape (e o x : Int) : Prop :=
  (0 <= x ∧ x <= 2 * (e-1) ∧ x % 2 = 0) ∨
  (e-o <= x ∧ x <= e+o-2 ∧ x % 2 = 1)

def defect2 (e o t : Int) : Prop :=
  ∃ x y : Int, shape e o x ∧ shape e o y ∧ x < y ∧ y-x=t ∧
    ¬ ∃ z : Int, shape e o z ∧ 2*z=x+y

theorem cross_odd_distinct (x y : Int) (hx : x % 2 = 1)
    (_hy : y % 2 = 1) (k : Int) (hk : k % 2 = 0) (h : x = k*y) : False := by
  have hky : (k*y) % 2 = 0 := by
    rw [Int.mul_emod, hk]
    simp
  omega

theorem shape_spectrum (e o t : Int) (he : e >= o) (ho : 1 <= o)
    (hp : (e-o) % 2 = 1) :
    defect2 e o t ↔
    (0 < t ∧ t <= e+o-2 ∧ t % 2 = 1) ∨
    (∃ j : Int, t=2*j ∧ 0<j ∧ j<e-o ∧ j%2=1) := by
  constructor
  · rintro ⟨x,y,hx,hy,hxy,ht,hm⟩
    unfold shape at hx hy
    rcases hx with hx | hx <;> rcases hy with hy | hy
    · have hte : t % 2 = 0 := by omega
      let j : Int := t/2
      have hj : t=2*j := by dsimp [j]; omega
      have hjp : 0<j := by omega
      have hjodd : j%2=1 := by
        by_cases hn : j%2=1
        · exact hn
        · exfalso
          apply hm
          refine ⟨x+j, Or.inl ?_, ?_⟩ <;> omega
      have hjs : j<e-o := by
        by_cases hn : j<e-o
        · exact hn
        · exfalso
          apply hm
          refine ⟨x+j, Or.inr ?_, ?_⟩ <;> omega
      exact Or.inr ⟨j,hj,hjp,hjs,hjodd⟩
    · exact Or.inl ⟨by omega,by omega,by omega⟩
    · exact Or.inl ⟨by omega,by omega,by omega⟩
    · exfalso
      have hte : t % 2 = 0 := by omega
      let j : Int := t/2
      have hj : t=2*j := by dsimp [j]; omega
      apply hm
      refine ⟨x+j, ?_, by omega⟩
      by_cases hjp : j%2=0
      · exact Or.inr ⟨by omega,by omega,by omega⟩
      · exact Or.inl ⟨by omega,by omega,by omega⟩
  · intro h
    rcases h with ⟨htp,htb,hto⟩ | ⟨j,hj,hjp,hjb,hjo⟩
    · by_cases h : t <= e-o
      · refine ⟨e-o-t,e-o,Or.inl ?_,Or.inr ?_,by omega,by omega,?_⟩
        · omega
        · omega
        · rintro ⟨z,hz,hzm⟩
          omega
      · refine ⟨0,t,Or.inl ?_,Or.inr ?_,by omega,by omega,?_⟩
        · omega
        · omega
        · rintro ⟨z,hz,hzm⟩
          omega
    · refine ⟨0,2*j,Or.inl ?_,Or.inl ?_,by omega,by omega,?_⟩
      · omega
      · omega
      · rintro ⟨z,hz,hzm⟩
        unfold shape at hz
        rcases hz with hz | hz <;> omega

#print axioms cross_odd_distinct
#print axioms shape_spectrum

end CenterDyadic105
