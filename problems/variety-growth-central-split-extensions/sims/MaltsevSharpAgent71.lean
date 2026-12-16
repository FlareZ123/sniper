import Std

/-! Core certificates for the sharp fork-count theorem, Agent 71.
    Only the finite algebra construction and elementary exponent arithmetic
    are formalized here; finite probability and entropy remain analytic. -/
namespace MaltsevSharpAgent71

-- A hierarchical ternary operation on binary words. On a common first
-- branch recurse; otherwise choose the first or third entire word.
def treeP : List Bool → List Bool → List Bool → List Bool
  | [], y, z => if y = [] then z else []
  | a :: xs, [], _ => a :: xs
  | a :: xs, b :: ys, [] => if a :: xs = b :: ys then [] else a :: xs
  | a :: xs, b :: ys, c :: zs =>
    if a = b then
      if b = c then a :: treeP xs ys zs else c :: zs
    else a :: xs

-- The depth of the common prefix.
def pref : List Bool → List Bool → Nat
  | a :: xs, b :: ys => if a = b then 1 + pref xs ys else 0
  | _, _ => 0

-- The same quotient operation for every root-to-leaf path.
def levelP (a b c : Nat) : Nat :=
  if a = b ∨ (c < a ∧ c < b) then c else a

theorem level_right (a b : Nat) : levelP a b b = a := by
  by_cases h : a = b
  · simp [levelP, h]
  · simp [levelP, h]

theorem level_left (a b : Nat) : levelP a a b = b := by
  simp [levelP]

theorem level_range (a b c d : Nat) (ha : a ≤ d) (hc : c ≤ d) :
    levelP a b c ≤ d := by
  unfold levelP
  split <;> assumption

theorem level_shift (a b c : Nat) :
    levelP (1+a) (1+b) (1+c) = 1 + levelP a b c := by
  simp only [levelP, Nat.add_left_cancel_iff, Nat.add_lt_add_iff_left]
  split <;> rfl

theorem tree_right (x y : List Bool) : treeP x y y = x := by
  induction x generalizing y with
  | nil => cases y <;> simp [treeP]
  | cons a xs ih =>
    cases y with
    | nil => simp [treeP]
    | cons b ys =>
      by_cases h : a = b
      · simp [treeP, h, ih]
      · simp [treeP, h]

theorem tree_left (x y : List Bool) : treeP x x y = y := by
  induction x generalizing y with
  | nil => simp [treeP]
  | cons a xs ih =>
    cases y with
    | nil => simp [treeP]
    | cons b ys =>
      by_cases h : a = b
      · simp [treeP, h, ih]
      · simp [treeP, h]

theorem tree_length (x y z : List Bool)
    (hy : y.length = x.length) (hz : z.length = x.length) :
    (treeP x y z).length = x.length := by
  induction x generalizing y z with
  | nil =>
    have hy' : y = [] := by simpa using hy
    have hz' : z = [] := by simpa using hz
    simp [hy', hz', treeP]
  | cons a xs ih =>
    cases y with
    | nil => simp at hy
    | cons b ys =>
      cases z with
      | nil => simp at hz
      | cons c zs =>
        simp only [List.length_cons, Nat.succ.injEq] at hy hz
        by_cases hab : a = b
        · by_cases hbc : b = c
          · simp [treeP, hab, hbc, ih ys zs hy hz]
          · simp [treeP, hab, hbc, hz]
        · simp [treeP, hab]

theorem pref_le (l u : List Bool) : pref l u ≤ l.length := by
  induction l generalizing u with
  | nil => simp [pref]
  | cons a ls ih =>
    cases u with
    | nil => simp [pref]
    | cons b us =>
      by_cases h : a = b
      · have hle := ih us
        simp [pref, h]; omega
      · simp [pref, h]

theorem pref_self (l : List Bool) : pref l l = l.length := by
  induction l with
  | nil => rfl
  | cons a ls ih => simp [pref, ih]; omega

theorem pref_full (l u : List Bool) (h : l.length = u.length) :
    pref l u = l.length ↔ l = u := by
  induction l generalizing u with
  | nil =>
    have hu : u = [] := by simpa using h.symm
    simp [hu, pref]
  | cons a ls ih =>
    cases u with
    | nil => simp at h
    | cons b us =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      by_cases hab : a = b
      · subst b
        simp [pref, ← ih us h, Nat.add_comm]
      · simp [pref, hab]

