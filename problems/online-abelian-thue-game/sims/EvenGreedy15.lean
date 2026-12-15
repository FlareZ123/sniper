import Std

namespace EvenGreedy15

variable {α : Type} [BEq α] [LawfulBEq α]

/-- The factor spanning an insertion gap, after insertion, is an abelian square. -/
def Witness (p : Nat) (L R : List α) (x : α) : Prop :=
  ∃ U V : List α, U ≠ [] ∧ U.length ≤ p ∧ U.Perm V ∧ L ++ [x] ++ R = U ++ V

/-- Literal safe-word predicate: no contiguous abelian square with half-length ≤ p. -/
def Safe (p : Nat) (w : List α) : Prop :=
  ∀ a U V b : List α, w = a ++ U ++ V ++ b → U.Perm V → U.length ≤ p → U = []

omit [BEq α] [LawfulBEq α] in
theorem no_two_exclusive (p : Nat) (L R : List α) (x a b : α)
    (ha : a ∈ L) (har : a ∉ R) (hb : b ∈ R) (hbl : b ∉ L) :
    ¬ Witness p L R x := by
  rintro ⟨U, V, _, _, hperm, heq⟩
  have hauv : a ∈ U ++ V := by
    rw [← heq]
    simp [ha]
  have hbuv : b ∈ U ++ V := by
    rw [← heq]
    simp [hb]
  have hav : a ∈ V := by
    rcases List.mem_append.mp hauv with hu | hv
    · exact hperm.mem_iff.mp hu
    · exact hv
  have hbu : b ∈ U := by
    rcases List.mem_append.mp hbuv with hu | hv
    · exact hu
    · exact hperm.mem_iff.mpr hv
  by_cases h : U.length ≤ L.length
  · have ht : (L ++ ([x] ++ R)).take U.length = U := by
      rw [← List.append_assoc, heq, List.take_left]
    rw [List.take_append_of_le_length h] at ht
    exact hbl (List.take_subset U.length L (ht.symm ▸ hbu))
  · have hd : ((L ++ [x]) ++ R).drop U.length = V := by
      rw [heq, List.drop_left]
    rw [List.drop_append] at hd
    have hl : U.length ≥ (L ++ [x]).length := by simp; omega
    have hz : (L ++ [x]).drop U.length = [] := by
      apply List.drop_eq_nil_of_le
      exact hl
    rw [hz, List.nil_append] at hd
    exact har (List.drop_subset (U.length - (L ++ [x]).length) R (hd.symm ▸ hav))

/-- The pre-insertion count of every noninserted color in a witness is even. -/
theorem noninserted_even (p : Nat) (L R : List α) (x c : α)
    (hcx : c ≠ x) (h : Witness p L R x) :
    (L.count c + R.count c) % 2 = 0 := by
  obtain ⟨U, V, _, _, hp, heq⟩ := h
  have hcount := congrArg (List.count c) heq
  have hsame := hp.count_eq c
  simp [List.count_append, Ne.symm hcx] at hcount
  omega

/-- If each side contains a color at most once, even total count forces matched membership. -/
theorem singleton_even_mem (L R : List α) (c : α)
    (hl : L.count c ≤ 1) (hr : R.count c ≤ 1)
    (he : (L.count c + R.count c) % 2 = 0) :
    c ∈ L ↔ c ∈ R := by
  rw [← List.count_pos_iff, ← List.count_pos_iff]
  omega

/-- At saturation the two short exclusive witnesses force the common runs
    to be permutation-equivalent. The conditions say exactly that the first
    short witness includes all of L0, its right part lies in R0, and every
    common color is simple in both of its parts (and symmetrically). -/
