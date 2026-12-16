import Std
open Lean.Grind

namespace CompositionLC8

private theorem nn_add {a b : Rat} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a+b := by grind
private theorem nn_mul {a b : Rat} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a*b := Rat.mul_nonneg ha hb
private theorem nn_sq (a : Rat) : 0 ≤ a*a := by
  rcases (Rat.le_total : (0 : Rat) ≤ a ∨ a ≤ 0) with ha | ha
  · exact Rat.mul_nonneg ha ha
  · have h : 0 ≤ -a := by grind
    have hh := Rat.mul_nonneg h h
    grind

-- A two-variable quadratic certificate on the nonnegative quadrant.
theorem quadratic (A B C L M D w v : Rat)
    (hA : 0 < A) (hdet : 0 ≤ A*B-C*C)
    (hM : 0 ≤ M) (hD : 0 ≤ D)
    (hc : 0 ≤ A*M+C*L)
    (hd : L < 0 → 0 ≤ A*D-L*L)
    (hw : 0 ≤ w) (hv : 0 ≤ v) :
    0 ≤ A*w*w-2*C*w*v+B*v*v+2*L*w+2*M*v+D := by
  let q := A*w*w-2*C*w*v+B*v*v+2*L*w+2*M*v+D
  have hAA : 0 ≤ A := by grind
  have h2 : (0 : Rat) ≤ 2 := by decide
  have hdetv := nn_mul hdet (nn_sq v)
  rcases (Rat.le_total : (0 : Rat) ≤ L ∨ L ≤ 0) with hL | hL
  · have h1 := nn_sq (A*w-C*v)
    have h3 := nn_mul (nn_mul (nn_mul h2 hAA) hL) hw
    have h4 := nn_mul (nn_mul (nn_mul h2 hAA) hM) hv
    have h5 := nn_mul hAA hD
    have hid : A*q=(A*w-C*v)*(A*w-C*v)+(A*B-C*C)*(v*v)+2*A*L*w+2*A*M*v+A*D := by
      dsimp [q]
      grind
    have hp : 0 ≤ A*q := by grind
    exact Rat.le_of_mul_le_mul_left (by simpa using hp) hA
  · by_cases he : L = 0
    · have h1 := nn_sq (A*w-C*v)
      have h4 := nn_mul (nn_mul (nn_mul h2 hAA) hM) hv
      have h5 := nn_mul hAA hD
      have hid : A*q=(A*w-C*v)*(A*w-C*v)+(A*B-C*C)*(v*v)+2*A*M*v+A*D := by
        dsimp [q]
        grind
      have hp : 0 ≤ A*q := by grind
      exact Rat.le_of_mul_le_mul_left (by simpa using hp) hA
    · have hlt : L < 0 := by grind
      have h1 := nn_sq (A*w-C*v+L)
      have h3 := nn_mul (nn_mul h2 hc) hv
      have h4 := hd hlt
      have hid : A*q=(A*w-C*v+L)*(A*w-C*v+L)+(A*B-C*C)*(v*v)+2*(A*M+C*L)*v+(A*D-L*L) := by
        dsimp [q]
        grind
      have hp : 0 ≤ A*q := by grind
      exact Rat.le_of_mul_le_mul_left (by simpa using hp) hA

-- The exact n=3 deficit after reducing to the middle-hinge rays.
-- G=1+g, H=G^2+z, GI>=H^2. The normalized input rays are
-- x=(1,r,r^2,r^3(1+a),r^4(1+a)^2), y=(1,1,1,1+b,(1+b)^2).
def deficit (r G H I a b : Rat) : Rat :=
  (G+2*r+r*r)*(I*(1+b)^2+(2*H+2*G)*r*(1+b)+(3*G+3)*r^2+4*r^3*(1+a)+r^4*(1+a)^2)
    -(H*(1+b)+(2*G+1)*r+3*r^2+r^3*(1+a))^2

def ell (r G H : Rat) : Rat := -H-G*r+2*G+r*r+3*r
def kn (r G : Rat) : Rat := G+r*r+2*r
def en (r G H : Rat) : Rat := (r+2)*H*H-G*H*(G+r+1)+G*G*(G+r*(r+2))
def aa (r G : Rat) : Rat := G*(G+2*r)
def bb (r H : Rat) : Rat := r*(r+2)*H*H
def cc (r G H : Rat) : Rat := r*G*H
def ll (r G H : Rat) : Rat := r*G*ell r G H
def mm (r G H : Rat) : Rat := r*en r G H
def dd (r G g z : Rat) : Rat := r*r*G*g^3+2*r*G*g*(r+1)*z+r*(r+2)*z*z

theorem expansion (r G H I a b g z : Rat) (hG : G=1+g) (hH : H=G*G+z) :
    G*deficit r G H I a b =
      aa r G*(r*r*a)^2-2*cc r G H*(r*r*a)*b+bb r H*b*b+2*ll r G H*(r*r*a)+2*mm r G H*b+dd r G g z
      +(G*I-H*H)*(G+2*r+r*r)*(1+b)^2 := by
  simp only [deficit, aa, bb, cc, ll, mm, dd, ell, en]
  grind

theorem det_identity (r G H : Rat) :
    aa r G*bb r H-cc r G H*cc r G H=2*r*G*H*H*kn r G := by
  simp only [aa,bb,cc,kn]
  grind

theorem en_identity (r G H g z : Rat) (hG : G=1+g) (hH : H=G*G+z) :
    en r G H=H*(G*(r+1)*g+(r+2)*z)+G*G*(G+r*(r+2)) := by
  simp only [en]
  grind

