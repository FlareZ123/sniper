import Std

namespace WindowSharp29

abbrev Weight := Int → Nat

def total (w : Weight) (xs : List Int) : Nat := (xs.map w).sum

def Bound (w : Weight) (b : Nat → Nat) : Prop :=
  ∀ xs : List Int, xs.Nodup → total w xs ≤ b xs.length

def singleton (q : Int) : Weight := fun x => if x=q then 1 else 0

def conv (w : Weight) : Weight := fun x => w x+w (x-1)

def clip (allowed : List Int) (w : Weight) : Weight := fun x => if x ∈ allowed then w x else 0

def budget (r : Nat) : Nat → Nat → Nat
  | 0,l => if l=0 then 0 else 1
  | t+1,l => let j := min l r; if j=0 then 0 else budget r t (j-1) + budget r t (j+1)

theorem budget_zero (r t : Nat) : budget r t 0 = 0 := by
  cases t <;> simp [budget]

theorem budget_mono (r t l k : Nat) (h : l≤k) : budget r t l ≤ budget r t k := by
  induction t generalizing l k with
  | zero =>
    unfold budget
    split <;> split <;> omega
  | succ t ih =>
    have hmin : min l r ≤ min k r := by omega
    simp only [budget]
    split
    · omega
    · split
      · omega
      · have h1 := ih (min l r-1) (min k r-1) (by omega)
        have h2 := ih (min l r+1) (min k r+1) (by omega)
        omega

theorem budget_cap (r t l : Nat) (hr : 1≤r) : budget r t (min l r) = budget r t l := by
  cases t with
  | zero => simp [budget, show r≠0 by omega]
  | succ t => simp [budget,Nat.min_assoc]

theorem budget_step (r t l : Nat) (hl : 1≤l) (hr : l≤r) :
    budget r (t+1) l = budget r t (l-1)+budget r t (l+1) := by
  simp [budget, Nat.min_eq_left hr, show l≠0 by omega]

theorem total_perm (w : Weight) {xs ys : List Int} (hp : xs.Perm ys) : total w xs = total w ys := by
  induction hp with
  | nil => rfl
  | cons a hp ih => simp [total] at ih ⊢; omega
  | swap a b xs => simp [total]; omega
  | trans p q ih1 ih2 => omega

