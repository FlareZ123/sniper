import Std

namespace CorridorRigidity104

abbrev Height := Int → Int → Int

def u (g : Height) (i j : Int) := g (i+1) j - g i j

def x (g : Height) (i j : Int) := u g i j - u g (i-1) j

def q (g : Height) (n i j : Int) := n + g i j - g i (j-1)

def c (g : Height) (n i j : Int) := q g n i j - q g n (i+1) j

theorem clip_identity (g : Height) (n i j : Int) :
    c g n i j = u g i (j-1) - u g i j := by
  simp [c,q,u]
  omega

theorem transverse_recurrence (g : Height) (n i j : Int) :
    q g n (i+1) j - 2*q g n i j + q g n (i-1) j =
      x g i j - x g i (j-1) := by
  simp [q,x,u]
  omega

theorem wedge_upper_cancel (X rawY : Int) :
    2*X*rawY-X*X = X*(2*rawY-X) := by
  rw [Int.mul_sub]
  congr 1
  ac_rfl

theorem cap_ramp (C Q : Int) :
    2*C*(Q-C)+C*C = 2*C*Q-C*C := by
  simp [Int.mul_sub, Int.mul_assoc]
  rw [← Int.mul_assoc 2 C C]
  have hh : 2*C*C = C*C+C*C := by
    rw [show (2:Int)=1+1 by decide, Int.add_mul, Int.one_mul, Int.add_mul]
  omega

theorem cleared_recurrence (X Xprev Y Yprev A F Fprev : Int)
    (h : 2*X*Y=A+F) (hp : 2*Xprev*Yprev=A+Fprev) :
    (2*Y*Yprev)*(X-Xprev) = A*(Yprev-Y)+F*Yprev-Fprev*Y := by
  calc
    (2*Y*Yprev)*(X-Xprev) = (2*X*Y)*Yprev-(2*Xprev*Yprev)*Y := by
      simp only [Int.mul_sub]
      ac_rfl
    _ = (A+F)*Yprev-(A+Fprev)*Y := by rw [h,hp]
    _ = A*(Yprev-Y)+F*Yprev-Fprev*Y := by
      simp only [Int.add_mul, Int.mul_sub]
      omega

theorem top_second_difference (z0 z1 z2 z3 X0 X1 X2 : Int)
    (h0 : z1-z0 = -X0) (_h1 : z2-z1 = -X1) (h2 : z3-z2 = -X2) :
    (z3+z2)-2*(z2+z1)+(z1+z0) = -(X2-X0) := by omega

theorem integer_threshold (v : Int) (lo : -1 < v) (hi : v < 1) : v=0 := by omega

-- A finite-interval transfer from unit differences to arbitrary equally
-- spaced differences; no rational interpolation machinery is needed.
def diff (d : Nat) : Nat → (Nat → Int) → Nat → Int
  | 0, f, i => f i
  | k+1, f, i => diff d k f (i+d) - diff d k f i

theorem commute_one (d k : Nat) (f : Nat → Int) (i : Nat) :
    diff d k (fun t => f (t+1)-f t) i = diff d k f (i+1)-diff d k f i := by
  induction k generalizing i with
  | zero => rfl
  | succ k ih =>
    simp only [diff, ih]
    rw [show i+d+1=i+1+d by omega]
    omega

theorem equal_along (f : Nat → Int) (i d : Nat)
    (h : ∀ t < d, f (i+t+1)=f (i+t)) : f (i+d)=f i := by
  induction d with
  | zero => simp
  | succ d ih =>
    have hp := ih (fun t ht => h t (by omega))
    have hs := h d (by omega)
    simpa [Nat.add_assoc] using hs.trans hp

theorem wide_difference_zero (d k : Nat) (f : Nat → Int) (i : Nat)
    (h : ∀ j ≤ d*k, diff 1 k f (i+j)=0) : diff d k f i=0 := by
  induction k generalizing f i with
  | zero => simpa [diff] using h 0 (by omega)
  | succ k ih =>
    have hstep : ∀ t < d, diff d k f (i+t+1)=diff d k f (i+t) := by
      intro t ht
      have hh : ∀ j ≤ d*k, diff 1 k (fun u => f (u+1)-f u) ((i+t)+j)=0 := by
        intro j hj
        rw [commute_one]
        have hle : t+j ≤ d*(k+1) := by rw [Nat.mul_add]; omega
        have hs := h (t+j) hle
        simpa [diff, Nat.add_assoc] using hs
      have hz := ih (fun u => f (u+1)-f u) (i+t) hh
      rw [commute_one] at hz
      omega
    have he := equal_along (fun j => diff d k f j) i d hstep
    simp [diff, he]

#print axioms clip_identity
#print axioms transverse_recurrence
#print axioms wedge_upper_cancel
#print axioms cap_ramp
#print axioms cleared_recurrence
#print axioms top_second_difference
#print axioms integer_threshold
#print axioms commute_one
#print axioms equal_along
#print axioms wide_difference_zero

end CorridorRigidity104
