import Std

/-! Independent order-cut formalization of pair-induced t-norm associativity.
The real-interval bridge uses only bounded dense order, countable one-sided
approximation, sequential compactness of four coordinates, and tail suprema.
No mathlib dependency. The ambient real-interval bridge is proved analytically
in the accompanying review; the algebra below is kernel checked. -/
namespace HuttonCut54
open Std
set_option linter.unusedSectionVars false

variable {A : Type} [LE A] [LT A] [IsLinearOrder A] [LawfulOrderLT A]

def Conv (f : Nat → A) (a : A) : Prop :=
  (∀ l, l < a → ∃ N, ∀ n, N ≤ n → l ≤ f n) ∧
  (∀ h, a < h → ∃ N, ∀ n, N ≤ n → f n ≤ h)

structure Domain (A : Type) [LE A] [LT A] where
  zero : A
  one : A
  bot : ∀ a : A, zero ≤ a
  top : ∀ a : A, a ≤ one
  density : ∀ a b : A, a < b → ∃ c, a < c ∧ c < b
  below : ∀ a : A, zero < a → ∃ f : Nat → A,
    (∀ n, f n < a) ∧ (∀ n m : Nat, n ≤ m → f n ≤ f m) ∧
    (∀ l, l < a → ∃ N, ∀ n, N ≤ n → l < f n)
  above : ∀ a : A, a < one → ∃ f : Nat → A,
    (∀ n, a < f n) ∧ (∀ h, a < h → ∃ N, ∀ n, N ≤ n → f n < h)
  compact4 : ∀ (f g h k : Nat → A), ∃ (a b c d : A), ∃ i : Nat → Nat,
    (∀ n, n ≤ i n) ∧ Conv (fun n => f (i n)) a ∧ Conv (fun n => g (i n)) b ∧
    Conv (fun n => h (i n)) c ∧ Conv (fun n => k (i n)) d
  tailsup : ∀ (f : Nat → A) (N : Nat), ∃ a,
    (∀ n, N ≤ n → f n ≤ a) ∧ (∀ l, l < a → ∃ n, N ≤ n ∧ l ≤ f n)

variable (D : Domain A)

structure TN where
  mul : A → A → A
  monotone : ∀ {a b c d : A}, a ≤ b → c ≤ d → mul a c ≤ mul b d
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  comm : ∀ a b, mul a b = mul b a
  unit : ∀ a, mul a D.one = a
  absorb : ∀ a, mul a D.zero = D.zero

def Left (T : TN D) : Prop :=
  ∀ a w l, (∀ u, u < a → T.mul u w ≤ l) → T.mul a w ≤ l

def Right (T : TN D) : Prop :=
  ∀ b c d, b < D.one → (∀ t, b < t → d ≤ T.mul t c) → d ≤ T.mul b c

abbrev Region (A : Type) := A → A → Prop

def Sub (K L : Region A) : Prop := ∀ x y, K x y → L x y

def Lower (K : Region A) : Prop :=
  ∀ {x y u v}, x ≤ u → y ≤ v → K u v → K x y

def cut (K : Region A) : Region A := fun x y =>
  ∀ u v, u < x → v < y → K u v

def CL (K : Region A) : Prop := Lower K ∧ Sub (cut K) K

theorem sub_antisymm {K L : Region A} (h : Sub K L) (g : Sub L K) : K = L := by
  funext x y
  exact propext ⟨h x y, g x y⟩

theorem cut_mono {K L : Region A} (h : Sub K L) : Sub (cut K) (cut L) := by
  intro x y hxy u v hu hv
  exact h u v (hxy u v hu hv)

theorem cut_lower (K : Region A) : Lower (cut K) := by
  intro x y u v hx hy hxy a b ha hb
  exact hxy a b (lt_of_lt_of_le ha hx) (lt_of_lt_of_le hb hy)

theorem cut_ext {K : Region A} (h : Lower K) : Sub K (cut K) := by
  intro x y hxy u v hu hv
  exact h (le_of_lt hu) (le_of_lt hv) hxy

theorem cut_idem_sub (D : Domain A) (K : Region A) : Sub (cut (cut K)) (cut K) := by
  intro x y h u v hu hv
  obtain ⟨u', h1, h2⟩ := D.density u x hu
  obtain ⟨v', h3, h4⟩ := D.density v y hv
  exact h u' v' h2 h4 u v h1 h3

