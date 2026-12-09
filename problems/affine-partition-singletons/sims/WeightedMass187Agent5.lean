import Std
namespace WeightedMass187Agent5
set_option maxHeartbeats 1000000

theorem high_line_conflict (d e J V : Nat)
    (he : e = 7+d) (hcap : e <= 13) (hJ : J <= 12)
    (hUpper : V <= d*d+17*d)
    (hLower : e*(e-1) <= V+J) : False := by
  have hd : d <= 6 := by omega
  have cases : d=0 ∨ d=1 ∨ d=2 ∨ d=3 ∨ d=4 ∨ d=5 ∨ d=6 := by omega
  rcases cases with h0|h1|h2|h3|h4|h5|h6 <;> subst d <;> subst e <;> omega

theorem middle_defect (e : Nat) (he : 5 <= e) (h : 204*e <= 886) : False := by omega

theorem defects8to11 (e F U : Nat)
    (he : 8 <= e ∧ e <= 11) (hF : 204*e <= 886+50*F)
    (hU : U <= 12+17*e) (hC : 324*F <= U*(F+17)) : False := by
  have cases : e=8 ∨ e=9 ∨ e=10 ∨ e=11 := by omega
  have hM : U*(F+17) <= (12+17*e)*(F+17) := Nat.mul_le_mul_right (F+17) hU
  have hC2 : 324*F <= (12+17*e)*(F+17) := Nat.le_trans hC hM
  rw [Nat.mul_add] at hC2
  rcases cases with h8|h9|h10|h11 <;> subst e <;> omega

theorem defect12_geometry (F U : Nat) (hF : 32 <= F) (hU : U <= 216)
    (hC : 324*F <= U*(F+17)) : F <= 34 ∧ 212 <= U := by
  have hM := Nat.mul_le_mul_right (F+17) hU
  have hF2 : 324*F <= 216*(F+17) := Nat.le_trans hC hM
  rw [Nat.mul_add] at hF2
  have hF3 : F <= 34 := by omega
  by_cases h : 212 <= U
  · exact ⟨hF3,h⟩
  · have hU2 : U <= 211 := by omega
    have hM2 := Nat.mul_le_mul_right (F+17) hU2
    have hF4 : 324*F <= 211*(F+17) := Nat.le_trans hC hM2
    rw [Nat.mul_add] at hF4
    omega

theorem defect12_collision (X Y V : Nat) (hX : 11 <= X) (hT : X+Y <= 15)
    (hV : V <= 5*X+Y*(Y+1)) (hL : 120 <= V) : False := by
  have hY : Y<=4 := by omega
  have c : Y=0 ∨ Y=1 ∨ Y=2 ∨ Y=3 ∨ Y=4 := by omega
  rcases c with h0|h1|h2|h3|h4 <;> subst Y <;> omega

theorem defect13_star (R F U : Nat) (hR : 10 <= R ∧ R <= 13) (hF : 36 <= F)
    (hU : 1+17*R <= U) (hmax : U <= 233)
    (hC : (18-R)*(18-R)*(F-R) <= (U-(1+17*R))*(F-R+17-R)) :
    R<=11 ∧ (R=10 → 222<=U) ∧ (R=11 → 228<=U) := by
  have c : R=10 ∨ R=11 ∨ R=12 ∨ R=13 := by omega
  rcases c with h10|h11|h12|h13 <;> subst R
  · have hEq : F-10+17-10 = F-3 := by omega
    rw [hEq] at hC
    simp only [Nat.reduceAdd, Nat.reduceMul, Nat.reduceSub] at hC
    have H : 222 <= U := by
      by_cases hn : 222 <= U
      · exact hn
      · have H1 : U-171 <= 50 := by omega
        have H2 := Nat.mul_le_mul_right (F-3) H1
        omega
    omega
  · have hEq : F-11+17-11 = F-5 := by omega
    rw [hEq] at hC
    simp only [Nat.reduceAdd, Nat.reduceMul, Nat.reduceSub] at hC
    have H : 228<=U := by
      by_cases hn : 228<=U
      · exact hn
      · have H1 : U-188 <= 39 := by omega
        have H2 := Nat.mul_le_mul_right (F-5) H1
        omega
    omega
  · have hEq : F-12+17-12 = F-7 := by omega
    rw [hEq] at hC
    simp only [Nat.reduceAdd, Nat.reduceMul, Nat.reduceSub] at hC
    have H1 : U-205 <= 28 := by omega
    have H2 := Nat.mul_le_mul_right (F-7) H1
    omega
  · have hEq : F-13+17-13 = F-9 := by omega
    rw [hEq] at hC
    simp only [Nat.reduceAdd, Nat.reduceMul, Nat.reduceSub] at hC
    have H1 : U-222 <= 11 := by omega
    have H2 := Nat.mul_le_mul_right (F-9) H1
    omega

theorem defect13_R10 (X Y V : Nat) (hX : 18<=X) (hT : X+Y<=23)
    (hV : V<=6*X+Y*(Y+1)) (hL : 144<=V) : False := by
  have hY : Y<=5 := by omega
  have c : Y=0 ∨ Y=1 ∨ Y=2 ∨ Y=3 ∨ Y=4 ∨ Y=5 := by omega
  rcases c with h0|h1|h2|h3|h4|h5 <;> subst Y <;> omega

theorem defect13_Rsmall (X Y V : Nat) (hX : 20<=X) (hT : X+Y<=24)
    (hV : V<=6*X+Y*(Y+1)) (hL : 144<=V) : X=24 ∧ Y=0 ∧ V=144 := by
  have hY : Y<=4 := by omega
  have c : Y=0 ∨ Y=1 ∨ Y=2 ∨ Y=3 ∨ Y=4 := by omega
  rcases c with h0|h1|h2|h3|h4 <;> subst Y <;> omega

theorem defect13_equality_impossible (n : Nat) (h : 5*n=24) : False := by omega

theorem defects3and4 (e J n Mh : Nat) (he : e=3 ∨ e=4)
    (hH : Mh+J<=e*(e-1))
    (hN : 272*e+110+5*307 <= 17*J+5*(17*e+198+n))
    (hI : e*n<=9*(18*e+11)+9*Mh) : False := by
  rcases he with h3|h4 <;> subst e <;> omega

theorem simple_point_score (n0 excess : Nat) (hn : n0<=8) (hx : excess=10+n0) :
    7*n0+8*excess<=200 := by omega

theorem mass47_score_conflict : ¬ (14*695 <= 47*200) := by decide

#print axioms high_line_conflict
#print axioms middle_defect
#print axioms defects8to11
#print axioms defect12_geometry
#print axioms defect12_collision
#print axioms defect13_star
#print axioms defect13_R10
#print axioms defect13_Rsmall
#print axioms defect13_equality_impossible
#print axioms defects3and4
#print axioms simple_point_score
#print axioms mass47_score_conflict
end WeightedMass187Agent5
