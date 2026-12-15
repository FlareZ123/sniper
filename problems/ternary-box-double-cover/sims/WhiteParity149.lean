import Std

/-! Exact zero-or-two covering by all-pair ternary boxes implies odd
rainbow count for every triple of occurrences. Coordinates may be any
finite list of distinct naturals; words are functions on those indices.
No distinctness hypothesis on the word list is needed. -/
namespace WhiteParity149

abbrev Color := Fin 3
abbrev Word := Nat → Color

def rb (a b c : Color) : Bool := (a != b) && (a != c) && (b != c)
def rainbow (a b c : Word) (i : Nat) : Bool := rb (a i) (b i) (c i)
def nRainbow (I : List Nat) (a b c : Word) : Nat := I.countP (rainbow a b c)
def covers (I : List Nat) (w x : Word) : Bool := I.all (fun i => w i != x i)
def mult (I : List Nat) (T : List Word) (x : Word) : Nat :=
  T.countP (fun w => covers I w x)
def Exact (I : List Nat) (T : List Word) : Prop :=
  ∀ x : Word, mult I T x = 0 ∨ mult I T x = 2

def avoid2 (a b : Color) : Color :=
  if a != 0 && b != 0 then 0 else if a != 1 && b != 1 then 1 else 2

theorem avoid2_ok : ∀ a b : Color, avoid2 a b ≠ a ∧ avoid2 a b ≠ b := by decide

theorem nonrainbow_avoid : ∀ a b c : Color, rb a b c = false →
    ∃ x : Color, x ≠ a ∧ x ≠ b ∧ x ≠ c := by decide

theorem rb_ab : ∀ a b c : Color, rb a b c = true → a ≠ b := by decide
theorem rb_ac : ∀ a b c : Color, rb a b c = true → a ≠ c := by decide
theorem rb_bc : ∀ a b c : Color, rb a b c = true → b ≠ c := by decide
theorem rb_swap23 : ∀ a b c : Color, rb a b c = true → rb a c b = true := by decide
theorem rb_rotate : ∀ a b c : Color, rb a b c = true → rb b c a = true := by decide
theorem unique_third : ∀ a b c d : Color,
    rb a b c = true → rb a b d = true → c = d := by decide

def bit (b : Bool) : Nat := if b then 1 else 0

theorem rainbow_split_local : ∀ a b c d : Color,
    rb a b c = true →
    bit (rb a b d) + bit (rb a c d) + bit (rb b c d) = 1 := by decide

theorem covers_iff {I : List Nat} {w x : Word} :
    covers I w x = true ↔ ∀ i ∈ I, w i ≠ x i := by
  simp [covers, List.all_eq_true, bne_iff_ne]

theorem exact_perm {I : List Nat} {T U : List Word}
    (h : T.Perm U) (hex : Exact I T) : Exact I U := by
  intro x
  have he : mult I T x = mult I U x := h.countP_eq _
  rw [← he]
  exact hex x

theorem no_three {I : List Nat} {a b c : Word} {R : List Word}
    (hex : Exact I (a :: b :: c :: R)) (x : Word)
    (ha : covers I a x = true) (hb : covers I b x = true)
    (hc : covers I c x = true) : False := by
  have h := hex x
  simp [mult, ha, hb, hc] at h

-- A repeated projection cannot occur in an exact cover of >=3 occurrences.
theorem no_equal_last_two {I : List Nat} {a b c : Word} {R : List Word}
    (hex : Exact I (a :: b :: c :: R))
    (heq : ∀ i ∈ I, b i = c i) : False := by
  let x : Word := fun i => avoid2 (a i) (b i)
  apply no_three hex x
  · apply covers_iff.mpr
    intro i _
    exact (avoid2_ok (a i) (b i)).1.symm
  · apply covers_iff.mpr
    intro i _
    exact (avoid2_ok (a i) (b i)).2.symm
  · apply covers_iff.mpr
    intro i hi
    rw [← heq i hi]
    exact (avoid2_ok (a i) (b i)).2.symm

