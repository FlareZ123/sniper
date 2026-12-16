import Std
namespace C4One30_55
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Table := Array (Array Nat)
def colors := List.range 8
def vertices := List.range 4
def hit (T : Table) (i b d a : Nat) : Bool := (T[i]![8*b+d]!).testBit a
def count (T : Table) (i b d : Nat) : Nat := (colors.filter fun a => hit T i b d a).length
def proper (a b c d : Nat) : Bool := a != b && a != d && c != b && c != d
def demand (a b c d : Nat) : Bool := a == 0 || c == 0 || a == c || b == d
def success (T : Table) (a b c d : Nat) : Bool := hit T 0 b d a || hit T 1 a c b || hit T 2 b d c || hit T 3 a c d
def worlds := colors.flatMap fun a => colors.flatMap fun b => colors.flatMap fun c => colors.map fun d => (a,b,c,d)
def legal (T : Table) : Bool := vertices.all fun i => colors.all fun b => colors.all fun d => !hit T i b d b && !hit T i b d d && count T i b d == 2
def selectedCost (T : Table) (i : Nat) : Nat := (colors.flatMap fun b => colors.filter fun d => hit T i b d 0).length
def positiveTraces (T : Table) : Bool := vertices.all fun i => colors.all fun a => colors.any fun b => hit T i b b a
def check (T : Table) : Bool := colors.all fun a => colors.all fun b => colors.all fun c => colors.all fun d =>
  !(proper a b c d && demand a b c d) || success T a b c d
def W : Table := #[#[34,36,18,18,6,18,6,6,12,9,17,33,12,80,5,40,10,65,65,33,10,144,17,34,6,65,65,65,132,132,5,34,6,65,130,6,130,132,5,34,10,136,144,18,10,144,17,10,12,12,24,20,12,20,20,10,6,12,24,20,12,20,20,12],
#[192,80,192,96,160,192,48,48,192,72,9,5,12,5,12,5,34,9,33,3,3,3,9,10,20,17,3,17,3,5,5,5,10,5,3,3,12,3,5,3,192,9,10,6,6,192,12,6,130,5,3,3,3,3,48,3,66,5,3,3,3,3,3,6],
#[144,192,192,96,192,192,48,34,48,96,65,80,65,12,48,12,34,40,3,65,65,72,34,10,160,160,129,33,65,68,34,6,160,160,33,33,5,12,34,12,144,5,3,3,129,12,6,6,144,144,144,144,130,136,144,6,24,72,66,66,66,72,10,10],
#[160,48,24,20,160,144,160,48,96,40,192,65,160,192,160,40,130,48,10,17,40,17,48,48,96,96,65,68,36,80,48,48,130,9,136,5,130,132,136,12,66,80,192,80,136,20,144,24,160,48,129,17,160,144,129,48,66,72,72,68,12,68,12,72]]
theorem witness_legal : legal W = true := by decide
theorem witness_covers : check W = true := by decide
theorem witness_costs : selectedCost W 0 = 15 ∧ selectedCost W 2 = 15 := by decide
theorem witness_traces : positiveTraces W = true := by decide
theorem demand_count : (worlds.filter fun (a,b,c,d) => proper a b c d && demand a b c d).length = 1148 := by decide
theorem full_uncovered : (worlds.filter fun (a,b,c,d) => proper a b c d && !success W a b c d).length = 252 := by decide
#print axioms witness_legal
#print axioms witness_covers
#print axioms witness_costs
#print axioms witness_traces
#print axioms demand_count
#print axioms full_uncovered
end C4One30_55
