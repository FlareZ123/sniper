import Std

namespace PairedGaussian89

def bcoord (a b c d : Int) := a*c-b*d
def rcoord (a b c d : Int) := a*d+b*c
def gcoord (a b c d : Int) := a*c+b*d
def ycoord (a b c d : Int) := a*d-b*c

/-- Flip the sign of B, preserve R,G,Y, exchange coordinate parities. -/
theorem flipB (a b c d : Int) :
    bcoord d c b a = -bcoord a b c d ∧
    rcoord d c b a = rcoord a b c d ∧
    gcoord d c b a = gcoord a b c d ∧
    ycoord d c b a = ycoord a b c d := by
  unfold bcoord rcoord gcoord ycoord
  constructor
  · grind
  constructor
  · grind
  constructor <;> grind

/-- Flip the sign of G, preserve B,R,Y, exchange coordinate parities. -/
theorem flipG (a b c d : Int) :
    bcoord d (-c) (-b) a = bcoord a b c d ∧
    rcoord d (-c) (-b) a = rcoord a b c d ∧
    gcoord d (-c) (-b) a = -gcoord a b c d ∧
    ycoord d (-c) (-b) a = ycoord a b c d := by
  unfold bcoord rcoord gcoord ycoord
  constructor
  · grind
  constructor
  · grind
  constructor <;> grind

theorem flipG_involution (a b c d : Int) :
    (a, -(-b), -(-c), d) = (a,b,c,d) := by simp

/-- Change from the signed CRT variable to its positive centered version. -/
theorem centered (H p q L m : Int) (h : H=2*q+2*p) :
    p*(H-p) = (q+p)^2-q^2 ∧
    L*m*(H-2*p) = 2*L*m*q := by
  constructor <;> grind

/-- When G is negative, the first and third angular tests interchange;
    the middle test is impossible. No G=0 clipping is necessary. -/
theorem negativeG_weights (D P Y : Int) (hD : 0 < D)
    (hP : P < -D) (hY : 0 < Y) :
    (-(D+P)+Y > 2*(D-P) ↔ P+Y-3*D > 0) ∧
    ¬ (-(D+P)-Y > 2*(D-P)) ∧
    (Y+(D+P) > 2*(D-P) ↔ 3*P+Y-D > 0) ∧
    ¬ (3*P-Y-D > 0) := by omega

/-- When B is negative, the angular tests reduce to three other quadratics. -/
theorem negativeB_weights (D P Y : Int) :
    (D+P+Y > -2*(D-P) ↔ 3*D-P+Y > 0) ∧
    (D+P-Y > -2*(D-P) ↔ 3*D-P-Y > 0) ∧
    (Y-(D+P) > -2*(D-P) ↔ D-3*P+Y > 0) := by omega

/-- Both r-endpoint quadratics use the same radicand. -/
theorem r_discriminants (K M q : Int) :
    9*K^2-2*M^2-(3*q-M)^2 = 3*(-3*q^2+2*M*q+3*K^2-M^2) ∧
    9*K^2-2*M^2-(3*q+M)^2 = 3*(-3*q^2-2*M*q+3*K^2-M^2) := by
  constructor <;> grind

/-- The two small-m boundary quadratics involve s, not the B/G endpoints. -/
theorem s_discriminants (K M q : Int) :
    K^2-2*M^2-(q-M)^2 = -q^2+2*M*q+K^2-3*M^2 ∧
    (q+M)^2-(K^2-2*M^2) = q^2+2*M*q+3*M^2-K^2 ∧
    (q-M)^2-(K^2-2*M^2) = q^2-2*M*q+3*M^2-K^2 := by
  constructor
  · grind
  constructor <;> grind

/-- For even A and odd m, the surviving lower-layer radicand is 2 mod 4. -/
theorem radicand_mod4 (a b : Int) :
    (9*(2*a)^2-2*(2*b+1)^2)%4 = 2 := by
  have h : 9*(2*a)^2-2*(2*b+1)^2 = 4*(9*a^2-2*b^2-2*b)-2 := by grind
  rw [h]
  omega

/-- The s-cutoff contributions cancel under oddness and full-period translation. -/
theorem s_period_cancel (f : Int → Int) (x M L rho : Int)
    (h1 : f (M*L+x) = L*rho+f x)
    (h2 : f (M*L-x) = L*rho+f (-x))
    (h3 : f (-x) = -f x) :
    f (M*L+x)+f (M*L-x) = 2*L*rho := by
  rw [h1,h2,h3]
  grind

#print axioms flipB
#print axioms flipG
#print axioms flipG_involution
#print axioms centered
#print axioms negativeG_weights
#print axioms negativeB_weights
#print axioms r_discriminants
#print axioms s_discriminants
#print axioms radicand_mod4
#print axioms s_period_cancel

end PairedGaussian89
