import Std

set_option linter.unusedSectionVars false

namespace Shadow54

-- Pascal coefficients on Nat. The literal source's negative-top convention
-- is handled separately, not by truncated natural subtraction.
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => choose n k + choose n (k + 1)

theorem choose_one (n : Nat) : choose n 1 = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [choose, ih, Nat.add_comm]

theorem choose_zero_of_lt {n k : Nat} (h : n < k) : choose n k = 0 := by
  induction n generalizing k with
  | zero => cases k <;> simp_all [choose]
  | succ n ih =>
    cases k with
    | zero => omega
    | succ k => simp [choose, ih (by omega : n < k), ih (by omega : n < k + 1)]

theorem choose_mono_top {a b k : Nat} (h : a ≤ b) : choose a k ≤ choose b k := by
  induction b generalizing a k with
  | zero =>
    have ha : a = 0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases hab : a = b + 1
    · subst a; exact Nat.le_refl _
    · cases k with
      | zero => simp [choose]
      | succ k =>
        have h₁ := ih (a := a) (k := k+1) (by omega)
        simp only [choose]
        omega

-- N is the number of possible last elements of a common-core star.
def shadowCount : Nat → Nat → Nat → Nat
  | _, 0, _ => 0
  | N, s+1, ell => choose (N-1) ell + shadowCount (N-1) s ell

theorem hockey_stick (N s ell : Nat) (hs : s ≤ N) :
    shadowCount N s ell + choose (N-s) (ell+1) = choose N (ell+1) := by
  induction s generalizing N with
  | zero => simp [shadowCount]
  | succ s ih =>
    cases N with
    | zero => omega
    | succ N =>
      have hi := ih N (by omega)
      have hsub : N+1-(s+1) = N-s := by omega
      simp only [shadowCount, Nat.add_sub_cancel, hsub, choose]
      omega

-- Enumerate every order-preserving k-subset of a list.
def combinations {α : Type} : List α → Nat → List (List α)
  | _, 0 => [[]]
  | [], _+1 => []
  | x::xs, k+1 => (combinations xs k).map (fun ys => x::ys) ++ combinations xs (k+1)

theorem combinations_length {α : Type} (xs : List α) (k : Nat) :
    (combinations xs k).length = choose xs.length k := by
  induction xs generalizing k with
  | nil => cases k <;> rfl
  | cons x xs ih => cases k <;> simp [combinations, choose, ih]

theorem combinations_sound {α : Type} {xs ys : List α} {k : Nat}
    (h : ys ∈ combinations xs k) : ys.Sublist xs ∧ ys.length = k := by
  induction xs generalizing ys k with
  | nil => cases k <;> simp_all [combinations]
  | cons x xs ih =>
    cases k with
    | zero => simp [combinations] at h; subst ys; simp
    | succ k =>
      simp only [combinations, List.mem_append, List.mem_map] at h
      rcases h with ⟨z,hz,rfl⟩ | h
      · have hh := ih hz
        exact ⟨hh.1.cons_cons x, by simp [hh.2]⟩
      · have hh := ih h
        exact ⟨hh.1.cons x, hh.2⟩

theorem combinations_complete {α : Type} {xs ys : List α} (h : ys.Sublist xs) :
    ys ∈ combinations xs ys.length := by
  induction h with
  | slnil => simp [combinations]
  | @cons l₁ l₂ a h ih =>
    cases l₁ with
    | nil => simp [combinations]
    | cons x xs =>
      simp only [List.length_cons, combinations, List.mem_append]
      exact Or.inr ih
  | @cons_cons l₁ l₂ a h ih =>
    simp only [List.length_cons, combinations, List.mem_append, List.mem_map]
    exact Or.inl ⟨l₁,ih,rfl⟩

theorem nodup_map_on {α β : Type} (xs : List α) (f : α → β) (h : xs.Nodup)
    (hinj : ∀ a ∈ xs, ∀ b ∈ xs, f a = f b → a = b) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.nodup_cons] at h
    simp only [List.map_cons, List.nodup_cons, List.mem_map]
    constructor
    · rintro ⟨a,ha,he⟩
      have hax := hinj a (by simp [ha]) x (by simp) he
      exact h.1 (hax ▸ ha)
    · exact ih h.2 (fun a ha b hb => hinj a (by simp [ha]) b (by simp [hb]))