theorem total_shift (w : Weight) (xs : List Int) :
    total (conv w) xs = total w xs + total w (xs.map (fun x => x-1)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [total,conv] at ih ⊢; omega

theorem shift_nodup (xs : List Int) (h : xs.Nodup) :
    (xs.map (fun x => x-1)).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at h
    simp only [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih h.2⟩
    intro hm
    rcases List.mem_map.mp hm with ⟨y,hy,he⟩
    have : y=x := by omega
    exact h.1 (this ▸ hy)

theorem shift_missing (xs : List Int) (h : xs≠[]) :
    ∃ z, z ∈ xs.map (fun x => x-1) ∧ z ∉ xs := by
  cases hm : xs.min? with
  | none => exact False.elim (h (List.min?_eq_none_iff.mp hm))
  | some a =>
    have ha := List.min?_eq_some_iff.mp hm
    refine ⟨a-1,List.mem_map.mpr ⟨a,ha.1,rfl⟩,?_⟩
    intro hx
    have := ha.2 (a-1) hx
    omega

/-- The convolution rearrangement inequality for any list of distinct sites.
The two translated lists have a missing point, which can be moved from
one list into the other, producing sizes l-1 and l+1 exactly. -/
theorem convolution_bound (w : Weight) (b : Nat→Nat) (hb : Bound w b)
    (xs : List Int) (hn : xs.Nodup) (hne : xs≠[]) :
    total (conv w) xs ≤ b (xs.length-1)+b (xs.length+1) := by
  obtain ⟨z,hz,hnot⟩ := shift_missing xs hne
  let ys := xs.map (fun x => x-1)
  have hyn : ys.Nodup := shift_nodup xs hn
  have hylen : ys.length=xs.length := by simp [ys]
  have hzm : z∈ys := hz
  have h1 := hb (z::xs) (List.nodup_cons.mpr ⟨hnot,hn⟩)
  have h2 := hb (ys.erase z) (hyn.erase z)
  have he : total w ys = w z + total w (ys.erase z) := by
    have hp := total_perm w (List.perm_cons_erase hzm)
    simpa [total] using hp
  rw [total_shift]
  change total w xs + total w ys ≤ _
  rw [List.length_cons] at h1
  rw [List.length_erase_of_mem hzm,hylen] at h2
  change w z + total w xs ≤ b (xs.length+1) at h1
  omega

theorem singleton_bound (q : Int) (r : Nat) : Bound (singleton q) (budget r 0) := by
  intro xs h
  have ha : total (singleton q) xs ≤ 1 := by
    induction xs with
    | nil => simp [total]
    | cons x xs ih =>
      rw [List.nodup_cons] at h
      by_cases he : x=q
      · have hz : ∀ a, a∈xs → singleton q a=0 := by
          intro a hm
          have hn : a≠q := by
            intro hh
            exact h.1 (he.trans hh.symm ▸ hm)
          simp [singleton,hn]
        have hs : total (singleton q) xs=0 := by
          apply List.sum_eq_zero_iff_forall_eq_nat.mpr
          intro a hm
          obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hm
          exact hz y hy
        simp [total] at hs
        simp [total,singleton,he] at *
        omega
      · have hi := ih h.2
        simp [total,singleton,he] at hi ⊢
        exact hi
  cases xs with
  | nil => simp [total,budget]
  | cons x xs => simpa [budget] using ha

theorem clip_total (w : Weight) (allowed xs : List Int) :
    total (clip allowed w) xs = total w (xs.filter (fun x => decide (x∈allowed))) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    by_cases h : x∈allowed
    · simp [total,clip,h] at ih ⊢
      omega
    · simp [total,clip,h] at ih ⊢
      omega

theorem clip_step_bound (r t : Nat) (hr : 1≤r) (w : Weight)
    (hw : Bound w (budget r t)) (allowed : List Int) (ha : allowed.length≤r) :
    Bound (clip allowed (conv w)) (budget r (t+1)) := by
  intro xs hx
  rw [clip_total]
  let ys := xs.filter (fun x => decide (x∈allowed))
  have hyn : ys.Nodup := List.filter_sublist.nodup hx
  have hlen : ys.length≤xs.length := List.length_filter_le _ _
  have hsub : ys ⊆ allowed := by
    intro x h
    exact of_decide_eq_true (List.mem_filter.mp h).2
  have hycap : ys.length≤r := Nat.le_trans (hyn.length_le_of_subset hsub) ha
  by_cases he : ys=[]
  · change total (conv w) ys ≤ _
    simp [he,total]
  · have hypos : 1≤ys.length := by
      by_cases h : ys.length=0
      · exact False.elim (he (List.eq_nil_of_length_eq_zero h))
      · omega
    have h := convolution_bound w _ hw ys hyn he
    rw [← budget_step r t ys.length hypos hycap] at h
    exact Nat.le_trans h (budget_mono r (t+1) _ _ hlen)

theorem final_step_bound (r t : Nat) (hr : 1≤r) (w : Weight)
    (hw : Bound w (budget r t)) (x : Int) :
    conv w x ≤ budget r (t+1) 1 := by
  have h := convolution_bound w _ hw [x] (by simp) (by simp)
  simp [total] at h
  rw [budget_step r t 1 (by omega) hr]
  simpa using h

/-- An arbitrary sequence of clipped convolution steps. -/
inductive Clipped (r : Nat) : Nat → Weight → Weight → Prop
  | nil (w) : Clipped r 0 w w
  | step {t w v} (h : Clipped r t w v) (allowed : List Int)
      (ha : allowed.length≤r) : Clipped r (t+1) w (clip allowed (conv v))

theorem clipped_bound_general (r t : Nat) (hr : 1≤r) (v w : Weight)
    (h : Clipped r t v w) (hv : Bound v (budget r 0)) : Bound w (budget r t) := by
  induction h with
  | nil => exact hv
  | step h allowed ha ih => exact clip_step_bound r _ hr _ (ih hv) allowed ha

theorem clipped_bound (r t : Nat) (hr : 1≤r) (q : Int) (w : Weight)
    (h : Clipped r t (singleton q) w) : Bound w (budget r t) :=
  clipped_bound_general r t hr _ _ h (singleton_bound q r)

theorem arbitrary_window_upper (r t : Nat) (hr : 1≤r) (q x : Int) (w : Weight)
    (h : Clipped r t (singleton q) w) : conv w x≤budget r (t+1) 1 :=
  final_step_bound r t hr w (clipped_bound r t hr q w h) x

/-- Integer interval with l elements beginning at a. -/
def interval (a : Int) : Nat → List Int
  | 0 => []
  | l+1 => a :: interval (a+1) l

theorem interval_length (a : Int) (l : Nat) : (interval a l).length=l := by
  induction l generalizing a with
  | zero => rfl
  | succ l ih => simp [interval,ih]

theorem interval_mem (a x : Int) (l : Nat) : x∈interval a l ↔ a≤x ∧ x<a+(l:Int) := by
  induction l generalizing a with
  | zero => simp [interval]
  | succ l ih => simp [interval,ih]; omega

theorem interval_nodup (a : Int) (l : Nat) : (interval a l).Nodup := by
  induction l generalizing a with
  | zero => simp [interval]
  | succ l ih =>
    rw [interval,List.nodup_cons]
    refine ⟨?_,ih _⟩
    rw [interval_mem]
    omega

def low (t l : Nat) : Int := ((t:Int)-(l:Int)+2)/2

def window (t l : Nat) : List Int := interval (low t l) l

theorem window_length (t l : Nat) : (window t l).length=l := interval_length _ _
theorem window_nodup (t l : Nat) : (window t l).Nodup := interval_nodup _ _

theorem window_mem (t l : Nat) (x : Int) : x∈window t l ↔ low t l≤x ∧ x<low t l+(l:Int) := interval_mem _ _ _

theorem window_nested (t l r : Nat) (h : l≤r) : window t l ⊆ window t r := by
  intro x hx
  rw [window_mem] at hx ⊢
  unfold low at hx ⊢
  omega

theorem interval_shift (a : Int) (l : Nat) :
    (interval a l).map (fun x => x-1) = interval (a-1) l := by
  induction l generalizing a with
  | zero => rfl
  | succ l ih =>
    simp only [interval,List.map_cons,ih]
    rw [show a+1-1=a by omega, show a-1+1=a by omega]

theorem interval_conv (w : Weight) (a : Int) (l : Nat) (hl : 1≤l) :
    total (conv w) (interval a l)=total w (interval (a-1) (l+1))+total w (interval a (l-1)) := by
  rw [total_shift,interval_shift]
  have he1 : interval (a-1) (l+1)=(a-1)::interval a l := by
    simp only [interval]
    rw [show a-1+1=a by omega]
  have he2 : interval (a-1) l=(a-1)::interval a (l-1) := by
    cases l with
    | zero => omega
    | succ k => simp only [interval,Nat.add_sub_cancel]; rw [show a-1+1=a by omega]
  rw [he1,he2]
  simp [total]
  omega

theorem window_conv (w : Weight) (t l : Nat) (hl : 1≤l) :
    total (conv w) (window (t+1) l)=total w (window t (l+1))+total w (window t (l-1)) := by
  have he1 : low (t+1) l - 1=low t (l+1) := by unfold low; omega
  have he2 : low (t+1) l=low t (l-1) := by unfold low; omega
  unfold window
  rw [interval_conv _ _ _ hl,he1,he2]

theorem clip_total_subset (w : Weight) (a xs : List Int) (h : xs ⊆ a) :
    total (clip a w) xs=total w xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx : x∈a := h (by simp)
    have hh : xs⊆a := fun z hz => h (by simp [hz])
    have hi := ih hh
    simp [total,clip,hx] at hi ⊢
    omega

theorem clip_total_superset (w : Weight) (a xs : List Int) (ha : a.Nodup)
    (hx : xs.Nodup) (h : a⊆xs) : total (clip a w) xs=total w a := by
  rw [clip_total]
  apply total_perm
  apply (List.perm_ext_iff_of_nodup (List.filter_sublist.nodup hx) ha).mpr
  intro z
  simp only [List.mem_filter,decide_eq_true_eq]
  constructor
  · exact And.right
  · intro hm
    exact ⟨h hm,hm⟩

theorem singleton_interval (q a : Int) (l : Nat) :
    total (singleton q) (interval a l) = if a≤q ∧ q<a+(l:Int) then 1 else 0 := by
  induction l generalizing a with
  | zero => simp [total,interval]
  | succ l ih =>
    have hi := ih (a+1)
    simp only [interval,total,List.map_cons,List.sum_cons]
    change singleton q a + total (singleton q) (interval (a+1) l) = _
    rw [hi]
    unfold singleton
    split <;> split <;> split <;> omega

def central (r : Nat) : Nat → Weight
  | 0 => singleton 0
  | t+1 => clip (window (t+1) r) (conv (central r t))

/-- The same nested central windows attain every budget simultaneously. -/
theorem central_exact (r t l : Nat) (hr : 1≤r) :
    total (central r t) (window t l)=budget r t l := by
  induction t generalizing l with
  | zero =>
    unfold central window
    rw [singleton_interval]
    unfold budget low
    split <;> split <;> omega
  | succ t ih =>
    by_cases hz : l=0
    · subst l
      simp [window,interval,total,budget]
    · by_cases hl : l≤r
      · have hp : 1≤l := by omega
        rw [central,clip_total_subset _ _ _ (window_nested _ _ _ hl),window_conv _ _ _ hp]
        rw [ih,ih,budget_step r t l hp hl]
        omega
      · rw [central,clip_total_superset _ _ _ (window_nodup _ _) (window_nodup _ _) (window_nested _ _ _ (by omega))]
        rw [window_conv _ _ _ hr,ih,ih]
        have he : min l r=r := Nat.min_eq_right (by omega)
        simp [budget,he,show r≠0 by omega,Nat.add_comm]

theorem central_value (r t : Nat) (hr : 1≤r) : central r t (low t 1)=budget r t 1 := by
  have h := central_exact r t 1 hr
  simpa [window,interval,total] using h

theorem central_clipped (r t : Nat) : Clipped r t (singleton 0) (central r t) := by
  induction t with
  | zero => exact Clipped.nil _
  | succ t ih => exact Clipped.step ih (window (t+1) r) (by simp [window_length])

theorem sharp_window_count (r t : Nat) (hr : 1≤r) :
    conv (central r t) (low (t+1) 1)=budget r (t+1) 1 := by
  have h := central_value r (t+1) hr
  have hm : low (t+1) 1∈window (t+1) r := by
    apply window_nested (t+1) 1 r hr
    simp [window,interval]
  simpa [central,clip,hm] using h

/-- The literal occupied interval after one lucky arrival and t further
nonlucky arrivals, x of which expanded to the left. -/
def Inside (c : Int) (t : Nat) (x p : Int) : Prop := c-x≤p ∧ p≤c+(t:Int)-x

instance (c : Int) (t : Nat) (x p : Int) : Decidable (Inside c t x p) := by
  unfold Inside
  infer_instance

def Street (n : Nat) (p : Int) : Prop := 1≤p ∧ p≤(n:Int)

def Vacant (n : Nat) (c : Int) (t : Nat) (x p : Int) : Prop :=
  Street n p ∧ ¬Inside c t x p

def Near (free : Int→Prop) (p d : Int) : Prop :=
  free d ∧ ((d<p ∧ ∀ z, d<z → z<p → ¬free z) ∨
    (p<d ∧ ∀ z, p<z → z<d → ¬free z))

/-- A nonlucky arrival has precisely the two interval-end possibilities,
subject to the finite street boundary. -/
theorem literal_near (n t : Nat) (c x p d : Int) (hp : Inside c t x p)
    (hleft : Street n (c-x)) (hright : Street n (c+(t:Int)-x)) :
    Near (Vacant n c t x) p d ↔
    (d=c-x-1 ∧ Street n d) ∨ (d=c+(t:Int)-x+1 ∧ Street n d) := by
  unfold Inside at hp
  unfold Street at hleft hright
  constructor
  · rintro ⟨⟨hs,hout⟩,hL | hR⟩
    · unfold Street at hs
      unfold Inside at hout
      have hdl : d<c-x := by omega
      have he : d=c-x-1 := by
        by_cases h : d=c-x-1
        · exact h
        · have hf : Vacant n c t x (c-x-1) := by
            unfold Vacant Street Inside
            omega
          exact False.elim (hL.2 (c-x-1) (by omega) (by omega) hf)
      exact Or.inl ⟨he,hs⟩
    · unfold Street at hs
      unfold Inside at hout
      have hdr : c+(t:Int)-x<d := by omega
      have he : d=c+(t:Int)-x+1 := by
        by_cases h : d=c+(t:Int)-x+1
        · exact h
        · have hf : Vacant n c t x (c+(t:Int)-x+1) := by
            unfold Vacant Street Inside
            omega
          exact False.elim (hR.2 (c+(t:Int)-x+1) (by omega) (by omega) hf)
      exact Or.inr ⟨he,hs⟩
  · rintro (⟨rfl,hs⟩ | ⟨rfl,hs⟩)
    · refine ⟨⟨hs,?_⟩,Or.inl ⟨by omega,?_⟩⟩
      · unfold Inside; omega
      · intro z hz hzp hf
        have hn := hf.2
        unfold Inside at hn
        omega
    · refine ⟨⟨hs,?_⟩,Or.inr ⟨by omega,?_⟩⟩
      · unfold Inside; omega
      · intro z hz hzd hf
        have hn := hf.2
        unfold Inside at hn
        omega

theorem literal_extend_left (c : Int) (t : Nat) (x z : Int) :
    (Inside c t x z ∨ z=c-x-1) ↔ Inside c (t+1) (x+1) z := by
  unfold Inside
  omega

theorem literal_extend_right (c : Int) (t : Nat) (x z : Int) :
    (Inside c t x z ∨ z=c+(t:Int)-x+1) ↔ Inside c (t+1) x z := by
  unfold Inside
  omega

theorem literal_inside_mono (c : Int) (t : Nat) (x z : Int) (h : Inside c t x z) :
    Inside c (t+1) x z ∧ Inside c (t+1) (x+1) z :=
  ⟨(literal_extend_right _ _ _ _).mp (Or.inl h),(literal_extend_left _ _ _ _).mp (Or.inl h)⟩

/-- A layer prior to the next nonlucky arrival must contain all requested
sites, including that next request. We use a finite explicit list of all
possible left-extension counts; extra boundary restrictions are harmless. -/
def allowed (word : List Int) (c : Int) (t : Nat) : List Int :=
  (interval 0 (t+1)).filter (fun x => (word.take (t+2)).all (fun p => decide (Inside c t x p)))

theorem allowed_mem (word : List Int) (c : Int) (t : Nat) (x : Int) :
    x∈allowed word c t ↔ (0≤x ∧ x≤(t:Int)) ∧ ∀ p, p∈word.take (t+2) → Inside c t x p := by
  unfold allowed
  rw [List.mem_filter,interval_mem,List.all_eq_true]
  simp only [decide_eq_true_eq]
  constructor <;> rintro ⟨⟨h1,h2⟩,hp⟩ <;> exact ⟨⟨h1,by omega⟩,hp⟩

/-- D is any list of distinct preferences from the full word. If the word
has at most r repeated arrivals, each one-lucky layer before its next
arrival has at most r admissible positions. This cardinality argument
uses an actual nodup witness for the number of distinct preferences. -/
theorem allowed_width (word D : List Int) (c : Int) (t r : Nat)
    (hD : D.Nodup) (hsub : D⊆word) (hr : word.length≤D.length+r)
    (ht : t+2≤word.length) : (allowed word c t).length≤r := by
  let A := allowed word c t
  have hn : A.Nodup := List.filter_sublist.nodup (interval_nodup 0 (t+1))
  cases hl : A.min? with
  | none =>
    have he := List.min?_eq_none_iff.mp hl
    change A.length≤r
    simp [he]
  | some l =>
    cases hu : A.max? with
    | none =>
      have he := List.max?_eq_none_iff.mp hu
      change A.length≤r
      simp [he]
    | some u =>
      have hmin := List.min?_eq_some_iff.mp hl
      have hmax := List.max?_eq_some_iff.mp hu
      have hlu := hmin.2 u hmax.1
      have hL := (allowed_mem word c t l).mp hmin.1
      have hU := (allowed_mem word c t u).mp hmax.1
      let len := ((t:Int)+1-u+l).toNat
      have hlen : (len:Int)=(t:Int)+1-u+l := by
        apply Int.toNat_of_nonneg
        omega
      have hcontain : ∀ p, p∈word.take (t+2) → p∈interval (c-l) len := by
        intro p hp
        have hlp := hL.2 p hp
        have hup := hU.2 p hp
        unfold Inside at hlp hup
        rw [interval_mem,hlen]
        omega
      have hDs : D ⊆ interval (c-l) len ++ word.drop (t+2) := by
        intro p hp
        have hw : p∈word := hsub hp
        rw [← List.take_append_drop (t+2) word,List.mem_append] at hw
        apply List.mem_append.mpr
        rcases hw with hw|hw
        · exact Or.inl (hcontain p hw)
        · exact Or.inr hw
      have hcount := hD.length_le_of_subset hDs
      rw [List.length_append,interval_length,List.length_drop] at hcount
      have hspan : u-l+1≤(r:Int) := by omega
      have hAs : A⊆interval l r := by
        intro x hx
        rw [interval_mem]
        have hxl := hmin.2 x hx
        have hxu := hmax.2 x hx
        omega
      have hresult := hn.length_le_of_subset hAs
      simpa [interval_length,A] using hresult

/-- The one-lucky count is the clipped interval-expansion DP, with
constraints imposed immediately before each nonlucky arrival. -/
def wordRun (word : List Int) (c : Int) : Nat → Weight
  | 0 => clip (allowed word c 0) (singleton 0)
  | t+1 => clip (allowed word c (t+1)) (conv (wordRun word c t))

theorem clip_bound_same (w : Weight) (b : Nat→Nat) (hb : Bound w b)
    (hm : ∀ l k, l≤k → b l≤b k) (a : List Int) : Bound (clip a w) b := by
  intro xs hxs
  rw [clip_total]
  have hf := hb (xs.filter (fun x=>decide (x∈a))) (List.filter_sublist.nodup hxs)
  exact Nat.le_trans hf (hm _ _ (List.length_filter_le _ _))

theorem word_run_bound (word D : List Int) (c : Int) (r t : Nat) (hr : 1≤r)
    (hD : D.Nodup) (hsub : D⊆word) (hd : word.length≤D.length+r)
    (ht : t+2≤word.length) : Bound (wordRun word c t) (budget r t) := by
  induction t with
  | zero =>
    exact clip_bound_same _ _ (singleton_bound 0 r) (budget_mono r 0) _
  | succ t ih =>
    have h := ih (by omega)
    rw [wordRun]
    exact clip_step_bound r t hr _ h _ (allowed_width word D c (t+1) r hD hsub hd ht)

/-- n=t+2, so t+1 is the number of nonlucky arrivals after the first.
The final left-expansion count is c-1 to fill the whole street. -/
theorem one_lucky_upper (word D : List Int) (c : Int) (r t : Nat) (hr : 1≤r)
    (hD : D.Nodup) (hsub : D⊆word) (hd : word.length≤D.length+r)
    (ht : t+2=word.length) :
    conv (wordRun word c t) (c-1) ≤ budget r (t+1) 1 :=
  final_step_bound r t hr _ (word_run_bound word D c r t hr hD hsub hd (by omega)) _

/-- Alternating successive distinct requests about c, first left. -/
def alt (c : Int) (j : Nat) : Int :=
  if j%2=0 then c-(j/2:Int)-1 else c+(j/2:Int)+1

/-- The extra parentheses on the Nat quotient in this equivalent definition
avoid any dependence on coercion inference at the Int division. -/
def altPref (c : Int) (j : Nat) : Int :=
  if j%2=0 then c-((j/2:Nat):Int)-1 else c+((j/2:Nat):Int)+1

def witnessWord (c : Int) (m r : Nat) : List Int :=
  List.replicate (r+1) c ++ (List.range (m-r)).map (altPref c)

def witnessDistinct (c : Int) (m r : Nat) : List Int :=
  c :: (List.range (m-r)).map (altPref c)

theorem alt_ne (c : Int) (j : Nat) : altPref c j≠c := by
  unfold altPref
  split <;> omega

theorem alt_inj (c : Int) (j k : Nat) (h : altPref c j=altPref c k) : j=k := by
  unfold altPref at h
  split at h <;> split at h <;> omega

theorem map_alt_nodup (c : Int) (xs : List Nat) (h : xs.Nodup) :
    (xs.map (altPref c)).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at h
    simp only [List.map_cons,List.nodup_cons]
    refine ⟨?_,ih h.2⟩
    intro hm
    obtain ⟨y,hy,he⟩ := List.mem_map.mp hm
    exact h.1 (alt_inj c y x he ▸ hy)

theorem witness_distinct_exact (c : Int) (m r : Nat) :
    (witnessDistinct c m r).Nodup ∧
    (witnessDistinct c m r).length=m-r+1 ∧
    (∀ p, p∈witnessWord c m r ↔ p∈witnessDistinct c m r) := by
  unfold witnessDistinct witnessWord
  refine ⟨?_,?_,?_⟩
  · rw [List.nodup_cons]
    refine ⟨?_,map_alt_nodup _ _ List.nodup_range⟩
    intro hm
    obtain ⟨j,hj,he⟩ := List.mem_map.mp hm
    exact alt_ne c j he
  · simp
  · intro p
    simp [List.mem_append,List.mem_replicate]

theorem witness_length (c : Int) (m r : Nat) (h : r≤m) : (witnessWord c m r).length=m+1 := by
  simp [witnessWord]
  omega

theorem witness_street (m r : Nat) (hr : 1≤r) (p : Int)
    (hp : p∈witnessWord (low m 1+1) m r) : Street (m+1) p := by
  unfold witnessWord at hp
  rw [List.mem_append] at hp
  rcases hp with hp|hp
  · obtain ⟨_,rfl⟩ := List.mem_replicate.mp hp
    unfold Street low
    omega
  · obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hp
    have hj' := List.mem_range.mp hj
    unfold altPref Street low
    split <;> omega

theorem take_map_local (f : Nat→Int) (xs : List Nat) (j : Nat) :
    (xs.map f).take j=(xs.take j).map f := by
  induction xs generalizing j with
  | nil => simp
  | cons x xs ih =>
    cases j with
    | zero => simp
    | succ j => simp only [List.map_cons,List.take_succ_cons,ih]

theorem witness_prefix (c : Int) (m r t : Nat) (ht : t<m) :
    (witnessWord c m r).take (t+2) =
      List.replicate (min (t+2) (r+1)) c ++
      (List.range (t+1-r)).map (altPref c) := by
  unfold witnessWord
  rw [List.take_append,List.take_replicate,List.length_replicate,take_map_local,List.take_range]
  have he : min (t+2-(r+1)) (m-r)=t+1-r := by omega
  rw [he]

theorem alt_inside_iff (c : Int) (t s : Nat) (x : Int)
    (hx : 0≤x ∧ x≤(t:Int)) :
    (∀ j, j<s → Inside c t x (altPref c j)) ↔
    ((s+1)/2:Nat)≤x ∧ x≤(t:Int)-(s/2:Nat) := by
  constructor
  · intro h
    by_cases hs : s=0
    · simp [hs]; omega
    · let jL := 2*((s-1)/2)
      have hjL : jL<s := by omega
      have hpL := h jL hjL
      have hparL : jL%2=0 := by omega
      unfold altPref Inside at hpL
      rw [if_pos hparL] at hpL
      have hleft : ((s+1)/2:Nat)≤x := by omega
      by_cases hsmall : s=1
      · exact ⟨hleft,by simp [hsmall]; omega⟩
      · let jR := 2*(s/2)-1
        have hjR : jR<s := by omega
        have hpR := h jR hjR
        have hparR : jR%2≠0 := by omega
        unfold altPref Inside at hpR
        rw [if_neg hparR] at hpR
        exact ⟨hleft,by omega⟩
  · intro h j hj
    unfold altPref Inside
    split <;> omega

theorem witness_allowed (c : Int) (m r t : Nat) (hr : 1≤r) (ht : t<m) (x : Int)
    (hx : 0≤x ∧ x≤(t:Int)) :
    x∈allowed (witnessWord c m r) c t ↔ x∈window t r := by
  rw [allowed_mem,window_mem,witness_prefix c m r t ht]
  have hc : Inside c t x c := by unfold Inside; omega
  have he : (∀ p, p∈List.replicate (min (t+2) (r+1)) c ++
        (List.range (t+1-r)).map (altPref c) → Inside c t x p) ↔
        ∀ j, j<t+1-r → Inside c t x (altPref c j) := by
    constructor
    · intro h j hj
      apply h
      exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨j,List.mem_range.mpr hj,rfl⟩))
    · intro h p hp
      rcases List.mem_append.mp hp with hp|hp
      · obtain ⟨_,rfl⟩ := List.mem_replicate.mp hp
        exact hc
      · obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hp
        exact h j (List.mem_range.mp hj)
  rw [he,alt_inside_iff c t (t+1-r) x hx]
  unfold low
  omega

