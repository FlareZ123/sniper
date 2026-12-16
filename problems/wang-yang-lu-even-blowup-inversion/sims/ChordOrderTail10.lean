import Std

namespace ChordOrderTail10

-- Twice the exponent difference between the rectangular/full-rank bound
-- and h*(h-1)/2, with h=t+v and L=h+u. No division in the identity.
theorem high_exponent_identity (t v u : Nat) :
    2*t*(t+v+u+t)+v*v+t = (t+v)*(t+v)+(3*t*t+2*t*u+t) := by
  grind

theorem high_exponent (t v L h : Nat) (hh : h=t+v) (hL : h<=L) :
    h*h+v <= 2*t*(L+t)+v*v+h := by
  obtain ⟨u, hu⟩ := Nat.exists_eq_add_of_le hL
  subst L
  subst h
  have he := high_exponent_identity t v u
  omega

-- Each deletion destroys at most one intact Q,R pair.
theorem surviving_pair_budget (m n k N a : Nat) (hn : n=4*m)
    (hN : N+k=n) (ha : m<=a+k) : N-a<=3*m := by
  omega

-- Local prefix gluing: c is the alternating-crossing sum and x the
-- chosen chord's coefficient; d is its band twist/diagonal entry.
def bx (a b : Bool) := Bool.xor a b

theorem untwisted_gluing : ∀ s x c : Bool,
    ((s=bx s c) ∧ (bx s x=bx (bx s x) c)) ↔ c=false := by decide

theorem twisted_gluing : ∀ s x c : Bool,
    ((s=bx (bx s x) c) ∧ (bx s x=bx s c)) ↔ c=x := by decide

-- Boundary labels determine the same toggle at the two endpoints.
theorem boundary_toggle : ∀ a b c d : Bool,
    (((a=d) ∧ (b=c)) ∨ ((a=c) ∧ (b=d))) → bx a b=bx c d := by decide

-- Both the sharp-tail/high-rank estimate and the low-rank order estimate
-- use the same leading coefficient after balancing their exponents.
theorem balancing (n h2 : Nat) (hs : 2*n < h2) :
    2*n < h2 ∧ 6*n < 3*h2 := by omega

def cross (a b c d : Nat) : Bool :=
    decide (a<c ∧ c<b ∧ b<d ∨ c<a ∧ a<d ∧ d<b)

def parity (a b c d : Nat) : Bool :=
    bx (bx (decide (c<a)) (decide (d<a)))
       (bx (decide (c<b)) (decide (d<b)))

-- Four cross-pair order comparisons give the chord-crossing bit.
theorem crossing_parity : ∀ a b c d : Nat,
    a<b → c<d → a≠c → a≠d → b≠c → b≠d →
    parity a b c d = cross a b c d := by
  intro a b c d hab hcd hac had hbc hbd
  unfold parity cross bx
  grind

#print axioms high_exponent_identity
#print axioms high_exponent
#print axioms surviving_pair_budget
#print axioms untwisted_gluing
#print axioms twisted_gluing
#print axioms boundary_toggle
#print axioms balancing
#print axioms crossing_parity
end ChordOrderTail10