theorem combinations_nodup {α : Type} (xs : List α) (k : Nat) (h : xs.Nodup) :
    (combinations xs k).Nodup := by
  induction xs generalizing k with
  | nil => cases k <;> simp [combinations]
  | cons x xs ih =>
    rw [List.nodup_cons] at h
    cases k with
    | zero => simp [combinations]
    | succ k =>
      simp only [combinations, List.nodup_append]
      refine ⟨nodup_map_on _ _ (ih _ h.2) (by simp), ih _ h.2, ?_⟩
      intro a ha b hb he
      rcases List.mem_map.mp ha with ⟨y,hy,rfl⟩
      have hs := (combinations_sound hb).1
      have hx : x ∈ b := by rw [← he]; simp
      exact h.1 (hs.subset hx)

section FiniteSet
variable {α : Type} [DecidableEq α]

-- A sublist of a duplicate-free ground list is the canonical representative
-- of its member set.
theorem canonical_filter {G B : List α} (h : B.Sublist G) (hg : G.Nodup) :
    G.filter (fun x => decide (x ∈ B)) = B := by
  induction h with
  | slnil => rfl
  | @cons B G a h ih =>
    rw [List.nodup_cons] at hg
    have ha : a ∉ B := fun ha => hg.1 (h.subset ha)
    simp [ha, ih hg.2]
  | @cons_cons B G a h ih =>
    rw [List.nodup_cons] at hg
    have he : G.filter (fun x => decide (x ∈ a::B)) = G.filter (fun x => decide (x ∈ B)) := by
      apply List.filter_congr
      intro x hx
      have hne : x ≠ a := fun e => hg.1 (e ▸ hx)
      simp [hne]
    have hh : decide (a ∈ a :: B) = true := by simp
    rw [List.filter_cons, hh]
    change a :: G.filter (fun x => decide (x ∈ a::B)) = a :: B
    rw [he, ih hg.2]

theorem canonical_eq {G B C : List α} (hg : G.Nodup) (hb : B.Sublist G) (hc : C.Sublist G)
    (hm : ∀ x, x ∈ B ↔ x ∈ C) : B = C := by
  rw [← canonical_filter hb hg, ← canonical_filter hc hg]
  apply List.filter_congr
  intro x hx
  simp [hm x]

theorem canonical_subset_sublist {G B C : List α} (hg : G.Nodup)
    (hb : B.Sublist G) (hc : C.Sublist G) (hbc : B ⊆ C) : B.Sublist C := by
  have h : C.filter (fun x => decide (x ∈ B)) = B := by
    rw [← canonical_filter hc hg, List.filter_filter, ← canonical_filter hb hg]
    apply List.filter_congr
    intro x hx
    by_cases hxB : x ∈ B
    · simp [hxB, hbc hxB, hx]
    · simp [hxB]
  rw [← h]
  exact List.filter_sublist

