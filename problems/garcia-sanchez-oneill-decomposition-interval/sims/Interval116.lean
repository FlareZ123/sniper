import Std

/-! Independent, Std-only formalization of García-Sánchez–O'Neill Conjecture 1.1.
No external numerical-semigroup or set-cover lemmas are assumed. -/
namespace Interval116


abbrev Pred := Nat → Prop

def NS (S : Pred) : Prop := S 0 ∧ (∀ a b, S a → S b → S (a+b)) ∧ ∃ N, ∀ n, N ≤ n → S n

def Sub (S T : Pred) : Prop := ∀ n, S n → T n

def Irred (S : Pred) : Prop := NS S ∧ ∀ U V : Pred, NS U → NS V → Sub S U → Sub S V →
  (∀ n, S n ↔ U n ∧ V n) → Sub U S ∨ Sub V S

def Frob (S : Pred) (f : Nat) : Prop := ¬ S f ∧ ∀ n, f < n → S n

def MaxAvoid (S : Pred) (f : Nat) : Prop := NS S ∧ ¬ S f ∧ ∀ U : Pred, NS U → Sub S U → ¬ U f → Sub U S

def Reflect (S : Pred) (f : Nat) : Prop := ∀ x, 0 < x → 2*x < f → (S (f-x) ↔ ¬ S x)

theorem sub_refl (S : Pred) : Sub S S := fun _ h => h

theorem sub_trans {S T U : Pred} (h : Sub S T) (g : Sub T U) : Sub S U := fun n hn => g n (h n hn)

theorem eq_of_iff {S T : Pred} (h : ∀ n, S n ↔ T n) : S = T := by
  funext n
  exact propext (h n)

theorem least_nat (P : Nat → Prop) (h : ∃ n, P n) : ∃ n, P n ∧ ∀ k, P k → n ≤ k := by
  obtain ⟨n, hn⟩ := h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hsmall : ∃ k, k < n ∧ P k
    · obtain ⟨k, hk, hp⟩ := hsmall
      exact ih k hk hp
    · exact ⟨n, hn, fun k hp => by apply Classical.byContradiction; intro hle; exact hsmall ⟨k, by omega, hp⟩⟩

theorem greatest_bounded (P : Nat → Prop) (b : Nat) (h : ∃ n, n ≤ b ∧ P n) :
    ∃ n, n ≤ b ∧ P n ∧ ∀ k, k ≤ b → P k → k ≤ n := by
  induction b with
  | zero =>
    obtain ⟨n, hn, hp⟩ := h
    have he : n = 0 := by omega
    subst n
    exact ⟨0, Nat.le_refl _, hp, fun k hk _ => hk⟩
  | succ b ih =>
    by_cases hp : P (b+1)
    · exact ⟨b+1, Nat.le_refl _, hp, fun _ hk _ => hk⟩
    · obtain ⟨n, hn, hpn⟩ := h
      have hnb : n ≤ b := by
        apply Classical.byContradiction; intro hlt
        have he : n = b+1 := by omega
        subst n
        exact hp hpn
      obtain ⟨m, hm, hpm, hmax⟩ := ih ⟨n, hnb, hpn⟩
      refine ⟨m, by omega, hpm, fun k hk hpk => hmax k ?_ hpk⟩
      apply Classical.byContradiction; intro hlt
      have he : k = b+1 := by omega
      subst k
      exact hp hpk

theorem proper_frob {S : Pred} (hS : NS S) (h : ∃ n, ¬ S n) : ∃ f, Frob S f := by
  obtain ⟨N, hN⟩ := hS.2.2
  obtain ⟨a, ha⟩ := h
  have haN : a ≤ N := by apply Classical.byContradiction; intro hn; exact ha (hN a (by omega))
  obtain ⟨f, hf, hgap, hmax⟩ := greatest_bounded (fun n => ¬ S n) N ⟨a, haN, ha⟩
  refine ⟨f, hgap, fun n hn => ?_⟩
  by_cases hnN : N ≤ n
  · exact hN n hnN
  · apply Classical.byContradiction; intro hng
    have := hmax n (by omega) hng
    omega

theorem frob_pos {S : Pred} (hS : NS S) {f : Nat} (hf : Frob S f) : 0 < f := by
  apply Classical.byContradiction; intro h
  have : f = 0 := by omega
  subst f
  exact hf.1 hS.1

theorem add_tail_NS {S : Pred} (hS : NS S) (f : Nat) : NS (fun n => S n ∨ f < n) := by
  refine ⟨Or.inl hS.1, ?_, ⟨f+1, fun n hn => Or.inr (by omega)⟩⟩
  intro a b ha hb
  rcases ha with ha | ha <;> rcases hb with hb | hb
  · exact Or.inl (hS.2.1 a b ha hb)
  all_goals exact Or.inr (by omega)

theorem maxAvoid_frob {S : Pred} {f : Nat} (h : MaxAvoid S f) : Frob S f := by
  refine ⟨h.2.1, fun n hn => ?_⟩
  exact h.2.2 (fun n => S n ∨ f < n) (add_tail_NS h.1 f) (fun _ hs => Or.inl hs)
    (by intro h'; rcases h' with hs | hf; exact h.2.1 hs; omega) n (Or.inr hn)

theorem maxAvoid_irred {S : Pred} {f : Nat} (h : MaxAvoid S f) : Irred S := by
  refine ⟨h.1, fun U V hU hV hSU hSV hmeet => ?_⟩
  by_cases hUf : U f
  · have hVf : ¬ V f := fun hv => h.2.1 ((hmeet f).2 ⟨hUf, hv⟩)
    exact Or.inr (h.2.2 V hV hSV hVf)
  · exact Or.inl (h.2.2 U hU hSU hUf)

