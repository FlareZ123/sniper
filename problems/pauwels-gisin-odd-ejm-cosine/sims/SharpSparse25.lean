import Std
namespace SharpSparse25

-- Internal edge: each positive cut-pair consumes at least one of the
-- equal-coordinate extras; a positive pair internal to the extras consumes two.
-- The cancellation identity forces every such extra to be paired with a forced point.
theorem internal_edge_rigidity (e pFR pRR neg : Nat)
    (hcount : pFR + pRR = e + neg)
    (hconsume : pFR + 2*pRR <= e) :
    pFR = e ∧ pRR = 0 ∧ neg = 0 := by omega

-- If the only ones of an internal word are an adjacent pair, and all
-- zero runs have length <= 1, the two outside zero runs give length <= 4.
theorem adjacent_pair_short (l r : Nat) (hl : l <= 1) (hr : r <= 1) :
    l + 2 + r <= 4 := by omega

-- Two rows with all transformed columns balanced are complements;
-- the xor of any two transformed columns is constant on the two rows.
theorem two_row_endpoint_even (x y x' y' : Bool)
    (hx : x' = !x) (hy : y' = !y) :
    ((x != y).toNat + (x' != y').toNat) % 2 = 0 := by
  subst x'; subst y'; cases x <;> cases y <;> decide

-- t=0 and t=1 slice sizes are even; odd n biases the endpoints in opposite
-- slices. The size-2 slice impossibility follows from the preceding lemma.
theorem odd_six_impossible (k0 k1 a0 a1 b0 b1 : Nat)
    (hs : k0 + k1 = 6) (he0 : k0 % 2 = 0) (he1 : k1 % 2 = 0)
    (ha0 : 2*a0 = k0 + 2) (ha1 : 2*a1 = k1)
    (hb0 : 2*b0 = k0) (hb1 : 2*b1 = k1 + 2)
    (ba : a0 <= k0) (bb : b1 <= k1)
    (small0 : k0 = 2 → b0 % 2 = 0)
    (small1 : k1 = 2 → a1 % 2 = 0) : False := by omega

-- For even n, only 6+0 or 2+4 slice sizes remain.
theorem even_six_slices (k0 k1 a0 a1 : Nat)
    (hs : k0 + k1 = 6) (he0 : k0 % 2 = 0) (he1 : k1 % 2 = 0)
    (ha0 : 2*a0 = k0 + 2) (ha1 : 2*a1 = k1) (ba : a0 <= k0)
    (small1 : k1 = 2 → a1 % 2 = 0) :
    (k0 = 6 ∧ k1 = 0) ∨ (k0 = 2 ∧ k1 = 4) := by omega

-- Enumerate the tiny 3-cube sets, independently of physical dimension.
-- code z=a+2*b+4*c. A subset is a bitmask of eight possible codes.
def weight (s : Nat) (p : Nat → Bool) : Nat :=
  ((List.range 8).filter (fun z => s.testBit z && p z)).length

def size (s : Nat) : Nat := weight s (fun _ => true)
def a (z : Nat) := z.testBit 0
def b (z : Nat) := z.testBit 1
def c (z : Nat) := z.testBit 2

def tripleBalanced (s : Nat) : Bool :=
  let k := size s
  2*weight s c == k && 2*weight s (fun z => b z != c z) == k &&
    2*weight s (fun z => (a z != b z) != c z) == k

def sixSlice (s : Nat) : Bool :=
  size s == 6 && tripleBalanced s && weight s a == 4 && weight s b == 4

def twoSlice (s : Nat) : Bool :=
  size s == 2 && tripleBalanced s && weight s a == 2 && weight s b == 2

def fourSlice (s : Nat) : Bool :=
  size s == 4 && tripleBalanced s && weight s a == 2 && weight s b == 2

def sols (p : Nat → Bool) := (List.range 256).filter p

theorem six_slice_classification : sols sixSlice = [238] := by decide
-- a=b=1, c free: codes 3 and 7.
theorem two_slice_classification : sols twoSlice = [136] := by decide
-- Hyperplanes a+b=0/1 or a+c=0/1.
theorem four_slice_classification : sols fourSlice = [90,102,153,165] := by decide

#print axioms internal_edge_rigidity
#print axioms adjacent_pair_short
#print axioms two_row_endpoint_even
#print axioms odd_six_impossible
#print axioms even_six_slices
#print axioms six_slice_classification
#print axioms two_slice_classification
#print axioms four_slice_classification
end SharpSparse25
