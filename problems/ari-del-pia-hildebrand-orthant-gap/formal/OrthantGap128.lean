import Lean

/- Core integer algebra for the fixed-orthant gap, independent of algebraic
   number theory, CRT existence, and complexity-theoretic source lemmas. -/
namespace OrthantGap128

structure V3 where
  u : Int
  v : Int
  w : Int
  deriving DecidableEq

def step (A B : Int) (p : V3) : V3 :=
  ⟨p.w, p.u + B*p.w, p.v + A*p.w⟩

def orbit (A B : Int) : Nat → V3
  | 0 => ⟨1,0,0⟩
  | n+1 => step A B (orbit A B n)

def nonneg (p : V3) : Prop := 0 ≤ p.u ∧ 0 ≤ p.v ∧ 0 ≤ p.w

theorem orbit_nonneg (A B : Int) (hA : 0 ≤ A) (hB : 0 ≤ B) (n : Nat) :
    nonneg (orbit A B n) := by
  induction n with
  | zero => simp [orbit,nonneg]
  | succ n ih =>
    rcases ih with ⟨hu,hv,hw⟩
    simp only [orbit, step, nonneg]
    exact ⟨hw, Int.add_nonneg hu (Int.mul_nonneg hB hw),
      Int.add_nonneg hv (Int.mul_nonneg hA hw)⟩

theorem orbit_u_le_w (A B : Int) (hA : 1 ≤ A) (hB : 0 ≤ B) (n : Nat) :
    (orbit A B (n+1)).u ≤ (orbit A B (n+1)).w := by
  obtain ⟨_,hv,hw⟩ := orbit_nonneg A B (by omega) hB n
  simp only [orbit, step]
  have h := Int.mul_le_mul_of_nonneg_right hA hw
  simp at h
  omega

theorem orbit_ratio_bounds (A B : Int) (hA : 1 ≤ A) (hB : 0 ≤ B) (n : Nat) :
    let p := orbit A B (n+2)
    B*p.u ≤ p.v ∧ p.v ≤ (B+1)*p.u ∧ A*p.u ≤ p.w := by
  obtain ⟨hu,hv,hw⟩ := orbit_nonneg A B (by omega) hB (n+1)
  have h := orbit_u_le_w A B hA hB n
  change B*(orbit A B (n+1)).w ≤ (orbit A B (n+1)).u+B*(orbit A B (n+1)).w ∧
    (orbit A B (n+1)).u+B*(orbit A B (n+1)).w ≤ (B+1)*(orbit A B (n+1)).w ∧
    A*(orbit A B (n+1)).w ≤ (orbit A B (n+1)).v + A*(orbit A B (n+1)).w
  have he : (B+1)*(orbit A B (n+1)).w = B*(orbit A B (n+1)).w+(orbit A B (n+1)).w := by grind
  omega

theorem orbit_w_lower (A B : Int) (hA : 2 ≤ A) (hB : 0 ≤ B) (n : Nat) :
    (n : Int)+1 ≤ (orbit A B (n+2)).w := by
  induction n with
  | zero => simp [orbit,step]
  | succ n ih =>
    obtain ⟨_,hv,hw⟩ := orbit_nonneg A B (by omega) hB (n+2)
    change ((n+1 : Nat) : Int)+1 ≤ (orbit A B (n+2)).v + A*(orbit A B (n+2)).w
    have h := Int.mul_le_mul_of_nonneg_right hA hw
    omega

-- Candidate's scalar lower bound, stated without a matrix or field assumption.
theorem candidate_growth (a b A B u v w : Int)
    (_ha : 0 ≤ a) (hb : 0 ≤ b) (_hu : 0 ≤ u)
    (hv : v ≤ (B+1)*u) (hw : A*u ≤ w) :
    (A-a-b*(B+1))*u ≤ w-a*u-b*v := by
  have h := Int.mul_le_mul_of_nonneg_left hv hb
  have he : (A-a-b*(B+1))*u = A*u-a*u-b*((B+1)*u) := by grind
  omega

