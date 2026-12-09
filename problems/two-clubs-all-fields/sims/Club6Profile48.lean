import Lean
open Lean.Grind

/-! Algebraic core for the complementary-minor rigidity and singular-pencil
classification. The finite-field Moore root multiplicities, descent, point
geometry and Hasse bound are proved in the accompanying manuscript. -/
namespace Club6Profile48
variable {F : Type} [Field F]

-- The nine relative gains are sums of an even and an odd permutation term.
-- Equality of these sums gives a single additive ambiguity.
theorem gainShift (e0 e1 e2 o0 o1 o2 E0 E1 E2 O0 O1 O2 : F)
    (h00 : e0+o0=E0+O0) (h01 : e0+o1=E0+O1) (h02 : e0+o2=E0+O2)
    (h10 : e1+o0=E1+O0) (h20 : e2+o0=E2+O0) :
    ∃ h, E0=e0+h ∧ E1=e1+h ∧ E2=e2+h ∧
      O0=o0-h ∧ O1=o1-h ∧ O2=o2-h := by
  refine ⟨E0-e0, ?_⟩
  grind only

-- The cubic product identity, after cancellation of the cubic term,
-- leaves a monic quadratic with roots 0 and O2-E2, in all characteristics.
theorem shiftFactor (e0 e1 e2 o0 o1 o2 h : F)
    (hs : e0+e1+e2+o0+o1+o2=1)
    (hp : e0*e1*e2+o0*o1*o2=0)
    (hn : (e0+h)*(e1+h)*(e2+h)+(o0-h)*(o1-h)*(o2-h)=0) :
    h*(h+e0*e1+e0*e2+e1*e2-o0*o1-o0*o2-o1*o2)=0 := by
  calc
    h*(h+e0*e1+e0*e2+e1*e2-o0*o1-o0*o2-o1*o2) =
      (e0+h)*(e1+h)*(e2+h)+(o0-h)*(o1-h)*(o2-h) -
      (e0*e1*e2+o0*o1*o2) + h^2*(1-(e0+e1+e2+o0+o1+o2)) := by grind only
    _ = 0 := by rw [hn,hp,hs]; grind only

theorem shiftDichotomy (e0 e1 e2 o0 o1 o2 h : F)
    (hs : e0+e1+e2+o0+o1+o2=1)
    (hp : e0*e1*e2+o0*o1*o2=0)
    (hn : (e0+h)*(e1+h)*(e2+h)+(o0-h)*(o1-h)*(o2-h)=0) :
    h=0 ∨ h=o0*o1+o0*o2+o1*o2-(e0*e1+e0*e2+e1*e2) := by
  by_cases hz : h=0
  · exact Or.inl hz
  · right
    have H := shiftFactor e0 e1 e2 o0 o1 o2 h hs hp hn
    have hi := Field.mul_inv_cancel hz
    have H' : (h*h⁻¹)*(h+e0*e1+e0*e2+e1*e2-o0*o1-o0*o2-o1*o2)=0 := by
      calc
        _ = h⁻¹*(h*(h+e0*e1+e0*e2+e1*e2-o0*o1-o0*o2-o1*o2)) := by grind only
        _ = 0 := by rw [H]; grind only
    rw [hi] at H'
    grind only

-- The second shift is realized by inverse transpose. Here f is its first
-- normalized even term; e0*f is the product of the three diagonal gains.
theorem inverseShift (e0 e1 e2 o0 o1 o2 f : F)
    (he : e0 ≠ 0)
    (hs : e0+e1+e2+o0+o1+o2=1)
    (hp : e0*e1*e2+o0*o1*o2=0)
    (hf : e0*f=(e0+o0)*(e0+o1)*(e0+o2)) :
    f-e0=o0*o1+o0*o2+o1*o2-(e0*e1+e0*e2+e1*e2) := by
  have h : e0*(f-e0-(o0*o1+o0*o2+o1*o2-(e0*e1+e0*e2+e1*e2)))=0 := by
    calc
      _ = e0*f - (e0+o0)*(e0+o1)*(e0+o2) +
          (e0*e1*e2+o0*o1*o2) + e0^2*(e0+e1+e2+o0+o1+o2-1) := by grind only
      _ = 0 := by rw [hf,hp,hs]; grind only
  have hi := Field.mul_inv_cancel he
  have hh : (e0*e0⁻¹)*(f-e0-(o0*o1+o0*o2+o1*o2-(e0*e1+e0*e2+e1*e2)))=0 := by
    calc
      _ = e0⁻¹*(e0*(f-e0-(o0*o1+o0*o2+o1*o2-(e0*e1+e0*e2+e1*e2)))) := by grind only
      _ = 0 := by rw [h]; grind only
  rw [hi] at hh
  grind only

-- In the gauge [[1,1,1],[1,a,b],[1,c,d]], the four entries are
-- recovered from permutation terms even if a=0 (but b,c nonzero).
theorem gaugeRecovery (a b c d D e1 e2 o0 o1 o2 : F)
    (hD : D ≠ 0)
    (h1 : e1*D=b) (h2 : e2*D=c) (h0 : o0*D=-(b*c))
    (ho1 : o1*D=-d) (ho2 : o2*D=-a) :
    e1*e2*D = -o0 ∧ b=e1*D ∧ c=e2*D ∧ d=-(o1*D) ∧ a=-(o2*D) := by
  have hh : D*(e1*e2*D+o0)=0 := by
    calc
      _ = (e1*D)*(e2*D)+o0*D := by grind only
      _ = 0 := by rw [h1,h2,h0]; grind only
  have hi := Field.mul_inv_cancel hD
  have hz : (D*D⁻¹)*(e1*e2*D+o0)=0 := by
    calc
      _ = D⁻¹*(D*(e1*e2*D+o0)) := by grind only
      _ = 0 := by rw [hh]; grind only
  rw [hi] at hz
  grind only

