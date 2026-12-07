import Std
set_option linter.unusedSectionVars false

/-! The closed-lower-set form of the Wu--Sun--Lai pair operation.
    No external libraries or declared axioms. The real-unit-interval facts
    (density, monotone approximation, least upper bounds and sequential
    compactness) are explicit hypotheses of the generic theorem. -/
namespace PairInduced28
open Std

variable {α : Type} [LE α] [LT α] [Std.IsLinearOrder α] [Std.LawfulOrderLT α]

abbrev Region (α : Type) := α × α → Prop

def Lower (A : Region α) : Prop :=
  ∀ p q, A p → q.1 ≤ p.1 → q.2 ≤ p.2 → A q

def Axes (lo : α) (A : Region α) : Prop :=
  ∀ a, A (lo,a) ∧ A (a,lo)

def Incl (A B : Region α) : Prop := ∀ p, A p → B p

/-- Lower closure: points strictly below in BOTH coordinates are present.
    Axes are automatic, so this is relative closure for lower sets containing axes. -/
def Cl (A : Region α) : Region α :=
  fun p => ∀ r s, r < p.1 → s < p.2 → A (r,s)

def Good (lo : α) (A : Region α) : Prop :=
  Lower A ∧ Axes lo A ∧ Incl (Cl A) A

def Rect (lo r a : α) : Region α :=
  fun p => p.1 = lo ∨ p.2 = lo ∨ (p.1 ≤ r ∧ p.2 ≤ a)

structure Norm (lo hi : α) where
  op : α → α → α
  mono : ∀ {a b c d}, a ≤ c → b ≤ d → op a b ≤ op c d
  comm : ∀ a b, op a b = op b a
  assoc : ∀ a b c, op (op a b) c = op a (op b c)
  zero : ∀ a, op lo a = lo
  unit : ∀ a, op hi a = a

variable {lo hi : α}

def Raw (T U : Norm lo hi) (A B : Region α) : Region α :=
  fun p => ∃ x y, A x ∧ B y ∧ p.1 ≤ T.op x.1 y.1 ∧ p.2 ≤ U.op x.2 y.2

def Star (T U : Norm lo hi) (A B : Region α) : Region α := Cl (Raw T U A B)

def Left (T : Norm lo hi) : Prop :=
  ∀ x y d, d < T.op x y → ∃ u, u < x ∧ d < T.op u y

def Right (T : Norm lo hi) : Prop :=
  ∀ x y d, x < hi → T.op x y < d → ∃ u, x < u ∧ T.op u y < d

def Assoc (T U : Norm lo hi) : Prop :=
  ∀ A B C : Region α, Good lo A → Good lo B → Good lo C →
    Star T U (Star T U A B) C = Star T U A (Star T U B C)

def Dense (α : Type) [LT α] : Prop := ∀ a b : α, a < b → ∃ c, a < c ∧ c < b

def Bounds (lo hi : α) : Prop := ∀ a : α, lo ≤ a ∧ a ≤ hi

def Lim (f : Nat → α) (a : α) : Prop :=
  (∀ l, l < a → ∃ N : Nat, ∀ n : Nat, N ≤ n → l < f n) ∧
  (∀ u, a < u → ∃ N : Nat, ∀ n : Nat, N ≤ n → f n < u)

def PairLim (f : Nat → α × α) (a : α × α) : Prop :=
  Lim (fun n => (f n).1) a.1 ∧ Lim (fun n => (f n).2) a.2

def Lub (S : α → Prop) (b : α) : Prop :=
  (∀ t, S t → t ≤ b) ∧ (∀ u, (∀ t, S t → t ≤ u) → b ≤ u)

structure IntervalFacts (lo hi : α) : Prop where
  bounds : Bounds lo hi
  dense : Dense α
  below : ∀ a, lo < a → ∃ f : Nat → α,
    (∀ n, f n < a) ∧ (∀ m n, m ≤ n → f m ≤ f n) ∧ Lim f a
  above : ∀ a, a < hi → ∃ f : Nat → α,
    (∀ n, a < f n) ∧ (∀ m n, m ≤ n → f n ≤ f m) ∧ Lim f a
  compact : ∀ f g : Nat → α × α,
    ∃ (φ : Nat → Nat) (x y : α × α), (∀ n, n ≤ φ n) ∧
      PairLim (fun n => f (φ n)) x ∧ PairLim (fun n => g (φ n)) y
  lub : ∀ S : α → Prop, ∃ b, Lub S b

theorem eq_of_incl {A B : Region α} (h : Incl A B) (k : Incl B A) : A = B := by
  funext p
  exact propext ⟨h p, k p⟩

theorem cl_mono {A B : Region α} (h : Incl A B) : Incl (Cl A) (Cl B) := by
  intro p hp r s hr hs
  exact h (r,s) (hp r s hr hs)

theorem cl_lower (A : Region α) : Lower (Cl A) := by
  intro p q hp hq1 hq2 r s hr hs
  exact hp r s (lt_of_lt_of_le hr hq1) (lt_of_lt_of_le hs hq2)

theorem cl_axes (hb : Bounds lo hi) (A : Region α) : Axes lo (Cl A) := by
  intro a
  constructor
  · intro r s hr hs
    exact False.elim (not_lt_of_ge (hb r).1 hr)
  · intro r s hr hs
    exact False.elim (not_lt_of_ge (hb s).1 hs)

theorem cl_ext {A : Region α} (h : Lower A) : Incl A (Cl A) := by
  intro p hp r s hr hs
  exact h p (r,s) hp (le_of_lt hr) (le_of_lt hs)

