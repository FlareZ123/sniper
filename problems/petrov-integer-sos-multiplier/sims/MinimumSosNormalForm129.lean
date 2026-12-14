import MinimumSosLength129
import SignedSupport129

/-!
Complete signed-coordinate normalization from literal quadratic coefficients.
The only input about a representation is equality of all five actual square-
sum coefficients. Every support moment is derived from that equality.
-/

namespace MinimumSosNormalForm129

set_option maxRecDepth 10000
set_option maxHeartbeats 0

abbrev Quad := MinimumSosLength129.Quad
abbrev Row := SignedSupport129.Row

/-- Actual (A,V,Z) row, with U=C+(m^2-1)A and Z=U-(m-1)V. -/
def toRow (m : Int) (p : Quad) : Row :=
  ⟨p.a, p.b, p.c + (m*m-1)*p.a - (m-1)*p.b⟩

/-- Inverse change back to the literal coefficients of a polynomial in X. -/
def fromRow (m : Int) (r : Row) : Quad :=
  ⟨r.a, r.v, r.z - (m*m-1)*r.a + (m-1)*r.v⟩

theorem from_to_row (m : Int) (p : Quad) : fromRow m (toRow m p) = p := by
  cases p
  simp [toRow, fromRow, MinimumSosLength129.Quad.mk.injEq] <;> grind

/-- This map changes only the sign of each original polynomial. -/
def orientQuad (m : Int) (p : Quad) : Quad :=
  if p.b < 0 ∨ (p.b = 0 ∧ p.c + (m*m-1)*p.a - (m-1)*p.b < 0)
  then ⟨-p.a, -p.b, -p.c⟩ else p

theorem orientQuad_signed (m : Int) (p : Quad) :
    orientQuad m p = p ∨ orientQuad m p = ⟨-p.a, -p.b, -p.c⟩ := by
  by_cases h : p.b < 0 ∨ (p.b = 0 ∧ p.c + (m*m-1)*p.a - (m-1)*p.b < 0)
  · exact Or.inr (by simp [orientQuad, h])
  · exact Or.inl (by simp [orientQuad, h])

theorem from_oriented_row (m : Int) (p : Quad) :
    fromRow m (SignedSupport129.orient (toRow m p)) = orientQuad m p := by
  by_cases h : p.b < 0 ∨ (p.b = 0 ∧ p.c + (m*m-1)*p.a - (m-1)*p.b < 0)
  · simp [toRow, fromRow, SignedSupport129.orient, orientQuad, h,
      MinimumSosLength129.Quad.mk.injEq] <;> grind
  · simpa [SignedSupport129.orient, orientQuad, toRow, h] using from_to_row m p

/-- The sign change preserves the square of the actual polynomial evaluation. -/
theorem oriented_square (m : Int) (p : Quad) (x : Int) :
    MinimumSosLength129.qeval (orientQuad m p) x *
        MinimumSosLength129.qeval (orientQuad m p) x =
      MinimumSosLength129.qeval p x * MinimumSosLength129.qeval p x := by
  rcases orientQuad_signed m p with h | h
  · rw [h]
  · rw [h]
    simp only [MinimumSosLength129.qeval]
    grind

