import Std

namespace CycleCore140

abbrev Color := Fin 4

def fourColors : List Color := [0, 1, 2, 3]

def pairList (x nu : Bool) : List Color :=
  if x == nu then [1, 2] else [3, 0]

def tripleList (missing : Color) : List Color :=
  fourColors.filter (fun c => c != missing)

universe u
variable {α : Type u} [DecidableEq α]

theorem exists_mem_ne_of_nodup_length_two {xs : List α}
    (hnd : xs.Nodup) (hlen : 2 ≤ xs.length) (a : α) :
    ∃ b, b ∈ xs ∧ b ≠ a := by
  cases xs with
  | nil => simp at hlen
  | cons x xs =>
      by_cases hx : x = a
      · subst x
        cases xs with
        | nil => simp at hlen
        | cons y ys =>
            refine ⟨y, by simp, ?_⟩
            intro hy
            subst y
            exact (List.nodup_cons.mp hnd).1 (by simp)
      · exact ⟨x, by simp, hx⟩

theorem exists_mem_ne_two_of_nodup_length_three {xs : List α}
    (hnd : xs.Nodup) (hlen : 3 ≤ xs.length) (a b : α) :
    ∃ c, c ∈ xs ∧ c ≠ a ∧ c ≠ b := by
  cases xs with
  | nil => simp at hlen
  | cons x xs =>
      by_cases hxa : x = a
      · subst x
        have htail : 2 ≤ xs.length := by simpa using hlen
        obtain ⟨c, hc, hcb⟩ := exists_mem_ne_of_nodup_length_two
          (List.nodup_cons.mp hnd).2 htail b
        refine ⟨c, by simp [hc], ?_, hcb⟩
        intro hca
        subst c
        exact (List.nodup_cons.mp hnd).1 hc
      · by_cases hxb : x = b
        · subst x
          have htail : 2 ≤ xs.length := by simpa using hlen
          obtain ⟨c, hc, hca⟩ := exists_mem_ne_of_nodup_length_two
            (List.nodup_cons.mp hnd).2 htail a
          refine ⟨c, by simp [hc], hca, ?_⟩
          intro hcb
          subst c
          exact (List.nodup_cons.mp hnd).1 hc
        · exact ⟨x, by simp, hxa, hxb⟩

def PathColoring : List (List α) → Option α → List α → Prop
  | [], _, [] => True
  | xs :: rest, previous, c :: colors =>
      c ∈ xs ∧ (previous = none ∨ (previous = some c → False)) ∧
        PathColoring rest (some c) colors
  | _, _, _ => False

theorem path_lists_colorable (lists : List (List α))
    (h : ∀ xs, xs ∈ lists → xs.Nodup ∧ 2 ≤ xs.length) :
    ∀ previous, ∃ colors, PathColoring lists previous colors := by
  induction lists with
  | nil =>
      intro previous
      exact ⟨[], by simp [PathColoring]⟩
  | cons xs rest ih =>
      intro previous
      have hx := h xs (by simp)
      have hrest : ∀ ys, ys ∈ rest → ys.Nodup ∧ 2 ≤ ys.length := by
        intro ys hy
        apply h ys
        simp [hy]
      cases previous with
      | none =>
          cases xs with
          | nil => simp at hx
          | cons c cs =>
              obtain ⟨tail, htail⟩ := ih hrest (some c)
              exact ⟨c :: tail, by simp [PathColoring, htail]⟩
      | some p =>
          obtain ⟨c, hc, hne⟩ := exists_mem_ne_of_nodup_length_two hx.1 hx.2 p
          obtain ⟨tail, htail⟩ := ih hrest (some c)
          refine ⟨c :: tail, ?_⟩
          change c ∈ xs ∧ (some p = none ∨ (some p = some c → False)) ∧
            PathColoring rest (some c) tail
          refine ⟨hc, ?_, htail⟩
          right
          intro hpc
          injection hpc with hpc
          exact hne hpc.symm

def CycleTailColoring : List (List α) → α → α → List α → Prop
  | [], _, _, [] => True
  | [xs], previous, first, [c] =>
      c ∈ xs ∧ c ≠ previous ∧ c ≠ first
  | xs :: ys :: rest, previous, first, c :: colors =>
      c ∈ xs ∧ c ≠ previous ∧ CycleTailColoring (ys :: rest) c first colors
  | _, _, _, _ => False

theorem cycle_tail_colorable (lists : List (List α))
    (h : ∀ xs, xs ∈ lists → xs.Nodup ∧ 3 ≤ xs.length) :
    ∀ previous first, ∃ colors, CycleTailColoring lists previous first colors := by
  induction lists with
  | nil =>
      intro previous first
      exact ⟨[], by simp [CycleTailColoring]⟩
  | cons xs rest ih =>
      intro previous first
      have hx := h xs (by simp)
      cases rest with
      | nil =>
          cases xs with
          | nil => simp at hx
          | cons x tail =>
              obtain ⟨c, hc, hprev, hfirst⟩ := exists_mem_ne_two_of_nodup_length_three
                hx.1 hx.2 previous first
              exact ⟨[c], by simp [CycleTailColoring, hc, hprev, hfirst]⟩
      | cons y ys =>
          obtain ⟨c, hc, hprev⟩ := exists_mem_ne_of_nodup_length_two
            hx.1 (by omega) previous
          have hrest : ∀ zs, zs ∈ (y :: ys) → zs.Nodup ∧ 3 ≤ zs.length := by
            intro zs hz
            apply h zs
            simp [hz]
          obtain ⟨tail, htail⟩ := ih hrest c first
          exact ⟨c :: tail, by simp [CycleTailColoring, hc, hprev, htail]⟩

