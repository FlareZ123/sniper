import Std

/-! Exact Boolean-lattice encoding and two-colour orbit reduction.
The masks are all natural numbers strictly less than 2^n. Equal masks are
allowed across the colours. Complements are forbidden within each colour.
-/
namespace WeakTwoAgent9

abbrev Family := Nat → Bool

def complement (r x : Nat) : Nat := 2*r - (x+1)

def strictSubset (x y : Nat) : Bool := (x &&& y == x) && (x != y)

def comparable (x y : Nat) : Bool := strictSubset x y || strictSubset y x

/-- Bitwise subset is exactly set-theoretic subset on all n coordinates. -/
theorem and_eq_iff (n x y : Nat) (hx : x < 2^n) (_hy : y < 2^n) :
    x &&& y = x ↔ ∀ i < n, x.testBit i = true → y.testBit i = true := by
  constructor
  · intro h i hi hb
    have e := congrArg (fun z : Nat => z.testBit i) h
    simp [Nat.testBit_and, hb] at e
    exact e
  · intro h
    apply Nat.eq_of_testBit_eq
    intro i
    rw [Nat.testBit_and]
    by_cases hi : i < n
    · cases e : x.testBit i with
      | false => simp
      | true => simp [h i hi e]
    · have hp : 2^n ≤ 2^i := Nat.pow_le_pow_right (by decide) (by omega)
      have hb : x.testBit i = false := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hx hp)
      simp [hb]

theorem strictSubset_iff (n x y : Nat) (hx : x < 2^n) (hy : y < 2^n) :
    strictSubset x y = true ↔
    (∀ i < n, x.testBit i = true → y.testBit i = true) ∧ x ≠ y := by
  simp [strictSubset, and_eq_iff n x y hx hy]

theorem complement_bits (h x i : Nat) (hx : x < 2^(h+1)) (hi : i < h+1) :
    (complement (2^h) x).testBit i = !x.testBit i := by
  have e : 2 * 2^h = 2^(h+1) := by rw [Nat.pow_succ, Nat.mul_comm]
  unfold complement
  rw [e, Nat.testBit_two_pow_sub_succ hx]
  simp [hi]

theorem complement_xor (h x : Nat) (hx : x < 2^(h+1)) :
    complement (2^h) x = (2^(h+1)-1) ^^^ x := by
  have e : 2 * 2^h = 2^(h+1) := by rw [Nat.pow_succ, Nat.mul_comm]
  apply Nat.eq_of_testBit_eq
  intro i
  unfold complement
  rw [e, Nat.testBit_two_pow_sub_succ hx, Nat.testBit_xor, Nat.testBit_two_pow_sub_one]
  by_cases hi : i < h+1
  · cases b : x.testBit i <;> simp [hi]
  · have hp : 2^(h+1) ≤ 2^i := Nat.pow_le_pow_right (by decide) (by omega)
    have hb : x.testBit i = false := Nat.testBit_lt_two_pow (Nat.lt_of_lt_of_le hx hp)
    simp [hi,hb]

theorem complement_involutive (r x : Nat) (hx : x < 2*r) :
    complement r (complement r x) = x := by unfold complement; omega

theorem complement_ne (r x : Nat) (hx : x < 2*r) : complement r x ≠ x := by
  unfold complement; omega

theorem complement_lt (r x : Nat) (hx : x < 2*r) : complement r x < 2*r := by
  unfold complement; omega

/-- Each complementary orbit has a unique smaller numeric mask in [0,r). -/
theorem orbit_representative (r x : Nat) (hx : x < 2*r) :
    ∃ i < r, x = i ∨ x = complement r i := by
  by_cases hl : x < r
  · exact ⟨x, hl, Or.inl rfl⟩
  · exact ⟨complement r x, by unfold complement; omega,
      Or.inr (complement_involutive r x hx).symm⟩

def familySize (r : Nat) (F : Family) : Nat := ((List.range (2*r)).filter F).length

def uncomplemented (r : Nat) (F : Family) : Prop :=
  ∀ x < 2*r, F x = true → F (complement r x) = false

def weakCrossIncomparable (r : Nat) (F G : Family) : Prop :=
  ∀ x < 2*r, ∀ y < 2*r, F x = true → G y = true → comparable x y = false

def neighbor (r : Nat) (F : Family) (y : Nat) : Bool :=
  (List.range (2*r)).any (fun x => F x && comparable x y)

def killed (r : Nat) (F : Family) (i : Nat) : Bool :=
  neighbor r F i && neighbor r F (complement r i)

def K (r : Nat) (F : Family) : Nat := ((List.range r).filter (killed r F)).length

