import Std

namespace CenteredScalar42

def H (p a : Int) : Int := a*(p-a)
def A (a : Int) : Int := a*(a-1)
def B (p a : Int) : Int := (p-a)*(p-a-1)
def E (p a m l : Int) : Int := A a*(m-1)*(m-2)-(p-1)*l*(p*(m-2*l)+2*a*(m-2))
def Q (p a x y : Int) : Int := 2*p*(p-1)*x*x-(p-1)*(p+2*a)*x*y+A a*y*y
def P (p a x y : Int) : Int := 4*p*(p-1)*x*x-4*a*(p-1)*x*y+A a*y*y
def L (p a x y : Int) : Int := 2*p*(p-1)*x-A a*y

def disc (p a m : Int) : Int := (p-1)*((p*p*(p-1)+4*(p+1)*H p a)*m*m-8*(p+2)*H p a*m+16*H p a)
def lead (p a : Int) : Int := (p-1)*(p*p*(p-1)+4*(p+1)*H p a)

theorem discriminant_square (p a m l : Int) (h : E p a m l=0) :
  ((p-1)*((p+2*a)*m-4*a-4*p*l))^2 = disc p a m := by
  have hz : (8*p*(p-1))*E p a m l=0 := by rw [h]; simp
  unfold E A at hz
  unfold disc H
  grind

theorem pminus_one (p a m l D j : Int) (hm : m-D=(p-1)*j) (h : E p a m l=0) :
  p-1 ∣ A a*(D-1)*(D-2) := by
  refine ⟨l*(p*(m-2*l)+2*a*(m-2))-A a*j*(m+D-3), ?_⟩
  have he : A a*(m-1)*(m-2)=(p-1)*l*(p*(m-2*l)+2*a*(m-2)) := by unfold E at h; omega
  have hd : (m-1)*(m-2)-(D-1)*(D-2)=(p-1)*j*(m+D-3) := by
    have h1 := congrArg (fun z : Int => z*(m+D-3)) hm
    grind
  have hx := congrArg (fun z : Int => A a*z) hd
  grind

theorem rational_parameter (p a m l x y g : Int) (hl : l=g*x) (hm : m-2=g*y) :
  y*(E p a m l) = g*(m*Q p a x y-P p a x y) := by
  unfold E Q P A
  -- Multiplied identity, valid also at zero g or y.
  grind

theorem pq_difference (p a x y : Int) : P p a x y-2*Q p a x y = y*L p a x y := by
  unfold P Q L A; grind

theorem q_complete_square (p a x y : Int) :
  2*p*(p-1)*Q p a x y = L p a x y * L p a x y +
  (2*A a-(p-1)*(p+2*a))*L p a x y*y + A a*B p a*y*y := by
  unfold Q L A B; grind

theorem lead_form (p a : Int) : lead p a = 2*p*p*p*(p-1)-(p*p-1)*(p-2*a)*(p-2*a) := by
  unfold lead H; grind

theorem lead_nonsquare_reduced (p t z : Int) (hp : p>=5) (ht : 1<=t ∧ t<=p-4)
  (hz : z=p*p+t ∨ z=p*p-t)
  (hs : z*z=2*p*p*p*(p-1)-(p*p-1)*t*t) : False := by
  rcases hz with h|h
  · have hh : p*p*((t+1)*(t+1)-(p-1)*(p-1))=0 := by grind
    have hn : (t+1)*(t+1)=(p-1)*(p-1) := by
      have hp0 : p*p≠0 := Int.ne_of_gt (Int.mul_pos (show p>0 by omega) (show p>0 by omega))
      have hh0 := (Int.mul_eq_zero.mp hh).resolve_left hp0
      omega
    have hpos := Int.mul_pos (show p-1-(t+1)>0 by omega) (show p-1+(t+1)>0 by omega)
    grind
  · have hh : p*p*((t-1)*(t-1)-(p-1)*(p-1))=0 := by grind
    have hn : (t-1)*(t-1)=(p-1)*(p-1) := by
      have hp0 : p*p≠0 := Int.ne_of_gt (Int.mul_pos (show p>0 by omega) (show p>0 by omega))
      have hh0 := (Int.mul_eq_zero.mp hh).resolve_left hp0
      omega
    have hpos := Int.mul_pos (show p-1-(t-1)>0 by omega) (show p-1+(t-1)>0 by omega)
    grind

theorem constant_nonsquare_reduced (a j : Int) (ha : a>=2) (hj : 2*j=a+1) (hs : j*j=a) : False := by
  have h : (a-1)*(a-1)=0 := by
    have hh := congrArg (fun z : Int => z*z) hj
    grind
  have hp := Int.mul_pos (show a-1>0 by omega) (show a-1>0 by omega)
  omega

-- The three actual interior examples with unrestricted odd multiple m of p.
theorem general_scalar_witnesses : E 37 6 2949751 51525=0 ∧
  E 193 37 8501457 229881=0 ∧ E 277 58 4587397 3107830=0 := by decide

#print axioms discriminant_square
#print axioms pminus_one
#print axioms rational_parameter
#print axioms pq_difference
#print axioms q_complete_square
#print axioms lead_form
#print axioms lead_nonsquare_reduced
#print axioms constant_nonsquare_reduced
#print axioms general_scalar_witnesses
end CenteredScalar42
