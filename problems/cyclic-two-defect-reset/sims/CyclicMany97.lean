import Std

/-! Unbounded combinatorial lemmas for the many-unitary-letter extremal theorem.
    No native decision axioms, no imported mathematical axioms. -/
namespace CyclicMany97

def short (n h x y : Nat) : Prop := x - y < h ∨ n - h < x - y

def narrow (n h : Nat) (xs : List Nat) : Prop :=
  ∀ x ∈ xs, ∀ y ∈ xs, short n h x y

def slot (n h x : Nat) : Nat := if x < h then x else x - (n-h)

theorem slot_range {n h x : Nat} (hx : x < n) (hn : short n h x 0) :
    slot n h x < h := by
  simp [short] at hn
  unfold slot
  split <;> omega

theorem slot_inj {n h x y : Nat} (h2 : 2*h ≤ n)
    (hx : x < n) (hy : y < n) (hx0 : short n h x 0)
    (hy0 : short n h y 0) (hxy : short n h x y) (hyx : short n h y x)
    (he : slot n h x = slot n h y) : x = y := by
  unfold short at *
  simp only [Nat.sub_zero] at hx0 hy0
  unfold slot at he
  split at he <;> split at he <;> omega

theorem nodup_map_on {α β : Type} (f : α → β) (xs : List α)
    (hn : xs.Nodup) (hi : ∀ x ∈ xs, ∀ y ∈ xs, f x = f y → x = y) :
    (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.nodup_cons] at hn
    rw [List.map_cons, List.nodup_cons]
    constructor
    · intro hm
      obtain ⟨b, hb, he⟩ := List.mem_map.mp hm
      have eq := hi b (by simp [hb]) a (by simp) he
      exact hn.1 (eq ▸ hb)
    · exact ih hn.2 (fun x hx y hy => hi x (by simp [hx]) y (by simp [hy]))

theorem slot_nodup {n h : Nat} {xs : List Nat} (h2 : 2*h ≤ n)
    (h0 : 0 ∈ xs) (hd : xs.Nodup) (hr : ∀ x ∈ xs, x < n)
    (hs : narrow n h xs) : (xs.map (slot n h)).Nodup := by
  apply nodup_map_on _ _ hd
  intro x hx y hy he
  exact slot_inj h2 (hr x hx) (hr y hy) (hs x hx 0 h0) (hs y hy 0 h0)
    (hs x hx y hy) (hs y hy x hx) he

theorem slot_subset {n h : Nat} {xs : List Nat}
    (h0 : 0 ∈ xs) (hr : ∀ x ∈ xs, x < n) (hs : narrow n h xs) :
    xs.map (slot n h) ⊆ List.range h := by
  intro z hz
  obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hz
  exact List.mem_range.mpr (slot_range (hr x hx) (hs x hx 0 h0))

theorem narrow_card {n h : Nat} {xs : List Nat} (h2 : 2*h ≤ n)
    (h0 : 0 ∈ xs) (hd : xs.Nodup) (hr : ∀ x ∈ xs, x < n)
    (hs : narrow n h xs) : xs.length ≤ h := by
  have hh := (slot_nodup h2 h0 hd hr hs).length_le_of_subset (slot_subset h0 hr hs)
  simpa only [List.length_map, List.length_range] using hh

theorem slots_full {n h : Nat} {xs : List Nat} (h2 : 2*h ≤ n)
    (h0 : 0 ∈ xs) (hd : xs.Nodup) (hr : ∀ x ∈ xs, x < n)
    (hs : narrow n h xs) (hlen : xs.length = h) {z : Nat} (hz : z < h) :
    ∃ x ∈ xs, slot n h x = z := by
  apply List.mem_map.mp
  apply Classical.byContradiction
  intro hm
  have sub : xs.map (slot n h) ⊆ (List.range h).erase z := by
    intro a ha
    have ne : a ≠ z := by intro eq; exact hm (eq ▸ ha)
    exact (List.mem_erase_of_ne ne).mpr (slot_subset h0 hr hs ha)
  have le := (slot_nodup h2 h0 hd hr hs).length_le_of_subset sub
  rw [List.length_map, List.length_erase_of_mem (List.mem_range.mpr hz),
    List.length_range, hlen] at le
  omega

