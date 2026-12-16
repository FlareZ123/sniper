import Box45

set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

namespace GreedyBh9
namespace Box45

def digits : List Int → Int → List Int
  | [], _ => []
  | w::ws, x => (x/w)::digits ws (x%w)

theorem digits_sound (ws : List Int) (x : Int) (hw : ∀ w∈ws, 0<w)
    (hlast : ws.getLast?=some 1) (hx : 0≤x) :
    Canon ws (digits ws x) ∧ dot ws (digits ws x)=x := by
  induction ws generalizing x with
  | nil => simp at hlast
  | cons w ws ih =>
    have hp := hw w (by simp)
    have hdiv : 0≤x/w := (Int.le_ediv_iff_mul_le hp).mpr (by simpa using hx)
    have hr0 := Int.emod_nonneg x (by omega : w≠0)
    have hrlt := Int.emod_lt_of_pos x hp
    cases ws with
    | nil =>
      have hw1 : w=1 := by simpa using hlast
      subst w
      simp [digits,dot,Canon,hx]
    | cons v vs =>
      have hwt : ∀ u∈v::vs, 0<u := fun u hu => hw u (by simp [hu])
      have hlt : (v::vs).getLast?=some 1 := by simpa using hlast
      obtain ⟨hc,hd⟩ := ih (x%w) hwt hlt hr0
      refine ⟨⟨hdiv,by simpa [hd] using hrlt,hc⟩,?_⟩
      change w*(x/w)+dot (v::vs) (digits (v::vs) (x%w))=x
      rw [hd]
      exact Int.mul_ediv_add_emod x w

theorem canon_nonneg (ws ds : List Int) (hw : ∀ w∈ws, 0<w)
    (hc : Canon ws ds) : 0≤dot ws ds := by
  induction ws generalizing ds with
  | nil => simp [dot]
  | cons w ws ih =>
    cases ds with
    | nil => simp [Canon] at hc
    | cons d ds =>
      have hw0 := hw w (by simp)
      have hwt : ∀ u∈ws, 0<u := fun u hu => hw u (by simp [hu])
      have hh := ih ds hwt hc.2.2
      have hm := Int.mul_nonneg (by omega : 0≤w) hc.1
      simp only [dot]
      omega

def tailBox : Int → List Int → Box
  | _, [] => []
  | prev, w::ws => (0,(prev-1)/w)::tailBox w ws

theorem tail_inside (prev : Int) (ws ds : List Int) (hw : ∀ w∈ws, 0<w)
    (hc : Canon ws ds) (hprev : dot ws ds<prev) : Inside (tailBox prev ws) ds := by
  induction ws generalizing prev ds with
  | nil => cases ds <;> simp [Canon,Inside,tailBox] at *
  | cons w ws ih =>
    cases ds with
    | nil => simp [Canon] at hc
    | cons d ds =>
      have hw0 := hw w (by simp)
      have hwt : ∀ u∈ws, 0<u := fun u hu => hw u (by simp [hu])
      have hh := canon_nonneg ws ds hwt hc.2.2
      have hmul : d*w≤prev-1 := by
        simp only [dot,Int.mul_comm w d] at hprev
        omega
      have hdiv := (Int.le_ediv_iff_mul_le hw0).mpr hmul
      exact ⟨hc.1,hdiv,ih w ds hwt hc.2.2 hc.2.1⟩

def rootBox (ws : List Int) (l r : Int) : Box :=
  (l,r)::tailBox (ws.headD 0) ws.tail

-- A cover of the earlier top layers and one of the final partial layer
-- suffice for the entire (potentially enormous) lower interval.
def Lower (h : Int) (ws : List Int) (T : Int) : Prop :=
  ((1 < T / ws.headD 0) → Covers h ws (ws.headD 0 - 1) (rootBox ws 1 (T / ws.headD 0 - 1))) ∧
  ((0 < T % ws.headD 0) → Covers h ws (T % ws.headD 0 - 1) (rootBox ws (T / ws.headD 0) (T / ws.headD 0)))

theorem lower_sound (h : Int) (ws : List Int) (T : Int)
    (hw : ∀ w∈ws, 0<w) (hlast : ws.getLast?=some 1) (hcov : Lower h ws T) :
    ∀ x : Int, ws.headD 0 < x → x<T → Forbidden h ws x := by
  intro x hx hT
  cases ws with
  | nil => simp at hlast
  | cons w ws =>
    simp only [Lower, List.headD_cons] at hcov
    have hw0 := hw w (by simp)
    have hwt : ∀ u∈ws, 0<u := fun u hu => hw u (by simp [hu])
    have hx' : w<x := hx
    have hx0 : 0≤x := by omega
    obtain ⟨hc,hd⟩ := digits_sound (w::ws) x hw hlast hx0
    let d := digits ws (x%w)
    have hc' : Canon (w::ws) ((x/w)::d) := hc
    have hd' : dot (w::ws) ((x/w)::d)=x := hd
    have hdi : Inside (tailBox w ws) d := tail_inside w ws d hwt hc'.2.2 hc'.2.1
    have hdot : dot ws d=x%w := by
      have hh := Int.mul_ediv_add_emod x w
      simp only [dot] at hd'
      omega
    have hd1 : 1≤x/w := (Int.le_ediv_iff_mul_le hw0).mpr (by simp; omega)
    have hd2 : x/w≤T/w := Int.ediv_le_ediv hw0 (by omega : x≤T)
    have hr : dot ws d≤w-1 := by
      have hr' := hc'.2.1
      omega
    rw [←hd']
    by_cases hlt : x/w<T/w
    · have hfull : 1<T/w := by omega
      have hcover := hcov.1 hfull
      exact hcover ((x/w)::d) ⟨hd1,by omega,hdi⟩ hc' hr
    · have heq : x/w=T/w := by omega
      have hrem : x%w<T%w := by
        have he1 := Int.mul_ediv_add_emod x w
        have he2 := Int.mul_ediv_add_emod T w
        rw [heq] at he1
        omega
      have hr0 := Int.emod_nonneg x (by omega : w≠0)
      have hpartial : 0<T%w := by omega
      have hcover := hcov.2 hpartial
      exact hcover ((x/w)::d) ⟨by omega,by omega,hdi⟩ hc' (by simp; omega)

theorem extend_cover (h : Int) (ws : List Int) (T : Int)
    (hg : GreedyPrefix h ws) (hlast : ws.getLast?=some 1)
    (hT : ws.headD 0<T) (hgood : forbiddenSearch h ws T=false)
    (hlow : Lower h ws T) : GreedyPrefix h (T::ws) := by
  have hw := greedyPrefix_pos h ws hg
  apply greedy_extend h T ws hg hT
  · intro hf
    have hh := (forbiddenSearch_correct h T ws hw).mpr hf
    rw [hgood] at hh
    contradiction
  · exact lower_sound h ws T hw hlast hlow

#print axioms lower_sound
#print axioms extend_cover
end Box45
end GreedyBh9
