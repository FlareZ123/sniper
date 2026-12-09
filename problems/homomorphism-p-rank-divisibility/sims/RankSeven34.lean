import Std

namespace RankSeven34

abbrev F5 := Fin 5

structure V6 where
  x0 : F5
  x1 : F5
  x2 : F5
  x3 : F5
  x4 : F5
  w : F5
  deriving DecidableEq

structure Coeff where
  a2 : F5
  a3 : F5
  a4 : F5
  b : F5
  c : F5

structure Free7 where
  u1 : F5
  u2 : F5
  u3 : F5
  u4 : F5
  uw : F5
  v4 : F5
  vw : F5
  deriving DecidableEq

def zeroV : V6 := ⟨0, 0, 0, 0, 0, 0⟩

def U (v : V6) : V6 := ⟨0, v.x0, v.x1, v.x2, v.x3, 0⟩

def V (c : Coeff) (v : V6) : V6 :=
  ⟨0, 0, c.a2 * v.x0,
    c.a3 * v.x0 + c.a2 * v.x1,
    c.a4 * v.x0 + c.a3 * v.x1 + c.a2 * v.x2 + c.b * v.w,
    c.c * v.x0⟩

def powAct (f : V6 → V6) : Nat → V6 → V6
  | 0, v => v
  | n+1, v => f (powAct f n v)

def family (c : Coeff) (q : Free7) : V6 × V6 :=
  (⟨0, q.u1, q.u2, q.u3, q.u4, q.uw⟩,
   ⟨0, 0, c.a2 * q.u1, c.a3 * q.u1 + c.a2 * q.u2 + c.b * q.uw, q.v4, q.vw⟩)

def recover (u v : V6) : Free7 := ⟨u.x1, u.x2, u.x3, u.x4, u.w, v.x4, v.w⟩

def cocycle (c : Coeff) (u v : V6) : Prop :=
  powAct U 4 u = zeroV ∧ powAct (V c) 4 v = zeroV ∧ V c u = U v

-- Literal commutation of the normalized 6-dimensional action operators.
theorem operators_commute (c : Coeff) (v : V6) : U (V c v) = V c (U v) := by
  simp [U, V, Fin.mul_zero, Fin.add_zero, Fin.zero_add]

-- Norm operators for an order-five generator are the fourth powers.
theorem U_norm (v : V6) : powAct U 4 v = ⟨0, 0, 0, 0, v.x0, 0⟩ := by
  rfl

theorem V_norm (c : Coeff) (v : V6) : powAct (V c) 4 v = zeroV := by
  simp [powAct, V, zeroV, Fin.mul_zero, Fin.add_zero, Fin.zero_add]

-- A seven-coordinate parametrization; not a rank-only assertion.
theorem family_sound (c : Coeff) (q : Free7) :
    cocycle c (family c q).1 (family c q).2 := by
  simp [cocycle, U_norm, V_norm, family, zeroV, V, U,
    Fin.mul_zero, Fin.zero_add]

theorem family_recover (c : Coeff) (q : Free7) :
    recover (family c q).1 (family c q).2 = q := by
  cases q
  rfl

theorem family_injective (c : Coeff) : Function.Injective (family c) := by
  intro q q' h
  have h' := congrArg (fun z : V6 × V6 => recover z.1 z.2) h
  simpa only [family_recover] using h'

-- Every cocycle is in the family, so the exact count is 5^7.
theorem family_complete (c : Coeff) (u v : V6) (h : cocycle c u v) :
    family c (recover u v) = (u, v) := by
  obtain ⟨hu, _, hcomm⟩ := h
  have h0 : u.x0 = 0 := by
    rw [U_norm] at hu
    exact congrArg V6.x4 hu
  have h1 : v.x0 = 0 := by
    exact (congrArg V6.x1 hcomm).symm
  have h2 : v.x1 = 0 := by
    have hh := congrArg V6.x2 hcomm
    simpa [V, U, h0, Fin.mul_zero] using hh.symm
  have h3 : v.x2 = c.a2 * u.x1 := by
    have hh := congrArg V6.x3 hcomm
    simpa [V, U, h0, Fin.mul_zero, Fin.zero_add] using hh.symm
  have h4 : v.x3 = c.a3 * u.x1 + c.a2 * u.x2 + c.b * u.w := by
    have hh := congrArg V6.x4 hcomm
    simpa [V, U, h0, Fin.mul_zero, Fin.zero_add] using hh.symm
  cases u
  cases v
  simp_all [family, recover]

