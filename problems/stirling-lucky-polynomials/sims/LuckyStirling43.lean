
import Std
set_option linter.unusedSimpArgs false
namespace LuckyStirling43

inductive Stirling : Nat → List Nat → Prop where
  | empty : Stirling 0 []
  | step {n : Nat} (pre suf : List Nat) : Stirling n (pre++suf) →
      Stirling (n+1) (pre++[n+1,n+1]++suf)

def Avoid (w : List Nat) : Prop :=
  ∀ i x : Nat, x≤i → ¬ [i,x,i].Sublist w

def LiteralStirling (n : Nat) (w : List Nat) : Prop :=
  (∀ p∈w, 1≤p ∧ p≤n) ∧ (∀ p, 1≤p → p≤n → w.count p=2) ∧ Avoid w

theorem stirling_bounds {n : Nat} {w : List Nat} (h : Stirling n w) :
    ∀ p∈w, 1≤p ∧ p≤n := by
  induction h with
  | empty => simp
  | @step n pre suf h ih =>
    intro p hp
    simp at hp
    rcases hp with hp|he|hp
    · have := ih p (by simp [hp])
      omega
    · omega
    · have := ih p (by simp [hp])
      omega

theorem stirling_length {n : Nat} {w : List Nat} (h : Stirling n w) :
    w.length=2*n := by
  induction h with
  | empty => rfl
  | @step n pre suf h ih =>
    simp at ih ⊢
    omega

theorem stirling_count {n : Nat} {w : List Nat} (h : Stirling n w) :
    ∀ p, 1≤p → p≤n → w.count p=2 := by
  induction h with
  | empty => omega
  | @step n pre suf h ih =>
    intro p hp hpn
    by_cases he : p=n+1
    · subst p
      have hpre : n+1∉pre := by
        intro hm
        have := stirling_bounds h (n+1) (by simp [hm])
        omega
      have hsuf : n+1∉suf := by
        intro hm
        have := stirling_bounds h (n+1) (by simp [hm])
        omega
      simp [List.count_append,List.count_eq_zero_of_not_mem hpre,List.count_eq_zero_of_not_mem hsuf]
    · have hc := ih p hp (by omega)
      simp [List.count_append,he,Ne.symm he] at hc ⊢
      omega

theorem sublist_drop_left {a : Nat} {r p q : List Nat} (hn : a∉p)
    (h : (a::r).Sublist (p++q)) : (a::r).Sublist q := by
  obtain ⟨u,v,hu,hup,hvq⟩ := List.sublist_append_iff.mp h
  cases u with
  | nil => simp only [List.nil_append] at hu
           subst v
           exact hvq
  | cons c u =>
    simp only [List.cons_append,List.cons.injEq] at hu
    have he := hu.1
    subst c
    exact False.elim (hn (hup.mem (by simp)))

theorem stirling_avoid {n : Nat} {w : List Nat} (h : Stirling n w) : Avoid w := by
  induction h with
  | empty =>
    intro i x hx hh
    have := hh.length_le
    simp at this
  | @step n pre suf h ih =>
    intro i x hxi hh
    have hib := stirling_bounds (Stirling.step pre suf h) i (hh.mem (by simp))
    by_cases hi : i=n+1
    · subst i
      have hpre : n+1∉pre := by
        intro hm
        have := stirling_bounds h (n+1) (by simp [hm])
        omega
      have hsuf : n+1∉suf := by
        intro hm
        have := stirling_bounds h (n+1) (by simp [hm])
        omega
      have hh' : [n+1,x,n+1].Sublist ([n+1,n+1]++suf) :=
        sublist_drop_left hpre (by simpa [List.append_assoc] using hh)
      have hh'' : [n+1,x,n+1].Sublist (suf.reverse++[n+1,n+1]) := by
        simpa [List.reverse_append] using hh'.reverse
      have hh''' : [n+1,x,n+1].Sublist [n+1,n+1] :=
        sublist_drop_left (by simpa using hsuf) hh''
      have hl := hh'''.length_le
      simp at hl
    · let f : Nat → Bool := fun p => p != n+1
      have hfi : f i=true := by simp [f,hi]
      have hfx : f x=true := by
        have hx : x≠n+1 := by omega
        simp [f,hx]
      have hpre : pre.filter f=pre := by
        apply List.filter_eq_self.mpr
        intro p hp
        have := stirling_bounds h p (by simp [hp])
        have he : p≠n+1 := by omega
        simp [f,he]
      have hsuf : suf.filter f=suf := by
        apply List.filter_eq_self.mpr
        intro p hp
        have := stirling_bounds h p (by simp [hp])
        have he : p≠n+1 := by omega
        simp [f,he]
      have hf := hh.filter f
      simp only [List.filter_append,hpre,hsuf,List.filter_cons,hfi,hfx,ite_true,List.filter_nil] at hf
      have hmax : f (n+1)=false := by simp [f]
      simpa [hmax] using ih i x hxi (by simpa [hmax] using hf)

