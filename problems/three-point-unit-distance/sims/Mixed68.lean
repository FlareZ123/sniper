import Std
open Lean.Grind

namespace Mixed68
variable {R : Type} [Field R] [LE R] [LT R]
  [Std.LawfulOrderLT R] [Std.IsLinearOrder R] [OrderedRing R]

-- One oriented semicircle after inversion, with A>0 for an exterior point.
def SideRoot (A B u : R) : Prop :=
  (0 < u ∧ u < 1 ∧ (1+B)*u = A) ∨
  (1 ≤ u ∧ u*u+2*B*u+1 = 2*A)

theorem side_root_unique (A B u v : R) (hA : 0 < A)
    (hu : SideRoot A B u) (hv : SideRoot A B v) : u=v := by
  rcases hu with ⟨hu0,hu1,he⟩ | ⟨hu1,he⟩
  · rcases hv with ⟨hv0,hv1,hf⟩ | ⟨hv1,hf⟩
    · have hB : 0 < 1+B := by
        by_cases hn : 0 < 1+B
        · exact hn
        · have hle : 1+B ≤ 0 := by grind
          have hn' := OrderedRing.mul_le_mul_of_nonneg_right hle (show 0 ≤ u by grind)
          grind
      grind
    · have hB : 0 < 1+B := by
        by_cases hn : 0 < 1+B
        · exact hn
        · have hle : 1+B ≤ 0 := by grind
          have hn' := OrderedRing.mul_le_mul_of_nonneg_right hle (show 0 ≤ u by grind)
          grind
      have ht := OrderedRing.mul_pos hB (show 0 < 1-u by grind)
      have hs := OrderedRing.mul_nonneg (show 0 ≤ v-1 by grind) (show 0 ≤ v+1+2*B by grind)
      have id : v*v+2*B*v+1-2*A =
          (v-1)*(v+1+2*B)+2*((1+B)*(1-u)) := by grind
      grind
  · rcases hv with ⟨hv0,hv1,hf⟩ | ⟨hv1,hf⟩
    · have hB : 0 < 1+B := by
        by_cases hn : 0 < 1+B
        · exact hn
        · have hle : 1+B ≤ 0 := by grind
          have hn' := OrderedRing.mul_le_mul_of_nonneg_right hle (show 0 ≤ v by grind)
          grind
      have ht := OrderedRing.mul_pos hB (show 0 < 1-v by grind)
      have hs := OrderedRing.mul_nonneg (show 0 ≤ u-1 by grind) (show 0 ≤ u+1+2*B by grind)
      have id : u*u+2*B*u+1-2*A =
          (u-1)*(u+1+2*B)+2*((1+B)*(1-v)) := by grind
      grind
    · by_cases hne : u=v
      · exact hne
      · have hz : (u-v)*(u+v+2*B)=0 := by grind
        have hsum : u+v+2*B=0 := by grind
        have hprod := OrderedRing.mul_le_mul_of_nonneg_right hu1 (show 0 ≤ v by grind)
        have hA' : 2*A = 1-u*v := by grind
        grind

-- Angle tests with denominator-cleared squared distances: xy²=Q/(PQ),
-- xz²=P/(PQ), yz²=W/(PQ), W=P+Q-2D. Strict acuteness at all vertices.
theorem acute_dot_bounds (P Q D W : R) (hw : W=P+Q-2*D)
    (hx : Q+P>W) (hy : Q+W>P) (hz : P+W>Q) :
    0<D ∧ D<P ∧ D<Q := by grind

-- Heron's identity after clearing denominators.
theorem circumdiameter_equiv (P Q D W : R)
    (hw : W=P+Q-2*D) :
    4*W = 4*P*Q-(Q+P-W)*(Q+P-W) ↔
      (D-1)*(D-1)=(P-1)*(Q-1) := by
  constructor <;> intro h <;> grind