/-! In the equality case the small positive residues have no gaps. -/
theorem narrow_downward {n h : Nat} {xs : List Nat} (h2 : 2*h+1 ≤ n)
    (h0 : 0 ∈ xs) (hd : xs.Nodup) (hr : ∀ x ∈ xs, x < n)
    (hs : narrow n h xs) (hlen : xs.length = h)
    {i : Nat} (hi : i ∈ xs) (hip : 0 < i) (hih : i < h) : i-1 ∈ xs := by
  apply Classical.byContradiction
  intro hm
  obtain ⟨x,hx,hslot⟩ := slots_full (by omega) h0 hd hr hs hlen
      (z := i-1) (by omega)
  have hxlow : ¬ x < h := by
    intro hh
    simp [slot, hh] at hslot
    exact hm (hslot ▸ hx)
  have hx0 := hs x hx 0 h0
  have hxi := hs x hx i hi
  unfold short at hx0 hxi
  simp only [Nat.sub_zero] at hx0
  simp [slot, hxlow] at hslot
  omega

theorem maxlow_exists (xs : List Nat) (h : Nat)
    (hne : ∃ x ∈ xs, x < h) :
    ∃ a, a ∈ xs ∧ a < h ∧ ∀ x ∈ xs, x < h → x ≤ a := by
  induction xs with
  | nil => simp at hne
  | cons b ys ih =>
    by_cases he : ∃ x ∈ ys, x < h
    · obtain ⟨a, ha, hah, hm⟩ := ih he
      by_cases hb : b < h ∧ a < b
      · refine ⟨b, by simp, hb.1, ?_⟩
        intro x hx hxh
        rcases List.mem_cons.mp hx with rfl | hx
        · omega
        · have := hm x hx hxh
          omega
      · refine ⟨a, by simp [ha], hah, ?_⟩
        intro x hx hxh
        rcases List.mem_cons.mp hx with rfl | hx
        · omega
        · exact hm x hx hxh
    · obtain ⟨c,hc,hch⟩ := hne
      rcases List.mem_cons.mp hc with rfl | hc
      · refine ⟨c, by simp, hch, ?_⟩
        intro x hx hxh
        rcases List.mem_cons.mp hx with rfl | hx
        · omega
        · exact False.elim (he ⟨x,hx,hxh⟩)
      · exact False.elim (he ⟨c,hc,hch⟩)

/-! Full equality classification.  The list has exactly the residues in
     [0,a] union [n-h+a+1,n-1], for some 0 <= a < h. -/
