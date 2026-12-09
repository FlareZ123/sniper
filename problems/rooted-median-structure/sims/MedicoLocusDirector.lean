import Std

/-! Core metric arithmetic for the unrestricted medico-locus theorem.
The manuscript supplies the rooted-meet, modular-lattice and graph
projection constructions.  This file checks the pair-offset, interval-lift,
edge-projection, three-gate and final uniqueness steps. -/
namespace MedicoLocusDirector

abbrev Between {V : Type} (d : V → V → Nat) (a b w : V) : Prop :=
  d a w + d w b = d a b

abbrev Med {V : Type} (d : V → V → Nat) (a b c w : V) : Prop :=
  Between d a b w ∧ Between d a c w ∧ Between d b c w

structure Metric (V : Type) where
  d : V → V → Nat
  self : ∀ a, d a a = 0
  symm : ∀ a b, d a b = d b a
  zero : ∀ a b, d a b = 0 → a = b
  tri : ∀ a b c, d a c ≤ d a b + d b c

variable {V : Type} (M : Metric V)

/-- The gate equations imply that the projection is nonexpansive. -/
theorem gate_nonexpansive (x y p q : V)
    (hx : M.d x q = M.d x p + M.d p q)
    (hy : M.d y p = M.d y q + M.d q p) :
    M.d p q ≤ M.d x y := by
  have t1 := M.tri x y q
  have t2 := M.tri y x p
  have s1 := M.symm y x
  have s2 := M.symm q p
  omega

/-- On an edge moving toward both interval endpoints, both gate images
    have the same distance from the first endpoint.  Bipartiteness forces
    the two adjacent-or-equal gate images to coincide. -/
theorem common_descent_projection (a b x y p q : V) (sx sy : Nat)
    (hax : M.d a x = M.d a p + sx) (hbx : M.d b x = M.d b p + sx)
    (hay : M.d a y = M.d a q + sy) (hby : M.d b y = M.d b q + sy)
    (hp : M.d a p + M.d b p = M.d a b)
    (hq : M.d a q + M.d b q = M.d a b)
    (ha : M.d a y + 1 = M.d a x) (hb : M.d b y + 1 = M.d b x)
    (hne : M.d p q ≤ 1)
    (bip : M.d p q = 1 → M.d a p ≠ M.d a q) : p = q := by
  have he : M.d a p = M.d a q := by omega
  by_cases h : M.d p q = 0
  · exact M.zero p q h
  · exact False.elim (bip (by omega) he)

/-- Same offset calculation, with the necessary rank order explicit. -/
theorem equal_pair_offsets (hp ht ha hb sx sy sg sz D : Nat)
    (hle : ha ≤ hb) (modular : hp + ht = ha + hb)
    (first : D + 2 * (ha + sg) = hp + ht + sx + sy)
    (second : D + 2 * sz + hp + ht = 2 * hb + sx + sy) :
    sg = sz ∧ D + 2 * sg = hb - ha + sx + sy := by omega

/-- A point of the pair interval has offset at least the endpoint offset,
    with equality precisely on the gate-to-gate interval. -/
theorem offset_minimal (a b w : V) (s s0 A B H : Nat)
    (h1 : M.d a w + A + s0 = H + s)
    (h2 : M.d w b + H + s0 = B + s)
    (h3 : M.d a b + A = B) :
    s0 ≤ s ∧ (s = s0 ↔ Between M.d a b w) := by
  have t := M.tri a w b
  unfold Between
  omega

/-- An isometric endpoint projection cannot lose length at intermediate
    points, and the rank offset stays constant there. -/
theorem lift_constant_offset (a b w A B W : V) (s0 s : Nat)
    (hw : Between M.d a b w)
    (hAB : M.d A B = M.d a b)
    (hAW : M.d A W ≤ M.d a w) (hWB : M.d W B ≤ M.d w b)
    (hr : M.d a w + s0 = M.d A W + s) :
    s = s0 ∧ M.d A W = M.d a w ∧ M.d W B = M.d w b := by
  have t := M.tri A W B
  unfold Between at hw
  omega

/-- Once the two-root projection is isometric on the gate interval,
    membership in the original pair interval is equivalent to membership
    in the projected pair interval. -/
theorem lift_pair_interval (x y w p t v : V) (sx sy s0 : Nat)
    (hx : M.d x w + s0 = M.d p v + sx)
    (hy : M.d w y + s0 = M.d v t + sy)
    (hp : M.d x y + 2 * s0 = M.d p t + sx + sy) :
    Between M.d x y w ↔ Between M.d p t v := by
  unfold Between
  omega

/-- The arm lengths determine the three-gate median lengths. -/
theorem three_gate_lengths (a b c w : V) (A B C : Nat)
    (hm : Med M.d a b c w)
    (hab : M.d a b = A + B) (hac : M.d a c = A + C)
    (hbc : M.d b c = B + C) :
    M.d a w = A ∧ M.d b w = B ∧ M.d c w = C := by
  rcases hm with ⟨h1,h2,h3⟩
  unfold Between at h1 h2 h3
  have s1 := M.symm w b
  have s2 := M.symm w c
  omega

/-- Lifting a projected median at the minimal offset gives the original
    median; triangle inequalities force both remaining interval equalities. -/
theorem lifted_median (m x y u : V) (s0 sx sy dx dy D delta : Nat)
    (hu : Between M.d x y u)
    (hx : M.d m x = sx + dx) (hy : M.d m y = sy + dy)
    (hxy : M.d x y + 2 * s0 = D + sx + sy)
    (hd : dx + dy = D + 2 * delta)
    (hm : M.d m u = s0 + delta) : Med M.d m x y u := by
  have t1 := M.tri m u x
  have t2 := M.tri m u y
  have s1 := M.symm x u
  unfold Between at hu
  refine ⟨?_, ?_, hu⟩ <;> unfold Between <;> omega

/-- A second median must have both minimal offset and minimal projected
    distance, so injectivity of the lift gives uniqueness. -/
theorem lift_unique (u w : V) (s0 s delta distance : Nat)
    (hs : s0 ≤ s) (hd : delta ≤ distance)
    (he : s + distance = s0 + delta)
    (hinj : s = s0 → distance = delta → w = u) : w = u := by
  exact hinj (by omega) (by omega)

#print axioms gate_nonexpansive
#print axioms common_descent_projection
#print axioms equal_pair_offsets
#print axioms offset_minimal
#print axioms lift_constant_offset
#print axioms lift_pair_interval
#print axioms three_gate_lengths
#print axioms lifted_median
#print axioms lift_unique
end MedicoLocusDirector