theorem common_runs_perm (p : Nat) (C : α → Prop)
    (L0 R0 LA RA LB RB : List α) (x y : α)
    (hL0 : L0.Nodup) (hR0 : R0.Nodup)
    (hLc : ∀ c ∈ L0, C c) (hRc : ∀ c ∈ R0, C c)
    (hx : ¬ C x) (hy : ¬ C y)
    (hA : Witness p LA RA x) (hB : Witness p LB RB y)
    (hLA : L0 ⊆ LA) (hRA : RA ⊆ R0)
    (hRB : R0 ⊆ RB) (hLB : LB ⊆ L0)
    (hAcount : ∀ c, C c → LA.count c ≤ 1 ∧ RA.count c ≤ 1)
    (hBcount : ∀ c, C c → LB.count c ≤ 1 ∧ RB.count c ≤ 1) :
    L0.Perm R0 := by
  apply (List.perm_ext_iff_of_nodup hL0 hR0).mpr
  intro c
  constructor
  · intro hc
    have hcc := hLc c hc
    have hcx : c ≠ x := fun he => hx (he ▸ hcc)
    have he := noninserted_even p LA RA x c hcx hA
    have hs := singleton_even_mem LA RA c (hAcount c hcc).1 (hAcount c hcc).2 he
    exact hRA (hs.mp (hLA hc))
  · intro hc
    have hcc := hRc c hc
    have hcy : c ≠ y := fun he => hy (he ▸ hcc)
    have he := noninserted_even p LB RB y c hcy hB
    have hs := singleton_even_mem LB RB c (hBcount c hcc).1 (hBcount c hcc).2 he
    exact hLB (hs.mpr (hRB hc))

omit [BEq α] [LawfulBEq α] in
/-- Equal nonempty common runs would be an already-present forbidden factor. -/
theorem common_runs_empty (p : Nat) (w a L0 R0 b : List α)
    (hs : Safe p w) (hw : w = a ++ L0 ++ R0 ++ b)
    (hp : L0.Perm R0) (hlen : L0.length ≤ p) : L0 = [] ∧ R0 = [] := by
  have h0 := hs a L0 R0 b hw hp hlen
  have hr := hp.length_eq
  rw [h0] at hr
  exact ⟨h0, List.length_eq_zero_iff.mp hr.symm⟩

/-- Any two singleton-parity witnesses inside a common count-one chain
    must designate the same color. This is the simple-suffix/prefix step. -/
theorem simple_chain_unique (C : α → Prop) (P Q W : List α) (x y : α)
    (hx : C x) (hy : C y)
    (hPW : P.Sublist W) (hQW : Q.Sublist W)
    (hchain : P.Sublist Q ∨ Q.Sublist P)
    (hxs : W.count x ≤ 1) (hys : W.count y ≤ 1)
    (hp : ∀ c, C c → (P.count c) % 2 = (if c == x then 1 else 0))
    (hq : ∀ c, C c → (Q.count c) % 2 = (if c == y then 1 else 0)) : x = y := by
  by_cases hne : x = y
  · exact hne
  exfalso
  have hnrev : y ≠ x := Ne.symm hne
  have hp1 := hp x hx
  have hq1 := hq y hy
  have hp0 := hp y hy
  have hq0 := hq x hx
  simp [hne, hnrev] at hp1 hq1 hp0 hq0
  rcases hchain with h | h
  · have hle := h.count_le x
    have hle' := hQW.count_le x
    omega
  · have hle := h.count_le y
    have hle' := hPW.count_le y
    omega

/-- For prefixes in the long-witness case the fixed insertion color t
    appears in both parity patterns; ignoring it gives the same uniqueness. -/
theorem long_simple_unique (C : α → Prop) (P Q W : List α) (t x y : α)
    (hx : C x) (hy : C y) (hxt : x ≠ t) (hyt : y ≠ t)
    (hPW : P.Sublist W) (hQW : Q.Sublist W)
    (hchain : P.Sublist Q ∨ Q.Sublist P)
    (hxs : W.count x ≤ 1) (hys : W.count y ≤ 1)
    (hp : ∀ c, C c → c ≠ t → (P.count c) % 2 = (if c == x then 1 else 0))
    (hq : ∀ c, C c → c ≠ t → (Q.count c) % 2 = (if c == y then 1 else 0)) : x = y := by
  exact simple_chain_unique (fun c => C c ∧ c ≠ t) P Q W x y ⟨hx,hxt⟩ ⟨hy,hyt⟩
    hPW hQW hchain hxs hys (fun c hc => hp c hc.1 hc.2) (fun c hc => hq c hc.1 hc.2)

