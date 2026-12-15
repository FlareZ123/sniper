import Std

namespace OuyangFifteen39

def choose2 (n : Nat) : Nat := n * (n - 1) / 2

def minPairs (s k : Nat) : Nat := k * choose2 (s / k) + (s % k) * (s / k)

/-- The gap lower bound from partitioning a 27-position interval into
blocks of length at most g+1, for 2 <= g <= 26. -/
theorem gapPairs : ∀ g : Fin 27, 2 ≤ g.val →
    5 * g.val ≤ 3 * minPairs 15 ((27 + g.val) / (g.val + 1)) := by decide

/-- The resulting cyclic gap bound excludes p > 256 when m <= 21. -/
theorem gapContradiction (p m : Nat) (hm : m ≤ 21) (hp : 256 < p)
    (h : 5 * (p-m) ≤ 3 * 390) : False := by omega

/-- A 10-point run leaves five isolated points; a pair of non-self-negated
components can hold at most one such point each. -/
theorem foldPaired (a L : Nat) (ha : 9 ≤ a) (hL : 10 ≤ L)
    (hs : 2*a + 1 + 2*L ≤ 41) : a ≤ 10 ∧ L ≤ 11 ∧
    41 - (2*a+1+2*L) ≤ 2 := by omega

/-- If there is a self-negated remote component, its half-length h and
central radius a give the advertised short integer lift after doubling. -/
theorem foldRemote (a h : Int) (ha : 9 ≤ a) (hh : 5 ≤ h)
    (hs : a+h ≤ 20) : -12 ≤ 18-2*a ∧ 2*a ≤ 30 ∧
    -3 ≤ 19-2*h ∧ 2*h-1 ≤ 21 := by omega

theorem foldCentral (a : Int) (ha : 9 ≤ a) (hs : a ≤ 20) :
    a-(9-a) ≤ 31 := by omega

/-- Cardinality obstruction: the 14-point core contributes at least 27
classes counted with sign and zero, and both disjoint new translated sets
would each contribute 14 additional distinct residues. -/
theorem coreCollision (q : Nat) (h : 27 ≤ q) : 39 < q+14+14 := by omega

theorem runPartitionSpecial (s w t : Nat)
    (hn : s = 15) (hw : w = 8) (ht : t = s-w)
    (hu : 2*t ≤ s) : t = 7 ∧ s-2*t = 1 := by omega

/-- If each of seven runs has length >=2 and they total fifteen, their
combined number of internal triples is exactly one. -/
theorem singleTriple (lengths : List Nat) (hL : lengths.length = 7)
    (hs : lengths.sum = 15) (hall : ∀ a ∈ lengths, 2 ≤ a) :
    (lengths.map (fun a => a-2)).sum = 1 := by
  have aux : ∀ xs : List Nat, (∀ a ∈ xs, 2 ≤ a) →
      (xs.map (fun a => a-2)).sum + 2*xs.length = xs.sum := by
    intro xs; induction xs with
    | nil => simp
    | cons a xs ih =>
      intro h
      have ha := h a (by simp)
      have hx : ∀ b ∈ xs, 2 ≤ b := by
        intro b hb; exact h b (by simp [hb])
      specialize ih hx
      simp only [List.map_cons, List.sum_cons, List.length_cons]
      omega
  have h := aux lengths hall
  omega

/-- Exact cap on the number of equality-pair contributions when each
of two copies of a set contributes disjoint unordered pairs. -/
theorem doubleCopyCap (c w : Nat) (h : 2*c ≤ w) : c ≤ w/2 := by omega

#print axioms gapPairs
#print axioms gapContradiction
#print axioms foldPaired
#print axioms foldRemote
#print axioms foldCentral
#print axioms coreCollision
#print axioms runPartitionSpecial
#print axioms singleTriple
#print axioms doubleCopyCap

end OuyangFifteen39