-- The positive Lorentz sign is incompatible with acuteness at y and z.
theorem acute_negative_sign (P Q D u : R) (hp : 1<P) (hq : 1<Q) (hu : 0<u)
    (hd0 : 0<D) (hdp : D<P) (hdq : D<Q)
    (ht : (D-1)*(D-1)=(P-1)*(Q-1))
    (hu2 : u*u=(P-1)*(Q-1)) :
    1-D=u ∧ u<1 := by
  have hD : D<1 := by
    by_cases h : D<1
    · exact h
    · have hD0 : 0 ≤ D-1 := by grind
      have h1 := OrderedRing.mul_lt_mul_of_pos_left (show D-1<P-1 by grind) (show 0<Q-1 by grind)
      have h2 := OrderedRing.mul_le_mul_of_nonneg_left (show D-1≤Q-1 by grind) hD0
      grind
  have hfactor : (1-D-u)*(1-D+u)=0 := by grind
  have hnonzero : 1-D+u ≠ 0 := by grind
  grind

-- For a unit yz side, x lies in the closed diameter ball iff D≤0;
-- the unit equation P+Q-2D=PQ forces 2D=1-u².
theorem unit_nonacute_branch (P Q D u : R) (hu : 0<u)
    (hd : D≤0) (hunit : P+Q-2*D=P*Q)
    (hu2 : u*u=(P-1)*(Q-1)) :
    1≤u ∧ 2*D=1-u*u := by
  have he : 2*D=1-u*u := by grind
  have hu1 : 1≤u := by
    by_cases h : 1≤u
    · exact h
    · have hlt : u<1 := by grind
      have hsq := OrderedRing.mul_lt_mul_of_pos_left hlt hu
      grind
  exact ⟨hu1,he⟩

-- The acute and nonacute inverse branches each imply the same SideRoot relation.
theorem acute_to_side (A B u D : R) (hu : 0<u) (hu1 : u<1)
    (hD : 1-D=u) (hp : D=1-A+B*u) :
    SideRoot A B u := by
  left
  exact ⟨hu,hu1,by grind⟩

theorem unit_to_side (A B u D : R) (hu : 1≤u)
    (hD : 2*D=1-u*u) (hp : D=1-A+B*u) :
    SideRoot A B u := by
  right
  exact ⟨hu,by grind⟩

-- Exact outside-ball condition: 1-p·w>0 after inversion.
theorem outside_ball (Y W P : R) (hY : 0<Y)
    (hP : P*Y=W) (hOut : W<Y) : 0<1-P := by
  by_cases h : 0<1-P
  · exact h
  · have hp : 1≤P := by grind
    have hle := OrderedRing.mul_le_mul_of_nonneg_right hp (show 0≤Y by grind)
    grind

-- Distinct unit pairs cannot share a counted triple (a fixed diameter ball).
-- Algebraic midpoint identity: if both a and b are on sphere of radius 1/2
-- about c and a,b have distance 1, their midpoint is c.
theorem diameter_midpoint_sq {S : Type} [CommRing S]
    (a b c d e f x y z : S) :
    ((a+b)-2*x)*((a+b)-2*x)+((c+d)-2*y)*((c+d)-2*y)+
        ((e+f)-2*z)*((e+f)-2*z) =
    2*((a-x)*(a-x)+(c-y)*(c-y)+(e-z)*(e-z))+
    2*((b-x)*(b-x)+(d-y)*(d-y)+(f-z)*(f-z))-
    ((a-b)*(a-b)+(c-d)*(c-d)+(e-f)*(e-f)) := by grind

-- The natural-number graph count, without a division/rounding loophole.
-- a=edges between nonunit vertices, b=edges to unit vertices, q=#unit vertices.
theorem mixed_edge_bound (M q a b : Nat) (hM : 4≤M) (hq : q≤2)
    (hqr : q≤M) (hdeg : 2*a+b≤2*(M-q))
    (hs : q=0 → b=0) (ht : q=1 → b≤M-1) :
    a+b≤2*M-4 := by
  have hcases : q=0 ∨ q=1 ∨ q=2 := by omega
  rcases hcases with h | h | h
  · have hb := hs h
    omega
  · have hb := ht h
    omega
  · omega

#print axioms side_root_unique
#print axioms acute_dot_bounds
#print axioms circumdiameter_equiv
#print axioms acute_negative_sign
#print axioms unit_nonacute_branch
#print axioms acute_to_side
#print axioms unit_to_side
#print axioms outside_ball
#print axioms diameter_midpoint_sq
#print axioms mixed_edge_bound
end Mixed68
