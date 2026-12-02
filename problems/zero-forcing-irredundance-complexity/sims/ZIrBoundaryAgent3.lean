import Std

namespace ZIrBoundary

private theorem count_one_add {α : Type} [DecidableEq α] (l : List α)
    (p : α → Bool) (x : α) (nd : l.Nodup) (hx : x ∈ l) (hp : p x = false) :
    l.countP (fun z => p z || decide (z = x)) = l.countP p + 1 := by
  induction l with
  | nil => simp at hx
  | cons a l ih =>
    rw [List.nodup_cons] at nd
    simp only [List.mem_cons] at hx
    by_cases h : a = x
    · subst a
      have he : l.countP (fun z => p z || decide (z = x)) = l.countP p := by
        apply List.countP_congr
        intro z hz
        have hn : z ≠ x := by intro hh; subst z; exact nd.1 hz
        simp [hn]
      simp [hp, he]
    · have hxl : x ∈ l := hx.resolve_left (Ne.symm h)
      have hi := ih nd.2 hxl
      simp only [List.countP_cons, h, decide_false, Bool.or_false, hi]
      omega

private theorem count_one_remove {α : Type} [DecidableEq α] (l : List α)
    (p : α → Bool) (x : α) (nd : l.Nodup) (hx : x ∈ l) (hp : p x = true) :
    l.countP (fun z => p z && !decide (z = x)) + 1 = l.countP p := by
  induction l with
  | nil => simp at hx
  | cons a l ih =>
    rw [List.nodup_cons] at nd
    simp only [List.mem_cons] at hx
    by_cases h : a = x
    · subst a
      have he : l.countP (fun z => p z && !decide (z = x)) = l.countP p := by
        apply List.countP_congr
        intro z hz
        have hn : z ≠ x := by intro hh; subst z; exact nd.1 hz
        simp [hn]
      simp [hp, he]
    · have hxl : x ∈ l := hx.resolve_left (Ne.symm h)
      have hi := ih nd.2 hxl
      simp only [List.countP_cons, h, decide_false, Bool.not_false, Bool.and_true]
      omega

private theorem count_gain_le {α : Type} [DecidableEq α] (l : List α)
    (p q : α → Bool) (y : α) (nd : l.Nodup) (hy : y ∈ l)
    (h : ∀ z, z ≠ y → q z = true → p z = true) :
    l.countP q ≤ l.countP p + 1 := by
  have hm : l.countP q ≤ l.countP (fun z => p z || decide (z = y)) := by
    apply List.countP_mono_left
    intro z _ hq
    by_cases hz : z = y
    · simp [hz]
    · simp [hz, h z hz hq]
  cases hp : p y with
  | false => rw [count_one_add l p y nd hy hp] at hm; exact hm
  | true =>
    have he : l.countP (fun z => p z || decide (z = y)) = l.countP p := by
      apply List.countP_congr
      intro z _
      by_cases hz : z = y <;> simp [hz, hp]
    rw [he] at hm
    omega