def CycleColoring : List (List α) → List α → Prop
  | xs :: ys :: rest, c0 :: c1 :: tail =>
      c0 ∈ xs ∧ c1 ∈ ys ∧ c0 ≠ c1 ∧ CycleTailColoring rest c1 c0 tail
  | _, _ => False

theorem three_list_cycle_colorable (lists : List (List α))
    (hlen : 3 ≤ lists.length)
    (h : ∀ xs, xs ∈ lists → xs.Nodup ∧ 3 ≤ xs.length) :
    ∃ colors, CycleColoring lists colors := by
  cases lists with
  | nil => simp at hlen
  | cons xs rest =>
      cases rest with
      | nil => simp at hlen
      | cons ys rest =>
          cases rest with
          | nil => simp at hlen
          | cons zs rest =>
              have hx := h xs (by simp)
              have hy := h ys (by simp)
              cases xs with
              | nil => simp at hx
              | cons a as =>
                  obtain ⟨b, hb, hne⟩ := exists_mem_ne_of_nodup_length_two
                    hy.1 (by omega) a
                  have htail : ∀ ws, ws ∈ (zs :: rest) → ws.Nodup ∧ 3 ≤ ws.length := by
                    intro ws hw
                    apply h ws
                    simp [hw]
                  obtain ⟨tail, htailColor⟩ := cycle_tail_colorable (zs :: rest) htail b a
                  refine ⟨a :: b :: tail, ?_⟩
                  change a ∈ (a :: as) ∧ b ∈ ys ∧ a ≠ b ∧
                    CycleTailColoring (zs :: rest) b a tail
                  exact ⟨by simp, hb, hne.symm, htailColor⟩

/-- A three-residue relay list always avoids any two prescribed residues. -/
theorem triple_list_avoids_two (missing a b : Color) :
    ∃ c, c ∈ tripleList missing ∧ c ≠ a ∧ c ≠ b := by
  exact exists_mem_ne_two_of_nodup_length_three
    (by decide +revert) (by decide +revert) a b

/-- A two-residue relay list always has a choice different from one predecessor. -/
theorem pair_list_avoids_one (x nu : Bool) (previous : Color) :
    ∃ c, c ∈ pairList x nu ∧ c ≠ previous := by
  exact exists_mem_ne_of_nodup_length_two
    (by decide +revert) (by decide +revert) previous

/-- Changing the negative indicator changes the odd relay pair to its disjoint complement. -/
theorem odd_relay_pairs_disjoint (x : Bool) :
    ∀ a, a ∈ pairList x false → a ∉ pairList x true := by
  decide +revert

theorem odd_relay_pair_nodup (x nu : Bool) : (pairList x nu).Nodup := by
  decide +revert

theorem odd_relay_pair_length (x nu : Bool) : (pairList x nu).length = 2 := by
  decide +revert

theorem even_relay_triple_length (missing : Color) : (tripleList missing).length = 3 := by
  decide +revert

theorem even_relay_triple_nodup (missing : Color) : (tripleList missing).Nodup := by
  decide +revert

/-- Boolean addition modulo two, written explicitly for kernel reduction. -/
def bxor (a b : Bool) : Bool := if a then !b else b

/-- XOR of a list, with false as the identity. -/
def xorAll : List Bool → Bool
  | [] => false
  | x :: xs => bxor x (xorAll xs)

/-- Pairwise endpoint phases have total xor equal to the xor of all endpoint bits. -/
theorem xorAll_zipWith_xor (xs ys : List Bool) (h : xs.length = ys.length) :
    xorAll (List.zipWith bxor xs ys) = bxor (xorAll xs) (xorAll ys) := by
  induction xs generalizing ys with
  | nil =>
      cases ys with
      | nil => rfl
      | cons y ys => simp at h
  | cons x xs ih =>
      cases ys with
      | nil => simp at h
      | cons y ys =>
          have h' : xs.length = ys.length := by simpa using h
          change bxor (bxor x y) (xorAll (List.zipWith bxor xs ys)) =
            bxor (bxor x (xorAll xs)) (bxor y (xorAll ys))
          rw [ih ys h']
          cases x <;> cases y <;> cases xorAll xs <;> cases xorAll ys <;> rfl

/-- If each edge's endpoint-bit xor is its passive sign, total phase xor is total sign xor. -/
theorem phase_parity_is_total_sign (leftBits rightBits signs : List Bool)
    (hLen : leftBits.length = rightBits.length)
    (hEdge : List.zipWith bxor leftBits rightBits = signs) :
    xorAll signs = bxor (xorAll leftBits) (xorAll rightBits) := by
  rw [← hEdge]
  exact xorAll_zipWith_xor leftBits rightBits hLen

#print axioms exists_mem_ne_of_nodup_length_two
#print axioms exists_mem_ne_two_of_nodup_length_three
#print axioms path_lists_colorable
#print axioms cycle_tail_colorable
#print axioms three_list_cycle_colorable
#print axioms triple_list_avoids_two
#print axioms pair_list_avoids_one
#print axioms odd_relay_pairs_disjoint
#print axioms xorAll_zipWith_xor
#print axioms phase_parity_is_total_sign
#print axioms odd_relay_pair_nodup
#print axioms even_relay_triple_length

end CycleCore140
