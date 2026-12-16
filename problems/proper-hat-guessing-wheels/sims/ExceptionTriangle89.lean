import Lean
-- Only scalar consequences; the relational argument is in the note.
theorem one_empty_one_singleton (d r : Nat) (hs : d + r = 6)
    (hd : d <= 3) : 1 + 2*d + 3*r >= 16 := by omega
theorem equality_profile (n0 n1 n2 r : Nat)
    (ht : n0+n1+n2+r = 8) (hs : n1 <= 3)
    (hzero : n0 > 0 -> 14 <= n1+2*n2+3*r)
    (hb : n1+2*n2+3*r <= 13) :
    n0 = 0 /\ n1 = 3 /\ n2 = 5 /\ r = 0 := by omega
#print axioms one_empty_one_singleton
#print axioms equality_profile
