import Std
namespace GirthSix79

-- A depth-one vertex that occurs before the root is certainly selected
-- in the lower recursion if neither depth-two child sends. Dropping
-- tests when both raw children are earlier only weakens the exclusion.
def fullSafe (earlier l r bl br : Bool) : Bool :=
  !earlier || (l && !bl) || (r && !br)
def weakSafe (earlier l r bl br : Bool) : Bool :=
  !earlier || (l && r) || (l && !bl) || (r && !br)
theorem weaken_sound (earlier l r bl br : Bool) :
  fullSafe earlier l r bl br = true → weakSafe earlier l r bl br = true := by
  cases earlier <;> cases l <;> cases r <;> cases bl <;> cases br <;> decide

theorem weak_safe_monotone (earlier l r bl br BL BR : Bool)
    (hl : bl = true → BL = true) (hr : br = true → BR = true) :
    weakSafe earlier l r BL BR = true → weakSafe earlier l r bl br = true := by
  cases earlier <;> cases l <;> cases r <;> cases bl <;> cases br <;>
    cases BL <;> cases BR <;> simp_all [weakSafe]

theorem raw_single_left (bl br : Bool) : weakSafe true true false bl br = !bl := by
  cases bl <;> cases br <;> decide

theorem raw_single_right (bl br : Bool) : weakSafe true false true bl br = !br := by
  cases bl <;> cases br <;> decide

-- When X is used in its own leaf test and in other branches as an
-- external threshold, the two nonnegative factors have opposite order.
theorem split_swap (fa fb ga gb : Rat) (hf : fa ≤ fb) (hg : gb ≤ ga) :
    fa*ga+fb*gb ≤ fa*gb+fb*ga := by
  have h : 0 ≤ (fb-fa)*(ga-gb) := Rat.mul_nonneg (by grind) (by grind)
  grind

-- Replacing two incomparable external-threshold incidence columns by
-- union/intersection increases the symmetrized product.
theorem compress_swap (pa pb qa qb w : Rat)
    (hp : pa ≤ pb) (hq : qa ≤ qb) (hw : 0 ≤ w) :
    w*(pa*qb+pb*qa) ≤ w*(pa*qa+pb*qb) := by
  have h : 0 ≤ (pb-pa)*(qb-qa) := Rat.mul_nonneg (by grind) (by grind)
  have h' : pa*qb+pb*qa ≤ pa*qa+pb*qb := by grind
  exact Rat.mul_le_mul_of_nonneg_left h' hw

theorem compress_potential (a b c : Int) (ha : 0 < a) (hb : 0 < b) :
    (a+c)^2+(b+c)^2 < (a+b+c)^2+c^2 := by
  have h : 0 < a*b := Int.mul_pos ha hb
  have h' : (a+b+c)^2+c^2-((a+c)^2+(b+c)^2)=2*a*b := by grind
  have h'' : 0 < 2*(a*b) := Int.mul_pos (by decide) h
  grind

-- Exact enumeration by non-singleton parent subsets. No non-singleton
-- can occur twice because every pair of parents may occur together only once.
def bits (m : Nat) : List Nat := (List.range 6).filter (fun i => m.testBit i)
def blockAllowed (m : Nat) : Bool :=
  (bits m).length > 1 && (List.range 3).all (fun i => !(m.testBit (2*i) && m.testBit (2*i+1)))
def masks : List Nat := (List.range 64).filter blockAllowed
def canAdd (remaining used : List Nat) (m : Nat) : Bool :=
  (bits m).all (fun i => remaining[i]! > 0) &&
  used.all (fun a => (bits (a &&& m)).length < 2)
def sub (remaining : List Nat) (m : Nat) : List Nat :=
  (List.range 6).map (fun i => remaining[i]! - if m.testBit i then 1 else 0)