/-- Arithmetic equality conditions of the two extremal witnesses. -/
theorem saturation_counts (p f a b s hA hB l r : Nat)
    (_hsa : s ≤ a) (_hsb : s ≤ b)
    (haa : a ≤ hA) (hbb : b ≤ hB) (hAp : hA ≤ p) (hBp : hB ≤ p)
    (hf : f ≤ a + b - s) (hsum : f ≤ l + r + s)
    (hl : l ≤ hA - a + 3) (hr : r ≤ hB - b + 3)
    (heq : f = p + 3) :
    f = a + b - s ∧ hA = p ∧ hB = p ∧ l = p - a + 3 ∧
      r = p - b + 3 ∧ f = l + r + s := by omega

/-- Saturation uses the full repeated-color budget and three simple exclusives. -/
theorem saturation_simple (p a e simples reps : Nat)
    (_ha : a ≤ p) (hs : simples ≤ 3) (hr : reps ≤ p - a)
    (he : e = p - a + 3) (hsum : e = simples + reps) :
    simples = 3 ∧ reps = p - a := by omega

/-- If the saturated witnesses have disjoint alphabets, their support sizes
    coincide and p is odd. Together with the list-level lemmas above, this
    is the exact numerical obstruction to saturation at even cap. -/
theorem disjoint_saturation_odd (p a b eA eB : Nat)
    (_ha : a ≤ p) (hb : b ≤ p) (hf : a+b = p+3)
    (hA : eA = a) (hB : eB = b)
    (heA : eA = p-a+3) (heB : eB = p-b+3) :
    a = b ∧ p % 2 = 1 := by omega


/-- Parity signature on a selected color class. -/
def SingletonParity (E : α → Prop) (L : List α) (x : α) : Prop :=
  ∀ c, E c → (L.count c) % 2 = (if c == x then 1 else 0)

/-- A witness's left reach has singleton parity on colors absent from its right reach. -/
theorem exclusive_left_parity (E : α → Prop) (p : Nat) (L R : List α) (x : α)
    (hr : ∀ c, E c → c ∉ R) (h : Witness p L R x) : SingletonParity E L x := by
  intro c hc
  obtain ⟨U, V, _, _, hp, heq⟩ := h
  have hcount := congrArg (List.count c) heq
  have hsame := hp.count_eq c
  have hz : R.count c = 0 := List.count_eq_zero.mpr (hr c hc)
  by_cases he : c = x
  · subst c
    simp [List.count_append, hz] at hcount
    simp
    omega
  · simp [List.count_append, hz, Ne.symm he] at hcount
    simp [he]
    omega

/-- Short witnesses are suffixes of Q. A long witness's complementary
    prefix lies in U and has singleton parity off the fixed color t. -/
theorem classify_witness (E : α → Prop) (U Q Lx : List α) (t x : α)
    (hL : Lx <:+ U ++ Q)
    (hwhole : SingletonParity E (U ++ Q) t)
    (hx : SingletonParity E Lx x) :
    x = t ∨ Lx <:+ Q ∨
      (∃ P, P <+: U ∧ SingletonParity (fun c => E c ∧ c ≠ t) P x) := by
  by_cases he : x = t
  · exact Or.inl he
  right
  rcases List.suffix_or_suffix_of_suffix hL (List.suffix_append U Q) with hs | hl
  · exact Or.inl hs
  right
  obtain ⟨P, hP⟩ := hL
  obtain ⟨T, hT⟩ := hl
  have heq : P ++ T = U := by
    rw [← hT, ← List.append_assoc] at hP
    exact List.append_cancel_right hP
  refine ⟨P, ⟨T, heq⟩, ?_⟩
  intro c hc
  have hW := hwhole c hc.1
  have hX := hx c hc.1
  rw [← hP, List.count_append] at hW
  simp [hc.2] at hW
  by_cases hec : c = x
  · subst c
    simp at hX ⊢
    omega
  · simp [hec] at hX ⊢
    omega