theorem narrow_block {n h : Nat} {xs : List Nat} (h2 : 2*h+1 ≤ n)
    (h0 : 0 ∈ xs) (hd : xs.Nodup) (hr : ∀ x ∈ xs, x < n)
    (hs : narrow n h xs) (hlen : xs.length = h) :
    ∃ a : Nat, a < h ∧ ∀ x : Nat, x ∈ xs ↔ x ≤ a ∨ (n-h+a+1 ≤ x ∧ x < n) := by
  have hp : 0 < h := by
    have hh := hs 0 h0 0 h0
    simp [short] at hh
    omega
  -- A maximum of the nonempty set of low residues.
  obtain ⟨a, ha, hah, hmax⟩ := maxlow_exists xs h ⟨0,h0,hp⟩
  have down : ∀ i, i ∈ xs → i < h → ∀ j, j ≤ i → j ∈ xs := by
    intro i
    induction i with
    | zero =>
      intro hi _ j hj
      have : j = 0 := by omega
      simpa [this] using hi
    | succ i ih =>
      intro hi hih j hj
      by_cases he : j = i+1
      · simpa [he] using hi
      · have him : i ∈ xs := by
          simpa using narrow_downward h2 h0 hd hr hs hlen hi (by omega) hih
        exact ih him (by omega) j (by omega)
  have allLow : ∀ i, i ≤ a → i ∈ xs := down a ha hah
  refine ⟨a,hah,?_⟩
  intro x
  constructor
  · intro hx
    by_cases xl : x < h
    · exact Or.inl (hmax x hx xl)
    · have hxx := hr x hx
      have hx0 := hs x hx 0 h0
      unfold short at hx0
      simp only [Nat.sub_zero] at hx0
      have hn : n-h < x := by omega
      have hz : x-(n-h) < h := by omega
      have zgt : a < x-(n-h) := by
        apply Classical.byContradiction
        intro hnz
        have zmem := allLow (x-(n-h)) (by omega)
        have e : slot n h x = slot n h (x-(n-h)) := by simp [slot,xl,hz]
        have ee := slot_inj (by omega) hxx (hr _ zmem) (hs x hx 0 h0)
          (hs _ zmem 0 h0) (hs x hx _ zmem) (hs _ zmem x hx) e
        omega
      exact Or.inr ⟨by omega,hxx⟩
  · intro hx
    rcases hx with hx | ⟨hxl,hxn⟩
    · exact allLow x hx
    · have hz : x-(n-h) < h := by omega
      obtain ⟨y,hy,he⟩ := slots_full (by omega) h0 hd hr hs hlen hz
      have yl : ¬ y < h := by
        intro hh
        simp [slot,hh] at he
        have := hmax y hy hh
        omega
      simp [slot,yl] at he
      have hy0 := hs y hy 0 h0
      simp [short] at hy0
      have : x = y := by omega
      simpa [this] using hy

/-! Diameter bounds for generating sets without a generating pair. -/
theorem factor_two (a b : Nat) (ha : 2 ≤ a) (hb : 2 ≤ b) :
    2*(a+b-2) ≤ a*b := by
  have ea : a = (a-2)+2 := by omega
  have eb : b = (b-2)+2 := by omega
  calc
    2*(a+b-2) = 2*((a-2)+(b-2)+2) := by omega
    _ ≤ ((a-2)+2)*((b-2)+2) := by
      rw [Nat.add_mul, Nat.mul_add (a-2), Nat.mul_add 2]
      omega
    _ = a*b := by rw [← ea, ← eb]

theorem factor_three (a b c : Nat) (ha : 2 ≤ a) (hb : 2 ≤ b) (hc : 2 ≤ c) :
    2*(a+b+c-2) ≤ a*b*c := by
  have hp : 4 ≤ a*b := by
    have h1 := Nat.mul_le_mul_right b ha
    omega
  have h2 := factor_two a b ha hb
  have h3 := Nat.mul_le_mul_right (c-2) hp
  have ec : c = 2+(c-2) := by omega
  rw [ec, Nat.mul_add] at ⊢
  omega

def excess : List Nat → Nat
  | [] => 0
  | a::xs => (a-1) + excess xs

theorem prod_ge_excess (xs : List Nat) (h : ∀ a ∈ xs, 2 ≤ a) :
    excess xs + 1 ≤ xs.prod := by
  induction xs with
  | nil => simp [excess]
  | cons a xs ih =>
    have ha := h a (by simp)
    have hi := ih (fun b hb => h b (by simp [hb]))
    have hmul := Nat.mul_le_mul_right xs.prod (show 1 ≤ a by omega)
    have hmul2 := Nat.mul_le_mul_left (a-1) (show 1 ≤ xs.prod by omega)
    have ea : a = (a-1)+1 := by omega
    rw [List.prod_cons, ea, Nat.add_mul]
    simp [excess]
    omega