theorem cl_idem (hd : Dense α) (A : Region α) : Incl (Cl (Cl A)) (Cl A) := by
  intro p hp r s hr hs
  obtain ⟨r', hrr, hr'p⟩ := hd r p.1 hr
  obtain ⟨s', hss, hs'p⟩ := hd s p.2 hs
  exact hp r' s' hr'p hs'p r s hrr hss

theorem cl_good (F : IntervalFacts lo hi) (A : Region α) : Good lo (Cl A) :=
  ⟨cl_lower A, cl_axes F.bounds A, cl_idem F.dense A⟩

theorem raw_lower (T U : Norm lo hi) (A B : Region α) : Lower (Raw T U A B) := by
  intro p q hp h1 h2
  obtain ⟨x,y,hx,hy,hx1,hx2⟩ := hp
  exact ⟨x,y,hx,hy,le_trans h1 hx1,le_trans h2 hx2⟩

theorem raw_axes (T U : Norm lo hi) {A B : Region α}
    (hA : Axes lo A) (hB : Axes lo B) : Axes lo (Raw T U A B) := by
  intro a
  constructor
  · refine ⟨(lo,a),(lo,hi),(hA a).1,(hB hi).1,?_,?_⟩
    · simp [T.zero]
    · change a ≤ U.op a hi
      rw [U.comm a hi, U.unit]; exact le_refl _
  · refine ⟨(a,lo),(hi,lo),(hA a).2,(hB hi).2,?_,?_⟩
    · change a ≤ T.op a hi
      rw [T.comm a hi, T.unit]; exact le_refl _
    · simp [U.zero]

theorem raw_mono (T U : Norm lo hi) {A B C D : Region α}
    (h : Incl A C) (k : Incl B D) : Incl (Raw T U A B) (Raw T U C D) := by
  intro p hp
  obtain ⟨x,y,hx,hy,h1,h2⟩ := hp
  exact ⟨x,y,h x hx,k y hy,h1,h2⟩

theorem raw_comm (T U : Norm lo hi) (A B : Region α) : Raw T U A B = Raw T U B A := by
  apply eq_of_incl <;> intro p hp <;> obtain ⟨x,y,hx,hy,h1,h2⟩ := hp
  all_goals exact ⟨y,x,hy,hx,by rw [T.comm]; exact h1,by rw [U.comm]; exact h2⟩

theorem raw_assoc (T U : Norm lo hi) (A B C : Region α) :
    Raw T U (Raw T U A B) C = Raw T U A (Raw T U B C) := by
  apply eq_of_incl
  · intro p hp
    obtain ⟨w,z,hw,hz,hp1,hp2⟩ := hp
    obtain ⟨x,y,hx,hy,hw1,hw2⟩ := hw
    refine ⟨x,(T.op y.1 z.1,U.op y.2 z.2),hx,?_,?_,?_⟩
    · exact ⟨y,z,hy,hz,le_refl _,le_refl _⟩
    · change p.1 ≤ T.op x.1 (T.op y.1 z.1)
      rw [← T.assoc]
      exact le_trans hp1 (T.mono hw1 (le_refl _))
    · change p.2 ≤ U.op x.2 (U.op y.2 z.2)
      rw [← U.assoc]
      exact le_trans hp2 (U.mono hw2 (le_refl _))
  · intro p hp
    obtain ⟨x,w,hx,hw,hp1,hp2⟩ := hp
    obtain ⟨y,z,hy,hz,hw1,hw2⟩ := hw
    refine ⟨(T.op x.1 y.1,U.op x.2 y.2),z,?_,hz,?_,?_⟩
    · exact ⟨x,y,hx,hy,le_refl _,le_refl _⟩
    · change p.1 ≤ T.op (T.op x.1 y.1) z.1
      rw [T.assoc]
      exact le_trans hp1 (T.mono (le_refl _) hw1)
    · change p.2 ≤ U.op (U.op x.2 y.2) z.2
      rw [U.assoc]
      exact le_trans hp2 (U.mono (le_refl _) hw2)

theorem star_comm (T U : Norm lo hi) (A B : Region α) : Star T U A B = Star T U B A := by
  unfold Star
  rw [raw_comm T U A B]

theorem rect_axes (lo r a : α) : Axes lo (Rect lo r a) := by
  intro b
  exact ⟨Or.inl rfl,Or.inr (Or.inl rfl)⟩

theorem rect_lower (hb : Bounds lo hi) (r a : α) : Lower (Rect lo r a) := by
  intro p q hp h1 h2
  rcases hp with h | h | ⟨h3,h4⟩
  · exact Or.inl (le_antisymm (h ▸ h1) (hb q.1).1)
  · exact Or.inr (Or.inl (le_antisymm (h ▸ h2) (hb q.2).1))
  · exact Or.inr (Or.inr ⟨le_trans h1 h3,le_trans h2 h4⟩)