/-- The suffix chain can supply at most one simple color. -/
theorem short_unique (E : α → Prop) (Q : List α) (x y : α)
    (hx : E x) (hy : E y) (hxs : Q.count x ≤ 1) (hys : Q.count y ≤ 1)
    (hX : ∃ L, L <:+ Q ∧ SingletonParity E L x)
    (hY : ∃ L, L <:+ Q ∧ SingletonParity E L y) : x = y := by
  obtain ⟨P, hp, hpp⟩ := hX
  obtain ⟨R, hr, hrp⟩ := hY
  have hc := (List.suffix_or_suffix_of_suffix hp hr).imp List.IsSuffix.sublist List.IsSuffix.sublist
  exact simple_chain_unique E P R Q x y hx hy hp.sublist hr.sublist hc hxs hys hpp hrp

/-- The complementary prefix chain can supply at most one simple color other than t. -/
theorem long_unique (E : α → Prop) (U : List α) (t x y : α)
    (hx : E x) (hy : E y) (hxt : x ≠ t) (hyt : y ≠ t)
    (hxs : U.count x ≤ 1) (hys : U.count y ≤ 1)
    (hX : ∃ P, P <+: U ∧ SingletonParity (fun c => E c ∧ c ≠ t) P x)
    (hY : ∃ P, P <+: U ∧ SingletonParity (fun c => E c ∧ c ≠ t) P y) : x = y := by
  obtain ⟨P, hp, hpp⟩ := hX
  obtain ⟨R, hr, hrp⟩ := hY
  have hc := (List.prefix_or_prefix_of_prefix hp hr).imp List.IsPrefix.sublist List.IsPrefix.sublist
  exact simple_chain_unique (fun c => E c ∧ c ≠ t) P R U x y ⟨hx,hxt⟩ ⟨hy,hyt⟩
    hp.sublist hr.sublist hc hxs hys hpp hrp

omit [BEq α] [LawfulBEq α] in
/-- At most one color in each of two classes, plus t. Three distinct colors
    attaining the bound force t itself and a member of the short class. -/
theorem three_classes_saturate (S T : α → Prop) (t x y z : α)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hs : ∀ a b, S a → S b → a = b) (ht : ∀ a b, T a → T b → a = b)
    (hx : x = t ∨ S x ∨ T x) (hy : y = t ∨ S y ∨ T y)
    (hz : z = t ∨ S z ∨ T z) :
    (t = x ∨ t = y ∨ t = z) ∧ (S x ∨ S y ∨ S z) := by grind

omit [BEq α] [LawfulBEq α] in
/-- Four distinct colors cannot fit the three classes. -/
theorem four_classes_impossible (S T : α → Prop) (t x y z w : α)
    (hxy : x ≠ y) (hxz : x ≠ z) (hxw : x ≠ w)
    (hyz : y ≠ z) (hyw : y ≠ w) (hzw : z ≠ w)
    (hs : ∀ a b, S a → S b → a = b) (ht : ∀ a b, T a → T b → a = b)
    (hx : x = t ∨ S x ∨ T x) (hy : y = t ∨ S y ∨ T y)
    (hz : z = t ∨ S z ∨ T z) (hw : w = t ∨ S w ∨ T w) : False := by grind

/-- Simple blocked colors, with actual suffix witnesses; the right reach is
    explicitly absent of all E-colors. -/
def SimpleBlocked (E : α → Prop) (p : Nat) (U Q : List α) (x : α) : Prop :=
  E x ∧ U.count x ≤ 1 ∧ Q.count x ≤ 1 ∧
  ∃ L R, L <:+ U ++ Q ∧ (∀ c, E c → c ∉ R) ∧ Witness p L R x

def ShortBlocked (E : α → Prop) (p : Nat) (U Q : List α) (x : α) : Prop :=
  E x ∧ U.count x ≤ 1 ∧ Q.count x ≤ 1 ∧
  ∃ L R, L <:+ Q ∧ (∀ c, E c → c ∉ R) ∧ Witness p L R x

def LongClass (E : α → Prop) (U Q : List α) (t x : α) : Prop :=
  E x ∧ U.count x ≤ 1 ∧ Q.count x ≤ 1 ∧ x ≠ t ∧
  ∃ P, P <+: U ∧ SingletonParity (fun c => E c ∧ c ≠ t) P x