-- Multiplicative profiles have the same total nonzero-ratio multiplicity.
-- This is the degree identity in the Moore resultant argument.
theorem resultantDegree (q : Nat) (hq : 1 < q) :
    (q-1)*(q^5+q^4+q^3-(q^2+q+1))=(q^3-1)^2 := by
  have hq3 : q^3 ≥ 1 := by
    have h := Nat.pow_le_pow_left (show 1 ≤ q by omega) 3
    simpa using h
  have hge : q^2+q+1 ≤ q^5+q^4+q^3 := by
    have h1 := Nat.pow_le_pow_right (show 0 < q by omega) (show 2 ≤ 5 by omega)
    have h2 := Nat.pow_le_pow_right (show 0 < q by omega) (show 1 ≤ 4 by omega)
    simp at h2
    omega
  -- Avoid nonlinear truncated subtraction by rewriting each difference as
  -- a polynomial multiple of q-1.
  have he : q^3 = (q-1)*(q^2+q+1)+1 := by
    have h := Nat.sub_add_cancel (show 1 ≤ q by omega)
    grind
  have hF : q^5+q^4+q^3 = q^3*(q^2+q+1) := by grind
  have hD : q^5+q^4+q^3-(q^2+q+1) = (q^3-1)*(q^2+q+1) := by
    rw [hF, Nat.sub_mul]
    simp
  rw [hD]
  have hG : (q-1)*(q^2+q+1)=q^3-1 := by omega
  rw [Nat.mul_left_comm, hG]
  simp [Nat.pow_succ]

-- Coordinate wedge identity for the concurrency/scattered equivalence.
structure Vec3 (F : Type) where
  x : F
  y : F
  z : F

def dot (a b : Vec3 F) : F := a.x*b.x+a.y*b.y+a.z*b.z
def cross (a b : Vec3 F) : Vec3 F := ⟨a.y*b.z-a.z*b.y,a.z*b.x-a.x*b.z,a.x*b.y-a.y*b.x⟩

theorem lagrange (a b u v : Vec3 F) :
    dot (cross a b) (cross u v) = dot a u*dot b v-dot a v*dot b u := by
  simp [dot,cross]
  grind only

theorem crossOrthogonal (a b : Vec3 F) :
    dot a (cross a b)=0 ∧ dot b (cross a b)=0 := by
  simp [dot,cross]
  grind only

-- Mixed-kernel pencil normal form. The right kernel (-t,s,0) forces
-- columns 1,2 to be s*a,t*a; the left kernel (0,-t,s) forces a2=a3=0,
-- b3=c2=0,c3=b2. The remaining matrix is equivalent to an alternating
-- pencil, and its incidence equations are exactly the next identity.
theorem mixedPencilIncidence (u0 u1 u2 v0 v1 v2 s t : F) :
    u0*(s*v0+t*v1)+u1*s*v2+u2*t*v2 =
      s*(u0*v0+u1*v2)+t*(u0*v1+u2*v2) := by grind only

theorem mixedPencilPaired (u0 u1 u2 v0 v1 v2 : F)
    (hu : u0 ≠ 0 ∨ u1 ≠ 0 ∨ u2 ≠ 0)
    (hv : v0 ≠ 0 ∨ v1 ≠ 0 ∨ v2 ≠ 0)
    (h0 : u0*v0+u1*v2=0) (h1 : u0*v1+u2*v2=0) :
    u0=0 ↔ v2=0 := by
  constructor
  · intro h
    rw [h] at h0 h1 hu
    by_cases hz : v2=0
    · exact hz
    · have hi := Field.mul_inv_cancel hz
      have hu1 : u1*v2=0 := by grind only
      have hu2 : u2*v2=0 := by grind only
      have a : u1=0 := by
        calc
          u1 = (u1*v2)*v2⁻¹ := by
            calc
              _ = u1*(v2*v2⁻¹) := by rw [hi]; grind only
              _ = _ := by grind only
          _ = 0 := by rw [hu1]; grind only
      have b : u2=0 := by
        calc
          u2 = (u2*v2)*v2⁻¹ := by
            calc
              _ = u2*(v2*v2⁻¹) := by rw [hi]; grind only
              _ = _ := by grind only
          _ = 0 := by rw [hu2]; grind only
      grind only
  · intro h
    rw [h] at h0 h1 hv
    by_cases hz : u0=0
    · exact hz
    · have hi := Field.mul_inv_cancel hz
      have hv0 : u0*v0=0 := by grind only
      have hv1 : u0*v1=0 := by grind only
      have a : v0=0 := by
        calc
          v0 = (u0*v0)*u0⁻¹ := by
            calc
              _ = (u0*u0⁻¹)*v0 := by rw [hi]; grind only
              _ = _ := by grind only
          _ = 0 := by rw [hv0]; grind only
      have b : v1=0 := by
        calc
          v1 = (u0*v1)*u0⁻¹ := by
            calc
              _ = (u0*u0⁻¹)*v1 := by rw [hi]; grind only
              _ = _ := by grind only
          _ = 0 := by rw [hv1]; grind only
      grind only

#print axioms gainShift
#print axioms shiftFactor
#print axioms shiftDichotomy
#print axioms inverseShift
#print axioms gaugeRecovery
#print axioms resultantDegree
#print axioms lagrange
#print axioms crossOrthogonal
#print axioms mixedPencilIncidence
#print axioms mixedPencilPaired
end Club6Profile48
