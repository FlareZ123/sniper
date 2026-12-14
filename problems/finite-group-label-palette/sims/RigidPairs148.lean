import Std
namespace RigidPairs148

def bit (b : Bool) : Nat := if b then 1 else 0
def wt (d r : Nat) : Nat := (d+2*r)%8
def mid (d r : Nat) : Nat := (wt d r / 2)%2

theorem wire2 (a b c : Bool) :
    (wt 2 (bit a+bit b) != wt 2 (bit b+bit c)) = Bool.xor a c := by
  cases a <;> cases b <;> cases c <;> decide

theorem wire2_middle (a b c : Bool) (h : Bool.xor a c = true) :
    mid 2 (bit a+bit b) != mid 2 (bit b+bit c) := by
  cases a <;> cases b <;> cases c <;> simp_all [Bool.xor, mid, wt, bit]

theorem wire4 (a b c d e : Bool)
    (h1 : Bool.xor a c = true) (h2 : Bool.xor b d = true) (h3 : Bool.xor c e = true) :
    a = e := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> simp_all [Bool.xor]

theorem neg_gate (s t y z : Bool) :
    (wt 3 (bit s+bit t+bit y) != wt 3 (bit s+bit t+bit z)) = Bool.xor y z := by
  cases s <;> cases t <;> cases y <;> cases z <;> decide

theorem neg_gate_middle (s t y z : Bool) (h : Bool.xor y z = true) :
    mid 3 (bit s+bit t+bit y) != mid 3 (bit s+bit t+bit z) := by
  cases s <;> cases t <;> cases y <;> cases z <;> simp_all [Bool.xor, mid, wt, bit]

theorem triangle_count (y z : Bool) (h : Bool.xor y z = true) : bit y + bit z = 1 := by
  cases y <;> cases z <;> simp_all [Bool.xor, bit]

theorem leaf_gate (s y l : Bool) :
    (wt 5 (1+bit s+bit y+bit l) != wt 1 (bit l)) = (s == y) := by
  cases s <;> cases y <;> cases l <;> decide

theorem leaf_middle (s l : Bool) :
    mid 5 (1+bit s+bit s+bit l) != mid 1 (bit l) := by
  cases s <;> cases l <;> decide

theorem positive_gate_compare (s l k : Bool) :
    (wt 5 (1+bit s+bit s+bit l) != wt 5 (1+bit s+bit s+bit k)) = Bool.xor l k := by
  cases s <;> cases l <;> cases k <;> decide

theorem positive_gate_middle (s l k : Bool) (h : Bool.xor l k = true) :
    mid 5 (1+bit s+bit s+bit l) != mid 5 (1+bit s+bit s+bit k) := by
  cases s <;> cases l <;> cases k <;> simp_all [Bool.xor, mid, wt, bit]

theorem positive_gate_exact (s y z l k : Bool) :
    ((wt 5 (1+bit s+bit y+bit l) != wt 1 (bit l)) &&
     (wt 5 (1+bit s+bit z+bit k) != wt 1 (bit k)) &&
     (wt 5 (1+bit s+bit y+bit l) != wt 5 (1+bit s+bit z+bit k))) =
    ((s == y) && (s == z) && Bool.xor l k) := by
  cases s <;> cases y <;> cases z <;> cases l <;> cases k <;> decide

-- Degree and red count bookkeeping for any removed collection of passive pairs.
theorem half_add_even (d k r : Nat) : (d+2*k)/2+r = d/2+k+r := by omega

theorem zero_weight_preserves_parity (d r : Nat) (h : (d+2*r)%8=0) : d%2=0 := by omega

theorem zero_total_preserves_count (n s : Nat) (h : (2*n+2*s)%8=0) (hs : s%2=0) : n%2=0 := by omega

-- Pairing a parity normal: selected stub bits have the same total parity as signs.
def parity : List Bool -> Bool
  | [] => false
  | x::xs => Bool.xor x (parity xs)
def flattenPairs : List (Bool × Bool) -> List Bool
  | [] => []
  | (x,y)::ps => x::y::flattenPairs ps
def signs : List (Bool × Bool) -> List Bool
  | [] => []
  | (x,y)::ps => Bool.xor x y::signs ps

theorem pair_parity (ps : List (Bool × Bool)) : parity (flattenPairs ps) = parity (signs ps) := by
  induction ps with
  | nil => rfl
  | cons p ps ih =>
    obtain ⟨x,y⟩ := p
    simp only [flattenPairs, signs, parity, ih]
    generalize parity (signs ps) = z
    cases x <;> cases y <;> cases z <;> decide

#print axioms wire2
#print axioms wire2_middle
#print axioms wire4
#print axioms neg_gate
#print axioms neg_gate_middle
#print axioms triangle_count
#print axioms leaf_gate
#print axioms leaf_middle
#print axioms positive_gate_compare
#print axioms positive_gate_middle
#print axioms positive_gate_exact
#print axioms half_add_even
#print axioms zero_weight_preserves_parity
#print axioms zero_total_preserves_count
#print axioms pair_parity
end RigidPairs148
