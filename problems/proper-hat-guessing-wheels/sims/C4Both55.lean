import Std
namespace C4Both55
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Table := Array (Array Nat)
def colors := List.range 8
def vertices := List.range 4
def hit (T : Table) (i b d a : Nat) : Bool := (T[i]![8*b+d]!).testBit a
def count (T : Table) (i b d : Nat) : Nat := (colors.filter fun a => hit T i b d a).length
def proper (a b c d : Nat) : Bool := a != b && a != d && c != b && c != d
def demand (a b c d : Nat) : Bool := a == 0 || b == 0 || c == 0 || d == 0 || a == c || b == d
def success (T : Table) (a b c d : Nat) : Bool := hit T 0 b d a || hit T 1 a c b || hit T 2 b d c || hit T 3 a c d
def worlds := colors.flatMap fun a => colors.flatMap fun b => colors.flatMap fun c => colors.map fun d => (a,b,c,d)
def legal (T : Table) : Bool := vertices.all fun i => colors.all fun b => colors.all fun d => !hit T i b d b && !hit T i b d d && count T i b d == 2
def selectedCost (T : Table) (i : Nat) : Nat := (colors.flatMap fun b => colors.filter fun d => hit T i b d 0).length
def positiveTraces (T : Table) : Bool := vertices.all fun i => colors.all fun a => colors.any fun b => hit T i b b a
def check (T : Table) : Bool := colors.all fun a => colors.all fun b => colors.all fun c => colors.all fun d =>
  !(proper a b c d && demand a b c d) || success T a b c d
def W : Table := #[#[10,24,18,18,136,132,20,10,72,129,129,68,129,9,129,24,72,136,192,66,40,72,144,24,66,20,80,80,36,68,48,20,66,96,96,66,96,6,34,6,10,12,3,66,5,5,3,20,10,136,17,6,9,5,17,20,68,36,3,66,5,5,3,36],
#[24,20,72,20,12,136,12,20,24,68,136,132,136,132,12,12,18,17,66,17,10,17,33,18,18,80,130,144,130,144,6,18,130,12,130,6,136,6,33,6,10,5,130,5,136,65,3,6,10,33,130,33,6,3,33,33,24,80,34,17,40,17,33,48],
#[20,132,144,18,132,10,130,20,80,40,80,48,40,192,48,96,80,33,17,48,129,129,33,96,68,160,130,34,130,130,130,96,68,36,66,34,68,68,36,96,20,5,17,18,9,10,17,72,20,33,129,48,129,136,129,40,66,5,65,48,33,66,33,80],
#[136,136,136,130,130,20,10,10,160,144,96,80,96,80,48,48,72,65,72,65,66,65,10,9,160,132,96,68,96,68,36,36,40,129,34,129,34,129,6,33,136,65,72,65,66,5,12,9,160,132,40,130,34,130,18,6,40,5,72,65,66,65,10,9]]
theorem witness_legal : legal W = true := by decide
theorem witness_covers : check W = true := by decide
theorem witness_costs : selectedCost W 0 = 17 ∧ selectedCost W 1 = 17 ∧ selectedCost W 2 = 17 ∧ selectedCost W 3 = 16 := by decide
theorem witness_traces : positiveTraces W = true := by decide
theorem demand_count : (colors.flatMap fun a => colors.flatMap fun b => colors.flatMap fun c => colors.filter fun d => proper a b c d && demand a b c d).length = 1568 := by decide
#print axioms witness_legal
#print axioms witness_covers
#print axioms witness_costs
#print axioms witness_traces
#print axioms demand_count
end C4Both55