/-- Universal exact moment expansions for the actual transformed rows. -/
theorem row_moment_identities (m : Int) (ps : List Quad) :
    SignedSupport129.vnorm (ps.map (toRow m)) = MinimumSosLength129.bb ps ∧
    SignedSupport129.znorm (ps.map (toRow m)) =
      MinimumSosLength129.cc ps +
      (m*m-1)*(m*m-1)*MinimumSosLength129.aa ps +
      (m-1)*(m-1)*MinimumSosLength129.bb ps +
      2*(m*m-1)*MinimumSosLength129.ac ps -
      2*(m-1)*MinimumSosLength129.bc ps -
      2*(m*m-1)*(m-1)*MinimumSosLength129.ab ps ∧
    SignedSupport129.vdotz (ps.map (toRow m)) =
      MinimumSosLength129.bc ps + (m*m-1)*MinimumSosLength129.ab ps -
      (m-1)*MinimumSosLength129.bb ps ∧
    SignedSupport129.adotv (ps.map (toRow m)) = MinimumSosLength129.ab ps ∧
    SignedSupport129.adotz (ps.map (toRow m)) =
      MinimumSosLength129.ac ps + (m*m-1)*MinimumSosLength129.aa ps -
      (m-1)*MinimumSosLength129.ab ps ∧
    SignedSupport129.anorm (ps.map (toRow m)) = MinimumSosLength129.aa ps := by
  induction ps with
  | nil =>
    simp [SignedSupport129.vnorm, SignedSupport129.znorm, SignedSupport129.vdotz,
      SignedSupport129.adotv, SignedSupport129.adotz, SignedSupport129.anorm,
      SignedSupport129.total, MinimumSosLength129.aa, MinimumSosLength129.ab,
      MinimumSosLength129.ac, MinimumSosLength129.bb, MinimumSosLength129.bc,
      MinimumSosLength129.cc, MinimumSosLength129.total]
  | cons p ps ih =>
    simp only [List.map_cons, toRow,
      SignedSupport129.vnorm, SignedSupport129.znorm, SignedSupport129.vdotz,
      SignedSupport129.adotv, SignedSupport129.adotz, SignedSupport129.anorm,
      SignedSupport129.total, MinimumSosLength129.aa, MinimumSosLength129.ab,
      MinimumSosLength129.ac, MinimumSosLength129.bb, MinimumSosLength129.bc,
      MinimumSosLength129.cc, MinimumSosLength129.total] at *
    grind

/-- All six normalization moments follow from the five literal coefficients. -/
theorem coefficient_moments (m : Int) (hm : 1 ≤ m) (ps : List Quad)
    (hcoeff : MinimumSosLength129.coefficients ps = MinimumSosLength129.target m) :
    SignedSupport129.vnorm (ps.map (toRow m)) = 2 ∧
    SignedSupport129.znorm (ps.map (toRow m)) = 2 ∧
    SignedSupport129.vdotz (ps.map (toRow m)) = 1 ∧
    SignedSupport129.adotv (ps.map (toRow m)) = 0 ∧
    SignedSupport129.adotz (ps.map (toRow m)) = -1 ∧
    SignedSupport129.anorm (ps.map (toRow m)) = 4*m-2 := by
  have h4 := congrArg MinimumSosLength129.Coeff5.c4 hcoeff
  have h3 := congrArg MinimumSosLength129.Coeff5.c3 hcoeff
  have h2 := congrArg MinimumSosLength129.Coeff5.c2 hcoeff
  have h1 := congrArg MinimumSosLength129.Coeff5.c1 hcoeff
  have h0 := congrArg MinimumSosLength129.Coeff5.c0 hcoeff
  change MinimumSosLength129.aa ps = 4*m-2 at h4
  change 2*MinimumSosLength129.ab ps = 0 at h3
  change MinimumSosLength129.bb ps + 2*MinimumSosLength129.ac ps =
    -2*(4*m-2)*(m*m-1) at h2
  change 2*MinimumSosLength129.bc ps = 4*m-2 at h1
  change MinimumSosLength129.cc ps =
    (4*m-2)*((m*m-1)*(m*m-1)+m) at h0
  have hbb := MinimumSosLength129.minimum_linear_norm_two m hm ps hcoeff
  have hab : MinimumSosLength129.ab ps = 0 := by omega
  have hbc : MinimumSosLength129.bc ps = 2*m-1 := by omega
  have hac : MinimumSosLength129.ac ps = -(4*m-2)*(m*m-1)-1 := by
    rw [hbb] at h2
    grind
  have hi := row_moment_identities m ps
  rw [h4, hab, hac, hbb, hbc, h0] at hi
  grind

/-- Arbitrarily many extra integer multiples of q are retained, including zero
ones if the input list had zero polynomial summands. -/
def canonicalList (m t : Int) (tail : List Int) : List Quad :=
  ⟨t, 1, m-(m*m-1)*t⟩ ::
  ⟨-t, 1, m-1+(m*m-1)*t⟩ ::
  ⟨-(t+1), 0, 1+(m*m-1)*(t+1)⟩ ::
  tail.map (fun a => ⟨a, 0, -(m*m-1)*a⟩)