theorem cut_cl (D : Domain A) (K : Region A) : CL (cut K) := ⟨cut_lower K, cut_idem_sub D K⟩

theorem cut_axis_left (K : Region A) (y : A) : cut K D.zero y := by
  intro u v hu _
  exact False.elim (not_lt_of_ge (D.bot u) hu)

theorem cut_axis_right (K : Region A) (x : A) : cut K x D.zero := by
  intro u v _ hv
  exact False.elim (not_lt_of_ge (D.bot v) hv)

def raw (S T : TN D) (K L : Region A) : Region A := fun x y =>
  ∃ a b c d, K a b ∧ L c d ∧ x ≤ S.mul a c ∧ y ≤ T.mul b d

def star (S T : TN D) (K L : Region A) : Region A := cut (raw D S T K L)

def Associative (S T : TN D) : Prop :=
  ∀ K L M, CL K → CL L → CL M →
    star D S T (star D S T K L) M = star D S T K (star D S T L M)

theorem raw_lower (S T : TN D) (K L : Region A) : Lower (raw D S T K L) := by
  intro x y u v hx hy h
  obtain ⟨a,b,c,d,hK,hL,h1,h2⟩ := h
  exact ⟨a,b,c,d,hK,hL,le_trans hx h1,le_trans hy h2⟩

theorem raw_mono (S T : TN D) {K K' L L' : Region A}
    (hK : Sub K K') (hL : Sub L L') : Sub (raw D S T K L) (raw D S T K' L') := by
  intro x y h
  obtain ⟨a,b,c,d,h1,h2,h3,h4⟩ := h
  exact ⟨a,b,c,d,hK a b h1,hL c d h2,h3,h4⟩

theorem raw_comm (S T : TN D) (K L : Region A) : raw D S T K L = raw D S T L K := by
  apply sub_antisymm <;> intro x y h <;>
    obtain ⟨a,b,c,d,h1,h2,h3,h4⟩ := h <;>
    exact ⟨c,d,a,b,h2,h1,by simpa only [S.comm c a] using h3,by simpa only [T.comm d b] using h4⟩

theorem raw_assoc (S T : TN D) (K L M : Region A) :
    raw D S T (raw D S T K L) M = raw D S T K (raw D S T L M) := by
  apply sub_antisymm
  · intro x y h
    obtain ⟨u,v,e,f,⟨a,b,c,d,hK,hL,hu,hv⟩,hM,hx,hy⟩ := h
    refine ⟨a,b,S.mul c e,T.mul d f,hK,⟨c,d,e,f,hL,hM,le_refl _,le_refl _⟩,?_,?_⟩
    · rw [← S.assoc]; exact le_trans hx (S.monotone hu (le_refl _))
    · rw [← T.assoc]; exact le_trans hy (T.monotone hv (le_refl _))
  · intro x y h
    obtain ⟨a,b,u,v,hK,⟨c,d,e,f,hL,hM,hu,hv⟩,hx,hy⟩ := h
    refine ⟨S.mul a c,T.mul b d,e,f,⟨a,b,c,d,hK,hL,le_refl _,le_refl _⟩,hM,?_,?_⟩
    · rw [S.assoc]; exact le_trans hx (S.monotone (le_refl _) hu)
    · rw [T.assoc]; exact le_trans hy (T.monotone (le_refl _) hv)

theorem star_comm (S T : TN D) (K L : Region A) : star D S T K L = star D S T L K := by
  unfold star; rw [raw_comm D S T K L]

theorem left_approx (T : TN D) (hL : Left D T) {a w z : A}
    (h : z < T.mul a w) : ∃ u, u < a ∧ z < T.mul u w := by
  classical
  apply Classical.byContradiction
  intro hn
  have hb : ∀ u, u < a → T.mul u w ≤ z := by
    intro u hu
    apply (not_lt).mp
    intro hzu
    exact hn ⟨u,hu,hzu⟩
  exact not_lt_of_ge (hL a w z hb) h

theorem right_approx (T : TN D) (hR : Right D T) {a w z : A}
    (h : T.mul a w < z) : ∃ u, (a < u ∨ u = D.one) ∧ a ≤ u ∧ T.mul u w < z := by
  classical
  by_cases ha : a = D.one
  · exact ⟨a,Or.inr ha,le_refl _,h⟩
  · have hat : a < D.one := lt_of_le_of_ne (D.top a) ha
    apply Classical.byContradiction
    intro hn
    have hb : ∀ u, a < u → z ≤ T.mul u w := by
      intro u hu
      apply (not_lt).mp
      intro huz
      exact hn ⟨u,Or.inl hu,le_of_lt hu,huz⟩
    exact not_lt_of_ge (hR a w z hat hb) h

