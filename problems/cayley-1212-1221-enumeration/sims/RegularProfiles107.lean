import Std.Tactic

-- Scalar identities used in the connected-component / moment proofs.
-- These are kernel-checked auxiliary lemmas, not a formalization of the
-- combinatorial bijection or complex singularity analysis.

namespace RegularProfiles107

theorem filledDeficit (n b r M F : Int)
    (hm : M = n - b) (hf : F = 2*n + M - r) :
    3*n - F = b + r := by omega

theorem equalGapCount (n b r M F e L Q c : Int)
    (hm : M = n - b) (hf : F = 2*n + M - r)
    (hL : L = F + M + e) (hQ : Q = (c+4)*n - L) :
    Q = c*n + 2*b + r - e := by
  rw [Int.add_mul] at hQ
  omega

theorem insertedFilled (n b h d a f F F' b' : Int)
    (hF : F = 3*(n-1)-b-h) (hf : f = h+1-a)
    (hF' : F' = F + d+a+f) (hb' : b' = b-d+1) :
    F' = 3*n-b'-1 := by omega

theorem componentBound (m h d a f v : Int)
    (hd : h-2 <= d) (hf : f = h+1-a) (hv : f <= v)
    (hm : m = d+a+v) : 2*h <= m+1 := by omega

theorem profileSlots (c n b e : Int) :
    (c+4)*n - ((3*n-b-1)+(n-b)+e) = c*n+2*b+1-e := by
  rw [Int.add_mul]
  omega

-- An opening strictly inside two maximal old spans forces three active
-- spans just to its right.  Closing is the reflected statement.
def active (f l gap : Int) : Prop := f <= gap /\ gap < l

theorem openingTriple (f1 l1 f2 l2 fn ln : Int)
    (h1 : f1 < fn /\ fn < l1) (h2 : f2 < fn /\ fn < l2)
    (hn : fn < ln) : active f1 l1 fn /\ active f2 l2 fn /\ active fn ln fn := by
  simp only [active]
  omega

theorem closingTriple (f1 l1 f2 l2 fn ln : Int)
    (h1 : f1 < ln /\ ln < l1) (h2 : f2 < ln /\ ln < l2)
    (hn : fn < ln) :
    active f1 l1 (ln-1) /\ active f2 l2 (ln-1) /\ active fn ln (ln-1) := by
  simp only [active]
  omega

-- Twice the negative singular exponent is 2*t - p - 2*q,
-- where p counts active one-root factors and q multi-root factors.
theorem momentExponent (t e l p q : Int)
    (hp : 0 <= p) (hq : 0 <= q) (ht : t <= e+l+1)
    (hfull : t = e+l+1 -> 2 <= p+2*q) :
    2*t-p-2*q <= 2*(e+l) := by
  omega

end RegularProfiles107
#print axioms RegularProfiles107.filledDeficit
#print axioms RegularProfiles107.equalGapCount
#print axioms RegularProfiles107.insertedFilled
#print axioms RegularProfiles107.componentBound
#print axioms RegularProfiles107.profileSlots
#print axioms RegularProfiles107.openingTriple
#print axioms RegularProfiles107.closingTriple
#print axioms RegularProfiles107.momentExponent
