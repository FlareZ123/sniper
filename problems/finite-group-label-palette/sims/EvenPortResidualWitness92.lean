import Std
namespace EvenPortResidualWitness92

abbrev V := Fin 10

def cEdges : List (V × V) :=
  [((0 : V),3), ((1 : V),3), ((2 : V),3), ((2 : V),5), ((3 : V),4), ((4 : V),5)]

def edgesI : List (V × V) := cEdges ++
  [((6 : V),0), ((6 : V),1), ((6 : V),7), ((6 : V),8), ((6 : V),9), ((8 : V),9)]

def edgesII : List (V × V) := cEdges ++
  [((6 : V),0), ((6 : V),1), ((6 : V),7), ((7 : V),8), ((7 : V),9), ((8 : V),9)]

def redEdgesI : List (V × V) :=
  [((2 : V),3), ((3 : V),4), ((6 : V),9)]

def redEdgesII : List (V × V) :=
  [((2 : V),3), ((3 : V),4), ((7 : V),9)]

def redCount (F : List (V × V)) (v : V) : Nat :=
  (F.filter (fun e => decide (e.1 = v) || decide (e.2 = v))).length

def degreeI (v : V) : Nat :=
  if v.val = 3 then 4 else if v.val = 6 then 5 else if v.val = 7 then 1 else 2

def degreeII (v : V) : Nat :=
  if v.val = 3 then 4 else if v.val = 6 then 3 else if v.val = 7 then 3 else 2

def weightI (v : V) : Nat := (degreeI v + 2 * redCount redEdgesI v) % 8
def weightII (v : V) : Nat := (degreeII v + 2 * redCount redEdgesII v) % 8

def properOn (E : List (V × V)) (w : V -> Nat) : Prop :=
  forall e, e ∈ E -> w e.1 ≠ w e.2

theorem typeI_literal_labeling : properOn edgesI weightI := by
  unfold properOn edgesI cEdges weightI degreeI redCount redEdgesI
  decide

theorem typeII_literal_labeling : properOn edgesII weightII := by
  unfold properOn edgesII cEdges weightII degreeII redCount redEdgesII
  decide

def hEdgesI : List (V × V) := cEdges ++ [((6 : V),7), ((8 : V),9)]
def hEdgesII : List (V × V) := cEdges ++ [((6 : V),7), ((8 : V),9)]

def colour (v : V) : Bool :=
  v.val == 3 || v.val == 5 || v.val == 7 || v.val == 9

def properBinary (E : List (V × V)) : Prop :=
  forall e, e ∈ E -> colour e.1 ≠ colour e.2

theorem typeI_elementary_binary_colouring : properBinary hEdgesI := by
  unfold properBinary hEdgesI hEdgesII cEdges colour
  decide

theorem typeII_elementary_binary_colouring : properBinary hEdgesII := by
  unfold properBinary hEdgesII hEdgesI cEdges colour
  decide

def tJoinI : List (V × V) :=
  [((3 : V),4), ((4 : V),5), ((6 : V),7), ((6 : V),8), ((8 : V),9)]

def tJoinII : List (V × V) :=
  [((3 : V),4), ((4 : V),5), ((7 : V),9)]

def oddTJoin (F : List (V × V)) (v : V) : Prop :=
  redCount F v % 2 = if colour v then 1 else 0

theorem typeI_tjoin : forall v, oddTJoin tJoinI v := by
  intro v
  unfold oddTJoin tJoinI redCount colour
  decide

theorem typeII_tjoin : forall v, oddTJoin tJoinII v := by
  intro v
  unfold oddTJoin tJoinII redCount colour
  decide

def allVertices : List V := [0,1,2,3,4,5,6,7,8,9]
def colorOneCount : Nat := (allVertices.filter colour).length

theorem total_binary_colour_sum_even : colorOneCount % 2 = 0 := by
  unfold colorOneCount allVertices colour
  decide

def BC : Nat := (2/2)%2 + (2/2)%2 + (2/2)%2 + (4/2)%2 + (2/2)%2 + (2/2)%2

theorem intrinsic_B_sum_odd : BC % 2 = 1 := by decide

theorem ports_same_binary_colour : colour (0 : V) = colour (1 : V) := by decide

#print axioms typeI_literal_labeling
#print axioms typeII_literal_labeling
#print axioms typeI_elementary_binary_colouring
#print axioms typeI_tjoin
#print axioms typeII_tjoin
end EvenPortResidualWitness92