theorem actual_short_unique (E : α → Prop) (p : Nat) (U Q : List α) (x y : α)
    (hx : ShortBlocked E p U Q x) (hy : ShortBlocked E p U Q y) : x = y := by
  obtain ⟨hex, _, hcx, Lx, Rx, hlx, hrx, hwx⟩ := hx
  obtain ⟨hey, _, hcy, Ly, Ry, hly, hry, hwy⟩ := hy
  exact short_unique E Q x y hex hey hcx hcy
    ⟨Lx, hlx, exclusive_left_parity E p Lx Rx x hrx hwx⟩
    ⟨Ly, hly, exclusive_left_parity E p Ly Ry y hry hwy⟩

theorem actual_long_unique (E : α → Prop) (U Q : List α) (t x y : α)
    (hx : LongClass E U Q t x) (hy : LongClass E U Q t y) : x = y := by
  exact long_unique E U t x y hx.1 hy.1 hx.2.2.2.1 hy.2.2.2.1
    hx.2.1 hy.2.1 hx.2.2.2.2 hy.2.2.2.2

theorem actual_classify (E : α → Prop) (p : Nat) (U Q : List α) (t x : α)
    (hwhole : SingletonParity E (U ++ Q) t) (hx : SimpleBlocked E p U Q x) :
    x = t ∨ ShortBlocked E p U Q x ∨ LongClass E U Q t x := by
  obtain ⟨he, hu, hq, L, R, hL, hR, hW⟩ := hx
  by_cases hxt : x = t
  · exact Or.inl hxt
  have h := classify_witness E U Q L t x hL hwhole
    (exclusive_left_parity E p L R x hR hW)
  rcases h with heq | hs | hl
  · exact False.elim (hxt heq)
  · exact Or.inr (Or.inl ⟨he, hu, hq, L, R, hs, hR, hW⟩)
  · exact Or.inr (Or.inr ⟨he, hu, hq, hxt, hl⟩)

/-- The saturation condition really forces a short *square witness*, not
    merely a parity vector from a possibly unrelated suffix. -/
theorem three_simple_actual (E : α → Prop) (p : Nat) (U Q : List α) (t x y z : α)
    (hwhole : SingletonParity E (U ++ Q) t)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hx : SimpleBlocked E p U Q x) (hy : SimpleBlocked E p U Q y)
    (hz : SimpleBlocked E p U Q z) :
    (t = x ∨ t = y ∨ t = z) ∧
      (ShortBlocked E p U Q x ∨ ShortBlocked E p U Q y ∨ ShortBlocked E p U Q z) := by
  exact three_classes_saturate (ShortBlocked E p U Q) (LongClass E U Q t) t x y z hxy hxz hyz
    (fun a b => actual_short_unique E p U Q a b)
    (fun a b => actual_long_unique E U Q t a b)
    (actual_classify E p U Q t x hwhole hx)
    (actual_classify E p U Q t y hwhole hy)
    (actual_classify E p U Q t z hwhole hz)

/-- No fourth simple blocked color is possible with these exact list witnesses. -/
theorem four_simple_actual (E : α → Prop) (p : Nat) (U Q : List α) (t x y z w : α)
    (hwhole : SingletonParity E (U ++ Q) t)
    (hxy : x ≠ y) (hxz : x ≠ z) (hxw : x ≠ w)
    (hyz : y ≠ z) (hyw : y ≠ w) (hzw : z ≠ w)
    (hx : SimpleBlocked E p U Q x) (hy : SimpleBlocked E p U Q y)
    (hz : SimpleBlocked E p U Q z) (hw : SimpleBlocked E p U Q w) : False := by
  exact four_classes_impossible (ShortBlocked E p U Q) (LongClass E U Q t) t x y z w
    hxy hxz hxw hyz hyw hzw
    (fun a b => actual_short_unique E p U Q a b)
    (fun a b => actual_long_unique E U Q t a b)
    (actual_classify E p U Q t x hwhole hx)
    (actual_classify E p U Q t y hwhole hy)
    (actual_classify E p U Q t z hwhole hz)
    (actual_classify E p U Q t w hwhole hw)

omit [BEq α] [LawfulBEq α] in
/-- If the neighboring letters are exclusive to opposite sides, a witness
    crossing the gap with nonempty reaches on both sides is impossible. -/
