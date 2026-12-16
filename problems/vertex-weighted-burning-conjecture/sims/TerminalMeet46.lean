import Std
import Std.Tactic

namespace TerminalMeet46

-- A vertex is an interval between two consecutive cut coordinates.  If the
-- center's start/end are c,e and the target's start/end are a,b, the two
-- directional departure distances are expressed without truncated subtraction.
def Reach (r c e a b : Nat) : Prop :=
  (a ≤ c → e ≤ b + r) ∧ (c ≤ a → a ≤ c + r)

-- The chosen center ends no later than y+r, where y is the first target's
-- end. Every intervening target ending at/after y and starting by c+r is hit.
theorem greedyInterval {r c e a b y : Nat}
    (he : e ≤ y + r) (hy : y ≤ b) (ha : a ≤ c + r) :
    Reach r c e a b := by
  constructor
  · intro _; omega
  · intro _; exact ha

-- If q is the first known cut above c+r, all known earlier starts satisfy
-- the right-distance test. No hidden cut below the truncation boundary is allowed.
theorem knownAdvance {a c r q cap : Nat} (ha : a < q) (hc : a ≤ cap)
    (hn : ∀ x : Nat, x ≤ cap → c + r < x → q ≤ x) :
    a ≤ c + r := by
  by_cases h : a ≤ c + r
  · exact h
  · have h' : c + r < a := by omega
    have := hn a hc h'
    omega

-- Clipping an unknown next cut to cap+1 is a lower bound.
theorem clippedNext {cap q : Nat} (h : cap < q) : cap+1 ≤ q := by omega

-- The exact endpoint reflection coordinate of the last remaining vertex.
theorem reflectMass {M K S g hi R : Nat}
    (hS : S = M+K) (hG : hi+g = S) (hR : R+K ≤ g) : hi+R ≤ M := by omega

-- The induction hypothesis covers the residual word when its mass before
-- its last vertex is below cap.  The bounds lo,hi refer to its actual cuts.
theorem peelMass {M cap L R lo hi : Nat}
    (hcap : 0 < cap) (h : M+1 ≤ L+R+cap)
    (hlo : L ≤ lo) (hhi : hi+R ≤ M) : hi-lo ≤ cap-1 := by omega

-- Representatives are lower bounds, never optimistic substitutes.
theorem dominance {l r l' r' target : Nat}
    (hl : l ≤ l') (hr : r ≤ r') (ht : target ≤ l+r) :
    target ≤ l'+r' := by omega

-- The k-t remaining distinct nonnegative radii dominate the initial profile;
-- this is the elementary successor step for a strictly increasing list.
theorem rankStep {i a b : Nat} (h : i ≤ a) (hab : a < b) : i+1 ≤ b := by omega

-- A monotone map can safely keep only the largest prefix reached by a subset.
theorem maxStep {f : Nat → Nat} (hm : ∀ a b, a ≤ b → f a ≤ f b)
    {a b : Nat} : f a ≤ f (max a b) := hm a _ (Nat.le_max_left a b)

theorem exactCounts : 17030732088 + 149137096 = 2^34 := by decide

theorem splitCounts : 131072 * 131072 = 2^34 := by decide

theorem groupCounts : 1725 * 582 = 1003950 := by decide

#print axioms greedyInterval
#print axioms knownAdvance
#print axioms clippedNext
#print axioms reflectMass
#print axioms peelMass
#print axioms dominance
#print axioms rankStep
#print axioms maxStep
#print axioms exactCounts
#print axioms splitCounts
#print axioms groupCounts
end TerminalMeet46