theorem central_outside (r t : Nat) (x : Int) (h : x<0 ∨ (t:Int)<x) : central r t x=0 := by
  induction t generalizing x with
  | zero =>
    unfold central singleton
    split <;> omega
  | succ t ih =>
    have h1 : central r t x=0 := ih x (by omega)
    have h2 : central r t (x-1)=0 := ih (x-1) (by omega)
    simp [central,clip,conv,h1,h2]

theorem witness_run (c : Int) (m r t : Nat) (hr : 1≤r) (ht : t<m) :
    wordRun (witnessWord c m r) c t=central r t := by
  induction t with
  | zero =>
    funext x
    by_cases hx : x=0
    · subst x
      have hwin : (0:Int)∈window 0 r := by rw [window_mem]; unfold low; omega
      have ha := (witness_allowed c m r 0 hr ht 0 (by omega)).mpr hwin
      simp [wordRun,central,clip,ha,singleton]
    · simp [wordRun,central,clip,singleton,hx]
  | succ t ih =>
    have hi := ih (by omega)
    rw [wordRun,hi,central]
    funext x
    by_cases hx : 0≤x ∧ x≤((t+1:Nat):Int)
    · have he := witness_allowed c m r (t+1) hr ht x hx
      by_cases ha : x∈allowed (witnessWord c m r) c (t+1)
      · simp [clip,ha,he.mp ha]
      · have hb : x∉window (t+1) r := fun h => ha (he.mpr h)
        simp [clip,ha,hb]
    · have hz1 := central_outside r t x (by omega)
      have hz2 := central_outside r t (x-1) (by omega)
      simp [clip,conv,hz1,hz2]

