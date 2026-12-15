import Lean

namespace PrivateEar104

/-- The selected parent coordinates determine the omitted sink coordinate. -/
theorem parentDominance (a b L : Int) :
    let m := min a b
    let q := min (a + L - 1) (m + L + 1)
    let w := min (b + L - 1) (m + L + 1)
    m + L = 1 + min q w := by
  dsimp
  simp only [Int.min_def]
  repeat first | omega | split

/-- The same identity is valid after normalization by the root height. -/
theorem normalizedParentDominance (a b L h : Int) :
    let m := min a b
    let q := min (a + L - 1) (m + L + 1)
    let w := min (b + L - 1) (m + L + 1)
    m + L - h = 1 + min (q-h) (w-h) := by
  dsimp
  simp only [Int.min_def]
  split <;> split <;> split <;> split <;> omega

/-- A strictly closer port distinguishes corresponding interior positions. -/
theorem strictPortSeparation (a b L delta : Int) (hab : a < b)
    (hd : delta < L) :
    min (delta+a) (2*L-delta+min a b) <
      min (delta+b) (2*L-delta+min a b) := by
  simp only [Int.min_def]
  split <;> split <;> split <;> omega

/-- Equal ports force identical codes at corresponding arm positions. -/
theorem equalPortCode (a b L delta : Int) (hab : a = b) :
    min (delta+a) (2*L-delta+min a b) =
      min (delta+b) (2*L-delta+min a b) := by
  simp [hab]

/-- The unequal-height critical pair has equal normalized code on equal ports. -/
theorem criticalEqualCode (a b L D : Int) (hab : a = b) (hL : 2 <= L) :
    min (1+b) (2*L-1+min a b) - (D+1) = a-D := by
  simp only [Int.min_def]
  split <;> split <;> omega

/-- A two-exit region with equal entrance distances has equal port distances. -/
theorem twoExitEquality (a b l : Int) (hl : 0 < l)
    (heq : min (1+a) (l+1+b) = min (l+1+a) (1+b)) : a = b := by
  simp only [Int.min_def] at heq
  split at heq <;> split at heq <;> omega

/-- A shortest walk with net height increase plus two has one down-step. -/
theorem oneDown (up down k j : Int) (hnet : up-down=k-j)
    (hlen : up+down=k-j+2) : down=1 := by omega

/-- Two distinct depth-D ports cannot have a common ancestor of depth j-1 >= D.
    Here the hypothesis records the maximum common-ancestor depth. -/
theorem impossibleCommonAncestor (D j d : Int) (hd : d<D) (hj : D<j)
    (ha : j-1<=d) : False := by omega

end PrivateEar104

#print axioms PrivateEar104.parentDominance
#print axioms PrivateEar104.normalizedParentDominance
#print axioms PrivateEar104.strictPortSeparation
#print axioms PrivateEar104.equalPortCode
#print axioms PrivateEar104.criticalEqualCode
#print axioms PrivateEar104.twoExitEquality
#print axioms PrivateEar104.oneDown
#print axioms PrivateEar104.impossibleCommonAncestor
