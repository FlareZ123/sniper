import Std

namespace CycleCore140

abbrev Color := Fin 4

def fourColors : List Color := [0, 1, 2, 3]

def pairList (x nu : Bool) : List Color :=
  if x == nu then [1, 2] else [3, 0]

def tripleList (missing : Color) : List Color :=
  fourColors.filter (fun c => c != missing)

/-- A three-residue relay list always avoids any two prescribed residues. -/
theorem triple_list_avoids_two (missing a b : Color) :
    ∃ c, c ∈ tripleList missing ∧ c ≠ a ∧ c ≠ b := by
  decide +revert

/-- A two-residue relay list always has a choice different from one predecessor. -/
theorem pair_list_avoids_one (x nu : Bool) (previous : Color) :
    ∃ c, c ∈ pairList x nu ∧ c ≠ previous := by
  decide +revert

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

#print axioms triple_list_avoids_two
#print axioms pair_list_avoids_one
#print axioms odd_relay_pairs_disjoint
#print axioms xorAll_zipWith_xor
#print axioms phase_parity_is_total_sign
#print axioms odd_relay_pair_nodup
#print axioms even_relay_triple_length

end CycleCore140