/-- A sharp, legal preference word for every 1<=r<=m, with exactly r
repeated arrivals and one lucky site. The DP attains the universal bound. -/
theorem witness_exact (m r : Nat) (hr : 1≤r) (hm : r≤m) :
    conv (wordRun (witnessWord (low m 1+1) m r) (low m 1+1) (m-1)) (low m 1)=budget r m 1 := by
  rw [witness_run _ _ _ _ hr (by omega)]
  have he : m=(m-1)+1 := by omega
  have h := sharp_window_count r (m-1) hr
  rw [← he] at h
  exact h

/-- Literal finite-street recurrence, before inspecting the next arrival.
It counts multiplicities of traces (not merely distinct occupied states).
The first arrival parks at c. Every later arrival must be nonlucky. -/
def Legal (n : Nat) (c : Int) (t : Nat) (x : Int) : Prop :=
  Street n (c-x) ∧ Street n (c+(t:Int)-x)

instance (n : Nat) (p : Int) : Decidable (Street n p) := by
  unfold Street
  infer_instance

instance (n : Nat) (c : Int) (t : Nat) (x : Int) : Decidable (Legal n c t x) := by
  unfold Legal
  infer_instance

def nextMask (word : List Int) (c : Int) (t : Nat) (w : Weight) : Weight := fun x =>
  match word[t+1]? with
  | none => 0
  | some p => if Inside c t x p then w x else 0