theorem mixed_identity (r G H g z : Rat) (hG : G=1+g) (hH : H=G*G+z) :
    aa r G*mm r G H+cc r G H*ll r G H=
      r*G*(H*kn r G*(G*(g+r)+2*z)+(G+2*r)*G*G*(G+r*(r+2))) := by
  simp only [aa,mm,cc,ll,ell,en,kn]
  grind

theorem disc_identity (r G H g z : Rat) (hG : G=1+g) (hH : H=G*G+z) :
    aa r G*dd r G g z-ll r G H*ll r G H =
      r*G*kn r G*(2*z*z+G*(2*g+r)*z+r*G*g*(r+1)-r*G*ell r G H) := by
  simp only [aa,dd,ll,ell,kn]
  grind

theorem hinge_nonneg (r G H I a b : Rat)
    (hr : 0 < r) (hG1 : 1 ≤ G) (hH1 : G*G ≤ H)
    (hI : H*H ≤ G*I) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    0 ≤ deficit r G H I a b := by
  let g := G-1
  let z := H-G*G
  have hG : G=1+g := by dsimp [g]; grind
  have hH : H=G*G+z := by dsimp [z]; grind
  have hgp : 0 ≤ g := by dsimp [g]; grind
  have hzp : 0 ≤ z := by dsimp [z]; grind
  have hr0 : 0 ≤ r := by grind
  have hGp : 0 < G := by grind
  have hG0 : 0 ≤ G := by grind
  have hH0 : 0 ≤ H := by have := nn_sq G; grind
  have h2 : (0 : Rat) ≤ 2 := by decide
  have h1r : 0 ≤ r+1 := by grind
  have h2r : 0 ≤ r+2 := by grind
  have hGr : 0 ≤ G+2*r := nn_add hG0 (nn_mul h2 hr0)
  have hGrr : 0 ≤ G+r*(r+2) := nn_add hG0 (nn_mul hr0 h2r)
  have hK : 0 ≤ kn r G := by
    unfold kn
    exact nn_add (nn_add hG0 (nn_sq r)) (nn_mul h2 hr0)
  have hA : 0 < aa r G := by
    unfold aa
    have h : 0 < G+2*r := by have := nn_mul h2 hr0; grind
    exact Rat.mul_pos hGp h
  have hdet : 0 ≤ aa r G*bb r H-cc r G H*cc r G H := by
    rw [det_identity]
    exact nn_mul (nn_mul (nn_mul (nn_mul (nn_mul h2 hr0) hG0) hH0) hH0) hK
  have hM : 0 ≤ mm r G H := by
    unfold mm
    rw [en_identity r G H g z hG hH]
    exact nn_mul hr0 (nn_add (nn_mul hH0 (nn_add (nn_mul (nn_mul hG0 h1r) hgp) (nn_mul h2r hzp))) (nn_mul (nn_mul hG0 hG0) hGrr))
  have hD : 0 ≤ dd r G g z := by
    unfold dd
    have hg3 : 0 ≤ g^3 := by
      have := nn_mul (nn_mul hgp hgp) hgp
      grind
    exact nn_add (nn_add (nn_mul (nn_mul (nn_mul hr0 hr0) hG0) hg3) (nn_mul (nn_mul (nn_mul (nn_mul (nn_mul h2 hr0) hG0) hgp) h1r) hzp)) (nn_mul (nn_mul (nn_mul hr0 h2r) hzp) hzp)
  have hc : 0 ≤ aa r G*mm r G H+cc r G H*ll r G H := by
    rw [mixed_identity r G H g z hG hH]
    exact nn_mul (nn_mul hr0 hG0) (nn_add (nn_mul (nn_mul hH0 hK) (nn_add (nn_mul hG0 (nn_add hgp hr0)) (nn_mul h2 hzp))) (nn_mul (nn_mul (nn_mul hGr hG0) hG0) hGrr))
  have hd : ll r G H < 0 → 0 ≤ aa r G*dd r G g z-ll r G H*ll r G H := by
    intro hL
    rw [disc_identity r G H g z hG hH]
    have hL0 : 0 ≤ -(r*G*ell r G H) := by unfold ll at hL; grind
    have hsum := nn_add (nn_add (nn_mul (nn_mul h2 hzp) hzp) (nn_mul (nn_mul hG0 (nn_add (nn_mul h2 hgp) hr0)) hzp)) (nn_mul (nn_mul (nn_mul hr0 hG0) hgp) h1r)
    have hlast : 0 ≤ 2*z*z+G*(2*g+r)*z+r*G*g*(r+1)-r*G*ell r G H := by grind
    exact nn_mul (nn_mul (nn_mul hr0 hG0) hK) hlast
  have hq := quadratic (aa r G) (bb r H) (cc r G H) (ll r G H) (mm r G H) (dd r G g z) (r*r*a) b hA hdet hM hD hc hd (nn_mul (nn_mul hr0 hr0) ha) hb
  have hremain : 0 ≤ (G*I-H*H)*(G+2*r+r*r)*(1+b)^2 := by
    have hi0 : 0 ≤ G*I-H*H := by grind
    have hbase := nn_add (nn_add hG0 (nn_mul h2 hr0)) (nn_sq r)
    have hbs : 0 ≤ (1+b)^2 := by have := nn_sq (1+b); grind
    exact nn_mul (nn_mul hi0 hbase) hbs
  have hid := expansion r G H I a b g z hG hH
  have hgoal : 0 ≤ G*deficit r G H I a b := by grind
  exact Rat.le_of_mul_le_mul_left (by simpa using hgoal) hGp

#print axioms hinge_nonneg
#print axioms quadratic
#print axioms expansion
#print axioms det_identity
#print axioms en_identity
#print axioms mixed_identity
#print axioms disc_identity

end CompositionLC8
