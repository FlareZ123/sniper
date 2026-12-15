import Std.Tactic

/-! Scalar consequences of the low-branch cover argument.
The geometric intersection, resolution, and Kummer lemmas are in the paper. -/
namespace DaoLowBranch76

theorem branchDegreeBound (d l k : Int)
    (hk : 1 <= k) (hbudget : (34 - 2 * (d + l)) * k <= 6)
    (hsmall : d + l <= 13) : False := by
  have hcoeff : (8 : Int) <= 34 - 2 * (d + l) := by omega
  have hm := Int.mul_le_mul_of_nonneg_right hcoeff (by omega : 0 <= k)
  omega

theorem splitLineRange (d l k : Int)
    (hk : 1 <= k) (hbudget : (34 - 2 * (d + l)) * k <= 6)
    (hsmall : d + l <= 15) : k = 1 := by
  have hcoeff : (4 : Int) <= 34 - 2 * (d + l) := by omega
  have hm := Int.mul_le_mul_of_nonneg_right hcoeff (by omega : 0 <= k)
  omega

theorem fourBranchRange (k : Int) (hk : 1 <= k)
    (hbudget : (34 - 2 * (4 + 12)) * k <= 6) : k = 1 ∨ k = 2 ∨ k = 3 := by
  omega

theorem equalityLoss (frac e b q : Int)
    (hf : 0 <= frac) (hbe : b <= e) (heq : e <= q)
    (hmax : frac + q <= 12) (hlower : 26 <= 2 + frac + e + b) :
    frac = 0 ∧ e = 12 ∧ b = 12 ∧ q = 12 := by omega

theorem equalityPoint (h a b c : Int)
    (ha : 0 <= a) (hb : 0 <= b) (hc : 0 <= c)
    (he : h = a + b + c) (hmax : h <= a ∨ h <= b ∨ h <= c) :
    (a = 0 ∧ b = 0) ∨ (a = 0 ∧ c = 0) ∨ (b = 0 ∧ c = 0) := by omega

theorem conicGaussBudget (d1 d2 : Int) (h1 : d1 <= 2) (h2 : d2 <= 2) :
    24 * 2 - 2 * ((7 * 2 - d1) + (7 * 2 - d2)) <= 0 := by omega

theorem cubicSurfaceLineBound (k : Int) (hk : 1 <= k)
    (h : 26 * k <= 2 + 24 * k) : k = 1 := by omega

theorem cubicSurfaceDegreeBound (sigma : Int) (h : 9 * sigma <= 27) :
    sigma <= 3 := by omega

theorem concurrentLineBound (l1 l2 l3 : Int)
    (h1 : 6 * l1 <= 49) (h2 : 6 * l2 <= 49) (h3 : 6 * l3 <= 49) :
    l1 + l2 + l3 <= 24 := by omega

theorem ruledHorizontalContradiction (u n k : Int)
    (hu : 0 <= u) (hn : 1 <= n) (hk : 1 <= k)
    (h : 30 * u + 28 * (n*k) <= 18 * u + 24 * (n*k)) : False := by
  have hnk := Int.mul_le_mul_of_nonneg_right hn (by omega : 0 <= k)
  omega

theorem excludeConicLineProfile (sigma : Int) (h : sigma <= 5) (hlower : 43 <= sigma) : False := by omega

end DaoLowBranch76

#print axioms DaoLowBranch76.branchDegreeBound
#print axioms DaoLowBranch76.splitLineRange
#print axioms DaoLowBranch76.fourBranchRange
#print axioms DaoLowBranch76.equalityLoss
#print axioms DaoLowBranch76.equalityPoint
#print axioms DaoLowBranch76.conicGaussBudget
#print axioms DaoLowBranch76.cubicSurfaceLineBound
#print axioms DaoLowBranch76.cubicSurfaceDegreeBound
#print axioms DaoLowBranch76.concurrentLineBound
#print axioms DaoLowBranch76.ruledHorizontalContradiction
#print axioms DaoLowBranch76.excludeConicLineProfile
