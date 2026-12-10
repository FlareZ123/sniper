import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace CombAlgebra62

/-- The actual half edges of the rigid rooted graph, in manuscript order.
Unit edges have zero two-sided perturbation. -/
def halfEdges : List (Nat × Nat) :=
  [(0,1),(1,2),(2,3),(1,3),(1,4),(4,5),(5,6),(6,7),
   (7,8),(8,9),(9,10),(0,10)]
def unitEdges : List (Nat × Nat) := [(2,6),(3,10),(5,9),(0,7),(4,8)]
def witnessShore : List Nat := [4,5,8,9]
def crosses (S : List Nat) (e : Nat × Nat) : Bool :=
  S.contains e.1 != S.contains e.2

def doubledCut (S : List Nat) : Nat :=
  (halfEdges.filter (crosses S)).length + 2 * (unitEdges.filter (crosses S)).length

theorem tight_witness : doubledCut witnessShore = 4 := by decide

def degChange (d : Nat → Rat) (v : Nat) : Rat :=
  (halfEdges.zipIdx.map fun (e,i) => if e.1 == v || e.2 == v then d i else 0).sum

def cutChange (d : Nat → Rat) (S : List Nat) : Rat :=
  (halfEdges.zipIdx.map fun (e,i) => if crosses S e then d i else 0).sum

/-- Actual 12-coordinate homogeneous system: eleven vertex degrees and the
specified tight cut force every half-edge displacement to vanish over Q.
The same rational coefficient matrix has trivial kernel over R by rank. -/
theorem rigid_rational (d : Nat → Rat)
    (degrees : ∀ v : Nat, v < 11 → degChange d v = 0)
    (cut : cutChange d witnessShore = 0) :
    ∀ i : Nat, i < 12 → d i = 0 := by
  have h0 := degrees 0 (by decide)
  have h1 := degrees 1 (by decide)
  have h2 := degrees 2 (by decide)
  have h3 := degrees 3 (by decide)
  have h4 := degrees 4 (by decide)
  have h5 := degrees 5 (by decide)
  have h6 := degrees 6 (by decide)
  have h7 := degrees 7 (by decide)
  have h8 := degrees 8 (by decide)
  have h9 := degrees 9 (by decide)
  have h10 := degrees 10 (by decide)
  simp [degChange, halfEdges, List.zipIdx, List.sum] at h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 h10
  simp [cutChange, witnessShore, crosses, halfEdges, List.zipIdx, List.sum] at cut
  have z : d 0 = 0 ∧ d 1 = 0 ∧ d 2 = 0 ∧ d 3 = 0 ∧ d 4 = 0 ∧ d 5 = 0 ∧
      d 6 = 0 ∧ d 7 = 0 ∧ d 8 = 0 ∧ d 9 = 0 ∧ d 10 = 0 ∧ d 11 = 0 := by grind
  intro i hi
  have h : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 ∨ i = 6 ∨
      i = 7 ∨ i = 8 ∨ i = 9 ∨ i = 10 ∨ i = 11 := by omega
  rcases h with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> grind

/-- Cut sizes in original half-integral degree-two coordinates are integers;
this is the exact scaled slack implication once the cut identity is derived.
r2 is twice the non-tooth residual; excess is the sum of the three cut
deficits per tooth (cut weights minus 2, all in original units). -/
theorem slack_violation (slack r2 excess : Int)
    (hr : 0 ≤ r2) (he : 0 ≤ excess)
    (identity : 2*slack = r2 + excess - 2) (neg : slack < 0) :
    slack = -1 ∧ r2 = 0 ∧ excess = 0 := by omega

/-- Doubled internal cut weight c and number p of selected ports.
Exact equality in majority rounding forces a balanced split and c=2. -/
theorem rounding_gap (c p : Int) (hp0 : 0 ≤ p) (hp4 : p ≤ 4)
    (left : c+p ≥ 4) (right : c+4-p ≥ 4) :
    0 ≤ c-min p (4-p) ∧ (c-min p (4-p) = 0 → p=2 ∧ c=2) := by omega

def bit (b : Bool) : Nat := if b then 1 else 0
def sumRel (a b c d : Bool) : Prop := bit a + bit b = bit c + bit d

theorem clause_encoding (a b c : Bool) :
    (a || b || c) = true ↔ ∃ u v w : Bool, sumRel a b u v ∧ sumRel u c true w := by
  cases a <;> cases b <;> cases c <;> simp [sumRel, bit, Bool.exists_bool]

theorem negation_encoding (a b : Bool) : sumRel a b true false ↔ b = !a := by
  cases a <;> cases b <;> simp [sumRel, bit]

def portCode (a b c d : Bool) : Nat := 8*bit a + 4*bit b + 2*bit c + bit d

def ladderTable : List (Nat × Nat) := [(0,0),(15,0),(10,3),(5,3),(9,1),(6,1)]
def rigidTable : List (Nat × Nat) := [(0,0),(15,0),(6,2),(9,2)]

/-- Both directions: every allowed ladder state satisfies the sum relation,
with parity equal to the XOR of its first two ports. -/
theorem ladder_logic (a b c d : Bool) :
    (∀ n : Nat, (portCode a b c d,n) ∈ ladderTable →
       sumRel a b c d ∧ n % 2 = bit (a != b)) ∧
    (sumRel a b c d → ∃ n : Nat, (portCode a b c d,n) ∈ ladderTable) := by
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp [ladderTable, portCode, bit, sumRel] <;> omega

theorem rigid_logic (a b c d : Bool) (n : Nat)
    (h : (portCode a b c d,n) ∈ rigidTable) :
    a=d ∧ b=c ∧ n%2=0 ∧ (a=b → n=0) := by
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp [rigidTable, portCode, bit] at h ⊢ <;> omega

#print axioms tight_witness
#print axioms rigid_rational
#print axioms slack_violation
#print axioms rounding_gap
#print axioms clause_encoding
#print axioms negation_encoding
#print axioms ladder_logic
#print axioms rigid_logic

end CombAlgebra62