theorem rect_closed (F : IntervalFacts lo hi) (r a : α) : Incl (Cl (Rect lo r a)) (Rect lo r a) := by
  intro p hp
  by_cases h1 : p.1 = lo
  · exact Or.inl h1
  by_cases h2 : p.2 = lo
  · exact Or.inr (Or.inl h2)
  right; right
  have p1 : lo < p.1 := lt_of_le_of_ne (F.bounds p.1).1 (Ne.symm h1)
  have p2 : lo < p.2 := lt_of_le_of_ne (F.bounds p.2).1 (Ne.symm h2)
  constructor
  · apply Classical.byContradiction
    intro h
    have hh : r < p.1 := Std.not_le.mp h
    obtain ⟨u,hru,hup⟩ := F.dense r p.1 hh
    obtain ⟨v,hlv,hvp⟩ := F.dense lo p.2 p2
    have hu : lo < u := lt_of_le_of_lt (F.bounds r).1 hru
    rcases hp u v hup hvp with he | he | ⟨he,_⟩
    · exact not_lt_of_ge (le_of_eq he) hu
    · exact not_lt_of_ge (le_of_eq he) hlv
    · exact not_lt_of_ge he hru
  · apply Classical.byContradiction
    intro h
    have hh : a < p.2 := Std.not_le.mp h
    obtain ⟨v,hav,hvp⟩ := F.dense a p.2 hh
    obtain ⟨u,hlu,hup⟩ := F.dense lo p.1 p1
    have hv : lo < v := lt_of_le_of_lt (F.bounds a).1 hav
    rcases hp u v hup hvp with he | he | ⟨_,he⟩
    · exact not_lt_of_ge (le_of_eq he) hlu
    · exact not_lt_of_ge (le_of_eq he) hv
    · exact not_lt_of_ge he hav

theorem rect_good (F : IntervalFacts lo hi) (r a : α) : Good lo (Rect lo r a) :=
  ⟨rect_lower F.bounds r a,rect_axes lo r a,rect_closed F r a⟩

theorem raw_rect (F : IntervalFacts lo hi) (T U : Norm lo hi) (r a s b : α) :
    Raw T U (Rect lo r a) (Rect lo s b) = Rect lo (T.op r s) (U.op a b) := by
  apply eq_of_incl
  · intro p hp
    by_cases h1 : p.1 = lo
    · exact Or.inl h1
    by_cases h2 : p.2 = lo
    · exact Or.inr (Or.inl h2)
    obtain ⟨x,y,hx,hy,hp1,hp2⟩ := hp
    have hx' : x.1 ≤ r ∧ x.2 ≤ a := by
      rcases hx with h | h | h
      · rw [h,T.zero] at hp1
        exact False.elim (h1 (le_antisymm hp1 (F.bounds p.1).1))
      · rw [h,U.zero] at hp2
        exact False.elim (h2 (le_antisymm hp2 (F.bounds p.2).1))
      · exact h
    have hy' : y.1 ≤ s ∧ y.2 ≤ b := by
      rcases hy with h | h | h
      · rw [h,T.comm x.1 lo,T.zero] at hp1
        exact False.elim (h1 (le_antisymm hp1 (F.bounds p.1).1))
      · rw [h,U.comm x.2 lo,U.zero] at hp2
        exact False.elim (h2 (le_antisymm hp2 (F.bounds p.2).1))
      · exact h
    exact Or.inr (Or.inr ⟨le_trans hp1 (T.mono hx'.1 hy'.1),le_trans hp2 (U.mono hx'.2 hy'.2)⟩)
  · intro p hp
    rcases hp with h | h | ⟨h1,h2⟩
    · have hax := raw_axes T U (rect_axes lo r a) (rect_axes lo s b) p.2
      have he : (lo,p.2) = p := Prod.ext h.symm rfl
      exact he ▸ hax.1
    · have hax := raw_axes T U (rect_axes lo r a) (rect_axes lo s b) p.1
      have he : (p.1,lo) = p := Prod.ext rfl h.symm
      exact he ▸ hax.2
    · exact ⟨(r,a),(s,b),Or.inr (Or.inr ⟨le_refl _,le_refl _⟩),
        Or.inr (Or.inr ⟨le_refl _,le_refl _⟩),h1,h2⟩

theorem star_rect (F : IntervalFacts lo hi) (T U : Norm lo hi) (r a s b : α) :
    Star T U (Rect lo r a) (Rect lo s b) = Rect lo (T.op r s) (U.op a b) := by
  unfold Star
  rw [raw_rect F T U]
  exact eq_of_incl (rect_closed F _ _) (cl_ext (rect_lower F.bounds _ _))

/-- If closure can be moved outside the first product on three good operands,
    both bracketings are the closure of the raw associative product. -/
theorem assoc_of_transfer (T U : Norm lo hi)
    (ht : ∀ A B C : Region α, Good lo A → Good lo B → Good lo C →
      Cl (Raw T U (Cl (Raw T U A B)) C) = Cl (Raw T U (Raw T U A B) C)) :
    Assoc T U := by
  intro A B C hA hB hC
  unfold Star
  rw [ht A B C hA hB hC, raw_assoc T U A B C]
  rw [raw_comm T U A (Raw T U B C), ← ht B C A hB hC hA]
  rw [raw_comm T U (Cl (Raw T U B C)) A]

theorem transfer_left (F : IntervalFacts lo hi) (T U : Norm lo hi)
    (hT : Left T) (hU : Left U) (A C : Region α) (hA : Lower A) :
    Cl (Raw T U (Cl A) C) = Cl (Raw T U A C) := by
  apply eq_of_incl
  · apply fun p hp => cl_idem F.dense (Raw T U A C) p (cl_mono (A := Raw T U (Cl A) C) (B := Cl (Raw T U A C)) ?_ p hp)
    intro p hp r s hr hs
    obtain ⟨w,z,hw,hz,hp1,hp2⟩ := hp
    obtain ⟨u,hu,hTu⟩ := hT w.1 z.1 r (lt_of_lt_of_le hr hp1)
    obtain ⟨v,hv,hUv⟩ := hU w.2 z.2 s (lt_of_lt_of_le hs hp2)
    exact ⟨(u,v),z,hw u v hu hv,hz,le_of_lt hTu,le_of_lt hUv⟩
  · exact cl_mono (raw_mono T U (cl_ext hA) (fun _ h => h))