theorem gap_one_sided (p : Nat) (L R Lx Rx : List α) (x a b : α)
    (ha : [a] <:+ L) (hb : [b] <+: R) (har : a ∉ R) (hbl : b ∉ L)
    (hL : Lx <:+ L) (hR : Rx <+: R) (hW : Witness p Lx Rx x) :
    Lx = [] ∨ Rx = [] := by
  by_cases hle : Lx = []
  · exact Or.inl hle
  by_cases hre : Rx = []
  · exact Or.inr hre
  have h1 : [a].length ≤ Lx.length := by
    have hl := List.length_pos_iff.mpr hle
    simp
    omega
  have h2 : [b].length ≤ Rx.length := by
    have hr := List.length_pos_iff.mpr hre
    simp
    omega
  have has := (List.suffix_of_suffix_length_le ha hL h1).subset
  have hbs := (List.prefix_of_prefix_length_le hb hR h2).subset
  exact False.elim (no_two_exclusive p Lx Rx x a b
    (has (by simp)) (fun h => har (hR.subset h))
    (hbs (by simp)) (fun h => hbl (hL.subset h)) hW)

/-- Complete numerical conclusion once the saturated common runs have been
    eliminated and the blocked alphabets are disjoint. -/
theorem even_bound (p f a b s hA hB l r : Nat)
    (hp : p % 2 = 0)
    (hsa : s ≤ a) (hsb : s ≤ b)
    (haa : a ≤ hA) (hbb : b ≤ hB) (hAp : hA ≤ p) (hBp : hB ≤ p)
    (hf : f ≤ a + b - s) (hsum : f ≤ l + r + s)
    (hl : l ≤ hA - a + 3) (hr : r ≤ hB - b + 3)
    (hdisjoint : f = p + 3 → s = 0)
    (hlA : l ≤ a - s) (hrB : r ≤ b - s) : f ≤ p + 2 := by
  have hupper : f ≤ p+3 := by omega
  by_cases he : f = p + 3
  · have hs := hdisjoint he
    obtain ⟨hf', hA, hB, hl', hr', hsum'⟩ :=
      saturation_counts p f a b s hA hB l r hsa hsb haa hbb hAp hBp hf hsum hl hr he
    omega
  · omega

/-- Exact cap-two lower witness (the four possible insertions at aba|cdc). -/
theorem capTwo_examples :
    Witness 2 ([0] : List Nat) [] 0 ∧
    Witness 2 ([0,1,0] : List Nat) [] 1 ∧
    Witness 2 ([] : List Nat) [2] 2 ∧
    Witness 2 ([] : List Nat) [2,3,2] 3 := by
  refine ⟨⟨[0],[0],by decide,by decide,by decide,by decide⟩,
          ⟨[0,1],[0,1],by decide,by decide,by decide,by decide⟩,
          ⟨[2],[2],by decide,by decide,by decide,by decide⟩,
          ⟨[3,2],[3,2],by decide,by decide,by decide,by decide⟩⟩

end EvenGreedy15

#print axioms EvenGreedy15.no_two_exclusive
#print axioms EvenGreedy15.noninserted_even
#print axioms EvenGreedy15.singleton_even_mem
#print axioms EvenGreedy15.common_runs_perm
#print axioms EvenGreedy15.common_runs_empty
#print axioms EvenGreedy15.simple_chain_unique
#print axioms EvenGreedy15.long_simple_unique
#print axioms EvenGreedy15.saturation_counts
#print axioms EvenGreedy15.saturation_simple
#print axioms EvenGreedy15.disjoint_saturation_odd
#print axioms EvenGreedy15.exclusive_left_parity
#print axioms EvenGreedy15.classify_witness
#print axioms EvenGreedy15.short_unique
#print axioms EvenGreedy15.long_unique
#print axioms EvenGreedy15.three_classes_saturate
#print axioms EvenGreedy15.four_classes_impossible
#print axioms EvenGreedy15.even_bound
#print axioms EvenGreedy15.capTwo_examples

#print axioms EvenGreedy15.actual_short_unique
#print axioms EvenGreedy15.actual_long_unique
#print axioms EvenGreedy15.actual_classify
#print axioms EvenGreedy15.three_simple_actual
#print axioms EvenGreedy15.four_simple_actual
#print axioms EvenGreedy15.gap_one_sided
