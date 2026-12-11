import Std

namespace HierarchyClusters71

-- At a unary heavy-spine node, side=true means that the side
-- branch beats the continuing heavy child.
def cross (i j : Nat) (a b : Bool) : Bool :=
  if i < j then a else !b

-- All opposite-side branches at distinct levels have the same
-- cross orientation, independent of their order along the spine.
theorem opposite_cross (i j : Nat) (a b : Bool)
    (hij : i ≠ j) (hab : a ≠ b) : cross i j a b = a := by
  cases a <;> cases b <;> simp_all [cross]

theorem opposite_pair_agrees (i j k : Nat) (a b : Bool)
    (hij : i ≠ j) (hik : i ≠ k) (hab : a ≠ b) :
    cross i j a b = cross i k a b := by
  rw [opposite_cross i j a b hij hab, opposite_cross i k a b hik hab]

-- Signs of the three independent arcs of a labelled triangle.
def sgn (b : Bool) : Int := if b then 1 else -1

theorem triangle_wedge_sum (a b c : Bool) :
    sgn a * sgn b + sgn (!a) * sgn c + sgn (!b) * sgn (!c) ≤ 1 := by
  cases a <;> cases b <;> cases c <;> decide

theorem triangle_wedge_values (a b c : Bool) :
    let t := sgn a * sgn b + sgn (!a) * sgn c + sgn (!b) * sgn (!c)
    t = 1 ∨ t = -3 := by
  cases a <;> cases b <;> cases c <;> decide

-- The product of a constant cross sign over a class depends only
-- on its occupancy parity.
def signPow (b : Bool) (n : Nat) : Bool := b && (n % 2 == 1)

def xorRepeat (b : Bool) : Nat → Bool
  | 0 => false
  | n+1 => b ^^ xorRepeat b n

theorem xorRepeat_parity (b : Bool) (n : Nat) :
    xorRepeat b n = signPow b n := by
  induction n with
  | zero => cases b <;> decide
  | succ n ih =>
    simp only [xorRepeat, ih, signPow]
    cases b
    · simp
    · have h : n % 2 = 0 ∨ n % 2 = 1 := by omega
      rcases h with h | h <;>
        have h' : (n + 1) % 2 = 1 - n % 2 := by omega
      all_goals simp [h', h]

-- An integer occupancy witness: fixed-p local feasibility for a
-- fair block after 'off' vertices in a transitive quotient.
def feasible (off r : Nat) : Bool :=
  (r * (r - 1) / 2) % 2 == (r * off) % 2

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def countTerm (a b c d : Nat) : Nat :=
  if a+b+c+d = 5 && feasible 0 a && feasible a b &&
      feasible (a+b) c && feasible (a+b+c) d then
    (120 / (fact a * fact b * fact c * fact d)) *
      (16^a * 97^b * 773^c * 114^d) *
      2^((if a>0 then 1 else 0)+(if b>0 then 1 else 0)+
         (if c>0 then 1 else 0)+(if d>0 then 1 else 0)-1)
  else 0

def witnessNumerator : Nat :=
  (List.range 6).foldl (fun s a => s +
    (List.range 6).foldl (fun t b => t +
      (List.range 6).foldl (fun u c => u +
        (List.range 6).foldl (fun v d => v+countTerm a b c d) 0) 0) 0) 0

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exact_witness : witnessNumerator = 1565841287273050 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem witness_above : 100000 * witnessNumerator > 156584 * 1000^5 := by decide

#print axioms opposite_cross
#print axioms opposite_pair_agrees
#print axioms triangle_wedge_sum
#print axioms triangle_wedge_values
#print axioms xorRepeat_parity
#print axioms exact_witness
#print axioms witness_above

end HierarchyClusters71
