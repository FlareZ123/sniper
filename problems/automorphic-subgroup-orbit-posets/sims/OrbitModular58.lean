import Std

set_option warningAsError true

namespace OrbitModular58

/-- The order/rank interface of the orbit poset of subgroups of a finite p-group.
    Rank is log_p of subgroup order. The group-theoretic derivation is in the manuscript. -/
structure RankedOrder (P : Type) where
  le : P → P → Prop
  rank : P → Nat
  trans : ∀ {a b c}, le a b → le b c → le a c
  rankMono : ∀ {a b}, le a b → rank a ≤ rank b
  rankEq : ∀ {a b}, le a b → rank a = rank b → a = b

variable {P : Type}

/-- Distinct rank-one objects require every common upper bound to have rank >= 2. -/
theorem two_atoms_upper (R : RankedOrder P) {a b u : P}
    (ha : R.rank a = 1) (hb : R.rank b = 1) (hne : a ≠ b)
    (hau : R.le a u) (hbu : R.le b u) : 2 ≤ R.rank u := by
  have h1 := R.rankMono hau
  have h2 := R.rankMono hbu
  by_cases hn : 2 ≤ R.rank u
  · exact hn
  · have hu : R.rank u = 1 := by omega
    exact False.elim (hne ((R.rankEq hau (ha.trans hu.symm)).trans
      (R.rankEq hbu (hb.trans hu.symm)).symm))

/-- Two distinct rank-two common uppers rule out a join, without assumptions
    about all higher objects or the group action. -/
theorem double_rank_two_no_join (R : RankedOrder P) {a b c d : P}
    (ha : R.rank a = 1) (hb : R.rank b = 1) (hab : a ≠ b)
    (hc : R.rank c = 2) (hd : R.rank d = 2) (hcd : c ≠ d)
    (hac : R.le a c) (hbc : R.le b c)
    (had : R.le a d) (hbd : R.le b d) :
    ¬ ∃ j, R.le a j ∧ R.le b j ∧
      (∀ u, R.le a u → R.le b u → R.le j u) := by
  rintro ⟨j, haj, hbj, hj⟩
  have hjc := hj c hac hbc
  have hjd := hj d had hbd
  have hlow := two_atoms_upper R ha hb hab haj hbj
  have hhigh := R.rankMono hjc
  have hjr : R.rank j = 2 := by omega
  exact hcd ((R.rankEq hjc (hjr.trans hc.symm)).symm.trans
    (R.rankEq hjd (hjr.trans hd.symm)))

/-- Rank equality in a modular lattice is the only modular-specific input.
    A noncommuting projected-line pair has no rank-two common upper below
    its generated rank-three subgroup. -/
theorem noncommuting_line_obstruction (R : RankedOrder P)
    {a b j m top : P}
    (ha : R.rank a = 1) (hb : R.rank b = 1)
    (hm : R.rank m = 0)
    (hmod : R.rank j + R.rank m = R.rank a + R.rank b)
    (haj : R.le a j) (hbj : R.le b j) (hjt : R.le j top)
    (hforbid : ∀ u, R.le a u → R.le b u → R.le u top → R.rank u ≠ 2) : False := by
  exact hforbid j haj hbj hjt (by omega)

/-- A commuting plane and a noncommuting plane sharing an atom have ranks 2,3,
    meet rank 1, but any upper inside their generated triple has rank >= 5. -/
theorem triple_plane_obstruction (R : RankedOrder P)
    {a b j m top : P}
    (ha : R.rank a = 2) (hb : R.rank b = 3)
    (hm : R.rank m = 1)
    (hmod : R.rank j + R.rank m = R.rank a + R.rank b)
    (haj : R.le a j) (hbj : R.le b j) (hjt : R.le j top)
    (hforbid : ∀ u, R.le a u → R.le b u → R.le u top → 5 ≤ R.rank u) : False := by
  have h5 := hforbid j haj hbj hjt
  omega

/-- The dimension accounting underlying the triple-plane obstruction:
    projection rank is three and commutator span forces central rank >= two. -/
theorem triple_rank_lower (total projected central : Nat)
    (h : total = projected + central) (hp : 3 ≤ projected) (hc : 2 ≤ central) :
    5 ≤ total := by omega

