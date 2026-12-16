import Std.Tactic

namespace ModThreePacking19
abbrev Pt := Int × Int

def diff (x y : Pt) : Pt := (x.1-y.1,x.2-y.2)
def triple (x : Pt) : Pt := (3*x.1,3*x.2)

theorem residue_injectivity
    (w : Pt → Int) (R s : Int)
    (htri : ∀ x y, w (diff x y) ≤ w x + w y)
    (hscale : ∀ x, w (triple x) = 3*w x)
    (hmin : ∀ x, x ≠ (0,0) → s ≤ w x)
    (hsep : 2*R < 3*s)
    (x y : Pt) (hx : w x ≤ R) (hy : w y ≤ R)
    (hm1 : x.1 % 3 = y.1 % 3) (hm2 : x.2 % 3 = y.2 % 3) : x = y := by
  let z : Pt := ((x.1-y.1)/3,(x.2-y.2)/3)
  have he : triple z = diff x y := by
    apply Prod.ext
    · simp [triple, diff, z]
      omega
    · simp [triple, diff, z]
      omega
  have hw : w (triple z) ≤ 2*R := by
    rw [he]
    have ht := htri x y
    omega
  rw [hscale] at hw
  have hz : z = (0,0) := by
    by_cases hz0 : z = (0,0)
    · exact hz0
    · have hl := hmin z hz0
      omega
  rw [hz] at he
  have he1 := congrArg Prod.fst he
  have he2 := congrArg Prod.snd he
  apply Prod.ext
  · simp [triple, diff] at he1
    omega
  · simp [triple, diff] at he2
    omega

theorem nonzero_opposite (x : Pt) (hx : x ≠ (0,0)) : x ≠ (-x.1,-x.2) := by
  intro h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  simp at h1 h2
  apply hx
  apply Prod.ext <;> simp <;> omega

theorem four_pairs (m : Nat) (h : 2*m+1 ≤ 9) : m ≤ 4 := by omega

-- A relation of weight w <= floor(2h/3) has h-w >= ceil(h/3).
theorem slack_lower_bound (h w : Nat) (hw : 3*w ≤ 2*h) : (h+2)/3 ≤ h-w := by omega

#print axioms residue_injectivity
#print axioms nonzero_opposite
#print axioms four_pairs
#print axioms slack_lower_bound
end ModThreePacking19