theorem two_occurrences {m : Nat} {w : List Nat} (hc : w.count m=2) :
    ∃ pre mid suf, w=pre++m::(mid++m::suf) := by
  have hm : m∈w := List.count_pos_iff.mp (by omega)
  obtain ⟨p,q,hpq⟩ := List.append_of_mem hm
  subst w
  simp [List.count_append,List.count_cons] at hc
  by_cases hp : m∈p
  · obtain ⟨u,v,huv⟩ := List.append_of_mem hp
    subst p
    exact ⟨u,v,q,by simp [List.append_assoc]⟩
  · have hz := List.count_eq_zero_of_not_mem hp
    have hq : m∈q := List.count_pos_iff.mp (by omega)
    obtain ⟨v,u,hvu⟩ := List.append_of_mem hq
    subst q
    exact ⟨p,v,u,rfl⟩

theorem literal_stirling_iff (n : Nat) (w : List Nat) :
    Stirling n w ↔ LiteralStirling n w := by
  constructor
  · intro h
    exact ⟨stirling_bounds h,stirling_count h,stirling_avoid h⟩
  · induction n generalizing w with
    | zero =>
      intro h
      cases w with
      | nil => exact Stirling.empty
      | cons p w =>
        have := h.1 p (by simp)
        omega
    | succ n ih =>
      intro h
      obtain ⟨pre,mid,suf,hw⟩ := two_occurrences (h.2.1 (n+1) (by omega) (by omega))
      have hmid : mid=[] := by
        cases mid with
        | nil => rfl
        | cons x mid =>
          have hx := h.1 x (by simp [hw])
          have hh : [n+1,x,n+1].Sublist w := by
            rw [hw]
            have hx' : [x].Sublist (x::mid) := (List.nil_sublist mid).cons_cons x
            have hm' : [n+1].Sublist ((n+1)::suf) := (List.nil_sublist suf).cons_cons (n+1)
            exact (List.nil_sublist pre).append ((hx'.append hm').cons_cons (n+1))
          exact False.elim (h.2.2 (n+1) x (by omega) hh)
      subst mid
      simp only [List.nil_append] at hw
      subst w
      have hc := h.2.1 (n+1) (by omega) (by omega)
      simp [List.count_append,List.count_cons] at hc
      have hpre : n+1∉pre := List.count_eq_zero.mp (by omega)
      have hsuf : n+1∉suf := List.count_eq_zero.mp (by omega)
      have hnew : LiteralStirling n (pre++suf) := by
        refine ⟨?_,?_,?_⟩
        · intro p hp
          have hp' := h.1 p (by simp at hp ⊢; exact hp.elim Or.inl (fun h => Or.inr (Or.inr h)))
          have hne : p≠n+1 := by
            intro he
            subst p
            simp [hpre,hsuf] at hp
          omega
        · intro p hp hpn
          have hc' := h.2.1 p hp (by omega)
          have hne : p≠n+1 := by omega
          simp [List.count_append,List.count_cons,hne,Ne.symm hne] at hc' ⊢
          omega
        · intro i x hx hh
          have hsub : (pre++suf).Sublist (pre++(n+1)::(n+1)::suf) :=
            (List.Sublist.refl suf |>.cons (n+1) |>.cons (n+1)).append_left pre
          exact h.2.2 i x hx (hh.trans hsub)
      simpa [List.append_assoc] using Stirling.step pre suf (ih _ hnew)

def eligiblePrefs (s : Nat) (w : List Nat) : Nat :=
  (w.filter (fun p => decide (p≤s))).length

theorem eligible_count {n : Nat} {w : List Nat} (h : Stirling n w) (s : Nat) :
    eligiblePrefs s w=2*min n s := by
  induction h with
  | empty => simp [eligiblePrefs]
  | @step n pre suf h ih =>
    by_cases hs : n+1≤s
    · simp [eligiblePrefs,List.filter_append,hs] at ih ⊢
      rw [Nat.min_eq_left (by omega : n≤s)] at ih
      omega
    · simp [eligiblePrefs,List.filter_append,hs] at ih ⊢
      rw [Nat.min_eq_right (by omega : s≤n)] at ih
      rw [Nat.min_eq_right (by omega : s≤n+1)]
      omega

end LuckyStirling43