theorem assoc_both_left (F : IntervalFacts lo hi) (T U : Norm lo hi)
    (hT : Left T) (hU : Left U) : Assoc T U := by
  apply assoc_of_transfer T U
  intro A B C _ _ _
  exact transfer_left F T U hT hU (Raw T U A B) C (raw_lower T U A B)


theorem lim_subseq {f : Nat → α} {x : α} (h : Lim f x)
    (φ : Nat → Nat) (hφ : ∀ n, n ≤ φ n) : Lim (fun n => f (φ n)) x := by
  constructor
  · intro l hl
    obtain ⟨N,hN⟩ := h.1 l hl
    exact ⟨N,fun n hn => hN (φ n) (Nat.le_trans hn (hφ n))⟩
  · intro u hu
    obtain ⟨N,hN⟩ := h.2 u hu
    exact ⟨N,fun n hn => hN (φ n) (Nat.le_trans hn (hφ n))⟩

theorem limit_le_tail {f : Nat → α} {a b : α} (h : Lim f a)
    (N : Nat) (hN : ∀ n, N ≤ n → f n ≤ b) : a ≤ b := by
  apply Classical.byContradiction
  intro hab
  obtain ⟨M,hM⟩ := h.1 b (Std.not_le.mp hab)
  exact not_lt_of_ge (hN (max M N) (Nat.le_max_right M N))
    (hM (max M N) (Nat.le_max_left M N))

theorem le_limit_tail {f : Nat → α} {a b : α} (h : Lim f a)
    (N : Nat) (hN : ∀ n, N ≤ n → b ≤ f n) : b ≤ a := by
  apply Classical.byContradiction
  intro hab
  obtain ⟨M,hM⟩ := h.2 b (Std.not_le.mp hab)
  exact not_lt_of_ge (hN (max M N) (Nat.le_max_right M N))
    (hM (max M N) (Nat.le_max_left M N))

theorem limit_mem_closed {A : Region α} (hA : Good lo A)
    (f : Nat → α × α) (p : α × α) (hf : PairLim f p) (hmem : ∀ n, A (f n)) : A p := by
  apply hA.2.2
  intro r s hr hs
  obtain ⟨N,hN⟩ := hf.1.1 r hr
  obtain ⟨M,hM⟩ := hf.2.1 s hs
  exact hA.1 (f (max N M)) (r,s) (hmem _) (le_of_lt (hN _ (Nat.le_max_left N M)))
    (le_of_lt (hM _ (Nat.le_max_right N M)))

/-- Compactness extracts limiting witnesses from strictly interior approximants
    to a point of the closure. No continuity of either norm is used here. -/
theorem extract_witnesses (F : IntervalFacts lo hi) (T U : Norm lo hi)
    {A B : Region α} (hA : Good lo A) (hB : Good lo B) (p : α × α)
    (hp1 : lo < p.1) (hp2 : lo < p.2) (hp : Star T U A B p) :
    ∃ (xs ys ps : Nat → α × α) (x y : α × α),
      PairLim xs x ∧ PairLim ys y ∧ PairLim ps p ∧ A x ∧ B y ∧
      (∀ n, A (xs n) ∧ B (ys n) ∧ (ps n).1 ≤ T.op (xs n).1 (ys n).1 ∧
        (ps n).2 ≤ U.op (xs n).2 (ys n).2) := by
  classical
  obtain ⟨rs,hr,_,hrr⟩ := F.below p.1 hp1
  obtain ⟨ss,hs,_,hss⟩ := F.below p.2 hp2
  have hw : ∀ n, ∃ x y, A x ∧ B y ∧ rs n ≤ T.op x.1 y.1 ∧ ss n ≤ U.op x.2 y.2 :=
    fun n => hp (rs n) (ss n) (hr n) (hs n)
  let xs := fun n => Classical.choose (hw n)
  let ys := fun n => Classical.choose (Classical.choose_spec (hw n))
  have hxy : ∀ n, A (xs n) ∧ B (ys n) ∧ rs n ≤ T.op (xs n).1 (ys n).1 ∧
      ss n ≤ U.op (xs n).2 (ys n).2 :=
    fun n => Classical.choose_spec (Classical.choose_spec (hw n))
  obtain ⟨φ,x,y,hφ,hx,hy⟩ := F.compact xs ys
  refine ⟨fun n => xs (φ n), fun n => ys (φ n), fun n => (rs (φ n),ss (φ n)),
    x,y,hx,hy,⟨lim_subseq hrr φ hφ,lim_subseq hss φ hφ⟩,?_,?_,fun n => hxy (φ n)⟩
  · exact limit_mem_closed hA _ _ hx (fun n => (hxy (φ n)).1)
  · exact limit_mem_closed hB _ _ hy (fun n => (hxy (φ n)).2.1)

theorem right_eventual (F : IntervalFacts lo hi) (T : Norm lo hi) (hT : Right T)
    {f : Nat → α} {x : α} (hf : Lim f x) {y d : α} (hd : T.op x y < d) :
    ∃ u N, T.op u y < d ∧ ∀ n, N ≤ n → f n ≤ u := by
  by_cases hx : x = hi
  · refine ⟨hi,0,?_,fun n _ => (F.bounds (f n)).2⟩
    exact hx ▸ hd
  · obtain ⟨u,hu,hTu⟩ := hT x y d (lt_of_le_of_ne (F.bounds x).2 hx) hd
    obtain ⟨N,hN⟩ := hf.2 u hu
    exact ⟨u,N,hTu,fun n hn => le_of_lt (hN n hn)⟩

