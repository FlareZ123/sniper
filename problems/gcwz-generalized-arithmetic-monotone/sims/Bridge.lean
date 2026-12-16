import Std

namespace MonotoneBridge

/-- Integer Bezout coefficients for the gcd of naturals. -/
theorem bezout (a b : Nat) : ∃ x y : Int, x*(a:Int)+y*(b:Int)=(a.gcd b:Int) := by
  by_cases ha : a = 0
  · subst a
    exact ⟨0,1,by simp⟩
  · have hlt : b % a < a := Nat.mod_lt _ (Nat.pos_of_ne_zero ha)
    obtain ⟨x,y,h⟩ := bezout (b % a) a
    refine ⟨y-x*(b/a:Int),x,?_⟩
    rw [Nat.gcd_rec a b]
    have heq : (b%a:Int) + (b/a:Int)*(a:Int) = (b:Int) := by
      have H : b % a + (b/a)*a = b := by simpa [Nat.mul_comm] using Nat.mod_add_div b a
      exact_mod_cast H
    calc
      (y-x*(b/a:Int))*(a:Int)+x*(b:Int) = x*((b:Int)-(b/a:Int)*(a:Int))+y*(a:Int) := by grind
      _ = x*(b%a:Int)+y*(a:Int) := by
        have hh : (b:Int)-(b/a:Int)*(a:Int) = (b%a:Int) := by omega
        rw [hh]
      _ = _ := h
termination_by a

/-- Solve B*y + E*w = B*E-a, with both positive and y+w<E. -/
theorem primitive_bridge (a B E : Int) (ha : 0 < a) (hB : a < B) (hE : B < E)
    (hc : Int.gcd B E = 1) : ∃ x y w : Int,
    2 <= x ∧ 1 <= y ∧ 1 <= w ∧ x+y+w=E+1 ∧ B*y+E*w=B*E-a := by
  have hBp : 0 <= B := by omega
  have hEp : 0 < E := by omega
  obtain ⟨u,v,huv⟩ := bezout B.toNat E.toNat
  have hbez : u*B+v*E=1 := by
    have hb : (B.toNat:Int)=B := Int.toNat_of_nonneg hBp
    have he : (E.toNat:Int)=E := Int.toNat_of_nonneg (by omega)
    have hg : Nat.gcd B.toNat E.toNat = 1 := by
      rw [← Int.gcd_natCast_natCast,hb,he,hc]
    rw [hb,he,hg] at huv
    exact huv
  let y := (-a*u)%E
  let j := (-a*u)/E
  have hy0 : 0 <= y := Int.emod_nonneg _ (by omega)
  have hyE : y < E := Int.emod_lt_of_pos _ hEp
  have hyj : y+E*j= -a*u := Int.emod_add_mul_ediv _ _
  let w := B-a*v+B*j
  have hval : B*y+E*w=B*E-a := by
    dsimp [w]
    calc
      B*y+E*(B-a*v+B*j) = B*E+B*(y+E*j)-a*(v*E) := by grind
      _ = B*E-a*(u*B+v*E) := by rw [hyj]; grind
      _ = B*E-a := by rw [hbez]; simp
  have hw : 1 <= w := by
    have H : B <= B*(E-y) := by
      have hh := Int.mul_le_mul_of_nonneg_left (show 1 <= E-y by omega) hBp
      simpa using hh
    have eqw : E*w = B*(E-y)-a := by rw [Int.mul_sub]; omega
    by_cases hn : 1 <= w
    · exact hn
    · have hz : E*w <= 0 := Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)
      omega
  have hy : 1 <= y := by
    by_cases hn : 1 <= y
    · exact hn
    · have hz : y=0 := by omega
      have hdiv : E ∣ a := by
        refine ⟨B-w, ?_⟩
        rw [Int.mul_sub,Int.mul_comm E B]
        simp [hz] at hval
        omega
      have hm := Int.emod_eq_zero_of_dvd hdiv
      rw [Int.emod_eq_of_lt (by omega) (by omega)] at hm
      omega
  have hsum : y+w <= E-1 := by
    by_cases hn : y+w <= E-1
    · exact hn
    · have hh := Int.mul_le_mul_of_nonneg_left (show E <= y+w by omega) hBp
      rw [Int.mul_add] at hh
      have hh2 := Int.mul_le_mul_of_nonneg_right (show B <= E by omega) (show 0 <= w by omega)
      omega
  exact ⟨E+1-y-w,y,w,by omega,hy,hw,by omega,hval⟩

/-- The prescribed first coordinate in the h <= d branch fails for <4,11,14>. -/
theorem recipe_counterexample :
    ¬ ∃ y w : Int, 0 <= y ∧ 0 <= w ∧ 5+y+w=11 ∧ 4*5+11*y+14*w=110 := by
  intro ⟨y,w,hy,hw,hl,hv⟩
  omega

/-- A valid replacement bridge for the same factorization pair. -/
theorem replacement_witness :
    3*4+7*14=110 ∧ 10*11=110 ∧ 2*4+8*11+14=110 ∧ 2+8+1=11 := by decide

#print axioms primitive_bridge
#print axioms recipe_counterexample
#print axioms replacement_witness

end MonotoneBridge
