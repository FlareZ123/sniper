import ThreeCycleRadical41
import CoverProjection41

namespace ExactRadical41
open AssociatedRadicals6 ThreeCycleRadical41

def Restrict (d : Nat) (T : Color) : Demand := fun v => if T v then d else 0

def Full (T : Color) : Prop := ∀ v, T v=true
def HasEdge (T : Color) : Prop := ∃ v, T v=true ∧ T (next v)=true
def Nonempty (T : Color) : Prop := ∃ v, T v=true

noncomputable def f (T : Color) : Nat := by classical exact if Full T then 1 else 0
noncomputable def e (T : Color) : Nat := by classical exact if ¬Full T ∧ HasEdge T then 1 else 0
noncomputable def i (T : Color) : Nat := by classical exact if ¬Full T ∧ ¬HasEdge T ∧ Nonempty T then 1 else 0
noncomputable def cost (d : Nat) (T : Color) : Nat := by
  classical
  exact if Full T then (5*d+1)/2 else if HasEdge T then 2*d else if Nonempty T then d else 0

theorem full_has_edge {T : Color} (h : Full T) : HasEdge T := ⟨0,h 0,h (next 0)⟩

theorem edge_nonempty {T : Color} (h : HasEdge T) : Nonempty T := by
  obtain ⟨v,hv,_⟩ := h
  exact ⟨v,hv⟩

theorem edgeMax_restrict (d : Nat) (T : Color) : edgeMax (Restrict d T)≤2*d := by
  obtain ⟨v,hv⟩ := max_attained (Restrict d T)
  rw [←hv]
  cases h1 : T v <;> cases h2 : T (next v) <;> simp [Restrict,h1,h2] <;> omega

theorem cost_upper (d : Nat) (T : Color) : Colorable (Restrict d T) (cost d T) := by
  classical
  unfold cost
  split
  · rename_i h
    have hb : edgeMax (Restrict d T)=2*d := by
      have ht : ∀ v, T v=true := h
      simp [edgeMax,Restrict,ht]
      omega
    have hc := cycle_bound (Restrict d T)
    rw [hb] at hc
    exact colorable_mono hc (fun _ => Nat.le_refl _) (by unfold B; omega)
  · rename_i hf
    obtain ⟨z,hz⟩ : ∃ z, T z=false := by
      apply Classical.byContradiction
      intro hn
      apply hf
      intro v
      cases hv : T v
      · exact False.elim (hn ⟨v,hv⟩)
      · rfl
    have hc := zero_colorable (Restrict d T) z (by simp [Restrict,hz])
    apply colorable_mono hc (fun _ => Nat.le_refl _)
    split
    · exact edgeMax_restrict d T
    · rename_i he
      split
      · obtain ⟨v,hv⟩ := max_attained (Restrict d T)
        rw [←hv]
        cases h1 : T v <;> cases h2 : T (next v) <;> simp [Restrict,h1,h2]
        exact False.elim (he ⟨v,h1,h2⟩)
      · rename_i hn
        obtain ⟨v,hv⟩ := max_attained (Restrict d T)
        rw [←hv]
        have ht (w : V) : T w=false := by
          cases hw : T w
          · rfl
          · exact False.elim (hn ⟨w,hw⟩)
        simp [Restrict,ht]

theorem cost_lower (d : Nat) (T : Color) (cs : List Color) (h : Schedule (Restrict d T) cs) : cost d T≤cs.length := by
  classical
  unfold cost
  split
  · rename_i hf
    have hm := schedule_mass_bound h
    have ht : ∀ v, T v=true := hf
    simp [sum5,Restrict,ht] at hm
    omega
  · split
    · rename_i he
      obtain ⟨v,hv,hw⟩ := he
      have hm := schedule_edge_bound h v
      simp [Restrict,hv,hw] at hm
      omega
    · split
      · rename_i hn
        obtain ⟨v,hv⟩ := hn
        have hm := h.2 v
        have hl : countAt cs v≤cs.length := List.countP_le_length
        simp [Restrict,hv] at hm
        omega
      · omega

