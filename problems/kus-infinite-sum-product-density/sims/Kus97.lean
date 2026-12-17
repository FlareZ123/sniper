import Std

namespace Kus97

def Unbounded (S : Nat → Prop) : Prop := ∀ N, ∃ n, S n ∧ N ≤ n

-- The three active cells of a multiplicative rank-one rectangle suffice.
-- v is a completely additive valuation on positive natural numbers.
theorem rankOneWindowObstruction (v : Nat → Nat)
    (additive : ∀ x y, 0 < x → 0 < y → v (x*y) = v x + v y)
    (a b z00 z01 z10 z11 : Nat)
    (h00 : 0 < z00) (h01 : 0 < z01) (h10 : 0 < z10) (h11 : 0 < z11)
    (rankOne : z00*z11 = z01*z10) (zeroAnchor : v z00 = 0)
    (l01 : a ≤ v z01) (l10 : a ≤ v z10) (u11 : v z11 ≤ b)
    (window : b < 2*a) : False := by
  have h := congrArg v rankOne
  rw [additive z00 z11 h00 h11, additive z01 z10 h01 h10, zeroAnchor, Nat.zero_add] at h
  omega

-- Infinite-rectangle obstruction, assuming only the eventual separation
-- provided by the analytic phase construction. No density claim here.
theorem noSumProduct (A B C : Nat → Prop) (h : Nat → Int)
    (hrange : ∀ n, h n = 1 ∨ h n = -1)
    (hmul : ∀ b c, h (b*c) = h b * h c)
    (hA : ∀ n, A n → h n = -1)
    (sep : ∀ c a, h c = -1 → ∃ N, ∀ b, N ≤ b → ¬ (A (b+a) ∧ A (b*c)))
    (huB : Unbounded B) (huC : Unbounded C)
    (hSum : ∀ b c, B b → C c → A (b+c))
    (hProd : ∀ b c, B b → C c → A (b*c)) : False := by
  obtain ⟨b0, hb0, _⟩ := huB 1
  obtain ⟨c0, hc0, _⟩ := huC 1
  have hCpos : ∀ c, C c → h c = 1 := by
    intro c hc
    rcases hrange c with hh | hh
    · exact hh
    · obtain ⟨N, hN⟩ := sep c c0 hh
      obtain ⟨b, hb, hNb⟩ := huB N
      exact False.elim (hN b hNb ⟨hSum b c0 hb hc0, hProd b c hb hc⟩)
  have hBpos : ∀ b, B b → h b = 1 := by
    intro b hb
    rcases hrange b with hh | hh
    · exact hh
    · obtain ⟨N, hN⟩ := sep b b0 hh
      obtain ⟨c, hc, hNc⟩ := huC N
      apply False.elim (hN c hNc _)
      constructor
      · rw [Nat.add_comm]; exact hSum b0 c hb0 hc
      · rw [Nat.mul_comm]; exact hProd b c hb hc
  have hbad := hA (b0*c0) (hProd b0 c0 hb0 hc0)
  rw [hmul b0 c0, hBpos b0 hb0, hCpos c0 hc0] at hbad
  omega

-- Exact integer-scaled algebra of a sign-reversing interpolation.
def blend (D k x y : Int) : Int := (D-k)*x+k*y

theorem sameWeightBound (D k x y x' y' e : Int)
    (hk : 0 ≤ k) (hD : k ≤ D)
    (hx : x+x' ≤ e) (hy : y+y' ≤ e) :
    blend D k x y + blend D k x' y' ≤ D*e := by
  have h1 := Int.mul_le_mul_of_nonneg_left hx (show 0 ≤ D-k by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hy hk
  unfold blend
  simp only [Int.mul_add, Int.sub_mul] at h1 h2 ⊢
  omega

theorem nextWeightBound (D k x y x' y' e M : Int)
    (hk : 0 ≤ k) (hD : k ≤ D)
    (hx : x+x' ≤ e) (hy : y+y' ≤ e)
    (hxy : y'-x' ≤ 2*M) :
    blend D k x y + blend D (k+1) x' y' ≤ D*e+2*M := by
  have h := sameWeightBound D k x y x' y' e hk hD hx hy
  unfold blend at h ⊢
  simp only [Int.add_mul, Int.sub_mul, Int.one_mul] at h ⊢
  omega

theorem positiveMarginImpossible (D k x y x' y' e M m m' : Int)
    (hk : 0 ≤ k) (hD : k ≤ D)
    (hx : x+x' ≤ e) (hy : y+y' ≤ e)
    (hxy : y'-x' ≤ 2*M)
    (h1 : m < blend D k x y) (h2 : m' < blend D (k+1) x' y')
    (margin : D*e+2*M ≤ m+m') : False := by
  have h := nextWeightBound D k x y x' y' e M hk hD hx hy hxy
  omega

#print axioms rankOneWindowObstruction
#print axioms noSumProduct
#print axioms sameWeightBound
#print axioms nextWeightBound
#print axioms positiveMarginImpossible

end Kus97