def ins (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y::ys => if x ≤ y then x::y::ys else y::ins x ys
def sortSmall (xs : List Nat) := xs.foldl (fun acc x => ins x acc) []
def complete (remaining used : List Nat) : List Nat :=
  sortSmall (used ++ (List.range 6).flatMap (fun i => List.replicate remaining[i]! (2^i)))
def enumerate (ms remaining used : List Nat) : List (List Nat) :=
  match ms with
  | [] => [complete remaining used]
  | m::rest =>
    let without := enumerate rest remaining used
    if canAdd remaining used m then without ++ enumerate rest (sub remaining m) (m::used) else without

def allPatterns := enumerate masks [2,2,2,2,2,2] []

def permutations : List (List Nat) :=
  [[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]].flatMap (fun p =>
    (List.range 8).map (fun s => (List.range 6).map (fun i => 2*p[i/2]! + ((i%2) ^^^ (if s.testBit (i/2) then 1 else 0)))))
def permute (p a : List Nat) : List Nat :=
  sortSmall (a.map (fun m => ((bits m).map (fun i => 2^p[i]!)).foldl (· + ·) 0))
-- Candidate representatives and integer counts from the independently
-- replayed exact permutation recurrences. The checker below checks
-- census coverage and count arithmetic, not the full DP or graph bridge.
def representatives : List (List Nat) := [
  [21, 26, 38, 41],
  [1, 20, 26, 38, 41],
  [5, 17, 26, 38, 40],
  [5, 18, 25, 38, 40],
  [1, 1, 20, 26, 38, 40],
  [1, 2, 20, 24, 37, 42],
  [1, 2, 20, 25, 38, 40],
  [1, 4, 16, 26, 38, 41],
  [1, 4, 17, 26, 38, 40],
  [1, 4, 18, 24, 37, 42],
  [1, 4, 18, 24, 38, 41],
  [1, 4, 18, 25, 38, 40],
  [1, 5, 18, 24, 36, 42],
  [1, 5, 18, 24, 38, 40],
  [1, 6, 18, 24, 36, 41],
  [1, 6, 18, 24, 37, 40],
  [5, 6, 17, 24, 34, 40],
  [5, 10, 17, 20, 34, 40],
  [5, 10, 17, 24, 34, 36],
  [1, 1, 2, 20, 24, 36, 42],
  [1, 1, 4, 16, 26, 38, 40],
  [1, 1, 4, 18, 24, 36, 42],
  [1, 1, 4, 18, 24, 38, 40],
  [1, 1, 6, 18, 24, 36, 40],
  [1, 2, 4, 16, 24, 37, 42],
  [1, 2, 4, 16, 25, 38, 40],
  [1, 2, 4, 17, 24, 36, 42],
  [1, 2, 4, 17, 24, 38, 40],
  [1, 2, 4, 17, 26, 36, 40],
  [1, 2, 5, 18, 24, 36, 40],
  [1, 4, 5, 16, 26, 34, 40],
  [1, 4, 5, 18, 24, 34, 40],
  [1, 4, 6, 16, 24, 33, 42],
  [1, 4, 6, 16, 24, 34, 41],
  [1, 4, 6, 16, 25, 34, 40],
  [1, 4, 6, 17, 24, 34, 40],
  [1, 4, 10, 16, 21, 34, 40],
  [1, 4, 10, 17, 18, 36, 40],
  [1, 4, 10, 17, 20, 34, 40],
  [1, 4, 10, 17, 24, 34, 36],
  [1, 1, 2, 2, 20, 24, 36, 40],
  [1, 1, 2, 4, 16, 24, 36, 42],
  [1, 1, 2, 4, 16, 24, 38, 40],
  [1, 1, 2, 4, 18, 24, 36, 40],
  [1, 1, 4, 4, 16, 26, 34, 40],
  [1, 1, 4, 4, 18, 24, 34, 40],
  [1, 1, 4, 6, 16, 24, 32, 42],
  [1, 1, 4, 6, 16, 24, 34, 40],
  [1, 1, 4, 8, 16, 22, 32, 42],
  [1, 1, 4, 8, 16, 22, 34, 40],
  [1, 1, 4, 8, 18, 20, 34, 40],
  [1, 1, 4, 10, 16, 20, 34, 40],
  [1, 1, 4, 10, 16, 24, 34, 36],
  [1, 2, 4, 5, 16, 24, 32, 42],
  [1, 2, 4, 5, 16, 24, 34, 40],
  [1, 2, 4, 8, 16, 21, 32, 42],
  [1, 2, 4, 8, 16, 21, 34, 40],
  [1, 2, 4, 8, 17, 18, 36, 40],
  [1, 2, 4, 8, 17, 20, 34, 40],
  [1, 2, 4, 9, 16, 20, 34, 40],
  [1, 2, 4, 9, 16, 24, 34, 36],
  [1, 1, 2, 2, 4, 16, 24, 36, 40],
  [1, 1, 2, 4, 4, 16, 24, 32, 42],
  [1, 1, 2, 4, 4, 16, 24, 34, 40],
  [1, 1, 2, 4, 6, 16, 24, 32, 40],
  [1, 1, 2, 4, 8, 16, 20, 32, 42],
  [1, 1, 2, 4, 8, 16, 20, 34, 40],
  [1, 1, 4, 4, 10, 16, 16, 34, 40],
  [1, 1, 4, 4, 10, 16, 18, 32, 40],
  [1, 1, 4, 6, 8, 16, 18, 32, 40],
  [1, 2, 4, 5, 8, 16, 18, 32, 40],
  [1, 1, 2, 2, 4, 4, 16, 24, 32, 40],
  [1, 1, 2, 2, 4, 8, 16, 20, 32, 40],
  [1, 1, 2, 4, 4, 8, 16, 16, 32, 42],
  [1, 1, 2, 4, 4, 8, 16, 16, 34, 40],
  [1, 1, 2, 4, 4, 8, 16, 18, 32, 40],
  [1, 1, 2, 2, 4, 4, 8, 16, 16, 32, 40],
  [1, 1, 2, 2, 4, 4, 8, 8, 16, 16, 32, 32],
]

def counts : List (Nat × Nat) := [
  (34674672576, 87178291200),
  (140929597656912, 355687428096000),
  (8278113606128, 20922789888000),
  (8274924728256, 20922789888000),
  (2529206135057088, 6402373705728000),
  (2527498639250928, 6402373705728000),
  (2527266234603744, 6402373705728000),
  (2531777117684448, 6402373705728000),
  (2528091252205308, 6402373705728000),
  (2528215229267928, 6402373705728000),
  (2528052029930768, 6402373705728000),
  (2527218752899968, 6402373705728000),
  (2525747755361544, 6402373705728000),
  (2525009778007164, 6402373705728000),
  (2525694260246104, 6402373705728000),
  (2525115620644236, 6402373705728000),
  (140190971786992, 355687428096000),
  (140272648230960, 355687428096000),
  (140253297171840, 355687428096000),
  (47890184394464928, 121645100408832000),
  (47960393505414672, 121645100408832000),
  (47911837398218808, 121645100408832000),
  (47899902087197640, 121645100408832000),
  (47866036171669808, 121645100408832000),
  (47940265931673756, 121645100408832000),
  (47926706509941840, 121645100408832000),
  (47891705702884956, 121645100408832000),
  (47882882626800228, 121645100408832000),
  (47880327291980148, 121645100408832000),
  (47846983148451432, 121645100408832000),
  (47893811766617736, 121645100408832000),
  (47846475085288464, 121645100408832000),
  (47888521663230444, 121645100408832000),
  (47890820656447596, 121645100408832000),
  (47893141399782888, 121645100408832000),
  (47857240859604120, 121645100408832000),
  (47899021267694232, 121645100408832000),
  (47846103926971752, 121645100408832000),
  (47871419852304648, 121645100408832000),
  (47868031540033904, 121645100408832000),
  (955382568998860800, 2432902008176640000),
  (956333674604896640, 2432902008176640000),
  (956153028360460240, 2432902008176640000),
  (955398613025935200, 2432902008176640000),
  (956766834408785440, 2432902008176640000),
  (955778173264846080, 2432902008176640000),
  (956313814911308400, 2432902008176640000),
  (955589542347113440, 2432902008176640000),
  (957393954807939840, 2432902008176640000),
  (956365252993866160, 2432902008176640000),
  (955610470376111040, 2432902008176640000),
  (955879377231233760, 2432902008176640000),
  (955812829403810560, 2432902008176640000),
  (955972920010317840, 2432902008176640000),
  (955203312521049360, 2432902008176640000),
  (956783954737900800, 2432902008176640000),
  (956028047025625920, 2432902008176640000),
  (954990933863616000, 2432902008176640000),
  (955444904357731200, 2432902008176640000),
  (955425590597121120, 2432902008176640000),
  (955428569910248640, 2432902008176640000),
  (20032042211043098880, 51090942171709440000),
  (20053235193648457920, 51090942171709440000),
  (20036173555562614800, 51090942171709440000),
  (20027870713808378400, 51090942171709440000),
  (20046105787745294880, 51090942171709440000),
  (20032732476894424560, 51090942171709440000),
  (20050197981071207040, 51090942171709440000),
  (20040546937261267200, 51090942171709440000),
  (20032346857890669120, 51090942171709440000),
  (20024095741990915680, 51090942171709440000),
  (440130816349423879680, 1124000727777607680000),
  (440056075076703697920, 1124000727777607680000),
  (440553837816274533120, 1124000727777607680000),
  (440230930050237849600, 1124000727777607680000),
  (440046906632020712640, 1124000727777607680000),
  (10110644378365725089280, 25852016738884976640000),
  (242422109106164894269440, 620448401733239439360000),
]

def orbit : List (List Nat) :=
  representatives.flatMap (fun a => permutations.map (fun p => permute p a))

def dedupSorted [BEq α] : List α → List α
  | [] => []
  | a::rest => a::(rest.foldl (fun (acc : List α) b =>
      if acc.head? == some b then acc else b::acc) [a]).reverse.tail

-- Encode a pattern by its subset of non-singleton masks. The singleton
-- multiplicities are then uniquely fixed by the six degree requirements.
def code (xs : List Nat) : Nat :=
  ((masks.zipIdx).filter (fun (m,_) => xs.contains m)).foldl (fun a (_,i) => a + 2^i) 0

-- Compiled coverage check, separately replayed in both finite generators.
-- This #eval is NOT a kernel theorem about orbit coverage.
def orbitCodes := (orbit.map code).mergeSort
#eval (allPatterns.map code).all (fun n => orbitCodes.contains n)

def validPattern (a : List Nat) : Bool :=
  a.all (fun m => m > 0 && m < 64 &&
    (List.range 3).all (fun i => !(m.testBit (2*i) && m.testBit (2*i+1)))) &&
  (List.range 6).all (fun i => (a.filter (fun m => m.testBit i)).length == 2) &&
  (List.range 6).all (fun i => (List.range 6).all (fun j =>
    if i < j then (a.filter (fun m => m.testBit i && m.testBit j)).length ≤ 1 else true))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_census_size : allPatterns.length = 2038 := by decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem reps_valid : representatives.length = 78 ∧ representatives.all validPattern = true := by decide +kernel

set_option maxRecDepth 10000 in
theorem count_table_bound :
    counts.length = 78 ∧ counts.all (fun (a,b) => 0 < b && 5*a < 2*b && a*454053600 ≤ 180597253*b) = true := by decide +kernel

theorem maximum_value : 34674672576 * 454053600 = 180597253 * 87178291200 := by decide

#print axioms weaken_sound
#print axioms weak_safe_monotone
#print axioms raw_single_left
#print axioms raw_single_right
#print axioms split_swap
#print axioms compress_swap
#print axioms compress_potential
#print axioms exact_census_size
#print axioms reps_valid
#print axioms count_table_bound
#print axioms maximum_value
end GirthSix79
