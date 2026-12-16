import Std
namespace C4Projection55
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Table := Array (Array Nat)
def colors := List.range 8
def vertices := List.range 4
def hit (T : Table) (i b d a : Nat) : Bool := (T[i]![8*b+d]! / 2^a) % 2 == 1
def count (T : Table) (i b d : Nat) : Nat := (colors.filter fun a => hit T i b d a).length
def proper (a b c d : Nat) : Bool := a != b && a != d && c != b && c != d
def demand (a b c d : Nat) : Bool := a == 0 || c == 0 || a == c || b == d
def success (T : Table) (a b c d : Nat) : Bool := hit T 0 b d a || hit T 1 a c b || hit T 2 b d c || hit T 3 a c d
def worlds := colors.flatMap fun a => colors.flatMap fun b => colors.flatMap fun c => colors.map fun d => (a,b,c,d)
def legal (T : Table) : Bool := vertices.all fun i => colors.all fun b => colors.all fun d => !hit T i b d b && !hit T i b d d && count T i b d == 2
def selectedCost (T : Table) (i : Nat) : Nat := (colors.flatMap fun b => colors.filter fun d => hit T i b d 0).length
def positiveTraces (T : Table) : Bool := vertices.all fun i => colors.all fun a => colors.any fun b => hit T i b b a
def check (T : Table) : Bool := worlds.all fun (a,b,c,d) => !(proper a b c d && demand a b c d) || success T a b c d
def W : Table := #[#[192,12,10,18,10,10,6,10,12,160,40,36,12,12,36,12,48,144,144,192,192,80,130,80,18,33,18,160,3,3,160,3,6,33,33,96,65,65,36,65,6,17,10,192,5,3,132,3,6,17,18,132,5,3,132,3,20,36,24,96,12,24,36,24],
#[6,132,130,192,130,130,6,20,20,132,9,5,5,17,5,5,24,24,9,3,3,3,3,9,20,5,3,96,6,3,3,5,10,5,9,3,34,3,3,3,68,5,3,3,5,65,3,3,10,12,9,3,6,3,10,5,18,5,3,3,3,3,3,48],
#[18,132,18,192,192,80,136,80,160,132,24,132,136,136,136,12,192,48,40,48,40,24,40,24,160,132,33,48,129,18,130,18,96,12,10,36,12,10,10,10,66,12,9,20,65,65,130,65,144,132,33,48,129,17,130,17,96,65,33,20,65,65,10,65],
#[72,12,72,66,68,192,12,12,72,24,192,192,192,192,24,24,10,160,160,160,160,144,24,48,66,48,96,3,96,80,20,48,72,40,96,96,66,65,9,40,144,144,192,192,192,144,20,20,6,160,160,160,160,129,6,40,34,48,33,33,33,17,17,36]]
theorem witness_legal : legal W = true := by decide
theorem witness_covers : check W = true := by decide
theorem witness_costs : selectedCost W 0 = 17 ∧ selectedCost W 2 = 15 := by decide
theorem witness_traces : positiveTraces W = true := by decide
theorem demand_count : (worlds.filter fun (a,b,c,d) => proper a b c d && demand a b c d).length = 1148 := by decide
theorem full_uncovered : (worlds.filter fun (a,b,c,d) => proper a b c d && !success W a b c d).length = 258 := by decide
#print axioms witness_legal
#print axioms witness_covers
#print axioms witness_costs
#print axioms witness_traces
#print axioms demand_count
#print axioms full_uncovered
end C4Projection55
