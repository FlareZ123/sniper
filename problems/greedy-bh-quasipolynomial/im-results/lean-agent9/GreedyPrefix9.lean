import RepSearch9

set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false

namespace GreedyBh9

def GreedyPrefix (h : Int) : List Int → Prop
  | [] => True
  | x::ws => GreedyPrefix h ws ∧ Bh h (x::ws) ∧ ws.headD 0 < x ∧
      ∀ y : Int, ws.headD 0 < y → y < x → ¬ Bh h (y::ws)

theorem nil_Bh (h : Int) : Bh h [] := by
  intro u v hu hv he
  have hu0 : u=[] := by have h := hu.1; simp at h; exact h
  have hv0 : v=[] := by have h := hv.1; simp at h; exact h
  simp [hu0,hv0]

theorem greedyPrefix_Bh (h : Int) (ws : List Int) (hg : GreedyPrefix h ws) : Bh h ws := by
  cases ws with
  | nil => exact nil_Bh h
  | cons w ws => exact hg.2.1

theorem greedyPrefix_pos (h : Int) (ws : List Int) (hg : GreedyPrefix h ws) :
  ∀ w∈ws, 0<w := by
  induction ws with
  | nil => simp
  | cons w ws ih =>
    have hp := hg.2.2.1
    have ht := ih hg.1
    have hhead : 0≤ws.headD 0 := by
      cases ws with
      | nil => simp
      | cons a as => have h := ht a (by simp); simp; omega
    intro a ha
    simp at ha
    rcases ha with rfl|ha
    · omega
    · exact ht a ha

theorem greedy_extend (h x : Int) (ws : List Int) (hg : GreedyPrefix h ws)
    (hx : ws.headD 0 < x) (had : ¬ Forbidden h ws x)
    (hbad : ∀ y : Int, ws.headD 0 < y → y < x → Forbidden h ws y) :
    GreedyPrefix h (x::ws) := by
  refine ⟨hg,(prepend_Bh_iff h ws x).mpr ⟨greedyPrefix_Bh h ws hg,had⟩,hx,?_⟩
  intro y hy hyx
  exact forbidden_not_Bh h ws y (hbad y hy hyx)

def checkNext (h : Int) (ws : List Int) (x : Int) : Bool :=
  decide (ws.headD 0 < x) && !(forbiddenSearch h ws x) &&
    (intRange (ws.headD 0+1) (x-1)).all (forbiddenSearch h ws)

theorem checkNext_sound (h x : Int) (ws : List Int) (hg : GreedyPrefix h ws)
    (hc : checkNext h ws x = true) : GreedyPrefix h (x::ws) := by
  have hp := greedyPrefix_pos h ws hg
  unfold checkNext at hc
  simp only [Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at hc
  rcases hc with ⟨⟨hx,had⟩,hbad⟩
  apply greedy_extend h x ws hg hx
  · intro hf
    have hs := (forbiddenSearch_correct h x ws hp).mpr hf
    rw [had] at hs; contradiction
  · intro y hy hyx
    have hr := (mem_intRange _ _ _).mpr (show ws.headD 0+1≤y ∧ y≤x-1 by omega)
    exact (forbiddenSearch_correct h y ws hp).mp (List.all_eq_true.mp hbad y hr)

def checkPrefix (h : Int) : List Int → Bool
  | [] => true
  | x::ws => checkPrefix h ws && checkNext h ws x

theorem checkPrefix_sound (h : Int) (ws : List Int) (hc : checkPrefix h ws=true) : GreedyPrefix h ws := by
  induction ws with
  | nil => trivial
  | cons w ws ih =>
    simp only [checkPrefix,Bool.and_eq_true] at hc
    exact checkNext_sound h w ws (ih hc.1) hc.2

-- All numbers here are the literal first five positive values of the original sequence.
theorem small1 : GreedyPrefix 1 [5,4,3,2,1] := checkPrefix_sound _ _ (by decide)
theorem small2 : GreedyPrefix 2 [20,12,7,3,1] := checkPrefix_sound _ _ (by decide)
theorem small3 : GreedyPrefix 3 [71,32,13,4,1] := checkPrefix_sound _ _ (by decide)
theorem small4 : GreedyPrefix 4 [153,55,21,5,1] := checkPrefix_sound _ _ (by decide)
theorem small5 : GreedyPrefix 5 [366,108,31,6,1] := checkPrefix_sound _ _ (by decide)

#print axioms checkPrefix_sound
#print axioms small1
#print axioms small2
#print axioms small3
#print axioms small4
#print axioms small5
end GreedyBh9