def literalRun (n : Nat) (word : List Int) (c : Int) : Nat → Weight
  | 0 => if word[0]?=some c ∧ Street n c then singleton 0 else fun _=>0
  | t+1 => fun x => if Legal n c (t+1) x then conv (nextMask word c t (literalRun n word c t)) x else 0

def rawRun (word : List Int) (c : Int) : Nat → Weight
  | 0 => singleton 0
  | t+1 => conv (wordRun word c t)

theorem word_run_eq_clip_raw (word : List Int) (c : Int) (t : Nat) :
    wordRun word c t=clip (allowed word c t) (rawRun word c t) := by
  cases t <;> rfl

theorem nonzero_clip_mem (a : List Int) (w : Weight) (x : Int) (h : clip a w x≠0) : x∈a := by
  by_cases hx : x∈a
  · exact hx
  · exact False.elim (h (by simp [clip,hx]))

theorem raw_run_support (word : List Int) (c : Int) (t : Nat) (x : Int)
    (hhead : word[0]?=some c) (h : rawRun word c t x≠0) :
    (0≤x ∧ x≤(t:Int)) ∧ ∀ p, p∈word.take (t+1) → Inside c t x p := by
  cases t with
  | zero =>
    have hx : x=0 := by
      by_cases hh : x=0
      · exact hh
      · simp [rawRun,singleton,hh] at h
    subst x
    have he : word.take 1=[c] := by simp [List.take_one,List.head?_eq_getElem?,hhead]
    constructor
    · omega
    · intro p hp
      have hp' : p=c := by simpa [he] using hp
      subst p
      unfold Inside
      omega
  | succ t =>
    change wordRun word c t x+wordRun word c t (x-1)≠0 at h
    by_cases hz : wordRun word c t x=0
    · have hleft : wordRun word c t (x-1)≠0 := by omega
      rw [word_run_eq_clip_raw] at hleft
      have hm := (allowed_mem word c t (x-1)).mp (nonzero_clip_mem _ _ _ hleft)
      constructor
      · omega
      · intro p hp
        have hs := hm.2 p hp
        unfold Inside at hs ⊢
        omega
    · rw [word_run_eq_clip_raw] at hz
      have hm := (allowed_mem word c t x).mp (nonzero_clip_mem _ _ _ hz)
      constructor
      · omega
      · intro p hp
        have hs := hm.2 p hp
        unfold Inside at hs ⊢
        omega