theorem from_zero_rows (m : Int) (tail : List Int) :
    (SignedSupport129.zeroRows tail).map (fromRow m) =
      tail.map (fun a => (⟨a, 0, -(m*m-1)*a⟩ : Quad)) := by
  induction tail with
  | nil => rfl
  | cons a tail ih =>
    simp only [SignedSupport129.zeroRows, List.map_cons] at *
    rw [ih]
    simp [fromRow] <;> grind

theorem from_canonical_rows (m t : Int) (tail : List Int) :
    (SignedSupport129.Row.mk t 1 1 :: SignedSupport129.Row.mk (-t) 1 0 ::
      SignedSupport129.Row.mk (-1-t) 0 1 :: SignedSupport129.zeroRows tail).map (fromRow m) =
      canonicalList m t tail := by
  have hfirst : fromRow m (SignedSupport129.Row.mk t 1 1) =
      (⟨t, 1, m-(m*m-1)*t⟩ : Quad) := by
    simp [fromRow, MinimumSosLength129.Quad.mk.injEq] <;> grind
  have hsecond : fromRow m (SignedSupport129.Row.mk (-t) 1 0) =
      (⟨-t, 1, m-1+(m*m-1)*t⟩ : Quad) := by
    simp [fromRow, MinimumSosLength129.Quad.mk.injEq] <;> grind
  have hthird : fromRow m (SignedSupport129.Row.mk (-1-t) 0 1) =
      (⟨-(t+1), 0, 1+(m*m-1)*(t+1)⟩ : Quad) := by
    simp [fromRow, MinimumSosLength129.Quad.mk.injEq] <;> grind
  simp only [List.map_cons, hfirst, hsecond, hthird, from_zero_rows, canonicalList]

/-- Literal coefficients force the complete signed-permutation normal form. -/
theorem polynomial_normal_form (m : Int) (hm : 1 ≤ m) (ps : List Quad)
    (hcoeff : MinimumSosLength129.coefficients ps = MinimumSosLength129.target m) :
    ∃ (t : Int) (tail : List Int),
      (ps.map (orientQuad m)).Perm (canonicalList m t tail) ∧
      SignedSupport129.squareSum tail = 4*m-3-3*t*t-2*t ∧
      ps.length = tail.length + 3 := by
  rcases coefficient_moments m hm ps hcoeff with ⟨hv, hz, hd, hav, haz, ha⟩
  rcases SignedSupport129.signed_support_normal_form_with_norm m
      (ps.map (toRow m)) hv hz hd hav haz ha with ⟨t, tail, hp, hres, hlen⟩
  have hmap := hp.map (fromRow m)
  have hleft : ((ps.map (toRow m)).map SignedSupport129.orient).map (fromRow m) =
      ps.map (orientQuad m) := by
    simp only [List.map_map, Function.comp_def, from_oriented_row]
  rw [hleft, from_canonical_rows] at hmap
  refine ⟨t, tail, hmap, hres, ?_⟩
  simpa only [List.length_map] using hlen

/-- The three distinguished normal-form polynomials are all nonzero. -/
theorem canonical_heads_nonzero (m t : Int) :
    (⟨t, 1, m-(m*m-1)*t⟩ : Quad) ≠ ⟨0,0,0⟩ ∧
    (⟨-t, 1, m-1+(m*m-1)*t⟩ : Quad) ≠ ⟨0,0,0⟩ ∧
    (⟨-(t+1), 0, 1+(m*m-1)*(t+1)⟩ : Quad) ≠ ⟨0,0,0⟩ := by
  constructor
  · intro h
    have hb := congrArg MinimumSosLength129.Quad.b h
    change (1 : Int) = 0 at hb
    omega
  constructor
  · intro h
    have hb := congrArg MinimumSosLength129.Quad.b h
    change (1 : Int) = 0 at hb
    omega
  · intro h
    have ha := congrArg MinimumSosLength129.Quad.a h
    have hc := congrArg MinimumSosLength129.Quad.c h
    change -(t+1) = 0 at ha
    change 1+(m*m-1)*(t+1) = 0 at hc
    have ht : t = -1 := by omega
    rw [ht] at hc
    simp at hc

#print axioms orientQuad_signed
#print axioms oriented_square
#print axioms coefficient_moments
#print axioms polynomial_normal_form
#print axioms canonical_heads_nonzero

end MinimumSosNormalForm129
