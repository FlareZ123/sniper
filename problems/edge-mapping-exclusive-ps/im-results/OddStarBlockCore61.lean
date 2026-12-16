import Std.Tactic

namespace OddStarBlockCore61

-- A five-vertex tournament represented by the ten upper-triangular bits.
def ix (i j : Nat) : Nat := i*(9-i)/2+(j-i-1)
def arc (m : Fin 1024) (i j : Fin 5) : Bool :=
  if i=j then false else
    if i.val < j.val then m.val.testBit (ix i.val j.val)
    else !(m.val.testBit (ix j.val i.val))
def regular (m : Fin 1024) : Prop :=
  ∀ i : Fin 5, ((List.finRange 5).filter (arc m i)).length = 2
def forward (m : Fin 1024) : Prop :=
  ∀ i : Fin 5, arc m i (i+1)=true

instance (m : Fin 1024) : Decidable (regular m) := by unfold regular; infer_instance
instance (m : Fin 1024) : Decidable (forward m) := by unfold forward; infer_instance

def step (s : Fin 5) (i j : Fin 5) : Bool := (j == i+1) || (j == i+s)

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem diagonalCycle : ∀ m : Fin 1024, regular m → forward m →
    (∀ i j : Fin 5, arc m i j = step 2 i j) ∨
    (∀ i j : Fin 5, arc m i j = step 3 i j) := by decide

-- Group G_Ai labelled [v, A_(i+1), A_(i+s), B_i, B_(i-1)].
set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem forcedGroupTable : ∀ m : Fin 1024, regular m →
    arc m 0 1=true → arc m 0 2=true →
    arc m 3 0=true → arc m 3 1=true →
    arc m 4 0=true → arc m 4 3=true →
    arc m 1 2=true ∧ arc m 1 4=true ∧
    arc m 2 3=true ∧ arc m 2 4=true := by decide

-- Opposite-neighbor group index sets in the successful s=-2 case.
set_option maxHeartbeats 0 in
theorem remainingA : ∀ i j : Fin 5, j ≠ i →
    j=i+1 ∨ j=i+3 ∨ j=i+4 ∨ j=i+2 := by decide
set_option maxHeartbeats 0 in
theorem remainingB : ∀ i j : Fin 5,
    j=i ∨ j=i+4 ∨ j=i+1 ∨ j=i+2 ∨ j=i+3 := by decide

theorem coreBound (K Q R Ures Uspecial badCycles groups coreEdges : Nat)
    (hQ : Q ≤ 4*K) (hR : R ≤ Q)
    (hUres : Ures ≤ 2*Q) (hUspecial : Uspecial ≤ 2*R)
    (hbad : badCycles ≤ 2*R)
    (hgroups : groups ≤ R+2*Ures+Uspecial+2*badCycles)
    (hEdges : 2*coreEdges = 5*groups+Q) :
    groups ≤ 44*K ∧ coreEdges ≤ 112*K := by omega

end OddStarBlockCore61

#print axioms OddStarBlockCore61.diagonalCycle
#print axioms OddStarBlockCore61.forcedGroupTable
#print axioms OddStarBlockCore61.remainingA
#print axioms OddStarBlockCore61.remainingB
#print axioms OddStarBlockCore61.coreBound
