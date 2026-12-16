import Std

namespace PairedPoisson41

-- A pair of independently chosen vertex signs contributes an opposite pair
-- exactly when its two bits XOR to one. The root, if present, fixes the layer.
def bit (b : Bool) : Nat := if b then 1 else 0

abbrev PairWord := List (Bool × Bool)

def pairWeight (xs : PairWord) : Nat :=
  (xs.map (fun p => bit p.1 + bit p.2)).sum

def allOpposite (xs : PairWord) : Bool :=
  xs.all (fun p => p.1 != p.2)

theorem opposite_weight (xs : PairWord) (h : allOpposite xs = true) :
    pairWeight xs = xs.length := by
  induction xs with
  | nil => rfl
  | cons p xs ih =>
    rcases p with ⟨a,b⟩
    simp [allOpposite] at h
    have hr : allOpposite xs = true := by simpa [allOpposite] using h.2
    have ht := ih hr
    cases a <;> cases b <;> simp_all [pairWeight, bit, allOpposite, Nat.add_comm]

-- Each opposite pair has exactly two possible assignments, independently.
theorem flatMap_double_length (ws : List PairWord) :
    (ws.flatMap (fun w => [(false,true)::w, (true,false)::w])).length = 2*ws.length := by
  induction ws with
  | nil => rfl
  | cons w ws ih => simp [List.flatMap_cons, ih]; omega

def oppWords : Nat → List PairWord
  | 0 => [[]]
  | n+1 => (oppWords n).flatMap (fun w => [(false,true)::w, (true,false)::w])

theorem oppWords_length (n : Nat) : (oppWords n).length = 2^n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [oppWords, flatMap_double_length, ih, Nat.pow_succ, Nat.mul_comm]

-- Each graph edge contributes its bit once for every selected endpoint.
-- Thus an edge wholly inside the selected union cancels over F2.
def edgeSelected (u v e : Bool) : Bool := (u && e) != (v && e)

theorem graph_cut (u v e : Bool) : edgeSelected u v e = ((u != v) && e) := by
  cases u <;> cases v <;> cases e <;> rfl

-- In a tournament an internal selected edge contributes exactly one indegree.
def tournamentEdge (u v e : Bool) : Bool := (u && e) != (v && !e)

theorem tournament_internal (e : Bool) : tournamentEdge true true e = true := by
  cases e <;> rfl

-- Exact parity of the number of internal edges in a selected union of k pairs.
theorem internal_pair_count (k : Nat) : (k * (2*k-1)) % 2 = k % 2 := by
  cases k with
  | zero => rfl
  | succ k =>
    have h : 2 * (k+1) - 1 = 2*k+1 := by omega
    change ((k+1)*(2*(k+1)-1))%2 = (k+1)%2
    rw [h, Nat.mul_mod]
    have hh : (2*k+1)%2=1 := by omega
    rw [hh]
    simp

-- Multiplicity of the unobserved roots and all pair-opposition assignments.
theorem normalizing_exponent (h r : Nat) : 2^(2*h+r) = 2^h * 2^h * 2^r := by
  rw [Nat.pow_add, show 2*h=h+h by omega, Nat.pow_add]

#print axioms opposite_weight
#print axioms oppWords_length
#print axioms graph_cut
#print axioms tournament_internal
#print axioms internal_pair_count
#print axioms normalizing_exponent
end PairedPoisson41
