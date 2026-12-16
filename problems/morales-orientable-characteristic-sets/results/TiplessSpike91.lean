import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace TiplessSpike91

/-- Coefficients in F2[z]/(z^3+z+1) encoded as bits 0,1,2. -/
def mul8 (a b : Nat) : Nat :=
  let c := Nat.xor (Nat.xor (if b.testBit 0 then a else 0)
                           (if b.testBit 1 then a*2 else 0))
                           (if b.testBit 2 then a*4 else 0)
  let d := if c.testBit 4 then Nat.xor c 22 else c
  if d.testBit 3 then Nat.xor d 11 else d

def cols : List (List Nat) :=
  [[1,0,0,0,0],[1,0,0,0,2],[0,1,0,0,0],[0,1,0,0,3],
   [0,0,1,0,0],[0,0,1,0,4],[0,0,0,1,0],[0,0,0,1,5],
   [1,1,1,1,0],[1,1,1,1,1]]

def choose : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => (choose k xs).map (fun ys => x::ys) ++ choose (k+1) xs

def ground := List.range 10

def bitMask (xs : List Nat) : Nat := xs.foldl (fun m i => m + 2^i) 0

def basis (xs : List Nat) : Bool :=
  let legCount := ((List.range 5).filter (fun i => xs.contains (2*i) || xs.contains (2*i+1))).length
  let oddMask := bitMask ((xs.filter (fun i => i%2 == 1)).map (fun i => i/2))
  (legCount == 4) || (legCount == 5 && !([0,15,19,28].contains oddMask))

-- Fixed chirotope sign table, indexed by the 10-bit subset mask.
def positiveMask : Nat := 626246204083813738336900755384203867884291437810709307405323815615436315946622678467724562136444394313349767227721658881191700531254218545272200833221703580246859553314576613948045726226209687556824955774206190083484718964751091813658344743544205610150615206444297039243727301771264

def negativeMask : Nat := 4547571800219453740717923086684322945750248578217459200972356757827231951747761260177668293579043305835182999610851006313031038307146619922973893985059093157557553360517853612396029339455217507176009948159406326670327841769688209887164918271371015944782267689538636995397645500416

def sgn (m : Nat) : Int :=
  if positiveMask.testBit m then 1 else if negativeMask.testBit m then -1 else 0

def gp (x y : List Nat) : Bool :=
  let m := bitMask x
  let a := 2^(y.getD 0 0)
  let b := 2^(y.getD 1 0)
  let c := 2^(y.getD 2 0)
  let d := 2^(y.getD 3 0)
  let t1 := sgn (m+a+b) * sgn (m+c+d)
  let t2 := -(sgn (m+a+c) * sgn (m+b+d))
  let t3 := sgn (m+a+d) * sgn (m+b+c)
  let ts := [t1,t2,t3]
  ts.all (fun z => z == 0) || (ts.contains 1 && ts.contains (-1))

def gpAt (x : List Nat) : Bool :=
  (choose 4 (ground.filter (fun i => !(x.contains i)))).all (gp x)

def xs := choose 3 ground

def bs := choose 5 ground

/-- Division-free Gaussian elimination on the selected column vectors (as rows).
    A nonzero pivot a scales each remaining row and eliminates its first entry. -/
def fullRank : Nat → List (List Nat) → Bool
  | 0, _ => true
  | k+1, rs =>
    match rs.find? (fun r => r.headD 0 != 0) with
    | none => false
    | some p =>
      let a := p.headD 0
      let rest := (rs.erase p).map (fun r =>
        let b := r.headD 0
        List.zipWith (fun x y => Nat.xor (mul8 a x) (mul8 b y)) r.tail p.tail)
      fullRank k rest

def supportAt (b : List Nat) : Bool :=
  (basis b == fullRank 5 (b.map (fun j => cols.getD j []))) &&
  ((sgn (bitMask b) != 0) == basis b) &&
  !(positiveMask.testBit (bitMask b) && negativeMask.testBit (bitMask b))

def allGP := xs.all gpAt

def allSupport := bs.all supportAt

theorem counts : xs.length = 120 ∧ bs.length = 252 ∧ (bs.filter basis).length = 188 := by decide
theorem all_gp : allGP = true := by decide
theorem all_support : allSupport = true := by decide
theorem subset_sum_identity (a b c d e : Int) : (a+b+c+d)+(a+b+e)+(c+d+e) = 2*(a+b+c+d+e) := by omega
#print axioms counts
#print axioms all_gp
#print axioms all_support
#print axioms subset_sum_identity
end TiplessSpike91
