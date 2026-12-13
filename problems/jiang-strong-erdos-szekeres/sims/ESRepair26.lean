import Std
namespace ESRepair26

-- Literal incidence data: a vertex is a nonempty bitmask of incident edge indices.
-- Shared vertices have at least two incident indices. The DFS enumerates each
-- family of shared incidence masks with pairwise disjoint pair masks and degree <= 3.
def pairs (r : Nat) : List (Nat × Nat) := (List.range r).flatMap fun i => (List.range r).filterMap fun j => if i < j then some (i,j) else none

def pairMask (r mask : Nat) : Nat := ((pairs r).zipIdx).foldl (fun acc ((i,j),k) => if mask.testBit i && mask.testBit j then acc ||| (1 <<< k) else acc) 0

def candidates (r : Nat) : List (Nat × Nat) := (List.range (2^r)).filterMap fun m => let p := pairMask r m; if p == 0 then none else some (m,p)

def countAt (i : Nat) (cs : List Nat) : Nat := (cs.filter fun m => m.testBit i).length

def enumerate (r : Nat) (cand : List (Nat × Nat)) : Nat → Nat → List Nat → List (List Nat)
  | 0, _, cs => [cs.reverse]
  | fuel+1, used, cs =>
    let full := (1 <<< (pairs r).length) - 1
    if used == full then [cs.reverse]
    else
      let bit := (List.range (pairs r).length).find? fun i => !(used.testBit i)
      match bit with
      | none => []
      | some i =>
        let without := enumerate r cand fuel (used ||| (1 <<< i)) cs
        let withs := cand.flatMap fun (m,p) =>
          if p.testBit i && (p &&& used == 0) && (List.range r).all (fun j => !m.testBit j || countAt j cs < 3) then
            enumerate r cand fuel (used ||| p) (m::cs)
          else []
        without ++ withs

def patterns (r : Nat) : List (List Nat) := enumerate r (candidates r) ((pairs r).length+1) 0 []

def toEdges (r : Nat) (cs : List Nat) : List (List Nat) :=
  let (_, es) := (List.range r).foldl (fun (next,acc) i =>
    let shared := (List.range cs.length).filter fun j => (cs[j]!).testBit i
    let priv := 3-shared.length
    (next+priv,acc ++ [shared ++ (List.range priv).map (next+·)])) (cs.length,[])
  es

def bit (v : Nat) : Nat := 1 <<< v

def star : List (List Nat) → Nat → Nat → Bool
  | [], _, _ => true
  | e::es, c, l => e.any fun x => !(l.testBit x) && e.any (fun y => x != y && !((c ||| l).testBit y) && star es (c ||| bit x) (l ||| bit y))

def rank (o : List Nat) (x : Nat) : Nat := o.idxOf x

def rev (o p : List Nat) (x y : Nat) : Bool := (rank o x < rank o y) != (rank p x < rank p y)

def allowed (es : List (List Nat)) (x y : Nat) : Bool := es.any fun e => e.contains x && e.contains y

def pairsOf (o : List Nat) : List (Nat × Nat) := o.flatMap fun x => o.filterMap fun y => if x < y then some (x,y) else none

def nonMono (o p e : List Nat) : Bool := let rs := (pairsOf e).map fun (x,y) => rev o p x y; rs.any id && rs.any (!·)

def safeRepair (es : List (List Nat)) (o p : List Nat) : Bool :=
  let vs := (es.flatten).eraseDups
  o.length == vs.length && p.length == vs.length && vs.all (fun v => o.contains v && p.contains v) &&
  (pairsOf vs).all (fun (x,y) => !rev o p x y || allowed es x y) && es.all (nonMono o p)

-- Try a fixed first order; second order is a linear extension of all required
-- noninversions. At each completed triple reject if all three signs agree.
def searchSecond (es : List (List Nat)) (o : List Nat) : Nat → List Nat → List Nat → Bool
  | 0, pre, rem => rem.isEmpty && safeRepair es o pre
  | fuel+1, pre, rem =>
    if rem.isEmpty then safeRepair es o pre
    else rem.any fun v =>
      let forced := rem.any fun u => rank o u < rank o v && !allowed es u v
      let pp := pre ++ [v]
      let fail := es.any fun e => e.all pp.contains && !nonMono o pp e
      !forced && !fail && searchSecond es o fuel pp (rem.erase v)

def swapAdj (o : List Nat) (i : Nat) : List Nat := (o.take i) ++ ((o.drop i).take 2).reverse ++ o.drop (i+2)

def orderRepair (es : List (List Nat)) : Bool :=
  let n := (es.flatten).eraseDups.length
  let o := List.range n
  (o :: (List.range (n-1)).map (swapAdj o)).any fun first => searchSecond es first n [] first

def repair (r : Nat) (cs : List Nat) : Bool :=
  let es := toEdges r cs
  star es 0 0 || orderRepair es

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Kernel checked exact finite certificate for the original A54 arithmetic.
def choose (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => choose n k * (n-k) / (k+1)
def ceilDiv (a b : Nat) := (a+b-1)/b

theorem exactOriginal : 10*(332697*ceilDiv (choose 11882 88) (choose 110 88)) < 9*choose 7570 88 := by decide

-- Scaled moment argument: if E X=m/4 and X>=r+1, the inequality
-- X^2 <= (m+r+1)X-m(r+1), plus E X^2=m(m+3)/16 gives m>=4r+5.
-- This arithmetic is checked separately from the combinatorial averaging.
theorem momentThreshold (m r : Nat) (h : m*(m+3)+16*m*(r+1) ≤ 4*m*(m+r+1)) (hm : 0 < m) : 4*r+5 ≤ m := by
  have h1 : m*(m+3+16*(r+1)) ≤ m*(4*(m+r+1)) := by
    simpa [Nat.mul_add, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
  have h2 := Nat.le_of_mul_le_mul_left h1 hm
  omega

-- If every cut leaves at least nine monochromatic triples, max-cut
-- and pair counting imply 72+s<=2m and 6m<=s(s+1).
-- For m<=43 these integer inequalities are inconsistent.
theorem maxcutThreshold44 (m s : Nat) (hm : m ≤ 43)
    (hc : 72+s ≤ 2*m) (hp : 6*m ≤ s*(s+1)) : False := by
  have hs : s ≤ 14 := by omega
  have h36 : 36 ≤ m := by omega
  have hmul : s*(s+1) ≤ 14*15 := Nat.mul_le_mul hs (by omega)
  omega

theorem equalityDegreeObstruction : ¬ 22 ∣ 87 := by decide

#eval (patterns 4).length
#eval (patterns 5).length
#eval (patterns 6).length
#eval (patterns 6).all (repair 6)

theorem r4Repair : (patterns 4).all (repair 4) = true := by decide
#print axioms exactOriginal
#print axioms momentThreshold
#print axioms maxcutThreshold44
#print axioms equalityDegreeObstruction
#print axioms r4Repair
end ESRepair26