/-- Abstract kernel-inclusion step for pointwise-collinear linear maps.
    `onLine x a` means x lies on the scalar line of a (zero allowed).
    The subtraction and independent-line intersection laws hold in any vector space.
    Unlike the naive claim, pointwise information is only assumed when f(x) != 0. -/
theorem collinear_kernel_inclusion {V D : Type}
    (addV : V → V → V) (addD : D → D → D) (zero : D)
    (f g : V → D) (onLine : D → D → Prop)
    (fadd : ∀ x y, f (addV x y) = addD (f x) (f y))
    (gadd : ∀ x y, g (addV x y) = addD (g x) (g y))
    (rightZero : ∀ x, addD x zero = x)
    (subtractLine : ∀ x y a, onLine x a → onLine (addD x y) a → onLine y a)
    (pointwise : ∀ x, f x ≠ zero → onLine (g x) (f x))
    (a b : V) (ha : f a ≠ zero) (hb : f b ≠ zero)
    (disjoint : ∀ z, onLine z (f a) → onLine z (f b) → z = zero)
    {k : V} (hk : f k = zero) : g k = zero := by
  have hfa : f (addV a k) = f a := by rw [fadd, hk, rightZero]
  have hfb : f (addV b k) = f b := by rw [fadd, hk, rightZero]
  have hpa := pointwise (addV a k) (hfa ▸ ha)
  have hpb := pointwise (addV b k) (hfb ▸ hb)
  rw [hfa, gadd] at hpa
  rw [hfb, gadd] at hpb
  exact disjoint (g k) (subtractLine (g a) (g k) (f a) (pointwise a ha) hpa)
    (subtractLine (g b) (g k) (f b) (pointwise b hb) hpb)

/-- A line-preserving linear self-map of an image of dimension >= 2 has one
    scalar on all nonzero vectors. The hypotheses spell out the two-vector
    coefficient comparison and the independent-vector bridge. -/
theorem one_scalar_on_image {D K : Type}
    (add : D → D → D) (zero : D) (scale : K → D → D)
    (indep : D → D → Prop) (T : D → D) (c : D → K)
    (addT : ∀ x y, T (add x y) = add (T x) (T y))
    (diag : ∀ x, T x = scale (c x) x)
    (compare : ∀ x y a b z, indep x y →
      add (scale a x) (scale b y) = scale z (add x y) → a = z ∧ b = z)
    (bridge : ∀ x y, x ≠ zero → y ≠ zero →
      x = y ∨ indep x y ∨ ∃ z, indep x z ∧ indep y z)
    (a : D) (ha : a ≠ zero) : ∀ x, x ≠ zero → c x = c a := by
  have step : ∀ x y, indep x y → c x = c y := by
    intro x y hxy
    have h := addT x y
    rw [diag (add x y), diag x, diag y] at h
    have q := compare x y (c x) (c y) (c (add x y)) hxy h.symm
    exact q.1.trans q.2.symm
  intro x hx
  rcases bridge x a hx ha with he | hi | ⟨z, hxz, haz⟩
  · exact congrArg c he
  · exact step x a hi
  · exact (step x z hxz).trans (step a z haz).symm

/-- Row multipliers of alternating bilinear forms agree across every nonzero
    bracket; two common-neighbor steps suffice to make the scalar global. -/
theorem global_row_multiplier {V D K : Type}
    (zeroV : V) (zeroD : D) (B : V → V → D) (c : V → K)
    (sameEdge : ∀ x y, B x y ≠ zeroD → c x = c y)
    (common : ∀ x y, x ≠ zeroV → y ≠ zeroV →
      ∃ z, B x z ≠ zeroD ∧ B y z ≠ zeroD)
    (a : V) (ha : a ≠ zeroV) : ∀ x, x ≠ zeroV → c x = c a := by
  intro x hx
  obtain ⟨z, hxz, haz⟩ := common x a hx ha
  exact (sameEdge x z hxz).trans (sameEdge a z haz).symm

#print axioms two_atoms_upper
#print axioms double_rank_two_no_join
#print axioms noncommuting_line_obstruction
#print axioms triple_plane_obstruction
#print axioms triple_rank_lower
#print axioms collinear_kernel_inclusion
#print axioms one_scalar_on_image
#print axioms global_row_multiplier

end OrbitModular58
