
import LuckyComplete43
import LuckyGap43
set_option linter.unusedSimpArgs false
namespace LuckyInsert43
open LuckyParking43 LuckyStirling43 LuckyComplete43 LuckyGap43
open Color

def color (c : Car) : Color :=
  match c.slot with
  | none => H
  | some q => if q=c.pref then L else U

def colors (xs : List Car) : List Color := xs.map color

def colorAt (n : Nat) (c : Car) : Color :=
  match c.slot with
  | none => H
  | some q => if n<q then H else if q=c.pref then L else U

@[simp] theorem color_H (c : Car) : color c=H ↔ c.slot=none := by
  cases h : c.slot <;> simp [color,h]
  split <;> simp

@[simp] theorem colors_append (a b : List Car) : colors (a++b)=colors a++colors b := by
  simp [colors]

theorem fill_colorAt (n s : Nat) (xs : List Car) (hs : n<s) :
    (fill s xs).map (colorAt n)=xs.map (colorAt n) := by
  induction xs with
  | nil => rfl
  | cons c cs ih =>
    by_cases hc : c.slot=none ∧ c.pref≤s
    · simp [fill,hc,colorAt,hc.1,hs]
    · simp [fill,hc,ih]

theorem run_colorAt (n k : Nat) (xs : List Car) :
    (run (n+k) xs).map (colorAt n)=(run n xs).map (colorAt n) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [show n+(k+1)=n+k+1 by omega,run,fill_colorAt n _ _ (by omega),ih]

theorem colorAt_eq (n : Nat) (xs : List Car)
    (hb : ∀ c∈xs, ∀ q, c.slot=some q → q≤n) :
    xs.map (colorAt n)=colors xs := by
  induction xs with
  | nil => rfl
  | cons c cs ih =>
    have ht := ih (fun d hd q hq => hb d (by simp [hd]) q hq)
    simp only [colors,List.map_cons,List.cons.injEq]
    refine ⟨?_,ht⟩
    cases hs : c.slot with
    | none => simp [colorAt,color,hs]
    | some q =>
      have hq := hb c (by simp) q hs
      simp [colorAt,color,hs,show ¬ n<q by omega]

-- Insert two equal items into a list, at the indicated gap.
def insPair {α : Type} : Nat → α → List α → List α
  | 0,c,xs => c::c::xs
  | _+1,c,[] => [c,c]
  | i+1,c,d::xs => d::insPair i c xs

theorem insPair_at {α : Type} (pre suf : List α) (c : α) :
    insPair pre.length c (pre++suf)=pre++[c,c]++suf := by
  induction pre with
  | nil => rfl
  | cons d pre ih =>
    simp [insPair,ih]

theorem insPair_map {α β : Type} (f : α → β) (i : Nat) (c : α) (xs : List α) :
    (insPair i c xs).map f=insPair i (f c) (xs.map f) := by
  induction i generalizing xs with
  | zero => rfl
  | succ i ih =>
    cases xs with
    | nil => rfl
    | cons d xs => simp [insPair,ih]

theorem fill_insPair (s i : Nat) (c : Car) (xs : List Car)
    (hc : ¬ (c.slot=none ∧ c.pref≤s)) :
    fill s (insPair i c xs)=insPair i c (fill s xs) := by
  induction i generalizing xs with
  | zero => simp [insPair,fill,hc]
  | succ i ih =>
    cases xs with
    | nil => simp [insPair,fill,hc]
    | cons d xs =>
      simp only [insPair,fill]
      split
      · rfl
      · simp [insPair,ih]

theorem run_insPair (n s i : Nat) (w : List Nat) (hs : s≤n) :
    run s (initial (insPair i (n+1) w))=
      insPair i ⟨n+1,none⟩ (run s (initial w)) := by
  induction s with
  | zero =>
    simp only [run,initial]
    exact insPair_map (fun p => (⟨p,none⟩ : Car)) i (n+1) w
  | succ s ih =>
    simp only [run]
    rw [ih (by omega)]
    exact fill_insPair _ _ _ _ (by simp; omega)

theorem fill_skip (s : Nat) (pre suf : List Car)
    (hn : H∉colors pre) : fill s (pre++suf)=pre++fill s suf := by
  induction pre with
  | nil => rfl
  | cons c pre ih =>
    have hne : c.slot≠none := by
      intro h
      apply hn
      simp [colors,(color_H c).2 h]
    have ht : H∉colors pre := by
      intro hm
      apply hn
      simp [colors] at hm ⊢
      exact Or.inr hm
    simp [fill,hne,ih ht]

theorem fillA (n : Nat) (pre suf : List Car) (hn : H∉colors pre) :
    colors (fill (n+1) (pre++[⟨n+1,none⟩,⟨n+1,none⟩]++suf))=
      colors pre++[L,H]++colors suf := by
  rw [List.append_assoc,fill_skip _ _ _ hn]
  simp [fill,colors,color,List.append_assoc]

theorem fillB (n : Nat) (pre mid suf : List Car) (c : Car)
    (hn : H∉colors pre) (hc : color c=H) (hp : c.pref≤n) :
    colors (fill (n+1) (pre++[c]++mid++[⟨n+1,none⟩,⟨n+1,none⟩]++suf))=
      colors pre++[U]++colors mid++[H,H]++colors suf := by
  simp only [List.append_assoc]
  rw [fill_skip _ _ _ hn]
  have hs := (color_H c).1 hc
  simp [fill,colors,color,hs,show c.pref≤n+1 by omega,show n+1≠c.pref by omega]

theorem first_H_split (xs : List Car) (hh : H∈colors xs) :
    ∃ pre c suf, xs=pre++[c]++suf ∧ H∉colors pre ∧ color c=H := by
  induction xs with
  | nil => simp [colors] at hh
  | cons c xs ih =>
    by_cases hc : color c=H
    · exact ⟨[],c,xs,rfl,by simp [colors],hc⟩
    · have ht : H∈colors xs := by
        simpa [colors,Ne.symm hc] using hh
      obtain ⟨pre,d,suf,he,hn,hd⟩ := ih ht
      refine ⟨c::pre,d,suf,?_,?_,hd⟩
      · simp [he]
      · simpa [colors,Ne.symm hc] using hn

theorem pref_bound {n : Nat} {w : List Nat} (h : Stirling n w) (s : Nat) :
    ∀ c∈run s (initial w), c.pref≤n := by
  intro c hc
  have hm : c.pref∈w := by
    have hm' : c.pref∈(run s (initial w)).map Car.pref := List.mem_map.mpr ⟨c,hc,rfl⟩
    simpa using hm'
  exact (stirling_bounds h c.pref hm).2

theorem run_length (s : Nat) (w : List Nat) : (run s (initial w)).length=w.length := by
  simpa only [List.length_map] using congrArg List.length
    (show (run s (initial w)).map Car.pref=w from by simp)

theorem initial_split (pre suf : List Nat) : initial (pre++suf)=initial pre++initial suf := by
  simp [initial]

-- Split at the actual insertion gap, after running the original n slots.
theorem run_insert_at {n : Nat} {pre suf : List Nat}
    (a b : List Car) (he : run n (initial (pre++suf))=a++b)
    (hl : a.length=pre.length) :
    run (n+1) (initial (pre++[n+1,n+1]++suf))=
      fill (n+1) (a++[⟨n+1,none⟩,⟨n+1,none⟩]++b) := by
  rw [← insPair_at pre suf (n+1),run,run_insPair n n _ _ (by omega),he,← hl,insPair_at]

end LuckyInsert43
