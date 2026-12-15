import Lean

/-! Finite algebraic and coarse-path core. The asymptotic interpolation
and reduction of literal prime orders to the band path are separate mathematics. -/
namespace PrimeSeparatedClusters92

def quad (c a y : Rat) : Rat := c+a*y+y*y

theorem quadratic_cross (c c' a a' d y z : Rat) (h : a+a'=2*d) :
    z*quad c a y + y*quad c' a' z = z*c+y*c'+y*z*(2*d+y+z) := by
  unfold quad
  grind

theorem quadratic_translation (c a d y : Rat) :
    quad c a (d+y) = quad (quad c a d) (a+2*d) y := by
  unfold quad
  grind

private theorem positive_denominator_gap (k x : Rat) (hk : 2 ≤ k)
    (h : k*x=1 ∨ k*x= -1) : -1/2 ≤ x ∧ x ≤ 1/2 := by
  have hkp : 0 < k := by grind
  rcases h with h | h
  · have hx : 0 < x := (Rat.mul_pos_iff_of_pos_left hkp).mp (by grind)
    have hm := Rat.mul_le_mul_of_nonneg_right hk (show 0 ≤ x by grind)
    grind
  · have hx : x < 0 := (Rat.mul_neg_iff_of_pos_left hkp).mp (by grind)
    have hm := Rat.mul_le_mul_of_nonneg_right hk (show 0 ≤ -x by grind)
    grind

/-- A signed reciprocal of a nonzero integer has no values between 1/2 and 1,
    or between -1 and -1/2. -/
theorem reciprocal_gap (k : Int) (x : Rat) (hk : k ≠ 0)
    (h : (k : Rat)*x = 1 ∨ (k : Rat)*x = -1) :
    -1 ≤ x ∧ x ≤ 1 ∧ (x = 1 ∨ x ≤ 1/2) ∧ (x = -1 ∨ -1/2 ≤ x) := by
  have hcase : k=1 ∨ k = -1 ∨ 2 ≤ k ∨ k ≤ -2 := by omega
  rcases hcase with rfl | rfl | hp | hn
  · simp at h
    rcases h with h | h <;> grind
  · simp at h
    rcases h with h | h <;> grind
  · have hp' : (2:Rat) ≤ (k:Rat) := Rat.intCast_le_intCast.mpr hp
    have hb := positive_denominator_gap (k:Rat) x hp' h
    grind
  · have hn' : (k:Rat) ≤ -2 := Rat.intCast_le_intCast.mpr hn
    have hp' : (2:Rat) ≤ -(k:Rat) := by grind
    have h' : (-(k:Rat))*x = 1 ∨ (-(k:Rat))*x = -1 := by
      rcases h with h | h <;> grind
    have hb := positive_denominator_gap (-(k:Rat)) x hp' h'
    grind

/-- The nonzero extreme even-sum cases cannot occur once the exact signed
    secant equation holds and both anchor quotients are signed reciprocals. -/
theorem even_sum_reflection (y z : Int) (r s d D : Rat)
    (hy : y % 2 = 0) (hz : z % 2 = 0)
    (hr : -1 ≤ r ∧ r ≤ 1 ∧ (r = 1 ∨ r ≤ 1/2) ∧ (r = -1 ∨ -1/2 ≤ r))
    (hs : -1 ≤ s ∧ s ≤ 1 ∧ (s = 1 ∨ s ≤ 1/2) ∧ (s = -1 ∨ -1/2 ≤ s))
    (hd : -1/2 < 2*d ∧ 2*d < 1/2)
    (hdelta : D*d = s*(z:Rat)-r*(y:Rat))
    (heq : (y:Rat)+(z:Rat)+r+s+2*d=0) : y+z=0 := by
  have hlo : (-3:Rat) < ((y+z:Int):Rat) := by rw [Rat.intCast_add]; grind
  have hhi : ((y+z:Int):Rat) < 3 := by rw [Rat.intCast_add]; grind
  have hli : (-3:Int) < y+z := Rat.intCast_lt_intCast.mp hlo
  have hhi' : y+z < (3:Int) := Rat.intCast_lt_intCast.mp hhi
  have hc : y+z = -2 ∨ y+z = 0 ∨ y+z = 2 := by omega
  rcases hc with h | h | h
  · have hcast : (y:Rat)+(z:Rat)= -2 := by
      rw [← Rat.intCast_add, h]; decide
    have hr1 : r=1 := by rcases hr.2.2.1 with h | h <;> grind
    have hs1 : s=1 := by rcases hs.2.2.1 with h | h <;> grind
    have hd0 : d=0 := by grind
    have hyz : (y:Rat)=(z:Rat) := by rw [hr1,hs1,hd0] at hdelta; grind
    have hyz' := Rat.intCast_inj.mp hyz
    omega
  · exact h
  · have hcast : (y:Rat)+(z:Rat)=2 := by
      rw [← Rat.intCast_add, h]; decide
    have hr1 : r = -1 := by rcases hr.2.2.2 with h | h <;> grind
    have hs1 : s = -1 := by rcases hs.2.2.2 with h | h <;> grind
    have hd0 : d=0 := by grind
    have hyz : (y:Rat)=(z:Rat) := by rw [hr1,hs1,hd0] at hdelta; grind
    have hyz' := Rat.intCast_inj.mp hyz
    omega

/-- After the opposite offsets are known, equality of both anchor values
    follows from the same exact equation and D≠2y. -/
theorem anchor_equality (c c' D y : Rat) (hn : D-2*y ≠ 0)
    (h : (c-c')*(D-2*y)=0) : c=c' := by
  have hz : c-c'=0 := by
    rcases Rat.mul_eq_zero.mp h with h | h
    · exact h
    · contradiction
  grind

/-- A lifted coarse path is the path 2-4-1-3-0-2 with the two copies of 2
    distinguished. Its edge types are A,B,A,B,A. Traversal in each direction
    differs by at most one on an open path. -/
theorem open_edge_bound (f b cap : Nat) (hmin : f ≤ cap ∨ b ≤ cap)
    (h1 : f ≤ b+1) (h2 : b ≤ f+1) : f+b ≤ 2*cap+1 := by omega

theorem closed_edge_bound (f b cap : Nat) (hmin : f ≤ cap ∨ b ≤ cap)
    (heq : f=b) : f+b ≤ 2*cap := by omega

theorem five_open_edges (a0 b0 a1 b1 a2 : Nat)
    (h0 : a0≤3) (h1 : b0≤5) (h2 : a1≤3) (h3 : b1≤5) (h4 : a2≤3) :
    1+a0+b0+a1+b1+a2 ≤ 20 := by omega

theorem five_closed_edges (a0 b0 a1 b1 a2 : Nat)
    (h0 : a0≤2) (h1 : b0≤4) (h2 : a1≤2) (h3 : b1≤4) (h4 : a2≤2) :
    a0+b0+a1+b1+a2 ≤ 14 := by omega

theorem global_bound (n k : Nat) (hk : k≤6) (hn : n≤21*k) : n≤126 := by omega

#print axioms quadratic_cross
#print axioms quadratic_translation
#print axioms reciprocal_gap
#print axioms even_sum_reflection
#print axioms anchor_equality
#print axioms open_edge_bound
#print axioms closed_edge_bound
#print axioms five_open_edges
#print axioms five_closed_edges
#print axioms global_bound
end PrimeSeparatedClusters92