-- Exact coverage is preserved by slicing at any coordinate.
theorem cover_slice {I : List Nat} (hn : I.Nodup) {i : Nat} (hi : i ∈ I)
    (v : Color) (w x : Word) :
    covers I w (fun j => if j = i then v else x j) =
      ((w i != v) && covers (I.erase i) w x) := by
  apply Bool.eq_iff_iff.mpr
  rw [Bool.and_eq_true, bne_iff_ne, covers_iff, covers_iff]
  constructor
  · intro h
    refine ⟨?_, ?_⟩
    · simpa using h i hi
    · intro j hj
      have hjne : j ≠ i := by
        intro he
        subst j
        exact hn.not_mem_erase hj
      have h' := h j (List.erase_subset hj)
      simpa [hjne] using h'
  · intro h j hj
    by_cases hjne : j = i
    · subst j
      simpa using h.1
    · have h' := h.2 j ((List.mem_erase_of_ne hjne).mpr hj)
      simpa [hjne] using h'

theorem exact_slice {I : List Nat} (hn : I.Nodup) {i : Nat} (hi : i ∈ I)
    (v : Color) {T : List Word} (hex : Exact I T) :
    Exact (I.erase i) (T.filter (fun w => w i != v)) := by
  intro x
  have h := hex (fun j => if j = i then v else x j)
  have he : mult (I.erase i) (T.filter (fun w => w i != v)) x =
      mult I T (fun j => if j = i then v else x j) := by
    unfold mult
    rw [List.countP_filter]
    apply List.countP_congr
    intro w _
    rw [cover_slice hn hi v w x, Bool.and_comm]
  rw [he]
  exact h

theorem count_erase_nonrainbow {I : List Nat} (hn : I.Nodup)
    {i : Nat} {a b c : Word} (hr : rainbow a b c i = false) :
    nRainbow (I.erase i) a b c = nRainbow I a b c := by
  unfold nRainbow
  rw [hn.erase_eq_filter, List.countP_filter]
  apply List.countP_congr
  intro j _
  by_cases h : j = i
  · subst j
    simp [hr]
  · simp [h]

theorem count_split (I : List Nat) (a b c d : Word)
    (h : ∀ i ∈ I, rainbow a b c i = true) :
    nRainbow I a b d + nRainbow I a c d + nRainbow I b c d = I.length := by
  induction I with
  | nil => simp [nRainbow]
  | cons i J ih =>
    have hl := rainbow_split_local (a i) (b i) (c i) (d i)
      (h i (by simp))
    have ht := ih (fun j hj => h j (by simp [hj]))
    simp only [nRainbow, List.countP_cons, List.length_cons] at *
    unfold bit at hl
    simp only [rainbow] at ht ⊢
    calc
      _ = (J.countP (rainbow a b d) + J.countP (rainbow a c d) +
          J.countP (rainbow b c d)) +
          ((if rb (a i) (b i) (d i) then 1 else 0) +
           (if rb (a i) (c i) (d i) then 1 else 0) +
           (if rb (b i) (c i) (d i) then 1 else 0)) := by ac_rfl
      _ = _ := by rw [ht, hl]

-- Three all-rainbow words cannot form an exact cover on >=2 coordinates.
theorem three_only_length_one {I : List Nat} (hn : I.Nodup)
    {a b c : Word} (hex : Exact I [a,b,c])
    (h : ∀ i ∈ I, rainbow a b c i = true) : I.length = 1 := by
  cases I with
  | nil =>
    have hh := hex a
    simp [mult, covers] at hh
  | cons i J =>
    cases J with
    | nil => rfl
    | cons j K =>
      have hij : i ≠ j := by
        intro he
        subst j
        exact (List.nodup_cons.mp hn).1 (by simp)
      let x : Word := fun k => if k = i then b k else c k
      have ha : covers (i :: j :: K) a x = true := by
        apply covers_iff.mpr
        intro k hk
        have hr := h k hk
        by_cases he : k = i
        · simp [x, he, rb_ab _ _ _ (h i (by simp))]
        · simpa [x, he] using rb_ac (a k) (b k) (c k) hr
      have hb : covers (i :: j :: K) b x = false := by
        apply Bool.eq_false_iff.mpr
        intro hh
        have hh' := covers_iff.mp hh i (by simp)
        exact hh' (by simp [x])
      have hc : covers (i :: j :: K) c x = false := by
        apply Bool.eq_false_iff.mpr
        intro hh
        have hh' := covers_iff.mp hh j (by simp)
        exact hh' (by simp [x, Ne.symm hij])
      have hh := hex x
      simp [mult, ha, hb, hc] at hh

