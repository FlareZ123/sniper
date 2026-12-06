import Init

namespace NarhoopStarAgent85

inductive Star where
  | bot
  | atom (n : Nat)
  | top
  deriving DecidableEq
open Star

def le (x y : Star) : Prop := x = bot ∨ y = top ∨ x = y

def inf (x y : Star) : Star :=
  match x, y with
  | bot, _ => bot
  | _, bot => bot
  | top, y => y
  | x, top => x
  | atom i, atom j => if i = j then atom i else bot

def mul (x y : Star) : Star :=
  match y with
  | bot => bot
  | atom i => if x = bot then bot else atom i
  | top => match x with
    | bot => bot
    | top => top
    | atom 0 => top
    | atom (n + 1) => atom n

def div (z y : Star) : Star :=
  match y with
  | bot => top
  | atom i => if z = top ∨ z = atom i then top else bot
  | top => match z with
    | bot => bot
    | top => top
    | atom n => atom (n+1)

def leftIdentity (x : Star) : Prop := ∀ y, mul x y = y

theorem le_refl (x : Star) : le x x := Or.inr (Or.inr rfl)
theorem le_antisymm {x y : Star} (h : le x y) (h' : le y x) : x = y := by
  cases x <;> cases y <;> simp_all [le]
theorem le_trans {x y z : Star} (h : le x y) (h' : le y z) : le x z := by
  cases x <;> cases y <;> cases z <;> simp_all [le]

theorem residuation (x y z : Star) : le (mul x y) z ↔ le x (div z y) := by
  cases x with
  | bot => cases y <;> cases z <;> simp [mul, div, le, eq_comm]
  | top => cases y <;> cases z <;> simp [mul, div, le, eq_comm]
  | atom n => cases n <;> cases y <;> cases z <;> simp [mul, div, le, eq_comm] <;> split <;> simp_all

theorem meet_formula (x y : Star) : mul (div x y) y = inf x y := by
  cases x <;> cases y <;> simp [mul, div, inf]
  split <;> simp_all

theorem order_law (x y : Star) :
    le x y ↔ mul (div x y) y = x ∧ mul (div y x) x = x := by
  rw [meet_formula, meet_formula]
  cases x <;> cases y <;> simp [le, inf] <;> split <;> simp_all [eq_comm]

theorem distinguished (x : Star) : div x x = top := by
  cases x <;> simp [div]

theorem left_identities (x : Star) : leftIdentity x ↔ x = top ∨ x = atom 0 := by
  constructor
  · intro h
    have ht := h top
    cases x with
    | bot => simp [mul] at ht
    | top => exact Or.inl rfl
    | atom n => cases n <;> simp [mul] at ht ⊢
  · intro h
    rcases h with rfl | rfl <;> intro y <;> cases y <;> rfl

theorem one_generator (P : Star → Prop) (h : P (atom 0))
    (_hm : ∀ x y, P x → P y → P (mul x y))
    (hd : ∀ x y, P x → P y → P (div x y)) : ∀ x, P x := by
  have ht : P top := hd _ _ h h
  have ha (n : Nat) : P (atom n) := by
    induction n with
    | zero => exact h
    | succ n ih => exact hd _ _ ih ht
  have hb : P bot := by
    have h1 := hd (atom 0) (atom 1) (ha 0) (ha 1)
    exact h1
  intro x
  cases x with
  | bot => exact hb
  | top => exact ht
  | atom n => exact ha n

-- A congruence is assumed only compatible with multiplication and division.
-- The derived lattice meet supplies all necessary additional compatibility.
theorem simple (R : Star → Star → Prop)
    (hrefl : ∀ x, R x x)
    (hsymm : ∀ {x y}, R x y → R y x)
    (htrans : ∀ {x y z}, R x y → R y z → R x z)
    (hm : ∀ {x x' y y'}, R x x' → R y y' → R (mul x y) (mul x' y'))
    (hd : ∀ {x x' y y'}, R x x' → R y y' → R (div x y) (div x' y'))
    (hne : ∃ x y, x ≠ y ∧ R x y) : ∀ x y, R x y := by
  have hi {x x' y y'} (hx : R x x') (hy : R y y') : R (inf x y) (inf x' y') := by
    rw [← meet_formula, ← meet_formula]
    exact hm (hd hx hy) hy
  have huniv (h : R top bot) : ∀ x y, R x y := by
    intro x y
    have hx : R x bot := by
      have hh := hi h (hrefl x)
      cases x <;> exact hh
    have hy : R y bot := by
      have hh := hi h (hrefl y)
      cases y <;> exact hh
    exact htrans hx (hsymm hy)
  have collapse (i : Nat) (h : R top (atom i)) : R top bot := by
    -- If i=0, apply division by top to obtain a second atom in the top class;
    -- indeed this works for all i.
    have h' : R top (atom (i+1)) := hd h (hrefl top)
    have hh := hi h h'
    simpa [inf] using hh
  obtain ⟨x,y,hxy,hr⟩ := hne
  have hex : ∃ z, z ≠ top ∧ R top z := by
    have hn : ¬ le x y ∨ ¬ le y x := by
      by_cases h : le x y
      · exact Or.inr (fun h' => hxy (le_antisymm h h'))
      · exact Or.inl h
    rcases hn with h | h
    · refine ⟨div y x, ?_, ?_⟩
      · intro hh
        apply h
        have hle := (residuation top x y).mpr (by simp [hh, le])
        have hmul := (left_identities top).mpr (Or.inl rfl) x
        rwa [hmul] at hle
      · have hh := hd (hrefl y) (hsymm hr)
        simpa [distinguished] using hh
    · refine ⟨div x y, ?_, ?_⟩
      · intro hh
        apply h
        have hle := (residuation top y x).mpr (by simp [hh, le])
        have hmul := (left_identities top).mpr (Or.inl rfl) y
        rwa [hmul] at hle
      · have hh := hd (hrefl x) hr
        simpa [distinguished] using hh
  obtain ⟨z,hz,hrz⟩ := hex
  cases z with
  | bot => exact huniv hrz
  | top => contradiction
  | atom i => exact huniv (collapse i hrz)

-- Abstract facts about any integral narhoop on this lattice. These
-- do not assume the particular shift construction above.
theorem common_upper_two_atoms {i j : Nat} {z : Star} (h : i ≠ j)
    (hi : le (atom i) z) (hj : le (atom j) z) : z = top := by
  cases z <;> simp_all [le]

theorem below_atom {i : Nat} {z : Star} (h : le z (atom i)) :
    z = bot ∨ z = atom i := by
  simpa [le] using h

theorem lower_two_atoms {i j : Nat} {z : Star} (h : i ≠ j)
    (hi : le z (atom i)) (hj : le z (atom j)) : z = bot := by
  rcases below_atom hi with h0 | h1
  · exact h0
  · subst z
    simp_all [le]

theorem bot_absorbs_left (m d : Star → Star → Star)
    (res : ∀ x y z, le (m x y) z ↔ le x (d z y)) (y : Star) : m bot y = bot := by
  have h := (res bot y bot).mpr (Or.inl rfl)
  exact le_antisymm h (Or.inl rfl)

theorem below_right (m d : Star → Star → Star)
    (res : ∀ x y z, le (m x y) z ↔ le x (d z y))
    (unit : ∀ y, m top y = y) (x y : Star) : le (m x y) y := by
  have h := (res top y y).mp (by rw [unit]; exact le_refl _)
  have he : d y y = top := le_antisymm (Or.inr (Or.inl rfl)) h
  exact (res x y y).mpr (by rw [he]; exact Or.inr (Or.inl rfl))

theorem no_right_monotonicity (m d : Star → Star → Star)
    (res : ∀ x y z, le (m x y) z ↔ le x (d z y))
    (unit : ∀ y, m top y = y)
    (meet : ∀ x y, m (d x y) y = inf x y)
    (mono : ∀ x y z, le y z → le (m x y) (m x z)) : False := by
  let x := d (atom 0) top
  let y := d (atom 1) top
  have hx : m x top = atom 0 := meet (atom 0) top
  have hy : m y top = atom 1 := meet (atom 1) top
  have hxb : m x (atom 2) = bot := by
    apply lower_two_atoms (i := 2) (j := 0) (by decide)
    · exact below_right m d res unit _ _
    · rw [← hx]
      exact mono _ _ _ (Or.inr (Or.inl rfl))
  have hyb : m y (atom 2) = bot := by
    apply lower_two_atoms (i := 2) (j := 1) (by decide)
    · exact below_right m d res unit _ _
    · rw [← hy]
      exact mono _ _ _ (Or.inr (Or.inl rfl))
  have h1 := (res x (atom 2) bot).mp (by rw [hxb]; exact le_refl _)
  have h2 := (res y (atom 2) bot).mp (by rw [hyb]; exact le_refl _)
  -- x,y are distinct atoms: neither bottom nor top, by unit and absorption.
  have xa : ∃ i, x = atom i := by
    cases hx' : x with
    | bot => rw [hx', bot_absorbs_left m d res] at hx; contradiction
    | top => rw [hx', unit] at hx; contradiction
    | atom i => exact ⟨i,rfl⟩
  have ya : ∃ i, y = atom i := by
    cases hy' : y with
    | bot => rw [hy', bot_absorbs_left m d res] at hy; contradiction
    | top => rw [hy', unit] at hy; contradiction
    | atom i => exact ⟨i,rfl⟩
  obtain ⟨i,hi⟩ := xa
  obtain ⟨j,hj⟩ := ya
  have hij : i ≠ j := by
    intro hh
    have he : x = y := hi.trans (hh ▸ hj.symm)
    rw [he, hy] at hx
    contradiction
  rw [hi] at h1
  rw [hj] at h2
  have hd := common_upper_two_atoms hij h1 h2
  have h3 := (res top (atom 2) bot).mpr (by rw [hd]; exact le_refl _)
  rw [unit] at h3
  simp [le] at h3

theorem every_star_narhoop_simple (m d : Star → Star → Star)
    (res : ∀ x y z, le (m x y) z ↔ le x (d z y))
    (unit : ∀ y, m top y = y)
    (meet : ∀ x y, m (d x y) y = inf x y)
    (R : Star → Star → Prop)
    (hrefl : ∀ x, R x x)
    (hsymm : ∀ {x y}, R x y → R y x)
    (htrans : ∀ {x y z}, R x y → R y z → R x z)
    (hm : ∀ {x x' y y'}, R x x' → R y y' → R (m x y) (m x' y'))
    (hd : ∀ {x x' y y'}, R x x' → R y y' → R (d x y) (d x' y'))
    (hne : ∃ x y, x ≠ y ∧ R x y) : ∀ x y, R x y := by
  have diag (x : Star) : d x x = top := by
    have h := (res top x x).mp (by rw [unit]; exact le_refl _)
    exact le_antisymm (Or.inr (Or.inl rfl)) h
  have hi {x x' y y'} (hx : R x x') (hy : R y y') : R (inf x y) (inf x' y') := by
    rw [← meet, ← meet]
    exact hm (hd hx hy) hy
  have huniv (h : R top bot) : ∀ x y, R x y := by
    intro x y
    have hx : R x bot := by
      have hh := hi h (hrefl x)
      cases x <;> exact hh
    have hy : R y bot := by
      have hh := hi h (hrefl y)
      cases y <;> exact hh
    exact htrans hx (hsymm hy)
  have collapse (i : Nat) (h : R top (atom i)) : R top bot := by
    by_cases hn : R top bot
    · exact hn
    exfalso
    have h1 : R (atom (i+1)) bot := by
      have hh := hi h (hrefl (atom (i+1)))
      simpa [inf] using hh
    have h2 : R (atom (i+2)) bot := by
      have hh := hi h (hrefl (atom (i+2)))
      simpa [inf] using hh
    have hz (j : Nat) (hj : R (atom j) bot) : m (atom j) (atom i) = bot := by
      rcases below_atom (below_right m d res unit (atom j) (atom i)) with he | he
      · exact he
      · have hh := hm hj (hrefl (atom i))
        rw [he, bot_absorbs_left m d res] at hh
        exact False.elim (hn (htrans h hh))
    have he1 := (res (atom (i+1)) (atom i) bot).mp (by rw [hz _ h1]; exact le_refl _)
    have he2 := (res (atom (i+2)) (atom i) bot).mp (by rw [hz _ h2]; exact le_refl _)
    have he := common_upper_two_atoms (by omega : i+1 ≠ i+2) he1 he2
    have hh := (res top (atom i) bot).mpr (by rw [he]; exact le_refl _)
    rw [unit] at hh
    simp [le] at hh
  obtain ⟨x,y,hxy,hr⟩ := hne
  have hex : ∃ z, z ≠ top ∧ R top z := by
    have hn : ¬ le x y ∨ ¬ le y x := by
      by_cases h : le x y
      · exact Or.inr (fun h' => hxy (le_antisymm h h'))
      · exact Or.inl h
    rcases hn with h | h
    · refine ⟨d y x, ?_, ?_⟩
      · intro hh
        apply h
        have hle := (res top x y).mpr (by rw [hh]; exact le_refl _)
        rwa [unit] at hle
      · have hh := hd (hrefl y) (hsymm hr)
        simpa [diag] using hh
    · refine ⟨d x y, ?_, ?_⟩
      · intro hh
        apply h
        have hle := (res top y x).mpr (by rw [hh]; exact le_refl _)
        rwa [unit] at hle
      · have hh := hd (hrefl x) hr
        simpa [diag] using hh
  obtain ⟨z,hz,hrz⟩ := hex
  cases z with
  | bot => exact huniv hrz
  | top => contradiction
  | atom i => exact huniv (collapse i hrz)

#print axioms residuation
#print axioms order_law
#print axioms left_identities
#print axioms one_generator
#print axioms simple
#print axioms no_right_monotonicity
#print axioms every_star_narhoop_simple

end NarhoopStarAgent85
