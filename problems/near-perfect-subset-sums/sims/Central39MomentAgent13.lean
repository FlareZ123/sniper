import Std

/- Finite arithmetic and reconstruction certificate for Agent13's C22 proof.
   No axioms or sorry. The abstract group-ring/character implications are in the manuscript. -/
namespace Central39Moments13
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def p : Nat := 11
def r : Nat := 39

def fact (n : Nat) : Nat := (List.range n).foldl (fun a i => a*(i+1)) 1

def choose (n k : Nat) : Nat := if k <= n then
  ((List.range k).foldl (fun a i => a*(n-i)) 1) / fact k else 0

def powm (a k : Nat) : Nat := (List.range k).foldl (fun b _ => b*a%11) 1

def inv (a : Nat) : Nat := powm a 9

def mulFactor (a : Nat) (f : List Nat) : List Nat :=
  List.zipWith (fun x y => (x+a*y)%11) f (0::f)

def f0 (b : Nat) : List Nat :=
  ((List.replicate (78-b) 1) ++ (List.replicate b 10)).foldl
    (fun f a => mulFactor a f) (1::List.replicate 39 0)

def hpoly (l : Nat) : List Nat := (List.range 40).map fun a =>
  if a%2=1 then 9 * powm a (l-1) * inv (fact l % 11) % 11 else 0

def conv (a b : List Nat) : List Nat :=
  a.foldr (fun v acc => List.zipWith (fun x y => (v*x+y)%11) b (0::acc)) (List.replicate 40 0)

def denom (v : List Nat) : Nat := (List.range 10).foldl
  (fun s i => s * fact (v.count (i+1)) % 11) 1

def jetCoeff (b k : Nat) (v : List Nat) : Nat :=
  let f := v.foldl (fun g l => conv g (hpoly l)) (f0 b)
  f[39]! * (fact k % 11) * inv (denom v) % 11

-- All nondecreasing partitions of k, using a structurally decreasing fuel.
def parts : Nat -> Nat -> Nat -> List (List Nat)
  | 0, k, _ => if k=0 then [[]] else []
  | fuel+1, k, lo => if k=0 then [[]] else
      ((List.range (k+1)).filter (fun j => lo <= j && j > 0)).flatMap
        (fun j => (parts fuel (k-j) j).map (fun v => j::v))

def computedTerms (b k : Nat) : List (Nat × List Nat) :=
  ((parts k k 1).map (fun v => (jetCoeff b k v,v))).filter (fun t => t.1!=0)

def terms (b k : Nat) : List (Nat × List Nat) := match b,k with
  | 15, 1 => []
  | 15, 3 => []
  | 15, 5 => [(3, [1, 1, 1, 1, 1]), (3, [1, 1, 1, 2]), (5, [1, 1, 3]), (1, [1, 2, 2]), (9, [1, 4]), (6, [2, 3]), (6, [5])]
  | 15, 7 => [(7, [1, 1, 1, 1, 1, 2]), (6, [1, 1, 1, 1, 3]), (7, [1, 1, 1, 2, 2]), (9, [1, 1, 1, 4]), (5, [1, 1, 2, 3]), (6, [1, 1, 5]), (6, [1, 2, 2, 2]), (5, [1, 2, 4]), (4, [1, 3, 3]), (10, [1, 6]), (10, [2, 2, 3]), (8, [2, 5]), (4, [3, 4]), (1, [7])]
  | 15, 9 => [(6, [1, 1, 1, 1, 1, 1, 1, 1, 1]), (7, [1, 1, 1, 1, 1, 1, 1, 2]), (7, [1, 1, 1, 1, 1, 1, 3]), (2, [1, 1, 1, 1, 1, 2, 2]), (2, [1, 1, 1, 1, 1, 4]), (8, [1, 1, 1, 1, 2, 3]), (9, [1, 1, 1, 1, 5]), (5, [1, 1, 1, 2, 2, 2]), (3, [1, 1, 1, 2, 4]), (9, [1, 1, 1, 3, 3]), (6, [1, 1, 2, 2, 3]), (8, [1, 1, 2, 5]), (1, [1, 1, 3, 4]), (1, [1, 1, 7]), (2, [1, 2, 2, 2, 2]), (10, [1, 2, 2, 4]), (4, [1, 2, 3, 3]), (10, [1, 2, 6]), (7, [1, 3, 5]), (3, [1, 4, 4]), (1, [1, 8]), (5, [2, 2, 2, 3]), (3, [2, 2, 5]), (7, [2, 7]), (10, [3, 6]), (1, [4, 5]), (7, [9])]
  | 31, 1 => [(4, [1])]
  | 31, 3 => [(9, [1, 1, 1]), (1, [1, 2])]
  | 31, 5 => [(2, [1, 1, 1, 1, 1]), (8, [1, 1, 1, 2]), (9, [1, 1, 3]), (1, [2, 3]), (1, [5])]
  | 31, 7 => [(3, [1, 1, 1, 1, 1, 2]), (4, [1, 1, 1, 1, 3]), (1, [1, 1, 1, 2, 2]), (3, [1, 1, 1, 4]), (8, [1, 1, 2, 3]), (6, [1, 1, 5]), (6, [1, 2, 4]), (2, [1, 3, 3]), (2, [2, 2, 3]), (8, [2, 5]), (6, [3, 4])]
  | 31, 9 => [(7, [1, 1, 1, 1, 1, 4]), (4, [1, 1, 1, 1, 2, 3]), (10, [1, 1, 1, 1, 5]), (4, [1, 1, 1, 2, 2, 2]), (1, [1, 1, 1, 2, 4]), (8, [1, 1, 1, 3, 3]), (4, [1, 1, 1, 6]), (3, [1, 1, 2, 2, 3]), (6, [1, 1, 2, 5]), (6, [1, 1, 3, 4]), (8, [1, 1, 7]), (9, [1, 2, 2, 2, 2]), (3, [1, 2, 2, 4]), (2, [1, 2, 3, 3]), (1, [1, 2, 6]), (4, [1, 3, 5]), (3, [1, 4, 4]), (4, [1, 8]), (8, [2, 2, 2, 3]), (6, [2, 2, 5]), (8, [2, 3, 4]), (8, [2, 7]), (6, [3, 3, 3]), (8, [3, 6]), (10, [4, 5]), (5, [9])]
  | _, _ => []

-- Kernel reductions of the complete coefficient tables.
theorem coeff_15_1 : computedTerms 15 1 = terms 15 1 := by decide +kernel
theorem coeff_15_3 : computedTerms 15 3 = terms 15 3 := by decide +kernel
theorem coeff_15_5 : computedTerms 15 5 = terms 15 5 := by decide +kernel
theorem coeff_15_7 : computedTerms 15 7 = terms 15 7 := by decide +kernel
theorem coeff_15_9 : computedTerms 15 9 = terms 15 9 := by decide +kernel
theorem coeff_31_1 : computedTerms 31 1 = terms 31 1 := by decide +kernel
theorem coeff_31_3 : computedTerms 31 3 = terms 31 3 := by decide +kernel
theorem coeff_31_5 : computedTerms 31 5 = terms 31 5 := by decide +kernel
theorem coeff_31_7 : computedTerms 31 7 = terms 31 7 := by decide +kernel
theorem coeff_31_9 : computedTerms 31 9 = terms 31 9 := by decide +kernel

#print axioms Central39Moments13.coeff_15_9
#print axioms Central39Moments13.coeff_31_9