theorem factor_many (a b c : Nat) (xs : List Nat) (ha : 2 ≤ a) (hb : 2 ≤ b)
    (hc : 2 ≤ c) (hs : ∀ x ∈ xs, 2 ≤ x) :
    2*(excess (a::b::c::xs)+1) ≤ (a::b::c::xs).prod := by
  have h3 := factor_three a b c ha hb hc
  have hp : 2 ≤ a*b*c := by omega
  have he := prod_ge_excess xs hs
  have hmul := Nat.mul_le_mul_right (excess xs) hp
  have hmul2 := Nat.mul_le_mul_left (a*b*c) he
  rw [Nat.mul_add] at hmul2
  simp only [Nat.mul_one] at hmul2
  simp only [excess, List.prod_cons]
  simp only [Nat.mul_assoc] at *
  omega

/-! A cyclic gap, for sources lying in a short linear interval. -/
def gap (n d r s : Nat) : Nat := (n + (n-d) + r - s) % n

theorem gap_linear {n d w r s : Nat} (hd : w < d) (hn : d+w ≤ n)
    (hr : r ≤ w) (hs : s ≤ w) : gap n d r s + s = n-d+r := by
  have hlt : n-d+r-s < n := by omega
  have he : n+(n-d)+r-s = n+(n-d+r-s) := by omega
  unfold gap
  rw [he, Nat.add_mod, Nat.mod_self, Nat.mod_eq_of_lt hlt, Nat.zero_add,
    Nat.mod_eq_of_lt hlt]
  omega

def pathCost (n d r : Nat) : List Nat → Nat
  | [] => 0
  | s::xs => gap n d r s + pathCost n d s xs

theorem telescopes {n d w r : Nat} (xs : List Nat) (hd : w < d) (hn : d+w ≤ n)
    (hr : r ≤ w) (hs : ∀ x ∈ xs, x ≤ w) :
    pathCost n d r xs + xs.getLastD r = xs.length*(n-d)+r := by
  induction xs generalizing r with
  | nil => simp [pathCost, List.getLastD]
  | cons s xs ih =>
    have hsw := hs s (by simp)
    have hi := ih hsw (fun x hx => hs x (by simp [hx]))
    have hg := gap_linear hd hn hr hsw
    simp only [pathCost, List.getLastD_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem path_lower {n d w r : Nat} (xs : List Nat) (hd : w < d) (hn : d+w ≤ n)
    (hr : r ≤ w) (hs : ∀ x ∈ xs, x ≤ w) :
    xs.length*(n-d) ≤ pathCost n d r xs + w := by
  have hlast : xs.getLastD r ≤ w := by
    induction xs generalizing r with
    | nil => simpa [List.getLastD] using hr
    | cons s xs ih =>
      rw [List.getLastD_cons]
      exact ih (hs s (by simp)) (fun x hx => hs x (by simp [hx]))
  have ht := telescopes xs hd hn hr hs
  omega

theorem path_attain {n d w L : Nat} (hd : w < d) (hn : d+w ≤ n) :
    ∃ xs : List Nat, xs.length = L+1 ∧ (∀ x ∈ xs, x = 0 ∨ x = w) ∧
      pathCost n d 0 xs + w = (L+1)*(n-d) := by
  have last : ∀ l : Nat, (List.replicate l 0 ++ [w]).getLastD 0 = w := by
    intro l
    induction l with
    | zero => rfl
    | succ l ih =>
      rw [List.replicate_succ, List.cons_append, List.getLastD_cons]
      exact ih
  let xs := List.replicate L 0 ++ [w]
  have he : xs.length = L+1 := by simp [xs]
  have hm : ∀ x ∈ xs, x = 0 ∨ x = w := by
    intro x hx
    simp [xs] at hx
    rcases hx with ⟨_,h⟩ | h
    · exact Or.inl h
    · exact Or.inr h
  have hl : xs.getLastD 0 = w := last L
  have hh := telescopes xs hd hn (r := 0) (by omega) (fun x hx => by
    rcases hm x hx with rfl | rfl <;> omega)
  exact ⟨xs,he,hm,by rw [hl,he,Nat.add_zero] at hh; exact hh⟩

#print axioms narrow_card
#print axioms narrow_block
#print axioms factor_many
#print axioms telescopes
#print axioms path_lower
#print axioms path_attain
end CyclicMany97
