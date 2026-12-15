import Std
namespace RankDegreeCost91

/-- The signed local cost of the graph and mixed profile, with exact graph
    mass and rank-sum channels. No division or subtraction on naturals. -/
theorem doubled_cost
    (a b rd ru rh l e h L mass base cap loss : Int)
    (ha : a = rd - l - 5*e + 14)
    (hb : b = ru - base)
    (hr : rh = rd + ru)
    (hm : mass = h + L + l + 2*e)
    (hbase : base = cap - loss) :
    2*(a+b) = 2*rh - 5*mass + 3*l + 5*(h+L) + 28 - 2*cap + 2*loss := by
  omega

/-- Same ranked degree vector and number of loops determines the edge count
    and the signed slot regret, regardless of adjacency realization. -/
theorem degree_loop_determines_cost (rank d l e e' a a' : Int)
    (h : d = l + 2*e) (h' : d = l + 2*e')
    (ha : a = rank - l - 5*e + 14)
    (ha' : a' = rank - l - 5*e' + 14) : a = a' := by omega

def bit (b : Bool) : Nat := if b then 1 else 0

def parity (a b : Bool) : Bool := (a && !b) || (!a && b)

def carry (a b c : Bool) : Bool := (a && b) || (parity a b && c)

theorem full_adder (a b c : Bool) :
    bit a + bit b + bit c = bit (parity (parity a b) c) + 2*bit (carry a b c) := by
  cases a <;> cases b <;> cases c <;> decide

theorem half_adder (a b : Bool) :
    bit a + bit b = bit (parity a b) + 2*bit (a && b) := by
  cases a <;> cases b <;> decide

theorem complement_weight (w : Int) (a : Bool) :
    -w * Int.ofNat (bit a) = w * Int.ofNat (bit (!a)) - w := by
  cases a <;> simp [bit]

#print axioms doubled_cost
#print axioms degree_loop_determines_cost
#print axioms full_adder
#print axioms half_adder
#print axioms complement_weight
end RankDegreeCost91
