import Lean

/-! Universal coefficient/arithmetic core of the two-X capped-square amplifier.
The graph/block tensor and module-valued polynomial interpretation are in the
accompanying analytic manuscript; this file does not formalize those objects. -/
namespace Agent19.CactusSquareAmplifier
set_option maxHeartbeats 0

-- The exact endpoint line condition: every capped row with the correct
-- degree occurs once in an h_(r+2) column, regardless of multiplier split.
theorem line_occurs (r l₁ l₂ i j u v : Nat)
    (hl₁ : l₁ ≤ r+1) (hl₂ : l₂ ≤ r+1)
    (hu : u ≤ l₁) (hv : v ≤ l₂)
    (hdeg : u+v = r+1+i+j) :
    ∃ k : Nat, k ≤ r+1 ∧ u=i+k ∧ v=j+(r+1-k) := by
  refine ⟨u-i, ?_, ?_, ?_⟩ <;> omega

theorem line_unique (i u k k' : Nat)
    (h : u=i+k) (h' : u=i+k') : k=k' := by omega

theorem line_deficit (r l₁ l₂ i j u v s : Nat)
    (hu : u ≤ l₁) (hv : v ≤ l₂)
    (hs : s=(l₁-u)+(l₂-v)) :
    u+v=r+1+i+j ↔ s+(r+1+i+j)=l₁+l₂ := by omega

theorem cap_line_threshold (r s : Nat) :
    (∃ l : Nat, s+(r+1+l)=2*r) ↔ s<r := by
  constructor
  · rintro ⟨l,h⟩; omega
  · intro h; exact ⟨r-1-s, by omega⟩

theorem mixed_line_threshold (r s : Nat) :
    (∃ l : Nat, s+(r+1+l)=2*r+1) ↔ s≤r := by
  constructor
  · rintro ⟨l,h⟩; omega
  · intro h; exact ⟨r-s, by omega⟩

theorem full_line_threshold (r s : Nat) :
    (∃ l : Nat, s+(r+1+l)=2*r+2) ↔ s≤r+1 := by
  constructor
  · rintro ⟨l,h⟩; omega
  · intro h; exact ⟨r+1-s, by omega⟩

-- The extra seam term is the unique row at exponent r+1 on that endpoint;
-- after the seam it has deficit zero, and the other endpoint deficit s+1.
theorem seam_deficit (r i j v s : Nat)
    (hdeg : (r+1)+v=r+1+i+j) (_hv : v≤r)
    (hs : s+i+j+1=r) : r-v=s+1 := by omega

theorem seam_boundary (r i j v : Nat)
    (hdeg : (r+1)+v=r+1+i+j) (h : i+j=r) : v=r := by omega

-- These identities check the four restrictions of the coefficient polynomial
-- F=(X-Y)B^(r+1)+(A-B)((B-Y)H_r(X,B)-B^(r+1)).
-- Here xp,bp represent the respective powers and h the finite geometric sum.
def evalF (x a b y bp h : Int) : Int :=
  (x-y)*bp+(a-b)*((b-y)*h-bp)

theorem restriction_xa (z b y zp bp h : Int)
    (geom : (z-b)*h=zp-bp) :
    evalF z z b y bp h = zp*(b-y) := by
  unfold evalF
  grind

theorem restriction_ab (x z y zp h : Int) :
    evalF x z z y zp h = zp*(x-y) := by
  unfold evalF
  grind

theorem restriction_by (x a z zp h : Int) :
    evalF x a z z zp h = zp*(x-a) := by
  unfold evalF
  grind

theorem restriction_xy (z a b zp bp h : Int)
    (geom : (z-b)*h=zp-bp) :
    evalF z a b z bp h = zp*(b-a) := by
  unfold evalF
  grind

-- The apparent B^(r+1) coefficient cancels before capping variables.
theorem top_B_cancel (x y : Int) : (x-y)-(x-y)=0 := by omega

-- Integrality of the seam functional: weights 0,r,1 on VV,WV/VW,WW
-- force every VV column contribution to be zero modulo r^2.
theorem double_seam_multiple (r a b : Int) :
    r*r*a + r*(r*b) = (r*r)*(a+b) := by grind

theorem single_seam_cancel (r a b : Int) (h : a+b=0) :
    r*a+r*b=0 := by grind

-- Coefficient comparisons in the module-valued dual-line argument. These
-- are the scalar shadow of the argument, with no division by a coefficient.
theorem restriction_coefficients (c20 c11 c02 c10 c01 c00 : Int)
    (h02:c02=0) (h20:c20=0) (h11:c11=0)
    (h10:c10+c01=0) (h00:c00=0) :
    c20=0 ∧ c11=0 ∧ c02=0 ∧ c01= -c10 ∧ c00=0 := by omega

theorem boundary_forces_delta (a b c delta : Int)
    (_ha:a=0) (hbc:b+c=0) (hb:b=delta) (hxy:b=0) : delta=0 := by omega

-- Degree and block budgets for the ordinary and pure-cap realizations.
theorem ordinary_grade (r : Nat) :
    3*r+2*(3*r-1)+2*r=11*r-2 := by omega

theorem pure_grade (r : Nat) : 3*r+2*(r-1)=5*r-2 := by omega

theorem ordinary_vertices : 1+8*2+3=20 := by decide

#print axioms line_occurs
#print axioms line_unique
#print axioms line_deficit
#print axioms cap_line_threshold
#print axioms mixed_line_threshold
#print axioms full_line_threshold
#print axioms seam_deficit
#print axioms seam_boundary
#print axioms restriction_xa
#print axioms restriction_ab
#print axioms restriction_by
#print axioms restriction_xy
#print axioms top_B_cancel
#print axioms double_seam_multiple
#print axioms single_seam_cancel
#print axioms restriction_coefficients
#print axioms boundary_forces_delta
#print axioms ordinary_grade
#print axioms pure_grade
#print axioms ordinary_vertices
end Agent19.CactusSquareAmplifier
