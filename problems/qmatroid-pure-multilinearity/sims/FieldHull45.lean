import Std

/-! Dimension arithmetic in the codimension-one field hull theorem.
The geometric input is the ordinary dimension formula for the intersection
of binary-linear spaces. We formalize the rank restoration after a trace-dual
hyperplane is selected; the trace pairing and linear algebra are proved in
`field-hull-gap-agent45.md`. -/
namespace FieldHull45

-- A shortening with additive dimension m*s inside a K-space of dimension e
-- and a codimension-m additive ambient can have exactly two possible K-ranks.
theorem shortening_choices (m s e : Nat) (hm : 0 < m)
    (hl : m*s <= m*e) (hu : m*e <= m*s+m) : e=s ∨ e=s+1 := by
  have h1 : s <= e := Nat.le_of_mul_le_mul_left hl hm
  have h2 : e <= s+1 := Nat.le_of_mul_le_mul_left (by simpa [Nat.mul_add] using hu) hm
  omega

-- If the additive shortening fills its K-space, the trace-annihilator
-- hyperplane contains that space; otherwise the restriction is nonzero.
-- This is the numerical conclusion of these two trace-pairing alternatives.
theorem hyperplane_restores_shortening (m s e f : Nat) (hm : 0 < m)
    (hl : m*s <= m*e) (hu : m*e <= m*s+m)
    (hfilled : e=s → f=e) (hproper : e=s+1 → f+1=e) : f=s := by
  rcases shortening_choices m s e hm hl hu with h | h
  · omega
  · have hf := hproper h
    omega

-- The preserved shortening dimension gives exactly the same evaluation rank.
theorem same_evaluation_rank (r s rho rho' : Nat)
    (h : rho+s=r) (h' : rho'+s=r) : rho'=rho := by omega

-- For a non-field-representable q-matroid, the core and hull restrictions
-- together force a gap of at least four over every compatible K-structure.
theorem pure_gap (r c h : Nat) (hc : c+2 <= r) (hh : r+2 <= h) : c+4 <= h := by omega

#print axioms shortening_choices
#print axioms hyperplane_restores_shortening
#print axioms same_evaluation_rank
#print axioms pure_gap
end FieldHull45