theorem left_approx2 (T : TN D) (hL : Left D T) {a b z : A}
    (h : z < T.mul a b) : ∃ u v, u < a ∧ v < b ∧ z < T.mul u v := by
  obtain ⟨u,hu,hu'⟩ := left_approx D T hL h
  rw [T.comm u b] at hu'
  obtain ⟨v,hv,hv'⟩ := left_approx D T hL hu'
  exact ⟨u,v,hu,hv,by simpa only [T.comm v u] using hv'⟩

theorem right_approx2 (T : TN D) (hR : Right D T) {a b z : A}
    (h : T.mul a b < z) : ∃ u v,
    (a < u ∨ u = D.one) ∧ (b < v ∨ v = D.one) ∧ T.mul u v < z := by
  obtain ⟨u,hu,_,hu'⟩ := right_approx D T hR h
  rw [T.comm u b] at hu'
  obtain ⟨v,hv,_,hv'⟩ := right_approx D T hR hu'
  exact ⟨u,v,hu,hv,by simpa only [T.comm v u] using hv'⟩

theorem conv_upper {f : Nat → A} {a u : A} (hf : Conv f a)
    (hu : a < u ∨ u = D.one) : ∃ N, ∀ n, N ≤ n → f n ≤ u := by
  rcases hu with hu|hu
  · exact hf.2 u hu
  · subst u; exact ⟨0,fun n _ => D.top (f n)⟩



theorem cut_compat_left (S T : TN D) (hS : Left D S) (hT : Left D T)
    {K M : Region A} (hK : Lower K) :
    cut (raw D S T (cut K) M) = cut (raw D S T K M) := by
  have h : Sub (raw D S T (cut K) M) (cut (raw D S T K M)) := by
    intro r a hr x y hx hy
    obtain ⟨u,v,s,t,hKuv,hMst,h1,h2⟩ := hr
    obtain ⟨u',hu',hu⟩ := left_approx D S hS (lt_of_lt_of_le hx h1)
    obtain ⟨v',hv',hv⟩ := left_approx D T hT (lt_of_lt_of_le hy h2)
    exact ⟨u',v',s,t,hKuv u' v' hu' hv',hMst,le_of_lt hu,le_of_lt hv⟩
  apply sub_antisymm
  · intro x y hxy
    exact cut_idem_sub D _ x y (cut_mono h x y hxy)
  · exact cut_mono (raw_mono D S T (cut_ext hK) (fun _ _ h => h))

theorem assoc_of_compat (S T : TN D)
    (h : ∀ K L M : Region A, CL K → CL L → CL M →
      cut (raw D S T (cut (raw D S T K L)) M) = cut (raw D S T (raw D S T K L) M)) :
    Associative D S T := by
  intro K L M hK hL hM
  change cut (raw D S T (cut (raw D S T K L)) M) = cut (raw D S T K (cut (raw D S T L M)))
  rw [h K L M hK hL hM, raw_assoc D S T K L M]
  rw [raw_comm D S T K (raw D S T L M), raw_comm D S T K (cut (raw D S T L M)), h L M K hL hM hK]

theorem assoc_left (S T : TN D) (hS : Left D S) (hT : Left D T) : Associative D S T := by
  apply assoc_of_compat D S T
  intro K L M _ _ _
  exact cut_compat_left D S T hS hT (raw_lower D S T K L)

structure Witness (S T : TN D) (K L : Region A) (r a : A) where
  f : Nat → A
  g : Nat → A
  h : Nat → A
  k : Nat → A
  u : A
  v : A
  s : A
  t : A
  inK : ∀ n, K (f n) (g n)
  inL : ∀ n, L (h n) (k n)
  cf : Conv f u
  cg : Conv g v
  ch : Conv h s
  ck : Conv k t
  width : ∀ l, l < r → ∃ N, ∀ n, N ≤ n → l < S.mul (f n) (h n)
  height : ∀ l, l < a → ∃ N, ∀ n, N ≤ n → l < T.mul (g n) (k n)

