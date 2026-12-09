import Std

namespace KernelPaletteAgent54
variable {V : Type} [DecidableEq V]
abbrev Edge (V : Type) := V × V

-- Edge occurrences are distinct in H (which is simple); incidence counts both ends.
def incident (e : Edge V) (v : V) : Bool :=
  xor (decide (e.1 = v)) (decide (e.2 = v))

def parity (bits : Edge V → Bool) (v : V) : List (Edge V) → Bool
  | [] => false
  | e :: G => xor (bits e && incident e v) (parity bits v G)

def flip (bits : Edge V → Bool) (e : Edge V) : Edge V → Bool :=
  fun f => if f = e then !(bits f) else bits f

-- A zero quotient label must be lifted with the nonzero kernel bit.
def valid (G : List (Edge V)) (nz bits : Edge V → Bool) : Prop :=
  ∀ e ∈ G, nz e = false → bits e = true

theorem initial_valid (G : List (Edge V)) (nz : Edge V → Bool) :
    valid G nz (fun e => !(nz e)) := by
  intro e _ he
  simp [he]

theorem flip_valid (G : List (Edge V)) (nz bits : Edge V → Bool)
    (e : Edge V) (hn : nz e = true) (h : valid G nz bits) :
    valid G nz (flip bits e) := by
  intro f hf hz
  have hne : f ≠ e := by
    intro eq
    subst f
    simp_all
  simpa [flip,hne] using h f hf hz

theorem parity_flip_not_mem (G : List (Edge V)) (bits : Edge V → Bool)
    (e : Edge V) (v : V) (h : e ∉ G) :
    parity (flip bits e) v G = parity bits v G := by
  induction G with
  | nil => rfl
  | cons f G ih =>
    have hne : f ≠ e := by
      intro eq
      apply h
      simp [eq]
    have ht : e ∉ G := by
      intro hm
      apply h
      simp [hm]
    simp [parity,flip,hne,ih ht]

theorem xor_flip_head (b i z : Bool) :
    xor ((!b) && i) z = xor (xor (b && i) z) i := by
  cases b <;> cases i <;> cases z <;> decide

theorem xor_assoc' (a b c : Bool) : xor a (xor b c) = xor (xor a b) c := by
  cases a <;> cases b <;> cases c <;> decide

theorem flip_parity (G : List (Edge V)) (bits : Edge V → Bool)
    (e : Edge V) (v : V) (hn : G.Nodup) (hm : e ∈ G) :
    parity (flip bits e) v G = xor (parity bits v G) (incident e v) := by
  induction G with
  | nil => simp at hm
  | cons f G ih =>
    have hnd := List.nodup_cons.mp hn
    by_cases hfe : f = e
    · subst f
      rw [parity,parity_flip_not_mem G bits e v hnd.1,parity]
      simp only [flip,if_pos rfl]
      exact xor_flip_head _ _ _
    · have htail : e ∈ G := by
        rcases List.mem_cons.mp hm with he | he
        · exact False.elim (hfe he.symm)
        · exact he
      rw [parity,ih hnd.2 htail,parity]
      simp only [flip,if_neg hfe]
      exact xor_assoc' _ _ _

-- A protected vertex v has a selected nonzero support edge to an unprotected vertex.
-- Flipping that edge toggles the incidence parity at v and at NO other protected vertex.
def exitEdge (G : List (Edge V)) (nz : Edge V → Bool) (P : V → Prop) (v : V) : Prop :=
  ∃ e ∈ G, nz e = true ∧
    ((e.1 = v ∧ ¬ P e.2) ∨ (e.2 = v ∧ ¬ P e.1))

theorem exit_incident (P : V → Prop) (e : Edge V) (v w : V) (hw : P w)
    (h : (e.1 = v ∧ ¬ P e.2) ∨ (e.2 = v ∧ ¬ P e.1)) :
    incident e w = decide (v = w) := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · have hne : e.2 ≠ w := fun eq => h2 (eq ▸ hw)
    simp [incident,h1,hne]
  · have hne : e.1 ≠ w := fun eq => h2 (eq ▸ hw)
    simp [incident,h1,hne]

