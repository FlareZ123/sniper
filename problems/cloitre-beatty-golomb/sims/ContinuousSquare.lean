import Std

namespace BeattyContinuousSquare

-- Algebraic core of the explicit r=4 example.  The real increasing
-- homeomorphism construction and convergence are established in prose.
def phi (F : Rat → Rat) (x : Rat) : Rat := F (x/2 - 5/9) + 10/9
def invPhi (G : Rat → Rat) (x : Rat) : Rat := 2 * G (x - 10/9) + 10/9

theorem affine_changes_inverse (F G : Rat → Rat)
    (hFG : ∀ x, F (G x) = x) (hGF : ∀ x, G (F x) = x) :
    (∀ x, phi F (invPhi G x) = x) ∧ (∀ x, invPhi G (phi F x) = x) := by
  constructor
  · intro x
    unfold phi invPhi
    have he : (2 * G (x - 10 / 9) + 10 / 9) / 2 - 5 / 9 = G (x - 10 / 9) := by grind
    rw [he, hFG]
    grind
  · intro x
    unfold phi invPhi
    have he : F (x / 2 - 5 / 9) + 10 / 9 - 10 / 9 = F (x / 2 - 5 / 9) := by grind
    rw [he, hGF]
    grind

theorem square_four_window (F G : Rat → Rat)
    (period : ∀ x, F (x+1) = F x + 1)
    (transfer : ∀ x, F (x/2) + F ((x+1)/2) = G x + 1/3)
    (x : Rat) :
    phi F x + phi F (x-1) + phi F (x-2) + phi F (x-3) = invPhi G x := by
  let z := x - 10/9
  have p0 : x/2 - 5/9 = z/2 := by grind
  have p1 : (x-1)/2 - 5/9 = (z+1)/2-1 := by grind
  have p2 : (x-2)/2 - 5/9 = z/2-1 := by grind
  have p3 : (x-3)/2 - 5/9 = (z+1)/2-2 := by grind
  have hm (t : Rat) : F (t-1) = F t - 1 := by
    have h := period (t-1)
    have he : t-1+1=t := by grind
    rw [he] at h
    grind
  have h2 : F ((z+1)/2-2) = F ((z+1)/2)-2 := by
    have h := hm ((z+1)/2-1)
    have he : (z+1)/2-1-1=(z+1)/2-2 := by grind
    rw [he, hm] at h
    grind
  unfold phi invPhi
  rw [p0,p1,p2,p3,hm,hm,h2]
  have hs := transfer z
  change F (z/2) + 10/9 + (F ((z+1)/2)-1+10/9) + (F (z/2)-1+10/9) + (F ((z+1)/2)-2+10/9) = 2*G z+10/9
  grind

theorem square_four_equation (F G : Rat → Rat)
    (hFG : ∀ x, F (G x) = x) (hGF : ∀ x, G (F x) = x)
    (period : ∀ x, F (x+1) = F x + 1)
    (transfer : ∀ x, F (x/2) + F ((x+1)/2) = G x + 1/3)
    (x : Rat) : phi F (phi F x + phi F (x-1) + phi F (x-2) + phi F (x-3)) = x := by
  rw [square_four_window F G period transfer]
  exact (affine_changes_inverse F G hFG hGF).1 x

theorem explicit_nonaffine (F : Rat → Rat)
    (h0 : F 0 = 0) (hhalf : F (1/2) = 1/3) (h1 : F 1 = 1) :
    phi F (19/9) - phi F (10/9) ≠ phi F (28/9) - phi F (19/9) := by
  unfold phi
  have e0 : (10/9 : Rat)/2-5/9=0 := by grind
  have e1 : (19/9 : Rat)/2-5/9=1/2 := by grind
  have e2 : (28/9 : Rat)/2-5/9=1 := by grind
  rw [e0,e1,e2,h0,hhalf,h1]
  grind

#print axioms affine_changes_inverse
#print axioms square_four_window
#print axioms square_four_equation
#print axioms explicit_nonaffine
end BeattyContinuousSquare
