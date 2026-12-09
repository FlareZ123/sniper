import Std

namespace RobustSelector

def In (R e : Int) : Prop := 0 ≤ e ∧ e ≤ R
def Sep (D z : Int) : Prop := D ≤ z ∨ z ≤ -D
def WeakSep (D z : Int) : Prop := z = 0 ∨ Sep D z

theorem diff_range (R z : Int) (hR : 0 ≤ R) :
    (∃ x y : Int, In R x ∧ In R y ∧ z = x-y) ↔ -R ≤ z ∧ z ≤ R := by
  unfold In
  constructor
  · rintro ⟨x,y,hx,hy,hz⟩
    omega
  · intro h
    by_cases hz : 0 ≤ z
    · exact ⟨z,0,by omega,by omega,by omega⟩
    · exact ⟨0,-z,by omega,by omega,by omega⟩

theorem sum_range (R z : Int) (hR : 0 ≤ R) :
    (∃ x y : Int, In R x ∧ In R y ∧ z = x+y) ↔ 0 ≤ z ∧ z ≤ 2*R := by
  unfold In
  constructor
  · rintro ⟨x,y,hx,hy,hz⟩
    omega
  · intro h
    by_cases hz : z ≤ R
    · exact ⟨z,0,by omega,by omega,by omega⟩
    · exact ⟨R,z-R,by omega,by omega,by omega⟩

theorem four_range (R z : Int) (hR : 0 ≤ R) :
    (∃ a b c d : Int, In R a ∧ In R b ∧ In R c ∧ In R d ∧ z = a+b-c-d) ↔
      -2*R ≤ z ∧ z ≤ 2*R := by
  constructor
  · rintro ⟨a,b,c,d,ha,hb,hc,hd,hz⟩
    unfold In at *
    omega
  · intro h
    by_cases hz : 0 ≤ z
    · obtain ⟨a,b,ha,hb,hab⟩ := (sum_range R z hR).mpr (by omega)
      exact ⟨a,b,0,0,ha,hb,by simp [In,hR],by simp [In,hR],by omega⟩
    · obtain ⟨c,d,hc,hd,hcd⟩ := (sum_range R (-z) hR).mpr (by omega)
      exact ⟨0,0,c,d,by simp [In,hR],by simp [In,hR],hc,hd,by omega⟩

theorem double_range (R z : Int) (hR : 0 ≤ R) :
    (∃ a b c : Int, In R a ∧ In R b ∧ In R c ∧ z = 2*a-b-c) ↔
      -2*R ≤ z ∧ z ≤ 2*R := by
  constructor
  · rintro ⟨a,b,c,ha,hb,hc,hz⟩
    unfold In at *
    omega
  · intro h
    by_cases hz : 0 ≤ z
    · obtain ⟨b,c,hb,hc,hbc⟩ := (sum_range R (2*R-z) hR).mpr (by omega)
      exact ⟨R,b,c,by simp [In,hR],hb,hc,by omega⟩
    · obtain ⟨b,c,hb,hc,hbc⟩ := (sum_range R (-z) hR).mpr (by omega)
      exact ⟨0,b,c,by simp [In,hR],hb,hc,by omega⟩

theorem interval_threshold (D T W : Int) (hD : 1 ≤ D) (hT : 0 ≤ T) (hW : 0 ≤ W) :
    (∀ z : Int, -W ≤ z → z ≤ W → Sep D (T+z)) ↔ D+W ≤ T := by
  unfold Sep
  constructor
  · intro h
    by_cases hn : D+W ≤ T
    · exact hn
    · by_cases htw : T ≤ W
      · have h0 := h (-T) (by omega) (by omega)
        omega
      · have hm := h (-W) (by omega) (by omega)
        omega
  · intro h z hz1 hz2
    exact Or.inl (by omega)

theorem weak_interval_threshold (D T W : Int) (hD : 2 ≤ D) (hT : 0 ≤ T) (hW : 1 ≤ W) :
    (∀ z : Int, -W ≤ z → z ≤ W → WeakSep D (T+z)) ↔ D+W ≤ T := by
  unfold WeakSep Sep
  constructor
  · intro h
    by_cases hn : D+W ≤ T
    · exact hn
    · by_cases htw : T ≤ W
      · have h1 := h (1-T) (by omega) (by omega)
        omega
      · have hm := h (-W) (by omega) (by omega)
        omega
  · intro h z hz1 hz2
    exact Or.inr (Or.inl (by omega))

end RobustSelector