-- Arbitrary finite target list. Correct all its protected vertex parities to zero;
-- simultaneously preserve every protected vertex outside that list.
theorem correct_protected (G : List (Edge V)) (hn : G.Nodup)
    (nz bits : Edge V → Bool) (hv : valid G nz bits) (P : V → Prop)
    (L : List V) (hL : ∀ v ∈ L, P v ∧ exitEdge G nz P v) :
    ∃ b : Edge V → Bool, valid G nz b ∧
      (∀ v ∈ L, parity b v G = false) ∧
      (∀ v, P v → v ∉ L → parity b v G = parity bits v G) := by
  induction L with
  | nil => exact ⟨bits,hv,by simp,by simp⟩
  | cons a L ih =>
    have ha := hL a (by simp)
    have ht : ∀ v ∈ L, P v ∧ exitEdge G nz P v := by
      intro v hm
      exact hL v (by simp [hm])
    obtain ⟨b,hb,hb0,hbout⟩ := ih ht
    by_cases hz : parity b a G = false
    · refine ⟨b,hb,?_,?_⟩
      · intro w hm
        rcases List.mem_cons.mp hm with rfl | hm
        · exact hz
        · exact hb0 w hm
      · intro w hp hnot
        exact hbout w hp (fun hm => hnot (List.mem_cons_of_mem _ hm))
    · obtain ⟨e,he,heNZ,heout⟩ := ha.2
      refine ⟨flip b e,flip_valid G nz b e heNZ hb,?_,?_⟩
      · intro w hm
        have hw : P w := (hL w hm).1
        rw [flip_parity G b e w hn he,exit_incident P e a w hw heout]
        by_cases haw : a = w
        · subst w
          have htrue : parity b a G = true := by
            cases hbpa : parity b a G <;> simp_all
          simp [htrue]
        · have hwL : w ∈ L := by
            rcases List.mem_cons.mp hm with h | h
            · exact False.elim (haw h.symm)
            · exact h
          simp [haw,hb0 w hwL]
      · intro w hw hnot
        have haw : a ≠ w := by
          intro h
          apply hnot
          simp [h]
        have hwL : w ∉ L := fun hm => hnot (List.mem_cons_of_mem _ hm)
        rw [flip_parity G b e w hn he,exit_incident P e a w hw heout]
        simp [haw,hbout w hw hwL]

-- For a q≡2 mod 4 palette of at most six protected values and at most three
-- earlier-neighbour values, a spare remains whenever q≥c+10.
theorem small_palette_order (c : Nat) (hc : 9 ≤ c) :
    ∃ q : Nat, q % 4 = 2 ∧ 22 ≤ q ∧ c+10 ≤ q ∧ q ≤ c+13 := by
  let b := max 22 (c+10)
  let q := b + ((2 + 4 - b % 4) % 4)
  refine ⟨q,?_,?_,?_,?_⟩ <;> dsimp [q,b] <;> omega

theorem dense_palette_arithmetic (q : Nat) (hq : 22 ≤ q) :
    2*(q-10) > q ∧ q/2-9 ≥ 2 := by omega

theorem small_chromatic_order (c : Nat) (hc : 2 ≤ c) (hC : c ≤ 8) :
    ∃ q : Nat, q % 4 = 2 ∧ 6 ≤ q ∧ c ≤ q/2 ∧ q ≤ c+13 := by
  let m := max c 3
  let q := 2*(m + ((1+2-m%2)%2))
  refine ⟨q,?_,?_,?_,?_⟩ <;> dsimp [q,m] <;> omega

#print axioms initial_valid
#print axioms flip_valid
#print axioms flip_parity
#print axioms exit_incident
#print axioms correct_protected
#print axioms small_palette_order
#print axioms dense_palette_arithmetic
#print axioms small_chromatic_order
end KernelPaletteAgent54