-- A useful independent strengthening: lower-triangular lattice coordinates
-- in the original ADPH orbit-coset construction eventually lie in the orthant.
-- The coefficients below bound every entry of the basis matrix by Q.
theorem triangular_recovery
    (Q A B u v w y0 y1 y2 d0 d1 d2 h10 h20 h21 x y z : Int)
    (hQ : 1 ≤ Q) (hB : Q+1 ≤ B)
    (hA : Q + Q*(B+1) + 1 ≤ A)
    (hy0 : 0 ≤ y0) (hy0Q : y0 ≤ Q)
    (hy1 : 0 ≤ y1) (hy1Q : y1 ≤ Q)
    (_hy2 : 0 ≤ y2) (hy2Q : y2 ≤ Q)
    (hd0 : 1 ≤ d0) (hd1 : 1 ≤ d1) (hd2 : 1 ≤ d2)
    (h10n : 0 ≤ h10) (h10Q : h10 ≤ Q)
    (_h20n : 0 ≤ h20) (h20Q : h20 ≤ Q)
    (_h21n : 0 ≤ h21) (h21Q : h21 ≤ Q)
    (hu : Q ≤ u) (hvlow : B*u ≤ v) (hvhi : v ≤ (B+1)*u)
    (hw : A*u ≤ w)
    (e0 : u = y0+d0*x) (e1 : v = y1+h10*x+d1*y)
    (e2 : w = y2+h20*x+h21*y+d2*z) :
    0 ≤ x ∧ 0 ≤ y ∧ 0 ≤ z := by
  have hu0 : 0 ≤ u := by omega
  have hx : 0 ≤ x := by
    by_cases hn : 0 ≤ x
    · exact hn
    · have hm := Int.mul_le_mul_of_nonpos_right hd0 (show x ≤ 0 by omega)
      simp at hm
      omega
  have hxu : x ≤ u := by
    have hm := Int.mul_le_mul_of_nonneg_right hd0 hx
    simp at hm
    omega
  have h10x : h10*x ≤ Q*u := by
    calc
      h10*x ≤ Q*x := Int.mul_le_mul_of_nonneg_right h10Q hx
      _ ≤ Q*u := Int.mul_le_mul_of_nonneg_left hxu (by omega)
  have hBu : (Q+1)*u ≤ B*u := Int.mul_le_mul_of_nonneg_right hB hu0
  have he : (Q+1)*u = Q*u+u := by grind
  have hy : 0 ≤ y := by
    by_cases hn : 0 ≤ y
    · exact hn
    · have hm := Int.mul_le_mul_of_nonpos_right hd1 (show y ≤ 0 by omega)
      simp at hm
      omega
  have hyv : y ≤ v := by
    have hm := Int.mul_le_mul_of_nonneg_right hd1 hy
    have hn := Int.mul_nonneg h10n hx
    simp at hm
    omega
  have h20x : h20*x ≤ Q*u := by
    calc
      h20*x ≤ Q*x := Int.mul_le_mul_of_nonneg_right h20Q hx
      _ ≤ Q*u := Int.mul_le_mul_of_nonneg_left hxu (by omega)
  have h21y : h21*y ≤ Q*((B+1)*u) := by
    calc
      h21*y ≤ Q*y := Int.mul_le_mul_of_nonneg_right h21Q hy
      _ ≤ Q*v := Int.mul_le_mul_of_nonneg_left hyv (by omega)
      _ ≤ Q*((B+1)*u) := Int.mul_le_mul_of_nonneg_left hvhi (by omega)
  have hAu := Int.mul_le_mul_of_nonneg_right hA hu0
  have he2 : (Q+Q*(B+1)+1)*u = Q*u+Q*((B+1)*u)+u := by grind
  have hz : 0 ≤ z := by
    by_cases hn : 0 ≤ z
    · exact hn
    · have hm := Int.mul_le_mul_of_nonpos_right hd2 (show z ≤ 0 by omega)
      simp at hm
      omega
  exact ⟨hx,hy,hz⟩

-- Polynomial norm and congruence: use the explicit determinant rather than
-- silently replacing the norm by a different cubic.
def det3 (a b c d e f g h i : Int) : Int := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

def norm (A B U V W : Int) : Int :=
  det3 U W (V+A*W)
    V (U+B*W) (B*V+(1+A*B)*W)
    W (V+A*W) (U+A*V+(B+A*A)*W)

-- Determinant of I+L K is 1 modulo L for all integer matrices K.
theorem det_identity_congruence (L a b c d e f g h i : Int) :
    L ∣ det3 (1+L*a) (L*b) (L*c) (L*d) (1+L*e) (L*f)
      (L*g) (L*h) (1+L*i) - 1 := by
  refine ⟨a+e+i+L*(a*e+a*i+e*i-b*d-c*g-f*h)+L*L*det3 a b c d e f g h i, ?_⟩
  unfold det3
  grind

-- The explicit norm is exactly det(UI+VC+WC^2).
theorem norm_congruence (A B L x y w : Int) :
    L ∣ norm A B (1+L*x) (L*y) (L*w) - 1 := by
  have h := det_identity_congruence L x w (y+A*w) y (x+B*w)
    (B*y+(1+A*B)*w) w (y+A*w) (x+A*y+(B+A*A)*w)
  unfold norm
  have h1 : L*y+A*(L*w) = L*(y+A*w) := by grind
  have h2 : 1+L*x+B*(L*w) = 1+L*(x+B*w) := by grind
  have h3 : B*(L*y)+(1+A*B)*(L*w) = L*(B*y+(1+A*B)*w) := by grind
  have h4 : 1+L*x+A*(L*y)+(B+A*A)*(L*w) = 1+L*(x+A*y+(B+A*A)*w) := by grind
  rw [h1,h2,h3,h4]
  exact h

theorem positive_gap (L f : Int) (hL : 1 ≤ L) (hf : 1 ≤ f) (hn : f ≠ 1)
    (hd : L ∣ f-1) : L+1 ≤ f := by
  obtain ⟨q,hq⟩ := hd
  have hq1 : 1 ≤ q := by
    by_cases h : 1 ≤ q
    · exact h
    · have hm := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ L by omega) (show q ≤ 0 by omega)
      omega
  have hm := Int.mul_le_mul_of_nonneg_left hq1 (show 0 ≤ L by omega)
  simp at hm
  omega

-- Exact recovery from already integral quotient variables, equivalent to
-- the affine parametrization in the candidate manuscript.
theorem affine_recovery (L M a b r x y z U V W D : Int)
    (hU : U = 1+L*x) (hV : V = L*y)
    (hD : L*D = W-a*U-b*V+a)
    (hz : D = r+M*(z+1)) :
    W = L*(a*x+b*y+r+M*(z+1)) := by
  grind

#print axioms orbit_nonneg
#print axioms orbit_u_le_w
#print axioms orbit_ratio_bounds
#print axioms orbit_w_lower
#print axioms candidate_growth
#print axioms triangular_recovery
#print axioms det_identity_congruence
#print axioms norm_congruence
#print axioms positive_gap
#print axioms affine_recovery
end OrthantGap128