theorem neighbor_iff (r : Nat) (F : Family) (y : Nat) :
    neighbor r F y = true ↔ ∃ x < 2*r, F x = true ∧ comparable x y = true := by
  simp [neighbor, List.any_eq_true, List.mem_range]

theorem compatible_iff (r : Nat) (F G : Family) :
    weakCrossIncomparable r F G ↔
    ∀ y < 2*r, G y = true → neighbor r F y = false := by
  constructor
  · intro h y hy hg
    cases e : neighbor r F y with
    | false => rfl
    | true =>
      obtain ⟨x,hx,hf,hxy⟩ := (neighbor_iff r F y).mp e
      have := h x hx y hy hf hg
      simp_all
  · intro h x hx y hy hf hg
    cases e : comparable x y with
    | false => rfl
    | true =>
      have hn := (neighbor_iff r F y).mpr ⟨x,hx,hf,e⟩
      have := h y hy hg
      simp_all

private theorem orbits_perm (r : Nat) :
    (List.range r ++ (List.range r).map (complement r)).Perm (List.range (2*r)) := by
  apply (List.perm_ext_iff_of_nodup ?_ List.nodup_range).mpr
  · intro x
    simp only [List.mem_append, List.mem_range, List.mem_map]
    constructor
    · intro hx
      rcases hx with h | ⟨i,hi,rfl⟩
      · omega
      · exact complement_lt r i (by omega)
    · intro hx
      obtain ⟨i,hi,h⟩ := orbit_representative r x hx
      rcases h with rfl | rfl
      · exact Or.inl hi
      · exact Or.inr ⟨i,hi,rfl⟩
  · rw [List.nodup_append]
    refine ⟨List.nodup_range, ?_, ?_⟩
    · suffices hh : ∀ l : List Nat, l.Nodup → (∀ a ∈ l, a < r) →
          (l.map (complement r)).Nodup by
        exact hh _ List.nodup_range (fun a ha => List.mem_range.mp ha)
      intro l hn hl
      induction l with
      | nil => simp
      | cons a l ih =>
        rw [List.nodup_cons] at hn
        rw [List.map_cons,List.nodup_cons]
        constructor
        · intro hm
          obtain ⟨b,hb,e⟩ := List.mem_map.mp hm
          have ha := hl a (by simp)
          have hbl := hl b (by simp [hb])
          unfold complement at e
          have eq : a = b := by omega
          exact hn.1 (eq ▸ hb)
        · exact ih hn.2 (fun b hb => hl b (by simp [hb]))
    · intro a ha b hb
      simp only [List.mem_range] at ha
      obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hb
      simp only [List.mem_range] at hi
      unfold complement
      omega

theorem size_orbits (r : Nat) (F : Family) :
    familySize r F = ((List.range r).filter F).length +
      ((List.range r).filter (fun i => F (complement r i))).length := by
  have h := (orbits_perm r).filter F |>.length_eq
  simp [familySize, List.filter_map] at h ⊢
  exact h.symm

private theorem at_most_one_per_orbit (l : List Nat) (a b c : Nat → Bool)
    (h : ∀ i ∈ l, (a i = true → b i = false) ∧
          ((a i = true ∨ b i = true) → c i = true)) :
    (l.filter a).length + (l.filter b).length ≤ (l.filter c).length := by
  induction l with
  | nil => simp
  | cons i l ih =>
    have hi := h i (by simp)
    have ht := ih (fun j hj => h j (by simp [hj]))
    cases ea : a i <;> cases eb : b i <;> cases ec : c i <;> simp_all <;> omega

private theorem exactly_one_per_orbit (l : List Nat) (a b c : Nat → Bool)
    (h : ∀ i ∈ l, (a i = true → b i = false) ∧
          ((a i = true ∨ b i = true) ↔ c i = true)) :
    (l.filter a).length + (l.filter b).length = (l.filter c).length := by
  induction l with
  | nil => simp
  | cons i l ih =>
    have hi := h i (by simp)
    have ht := ih (fun j hj => h j (by simp [hj]))
    cases ea : a i <;> cases eb : b i <;> cases ec : c i <;> simp_all <;> omega

private theorem alive_killed_partition (r : Nat) (F : Family) :
    ((List.range r).filter (fun i => !killed r F i)).length + K r F = r := by
  unfold K
  suffices hh : ∀ l : List Nat, (l.filter (fun i => !killed r F i)).length +
       (l.filter (killed r F)).length = l.length by simpa using hh (List.range r)
  intro l
  induction l with
  | nil => simp
  | cons i l ih => cases e : killed r F i <;> simp [e] <;> omega

