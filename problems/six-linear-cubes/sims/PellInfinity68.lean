import Std
namespace PellInfinity68
set_option maxHeartbeats 0

theorem sqmod5_zero (a : Int) (h : (a*a)%5=0) : a%5=0 := by
  rw [Int.mul_emod] at h
  have h0 := Int.emod_nonneg a (by decide : (5:Int) ≠ 0)
  have h1 := Int.emod_lt_of_pos a (by decide : (0:Int) < 5)
  have hh : a%5=0 ∨ a%5=1 ∨ a%5=2 ∨ a%5=3 ∨ a%5=4 := by omega
  rcases hh with h'|h'|h'|h'|h' <;> simp [h'] at h ⊢

theorem binary5 (b c : Int) (h : (b*b-2*c*c)%5=0) : b%5=0 ∧ c%5=0 := by
  have eb : b=5*(b/5)+b%5 := by omega
  have ec : c=5*(c/5)+c%5 := by omega
  have E : b*b-2*c*c=5*(5*(b/5)*(b/5)+2*(b/5)*(b%5)-10*(c/5)*(c/5)-4*(c/5)*(c%5)) + ((b%5)*(b%5)-2*(c%5)*(c%5)) := by grind
  have H := congrArg (fun z : Int => z%5) E
  rw [h] at H
  have hh : ((b%5)*(b%5)-2*(c%5)*(c%5))%5=0 := by omega
  have b0 := Int.emod_nonneg b (by decide : (5:Int)≠0)
  have b1 := Int.emod_lt_of_pos b (by decide : (0:Int)<5)
  have c0 := Int.emod_nonneg c (by decide : (5:Int)≠0)
  have c1 := Int.emod_lt_of_pos c (by decide : (0:Int)<5)
  have hb : b%5=0 ∨ b%5=1 ∨ b%5=2 ∨ b%5=3 ∨ b%5=4 := by omega
  have hc : c%5=0 ∨ c%5=1 ∨ c%5=2 ∨ c%5=3 ∨ c%5=4 := by omega
  rcases hb with hb'|hb'|hb'|hb'|hb' <;> rcases hc with hc'|hc'|hc'|hc'|hc' <;> simp [hb',hc'] at hh ⊢

theorem divisible5 (a b c : Int) (h : 2*a*a+5*b*b=10*c*c) :
  a%5=0 ∧ b%5=0 ∧ c%5=0 := by
  have hsq : (a*a)%5=0 := by
    have H : 2*(a*a)=5*(2*c*c-b*b) := by grind
    omega
  have ha := sqmod5_zero a hsq
  have ea : a=5*(a/5) := by omega
  have H : b*b-2*c*c=5*(-2*(a/5)*(a/5)) := by grind
  have hb : (b*b-2*c*c)%5=0 := by omega
  exact ⟨ha,binary5 b c hb⟩

theorem anisotropic (a b c : Int) (h : 2*a*a+5*b*b=10*c*c) : a=0 ∧ b=0 ∧ c=0 := by
  by_cases hz : a=0 ∧ b=0 ∧ c=0
  · exact hz
  obtain ⟨ha,hb,hc⟩ := divisible5 a b c h
  have ea : a=5*(a/5) := by omega
  have eb : b=5*(b/5) := by omega
  have ec : c=5*(c/5) := by omega
  have H : 2*(a/5)*(a/5)+5*(b/5)*(b/5)=10*(c/5)*(c/5) := by grind
  have eA : a.natAbs=5*(a/5).natAbs := by
    have E:=congrArg Int.natAbs ea
    simpa [Int.natAbs_mul] using E
  have eB : b.natAbs=5*(b/5).natAbs := by
    have E:=congrArg Int.natAbs eb
    simpa [Int.natAbs_mul] using E
  have eC : c.natAbs=5*(c/5).natAbs := by
    have E:=congrArg Int.natAbs ec
    simpa [Int.natAbs_mul] using E
  have pos : 0 < a.natAbs+b.natAbs+c.natAbs := by omega
  have small : (a/5).natAbs+(b/5).natAbs+(c/5).natAbs<a.natAbs+b.natAbs+c.natAbs := by omega
  obtain ⟨hA,hB,hC⟩ := anisotropic (a/5) (b/5) (c/5) H
  omega
termination_by a.natAbs+b.natAbs+c.natAbs

#print axioms sqmod5_zero
#print axioms binary5
#print axioms divisible5
#print axioms anisotropic
end PellInfinity68
