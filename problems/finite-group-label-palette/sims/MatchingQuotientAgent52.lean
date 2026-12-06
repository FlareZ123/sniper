import Std

namespace MatchingQuotientAgent52

-- All residue identities use integer representatives, so no truncated subtraction.
theorem rigidCount (k b t : Nat) (hb : b < 2) (ht : t <= k)
    (hp : t % 2 = b) (hr : k < b + 2) : t = b := by omega

theorem rigidGroup (k b : Nat) (hk : 0 < k) (hb : b < 2)
    (hr : k < b + 2) (he : b <= k) : k = 1 ∨ (k = 2 ∧ b = 1) := by omega

theorem rigidDoubleSpin (t : Int) (h : t = 1) : 2*t - 2 = 0 := by omega

theorem mixedBridgeBudget (du dv s : Int) (hm : (du - dv) % 4 = 2)
    (lo : -3 <= s) (hi : s <= 3) : (2*(du-dv)+s) % 8 ≠ 0 := by omega

theorem fourBridgeFailure (du dv s : Int) (hm : (du - dv) % 4 = 2)
    (lo : -4 <= s) (hi : s <= 4) (h : (2*(du-dv)+s) % 8 = 0) :
    s = -4 ∨ s = 4 := by omega

-- A normal pair has one equal signed-spin pair, and an exceptional pair none.
theorem normalDifference (du dv z : Int) (hpar : (du-dv)%2=0)
    (hz : z = -1 ∨ z = 1) : (2*(du-dv)+2*z)%4=2 := by omega

theorem defectDifference (du dv : Int) (hm : (du-dv)%4=2) :
    (2*(du-dv))%8=4 := by omega

-- The total red parity in a contracted matched pair is the intended one.
theorem pairParity (du dv m q R cu cv pu pv : Int)
    (hm : 2*m = du+dv-2) (hq : q=dv-1)
    (hpar : du%2=dv%2) (hR : R%2=(cu+cv)%2)
    (hu : pu%2=(cu-du/2)%2) (hv : pv%2=(cv-dv/2)%2) :
    (m-R+q)%2=(pu+pv)%2 := by omega

theorem singletonParity (d m p R : Int) (_hm : 2*m=d)
    (hR : R%2=(m-p)%2) : (m-R)%2=p%2 := by omega

theorem singletonHalf (d m r : Int) (hd : d=2*m) (hr : r=m) :
    d+2*r=2*d := by omega

-- Spin contributions on a list of singleton boundary groups are bounded by count.
def spins : List Int → Prop
  | [] => True
  | x :: xs => (x = -1 ∨ x = 1) ∧ spins xs

theorem spinBound (xs : List Int) (h : spins xs) :
    -((xs.length : Int)) <= xs.sum ∧ xs.sum <= (xs.length : Int) := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [spins] at h
    have hb := ih h.2
    simp only [List.sum_cons, List.length_cons, Int.natCast_succ]
    rcases h.1 with hneg | hpos <;> omega

theorem mixedListRepair (du dv : Int) (xs : List Int) (hs : spins xs)
    (hn : xs.length <= 3) (hm : (du-dv)%4=2) :
    (2*(du-dv)+xs.sum)%8 ≠ 0 := by
  have hb := spinBound xs hs
  apply mixedBridgeBudget du dv xs.sum hm <;> omega

#print axioms rigidCount
#print axioms rigidGroup
#print axioms mixedBridgeBudget
#print axioms fourBridgeFailure
#print axioms normalDifference
#print axioms defectDifference
#print axioms pairParity
#print axioms singletonParity
#print axioms singletonHalf
#print axioms spinBound
#print axioms mixedListRepair
end MatchingQuotientAgent52