theorem witnesses (S T : TN D) {K L : Region A} {r a : A}
    (hr : D.zero < r) (ha : D.zero < a) (hp : cut (raw D S T K L) r a) :
    Nonempty (Witness D S T K L r a) := by
  classical
  obtain ⟨x,hx,_,hxlim⟩ := D.below r hr
  obtain ⟨y,hy,_,hylim⟩ := D.below a ha
  have hw : ∀ n : Nat, ∃ p : A × A × A × A,
      K p.1 p.2.1 ∧ L p.2.2.1 p.2.2.2 ∧
      x n ≤ S.mul p.1 p.2.2.1 ∧ y n ≤ T.mul p.2.1 p.2.2.2 := by
    intro n
    obtain ⟨u,v,s,t,hK,hL,h1,h2⟩ := hp (x n) (y n) (hx n) (hy n)
    exact ⟨(u,v,s,t),hK,hL,h1,h2⟩
  let w := fun n => Classical.choose (hw n)
  have wspec : ∀ n, K (w n).1 (w n).2.1 ∧ L (w n).2.2.1 (w n).2.2.2 ∧
      x n ≤ S.mul (w n).1 (w n).2.2.1 ∧ y n ≤ T.mul (w n).2.1 (w n).2.2.2 :=
    fun n => Classical.choose_spec (hw n)
  obtain ⟨u,v,s,t,i,hi,hf,hg,hh,hk⟩ := D.compact4
    (fun n => (w n).1) (fun n => (w n).2.1) (fun n => (w n).2.2.1) (fun n => (w n).2.2.2)
  refine ⟨⟨fun n => (w (i n)).1, fun n => (w (i n)).2.1, fun n => (w (i n)).2.2.1,
    fun n => (w (i n)).2.2.2, u,v,s,t,fun n => (wspec (i n)).1,fun n => (wspec (i n)).2.1,hf,hg,hh,hk,?_,?_⟩⟩
  · intro l hl
    obtain ⟨N,hN⟩ := hxlim l hl
    exact ⟨N,fun n hn => lt_of_lt_of_le (hN (i n) (Nat.le_trans hn (hi n))) (wspec (i n)).2.2.1⟩
  · intro l hl
    obtain ⟨N,hN⟩ := hylim l hl
    exact ⟨N,fun n hn => lt_of_lt_of_le (hN (i n) (Nat.le_trans hn (hi n))) (wspec (i n)).2.2.2⟩

theorem cluster_closed {K : Region A} (hK : CL K) {f g : Nat → A} {u v : A}
    (hf : Conv f u) (hg : Conv g v) (hw : ∀ n, K (f n) (g n)) : K u v := by
  apply hK.2 u v
  intro x y hx hy
  obtain ⟨N,hN⟩ := hf.1 x hx
  obtain ⟨M,hM⟩ := hg.1 y hy
  exact hK.1 (hN (max N M) (Nat.le_max_left _ _)) (hM (max N M) (Nat.le_max_right _ _)) (hw _)

theorem limit_upper (T : TN D) (hR : Right D T) {f g : Nat → A} {u v r : A}
    (hf : Conv f u) (hg : Conv g v)
    (hw : ∀ l, l < r → ∃ N, ∀ n, N ≤ n → l < T.mul (f n) (g n)) : r ≤ T.mul u v := by
  apply (not_lt).mp
  intro hlt
  obtain ⟨z,hz1,hz2⟩ := D.density (T.mul u v) r hlt
  obtain ⟨u',v',hu,hv,hz⟩ := right_approx2 D T hR hz1
  obtain ⟨N,hN⟩ := conv_upper D hf hu
  obtain ⟨M,hM⟩ := conv_upper D hg hv
  obtain ⟨P,hP⟩ := hw z hz2
  let n := max (max N M) P
  have h1 : N ≤ n := Nat.le_trans (Nat.le_max_left N M) (Nat.le_max_left _ _)
  have h2 : M ≤ n := Nat.le_trans (Nat.le_max_right N M) (Nat.le_max_left _ _)
  have h3 : P ≤ n := Nat.le_max_right _ _
  exact not_lt_of_ge (le_trans (T.monotone (hN n h1) (hM n h2)) (le_of_lt hz)) (hP n h3)

theorem raw_axis_left (S T : TN D) {K L : Region A} (hK : CL K) (hL : CL L) (y : A) :
    raw D S T K L D.zero y := by
  exact ⟨D.zero,y,D.zero,D.one,hK.2 _ _ (cut_axis_left D K y),hL.2 _ _ (cut_axis_left D L D.one),D.bot _,by rw [T.unit]; exact le_refl _⟩