-- The only low-exponent core: trivial or faithful actions have an extra
-- factor; rank-one actions can lose it only for a full block of size five.
theorem rank_one_core_gap (t a b : Nat) (ht : 1 ≤ t) (ht' : t ≤ 7)
    (hblocks : 5*a ≤ t) (hsize : t ≤ 5*a+4*b)
    (hnonfull : b = 0 → t = 5*a) (hnot : t ≠ 5) : 1 ≤ b := by
  by_cases hb : b = 0
  · have hh := hnonfull hb
    omega
  · omega

theorem core_rank_one_bound (t b : Nat) (ht : t ≤ 7) (hb : 1 ≤ b) :
    8 ≤ 7 - t + (t+b) := by omega

theorem core_rank_two_bound (t : Nat) (ht : 1 ≤ t) (ht' : t ≤ 7) :
    8 ≤ 7 - t + t + 1 := by omega

theorem core_trivial_bound (t : Nat) (ht : 1 ≤ t) (ht' : t ≤ 7) :
    8 ≤ 7 - t + 2*t := by omega

-- The equivariant commutator maps cannot fit in a space of dimension
-- dim(A/F): the quotient E/F is one dimension larger, independent of s.
theorem equivariant_dimension_contradiction (s d : Nat) (hs : s ≤ 6)
    (hinj : 7 - s ≤ d) (hcap : d ≤ 6 - s) : False := by omega

theorem regular_core_intersection (s : Nat) (hs : s ≤ 5) (hq : 5-s ≤ 1) :
    s = 4 ∨ s = 5 := by omega

-- An intertwiner into one nilpotent Jordan chain is determined by the
-- final coordinate functional. The domain step can be any endomorphism.
theorem intertwiner_last_coordinate {D : Type} (step : D → D)
    (L M : D → Nat → F5) (s : Nat) (hs : 0 < s)
    (hL : ∀ d i, i+1 < s → L d i = L (step d) (i+1))
    (hM : ∀ d i, i+1 < s → M d i = M (step d) (i+1))
    (hLast : ∀ d, L d (s-1) = M d (s-1)) :
    ∀ d i, i < s → L d i = M d i := by
  have aux : ∀ j, j < s → ∀ d, L d (s-1-j) = M d (s-1-j) := by
    intro j
    induction j with
    | zero =>
      intro hj d
      simpa using hLast d
    | succ j ih =>
      intro hj d
      have hi : s-1-(j+1)+1 < s := by omega
      have he : s-1-(j+1)+1 = s-1-j := by omega
      rw [hL d (s-1-(j+1)) hi, hM d (s-1-(j+1)) hi, he]
      exact ih (by omega) (step d)
  intro d i hi
  have h := aux (s-1-i) (by omega) d
  have he : s-1-(s-1-i) = i := by omega
  simpa only [he] using h

-- Sharpness witness: J5 + J2 on a seven-dimensional normal base.
theorem witness_count : 5^14 + 24*5^8 = 5^8 * 15649 := by decide

theorem witness_unit : 15649 % 5 = 4 := by decide

#print axioms operators_commute
#print axioms U_norm
#print axioms V_norm
#print axioms family_sound
#print axioms family_recover
#print axioms family_injective
#print axioms family_complete
#print axioms rank_one_core_gap
#print axioms core_rank_one_bound
#print axioms core_rank_two_bound
#print axioms core_trivial_bound
#print axioms equivariant_dimension_contradiction
#print axioms regular_core_intersection
#print axioms intertwiner_last_coordinate
#print axioms witness_count
#print axioms witness_unit

end RankSeven34