theorem add_frob_NS {S : Pred} (hS : NS S) {f : Nat} (hf : Frob S f) : NS (fun n => S n ∨ n = f) := by
  refine ⟨Or.inl hS.1, ?_, ?_⟩
  · intro a b ha hb
    rcases ha with ha | ha <;> rcases hb with hb | hb
    · exact Or.inl (hS.2.1 a b ha hb)
    · subst b
      by_cases h : a = 0
      · exact Or.inr (by omega)
      · exact Or.inl (hf.2 _ (by omega))
    · subst a
      by_cases h : b = 0
      · exact Or.inr (by omega)
      · exact Or.inl (hf.2 _ (by omega))
    · subst a; subst b
      exact Or.inl (hf.2 _ (by have := frob_pos hS hf; omega))
  · exact ⟨f+1, fun n hn => Or.inl (hf.2 n (by omega))⟩

theorem irred_maxAvoid {S : Pred} (h : Irred S) {f : Nat} (hf : Frob S f) : MaxAvoid S f := by
  refine ⟨h.1, hf.1, fun U hU hSU hUf => ?_⟩
  have he : ∀ n, S n ↔ U n ∧ (S n ∨ n = f) := by
    intro n; constructor
    · intro hs; exact ⟨hSU n hs, Or.inl hs⟩
    · rintro ⟨hu, hs | he⟩
      · exact hs
      · subst n; exact False.elim (hUf hu)
  rcases h.2 U (fun n => S n ∨ n = f) hU (add_frob_NS h.1 hf) hSU (fun _ hs => Or.inl hs) he with hUS | hplus
  · exact hUS
  · exact False.elim (hf.1 (hplus f (Or.inr rfl)))

-- Monotonicity of finite filtered lists.
theorem filter_sublist_imp {α : Type} (p q : α → Bool) (L : List α)
    (h : ∀ x, p x = true → q x = true) : (L.filter p).Sublist (L.filter q) := by
  induction L with
  | nil => simp
  | cons a L ih =>
    cases hp : p a <;> cases hq : q a
    · simpa [List.filter_cons, hp, hq] using ih
    · simpa [List.filter_cons, hp, hq] using ih.cons a
    · exact False.elim (by have := h a hp; simp [hq] at this)
    · simpa [List.filter_cons, hp, hq] using ih.cons_cons a

noncomputable def measure (P : Pred) (b : Nat) : Nat := by
  classical
  exact ((List.range b).filter (fun n => decide (P n))).length

theorem measure_lt {P Q : Pred} {b x : Nat} (h : Sub P Q) (hx : x < b) (hpx : ¬ P x) (hqx : Q x) :
    measure P b < measure Q b := by
  classical
  unfold measure
  have hs : ((List.range b).filter (fun n => decide (P n))).Sublist
    ((List.range b).filter (fun n => decide (Q n))) := filter_sublist_imp _ _ _ (by
      intro n hn; simp only [decide_eq_true_eq] at hn ⊢; exact h n hn)
  have hne : (List.range b).filter (fun n => decide (P n)) ≠ (List.range b).filter (fun n => decide (Q n)) := by
    intro he
    have hm : x ∈ (List.range b).filter (fun n => decide (Q n)) := List.mem_filter.mpr ⟨List.mem_range.mpr hx, by simp [hqx]⟩
    rw [← he] at hm
    exact hpx (by simpa using (List.mem_filter.mp hm).2)
  have hle := hs.length_le
  apply Classical.byContradiction; intro hlt
  exact hne (hs.eq_of_length (by omega))

theorem exists_maxAvoid {S : Pred} (hS : NS S) {f : Nat} (hf : ¬ S f) : ∃ U, Sub S U ∧ MaxAvoid U f := by
  classical
  let P : Nat → Prop := fun k => ∃ T : Pred, NS T ∧ Sub S T ∧ Frob T f ∧ measure (fun n => ¬ T n) (f+1) = k
  let T0 : Pred := fun n => S n ∨ f < n
  have hT0 : NS T0 := add_tail_NS hS f
  have hsub0 : Sub S T0 := fun _ hn => Or.inl hn
  have hF0 : Frob T0 f := ⟨by simp [T0, hf], fun _ hn => Or.inr hn⟩
  obtain ⟨k, ⟨T, hT, hST, hFt, hmeas⟩, hmin⟩ := least_nat P ⟨_, T0, hT0, hsub0, hF0, rfl⟩
  refine ⟨T, hST, hT, hFt.1, fun V hV hTV hVf n hn => ?_⟩
  apply Classical.byContradiction; intro hTn
  have hnf : n < f+1 := by
    apply Classical.byContradiction; intro hn'; exact hTn (hFt.2 n (by omega))
  have hFV : Frob V f := ⟨hVf, fun n hn => hTV n (hFt.2 n hn)⟩
  have hlt : measure (fun n => ¬ V n) (f+1) < measure (fun n => ¬ T n) (f+1) :=
    measure_lt (fun a ha hb => ha (hTV a hb)) hnf (by simp [hn]) hTn
  have hle := hmin _ ⟨V, hV, sub_trans hST hTV, hFV, rfl⟩
  omega

-- No complementary pair or midpoint can consist of two members.
theorem no_pair {S : Pred} (hS : NS S) {f x : Nat} (hf : Frob S f) (hx : x ≤ f) :
    S x → ¬ S (f-x) := by
  intro ha hb
  have hc := hS.2.1 x (f-x) ha hb
  have he : x + (f-x) = f := by omega
  exact hf.1 (he ▸ hc)