theorem raw_axis_right (S T : TN D) {K L : Region A} (hK : CL K) (hL : CL L) (x : A) :
    raw D S T K L x D.zero := by
  exact ⟨x,D.zero,D.one,D.zero,hK.2 _ _ (cut_axis_right D K x),hL.2 _ _ (cut_axis_right D L D.one),by rw [S.unit]; exact le_refl _,D.bot _⟩

theorem raw_closed_right (S T : TN D) (hS : Right D S) (hT : Right D T)
    {K L : Region A} (hK : CL K) (hL : CL L) : Sub (cut (raw D S T K L)) (raw D S T K L) := by
  intro r a hr
  by_cases h0 : r = D.zero
  · subst r; exact raw_axis_left D S T hK hL a
  by_cases h1 : a = D.zero
  · subst a; exact raw_axis_right D S T hK hL r
  obtain ⟨W⟩ := witnesses D S T (lt_of_le_of_ne (D.bot r) (Ne.symm h0)) (lt_of_le_of_ne (D.bot a) (Ne.symm h1)) hr
  exact ⟨W.u,W.v,W.s,W.t,cluster_closed hK W.cf W.cg W.inK,cluster_closed hL W.ch W.ck W.inL,
    limit_upper D S hS W.cf W.ch W.width,limit_upper D T hT W.cg W.ck W.height⟩

theorem assoc_right (S T : TN D) (hS : Right D S) (hT : Right D T) : Associative D S T := by
  apply assoc_of_compat D S T
  intro K L M hK hL _
  have heq : cut (raw D S T K L) = raw D S T K L :=
    sub_antisymm (raw_closed_right D S T hS hT hK hL) (cut_ext (raw_lower D S T K L))
  rw [heq]

theorem horizontal_slice (S T : TN D) (hSL : Left D S) (hSR : Right D S)
    {K L : Region A} (hK : CL K) (hL : CL L) {r a x : A} (hx : x < r)
    (hp : cut (raw D S T K L) r a) : raw D S T K L x a := by
  by_cases ha0 : a = D.zero
  · subst a; exact raw_axis_right D S T hK hL x
  have hr0 : D.zero < r := lt_of_le_of_lt (D.bot x) hx
  obtain ⟨W⟩ := witnesses D S T hr0 (lt_of_le_of_ne (D.bot a) (Ne.symm ha0)) hp
  have hr := limit_upper D S hSR W.cf W.ch W.width
  obtain ⟨u',s',hu',hs',hp'⟩ := left_approx2 D S hSL (lt_of_lt_of_le hx hr)
  obtain ⟨N,hN⟩ := W.cf.1 u' hu'
  obtain ⟨M,hM⟩ := W.ch.1 s' hs'
  let P := max N M
  obtain ⟨B,hB,hB'⟩ := D.tailsup W.g P
  obtain ⟨C,hC,hC'⟩ := D.tailsup W.k P
  have hKB : K u' B := by
    apply hK.2 u' B
    intro p q hp hq
    obtain ⟨n,hn,hq'⟩ := hB' q hq
    have hu : u' ≤ W.f n := hN n (Nat.le_trans (Nat.le_max_left N M) hn)
    exact hK.1 (le_trans (le_of_lt hp) hu) hq' (W.inK n)
  have hLC : L s' C := by
    apply hL.2 s' C
    intro p q hp hq
    obtain ⟨n,hn,hq'⟩ := hC' q hq
    have hs : s' ≤ W.h n := hM n (Nat.le_trans (Nat.le_max_right N M) hn)
    exact hL.1 (le_trans (le_of_lt hp) hs) hq' (W.inL n)
  have hA : a ≤ T.mul B C := by
    apply (not_lt).mp
    intro hh
    obtain ⟨Q,hQ⟩ := W.height (T.mul B C) hh
    let n := max P Q
    have hp : P ≤ n := Nat.le_max_left _ _
    have hq : Q ≤ n := Nat.le_max_right _ _
    exact not_lt_of_ge (T.monotone (hB n hp) (hC n hp)) (hQ n hq)
  exact ⟨u',B,s',C,hKB,hLC,le_of_lt hp',hA⟩