-- Strong induction: remove a nonrainbow coordinate whenever possible.
theorem odd_rainbows (I : List Nat) (hn : I.Nodup)
    (a b c : Word) (R : List Word) (hex : Exact I (a :: b :: c :: R)) :
    nRainbow I a b c % 2 = 1 := by
  induction n : I.length using Nat.strongRecOn generalizing I a b c R with
  | ind m ih =>
    have reduce (u v w : Word) (L : List Word)
        (hh : Exact I (u :: v :: w :: L))
        (hbad : ∃ i ∈ I, rainbow u v w i = false) :
        nRainbow I u v w % 2 = 1 := by
      obtain ⟨i, hi, hri⟩ := hbad
      obtain ⟨x, hx1, hx2, hx3⟩ := nonrainbow_avoid (u i) (v i) (w i) hri
      have hs := exact_slice hn hi x hh
      have hu : (u i != x) = true := bne_iff_ne.mpr hx1.symm
      have hv : (v i != x) = true := bne_iff_ne.mpr hx2.symm
      have hw : (w i != x) = true := bne_iff_ne.mpr hx3.symm
      simp only [List.filter_cons, hu, hv, hw, ↓reduceIte] at hs
      have hlen : (I.erase i).length < m := by
        rw [List.length_erase_of_mem hi, ← n]
        have hpos : 0 < I.length := List.length_pos_iff.mpr (by intro he; rw [he] at hi; simp at hi)
        omega
      have hind := ih (I.erase i).length hlen (I.erase i) (hn.erase i)
        u v w (L.filter (fun z => z i != x)) hs rfl
      rwa [count_erase_nonrainbow hn hri] at hind
    by_cases hbad : ∃ i ∈ I, rainbow a b c i = false
    · exact reduce a b c R hex hbad
    have hall : ∀ i ∈ I, rainbow a b c i = true := by
      intro i hi
      cases h : rainbow a b c i
      · exact False.elim (hbad ⟨i, hi, h⟩)
      · rfl
    have hcount : nRainbow I a b c = I.length := List.countP_eq_length.mpr hall
    cases R with
    | nil =>
      rw [hcount, three_only_length_one hn hex hall]
    | cons d R =>
      have habd : Exact I (a :: b :: d :: c :: R) :=
        exact_perm (List.Perm.cons a (List.Perm.cons b (List.Perm.swap d c R))) hex
      have hacd : Exact I (a :: c :: d :: b :: R) :=
        exact_perm
          ((List.Perm.cons a (List.Perm.swap c b (d :: R))).trans
            (List.Perm.cons a (List.Perm.cons c (List.Perm.swap d b R)))) hex
      have hbcd : Exact I (b :: c :: d :: a :: R) :=
        exact_perm
          ((List.Perm.swap b a (c :: d :: R)).trans
            ((List.Perm.cons b (List.Perm.swap c a (d :: R))).trans
              (List.Perm.cons b (List.Perm.cons c (List.Perm.swap d a R))))) hex
      have hbad1 : ∃ i ∈ I, rainbow a b d i = false := by
        apply Classical.byContradiction
        intro hneg
        have heq : ∀ i ∈ I, c i = d i := by
          intro i hi
          have hr : rainbow a b d i = true := by
            cases h : rainbow a b d i
            · exact False.elim (hneg ⟨i, hi, h⟩)
            · rfl
          exact unique_third _ _ _ _ (hall i hi) hr
        have hx : Exact I (a :: c :: d :: b :: R) := hacd
        exact no_equal_last_two hx heq
      have hbad2 : ∃ i ∈ I, rainbow a c d i = false := by
        apply Classical.byContradiction
        intro hneg
        have heq : ∀ i ∈ I, b i = d i := by
          intro i hi
          have hr : rainbow a c d i = true := by
            cases h : rainbow a c d i
            · exact False.elim (hneg ⟨i, hi, h⟩)
            · rfl
          have ho := rb_swap23 (a i) (b i) (c i) (hall i hi)
          exact unique_third _ _ _ _ ho hr
        exact no_equal_last_two habd heq
      have hbad3 : ∃ i ∈ I, rainbow b c d i = false := by
        apply Classical.byContradiction
        intro hneg
        have heq : ∀ i ∈ I, a i = d i := by
          intro i hi
          have hr : rainbow b c d i = true := by
            cases h : rainbow b c d i
            · exact False.elim (hneg ⟨i, hi, h⟩)
            · rfl
          have ho := rb_rotate (a i) (b i) (c i) (hall i hi)
          exact unique_third _ _ _ _ ho hr
        have hx : Exact I (b :: a :: d :: c :: R) :=
          exact_perm (List.Perm.swap b a (d :: c :: R)) habd
        exact no_equal_last_two hx heq
      have h1 := reduce a b d (c :: R) habd hbad1
      have h2 := reduce a c d (b :: R) hacd hbad2
      have h3 := reduce b c d (a :: R) hbcd hbad3
      have hsum := count_split I a b c d hall
      rw [hcount]
      omega