/-- Joint upper semicontinuity follows from right continuity and monotonicity. -/
theorem right_limit_bound (F : IntervalFacts lo hi) (T : Norm lo hi) (hT : Right T)
    {f g h : Nat → α} {x y p : α} (hf : Lim f x) (hg : Lim g y) (hh : Lim h p)
    (hbound : ∀ n, h n ≤ T.op (f n) (g n)) : p ≤ T.op x y := by
  apply Classical.byContradiction
  intro hn
  obtain ⟨d,hd1,hd2⟩ := F.dense _ _ (Std.not_le.mp hn)
  obtain ⟨u,N,hu,hN⟩ := right_eventual F T hT hf hd1
  have hu' : T.op y u < d := by rw [T.comm]; exact hu
  obtain ⟨v,M,hv,hM⟩ := right_eventual F T hT hg hu'
  have hv' : T.op u v < d := by rw [T.comm]; exact hv
  have he : ∀ n, max N M ≤ n → h n ≤ d := by
    intro n hn'
    exact le_of_lt (lt_of_le_of_lt (le_trans (hbound n) (T.mono
      (hN n (Nat.le_trans (Nat.le_max_left N M) hn'))
      (hM n (Nat.le_trans (Nat.le_max_right N M) hn')))) hv')
  exact not_lt_of_ge (limit_le_tail hh (max N M) he) hd2

theorem raw_closed_right (F : IntervalFacts lo hi) (T U : Norm lo hi)
    (hT : Right T) (hU : Right U) {A B : Region α} (hA : Good lo A) (hB : Good lo B) :
    Incl (Star T U A B) (Raw T U A B) := by
  intro p hp
  by_cases hp1 : p.1 = lo
  · have he : (lo,p.2) = p := Prod.ext hp1.symm rfl
    exact he ▸ (raw_axes T U hA.2.1 hB.2.1 p.2).1
  by_cases hp2 : p.2 = lo
  · have he : (p.1,lo) = p := Prod.ext rfl hp2.symm
    exact he ▸ (raw_axes T U hA.2.1 hB.2.1 p.1).2
  obtain ⟨xs,ys,ps,x,y,hx,hy,hp',hxA,hyB,hbound⟩ := extract_witnesses F T U hA hB p
    (lt_of_le_of_ne (F.bounds p.1).1 (fun e => hp1 e.symm)) (lt_of_le_of_ne (F.bounds p.2).1 (fun e => hp2 e.symm)) hp
  exact ⟨x,y,hxA,hyB,right_limit_bound F T hT hx.1 hy.1 hp'.1 (fun n => (hbound n).2.2.1),
    right_limit_bound F U hU hx.2 hy.2 hp'.2 (fun n => (hbound n).2.2.2)⟩

theorem assoc_both_right (F : IntervalFacts lo hi) (T U : Norm lo hi)
    (hT : Right T) (hU : Right U) : Assoc T U := by
  apply assoc_of_transfer T U
  intro A B C hA hB _
  have he : Cl (Raw T U A B) = Raw T U A B :=
    eq_of_incl (raw_closed_right F T U hT hU hA hB) (cl_ext (raw_lower T U A B))
  rw [he]

theorem left_joint_approx (T : Norm lo hi) (hT : Left T) {x y d : α}
    (hd : d < T.op x y) : ∃ u v, u < x ∧ v < y ∧ d < T.op u v := by
  obtain ⟨u,hu,hTu⟩ := hT x y d hd
  have hTu' : d < T.op y u := by rw [T.comm]; exact hTu
  obtain ⟨v,hv,hTv⟩ := hT y u d hTu'
  exact ⟨u,v,hu,hv,by rw [T.comm]; exact hTv⟩

theorem tail_sup_mem (F : IntervalFacts lo hi) {A : Region α} (hA : Good lo A)
    (f : Nat → α × α) (hf : ∀ n, A (f n)) (u : α) (N : Nat)
    (hu : ∀ n, N ≤ n → u ≤ (f n).1) :
    ∃ b, A (u,b) ∧ ∀ n, N ≤ n → (f n).2 ≤ b := by
  obtain ⟨b,hb⟩ := F.lub (fun v => ∃ n, N ≤ n ∧ v = (f n).2)
  refine ⟨b,?_,fun n hn => hb.1 _ ⟨n,hn,rfl⟩⟩
  apply hA.2.2
  intro r s hr hs
  have h : ∃ n, N ≤ n ∧ s < (f n).2 := by
    apply Classical.byContradiction
    intro hn
    have hb' : b ≤ s := hb.2 s (by
      intro v hv
      obtain ⟨n,hn',rfl⟩ := hv
      apply Classical.byContradiction
      intro hle
      exact hn ⟨n,hn',Std.not_le.mp hle⟩)
    exact not_lt_of_ge hb' hs
  obtain ⟨n,hn,hsn⟩ := h
  exact hA.1 (f n) (r,s) (hf n) (le_trans (le_of_lt hr) (hu n hn)) (le_of_lt hsn)

/-- One continuous component: every non-axis closure point can be approached
    from strictly smaller horizontal coordinates at *exactly* its height. -/
theorem horizontal_fiber (F : IntervalFacts lo hi) (T U : Norm lo hi)
    (hTL : Left T) (hTR : Right T) {A B : Region α} (hA : Good lo A) (hB : Good lo B)
    (p : α × α) (hp1 : lo < p.1) (hp2 : lo < p.2) (hp : Star T U A B p)
    (s : α) (hs : s < p.1) : Raw T U A B (s,p.2) := by
  obtain ⟨xs,ys,ps,x,y,hx,hy,hp',_,_,hbound⟩ := extract_witnesses F T U hA hB p hp1 hp2 hp
  have ht := right_limit_bound F T hTR hx.1 hy.1 hp'.1 (fun n => (hbound n).2.2.1)
  obtain ⟨u,v,hu,hv,hTu⟩ := left_joint_approx T hTL (lt_of_lt_of_le hs ht)
  obtain ⟨N,hN⟩ := hx.1.1 u hu
  obtain ⟨M,hM⟩ := hy.1.1 v hv
  obtain ⟨b,hb,hb'⟩ := tail_sup_mem F hA xs (fun n => (hbound n).1) u (max N M)
    (fun n hn => le_of_lt (hN n (Nat.le_trans (Nat.le_max_left N M) hn)))
  obtain ⟨c,hc,hc'⟩ := tail_sup_mem F hB ys (fun n => (hbound n).2.1) v (max N M)
    (fun n hn => le_of_lt (hM n (Nat.le_trans (Nat.le_max_right N M) hn)))
  have hd : p.2 ≤ U.op b c := limit_le_tail hp'.2 (max N M) (fun n hn =>
    le_trans (hbound n).2.2.2 (U.mono (hb' n hn) (hc' n hn)))
  exact ⟨(u,b),(v,c),hb,hc,le_of_lt hTu,hd⟩

theorem transfer_cont_first (F : IntervalFacts lo hi) (T U : Norm lo hi)
    (hTL : Left T) (hTR : Right T) (A B C : Region α) (hA : Good lo A) (hB : Good lo B) :
    Cl (Raw T U (Cl (Raw T U A B)) C) = Cl (Raw T U (Raw T U A B) C) := by
  apply eq_of_incl
  · apply fun p hp => cl_idem F.dense (Raw T U (Raw T U A B) C) p
      (cl_mono (A := Raw T U (Cl (Raw T U A B)) C) (B := Cl (Raw T U (Raw T U A B) C)) ?_ p hp)
    intro p hp r s hr hs
    obtain ⟨w,z,hw,hz,hp1,hp2⟩ := hp
    have hw1 : lo < w.1 := by
      apply Classical.byContradiction
      intro h
      have he := le_antisymm (Std.not_lt.mp h) (F.bounds w.1).1
      rw [he,T.zero] at hp1
      exact not_lt_of_ge (le_trans hp1 (F.bounds r).1) hr
    have hw2 : lo < w.2 := by
      apply Classical.byContradiction
      intro h
      have he := le_antisymm (Std.not_lt.mp h) (F.bounds w.2).1
      rw [he,U.zero] at hp2
      exact not_lt_of_ge (le_trans hp2 (F.bounds s).1) hs
    obtain ⟨u,hu,hTu⟩ := hTL w.1 z.1 r (lt_of_lt_of_le hr hp1)
    have hf := horizontal_fiber F T U hTL hTR hA hB w hw1 hw2 hw u hu
    exact ⟨(u,w.2),z,hf,hz,le_of_lt hTu,le_trans (le_of_lt hs) hp2⟩
  · exact cl_mono (raw_mono T U (cl_ext (raw_lower T U A B)) (fun _ h => h))

theorem assoc_cont_first (F : IntervalFacts lo hi) (T U : Norm lo hi)
    (hTL : Left T) (hTR : Right T) : Assoc T U := by
  apply assoc_of_transfer T U
  intro A B C hA hB _
  exact transfer_cont_first F T U hTL hTR A B C hA hB


def Swap (A : Region α) : Region α := fun p => A (p.2,p.1)

theorem swap_invol (A : Region α) : Swap (Swap A) = A := by
  funext p
  cases p
  rfl

theorem swap_good {A : Region α} (hA : Good lo A) : Good lo (Swap A) := by
  refine ⟨?_,?_,?_⟩
  · intro p q hp h1 h2
    exact hA.1 (p.2,p.1) (q.2,q.1) hp h2 h1
  · intro a
    exact ⟨(hA.2.1 a).2,(hA.2.1 a).1⟩
  · intro p hp
    apply hA.2.2
    intro r s hr hs
    exact hp s r hs hr

theorem raw_swap (T U : Norm lo hi) (A B : Region α) :
    Raw U T (Swap A) (Swap B) = Swap (Raw T U A B) := by
  apply eq_of_incl
  · intro p hp
    obtain ⟨x,y,hx,hy,h1,h2⟩ := hp
    exact ⟨(x.2,x.1),(y.2,y.1),hx,hy,h2,h1⟩
  · intro p hp
    obtain ⟨x,y,hx,hy,h1,h2⟩ := hp
    exact ⟨(x.2,x.1),(y.2,y.1),hx,hy,h2,h1⟩

theorem cl_swap (A : Region α) : Cl (Swap A) = Swap (Cl A) := by
  apply eq_of_incl <;> intro p hp r s hr hs <;> exact hp s r hs hr

theorem star_swap (T U : Norm lo hi) (A B : Region α) :
    Star U T (Swap A) (Swap B) = Swap (Star T U A B) := by
  unfold Star
  rw [raw_swap,cl_swap]

theorem assoc_swap (T U : Norm lo hi) (h : Assoc T U) : Assoc U T := by
  intro A B C hA hB hC
  have he := h (Swap A) (Swap B) (Swap C) (swap_good hA) (swap_good hB) (swap_good hC)
  rw [star_swap U T,star_swap U T,star_swap U T,star_swap U T] at he
  have h' := congrArg Swap he
  rw [swap_invol,swap_invol] at h'
  exact h'

/-- The closed staircase, represented as an intersection of closed lower strips.
    Each `(r n,t n)` belongs; if r n increases strictly below a and t n tends
    decreasingly to b, every staircase point at abscissa at least a has height ≤ b. -/
def Stair (r t : Nat → α) : Region α :=
  fun p => ∀ n, p.1 ≤ r n ∨ p.2 ≤ t n

theorem stair_good (F : IntervalFacts lo hi) (r t : Nat → α) : Good lo (Stair r t) := by
  refine ⟨?_,?_,?_⟩
  · intro p q hp h1 h2 n
    rcases hp n with h | h
    · exact Or.inl (le_trans h1 h)
    · exact Or.inr (le_trans h2 h)
  · intro a
    exact ⟨fun n => Or.inl (F.bounds (r n)).1,fun n => Or.inr (F.bounds (t n)).1⟩
  · intro p hp n
    by_cases h : p.1 ≤ r n
    · exact Or.inl h
    · right
      apply Classical.byContradiction
      intro h'
      obtain ⟨u,hu,hup⟩ := F.dense _ _ (Std.not_le.mp h)
      obtain ⟨v,hv,hvp⟩ := F.dense _ _ (Std.not_le.mp h')
      rcases hp u v hup hvp n with h0 | h0
      · exact not_lt_of_ge h0 hu
      · exact not_lt_of_ge h0 hv

theorem stair_contains (r t : Nat → α)
    (hr : ∀ m n, m ≤ n → r m ≤ r n) (ht : ∀ m n, m ≤ n → t n ≤ t m)
    (n : Nat) : Stair r t (r n,t n) := by
  intro m
  rcases Nat.le_total n m with h | h
  · exact Or.inl (hr n m h)
  · exact Or.inr (ht m n h)

theorem stair_boundary {r t : Nat → α} {a b : α} (hr : ∀ n, r n < a) (ht : Lim t b)
    {p : α × α} (hp : Stair r t p) (hpa : a ≤ p.1) : p.2 ≤ b := by
  apply le_limit_tail ht 0
  intro n _
  rcases hp n with h | h
  · exact False.elim (not_lt_of_ge (le_trans hpa h) (hr n))
  · exact h

/-- The crossed-jump obstruction; all inputs, strip boundaries, and witnesses
    belong to the same closed-lower-set semantics as the sufficiency theorem. -/
theorem crossed_gap_nonassoc (F : IntervalFacts lo hi) (T U : Norm lo hi)
    (a w ell b c d : α)
    (hL : ell < T.op a w) (hL' : ∀ x, x < a → T.op x w ≤ ell)
    (hb : b < hi) (hR : U.op b c < d) (hR' : ∀ t, b < t → d ≤ U.op t c) : ¬ Assoc T U := by
  intro hassoc
  have ha : lo < a := by
    apply Classical.byContradiction
    intro hn
    have he := le_antisymm (Std.not_lt.mp hn) (F.bounds a).1
    rw [he,T.zero] at hL
    exact not_lt_of_ge (F.bounds ell).1 hL
  obtain ⟨rs,hrs,hrmono,hrlim⟩ := F.below a ha
  obtain ⟨ts,hts,htmono,htlim⟩ := F.above b hb
  let K := Stair rs ts
  let G := Rect lo hi c
  let H := Rect lo w hi
  have hKG : Star T U K G (a,d) := by
    intro x y hx hy
    obtain ⟨N,hN⟩ := hrlim.1 x hx
    refine ⟨(rs N,ts N),(hi,c),stair_contains rs ts hrmono htmono N,
      Or.inr (Or.inr ⟨le_refl _,le_refl _⟩),?_,?_⟩
    · change x ≤ T.op (rs N) hi
      rw [T.comm, T.unit]
      exact le_of_lt (hN N (Nat.le_refl _))
    · exact le_trans (le_of_lt hy) (hR' _ (hts N))
  have hlhs : Star T U (Star T U K G) H (T.op a w,d) := by
    apply cl_ext (raw_lower T U _ _)
    refine ⟨(a,d),(w,hi),hKG,Or.inr (Or.inr ⟨le_refl _,le_refl _⟩),le_refl _,?_⟩
    change d ≤ U.op d hi
    rw [U.comm,U.unit]
    exact le_refl _
  have he := hassoc K G H (stair_good F rs ts) (rect_good F hi c) (rect_good F w hi)
  have hrhs : Star T U K (Star T U G H) (T.op a w,d) := he ▸ hlhs
  have hGH : Star T U G H = Rect lo w c := by
    change Star T U (Rect lo hi c) (Rect lo w hi) = _
    rw [star_rect F, T.unit, U.comm c hi, U.unit]
  rw [hGH] at hrhs
  obtain ⟨x,hx1,hx2⟩ := F.dense _ _ hL
  obtain ⟨y,hy1,hy2⟩ := F.dense _ _ hR
  obtain ⟨p,q,hp,hq,hp1,hp2⟩ := hrhs x y hx2 hy2
  have hxlo : lo < x := lt_of_le_of_lt (F.bounds ell).1 hx1
  have hylo : lo < y := lt_of_le_of_lt (F.bounds (U.op b c)).1 hy1
  have hq' : q.1 ≤ w ∧ q.2 ≤ c := by
    rcases hq with h | h | h
    · rw [h,T.comm p.1 lo,T.zero] at hp1
      exact False.elim (not_lt_of_ge hp1 hxlo)
    · rw [h,U.comm p.2 lo,U.zero] at hp2
      exact False.elim (not_lt_of_ge hp2 hylo)
    · exact h
  by_cases hpa : p.1 < a
  · exact not_lt_of_ge (le_trans (le_trans hp1 (T.mono (le_refl _) hq'.1)) (hL' _ hpa)) hx1
  · have hpb := stair_boundary hrs htlim hp (Std.not_lt.mp hpa)
    exact not_lt_of_ge (le_trans hp2 (U.mono hpb hq'.2)) hy1

theorem not_left_gap (T : Norm lo hi) (h : ¬ Left T) :
    ∃ a w ell, ell < T.op a w ∧ ∀ x, x < a → T.op x w ≤ ell := by
  classical
  unfold Left at h
  obtain ⟨a,ha⟩ := Classical.not_forall.mp h
  obtain ⟨w,hw⟩ := Classical.not_forall.mp ha
  obtain ⟨ell,hell⟩ := Classical.not_forall.mp hw
  obtain ⟨h1,h2⟩ := Classical.not_imp.mp hell
  refine ⟨a,w,ell,h1,?_⟩
  intro x hx
  apply Classical.byContradiction
  intro hn
  exact h2 ⟨x,hx,Std.not_le.mp hn⟩

theorem not_right_gap (U : Norm lo hi) (h : ¬ Right U) :
    ∃ b c d, b < hi ∧ U.op b c < d ∧ ∀ t, b < t → d ≤ U.op t c := by
  classical
  unfold Right at h
  obtain ⟨b,hb⟩ := Classical.not_forall.mp h
  obtain ⟨c,hc⟩ := Classical.not_forall.mp hb
  obtain ⟨d,hd⟩ := Classical.not_forall.mp hc
  obtain ⟨h1,h'⟩ := Classical.not_imp.mp hd
  obtain ⟨h2,h3⟩ := Classical.not_imp.mp h'
  refine ⟨b,c,d,h1,h2,?_⟩
  intro t ht
  apply Classical.byContradiction
  intro hn
  exact h3 ⟨t,ht,Std.not_le.mp hn⟩

theorem assoc_imp_cross (F : IntervalFacts lo hi) (T U : Norm lo hi) (h : Assoc T U) :
    Left T ∨ Right U := by
  by_cases hT : Left T
  · exact Or.inl hT
  · right
    apply Classical.byContradiction
    intro hU
    obtain ⟨a,w,ell,h1,h2⟩ := not_left_gap T hT
    obtain ⟨b,c,d,h3,h4,h5⟩ := not_right_gap U hU
    exact crossed_gap_nonassoc F T U a w ell b c d h1 h2 h3 h4 h5 h

/-- Complete classification for the abstract interval model. -/
theorem assoc_iff (F : IntervalFacts lo hi) (T U : Norm lo hi) :
    Assoc T U ↔ (Left T ∨ Right U) ∧ (Left U ∨ Right T) := by
  constructor
  · intro h
    exact ⟨assoc_imp_cross F T U h,assoc_imp_cross F U T (assoc_swap T U h)⟩
  · intro h
    rcases h.1 with hT | hU
    · rcases h.2 with hU | hT'
      · exact assoc_both_left F T U hT hU
      · exact assoc_cont_first F T U hT hT'
    · rcases h.2 with hU' | hT
      · exact assoc_swap U T (assoc_cont_first F U T hU' hU)
      · exact assoc_both_right F T U hT hU

/-- Equivalent four-case formulation, with two one-sided conditions expressing
    ordinary scalar continuity on the real unit interval. -/
theorem assoc_four_cases (F : IntervalFacts lo hi) (T U : Norm lo hi) :
    Assoc T U ↔ (Left T ∧ Left U) ∨ (Right T ∧ Right U) ∨
      (Left T ∧ Right T) ∨ (Left U ∧ Right U) := by
  rw [assoc_iff F]
  constructor
  · intro h
    rcases h.1 with h1 | h1 <;> rcases h.2 with h2 | h2
    · exact Or.inl ⟨h1,h2⟩
    · exact Or.inr (Or.inr (Or.inl ⟨h1,h2⟩))
    · exact Or.inr (Or.inr (Or.inr ⟨h2,h1⟩))
    · exact Or.inr (Or.inl ⟨h2,h1⟩)
  · intro h
    rcases h with h | h | h | h
    · exact ⟨Or.inl h.1,Or.inl h.2⟩
    · exact ⟨Or.inr h.2,Or.inr h.1⟩
    · exact ⟨Or.inl h.1,Or.inr h.2⟩
    · exact ⟨Or.inr h.2,Or.inl h.1⟩

#print axioms PairInduced28.assoc_both_left
#print axioms PairInduced28.assoc_both_right
#print axioms PairInduced28.horizontal_fiber
#print axioms PairInduced28.assoc_cont_first
#print axioms PairInduced28.crossed_gap_nonassoc
#print axioms PairInduced28.assoc_iff
#print axioms PairInduced28.assoc_four_cases

end PairInduced28