private theorem count_transfer_le {α : Type} [DecidableEq α] (l : List α)
    (p q : α → Bool) (x y : α) (nd : l.Nodup) (hx : x ∈ l) (hy : y ∈ l)
    (_hxy : x ≠ y) (hp : p x = true) (hq : q x = false)
    (h : ∀ z, z ≠ y → q z = true → p z = true) :
    l.countP q ≤ l.countP p := by
  let p' : α → Bool := fun z => p z && !decide (z = x)
  have he : l.countP p' + 1 = l.countP p := count_one_remove l p x nd hx hp
  have hm : l.countP q ≤ l.countP p' + 1 := by
    apply count_gain_le l p' q y nd hy
    intro z hzy hz
    have hzx : z ≠ x := by intro hh; subst z; simp [hq] at hz
    simp [p', hzx, h z hzy hz]
  omega

abbrev Blue (n : Nat) := Fin n → Bool
abbrev Graph (n : Nat) := Fin n → Fin n → Bool

def Sub {n : Nat} (U V : Blue n) : Prop := ∀ x, U x = true → V x = true

def add {n : Nat} (U : Blue n) (v : Fin n) : Blue n := fun x => U x || decide (x = v)
def join {n : Nat} (U V : Blue n) : Blue n := fun x => U x || V x

def Force {n : Nat} (g : Graph n) (U : Blue n) (x y : Fin n) : Prop :=
  U x = true ∧ U y = false ∧ g x y = true ∧
  ∀ z, z ≠ y → g x z = true → U z = true

def Closed {n : Nat} (g : Graph n) (U : Blue n) : Prop := ∀ x y, ¬ Force g U x y

def bd {n : Nat} (g : Graph n) (U : Blue n) (x : Fin n) : Bool :=
  U x && (List.finRange n).any (fun y => g x y && !U y)

def bdPlus {n : Nat} (g : Graph n) (U : Blue n) (u x : Fin n) : Bool :=
  bd g U x || (decide (x = u) && U x)

def bcount {n : Nat} (g : Graph n) (U : Blue n) : Nat := (List.finRange n).countP (bd g U)
def pcount {n : Nat} (g : Graph n) (U : Blue n) (u : Fin n) : Nat := (List.finRange n).countP (bdPlus g U u)

@[simp] theorem add_self {n} (U : Blue n) (v : Fin n) : add U v v = true := by simp [add]
@[simp] theorem add_other {n} (U : Blue n) {v x : Fin n} (h : x ≠ v) : add U v x = U x := by simp [add, h]
theorem sub_add {n} (U : Blue n) (v : Fin n) : Sub U (add U v) := by intro x h; simp [add,h]
theorem sub_trans {n} {U V W : Blue n} (h : Sub U V) (j : Sub V W) : Sub U W := fun x hx => j x (h x hx)

theorem bd_iff {n} (g : Graph n) (U : Blue n) (x : Fin n) :
    bd g U x = true ↔ U x = true ∧ ∃ y, g x y = true ∧ U y = false := by
  simp [bd, List.any_eq_true, List.mem_finRange, Bool.and_eq_true]

theorem bd_old {n} (g : Graph n) (U : Blue n) {v x : Fin n} (h : x ≠ v) :
    bd g (add U v) x = true → bd g U x = true := by
  rw [bd_iff, bd_iff]
  rintro ⟨hb,y,he,hw⟩
  refine ⟨by simpa [add_other U h] using hb,y,he,?_⟩
  by_cases hu : U y = true
  · have := sub_add U v y hu
    simp [this] at hw
  · cases h' : U y <;> simp_all

theorem plus_old {n} (g : Graph n) (U : Blue n) (u : Fin n) {v x : Fin n} (h : x ≠ v) :
    bdPlus g (add U v) u x = true → bdPlus g U u x = true := by
  simp only [bdPlus, Bool.or_eq_true, Bool.and_eq_true]
  rintro (hb | ⟨hu,hb⟩)
  · exact Or.inl (bd_old g U h hb)
  · exact Or.inr ⟨hu, by simpa [add_other U h] using hb⟩

theorem bd_before_force {n} {g : Graph n} {U : Blue n} {x y : Fin n} (h : Force g U x y) :
    bd g U x = true := (bd_iff g U x).2 ⟨h.1, y, h.2.2.1,h.2.1⟩

theorem all_blue_after_force {n} {g : Graph n} {U : Blue n} {x y : Fin n} (h : Force g U x y) :
    ∀ z, g x z = true → add U y z = true := by
  intro z hz
  by_cases hzy : z = y
  · subst z; simp
  · rw [add_other U hzy]
    exact h.2.2.2 z hzy hz

theorem bd_after_force {n} {g : Graph n} {U : Blue n} {x y : Fin n} (h : Force g U x y) :
    bd g (add U y) x = false := by
  cases hb : bd g (add U y) x
  · rfl
  · obtain ⟨_,z,hz,hw⟩ := (bd_iff g (add U y) x).1 hb
    simp [all_blue_after_force h z hz] at hw

theorem force_ne {n} {g : Graph n} {U : Blue n} {x y : Fin n} (h : Force g U x y) : x ≠ y := by
  intro hh; subst y; have hf := h.2.1; rw [h.1] at hf; contradiction

theorem bcount_add {n} (g : Graph n) (U : Blue n) (v : Fin n) :
    bcount g (add U v) ≤ bcount g U + 1 :=
  count_gain_le (List.finRange n) (bd g U) (bd g (add U v)) v (List.nodup_finRange n)
    (List.mem_finRange v) (fun _ hz => bd_old g U hz)

theorem bcount_force {n} {g : Graph n} {U : Blue n} {x y : Fin n} (h : Force g U x y) :
    bcount g (add U y) ≤ bcount g U :=
  count_transfer_le (List.finRange n) (bd g U) (bd g (add U y)) x y (List.nodup_finRange n)
    (List.mem_finRange x) (List.mem_finRange y) (force_ne h) (bd_before_force h) (bd_after_force h)
    (fun _ hz => bd_old g U hz)

theorem pcount_add {n} (g : Graph n) (U : Blue n) (u v : Fin n) :
    pcount g (add U v) u ≤ pcount g U u + 1 :=
  count_gain_le (List.finRange n) (bdPlus g U u) (bdPlus g (add U v) u) v (List.nodup_finRange n)
    (List.mem_finRange v) (fun _ hz => plus_old g U u hz)

theorem pcount_force {n} {g : Graph n} {U : Blue n} {u x y : Fin n} (h : Force g U x y) (hxu : x ≠ u) :
    pcount g (add U y) u ≤ pcount g U u := by
  apply count_transfer_le (List.finRange n) (bdPlus g U u) (bdPlus g (add U y) u) x y
    (List.nodup_finRange n) (List.mem_finRange x) (List.mem_finRange y) (force_ne h)
  · simp [bdPlus, bd_before_force h]
  · simp [bdPlus, bd_after_force h, hxu]
  · exact fun _ hz => plus_old g U u hz

theorem pcount_eq_bcount {n} (g : Graph n) (U : Blue n) (u : Fin n)
    (h : U u = false ∨ bd g U u = true) : pcount g U u = bcount g U := by
  apply List.countP_congr
  intro x _
  by_cases hx : x = u
  · subst x
    rcases h with hw|hb
    · simp [bdPlus, hw]
    · simp [bdPlus, hb]
  · simp [bdPlus, hx]

theorem pcount_eq_bcount_add {n} (g : Graph n) (U : Blue n) (u : Fin n)
    (hu : U u = true) (hb : bd g U u = false) : pcount g U u = bcount g U + 1 := by
  have he : (List.finRange n).countP (bdPlus g U u) = (List.finRange n).countP (fun z => bd g U z || decide (z = u)) := by
    apply List.countP_congr
    intro x _
    by_cases hx : x = u <;> simp [bdPlus, hx, hu]
  unfold pcount bcount
  rw [he, count_one_add _ _ _ (List.nodup_finRange n) (List.mem_finRange u) hb]


def run {n} (U : Blue n) (fs : List (Fin n × Fin n)) : Blue n :=
  match fs with
  | [] => U
  | (_, y) :: tail => run (add U y) tail

def Valid {n} (g : Graph n) (U : Blue n) (fs : List (Fin n × Fin n)) : Prop :=
  match fs with
  | [] => True
  | (x,y) :: tail => Force g U x y ∧ Valid g (add U y) tail

theorem run_sub {n} (U : Blue n) (fs : List (Fin n × Fin n)) : Sub U (run U fs) := by
  induction fs generalizing U with
  | nil => exact fun _ h => h
  | cons f fs ih => exact sub_trans (sub_add U f.2) (ih (add U f.2))

theorem valid_bcount {n} {g : Graph n} {U : Blue n} {fs : List (Fin n × Fin n)}
    (h : Valid g U fs) : bcount g (run U fs) ≤ bcount g U := by
  induction fs generalizing U with
  | nil => exact Nat.le_refl _
  | cons f fs ih => exact Nat.le_trans (ih h.2) (bcount_force h.1)

theorem valid_pcount_avoid {n} {g : Graph n} {U : Blue n} {fs : List (Fin n × Fin n)}
    (h : Valid g U fs) (u : Fin n) (ha : ∀ f ∈ fs, f.1 ≠ u) :
    pcount g (run U fs) u ≤ pcount g U u := by
  induction fs generalizing U with
  | nil => exact Nat.le_refl _
  | cons f fs ih =>
    exact Nat.le_trans (ih h.2 (fun f hf => ha f (List.mem_cons_of_mem _ hf)))
      (pcount_force h.1 (ha f (by simp)))

theorem run_eq_on {n} {D U L : Blue n} {fs : List (Fin n × Fin n)}
    (h : ∀ z, D z = true → U z = L z) (ht : ∀ f ∈ fs, D f.2 = false) :
    ∀ z, D z = true → run U fs z = L z := by
  induction fs generalizing U with
  | nil => exact h
  | cons f fs ih =>
    apply ih (U := add U f.2) _ (fun f hf => ht f (List.mem_cons_of_mem _ hf))
    intro z hz
    have hne : z ≠ f.2 := by
      intro he; subst z; have hf := ht f (by simp); rw [hz] at hf; contradiction
    rw [add_other U hne, h z hz]

theorem firstReturn {n} {g : Graph n} {D U : Blue n} {s : Fin n}
    {fs : List (Fin n × Fin n)} (hv : Valid g U fs)
    (hd : D s = true) (hs : U s = false) (hr : run U fs s = true) :
    ∃ (pre : List (Fin n × Fin n)) (u w : Fin n),
      Valid g U pre ∧ (∀ f ∈ pre, D f.2 = false) ∧
      Force g (run U pre) u w ∧ D w = true := by
  induction fs generalizing U with
  | nil => change U s = true at hr; rw [hs] at hr; contradiction
  | cons f fs ih =>
    cases hf : D f.2 with
    | true => exact ⟨[], f.1, f.2, trivial, by simp, hv.1, hf⟩
    | false =>
      have hne : s ≠ f.2 := by intro he; subst s; rw [hd] at hf; contradiction
      have hs' : add U f.2 s = false := by rw [add_other U hne, hs]
      obtain ⟨pre,u,w,hvp,ht,hfuw,hdw⟩ := ih hv.2 hs' hr
      refine ⟨f::pre,u,w,⟨hv.1,hvp⟩,?_,hfuw,hdw⟩
      intro e he
      rcases List.mem_cons.1 he with he|he
      · subst e; exact hf
      · exact ht e he

theorem noEarlierForcer {n} {g : Graph n} {U : Blue n} {fs : List (Fin n × Fin n)}
    (hv : Valid g U fs) {u w : Fin n} (hf : Force g (run U fs) u w) :
    ∀ f ∈ fs, f.1 ≠ u := by
  induction fs generalizing U with
  | nil => simp
  | cons e fs ih =>
    intro f hmem
    rcases List.mem_cons.1 hmem with he|he
    · subst f
      intro heq
      have hgw : g e.1 w = true := by rw [heq]; exact hf.2.2.1
      have hb := all_blue_after_force hv.1 w hgw
      have hbr := run_sub (add U e.2) fs w hb
      have hw := hf.2.1
      change run (add U e.2) fs w = false at hw
      rw [hbr] at hw; contradiction
    · exact ih hv.2 hf f he

theorem sub_join_right {n} (D U : Blue n) : Sub U (join D U) := by
  intro x hx; simp [join,hx]
theorem sub_join_left {n} (D U : Blue n) : Sub D (join D U) := by
  intro x hx; simp [join,hx]
theorem join_add {n} (D U : Blue n) (v : Fin n) :
    join D (add U v) = add (join D U) v := by
  funext x; simp [join,add,Bool.or_assoc]
theorem join_of_sub {n} {D U : Blue n} (h : Sub U D) : join D U = D := by
  funext x; cases hu : U x
  · simp [join,hu]
  · simp [join,h x hu]

theorem force_extend {n} {g : Graph n} {U V : Blue n} {x y : Fin n}
    (h : Force g U x y) (hs : Sub U V) (hy : V y = false) : Force g V x y :=
  ⟨hs x h.1, hy, h.2.2.1, fun z hz he => hs z (h.2.2.2 z hz he)⟩

theorem replay_prefix {n} {g : Graph n} {D U : Blue n} {fs : List (Fin n × Fin n)}
    (hv : Valid g U fs) (ht : ∀ f ∈ fs, D f.2 = false) :
    Valid g (join D U) fs ∧ run (join D U) fs = join D (run U fs) := by
  induction fs generalizing U with
  | nil => exact ⟨trivial,rfl⟩
  | cons f fs ih =>
    have hf : Force g (join D U) f.1 f.2 :=
      force_extend hv.1 (sub_join_right D U) (by simp [join, ht f (by simp), hv.1.2.1])
    obtain ⟨hv',hr⟩ := ih hv.2 (fun f hf => ht f (List.mem_cons_of_mem _ hf))
    constructor
    · change Force g (join D U) f.1 f.2 ∧ Valid g (add (join D U) f.2) fs
      exact ⟨hf, by rw [← join_add]; exact hv'⟩
    · change run (add (join D U) f.2) fs = join D (run (add U f.2) fs)
      rw [← join_add, hr]

/-- Boundary conservation up to the first force returning to D. -/
theorem first_return_boundary {n} {g : Graph n} {D L : Blue n} {v s : Fin n}
    (hcl : Closed g L) (hLD : Sub L D) (hv : D v = false)
    (hDs : D s = true) (hLs : L s = false)
    {fs : List (Fin n × Fin n)} (hvalid : Valid g (add L v) fs)
    (hreach : run (add L v) fs s = true) :
    ∃ pre : List (Fin n × Fin n),
      Valid g (add D v) pre ∧ bcount g (run (add D v) pre) ≤ bcount g D := by
  have hinit : ∀ z, D z = true → add L v z = L z := by
    intro z hz
    apply add_other L
    intro he; subst z; rw [hz] at hv; contradiction
  obtain ⟨pre,u,w,hpre,ht,hforce,hdw⟩ := firstReturn hvalid hDs (by rw [hinit s hDs,hLs]) hreach
  let U := run (add L v) pre
  let Y := join D U
  have heq : ∀ z, D z = true → U z = L z := run_eq_on hinit ht
  have hfor : ∀ f ∈ pre, f.1 ≠ u := noEarlierForcer hpre hforce
  have hDinit : D u = false ∨ bd g D u = true := by
    cases hdu : D u
    · exact Or.inl rfl
    · right
      apply (bd_iff g D u).2
      refine ⟨hdu,?_⟩
      by_cases hn : ∃ y, g u y = true ∧ D y = false
      · exact hn
      · exfalso
        have hall : ∀ z, g u z = true → D z = true := by
          intro z hz
          cases hdz : D z
          · exact False.elim (hn ⟨z,hz,hdz⟩)
          · rfl
        have hlu : L u = true := by rw [← heq u hdu]; exact hforce.1
        have hlw : L w = false := by rw [← heq w hdw]; exact hforce.2.1
        apply hcl u w
        exact ⟨hlu,hlw,hforce.2.2.1,fun z hz hgz => by
          rw [← heq z (hall z hgz)]; exact hforce.2.2.2 z hz hgz⟩
  have hyu : Y u = true := sub_join_right D U u hforce.1
  have hyb : bd g Y u = false := by
    cases hb : bd g Y u
    · rfl
    · obtain ⟨_,z,hgz,hw⟩ := (bd_iff g Y u).1 hb
      by_cases hz : z = w
      · subst z; have hh : Y w = true := sub_join_left D U w hdw; rw [hh] at hw; contradiction
      · have hh : Y z = true := sub_join_right D U z (hforce.2.2.2 z hz hgz)
        rw [hh] at hw; contradiction
  obtain ⟨hvp,hr⟩ := replay_prefix hpre ht
  rw [join_add,join_of_sub hLD] at hvp hr
  refine ⟨pre,hvp,?_⟩
  have hdec := valid_pcount_avoid hvp u hfor
  have hinc := pcount_add g D u v
  have hbase := pcount_eq_bcount g D u hDinit
  have hend := pcount_eq_bcount_add g Y u hyu hyb
  change run (add D v) pre = Y at hr
  rw [hr,hend] at hdec
  rw [hbase] at hinc
  rw [hr]
  omega


theorem sub_closed_run {n} {g : Graph n} {U E : Blue n} {fs : List (Fin n × Fin n)}
    (hcl : Closed g E) (hsub : Sub U E) (hv : Valid g U fs) : Sub (run U fs) E := by
  induction fs generalizing U with
  | nil => exact hsub
  | cons f fs ih =>
    have he : E f.2 = true := by
      cases h : E f.2
      · exact False.elim (hcl f.1 f.2 (force_extend hv.1 hsub h))
      · rfl
    apply ih (U := add U f.2) _ hv.2
    intro z hz
    by_cases h : z = f.2
    · subst z; exact he
    · rw [add_other U h] at hz; exact hsub z hz

theorem replay_mono {n} {g : Graph n} {U V : Blue n} {fs : List (Fin n × Fin n)}
    (hv : Valid g U fs) (hsub : Sub U V) :
    ∃ qs : List (Fin n × Fin n), Valid g V qs ∧ run V qs = join V (run U fs) := by
  induction fs generalizing U V with
  | nil => exact ⟨[], trivial, (join_of_sub hsub).symm⟩
  | cons f fs ih =>
    cases h : V f.2
    · have hforce : Force g V f.1 f.2 := force_extend hv.1 hsub h
      have hs : Sub (add U f.2) (add V f.2) := by
        intro z hz
        by_cases he : z = f.2
        · subst z; simp
        · rw [add_other U he] at hz; rw [add_other V he]; exact hsub z hz
      obtain ⟨qs,hq,hr⟩ := ih hv.2 hs
      refine ⟨f::qs,⟨hforce,hq⟩,?_⟩
      change run (add V f.2) qs = join V (run (add U f.2) fs)
      rw [hr]
      funext z
      by_cases he : z = f.2
      · subst z
        have ht := run_sub (add U f.2) fs f.2 (add_self U f.2)
        simp [join, ht]
      · simp [join,add_other V he]
    · have hs : Sub (add U f.2) V := by
        intro z hz
        by_cases he : z = f.2
        · subst z; exact h
        · rw [add_other U he] at hz; exact hsub z hz
      exact ih hv.2 hs

def IsClosure {n} (g : Graph n) (U E : Blue n) : Prop :=
  Closed g E ∧ ∃ fs : List (Fin n × Fin n), Valid g U fs ∧ run U fs = E

theorem closure_least {n} {g : Graph n} {U E F : Blue n}
    (he : IsClosure g U E) (hf : Closed g F) (hsub : Sub U F) : Sub E F := by
  obtain ⟨_,fs,hv,hr⟩ := he
  rw [← hr]
  exact sub_closed_run hf hsub hv

theorem closure_contains {n} {g : Graph n} {U E : Blue n}
    (he : IsClosure g U E) : Sub U E := by
  obtain ⟨_,fs,_,hr⟩ := he
  rw [← hr]; exact run_sub U fs

theorem closure_unique {n} {g : Graph n} {U E F : Blue n}
    (he : IsClosure g U E) (hf : IsClosure g U F) : E = F := by
  have hEF := closure_least he hf.1 (closure_contains hf)
  have hFE := closure_least hf he.1 (closure_contains he)
  funext z
  cases e : E z <;> cases f : F z
  · rfl
  · have := hFE z f; rw [e] at this; contradiction
  · have := hEF z e; rw [f] at this; contradiction
  · rfl

def whiteCount {n} (U : Blue n) : Nat := (List.finRange n).countP (fun z => !U z)

theorem white_add {n} (U : Blue n) (v : Fin n) (hv : U v = false) :
    whiteCount (add U v) + 1 = whiteCount U := by
  unfold whiteCount
  have he : (List.finRange n).countP (fun z => !add U v z) =
      (List.finRange n).countP (fun z => !U z && !decide (z = v)) := by
    apply List.countP_congr
    intro z _
    by_cases h : z = v <;> simp [add,h]
  rw [he]
  exact count_one_remove _ _ _ (List.nodup_finRange n) (List.mem_finRange v) (by simp [hv])

theorem closure_exists {n} (g : Graph n) (U : Blue n) : ∃ E, IsClosure g U E := by
  classical
  by_cases hc : Closed g U
  · exact ⟨U,hc,[],trivial,rfl⟩
  · have hex : ∃ x y, Force g U x y := by simpa [Closed] using hc
    obtain ⟨x,y,hf⟩ := hex
    obtain ⟨E,hE,fs,hv,hr⟩ := closure_exists g (add U y)
    exact ⟨E,hE,(x,y)::fs,⟨hf,hv⟩,hr⟩
termination_by whiteCount U
decreasing_by have := white_add U y hf.2.1; omega

/-- The first-return argument controls every terminal closure, not just one schedule. -/
theorem restart_boundary_of_spoiler {n} {g : Graph n} {D L E : Blue n} {v s : Fin n}
    (hcl : Closed g L) (hLD : Sub L D) (hv : D v = false)
    (hDs : D s = true) (hLs : L s = false)
    {fs : List (Fin n × Fin n)} (hvalid : Valid g (add L v) fs)
    (hreach : run (add L v) fs s = true) (hE : IsClosure g (add D v) E) :
    bcount g E ≤ bcount g D := by
  obtain ⟨pre,hpre,hbound⟩ := first_return_boundary hcl hLD hv hDs hLs hvalid hreach
  let Y := run (add D v) pre
  have hYE : Sub Y E := sub_closed_run hE.1 (closure_contains hE) hpre
  obtain ⟨_,qs,hqs,hqr⟩ := hE
  obtain ⟨rs,hrs,hrr⟩ := replay_mono hqs (run_sub (add D v) pre)
  rw [hqr] at hrr
  have heq : join Y E = E := by
    funext z
    cases hy : Y z
    · simp [join,hy]
    · simp [join,hy,hYE z hy]
  change run Y rs = join Y E at hrr
  rw [heq] at hrr
  have hb := valid_bcount hrs
  change bcount g (run Y rs) ≤ bcount g Y at hb
  rw [hrr] at hb
  exact Nat.le_trans hb hbound

def remove {n} (S : Blue n) (s : Fin n) : Blue n := fun z => S z && !decide (z = s)

theorem sub_remove {n} (S : Blue n) (s : Fin n) : Sub (remove S s) S := by
  intro z hz
  simp only [remove, Bool.and_eq_true] at hz
  exact hz.1

/-- Zero forcing irredundance, represented by closed witnesses (complements of forts). -/
def ZIr {n} (g : Graph n) (S : Blue n) : Prop :=
  ∀ s, S s = true → ∃ L, Closed g L ∧ Sub (remove S s) L ∧ L s = false

def MaxZIr {n} (g : Graph n) (S : Blue n) : Prop :=
  ZIr g S ∧ ∀ v, S v = false → ¬ ZIr g (add S v)

/-- Full boundary-conservation theorem for a restart outside a closed superset of a maximal ZIr set. -/
theorem maximal_restart_boundary {n} {g : Graph n} {S D E : Blue n} {v : Fin n}
    (hmax : MaxZIr g S) (hD : Closed g D) (hSD : Sub S D)
    (hv : D v = false) (hE : IsClosure g (add D v) E) :
    bcount g E ≤ bcount g D := by
  classical
  have hsv : S v = false := by
    cases hs : S v
    · rfl
    · have := hSD v hs; rw [hv] at this; contradiction
  have hbad := hmax.2 v hsv
  have hex : ∃ s, add S v s = true ∧
      ∀ L, Closed g L → Sub (remove (add S v) s) L → L s = true := by
    by_cases he : ∃ s, add S v s = true ∧
        ∀ L, Closed g L → Sub (remove (add S v) s) L → L s = true
    · exact he
    · exfalso
      apply hbad
      intro s hs
      by_cases hw : ∃ L, Closed g L ∧ Sub (remove (add S v) s) L ∧ L s = false
      · exact hw
      · exfalso
        apply he
        refine ⟨s,hs,?_⟩
        intro L hc hsub
        cases hls : L s
        · exact False.elim (hw ⟨L,hc,hsub,hls⟩)
        · rfl
  obtain ⟨s,hs,hspoil⟩ := hex
  have hne : s ≠ v := by
    intro he; subst s
    have hsub : Sub (remove (add S v) v) D := by
      intro z hz
      have hz' : add S v z = true ∧ !decide (z = v) = true := by
        simpa [remove] using hz
      have hn : z ≠ v := by simpa using hz'.2
      rw [add_other S hn] at hz'
      exact hSD z hz'.1
    have := hspoil D hD hsub
    rw [hv] at this; contradiction
  rw [add_other S hne] at hs
  obtain ⟨L,hL⟩ := closure_exists g (remove S s)
  have hLD := closure_least hL hD (sub_trans (sub_remove S s) hSD)
  obtain ⟨F,hF,hsubF,hFs⟩ := hmax.1 s hs
  have hLF := closure_least hL hF hsubF
  have hLs : L s = false := by
    cases hl : L s
    · rfl
    · have := hLF s hl; rw [hFs] at this; contradiction
  obtain ⟨K,hK⟩ := closure_exists g (add L v)
  have hR : Sub (remove (add S v) s) (add L v) := by
    intro z hz
    by_cases hzv : z = v
    · subst z; simp
    · have hrr : remove S s z = true := by
        simpa [remove,add_other S hzv] using hz
      exact sub_add L v z (closure_contains hL z hrr)
  have hKs : K s = true := hspoil K hK.1 (sub_trans hR (closure_contains hK))
  obtain ⟨_,fs,hvalid,hr⟩ := hK
  exact restart_boundary_of_spoiler hL.1 hLD hv (hSD s hs) hLs hvalid (by rw [hr]; exact hKs) hE

#print axioms maximal_restart_boundary

def size {n} (U : Blue n) : Nat := (List.finRange n).countP U

theorem bcount_le_size {n} (g : Graph n) (U : Blue n) : bcount g U ≤ size U := by
  apply List.countP_mono_left
  intro z _ hz
  exact ((bd_iff g U z).1 hz).1

theorem size_mono {n} {U V : Blue n} (hs : Sub U V) : size U ≤ size V := by
  apply List.countP_mono_left
  intro z _ hz; exact hs z hz

def vrun {n} (U : Blue n) (vs : List (Fin n)) : Blue n :=
  match vs with
  | [] => U
  | v::tail => vrun (add U v) tail

def Fresh {n} (U : Blue n) (vs : List (Fin n)) : Prop :=
  match vs with
  | [] => True
  | v::tail => U v = false ∧ Fresh (add U v) tail

def Bounded {n} (g : Graph n) (k : Nat) (U : Blue n) (vs : List (Fin n)) : Prop :=
  bcount g U ≤ k ∧ match vs with
  | [] => True
  | v::tail => Bounded g k (add U v) tail

theorem vrun_sub {n} (U : Blue n) (vs : List (Fin n)) : Sub U (vrun U vs) := by
  induction vs generalizing U with
  | nil => exact fun _ h => h
  | cons v vs ih => exact sub_trans (sub_add U v) (ih (add U v))

theorem vrun_append {n} (U : Blue n) (a b : List (Fin n)) :
    vrun U (a ++ b) = vrun (vrun U a) b := by
  induction a generalizing U with
  | nil => rfl
  | cons v a ih => exact ih (add U v)

theorem fresh_append {n} {U : Blue n} {a b : List (Fin n)}
    (ha : Fresh U a) (hb : Fresh (vrun U a) b) : Fresh U (a ++ b) := by
  induction a generalizing U with
  | nil => exact hb
  | cons v a ih => exact ⟨ha.1, ih ha.2 hb⟩

theorem bounded_append {n} {g : Graph n} {k : Nat} {U : Blue n} {a b : List (Fin n)}
    (ha : Bounded g k U a) (hb : Bounded g k (vrun U a) b) : Bounded g k U (a ++ b) := by
  induction a generalizing U with
  | nil => exact hb
  | cons v a ih => exact ⟨ha.1, ih ha.2 hb⟩

theorem vrun_targets {n} (U : Blue n) (fs : List (Fin n × Fin n)) :
    vrun U (fs.map Prod.snd) = run U fs := by
  induction fs generalizing U with
  | nil => rfl
  | cons f fs ih => exact ih (add U f.2)

theorem fresh_targets {n} {g : Graph n} {U : Blue n} {fs : List (Fin n × Fin n)}
    (hv : Valid g U fs) : Fresh U (fs.map Prod.snd) := by
  induction fs generalizing U with
  | nil => trivial
  | cons f fs ih => exact ⟨hv.1.2.1, ih hv.2⟩

theorem bounded_targets {n} {g : Graph n} {k : Nat} {U : Blue n} {fs : List (Fin n × Fin n)}
    (hv : Valid g U fs) (hk : bcount g U ≤ k) : Bounded g k U (fs.map Prod.snd) := by
  induction fs generalizing U with
  | nil => exact ⟨hk,trivial⟩
  | cons f fs ih => exact ⟨hk,ih hv.2 (Nat.le_trans (bcount_force hv.1) hk)⟩

theorem fresh_white {n} {U : Blue n} {vs : List (Fin n)}
    (hf : Fresh U vs) (z : Fin n) (hz : z ∈ vs) : U z = false := by
  induction vs generalizing U with
  | nil => simp at hz
  | cons v vs ih =>
    rcases List.mem_cons.1 hz with he|he
    · subst z; exact hf.1
    · have h := ih hf.2 he
      cases hu : U z
      · rfl
      · have ht := sub_add U v z hu; rw [ht] at h; contradiction

theorem fresh_nodup {n} {U : Blue n} {vs : List (Fin n)} (hf : Fresh U vs) : vs.Nodup := by
  induction vs generalizing U with
  | nil => simp
  | cons v vs ih =>
    rw [List.nodup_cons]
    refine ⟨?_,ih hf.2⟩
    intro hv
    have h := fresh_white hf.2 v hv
    rw [add_self] at h; contradiction

theorem vrun_mem {n} (U : Blue n) (vs : List (Fin n)) (z : Fin n) :
    vrun U vs z = true ↔ U z = true ∨ z ∈ vs := by
  induction vs generalizing U with
  | nil => simp [vrun]
  | cons v vs ih => simp only [vrun,ih,add,Bool.or_eq_true,List.mem_cons,decide_eq_true_eq,or_assoc]

theorem bounded_prefix {n} {g : Graph n} {k : Nat} {U : Blue n} {vs : List (Fin n)}
    (hb : Bounded g k U vs) (i : Nat) : bcount g (vrun U (vs.take i)) ≤ k := by
  induction vs generalizing U i with
  | nil => simpa [vrun] using hb.1
  | cons v vs ih =>
    cases i with
    | zero => exact hb.1
    | succ i => exact ih hb.2 i

/-- Starting with a closed superset of a maximal irredundant set, an ordering of all
remaining vertices has maximum out-boundary at most one more than the current boundary. -/
theorem finish_order {n} (g : Graph n) (S D : Blue n)
    (hm : MaxZIr g S) (hc : Closed g D) (hs : Sub S D) :
    ∃ vs : List (Fin n), Fresh D vs ∧ Bounded g (bcount g D + 1) D vs ∧
      ∀ z, vrun D vs z = true := by
  classical
  by_cases hall : ∀ z, D z = true
  · exact ⟨[],trivial,⟨by omega,trivial⟩,hall⟩
  · have hex : ∃ v, D v = false := by
      by_cases he : ∃ v, D v = false
      · exact he
      · exfalso; apply hall; intro z; cases hz : D z
        · exact False.elim (he ⟨z,hz⟩)
        · rfl
    obtain ⟨v,hv⟩ := hex
    obtain ⟨E,hE⟩ := closure_exists g (add D v)
    have hb := maximal_restart_boundary hm hc hs hv hE
    have hDE := sub_trans (sub_add D v) (closure_contains hE)
    have hSE := sub_trans hs hDE
    have hEless : whiteCount E < whiteCount D := by
      have hw : whiteCount E ≤ whiteCount (add D v) := by
        apply List.countP_mono_left
        intro z _ hz
        cases h : add D v z
        · rfl
        · have hh := closure_contains hE z h
          simp [hh] at hz
      have h := white_add D v hv
      omega
    obtain ⟨vs,hfresh,hbounded,hdone⟩ := finish_order g S E hm hE.1 hSE
    obtain ⟨_,fs,hfs,hfr⟩ := hE
    let targets := fs.map Prod.snd
    have hr : vrun (add D v) targets = E := (vrun_targets _ _).trans hfr
    have hft : Fresh (add D v) targets := fresh_targets hfs
    have hbt : Bounded g (bcount g D + 1) (add D v) targets := bounded_targets hfs (bcount_add g D v)
    have hmon : ∀ (U : Blue n) (l : List (Fin n)), Bounded g (bcount g E + 1) U l →
        Bounded g (bcount g D + 1) U l := by
      intro U l h
      induction l generalizing U with
      | nil => exact ⟨by have := h.1; omega,trivial⟩
      | cons a l ih => exact ⟨by have := h.1; omega, ih _ h.2⟩
    refine ⟨v::(targets ++ vs), ⟨hv,fresh_append hft (by rw [hr]; exact hfresh)⟩,
      ⟨by omega,bounded_append hbt (by rw [hr]; exact hmon E vs hbounded)⟩,?_⟩
    intro z
    change vrun (add D v) (targets ++ vs) z = true
    rw [vrun_append,hr]; exact hdone z
termination_by whiteCount D
decreasing_by exact hEless

/-- Enumerate exactly the vertices in S, starting at an arbitrary subset U. -/
theorem seed_order {n} (g : Graph n) (S U : Blue n) (hs : Sub U S) :
    ∃ vs : List (Fin n), Fresh U vs ∧ Bounded g (size S) U vs ∧ vrun U vs = S := by
  classical
  have hbound : bcount g U ≤ size S := Nat.le_trans (bcount_le_size g U) (size_mono hs)
  by_cases heq : U = S
  · exact ⟨[],trivial,⟨hbound,trivial⟩,heq⟩
  · have hex : ∃ v, U v = false ∧ S v = true := by
      by_cases he : ∃ v, U v = false ∧ S v = true
      · exact he
      · exfalso; apply heq; funext z
        cases hu : U z <;> cases hz : S z
        · rfl
        · exact False.elim (he ⟨z,hu,hz⟩)
        · have := hs z hu; rw [hz] at this; contradiction
        · rfl
    obtain ⟨v,hv,hsv⟩ := hex
    have hsub : Sub (add U v) S := by
      intro z hz
      by_cases he : z = v
      · subst z; exact hsv
      · rw [add_other U he] at hz; exact hs z hz
    obtain ⟨vs,hf,hb,hr⟩ := seed_order g S (add U v) hsub
    exact ⟨v::vs,⟨hv,hf⟩,⟨hbound,hb⟩,hr⟩
termination_by whiteCount U
decreasing_by have := white_add U v hv; omega

/-- A maximal ZIr set gives a complete, repetition-free vertex ordering whose
all prefixes have out-boundary at most |S|+1. For a symmetric adjacency relation
this is the vertex-separation/pathwidth upper bound. -/
theorem maximal_vertex_order_refined {n} (g : Graph n) (S D : Blue n)
    (hm : MaxZIr g S) (hD : IsClosure g S D) :
    ∃ order : List (Fin n), order.Nodup ∧ (∀ z, z ∈ order) ∧
      ∀ i : Nat, bcount g (vrun (fun _ => false) (order.take i)) ≤ max (size S) (bcount g D + 1) := by
  obtain ⟨seeds,hseed,hseedb,hseedr⟩ := seed_order g S (fun _ => false) (by simp [Sub])
  have hSD := closure_contains hD
  obtain ⟨tail,htail,htailb,htailr⟩ := finish_order g S D hm hD.1 hSD
  obtain ⟨_,fs,hfs,hfr⟩ := hD
  let targets := fs.map Prod.snd
  have hr : vrun S targets = D := (vrun_targets _ _).trans hfr
  have hbD : bcount g D ≤ size S := by
    rw [← hfr]; exact Nat.le_trans (valid_bcount hfs) (bcount_le_size g S)
  have hft : Fresh S targets := fresh_targets hfs
  have hbt : Bounded g (size S) S targets := bounded_targets hfs (bcount_le_size g S)
  have hmon : ∀ (k : Nat) (U : Blue n) (l : List (Fin n)), k ≤ max (size S) (bcount g D + 1) →
      Bounded g k U l → Bounded g (max (size S) (bcount g D + 1)) U l := by
    intro k U l hk h
    induction l generalizing U with
    | nil => exact ⟨Nat.le_trans h.1 hk,trivial⟩
    | cons a l ih => exact ⟨Nat.le_trans h.1 hk, ih _ h.2⟩
  have hf : Fresh (fun _ => false) (seeds ++ targets ++ tail) := by
    apply fresh_append (fresh_append hseed (by rw [hseedr]; exact hft))
    rw [vrun_append,hseedr,hr]; exact htail
  have hb : Bounded g (max (size S) (bcount g D + 1)) (fun _ => false) (seeds ++ targets ++ tail) := by
    apply bounded_append (bounded_append (hmon _ _ _ (by omega) hseedb) (by rw [hseedr]; exact hmon _ _ _ (by omega) hbt))
    rw [vrun_append,hseedr,hr]; exact hmon _ _ _ (by omega) htailb
  refine ⟨seeds ++ targets ++ tail,fresh_nodup hf,?_,bounded_prefix hb⟩
  intro z
  have hfull : vrun (fun _ => false) (seeds ++ targets ++ tail) z = true := by
    rw [vrun_append,vrun_append,hseedr,hr]; exact htailr z
  simpa [vrun_mem] using hfull


theorem maximal_vertex_order {n} (g : Graph n) (S : Blue n) (hm : MaxZIr g S) :
    ∃ order : List (Fin n), order.Nodup ∧ (∀ z, z ∈ order) ∧
      ∀ i : Nat, bcount g (vrun (fun _ => false) (order.take i)) ≤ size S + 1 := by
  obtain ⟨D,hD⟩ := closure_exists g S
  obtain ⟨order,hn,ha,hb⟩ := maximal_vertex_order_refined g S D hm hD
  obtain ⟨_,fs,hfs,hfr⟩ := hD
  have hDsize : bcount g D ≤ size S := by
    rw [← hfr]; exact Nat.le_trans (valid_bcount hfs) (bcount_le_size g S)
  exact ⟨order,hn,ha,fun i => Nat.le_trans (hb i) (by omega)⟩

/-- A nonempty fort has no outside vertex with exactly one out-neighbor in it. -/
def Fort {n} (g : Graph n) (F : Blue n) : Prop :=
  (∃ z, F z = true) ∧ ∀ x y, F x = false → F y = true → g x y = true →
    ∃ z, z ≠ y ∧ g x z = true ∧ F z = true

def PrivateFortZIr {n} (g : Graph n) (S : Blue n) : Prop :=
  ∀ s, S s = true → ∃ F, Fort g F ∧ F s = true ∧
    ∀ z, S z = true → z ≠ s → F z = false

theorem closed_fort_complement {n} (g : Graph n) (L : Blue n) (s : Fin n)
    (hc : Closed g L) (hs : L s = false) : Fort g (fun z => !L z) := by
  classical
  refine ⟨⟨s,by simp [hs]⟩,?_⟩
  intro x y hx hy hg
  have hx' : L x = true := by simpa using hx
  have hy' : L y = false := by simpa using hy
  by_cases he : ∃ z, z ≠ y ∧ g x z = true ∧ !L z = true
  · exact he
  · exfalso; apply hc x y
    refine ⟨hx',hy',hg,?_⟩
    intro z hz hgz
    cases hl : L z
    · exact False.elim (he ⟨z,hz,hgz,by simp [hl]⟩)
    · rfl

theorem fort_closed_complement {n} (g : Graph n) (F : Blue n) (hf : Fort g F) :
    Closed g (fun z => !F z) := by
  intro x y h
  have hx : F x = false := by simpa using h.1
  have hy : F y = true := by simpa using h.2.1
  obtain ⟨z,hz,hgz,hfz⟩ := hf.2 x y hx hy h.2.2.1
  have hh := h.2.2.2 z hz hgz
  simp [hfz] at hh

theorem private_fort_equiv {n} (g : Graph n) (S : Blue n) :
    ZIr g S ↔ PrivateFortZIr g S := by
  constructor
  · intro h s hs
    obtain ⟨L,hc,hsub,hl⟩ := h s hs
    refine ⟨fun z => !L z,closed_fort_complement g L s hc hl,by simp [hl],?_⟩
    intro z hz hne
    have ht := hsub z (by simp [remove,hz,hne])
    simp [ht]
  · intro h s hs
    obtain ⟨F,hf,hfs,hpriv⟩ := h s hs
    refine ⟨fun z => !F z,fort_closed_complement g F hf,?_,by simp [hfs]⟩
    intro z hz
    have ht : S z = true ∧ z ≠ s := by simpa [remove] using hz
    simp [hpriv z ht.1 ht.2]

#print axioms maximal_vertex_order_refined
#print axioms maximal_vertex_order
#print axioms private_fort_equiv
end ZIrBoundary