theorem uniform_cost_iff (d : Nat) (T : Color) (s : Nat) :
    Colorable (Restrict d T) s ↔ cost d T≤s := by
  constructor
  · rintro ⟨cs,hlen,hs⟩
    exact Nat.le_trans (cost_lower d T cs hs) hlen
  · intro h
    exact colorable_mono (cost_upper d T) (fun _ => Nat.le_refl _) h

theorem indicator_bound (T : Color) : f T+e T+i T≤1 := by
  classical
  unfold f e i
  by_cases hf : Full T <;> by_cases he : HasEdge T <;> by_cases hi : Nonempty T <;> simp [hf,he,hi]

theorem double_cost (k : Nat) (T : Color) :
    2*cost (2*k+1) T=(2*k+1)*(5*f T+4*e T+2*i T)+f T := by
  classical
  unfold cost f e i
  by_cases hf : Full T <;> by_cases he : HasEdge T <;> by_cases hi : Nonempty T <;> simp [hf,he,hi] <;> omega

noncomputable def F (T : W → Color) : Nat := sum3 (fun j => f (T j))
noncomputable def E (T : W → Color) : Nat := sum3 (fun j => e (T j))
noncomputable def I (T : W → Color) : Nat := sum3 (fun j => i (T j))

theorem indicator_sum_bound (T : W → Color) : F T+E T+I T≤3 := by
  have h0 := indicator_bound (T 0)
  have h1 := indicator_bound (T 1)
  have h2 := indicator_bound (T 2)
  simp only [F,E,I,sum3]
  omega

theorem sum_cost_iff (d : Nat) (T : W → Color) (s : Nat) :
    Join3 (fun j => Restrict d (T j)) s ↔ sum3 (fun j => cost d (T j))≤s := by
  constructor
  · rintro ⟨cs,hlen,hs⟩
    exact Nat.le_trans (sum3_mono (fun j => cost_lower d (T j) (cs j) (hs j))) hlen
  · intro h
    exact join3_bounds (fun j => cost_upper d (T j)) h

theorem fixed_pattern_arithmetic (d f e i : Nat) (hd : 1≤d) (hf : f+e+i≤3) :
    d*(5*f+4*e+2*i)+f≤12*d ↔
    5*f+4*e+2*i<12 ∨ (5*f+4*e+2*i=12 ∧ f=0) := by
  let c := 5*f+4*e+2*i
  change d*c+f≤12*d ↔ c<12 ∨ (c=12 ∧ f=0)
  by_cases hlt : c<12
  · have hc : f+c≤12 := by
      dsimp [c] at *
      omega
    have hmul := Nat.mul_le_mul_right d (show f+c≤12 from hc)
    rw [Nat.add_mul] at hmul
    have hfd : f≤f*d := by
      have h := Nat.mul_le_mul_left f hd
      simp at h
      exact h
    rw [Nat.mul_comm c d] at hmul
    constructor
    · intro _; exact Or.inl hlt
    · intro _; omega
  · by_cases heq : c=12
    · subst c
      simp [heq] at *
      omega
    · have hgt : 13≤c := by omega
      have hmul := Nat.mul_le_mul_left d hgt
      rw [Nat.mul_comm d 13] at hmul
      constructor
      · intro h; omega
      · intro h; omega

noncomputable def Pattern (T : W → Color) : Prop :=
    5*F T+4*E T+2*I T<12 ∨ (5*F T+4*E T+2*I T=12 ∧ F T=0)

theorem uniform_fixed_pattern (k : Nat) (T : W → Color) :
    Join3 (fun j => Restrict (2*k+1) (T j)) (12*k+6) ↔ Pattern T := by
  rw [sum_cost_iff]
  have h0 := double_cost k (T 0)
  have h1 := double_cost k (T 1)
  have h2 := double_cost k (T 2)
  have hsum : 2*sum3 (fun j => cost (2*k+1) (T j))=(2*k+1)*(5*F T+4*E T+2*I T)+F T := by
    unfold F E I sum3
    simp only [Nat.mul_add] at *
    omega
  have h := fixed_pattern_arithmetic (2*k+1) (F T) (E T) (I T) (by omega) (indicator_sum_bound T)
  unfold Pattern
  omega

#print axioms uniform_cost_iff
#print axioms uniform_fixed_pattern
end ExactRadical41
