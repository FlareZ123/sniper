import Std

/- Exact coefficient certificate for the independent-axis quartic annihilator
   thresholds at half-degrees 3 through 8. The analytic passage from positive
   symmetric polynomials to the integer row identities is in the manuscript. -/
namespace AxisQuarticAgent3

-- All partitions of n with parts at most b, in decreasing order.
def partsAux : Nat → Nat → Nat → List (List Nat)
  | _, 0, _ => [[]]
  | 0, _+1, _ => []
  | fuel+1, n+1, b => ((List.range (min (n+1) b)).map (·+1)).flatMap fun a =>
      (partsAux fuel (n+1-a) a).map (a :: ·)

def parts (n b : Nat) : List (List Nat) := partsAux (n+1) n b

-- Evaluation of a monomial symmetric polynomial; distinct exponents on the
-- first variable are chosen once, and zero is the absent-variable choice.
def evalPart : List Nat → List Nat → Nat
  | [], p => if p.isEmpty then 1 else 0
  | x::xs, p => evalPart xs p +
      (p.eraseDups.map fun a => x^a * evalPart xs (p.erase a)).sum

def ins (a : Nat) : List Nat → List Nat
  | [] => [a]
  | b::bs => if a >= b then a::b::bs else b::ins a bs

def sortPart : List Nat → List Nat
  | [] => []
  | a::as => ins a (sortPart as)

def binom4 (n : Nat) : Nat := n*(n-1)*(n-2)*(n-3)/24

-- Coefficient of M_q in (sum_i partial_i^4) M_p / 24.
def opEntry (m : Nat) (q p : List Nat) : Nat :=
  (q.map fun a => if sortPart ((a+2)::q.erase a) == p then binom4 (2*(a+2)) else 0).sum +
  if sortPart (2::q) == p then m-q.length else 0

structure Cert where
  k : Nat
  m : Nat
  profiles : List (List Nat)
  weights : List Nat
  opWeights : List Int
  neg : Nat

def verify (c : Cert) : Bool :=
  let pp := parts c.k c.k
  let qq := parts (c.k-2) (c.k-2)
  c.weights.length == c.profiles.length && c.opWeights.length == qq.length &&
  !c.weights.isEmpty && c.weights.all (· > 0) &&
  c.profiles.all (fun v => !v.isEmpty && v.length <= c.m && v.all (· > 0)) &&
  pp.all (fun p =>
    let ev : Int := ((c.profiles.zip c.weights).map fun (v,w) => w * evalPart v p).sum
    let op : Int := ((qq.zip c.opWeights).map fun (q,w) => w * Int.ofNat (opEntry c.m q p)).sum
    ev - op == (if p == [c.k] then -Int.ofNat c.neg else 0))

-- parts enumerates in increasing first part, opposite to the customary
-- lexicographically descending operator weight order. Reverse it for the
-- published weight lists (reverse also reverses the recursive order).
def cert3 : Cert := ⟨3,16,[[1,1]],[15],[2],0⟩
def cert4 : Cert := ⟨4,17,[[1,1,1]],[80],[15,16].reverse,810⟩
def cert5 : Cert := ⟨5,18,[[1,1],[1,1,1,1]],
  [20655,1020],[2475,765,272].reverse,474360⟩

def cert6 : Cert := ⟨6,19,[[1,1,1,1,1],[1,1],[1,1,1],[5,1,1]],
  [306816,2219520,1449165,42075],
  [1566000,1346400,327600,575280,102272].reverse,107343360⟩

def cert7 : Cert := ⟨7,20,[[8,3],[8,2,1],[8,2,1,1],[4,1,1,1],[1,1,1,1],[1,1,1,1,1,1]],
  [130416405243395250,408274296786952200,302017631898156900,35581680689538332800,341629757657598752375,66295608479210245080],
  [5851570645288585156500,2394926075478204860900,830732247513537963000,927977182377543673650,435144634345562615100,248608531797038419050,26518243391684098032].reverse,
  3509110607523373088329170⟩

def cert8 : Cert := ⟨8,21,[[4,1],[8,3],[4,1,1],[1,1,1],[1,1,1,1],[8,2,2,1,1],[4,1,1,1,1],[1,1,1,1,1],[1,1,1,1,1,1,1]],
  [45247167084374118846450,18763712818995471285,5373472809438351084080,850748288755387500866880,12094770425392319160600,35926468124572602000,1562209087045389782760,25826939042684265403056,3282873978927742300800],
  [9419332773607117944325740,1594926313259262818760000,430587293638639282831440,377702240410960492745760,216890349746530808469600,277924832682858914535360,103489914041548326770400,25012234858229665851960,73882317260539158323040,21543860486713308849000,1532007856832946407040].reverse,
  12802824921751622049009360345⟩

theorem lower3 : verify cert3 = true := by decide
theorem lower4 : verify cert4 = true := by decide
theorem lower5 : verify cert5 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lower6 : verify cert6 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lower7 : verify cert7 = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lower8 : verify cert8 = true := by decide

-- Rational coefficients of the small-support degree-12 witness, cleared by
-- 19*17=323. The all-support correction M_(1^6) is in the operator kernel.
def small6 : List (List Nat × Int) :=
  [([6],323),([5,1],8721),([4,2],-8415),([4,1,1],203490),([3,3],0),
   ([3,2,1],-101745),([3,1,1,1],16150000),([2,2,2],65450),
   ([2,2,1,1],-658350),([2,1,1,1,1],-60562500),([1,1,1,1,1,1],0)]

def kernelCheck (k m : Nat) (cs : List (List Nat × Int)) : Bool :=
  (parts (k-2) (k-2)).all fun q =>
    (cs.map fun (p,c) => c * Int.ofNat (opEntry m q p)).sum == 0

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem upper6Kernel : kernelCheck 6 20 small6 = true := by decide

-- Explicit small-support coefficient dominance after multiplying by 323:
-- M51 >= M42, 2*M411 >= M321, 3*M3111 >= 2*M2211,
-- M3111 >= 4*M21111 on support at most 5. The remaining pure
-- coefficient after paying the (2,1,1,1,1) budget is g/16.
theorem upper6Budget :
    (8721 : Int) >= 8415 ∧ 203490 >= 2*101745 ∧
    2*16150000 >= 48*658350 ∧ 4*60562500 <= 16*16150000 ∧
    16*16150000 - 4*60562500 = 16150000 := by decide

#print axioms lower3
#print axioms lower4
#print axioms lower5
#print axioms lower6
#print axioms lower7
#print axioms lower8
#print axioms upper6Kernel
#print axioms upper6Budget
end AxisQuarticAgent3