theorem maxAvoid_reflect {S : Pred} {f : Nat} (h : MaxAvoid S f) : Reflect S f := by
  intro x hx hxf
  have hf := maxAvoid_frob h
  constructor
  · intro hfx hs
    exact no_pair h.1 hf (by omega) hs hfx
  · intro hs
    apply Classical.byContradiction; intro hfx
    let Bad : Pred := fun z => f < 2*z ∧ z < f ∧ ¬ S z ∧ ¬ S (f-z)
    have hb : Bad (f-x) := by
      refine ⟨by omega, by omega, hfx, ?_⟩
      have he : f-(f-x) = x := by omega
      rw [he]; exact hs
    obtain ⟨z, hz, ⟨hzh, hzf, hzg, hzg'⟩, hmax⟩ := greatest_bounded Bad f ⟨f-x, by omega, hb⟩
    let U : Pred := fun n => S n ∨ n = z
    have hU : NS U := by
      refine ⟨Or.inl h.1.1, ?_, ⟨f+1, fun n hn => Or.inl (hf.2 n (by omega))⟩⟩
      have addz : ∀ y, S y → U (z+y) := by
        intro y hy
        by_cases hy0 : y = 0
        · exact Or.inr (by omega)
        by_cases htail : f < z+y
        · exact Or.inl (hf.2 _ htail)
        by_cases heq : z+y = f
        · have he : y = f-z := by omega
          exact False.elim (hzg' (he ▸ hy))
        · by_cases hm : S (z+y)
          · exact Or.inl hm
          · have hcomp : ¬ S (f-(z+y)) := by
              intro hs'
              have ha := h.1.2.1 y (f-(z+y)) hy hs'
              have he : y+(f-(z+y)) = f-z := by omega
              exact hzg' (he ▸ ha)
            have hz' : Bad (z+y) := ⟨by omega, by omega, hm, hcomp⟩
            have := hmax (z+y) (by omega) hz'
            omega
      intro a b ha hb
      rcases ha with ha | ha <;> rcases hb with hb | hb
      · exact Or.inl (h.1.2.1 a b ha hb)
      · subst b; rw [Nat.add_comm]; exact addz a ha
      · subst a; exact addz b hb
      · subst a; subst b; exact Or.inl (hf.2 _ (by omega))
    have hUf : ¬ U f := by intro hf'; rcases hf' with hsf | he; exact hf.1 hsf; omega
    exact hzg (h.2.2 U hU (fun _ hs => Or.inl hs) hUf z (Or.inr rfl))

theorem reflect_maxAvoid {S : Pred} (hS : NS S) {f : Nat} (hf : Frob S f) (hr : Reflect S f) : MaxAvoid S f := by
  refine ⟨hS, hf.1, fun U hU hSU hUf n hn => ?_⟩
  apply Classical.byContradiction; intro hg
  have hn0 : 0 < n := by
    apply Classical.byContradiction
    intro h'
    have he : n=0 := by omega
    subst n
    exact hg hS.1
  have hnf : n < f := by
    apply Classical.byContradiction; intro h'; by_cases he : n = f
    · subst n; exact hUf hn
    · exact hg (hf.2 n (by omega))
  by_cases hl : 2*n < f
  · have hc := hSU (f-n) ((hr n hn0 hl).2 hg)
    have ha := hU.2.1 n (f-n) hn hc
    have he : n+(f-n)=f := by omega
    exact hUf (he ▸ ha)
  · by_cases hm : 2*n = f
    · have ha := hU.2.1 n n hn hn
      have he : n+n=f := by omega
      exact hUf (he ▸ ha)
    · have hc : S (f-n) := by
        apply Classical.byContradiction; intro hcomp
        have ht := (hr (f-n) (by omega) (by omega)).2 hcomp
        have he : f-(f-n)=n := by omega
        exact hg (he ▸ ht)
      have ha := hU.2.1 n (f-n) hn (hSU _ hc)
      have he : n+(f-n)=f := by omega
      exact hUf (he ▸ ha)


def Good (S T : Pred) : Prop := Irred T ∧ Sub S T

def Near (A B : Pred) : Prop := ∃ x, ∀ n, A n → ¬ B n → n = x

def Extra (S T : Pred) (f : Nat) : Pred := fun n => 0 < n ∧ 2*n < f ∧ T n ∧ ¬ S n

def Atom (T : Pred) (x : Nat) : Prop := ∀ a b, T a → T b → 0 < a → 0 < b → a+b ≠ x

def Swap (T : Pred) (f x : Nat) : Pred := fun n => (T n ∧ n ≠ x) ∨ n = f-x

theorem least_extra_atom {S T : Pred} (hS : NS S) {f x : Nat} (hx : Extra S T f x)
    (hmin : ∀ k, Extra S T f k → x ≤ k) : Atom T x := by
  intro a b ha hb ha0 hb0 he
  have haS : S a := by
    apply Classical.byContradiction; intro hg
    have := hmin a ⟨ha0, by have := hx.2.1; omega, ha, hg⟩
    omega
  have hbS : S b := by
    apply Classical.byContradiction; intro hg
    have := hmin b ⟨hb0, by have := hx.2.1; omega, hb, hg⟩
    omega
  exact hx.2.2.2 (he ▸ hS.2.1 a b haS hbS)

theorem swap_NS {T : Pred} {f x : Nat} (hT : NS T) (hf : Frob T f) (hr : Reflect T f)
    (hx : 0 < x) (hxl : 2*x < f) (hat : Atom T x) : NS (Swap T f x) := by
  refine ⟨Or.inl ⟨hT.1, by omega⟩, ?_, ⟨f+1, fun n hn => Or.inl ⟨hf.2 n (by omega), by omega⟩⟩⟩
  have hadd : ∀ y, T y → y ≠ x → Swap T f x ((f-x)+y) := by
    intro y hy hyx
    by_cases hy0 : y = 0
    · exact Or.inr (by omega)
    by_cases htail : f < (f-x)+y
    · exact Or.inl ⟨hf.2 _ htail, by omega⟩
    have hylt : y < x := by omega
    have hg : ¬ T (x-y) := by
      intro ht
      exact hat y (x-y) hy ht (by omega) (by omega) (by omega)
    have ht := (hr (x-y) (by omega) (by omega)).2 hg
    have he : f-(x-y) = (f-x)+y := by omega
    exact Or.inl ⟨he ▸ ht, by omega⟩
  intro a b ha hb
  rcases ha with ⟨ha, han⟩ | he <;> rcases hb with ⟨hb, hbn⟩ | he'
  · refine Or.inl ⟨hT.2.1 a b ha hb, ?_⟩
    intro hab
    by_cases hza : a=0
    · exact hbn (by omega)
    by_cases hzb : b=0
    · exact han (by omega)
    exact hat a b ha hb (by omega) (by omega) hab
  · subst b; rw [Nat.add_comm]; exact hadd a ha han
  · subst a; exact hadd b hb hbn
  · subst a; subst b
    exact Or.inl ⟨hf.2 _ (by omega), by omega⟩

theorem swap_frob {T : Pred} {f x : Nat} (hf : Frob T f) (hx : 0 < x) (hxl : 2*x < f) :
    Frob (Swap T f x) f := by
  refine ⟨?_, fun n hn => Or.inl ⟨hf.2 n hn, by omega⟩⟩
  intro h; rcases h with ⟨ht,_⟩ | he
  · exact hf.1 ht
  · omega

theorem swap_reflect {T : Pred} {f x : Nat} (hr : Reflect T f) (hx : 0 < x) (hxl : 2*x < f) :
    Reflect (Swap T f x) f := by
  intro y hy hyl
  have hz : y ≠ f-x := by omega
  have hh : f-y ≠ x := by omega
  by_cases he : y = x
  · subst y
    simp [Swap, hz, hh]
  · have hhh : f-y ≠ f-x := by omega
    simpa [Swap, he, hz, hh, hhh] using hr y hy hyl

theorem swap_good {S T : Pred} {f x : Nat} (hT : Good S T) (hf : Frob T f) (hx : Extra S T f x)
    (ha : Atom T x) : Good S (Swap T f x) ∧ Frob (Swap T f x) f ∧ Near T (Swap T f x) ∧ Near (Swap T f x) T := by
  obtain ⟨hx0, hxl, hxt, hxs⟩ := hx
  have hr := maxAvoid_reflect (irred_maxAvoid hT.1 hf)
  have hNS := swap_NS hT.1.1 hf hr hx0 hxl ha
  have hF := swap_frob hf hx0 hxl
  have hR := swap_reflect hr hx0 hxl
  refine ⟨⟨maxAvoid_irred (reflect_maxAvoid hNS hF hR), ?_⟩, hF, ⟨x, ?_⟩, ⟨f-x, ?_⟩⟩
  · intro n hn
    exact Or.inl ⟨hT.2 n hn, fun he => hxs (he ▸ hn)⟩
  · intro n ht hnew
    apply Classical.byContradiction; intro he
    exact hnew (Or.inl ⟨ht, he⟩)
  · intro n hnew ht
    rcases hnew with ⟨hn,_⟩ | he
    · exact False.elim (ht hn)
    · exact he

theorem swap_measure {S T : Pred} {f x : Nat} (hx : Extra S T f x) :
    measure (Extra S (Swap T f x) f) f < measure (Extra S T f) f := by
  obtain ⟨hx0, hxl, hxt, hxs⟩ := hx
  apply measure_lt (x := x)
  · intro n h
    obtain ⟨hn0, hnl, ht, hns⟩ := h
    refine ⟨hn0, hnl, ?_, hns⟩
    rcases ht with ⟨ht,_⟩ | he
    · exact ht
    · omega
  · omega
  · intro h
    rcases h.2.2.1 with ⟨_, he⟩ | he
    · exact he rfl
    · omega
  · exact ⟨hx0, hxl, hxt, hxs⟩

-- Undirected finite chains of one-gap changes. The constructors are exactly
-- reflexive/transitive closure of symmetric single-gap steps.
inductive Chain (S : Pred) : Pred → Pred → Prop
  | refl (A : Pred) : Chain S A A
  | edge {A B : Pred} : Good S A → Good S B → Near A B → Near B A → Chain S A B
  | trans {A B C : Pred} : Chain S A B → Chain S B C → Chain S A C

theorem Chain.symm {S A B : Pred} (h : Chain S A B) : Chain S B A := by
  induction h with
  | refl A => exact Chain.refl A
  | edge ha hb hab hba => exact Chain.edge hb ha hba hab
  | trans _ _ ih1 ih2 => exact Chain.trans ih2 ih1

theorem exists_root {S : Pred} (hS : NS S) {f : Nat} (T : Pred) (hT : Good S T) (hf : Frob T f) :
    ∃ R, Good S R ∧ Frob R f ∧ (∀ n, ¬ Extra S R f n) ∧ Chain S T R := by
  generalize he : measure (Extra S T f) f = k
  induction k using Nat.strongRecOn generalizing T with
  | ind k ih =>
    by_cases h : ∃ n, Extra S T f n
    · obtain ⟨x,hx,hmin⟩ := least_nat (Extra S T f) h
      have ha := least_extra_atom hS hx hmin
      obtain ⟨hU,hUf,hTU,hUT⟩ := swap_good hT hf hx ha
      have hlt : measure (Extra S (Swap T f x) f) f < k := by rw [← he]; exact swap_measure hx
      obtain ⟨R,hR,hRf,hr, hc⟩ := ih _ hlt (Swap T f x) hU hUf rfl
      exact ⟨R,hR,hRf,hr,Chain.trans (Chain.edge hT hU hTU hUT) hc⟩
    · exact ⟨T,hT,hf,fun n hn => h ⟨n,hn⟩,Chain.refl T⟩

theorem root_unique {S A B : Pred} {f : Nat} (hA : Good S A) (hB : Good S B) (hfA : Frob A f) (hfB : Frob B f)
    (ha : ∀ n, ¬ Extra S A f n) (hb : ∀ n, ¬ Extra S B f n) : A = B := by
  have hlow : ∀ n, 0 < n → 2*n < f → (A n ↔ B n) := by
    intro n hn hl
    have hAs : A n → S n := by
      intro h; apply Classical.byContradiction; intro hg; exact ha n ⟨hn,hl,h,hg⟩
    have hBs : B n → S n := by
      intro h; apply Classical.byContradiction; intro hg; exact hb n ⟨hn,hl,h,hg⟩
    exact ⟨fun h => hB.2 n (hAs h), fun h => hA.2 n (hBs h)⟩
  have hrA := maxAvoid_reflect (irred_maxAvoid hA.1 hfA)
  have hrB := maxAvoid_reflect (irred_maxAvoid hB.1 hfB)
  apply eq_of_iff; intro n
  by_cases h0 : n = 0
  · subst n; exact iff_of_true hA.1.1.1 hB.1.1.1
  by_cases htail : f < n
  · exact iff_of_true (hfA.2 n htail) (hfB.2 n htail)
  by_cases hfn : n = f
  · subst n; exact iff_of_false hfA.1 hfB.1
  by_cases hnl : 2*n < f
  · exact hlow n (by omega) hnl
  by_cases hm : 2*n = f
  · have hA' : ¬ A n := by
      intro h; have ha' := hA.1.1.2.1 n n h h
      exact hfA.1 ((show n+n=f by omega) ▸ ha')
    have hB' : ¬ B n := by
      intro h; have hb' := hB.1.1.2.1 n n h h
      exact hfB.1 ((show n+n=f by omega) ▸ hb')
    exact iff_of_false hA' hB'
  have h1 := hrA (f-n) (by omega) (by omega)
  have h2 := hrB (f-n) (by omega) (by omega)
  have he : f-(f-n)=n := by omega
  rw [he] at h1 h2
  exact h1.trans ((not_congr (hlow (f-n) (by omega) (by omega))).trans h2.symm)

theorem fixed_frob_connected {S A B : Pred} (hS : NS S) {f : Nat} (hA : Good S A) (hB : Good S B)
    (hfA : Frob A f) (hfB : Frob B f) : Chain S A B := by
  obtain ⟨R,hR,hRf,hr,hAR⟩ := exists_root hS A hA hfA
  obtain ⟨R',hR',hR'f,hr',hBR'⟩ := exists_root hS B hB hfB
  have he := root_unique hR hR' hRf hR'f hr hr'
  subst R'
  exact Chain.trans hAR hBR'.symm

-- A decomposition is a finite list of globally irreducible oversemigroups,
-- whose intersection is S and no proper subfamily has that intersection.
def Valid (S : Pred) (F : List Pred) : Prop := ∀ T, T ∈ F → Good S T

def Covers (S : Pred) (F : List Pred) : Prop := ∀ n, ¬ S n → ∃ T, T ∈ F ∧ ¬ T n

def Decomp (S : Pred) (F : List Pred) : Prop := Valid S F ∧ Covers S F ∧
  ∀ C : List Pred, C.Sublist F → C.length < F.length → ¬ Covers S C

def Length (S : Pred) (n : Nat) : Prop := ∃ F, Decomp S F ∧ F.length = n

theorem covers_iff_meet {S : Pred} {F : List Pred} (hF : Valid S F) :
    Covers S F ↔ ∀ n, S n ↔ ∀ T, T ∈ F → T n := by
  constructor
  · intro h n; constructor
    · intro hs T ht; exact (hF T ht).2 n hs
    · intro ht; apply Classical.byContradiction; intro hs
      obtain ⟨T,hm,hg⟩ := h n hs
      exact hg (ht T hm)
  · intro h n hg
    apply Classical.byContradiction; intro hno
    apply hg ((h n).2 ?_)
    intro T ht
    apply Classical.byContradiction; intro htg
    exact hno ⟨T,ht,htg⟩

theorem covers_mono {S : Pred} {F G : List Pred} (h : Covers S F) (hsub : ∀ T, T ∈ F → T ∈ G) : Covers S G := by
  intro n hn
  obtain ⟨T,ht,hg⟩ := h n hn
  exact ⟨T,hsub T ht,hg⟩

theorem valid_sublist {S : Pred} {F G : List Pred} (hF : Valid S F) (hG : G.Sublist F) : Valid S G :=
  fun T hT => hF T (hG.subset hT)

-- Insert an available set into a selected sublist with at most one extra entry.
theorem insert_sublist {α : Type} {F L : List α} (h : L.Sublist F) {A : α} (hA : A ∈ F) :
    ∃ C : List α, C.Sublist F ∧ (∀ a, a ∈ L → a ∈ C) ∧ A ∈ C ∧ C.length ≤ L.length+1 := by
  induction F generalizing L with
  | nil => simp at hA
  | cons a F ih =>
    rcases List.sublist_cons_iff.mp h with hskip | ⟨R,he,hr⟩
    · rcases List.mem_cons.mp hA with he | hmem
      · subst A
        exact ⟨a::L,hskip.cons_cons a,fun _ ha => List.mem_cons.mpr (Or.inr ha),List.mem_cons.mpr (Or.inl rfl),by simp⟩
      · obtain ⟨C,hC,hLC,hAC,hlen⟩ := ih hskip hmem
        exact ⟨C,hC.cons a,hLC,hAC,hlen⟩
    · subst L
      rcases List.mem_cons.mp hA with he | hmem
      · subst A
        exact ⟨a::R,hr.cons_cons a,fun _ ha => ha,List.mem_cons.mpr (Or.inl rfl),by omega⟩
      · obtain ⟨C,hC,hRC,hAC,hlen⟩ := ih hr hmem
        refine ⟨a::C,hC.cons_cons a,?_,List.mem_cons.mpr (Or.inr hAC),by simp; omega⟩
        intro b hb
        rcases List.mem_cons.mp hb with he | hb
        · exact List.mem_cons.mpr (Or.inl he)
        · exact List.mem_cons.mpr (Or.inr (hRC b hb))

theorem select_sublist {α : Type} {F L : List α} (h : ∀ a, a ∈ L → a ∈ F) :
    ∃ C : List α, C.Sublist F ∧ (∀ a, a ∈ L → a ∈ C) ∧ C.length ≤ L.length := by
  induction L with
  | nil => exact ⟨[],List.nil_sublist F,by simp,by simp⟩
  | cons a L ih =>
    obtain ⟨R,hR,hLR,hlen⟩ := ih (fun b hb => h b (List.mem_cons.mpr (Or.inr hb)))
    obtain ⟨C,hC,hRC,hAC,hlen'⟩ := insert_sublist hR (h a (List.mem_cons.mpr (Or.inl rfl)))
    refine ⟨C,hC,?_,by simp; omega⟩
    intro b hb
    rcases List.mem_cons.mp hb with he | hb
    · subst b; exact hAC
    · exact hRC b (hLR b hb)

def MinAt (S : Pred) (F : List Pred) (k : Nat) : Prop :=
  ∃ L : List Pred, L.Sublist F ∧ Covers S L ∧ L.length = k ∧
    ∀ C : List Pred, C.Sublist F → Covers S C → k ≤ C.length

theorem min_exists {S : Pred} {F : List Pred} (h : Covers S F) : ∃ k, MinAt S F k := by
  let P := fun k => ∃ C : List Pred, C.Sublist F ∧ Covers S C ∧ C.length = k
  obtain ⟨k,⟨L,hL,hcov,hlen⟩,hmin⟩ := least_nat P ⟨F.length,F,List.Sublist.refl F,h,rfl⟩
  exact ⟨k,L,hL,hcov,hlen,fun C hC hc => hmin C.length ⟨C,hC,hc,rfl⟩⟩

theorem min_cover {S : Pred} {F : List Pred} {k : Nat} (h : MinAt S F k) : Covers S F := by
  obtain ⟨L,hL,hcov,_,_⟩ := h
  exact covers_mono hcov (fun _ hm => hL.subset hm)

theorem min_decomp {S : Pred} {F : List Pred} {k : Nat} (hF : Valid S F) (h : MinAt S F k) : Length S k := by
  obtain ⟨L,hL,hcov,hlen,hmin⟩ := h
  refine ⟨L,⟨valid_sublist hF hL,hcov,?_⟩,hlen⟩
  intro C hC hlt hc
  have := hmin C (hC.trans hL) hc
  omega

theorem decomp_min {S : Pred} {F : List Pred} (h : Decomp S F) : MinAt S F F.length := by
  refine ⟨F,List.Sublist.refl F,h.2.1,rfl,?_⟩
  intro C hC hc
  apply Classical.byContradiction; intro hlt
  exact h.2.2 C hC (by omega) hc

-- Adding one set whose gap difference from an earlier set is a singleton at
-- most changes the minimum cover size by zero or one.
theorem min_step {S A B : Pred} {F : List Pred} {k m : Nat} (hA : A ∈ F) (hAB : Near A B)
    (hk : MinAt S F k) (hm : MinAt S (B::F) m) : m ≤ k ∧ k ≤ m+1 := by
  obtain ⟨L,hL,hLc,hLlen,hmin⟩ := hk
  obtain ⟨M,hM,hMc,hMlen,hmin'⟩ := hm
  have hmk : m ≤ k := by
    have := hmin' L (hL.cons B) hLc
    omega
  refine ⟨hmk,?_⟩
  rcases List.sublist_cons_iff.mp hM with hskip | ⟨R,he,hR⟩
  · have := hmin M hskip hMc
    omega
  · subst M
    obtain ⟨x,hx⟩ := hAB
    obtain ⟨C,hC,hRC,hAC,hClen⟩ := insert_sublist hR hA
    have hpartial : ∀ n, ¬ S n → n ≠ x → ∃ T, T ∈ C ∧ ¬ T n := by
      intro n hng hnx
      obtain ⟨T,ht,hg⟩ := hMc n hng
      rcases List.mem_cons.mp ht with he | ht
      · subst T
        refine ⟨A,hAC,?_⟩
        intro hAn
        exact hnx (hx n hAn hg)
      · exact ⟨T,hRC T ht,hg⟩
    by_cases hxs : S x
    · have hcov : Covers S C := by
        intro n hn
        exact hpartial n hn (fun he => hn (he.symm ▸ hxs))
      have := hmin C hC hcov
      simp at hMlen
      omega
    · obtain ⟨W,hW,hWgap⟩ := hLc x hxs
      obtain ⟨D,hD,hCD,hWD,hDlen⟩ := insert_sublist hC (hL.subset hW)
      have hcov : Covers S D := by
        intro n hn
        by_cases he : n = x
        · subst n; exact ⟨W,hWD,hWgap⟩
        · obtain ⟨T,ht,hg⟩ := hpartial n hn he
          exact ⟨T,hCD T ht,hg⟩
      have := hmin D hD hcov
      simp at hMlen
      omega

-- Catalogue growth by valid factors with at most one novel omission.
inductive Grow (S : Pred) (F : List Pred) : List Pred → Prop
  | refl : Grow S F F
  | add {G : List Pred} {A B : Pred} : Grow S F G → A ∈ G → Good S B → Near A B → Grow S F (B::G)

theorem Grow.mem {S : Pred} {F G : List Pred} (h : Grow S F G) : ∀ T, T ∈ F → T ∈ G := by
  induction h with
  | refl => exact fun _ ht => ht
  | add _ _ _ _ ih => exact fun _ ht => List.mem_cons.mpr (Or.inr (ih _ ht))

theorem Grow.valid {S : Pred} {F G : List Pred} (h : Grow S F G) (hF : Valid S F) : Valid S G := by
  induction h with
  | refl => exact hF
  | add _ _ hb _ ih =>
    intro T ht
    rcases List.mem_cons.mp ht with he | ht
    · subst T; exact hb
    · exact ih T ht

theorem Grow.trans {S : Pred} {F G H : List Pred} (h : Grow S F G) (h' : Grow S G H) : Grow S F H := by
  induction h' with
  | refl => exact h
  | add _ ha hb hab ih => exact Grow.add ih ha hb hab

theorem chain_grow {S A B : Pred} (h : Chain S A B) (F : List Pred) (ha : A ∈ F) :
    ∃ G, Grow S F G ∧ B ∈ G := by
  induction h generalizing F with
  | refl => exact ⟨F,Grow.refl,ha⟩
  | edge hA hB hAB hBA =>
    exact ⟨_::F,Grow.add Grow.refl ha hB hAB,List.mem_cons.mpr (Or.inl rfl)⟩
  | trans _ _ ih1 ih2 =>
    obtain ⟨G,hG,hB⟩ := ih1 F ha
    obtain ⟨H,hH,hC⟩ := ih2 G hB
    exact ⟨H,hG.trans hH,hC⟩

theorem add_target {S : Pred} (hS : NS S) (hproper : ∃ n, ¬ S n) {F : List Pred} (hF : Valid S F)
    (hc : Covers S F) {T : Pred} (hT : Good S T) : ∃ G, Grow S F G ∧ T ∈ G := by
  by_cases hTp : ∃ n, ¬ T n
  · obtain ⟨f,hf⟩ := proper_frob hT.1.1 hTp
    have hs : ¬ S f := fun hs => hf.1 (hT.2 f hs)
    obtain ⟨I,hI,hIf⟩ := hc f hs
    obtain ⟨U,hIU,hU⟩ := exists_maxAvoid (hF I hI).1.1 hIf
    have hUG : Good S U := ⟨maxAvoid_irred hU,sub_trans (hF I hI).2 hIU⟩
    have hnear : Near I U := ⟨0,fun n hin hng => False.elim (hng (hIU n hin))⟩
    have hG : Grow S F (U::F) := Grow.add Grow.refl hI hUG hnear
    have hpath := fixed_frob_connected hS hUG hT (maxAvoid_frob hU) hf
    obtain ⟨G,hG',hT'⟩ := chain_grow hpath (U::F) (List.mem_cons.mpr (Or.inl rfl))
    exact ⟨G,hG.trans hG',hT'⟩
  · obtain ⟨n,hn⟩ := hproper
    obtain ⟨I,hI,_⟩ := hc n hn
    have hnear : Near I T := ⟨0,fun k _ hng => False.elim (hTp ⟨k,hng⟩)⟩
    exact ⟨T::F,Grow.add Grow.refl hI hT hnear,List.mem_cons.mpr (Or.inl rfl)⟩

theorem add_all_targets {S : Pred} (hS : NS S) (hproper : ∃ n, ¬ S n) {F L : List Pred}
    (hF : Valid S F) (hc : Covers S F) (hL : Valid S L) :
    ∃ G, Grow S F G ∧ (∀ T, T ∈ L → T ∈ G) := by
  induction L generalizing F with
  | nil => exact ⟨F,Grow.refl,by simp⟩
  | cons T L ih =>
    obtain ⟨G,hG,hTm⟩ := add_target hS hproper hF hc (hL T (List.mem_cons.mpr (Or.inl rfl)))
    obtain ⟨H,hH,hLm⟩ := ih (hG.valid hF) (covers_mono hc hG.mem) (fun U hu => hL U (List.mem_cons.mpr (Or.inr hu)))
    refine ⟨H,hG.trans hH,?_⟩
    intro U hu
    rcases List.mem_cons.mp hu with he | hu
    · subst U; exact hH.mem T hTm
    · exact hLm U hu

theorem grow_interpolate {S : Pred} {F G : List Pred} (h : Grow S F G) (hv : Valid S F)
    {q r m : Nat} (hq : MinAt S F q) (hm : MinAt S G m) (hrq : r ≤ q) (hmr : m ≤ r) : Length S r := by
  induction h generalizing m with
  | refl =>
    obtain ⟨L,hL,hcov,hlen,hmin0⟩ := hq
    obtain ⟨M,hM,hMc,hMlen,hmin⟩ := hm
    have h1 := hmin L hL hcov
    have h2 := hmin0 M hM hMc
    have he : r = m := by omega
    subst r
    exact min_decomp hv ⟨M,hM,hMc,hMlen,hmin⟩
  | @add G A B hG hA hB hAB ih =>
    obtain ⟨k,hk⟩ := min_exists (covers_mono (min_cover hq) hG.mem)
    by_cases hkr : k ≤ r
    · exact ih hk hkr
    · have hstep := min_step hA hAB hk hm
      have he : r = m := by omega
      subst r
      exact min_decomp ((Grow.add hG hA hB hAB).valid hv) hm

-- The exact universal interval assertion, with no restriction on multiplicity.
-- The empty-intersection convention is included, so S = Nat has length 0.
theorem decomposition_length_interval (S : Pred) (hS : NS S) (p q r : Nat)
    (hp : Length S p) (hq : Length S q) (hpr : p ≤ r) (hrq : r ≤ q) : Length S r := by
  obtain ⟨P,hP,hPlen⟩ := hp
  obtain ⟨Q,hQ,hQlen⟩ := hq
  by_cases hs : ∃ n, ¬ S n
  · obtain ⟨G,hG,hPG⟩ := add_all_targets hS hs hQ.1 hQ.2.1 hP.1
    obtain ⟨m,hm⟩ := min_exists (covers_mono hQ.2.1 hG.mem)
    obtain ⟨C,hC,hPC,hClen⟩ := select_sublist hPG
    have hCcov := covers_mono hP.2.1 hPC
    have hmp := hm.choose_spec.2.2.2 C hC hCcov
    have hqm : MinAt S Q q := hQlen ▸ decomp_min hQ
    exact grow_interpolate hG hQ.1 hqm hm hrq (by omega)
  · have hnil : Covers S [] := fun n hn => False.elim (hs ⟨n,hn⟩)
    have hQ0 : Q.length = 0 := by
      apply Classical.byContradiction; intro h
      exact hQ.2.2 [] (List.nil_sublist Q) (by simp; omega) hnil
    have hr0 : r = 0 := by omega
    subst r
    exact ⟨[],⟨by intro T ht; simp at ht,hnil,by intro C hC hlt; simp at hlt⟩,rfl⟩

-- Explicit source-facing formulation: finite complement rather than a tail,
-- and actual intersections rather than an abstract cover condition.
def FiniteComplement (S : Pred) : Prop := ∃ G : List Nat, ∀ n, ¬ S n ↔ n ∈ G

theorem tail_iff_finite_complement (S : Pred) : (∃ N, ∀ n, N ≤ n → S n) ↔ FiniteComplement S := by
  classical
  constructor
  · rintro ⟨N,hN⟩
    refine ⟨(List.range N).filter (fun n => decide (¬ S n)), fun n => ?_⟩
    rw [List.mem_filter]
    simp only [List.mem_range, decide_eq_true_eq]
    constructor
    · intro hg
      refine ⟨?_,hg⟩
      apply Classical.byContradiction; intro hn
      exact hg (hN n (by omega))
    · intro h; exact h.2
  · rintro ⟨G,hG⟩
    have hb : ∃ N : Nat, ∀ n ∈ G, n < N := by
      clear hG
      induction G with
      | nil => exact ⟨0,by simp⟩
      | cons a G ih =>
        obtain ⟨N,hN⟩ := ih
        refine ⟨N+a+1, fun n hn => ?_⟩
        rcases List.mem_cons.mp hn with he | hn
        · omega
        · have := hN n hn; omega
    obtain ⟨N,hN⟩ := hb
    refine ⟨N,fun n hn => ?_⟩
    apply Classical.byContradiction; intro hg
    have := hN n ((hG n).1 hg)
    omega

def LiteralDecomp (S : Pred) (L : List Pred) : Prop :=
  (∀ T, T ∈ L → Irred T) ∧
  (∀ n, S n ↔ ∀ T, T ∈ L → T n) ∧
  ∀ C : List Pred, C.Sublist L → C.length < L.length →
    ¬ (∀ n, S n ↔ ∀ T, T ∈ C → T n)

theorem decomp_iff_literal (S : Pred) (L : List Pred) : Decomp S L ↔ LiteralDecomp S L := by
  constructor
  · intro h
    refine ⟨fun T ht => (h.1 T ht).1, (covers_iff_meet h.1).1 h.2.1, ?_⟩
    intro C hC hlt hmeet
    exact h.2.2 C hC hlt ((covers_iff_meet (valid_sublist h.1 hC)).2 hmeet)
  · intro h
    have hv : Valid S L := fun T ht => ⟨h.1 T ht,fun n hn => (h.2.1 n).1 hn T ht⟩
    refine ⟨hv,(covers_iff_meet hv).2 h.2.1,?_⟩
    intro C hC hlt hcov
    exact h.2.2 C hC hlt ((covers_iff_meet (valid_sublist hv hC)).1 hcov)

def LiteralLength (S : Pred) (n : Nat) : Prop := ∃ L, LiteralDecomp S L ∧ L.length = n

theorem length_iff_literal (S : Pred) (n : Nat) : Length S n ↔ LiteralLength S n := by
  constructor
  · rintro ⟨L,hL,hlen⟩; exact ⟨L,(decomp_iff_literal S L).1 hL,hlen⟩
  · rintro ⟨L,hL,hlen⟩; exact ⟨L,(decomp_iff_literal S L).2 hL,hlen⟩

-- The actual printed universal conjecture, stated with finite complement
-- and intersection/irredundancy, rather than a surrogate theorem.
theorem literal_conjecture (S : Pred) (h0 : S 0)
    (hadd : ∀ a b, S a → S b → S (a+b)) (hfinite : FiniteComplement S)
    (p q r : Nat) (hp : LiteralLength S p) (hq : LiteralLength S q)
    (hpr : p ≤ r) (hrq : r ≤ q) : LiteralLength S r := by
  apply (length_iff_literal S r).1
  exact decomposition_length_interval S ⟨h0,hadd,(tail_iff_finite_complement S).2 hfinite⟩ p q r
    ((length_iff_literal S p).2 hp) ((length_iff_literal S q).2 hq) hpr hrq

theorem finite_cover_exists (S : Pred) (hS : NS S) (N : Nat) :
    ∃ L, Valid S L ∧ (∀ n, n < N → ¬ S n → ∃ T, T ∈ L ∧ ¬ T n) := by
  induction N with
  | zero => exact ⟨[],by intro T ht; simp at ht,by intro n hn; omega⟩
  | succ N ih =>
    obtain ⟨L,hL,hcov⟩ := ih
    by_cases hN : S N
    · refine ⟨L,hL,?_⟩
      intro n hn hng
      have hn' : n < N := by
        apply Classical.byContradiction; intro hlt
        have he : n=N := by omega
        subst n; exact hng hN
      exact hcov n hn' hng
    · obtain ⟨T,hST,hT⟩ := exists_maxAvoid hS hN
      refine ⟨T::L,?_,?_⟩
      · intro U hu
        rcases List.mem_cons.mp hu with he | hu
        · subst U; exact ⟨maxAvoid_irred hT,hST⟩
        · exact hL U hu
      · intro n hn hg
        by_cases he : n=N
        · subst n; exact ⟨T,List.mem_cons.mpr (Or.inl rfl),hT.2.1⟩
        · obtain ⟨U,hu,hUg⟩ := hcov n (by omega) hg
          exact ⟨U,List.mem_cons.mpr (Or.inr hu),hUg⟩

theorem decomposition_exists (S : Pred) (hS : NS S) : ∃ n, Length S n := by
  obtain ⟨N,hN⟩ := hS.2.2
  obtain ⟨L,hL,hcov⟩ := finite_cover_exists S hS N
  have hC : Covers S L := by
    intro n hg
    have hlt : n < N := by
      apply Classical.byContradiction; intro hn
      exact hg (hN n (by omega))
    exact hcov n hlt hg
  obtain ⟨k,hk⟩ := min_exists hC
  exact ⟨k,min_decomp hL hk⟩

#print axioms maxAvoid_irred
#print axioms irred_maxAvoid
#print axioms exists_maxAvoid
#print axioms maxAvoid_reflect
#print axioms reflect_maxAvoid
#print axioms swap_good
#print axioms fixed_frob_connected
#print axioms covers_iff_meet
#print axioms min_step
#print axioms grow_interpolate
#print axioms decomposition_length_interval
#print axioms tail_iff_finite_complement
#print axioms decomp_iff_literal
#print axioms literal_conjecture
#print axioms decomposition_exists

end Interval116
