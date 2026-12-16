import Std

namespace BlockerCapacity50

-- A second common-blocker rejection would require rejecting an existing basis.
theorem existing_donor_contradiction {a : Type} (Basis : a → a → a → Prop)
    (p q r : a) (h : Basis p q r)
    (blocked : ¬ Basis p q r) : False := blocked h

-- Two distinct forbidden completions of one pair are impossible.
theorem cross_transfer_contradiction {a : Type} (Forbidden : a → a → a → Prop)
    (u v z t : a) (unique : ∀ a b c d, Forbidden a b c → Forbidden a b d → c = d)
    (h : Forbidden u v z) (h' : Forbidden u v t) (hne : z ≠ t) : False :=
  hne (unique u v z t h h')

-- All B edges of the target occur among the literal labels of the source M-double
-- pairs. f counts labels of that collection with two O target occurrences.
theorem parallelIncidences (d b f e o l q : Nat)
    (hinc : 2*d + b ≤ f + (o-l)) (hf : f ≤ e) (hl : l ≤ o)
    (hslot : 2*d + b + q ≤ f + 2*d) :
    2*d+b+l ≤ e+o ∧ b+q ≤ e := by omega

-- M-pairs that touch the exclusive nonduplicate set lie wholly in it;
-- on the common set, at most c vertices outside opposite O can be used as mates.
theorem matchingTransfer (i ox oy l c w e : Nat)
    (hc : i + l = ox + oy + c)
    (h : oy ≤ l + w + c + 2*e) :
    ox + 2*oy ≤ i + 2*l + w + 2*e := by omega

-- These are the exact summed degree equation, the new parallel-label count,
-- matching transfer, B capacities, and overlap constraints.
theorem universalCore (u n H V W Q J L B E A R : Nat)
    (ha : J = Q+A) (hr : V=2*B+R) (hl : L ≤ A) (hj : J ≤ 2*u)
    (he : B ≤ E)
    (hdeg : H+V+W+2*E+2*J = 2*u+3*Q+2*B)
    (hparallel : H+B+2*L ≤ V+E+Q)
    (hmatching : 2*n+Q ≤ 2*H+2*E+W+4*L) :
    4*n+2*A+W+2*R ≤ 10*u := by omega

-- For separated singleton holders, q is any simultaneous lower bound on
-- blocked reciprocal donor slots. 2q+B<=E follows from q+b_Z<=e_Z.
theorem separatedCore (u n H V W Q B E q : Nat)
    (hdeg : H+V+W+2*E = 2*u+Q+2*B)
    (hparallel : H+B ≤ V+E+Q)
    (hmatching : 2*n+Q ≤ 2*H+2*E+W)
    (hb : 2*B ≤ V) (hw : B ≤ W)
    (hq : 2*q+B ≤ E) (hr : Q ≤ u+V+q) :
    10*n+9*q ≤ 23*u := by omega

#print axioms existing_donor_contradiction
#print axioms cross_transfer_contradiction
#print axioms parallelIncidences
#print axioms matchingTransfer
#print axioms universalCore
#print axioms separatedCore

end BlockerCapacity50