/-- Every compatible uncomplemented second family has at most r-K members. -/
theorem compatible_upper (r : Nat) (F G : Family)
    (hu : uncomplemented r G) (hc : weakCrossIncomparable r F G) :
    familySize r G + K r F ≤ r := by
  rw [size_orbits]
  have h := at_most_one_per_orbit (List.range r) G (fun i => G (complement r i))
    (fun i => !killed r F i) (by
      intro i hi
      have hir := List.mem_range.mp hi
      have hia : i < 2*r := by omega
      have hib := complement_lt r i hia
      constructor
      · exact hu i hia
      · intro hh
        rcases hh with hg | hg
        · have e := (compatible_iff r F G).mp hc i hia hg
          simp [killed,e]
        · have e := (compatible_iff r F G).mp hc (complement r i) hib hg
          simp [killed,e])
  have p := alive_killed_partition r F
  omega

/-- Canonically choose the low endpoint if it is eligible, otherwise choose
its high partner if that is eligible. Nothing is selected in killed orbits. -/
def best (r : Nat) (F : Family) (x : Nat) : Bool :=
  if x < r then !neighbor r F x
  else if x < 2*r then neighbor r F (complement r x) && !neighbor r F x
  else false

theorem best_low (r : Nat) (F : Family) (i : Nat) (hi : i < r) :
    best r F i = !neighbor r F i := by simp [best,hi]

theorem best_high (r : Nat) (F : Family) (i : Nat) (hi : i < r) :
    best r F (complement r i) = (neighbor r F i && !neighbor r F (complement r i)) := by
  have hia : i < 2*r := by omega
  have hib : ¬complement r i < r := by unfold complement; omega
  have hic := complement_lt r i hia
  simp [best,hib,hic,complement_involutive r i hia]

theorem best_uncomplemented (r : Nat) (F : Family) : uncomplemented r (best r F) := by
  intro x hx hg
  obtain ⟨i,hi,h⟩ := orbit_representative r x hx
  rcases h with e | e
  · subst x
    rw [best_low r F i hi] at hg
    rw [best_high r F i hi]
    cases e : neighbor r F i <;> simp_all
  · subst x
    rw [best_high r F i hi] at hg
    rw [complement_involutive r i (by omega),best_low r F i hi]
    cases e : neighbor r F i <;> simp_all

theorem best_compatible (r : Nat) (F : Family) : weakCrossIncomparable r F (best r F) := by
  apply (compatible_iff r F (best r F)).mpr
  intro x hx hg
  obtain ⟨i,hi,h⟩ := orbit_representative r x hx
  rcases h with e | e
  · subst x
    rw [best_low r F i hi] at hg
    cases e : neighbor r F i <;> simp_all
  · subst x
    rw [best_high r F i hi] at hg
    cases e : neighbor r F (complement r i) <;> simp_all

theorem best_size (r : Nat) (F : Family) : familySize r (best r F) + K r F = r := by
  rw [size_orbits]
  have h := exactly_one_per_orbit (List.range r) (best r F)
    (fun i => best r F (complement r i)) (fun i => !killed r F i) (by
      intro i hi
      have hir := List.mem_range.mp hi
      rw [best_low r F i hir,best_high r F i hir]
      unfold killed
      cases e : neighbor r F i <;> cases f : neighbor r F (complement r i) <;> simp)
  have p := alive_killed_partition r F
  omega

/-- For Boolean ground size h+1, the sharp two-family inequality is exactly
K(F) >= |F| for every uncomplemented first family. The statement does not
assert this for all h (small odd ground sizes have counterexamples). -/
def TwoFamilyBound (h : Nat) : Prop :=
  ∀ F G : Family, uncomplemented (2^h) F → uncomplemented (2^h) G →
    weakCrossIncomparable (2^h) F G → familySize (2^h) F + familySize (2^h) G ≤ 2^h

theorem twoFamilyBound_iff (h : Nat) :
    TwoFamilyBound h ↔ ∀ F : Family, uncomplemented (2^h) F → familySize (2^h) F ≤ K (2^h) F := by
  constructor
  · intro ht F hf
    have p := ht F (best (2^h) F) hf (best_uncomplemented _ _) (best_compatible _ _)
    have q := best_size (2^h) F
    omega
  · intro ht F G hf hg hc
    have p := ht F hf
    have q := compatible_upper (2^h) F G hg hc
    omega

end WeakTwoAgent9

#print axioms WeakTwoAgent9.strictSubset_iff
#print axioms WeakTwoAgent9.complement_xor
#print axioms WeakTwoAgent9.twoFamilyBound_iff