theorem next_mask_raw (word : List Int) (c : Int) (t : Nat) (x : Int)
    (hhead : word[0]?=some c) (ht : t+2≤word.length) :
    nextMask word c t (rawRun word c t) x=wordRun word c t x := by
  rw [word_run_eq_clip_raw]
  by_cases h : rawRun word c t x=0
  · unfold nextMask clip
    split <;> simp [h]
  · have hs := raw_run_support word c t x hhead h
    have hi : t+1<word.length := by omega
    let p := word[t+1]
    have hp : word[t+1]?=some p := List.getElem?_eq_getElem hi
    have he : x∈allowed word c t ↔ Inside c t x p := by
      rw [allowed_mem,List.take_succ_eq_append_getElem hi]
      constructor
      · intro h'
        exact h'.2 p (List.mem_append.mpr (Or.inr (by simp [p])))
      · intro hp'
        refine ⟨hs.1,?_⟩
        intro q hq
        rcases List.mem_append.mp hq with hq|hq
        · exact hs.2 q hq
        · have heq : q=p := by simpa [p] using hq
          simpa [heq] using hp'
    unfold nextMask clip
    rw [hp]
    by_cases hIn : Inside c t x p
    · simp [hIn,he.mpr hIn]
    · have hn : x∉allowed word c t := fun ha=>hIn (he.mp ha)
      simp [hIn,hn]

