import Std

namespace OpenScaffold102

-- A macro scaffold with N compiler labels has N+4 old common labels,
-- one inserted pair per half of that number, and two extra pairs.
theorem scaffoldLength (N q : Nat) (hq : 2*q=N+4) :
    N+4+2*q+4=2*N+12 := by omega

theorem groupSize (q r k : Nat) (hq : 2 <= q) (hr : r <= 2)
    (hk : k=3 ∨ k=4) : 3 <= k ∧ k <= 5 := by omega

theorem roundCount (q r : Nat) (hq : 1 <= q) (hr : r <= 2) :
    3*q+r-(q+r-1)=2*q+1 := by omega

theorem meetsAll (q r : Nat) (hq : 1 <= q) (hr : r <= 2) :
    q+r <= 2*q+1 := by omega

theorem noPartialUnion (s q r included excluded : Nat) (hq : 1 <= q)
    (hr : r <= 2) (hs : s=3*q+r) (hpart : included+excluded=s)
    (he : excluded <= q+r-1) : q+r <= included := by omega

theorem partitionRemainder (s : Nat) (hs : 3 <= s) (h : 5 < s) :
    3 <= s-3 := by omega

theorem noWholeGroup (run group : Nat) (hr : run <= 2) (hg : 3 <= group) :
    ¬ group <= run := by omega

theorem minoritySize (H a b c d cap : Nat) (ha : a < H) (hb : b < H)
    (hc : c < H) (hd : d < H) (he : cap <= 1) :
    a+b+c+d+cap <= 4*H+3 := by omega

#print axioms scaffoldLength
#print axioms groupSize
#print axioms roundCount
#print axioms meetsAll
#print axioms noPartialUnion
#print axioms partitionRemainder
#print axioms noWholeGroup
#print axioms minoritySize
end OpenScaffold102