-- The exact-coverage hypothesis is invariant under reordering occurrences,
-- so any selected triple may be put at the front of the list.
theorem odd_rainbows_of_perm {I : List Nat} (hn : I.Nodup)
    {T : List Word} {a b c : Word} {R : List Word}
    (hex : Exact I T) (hp : T.Perm (a :: b :: c :: R)) :
    nRainbow I a b c % 2 = 1 :=
  odd_rainbows I hn a b c R (exact_perm hp hex)

def distance (I : List Nat) (a b : Word) : Nat :=
  I.countP (fun i => a i != b i)

theorem local_symplectic : ∀ a b c : Color,
    (bit (a != b) + bit (a != c) + bit (b != c)) % 2 = bit (rb a b c) := by decide

theorem hamming_parity (I : List Nat) (a b c : Word) :
    (distance I a b + distance I a c + distance I b c) % 2 =
      nRainbow I a b c % 2 := by
  induction I with
  | nil => rfl
  | cons i J ih =>
    have hl := local_symplectic (a i) (b i) (c i)
    simp only [distance, nRainbow, List.countP_cons] at ih ⊢
    unfold bit at hl
    have h01 : (if rb (a i) (b i) (c i) then 1 else 0 : Nat) ≤ 1 := by
      split <;> omega
    change ((J.countP (fun j => a j != b j) + (if a i != b i then 1 else 0)) +
      (J.countP (fun j => a j != c j) + (if a i != c i then 1 else 0)) +
      (J.countP (fun j => b j != c j) + (if b i != c i then 1 else 0))) % 2 =
      (J.countP (rainbow a b c) + (if rb (a i) (b i) (c i) then 1 else 0)) % 2
    have hsum : (J.countP (fun j => a j != b j) + (if a i != b i then 1 else 0)) +
      (J.countP (fun j => a j != c j) + (if a i != c i then 1 else 0)) +
      (J.countP (fun j => b j != c j) + (if b i != c i then 1 else 0)) =
      (J.countP (fun j => a j != b j) + J.countP (fun j => a j != c j) +
      J.countP (fun j => b j != c j)) +
      ((if a i != b i then 1 else 0) + (if a i != c i then 1 else 0) +
      (if b i != c i then 1 else 0)) := by ac_rfl
    rw [hsum, Nat.add_mod, ih, hl]
    exact Nat.mod_add_mod _ _ _

theorem exact_gram {I : List Nat} (hn : I.Nodup)
    {a b c : Word} {R : List Word} (hex : Exact I (a :: b :: c :: R)) :
    (distance I a b + distance I a c + distance I b c) % 2 = 1 := by
  rw [hamming_parity]
  exact odd_rainbows I hn a b c R hex

-- On an edge of G_z the triple (a,b,z) has no rainbow coordinates.
-- The two non-reference endpoint colors are opposite by the exact Gram law.
theorem restriction_edge_colors {I : List Nat} (hn : I.Nodup)
    {t a b z : Word} {R : List Word} (hex : Exact I (t :: a :: b :: R))
    (hedge : nRainbow I a b z = 0) :
    (1 + distance I t a + distance I a z) % 2 ≠
    (1 + distance I t b + distance I b z) % 2 := by
  have hg := exact_gram hn hex
  have he := hamming_parity I a b z
  rw [hedge] at he
  omega

-- Edges incident to the reference have the same normalized-color property.
theorem reference_edge_colors {I : List Nat} {t a z : Word}
    (hedge : nRainbow I t a z = 0) :
    distance I t z % 2 ≠ (1 + distance I t a + distance I a z) % 2 := by
  have he := hamming_parity I t a z
  rw [hedge] at he
  omega

#print axioms exact_slice
#print axioms no_equal_last_two
#print axioms odd_rainbows_of_perm
#print axioms hamming_parity
#print axioms exact_gram
#print axioms restriction_edge_colors
#print axioms reference_edge_colors

#print axioms odd_rainbows

end WhiteParity149