theorem assoc_cont_first (S T : TN D) (hSL : Left D S) (hSR : Right D S) : Associative D S T := by
  apply assoc_of_compat D S T
  intro K L M hK hL _
  have h : Sub (raw D S T (cut (raw D S T K L)) M) (cut (raw D S T (raw D S T K L) M)) := by
    intro r a hr x y hx hy
    obtain ⟨u,v,s,t,hP,hM,h1,h2⟩ := hr
    obtain ⟨u',hu',hu⟩ := left_approx D S hSL (lt_of_lt_of_le hx h1)
    exact ⟨u',v,s,t,horizontal_slice D S T hSL hSR hK hL hu' hP,hM,le_of_lt hu,le_of_lt (lt_of_lt_of_le hy h2)⟩
  apply sub_antisymm
  · intro x y hp
    exact cut_idem_sub D _ x y (cut_mono h x y hp)
  · exact cut_mono (raw_mono D S T (cut_ext (raw_lower D S T K L)) (fun _ _ h => h))


def rect (r a : A) : Region A := fun x y => x = D.zero ∨ y = D.zero ∨ (x ≤ r ∧ y ≤ a)

theorem rect_corner (r a : A) : rect D r a r a := Or.inr (Or.inr ⟨le_refl _,le_refl _⟩)

theorem rect_lower (r a : A) : Lower (rect D r a) := by
  intro x y u v hx hy h
  rcases h with h|h|h
  · subst u; exact Or.inl (le_antisymm hx (D.bot x))
  · subst v; exact Or.inr (Or.inl (le_antisymm hy (D.bot y)))
  · exact Or.inr (Or.inr ⟨le_trans hx h.1,le_trans hy h.2⟩)

theorem rect_bounds {r a x y : A} (h : rect D r a x y) (hx : x ≠ D.zero) (hy : y ≠ D.zero) : x ≤ r ∧ y ≤ a := by
  rcases h with h|h|h
  · exact False.elim (hx h)
  · exact False.elim (hy h)
  · exact h

theorem rect_cl (r a : A) : CL (rect D r a) := by
  refine ⟨rect_lower D r a,?_⟩
  intro x y h
  by_cases hx : x = D.zero
  · exact Or.inl hx
  by_cases hy : y = D.zero
  · exact Or.inr (Or.inl hy)
  have hx0 : D.zero < x := lt_of_le_of_ne (D.bot x) (Ne.symm hx)
  have hy0 : D.zero < y := lt_of_le_of_ne (D.bot y) (Ne.symm hy)
  refine Or.inr (Or.inr ⟨?_,?_⟩)
  · apply (not_lt).mp
    intro hlt
    obtain ⟨u,hu,hu'⟩ := D.density r x hlt
    obtain ⟨v,hv,hv'⟩ := D.density D.zero y hy0
    have hu0 : u ≠ D.zero := by intro e; subst u; exact not_lt_of_ge (D.bot r) hu
    have hv0 : v ≠ D.zero := by intro e; subst v; exact lt_irrefl hv
    exact not_lt_of_ge (rect_bounds D (h u v hu' hv') hu0 hv0).1 hu
  · apply (not_lt).mp
    intro hlt
    obtain ⟨u,hu,hu'⟩ := D.density D.zero x hx0
    obtain ⟨v,hv,hv'⟩ := D.density a y hlt
    have hu0 : u ≠ D.zero := by intro e; subst u; exact lt_irrefl hu
    have hv0 : v ≠ D.zero := by intro e; subst v; exact not_lt_of_ge (D.bot a) hv
    exact not_lt_of_ge (rect_bounds D (h u v hu' hv') hu0 hv0).2 hv

theorem pos_mul_args (T : TN D) {x u v : A} (hx : D.zero < x) (h : x ≤ T.mul u v) : u ≠ D.zero ∧ v ≠ D.zero := by
  constructor
  · intro hu; subst u; rw [T.comm D.zero v,T.absorb] at h; exact not_lt_of_ge h hx
  · intro hv; subst v; rw [T.absorb] at h; exact not_lt_of_ge h hx