-- Eight patterns of the first three bits are sufficient at each level.
theorem pref_tree (l x y z : List Bool)
    (hx : x.length = l.length) (hy : y.length = l.length)
    (hz : z.length = l.length) :
    pref l (treeP x y z) = levelP (pref l x) (pref l y) (pref l z) := by
  induction l generalizing x y z with
  | nil =>
    have hx' : x = [] := by simpa using hx
    have hy' : y = [] := by simpa using hy
    have hz' : z = [] := by simpa using hz
    simp [hx', hy', hz', pref, treeP, levelP]
  | cons a ls ih =>
    cases x with
    | nil => simp at hx
    | cons b xs =>
      cases y with
      | nil => simp at hy
      | cons c ys =>
        cases z with
        | nil => simp at hz
        | cons e zs =>
          simp only [List.length_cons, Nat.succ.injEq] at hx hy hz
          cases a <;> cases b <;> cases c <;> cases e <;>
            simp [treeP, pref, level_shift, ih xs ys zs hx hy hz, levelP] <;> first | omega | (split <;> simp_all <;> omega)

-- Inflating only the deepest level. All symbols have values 0,...,d+1.
def collapse (d x : Nat) : Nat := min x d

def inflateP (d x y z : Nat) : Nat :=
  if y = z then x else if x = y then z
  else levelP (collapse d x) (collapse d y) (collapse d z)

theorem inflate_right (d x y : Nat) : inflateP d x y y = x := by
  simp [inflateP]

theorem inflate_left (d x y : Nat) : inflateP d x x y = y := by
  by_cases h : x = y <;> simp [inflateP, h]

theorem inflate_range (d x y z : Nat) (hx : x < d+2) (hz : z < d+2) :
    inflateP d x y z < d+2 := by
  unfold inflateP
  split
  · exact hx
  · split
    · exact hz
    · have h := level_range (collapse d x) (collapse d y) (collapse d z) d
        (Nat.min_le_right ..) (Nat.min_le_right ..)
      omega

theorem inflate_hom (d x y z : Nat) :
    collapse d (inflateP d x y z) =
      levelP (collapse d x) (collapse d y) (collapse d z) := by
  by_cases hyz : y = z
  · subst z
    simp [inflateP, level_right]
  · by_cases hxy : x = y
    · subst y
      simp [inflateP, hyz, level_left]
    · simp only [inflateP, hyz, hxy, if_false]
      exact Nat.min_eq_left (level_range _ _ _ _ (Nat.min_le_right ..) (Nat.min_le_right ..))

abbrev Word (d : Nat) := {w : List Bool // w.length = d}
abbrev Row (d t : Nat) := Word d → Fin t → Nat

def Valid (d t : Nat) (r : Row d t) : Prop :=
  ∃ u : Word d, ∀ (l : Word d) (i : Fin t),
    r l i < d+2 ∧ collapse d (r l i) = pref l.val u.val

theorem valid_closed (d t : Nat) (x y z : Row d t)
    (hx : Valid d t x) (hy : Valid d t y) (hz : Valid d t z) :
    Valid d t (fun l i => inflateP d (x l i) (y l i) (z l i)) := by
  obtain ⟨u, hu⟩ := hx
  obtain ⟨v, hv⟩ := hy
  obtain ⟨w, hw⟩ := hz
  let sel : Word d := ⟨treeP u.val v.val w.val, by
    rw [tree_length u.val v.val w.val (v.property.trans u.property.symm)
      (w.property.trans u.property.symm), u.property]⟩
  refine ⟨sel, ?_⟩
  intro l i
  refine ⟨inflate_range d _ _ _ (hu l i).1 (hw l i).1, ?_⟩
  rw [inflate_hom, (hu l i).2, (hv l i).2, (hw l i).2]
  exact (pref_tree l.val u.val v.val w.val
    (u.property.trans l.property.symm) (v.property.trans l.property.symm)
    (w.property.trans l.property.symm)).symm

def encode (d t : Nat) (u : Word d) (bits : Fin t → Bool) : Row d t :=
  fun l i => if l = u then d + (if bits i then 1 else 0) else pref l.val u.val

theorem pref_word_full (d : Nat) (l u : Word d) : pref l.val u.val = d ↔ l = u := by
  have h := pref_full l.val u.val (l.property.trans u.property.symm)
  rw [l.property] at h
  exact h.trans ⟨fun e => Subtype.ext e, fun e => congrArg Subtype.val e⟩

theorem encode_valid (d t : Nat) (u : Word d) (bits : Fin t → Bool) :
    Valid d t (encode d t u bits) := by
  refine ⟨u, ?_⟩
  intro l i
  by_cases h : l = u
  · subst l
    have hp : pref u.val u.val = d := (pref_word_full d u u).2 rfl
    cases hb : bits i <;> simp [encode, hb, collapse, hp] <;> omega
  · have hp := pref_le l.val u.val
    rw [l.property] at hp
    simp [encode, h, collapse, Nat.min_eq_left hp]
    omega

theorem encode_surj (d t : Nat) (r : Row d t) (h : Valid d t r) :
    ∃ (u : Word d) (bits : Fin t → Bool), encode d t u bits = r := by
  obtain ⟨u, hu⟩ := h
  refine ⟨u, fun i => decide (r u i = d+1), ?_⟩
  funext l i
  have hr := hu l i
  by_cases h : l = u
  · subst l
    have hp : pref u.val u.val = d := (pref_word_full d u u).2 rfl
    rw [hp] at hr
    have hge : d ≤ r u i := by
      have := Nat.min_le_left (r u i) d
      unfold collapse at hr
      omega
    by_cases h1 : r u i = d+1
    · simp [encode, h1]
    · have h0 : r u i = d := by omega
      simp [encode, h1, h0]
  · have hp := pref_le l.val u.val
    rw [l.property] at hp
    have hn : pref l.val u.val ≠ d := fun he => h ((pref_word_full d l u).1 he)
    have hlt : pref l.val u.val < d := by omega
    unfold collapse at hr
    simp [encode, h]
    omega

theorem encode_inj (d t : Nat) (ht : 0 < t)
    (u v : Word d) (b c : Fin t → Bool)
    (h : encode d t u b = encode d t v c) : u = v ∧ b = c := by
  have h1 := congrFun (congrFun h u) ⟨0, ht⟩
  have huv : u = v := by
    by_cases hn : u = v
    · exact hn
    · have hp := pref_le u.val v.val
      rw [u.property] at hp
      have hne : pref u.val v.val ≠ d := fun e => hn ((pref_word_full d u v).1 e)
      have hlt : pref u.val v.val < d := by omega
      simp [encode, hn] at h1
      omega
  subst v
  refine ⟨rfl, ?_⟩
  funext i
  have hi := congrFun (congrFun h u) i
  cases hb : b i <;> cases hc : c i <;> simp [encode, hb, hc] at hi ⊢

theorem private_fork (d t : Nat) (l : Word d) (i : Fin t) :
    ∃ x y : Row d t, Valid d t x ∧ Valid d t y ∧ x l i ≠ y l i ∧
      ∀ (l' : Word d) (i' : Fin t), l' ≠ l ∨ i' ≠ i → x l' i' = y l' i' := by
  let x := encode d t l (fun _ => false)
  let y := encode d t l (fun j => decide (j = i))
  refine ⟨x, y, encode_valid .., encode_valid .., ?_, ?_⟩
  · simp [x, y, encode]
  · intro l' i' h
    rcases h with hl | hi
    · simp [x, y, encode, hl]
    · simp [x, y, encode, hi]

-- Telescoping exponent inequality in the universal balancing induction.
theorem split_exponents (k r m : Nat) (hr : 0 < r) (hm : 0 < m)
    (h : r+m ≤ k+1) : (r-1)+(m-1) ≤ k-1 := by omega

theorem split_power (k r m : Nat) (hr : 0 < r) (hm : 0 < m)
    (h : r+m ≤ k+1) : 2^(r-1) * 2^(m-1) ≤ 2^(k-1) := by
  rw [← Nat.pow_add]
  exact Nat.pow_le_pow_right (by decide) (split_exponents k r m hr hm h)

#print axioms level_right
#print axioms level_left
#print axioms tree_right
#print axioms tree_left
#print axioms pref_tree
#print axioms inflate_hom
#print axioms valid_closed
#print axioms encode_valid
#print axioms encode_surj
#print axioms encode_inj
#print axioms private_fork
#print axioms split_power

end MaltsevSharpAgent71