theorem legal_predecessors (n : Nat) (c : Int) (t : Nat) (x : Int)
    (h : Legal n c (t+1) x) : Legal n c t x ∧ Legal n c t (x-1) := by
  unfold Legal Street at h ⊢
  omega

theorem literal_raw_eq (n : Nat) (word : List Int) (c : Int) (t : Nat) (x : Int)
    (hc : Street n c) (hhead : word[0]?=some c) (ht : t+1≤word.length)
    (hlegal : Legal n c t x) : literalRun n word c t x=rawRun word c t x := by
  induction t generalizing x with
  | zero => simp [literalRun,rawRun,hc,hhead]
  | succ t ih =>
    have hprev := legal_predecessors n c t x hlegal
    have he1 := ih x (by omega) hprev.1
    have he2 := ih (x-1) (by omega) hprev.2
    simp only [literalRun,if_pos hlegal,rawRun]
    unfold conv
    have hmask1 := next_mask_raw word c t x hhead (by omega)
    have hmask2 := next_mask_raw word c t (x-1) hhead (by omega)
    unfold nextMask at hmask1 hmask2 ⊢
    cases hp : word[t+1]? with
    | none => simp [hp] at hmask1 hmask2 ⊢; omega
    | some p => simp [hp,he1,he2] at hmask1 hmask2 ⊢; omega