theorem raw_rect (S T : TN D) (r a s b : A) :
    raw D S T (rect D r a) (rect D s b) = rect D (S.mul r s) (T.mul a b) := by
  apply sub_antisymm
  · intro x y h
    by_cases hx : x = D.zero
    · exact Or.inl hx
    by_cases hy : y = D.zero
    · exact Or.inr (Or.inl hy)
    obtain ⟨u,v,p,q,hK,hL,h1,h2⟩ := h
    obtain ⟨hu,hp⟩ := pos_mul_args D S (lt_of_le_of_ne (D.bot x) (Ne.symm hx)) h1
    obtain ⟨hv,hq⟩ := pos_mul_args D T (lt_of_le_of_ne (D.bot y) (Ne.symm hy)) h2
    obtain ⟨hru,hav⟩ := rect_bounds D hK hu hv
    obtain ⟨hsp,hbq⟩ := rect_bounds D hL hp hq
    exact Or.inr (Or.inr ⟨le_trans h1 (S.monotone hru hsp),le_trans h2 (T.monotone hav hbq)⟩)
  · intro x y h
    rcases h with h|h|h
    · subst x; exact raw_axis_left D S T (rect_cl D r a) (rect_cl D s b) y
    · subst y; exact raw_axis_right D S T (rect_cl D r a) (rect_cl D s b) x
    · exact ⟨r,a,s,b,rect_corner D r a,rect_corner D s b,h.1,h.2⟩

theorem star_rect (S T : TN D) (r a s b : A) :
    star D S T (rect D r a) (rect D s b) = rect D (S.mul r s) (T.mul a b) := by
  unfold star; rw [raw_rect]
  exact sub_antisymm (rect_cl D _ _).2 (cut_ext (rect_lower D _ _))

theorem crossed_jumps (S T : TN D) (hL : ¬ Left D S) (hR : ¬ Right D T) : ¬ Associative D S T := by
  classical
  unfold Left at hL
  obtain ⟨a,ha⟩ := Classical.not_forall.mp hL
  obtain ⟨w,hw⟩ := Classical.not_forall.mp ha
  obtain ⟨ell,hell⟩ := Classical.not_forall.mp hw
  obtain ⟨hj1,hj2⟩ := Classical.not_imp.mp hell
  have hJump : ell < S.mul a w := not_le.mp hj2
  have ha0 : D.zero < a := by
    apply (not_le).mp
    intro h
    have e : a = D.zero := le_antisymm h (D.bot a)
    rw [e,S.comm D.zero w,S.absorb] at hJump
    exact not_lt_of_ge (D.bot ell) hJump
  unfold Right at hR
  obtain ⟨b,hb⟩ := Classical.not_forall.mp hR
  obtain ⟨c,hc⟩ := Classical.not_forall.mp hb
  obtain ⟨d,hd⟩ := Classical.not_forall.mp hc
  obtain ⟨hb1,hd'⟩ := Classical.not_imp.mp hd
  obtain ⟨hj3,hj4⟩ := Classical.not_imp.mp hd'
  have hJump' : T.mul b c < d := not_le.mp hj4
  obtain ⟨f,hf,hfm,hfl⟩ := D.below a ha0
  obtain ⟨g,hg,hgl⟩ := D.above b hb1
  let B : Region A := fun x y => ∃ n, x ≤ f n ∧ y ≤ g n
  let K := cut B
  let G := rect D D.one c
  let H := rect D w D.one
  have hB : Lower B := by
    intro x y u v h1 h2 h
    obtain ⟨n,h3,h4⟩ := h
    exact ⟨n,le_trans h1 h3,le_trans h2 h4⟩
  have hK : CL K := cut_cl D B
  have hG : CL G := rect_cl D D.one c
  have hH : CL H := rect_cl D w D.one
  have hbarrier : ∀ x y, K x y → a ≤ x → y ≤ b := by
    intro x y hxy hax
    apply (not_lt).mp
    intro hby
    obtain ⟨z,hz,hzy⟩ := D.density b y hby
    obtain ⟨N,hN⟩ := hgl z hz
    obtain ⟨u,hu,hua⟩ := D.density (f N) a (hf N)
    obtain ⟨n,hn1,hn2⟩ := hxy u z (lt_of_lt_of_le hua hax) hzy
    by_cases hn : n ≤ N
    · exact not_lt_of_ge (le_trans hn1 (hfm n N hn)) hu
    · have hNn : N ≤ n := by omega
      exact not_lt_of_ge hn2 (hN n hNn)
  have hKG : star D S T K G a d := by
    intro x y hx hy
    obtain ⟨N,hN⟩ := hfl x hx
    have hfn : K (f N) (g N) := cut_ext hB _ _ ⟨N,le_refl _,le_refl _⟩
    exact ⟨f N,g N,D.one,c,hfn,rect_corner D D.one c,
      by rw [S.unit]; exact le_of_lt (hN N (Nat.le_refl _)),
      le_trans (le_of_lt hy) (hj3 (g N) (hg N))⟩
  have hleft : star D S T (star D S T K G) H (S.mul a w) d := by
    apply cut_ext (raw_lower D S T (star D S T K G) H)
    exact ⟨a,d,w,D.one,hKG,rect_corner D w D.one,le_refl _,by rw [T.unit]; exact le_refl _⟩
  have hGH : star D S T G H = rect D w c := by
    change star D S T (rect D D.one c) (rect D w D.one) = rect D w c
    rw [star_rect,S.comm D.one w,S.unit,T.unit]
  have hright : ¬ star D S T K (star D S T G H) (S.mul a w) d := by
    rw [hGH]
    intro h
    obtain ⟨p,hp,hp'⟩ := D.density ell (S.mul a w) hJump
    obtain ⟨q,hq,hq'⟩ := D.density (T.mul b c) d hJump'
    obtain ⟨u,v,s,t,hKuv,hRst,h1,h2⟩ := h p q hp' hq'
    have hp0 : D.zero < p := lt_of_le_of_lt (D.bot ell) hp
    have hq0 : D.zero < q := lt_of_le_of_lt (D.bot _) hq
    have hs := (pos_mul_args D S hp0 h1).2
    have ht := (pos_mul_args D T hq0 h2).2
    obtain ⟨hsw,htc⟩ := rect_bounds D hRst hs ht
    by_cases hUa : u < a
    · exact not_lt_of_ge (le_trans (le_trans h1 (S.monotone (le_refl _) hsw)) (hj1 u hUa)) hp
    · have hvb := hbarrier u v hKuv (not_lt.mp hUa)
      exact not_lt_of_ge (le_trans h2 (T.monotone hvb htc)) hq
  intro hassoc
  rw [hassoc K G H hK hG hH] at hleft
  exact hright hleft

