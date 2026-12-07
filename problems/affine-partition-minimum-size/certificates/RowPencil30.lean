import Std

/-! Scalar arithmetic behind the full-row transport lemma. The finite-field
pencil identity and trajectory geometry are proved in the manuscript. -/
namespace RowPencil30

theorem noZero (q g e w : Nat) (h : g*e < q)
    (hs : -(Int.ofNat (g*e)) <= (Int.ofNat q)*(Int.ofNat w-1)) : 0 < w := by
  by_cases hw : w = 0
  · subst w
    simp at hs
    omega
  · omega

theorem noRepeat (q g n : Nat) (hg : 0 < g) (hq : g*g < q)
    (hn : n = g*q) (hbound : n <= g*(g*g)) : False := by
  subst n
  have h := Nat.mul_lt_mul_of_pos_left hq hg
  omega

theorem row49 (g j G : Nat) (hg : g = 4 ∨ g = 5 ∨ g = 6)
    (hj : 91 <= 98 + j ∧ j + 98 <= 91 + 2*g)
    (hG : 47-j <= G ∧ G <= 47) :
    g*g < 49 ∧ g*g <= G ∧ g*(50-G) < 49 := by
  rcases hg with h|h|h <;> subst g <;> omega

theorem completion5 (d : Nat) (hd : 2 <= d ∧ d <= 5) :
    d*47-9 > 1+50*(d-1) := by omega

theorem goodNormals5 : 10*47 < 10*49 ∧ 5*5 < 47-9 := by decide

theorem newLower (ell T s R : Nat) (hR : R=2401+48*(ell+T+s))
    (h : (T=0 ∧ 91<=ell) ∨ (T>0 ∧ 92<=ell+T)) : 6769<=R := by omega

theorem parallel91Narrow (g r j G n : Nat) (hg : g=4 ∨ g=5 ∨ g=6)
    (h : r+j+98 = 91+2*g) (hG : 47-j<=G ∧ G<=47)
    (hn : 8<=n ∧ G+n<=50) : g=6 ∧ r=0 ∧ j=5 ∧ G=42 ∧ n=8 := by
  rcases hg with h'|h'|h' <;> subst g <;> omega

#print axioms noZero
#print axioms noRepeat
#print axioms row49
#print axioms completion5
#print axioms goodNormals5
#print axioms newLower
#print axioms parallel91Narrow
end RowPencil30