/-- Actual literal count on the completed street, not just an unconstrained
window walk. Assumptions make the first preference c and give at least n-r
distinct preference sites. -/
theorem literal_one_lucky_upper (word D : List Int) (c : Int) (r m : Nat)
    (hr : 1≤r) (hm : 1≤m) (hword : word.length=m+1)
    (hc : Street (m+1) c) (hhead : word[0]?=some c)
    (hD : D.Nodup) (hsub : D⊆word) (hd : word.length≤D.length+r) :
    literalRun (m+1) word c m (c-1)≤budget r m 1 := by
  have hleg : Legal (m+1) c m (c-1) := by unfold Legal Street; omega
  rw [literal_raw_eq _ _ _ _ _ hc hhead (by omega) hleg]
  have he : m=(m-1)+1 := by omega
  have hu := one_lucky_upper word D c r (m-1) hr hD hsub hd (by omega)
  rw [← he] at hu
  have he2 : rawRun word c m (c-1)=conv (wordRun word c (m-1)) (c-1) := by
    exact congrArg (fun z => rawRun word c z (c-1)) he
  rw [he2]
  exact hu

theorem witness_head (c : Int) (m r : Nat) : (witnessWord c m r)[0]?=some c := by
  unfold witnessWord
  rw [List.replicate_succ]
  rfl

/-- A sharp legal witness on the actual finite street. -/
theorem literal_witness_exact (m r : Nat) (hr : 1≤r) (hm : r≤m) :
    literalRun (m+1) (witnessWord (low m 1+1) m r) (low m 1+1) m (low m 1)=budget r m 1 := by
  let c := low m 1+1
  have hc : Street (m+1) c := by unfold c Street low; omega
  have hhead := witness_head c m r
  have hlen := witness_length c m r hm
  have hleg : Legal (m+1) c m (low m 1) := by unfold c Legal Street; omega
  rw [literal_raw_eq _ _ _ _ _ hc hhead (by omega) hleg]
  have he : m=(m-1)+1 := by omega
  have he2 : rawRun (witnessWord c m r) c m (low m 1)=
      conv (wordRun (witnessWord c m r) c (m-1)) (low m 1) := by
    exact congrArg (fun z => rawRun (witnessWord c m r) c z (low m 1)) he
  rw [he2]
  exact witness_exact m r hr hm

#print axioms budget_mono
#print axioms convolution_bound
#print axioms clip_step_bound
#print axioms arbitrary_window_upper
#print axioms window_nested
#print axioms window_conv
#print axioms central_exact
#print axioms sharp_window_count
#print axioms literal_near
#print axioms literal_extend_left
#print axioms literal_extend_right
#print axioms allowed_width
#print axioms one_lucky_upper
#print axioms witness_distinct_exact
#print axioms witness_length
#print axioms witness_street
#print axioms witness_allowed
#print axioms witness_run
#print axioms witness_exact
#print axioms raw_run_support
#print axioms next_mask_raw
#print axioms literal_raw_eq
#print axioms literal_one_lucky_upper
#print axioms literal_witness_exact

end WindowSharp29