def flip (K : Region A) : Region A := fun x y => K y x

theorem flip_twice (K : Region A) : flip (flip K) = K := rfl

theorem flip_cut (K : Region A) : flip (cut K) = cut (flip K) := by
  apply sub_antisymm <;> intro x y h u v hu hv <;> exact h v u hv hu

theorem flip_raw (S T : TN D) (K L : Region A) :
    flip (raw D S T K L) = raw D T S (flip K) (flip L) := by
  apply sub_antisymm <;> intro x y h <;>
    obtain ⟨a,b,c,d,h1,h2,h3,h4⟩ := h <;> exact ⟨b,a,d,c,h1,h2,h4,h3⟩

theorem flip_star (S T : TN D) (K L : Region A) :
    flip (star D S T K L) = star D T S (flip K) (flip L) := by
  unfold star; rw [flip_cut,flip_raw]

theorem flip_cl {K : Region A} (h : CL K) : CL (flip K) := by
  constructor
  · intro x y u v hx hy hp; exact h.1 hy hx hp
  · intro x y hp; exact h.2 y x (fun u v hu hv => hp v u hv hu)

theorem assoc_swap (S T : TN D) (h : Associative D S T) : Associative D T S := by
  intro K L M hK hL hM
  have heq := congrArg flip (h (flip K) (flip L) (flip M) (flip_cl hK) (flip_cl hL) (flip_cl hM))
  simpa only [flip_star,flip_twice] using heq

theorem classification (S T : TN D) : Associative D S T ↔
    (Left D S ∨ Right D T) ∧ (Left D T ∨ Right D S) := by
  classical
  constructor
  · intro h
    constructor
    · by_cases hs : Left D S
      · exact Or.inl hs
      · by_cases ht : Right D T
        · exact Or.inr ht
        · exact False.elim (crossed_jumps D S T hs ht h)
    · by_cases ht : Left D T
      · exact Or.inl ht
      · by_cases hs : Right D S
        · exact Or.inr hs
        · exact False.elim (crossed_jumps D T S ht hs (assoc_swap D S T h))
  · intro h
    rcases h.1 with hS|hT <;> rcases h.2 with hT'|hS'
    · exact assoc_left D S T hS hT'
    · exact assoc_cont_first D S T hS hS'
    · exact assoc_swap D T S (assoc_cont_first D T S hT' hT)
    · exact assoc_right D S T hS' hT

#print axioms raw_assoc
#print axioms assoc_left
#print axioms raw_closed_right
#print axioms assoc_right
#print axioms horizontal_slice
#print axioms assoc_cont_first
#print axioms star_rect
#print axioms crossed_jumps
#print axioms classification

end HuttonCut54