theorem distinct_same_size_blocker {G B C : List α} (hg : G.Nodup)
    (hb : B.Sublist G) (hc : C.Sublist G) (hsize : B.length = C.length) (hne : B ≠ C) :
    ∃ x ∈ B, x ∉ C := by
  classical
  by_cases h : ∃ x ∈ B, x ∉ C
  · exact h
  · exfalso
    have hsub : B ⊆ C := by
      intro x hx
      by_cases hc' : x ∈ C
      · exact hc'
      · exact False.elim (h ⟨x,hx,hc'⟩)
    exact hne ((canonical_subset_sublist hg hb hc hsub).eq_of_length hsize)

theorem blockers_exist (B : List α) (prev : List (List α))
    (h : ∀ C ∈ prev, ∃ x ∈ C, x ∉ B) :
    ∃ blocked : List α, blocked.length ≤ prev.length ∧
      ∀ C ∈ prev, ∃ x ∈ C, x ∈ blocked ∧ x ∉ B := by
  induction prev with
  | nil => exact ⟨[], by simp, by simp⟩
  | cons C prev ih =>
    obtain ⟨x,hx,hxb⟩ := h C (by simp)
    obtain ⟨blocked,hbl,hp⟩ := ih (fun D hd => h D (by simp [hd]))
    refine ⟨x::blocked, by simp; omega, ?_⟩
    intro D hd
    rcases List.mem_cons.mp hd with rfl | hd
    · exact ⟨x,hx,by simp,hxb⟩
    · obtain ⟨y,hy,hym,hyb⟩ := hp D hd
      exact ⟨y,hy,by simp [hym],hyb⟩

theorem filter_complement_length (G : List α) (p : α → Bool) :
    (G.filter p).length + (G.filter (fun x => !p x)).length = G.length := by
  induction G with
  | nil => rfl
  | cons x G ih => cases h : p x <;> simp [h] <;> omega

theorem filter_union_length (G : List α) (p q : α → Bool)
    (h : ∀ x ∈ G, p x = true → q x = false) :
    (G.filter (fun x => p x || q x)).length = (G.filter p).length + (G.filter q).length := by
  induction G with
  | nil => rfl
  | cons x G ih =>
    have ht := ih (fun y hy => h y (by simp [hy]))
    cases hp : p x <;> cases hq : q x <;> simp [hp,hq] <;> try omega
    have hh := h x (by simp) hp
    simp [hq] at hh

def extend (G B X : List α) : List α := G.filter (fun x => decide (x ∈ B) || decide (x ∈ X))

theorem extend_membership {G B X : List α} (hb : B.Sublist G) (hx : X.Sublist G) (a : α) :
    a ∈ extend G B X ↔ a ∈ B ∨ a ∈ X := by
  simp only [extend, List.mem_filter, Bool.or_eq_true, decide_eq_true_eq]
  constructor
  · exact And.right
  · intro h
    exact ⟨h.elim (fun h => hb.subset h) (fun h => hx.subset h),h⟩

theorem extend_length {G B X : List α} (hg : G.Nodup) (hb : B.Sublist G) (hx : X.Sublist G)
    (hd : ∀ x ∈ B, x ∉ X) : (extend G B X).length = B.length + X.length := by
  unfold extend
  rw [filter_union_length]
  · rw [canonical_filter hb hg, canonical_filter hx hg]
  · intro x hx hxb
    simpa using hd x (by simpa using hxb)

theorem extend_inj {G B X Y : List α} (hg : G.Nodup) (hb : B.Sublist G)
    (hx : X.Sublist G) (hy : Y.Sublist G) (hdx : ∀ x ∈ X, x ∉ B) (hdy : ∀ x ∈ Y, x ∉ B)
    (h : extend G B X = extend G B Y) : X = Y := by
  apply canonical_eq hg hx hy
  intro x
  constructor
  · intro hxm
    have he := (extend_membership hb hx x).2 (Or.inr hxm)
    rw [h] at he
    exact ((extend_membership hb hy x).1 he).resolve_left (hdx x hxm)
  · intro hym
    have he := (extend_membership hb hy x).2 (Or.inr hym)
    rw [← h] at he
    exact ((extend_membership hb hx x).1 he).resolve_left (hdy x hym)

-- A finite family of distinct same-degree d-sets has an actual disjoint
-- collection of extensions of degree d+ell, each assigned to its first
-- contained d-set. This lemma constructs one new family avoiding prev.
theorem one_family (G B : List α) (prev : List (List α)) (ell : Nat)
    (hg : G.Nodup) (hb : B.Sublist G)
    (h : ∀ C ∈ prev, ∃ x ∈ C, x ∉ B) :
    ∃ fam : List (List α), fam.Nodup ∧
      (∀ U ∈ fam, U.Sublist G ∧ U.length = B.length + ell ∧ B ⊆ U ∧
        ∀ C ∈ prev, ¬ C ⊆ U) ∧
      choose (G.length - B.length - prev.length) ell ≤ fam.length := by
  obtain ⟨blocked,hbl,hblocked⟩ := blockers_exist B prev h
  let p : α → Bool := fun x => decide (x ∈ B ∨ x ∈ blocked)
  let A := G.filter (fun x => !p x)
  have badSub : G.filter p ⊆ B ++ blocked := by
    intro x hx
    have hh := (List.mem_filter.mp hx).2
    simpa [p] using hh
  have badLen := (hg.sublist List.filter_sublist : (G.filter p).Nodup).length_le_of_subset badSub
  have hsum := filter_complement_length G p
  have hA : G.length - B.length - prev.length ≤ A.length := by
    simp only [List.length_append] at badLen
    change (G.filter p).length + A.length = G.length at hsum
    omega
  have hAsub : A.Sublist G := List.filter_sublist
  have hAnodup := hg.sublist hAsub
  have notAllowed : ∀ x ∈ A, x ∉ B ∧ x ∉ blocked := by
    intro x hx
    have hh := (List.mem_filter.mp hx).2
    simpa [p] using hh
  let opts := combinations A ell
  let fam := opts.map (extend G B)
  have optSub : ∀ X ∈ opts, X.Sublist A ∧ X.length = ell := fun X hX => combinations_sound hX
  have optDis : ∀ X ∈ opts, ∀ x ∈ X, x ∉ B := by
    intro X hX x hx
    exact (notAllowed x ((optSub X hX).1.subset hx)).1
  refine ⟨fam, ?_, ?_, ?_⟩
  · apply nodup_map_on
    · exact combinations_nodup A ell hAnodup
    · intro X hX Y hY he
      exact extend_inj hg hb ((optSub X hX).1.trans hAsub) ((optSub Y hY).1.trans hAsub) (optDis X hX) (optDis Y hY) he
  · intro U hU
    obtain ⟨X,hX,rfl⟩ := List.mem_map.mp hU
    have hx := (optSub X hX).1.trans hAsub
    refine ⟨List.filter_sublist, ?_, ?_, ?_⟩
    · rw [extend_length hg hb hx (fun x hxB hxX => optDis X hX x hxX hxB), (optSub X hX).2]
    · intro x hxb
      exact (extend_membership hb hx x).2 (Or.inl hxb)
    · intro C hC hCU
      obtain ⟨x,hxC,hxblocked,hxB⟩ := hblocked C hC
      have hm := (extend_membership hb hx x).1 (hCU hxC)
      rcases hm with hm | hm
      · exact hxB hm
      · exact (notAllowed x ((optSub X hX).1.subset hm)).2 hxblocked
  · change choose _ _ ≤ (opts.map _).length
    rw [List.length_map, combinations_length]
    exact choose_mono_top hA

-- Combine all families; the previous-list condition proves disjointness
-- without any assumption about overlaps among the original d-sets.
theorem build_families (G : List α) (d ell : Nat) (prev todo : List (List α))
    (hg : G.Nodup) (hd : d ≤ G.length)
    (hsets : ∀ B ∈ prev ++ todo, B.Sublist G ∧ B.length = d)
    (hn : (prev ++ todo).Nodup)
    (hsize : prev.length + todo.length ≤ G.length - d + 1) :
    ∃ fam : List (List α), fam.Nodup ∧
      (∀ U ∈ fam, U.Sublist G ∧ U.length = d + ell ∧
        (∃ B ∈ todo, B ⊆ U) ∧ (∀ C ∈ prev, ¬ C ⊆ U)) ∧
      shadowCount (G.length - d + 1 - prev.length) todo.length ell ≤ fam.length := by
  induction todo generalizing prev with
  | nil => exact ⟨[], by simp, by simp, by simp [shadowCount]⟩
  | cons B todo ih =>
    have hb := hsets B (by simp)
    have hp : ∀ C ∈ prev, ∃ x ∈ C, x ∉ B := by
      intro C hc
      have hh := hsets C (by simp [hc])
      have hn' := List.nodup_append.mp hn
      have hne := hn'.2.2 C hc B (by simp)
      exact distinct_same_size_blocker hg hh.1 hb.1 (hh.2.trans hb.2.symm) hne
    obtain ⟨first,hfirst,hfirstmem,hfirstlen⟩ := one_family G B prev ell hg hb.1 hp
    have hset' : ∀ C ∈ (B::prev) ++ todo, C.Sublist G ∧ C.length = d := by
      intro C hc
      apply hsets C
      simp only [List.cons_append, List.mem_cons, List.mem_append] at hc ⊢
      rcases hc with rfl | hc
      · exact Or.inr (Or.inl rfl)
      · rcases hc with hc | hc
        · exact Or.inl hc
        · exact Or.inr (Or.inr hc)
    have hn' : ((B::prev) ++ todo).Nodup := by
      simp only [List.cons_append, List.nodup_cons]
      have hn0 := List.nodup_append.mp hn
      have hn1 := List.nodup_cons.mp hn0.2.1
      refine ⟨?_, ?_⟩
      · intro hc
        rcases List.mem_append.mp hc with hc | hc
        · exact hn0.2.2 B hc B (by simp) rfl
        · exact hn1.1 hc
      · exact List.nodup_append.mpr ⟨hn0.1, hn1.2,
          fun C hc D hd => hn0.2.2 C hc D (by simp [hd])⟩
    have hs' : (B::prev).length + todo.length ≤ G.length - d + 1 := by
      simp only [List.length_cons] at hsize ⊢
      omega
    obtain ⟨rest,hrest,hrestmem,hrestlen⟩ := ih (B::prev) hset' hn' hs'
    refine ⟨first ++ rest, ?_, ?_, ?_⟩
    · apply List.nodup_append.mpr
      refine ⟨hfirst,hrest,?_⟩
      intro U hu V hv he
      have hh := hfirstmem U hu
      have hr := hrestmem V hv
      have hnot := hr.2.2.2 B (by simp)
      exact hnot (he ▸ hh.2.2.1)
    · intro U hu
      rcases List.mem_append.mp hu with hu | hu
      · obtain ⟨hU,hUl,hBU,havoid⟩ := hfirstmem U hu
        exact ⟨hU,by rw [hUl,hb.2],⟨B,by simp,hBU⟩,havoid⟩
      · obtain ⟨hU,hUl,⟨C,hC,hCU⟩,havoid⟩ := hrestmem U hu
        exact ⟨hU,hUl,⟨C,by simp [hC],hCU⟩,fun C hC => havoid C (by simp [hC])⟩
    · simp only [List.length_append, List.length_cons, shadowCount] at hrestlen ⊢
      have hidx : G.length - d + 1 - prev.length - 1 = G.length - d - prev.length := by omega
      have hidx' : G.length - d + 1 - (prev.length + 1) = G.length - d - prev.length := by omega
      rw [hidx] 
      rw [hidx'] at hrestlen
      rw [hb.2] at hfirstlen
      omega

-- Define the actual upper shadow of a family of d-sets, not just an
-- existential set of candidate witnesses.
def containsSet (B U : List α) : Bool := B.all (fun a => decide (a ∈ U))

theorem containsSet_iff (B U : List α) : containsSet B U = true ↔ B ⊆ U := by
  simp [containsSet, List.all_eq_true, List.subset_def]

def upperShadow (G : List α) (bases : List (List α)) (k : Nat) : List (List α) :=
  (combinations G k).filter (fun U => bases.any (fun B => containsSet B U))

-- Complete, all-orders, kernel-checked squarefree shadow bound. All actual
-- subsets are represented canonically by order-preserving sublists of G.
theorem squarefree_shadow (G : List α) (bases : List (List α)) (d ell : Nat)
    (hg : G.Nodup) (hd : d ≤ G.length)
    (hsets : ∀ B ∈ bases, B.Sublist G ∧ B.length = d)
    (hn : bases.Nodup) (hs : bases.length ≤ G.length-d+1) :
    choose (G.length-d+1) (ell+1) ≤
      (upperShadow G bases (d+ell)).length + choose (G.length-d+1-bases.length) (ell+1) := by
  obtain ⟨fam,hfam,hmem,hlen⟩ := build_families G d ell [] bases hg hd (by simpa using hsets)
    (by simpa using hn) (by simpa using hs)
  have sub : fam ⊆ upperShadow G bases (d+ell) := by
    intro U hU
    obtain ⟨hUsub,hUl,⟨B,hB,hBU⟩,havoid⟩ := hmem U hU
    apply List.mem_filter.mpr
    refine ⟨?_, ?_⟩
    · simpa [hUl] using combinations_complete hUsub
    · apply List.any_eq_true.mpr
      exact ⟨B,hB,(containsSet_iff B U).2 hBU⟩
  have hlen' := hfam.length_le_of_subset sub
  have hstick := hockey_stick (G.length-d+1) bases.length ell hs
  simp only [List.length_nil, Nat.sub_zero] at hlen
  omega

end FiniteSet

-- Exponent-vector multiplication and the ordered-blocker argument in
-- the non-squarefree monomial shadow lemma. The stars-and-bars count
-- is separate from this injectivity statement.
def mMul {α : Type} (u v : α → Nat) : α → Nat := fun x => u x + v x

def mDiv {α : Type} (u v : α → Nat) : Prop := ∀ x, u x ≤ v x

theorem monomial_blocker {α : Type} (u v w : α → Nat) (x : α)
    (h : w x < u x) (hz : v x = 0) : ¬ mDiv u (mMul w v) := by
  intro hdiv
  have hh := hdiv x
  simp [mMul,hz] at hh
  omega

theorem monomial_mul_inj {α : Type} (u v w : α → Nat) (h : mMul u v = mMul u w) : v = w := by
  funext x
  have hh := congrFun h x
  simp [mMul] at hh
  exact hh

theorem monomial_families_disjoint {α : Type} (u w v z : α → Nat) (x : α)
    (h : w x < u x) (hz : z x = 0) : mMul u v ≠ mMul w z := by
  intro he
  have hd : mDiv u (mMul u v) := fun y => by simp [mMul]
  rw [he] at hd
  exact monomial_blocker u z w x h hz hd

-- Integer-indexed binomial convention used literally in the paper.
def zchoose (a b : Int) : Int := if 0 ≤ a ∧ 0 ≤ b then Int.ofNat (choose a.toNat b.toNat) else 0

theorem zchoose_zero (a : Int) : zchoose a 0 = if 0 ≤ a then 1 else 0 := by
  unfold zchoose
  by_cases h : 0 ≤ a <;> simp [h,choose]

theorem zchoose_one (a : Int) : zchoose a 1 = max a 0 := by
  unfold zchoose
  by_cases h : 0 ≤ a
  · simp [h,choose_one,Int.toNat_of_nonneg h,Int.max_eq_left h]
  · simp [h,Int.max_eq_right (by omega : a ≤ 0)]

theorem zchoose_nat (a b : Nat) : zchoose (Int.ofNat a) (Int.ofNat b) = Int.ofNat (choose a b) := by
  simp [zchoose]

theorem zchoose_negative_top (a b : Int) (h : a < 0) : zchoose a b = 0 := by
  have hn : ¬ 0 ≤ a := by omega
  simp [zchoose,hn]

-- N = n-d+1; j=i-d+1. The source's literal correction is at j=1,
-- not j=0. Subtract the uniform coefficient so only its deficit remains.
def rawDeficit (N c j : Int) : Int := zchoose N j - zchoose (N-c) j

def printedDeficit (N c m j : Int) : Int := rawDeficit N c j - (if m ≤ c ∧ j = 1 then 1 else 0)

theorem printed_boundary_zero (N c m : Int) (hN : 0 ≤ N) : printedDeficit N c m 0 ≤ 0 ↔ c ≤ N := by
  unfold printedDeficit rawDeficit
  rw [zchoose_zero,zchoose_zero]
  simp [hN]
  omega

theorem printed_boundary_one (N c m b : Int) (hN : 0 ≤ N) (hc : c ≤ N) :
    printedDeficit N c m 1 ≤ b ↔ c ≤ b + (if m ≤ c then 1 else 0) := by
  unfold printedDeficit rawDeficit
  rw [zchoose_one,zchoose_one,Int.max_eq_left hN,Int.max_eq_left (by omega : 0 ≤ N-c)]
  simp
  by_cases h : m ≤ c <;> simp [h] <;> omega

theorem raw_boundary_one (N c b : Int) (hN : 0 ≤ N) (hc : c ≤ N) :
    rawDeficit N c 1 ≤ b ↔ c ≤ b := by
  unfold rawDeficit
  rw [zchoose_one,zchoose_one,Int.max_eq_left hN,Int.max_eq_left (by omega : 0 ≤ N-c)]
  omega

theorem repaired_boundary_one (N c b : Int) (hN : 0 ≤ N) :
    rawDeficit N (min c N) 1 ≤ b ↔ min c N ≤ b := by
  apply raw_boundary_one N (min c N) b hN
  omega

theorem forbidden_restriction_threshold (b c m : Nat) (h : b < c) : min c m ≤ b ↔ m ≤ b := by
  omega

#print axioms choose_zero_of_lt
#print axioms choose_mono_top
#print axioms hockey_stick
#print axioms combinations_length
#print axioms combinations_complete
#print axioms combinations_nodup
#print axioms canonical_filter
#print axioms distinct_same_size_blocker
#print axioms one_family
#print axioms build_families
#print axioms squarefree_shadow
#print axioms monomial_blocker
#print axioms monomial_mul_inj
#print axioms monomial_families_disjoint
#print axioms printed_boundary_zero
#print axioms printed_boundary_one
#print axioms raw_boundary_one
#print axioms repaired_boundary_one
#print axioms forbidden_restriction_threshold

end Shadow54
