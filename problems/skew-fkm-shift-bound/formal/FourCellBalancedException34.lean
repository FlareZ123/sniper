import Std
set_option warningAsError true
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace FourCellBalancedException34

-- A state records the consumed prefixes of the top (T), left (L), and
-- central (C) chains, with last type 0=T, 1=L, 2=C, 3=empty.
-- Shape (10,5,1^6)/(3): all C steps require one L, the third and
-- fourth require one and two T respectively. T<L<C naturally labels it.
def idx (i j k last : Nat) : Nat := (((i*8+j)*5+k)*4+last)
def next (i j k : Nat) : List (Nat × Nat × Nat × Nat) :=
  (if i < 7 then [(i+1,j,k,0)] else []) ++
  (if j < 7 then [(i,j+1,k,1)] else []) ++
  (if k < 4 ∧ 1 ≤ j ∧ k-1 ≤ i then [(i,j,k+1,2)] else [])

-- Literal row/column coordinates: top row columns 4..10, left column
-- rows 2..8, second-row core columns 2..5. Natural label order T,L,C.
def cell (i : Nat) : Nat × Nat :=
  if i<7 then (1,i+4) else if i<14 then (i-5,1) else (2,i-12)
def typeOf (i : Nat) : Nat := if i<7 then 0 else if i<14 then 1 else 2
def literalLe (i j : Nat) : Bool :=
  (cell i).1 ≤ (cell j).1 && (cell i).2 ≤ (cell j).2
def describedLe (i j : Nat) : Bool :=
  (typeOf i == typeOf j && i ≤ j) || (i == 7 && 14 ≤ j) || (i ≤ 1 && 16+i ≤ j)

theorem literalPoset : ∀ i j : Fin 18, literalLe i.val j.val = describedLe i.val j.val := by decide

def inPrefix (i j k v : Nat) : Bool :=
  if v<7 then v<i else if v<14 then v-7<j else v-14<k
def literalIdeal (i j k : Nat) : Bool :=
  (List.range 18).all fun v =>
    !inPrefix i j k v || (List.range 18).all fun u =>
      !literalLe u v || inPrefix i j k u
def describedIdeal (i j k : Nat) : Bool :=
  (k == 0 || 1 ≤ j) && k-2 ≤ i

theorem literalIdeals : ∀ i j : Fin 8, ∀ k : Fin 5,
    literalIdeal i.val j.val k.val = describedIdeal i.val j.val k.val := by decide +kernel

def checkTransitions : Bool :=
  (next 0 0 0 == [(1,0,0,0),(0,1,0,1)]) &&
  (next 0 1 1 == [(1,1,1,0),(0,2,1,1),(0,1,2,2)]) &&
  (next 0 1 2 == [(1,1,2,0),(0,2,2,1)]) &&
  (next 1 1 2 == [(2,1,2,0),(1,2,2,1),(1,1,3,2)]) &&
  (next 1 1 3 == [(2,1,3,0),(1,2,3,1)]) &&
  (next 7 7 4 == [])

theorem transitionsCheck : checkTransitions = true := by decide

-- Encode the descent polynomial in base ten million, strictly above the
-- number of complete extensions. Every prefix extends to a complete word,
-- so no coefficient carries. A single Nat per previous type suffices.
def base : Nat := 10000000
def slot (i j k : Nat) : Nat := (i*8+j)*5+k
abbrev Row := Nat × Nat × Nat

def appendRow (a : Array Row) (i j k : Nat) : Array Row :=
  let (t0,t1,t2) := a.getD (slot (i-1) j k) (0,0,0)
  let (l0,l1,l2) := a.getD (slot i (j-1) k) (0,0,0)
  let (c0,c1,c2) := a.getD (slot i j (k-1)) (0,0,0)
  let t := if i=0 then 0 else if i=1 ∧ j=0 ∧ k=0 then 1 else t0+base*(t1+t2)
  let l := if j=0 then 0 else if i=0 ∧ j=1 ∧ k=0 then 1 else l0+l1+base*l2
  let c := if k=0 ∨ j=0 ∨ i<k-2 then 0 else c0+c1+c2
  a.push (t,l,c)

def dp : Array Row :=
  (List.range 8).foldl (fun a i =>
    (List.range 8).foldl (fun a j =>
      (List.range 5).foldl (fun a k => appendRow a i j k) a) a) #[]

def encoded (a : Array Row) : Nat :=
  let (t,l,c) := a.getD (slot 7 7 4) (0,0,0)
  t+l+c

def expectedDescent : List Nat := [1,248,10254,134949,726720,1803690,2175306,1284564,358389,42965,1795,15,0,0,0,0,0,0]
def encode (a : List Nat) : Nat := a.foldr (fun c p => c+base*p) 0
def decode (a : Nat) : List Nat := (List.range 18).map fun i => (a/base^i)%base

-- Uniqueness of base expansion and no carry are elementary; this checks
-- the actual full encoded recurrence and its explicit digit expansion.
theorem encodedExact : encoded dp = encode expectedDescent := by decide +kernel

theorem decodeExact : decode (encode expectedDescent) = expectedDescent := by decide

def descent : List Nat := decode (encoded dp)

-- Polynomial operations use ascending signed integer coefficients. The
-- scaled order polynomial is sum_d A_d prod_(i=0)^17 (t+i-d), by the
-- natural-label linear-extension / weak-order-map bijection.
def mulLin (p : List Int) (a : Int) : List Int :=
  List.zipWith (· + ·) (p.map (· * a) ++ [0]) (0::p)
def word (xs : List Int) : List Int := xs.foldl mulLin [1]
def scaledOrder (a : List Nat) : List Int :=
  a.zipIdx.foldl (fun p (c,d) => List.zipWith (·+·) p
    ((word ((List.range 18).map fun (i : Nat) => (i:Int)-(d:Int))).map (· * (c:Int)))) (List.replicate 19 0)

-- The actual order-polynomial coefficients, independently computed in
-- Python from linear extensions and compared with 19 literal order counts.
def expectedOrder : List Int := [0,32920473600,13036710965760,103455672622848,380821714666848,855098099672544,1303576084150704,1424204652963456,1149807010172886,698485120811478,322524739745208,113638110420744,30487272572484,6172242156612,926034633432,99711290952,7279417782,322451766,6538896]

theorem descentExact : descent = expectedDescent := by
  unfold descent; rw [encodedExact, decodeExact]

theorem orderCoefficients : scaledOrder expectedDescent = expectedOrder := by decide

-- The 52-term certificate is generated by endpoint spending and carry.
def certificate : List (Nat × List Int) := [
  (1, [0, 0, 0, 0, 0, 0, 2, 5, 5, 5, 5]),
  (1, [0, 0, 0, 0, 0, 0, 0, 0, 2, 5, 5]),
  (1, [0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 5]),
  (1, [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3]),
  (2, [0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 6]),
  (5, [0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 6]),
  (3, [0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 6]),
  (1, [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 6]),
  (5, [0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 6]),
  (16961, [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6]),
  (2, [0, 1, 1, 1, 1, 1, 1, 6, 6, 6, 6]),
  (1, [0, 0, 1, 1, 1, 1, 1, 1, 6, 6, 6]),
  (1, [0, 0, 0, 1, 1, 1, 1, 1, 1, 6, 6]),
  (2, [1, 1, 1, 1, 1, 6, 6, 6, 6, 6, 6]),
  (4, [0, 0, 1, 1, 1, 1, 1, 6, 6, 6, 6]),
  (5, [0, 0, 0, 1, 1, 1, 1, 1, 6, 6, 6]),
  (5, [0, 0, 0, 0, 1, 1, 1, 1, 1, 6, 6]),
  (4, [0, 1, 1, 1, 1, 6, 6, 6, 6, 6, 6]),
  (1, [1, 1, 1, 1, 6, 6, 6, 6, 6, 6, 6]),
  (1, [0, 0, 1, 1, 1, 1, 6, 6, 6, 6, 6]),
  (5, [0, 0, 0, 1, 1, 1, 1, 6, 6, 6, 6]),
  (1, [0, 0, 0, 0, 1, 1, 1, 1, 6, 6, 6]),
  (1, [0, 1, 1, 1, 6, 6, 6, 6, 6, 6, 6]),
  (3, [1, 1, 1, 6, 6, 6, 6, 6, 6, 6, 6]),
  (5, [0, 0, 1, 1, 1, 6, 6, 6, 6, 6, 6]),
  (5, [0, 0, 0, 1, 1, 1, 6, 6, 6, 6, 6]),
  (3, [0, 0, 0, 0, 1, 1, 1, 6, 6, 6, 6]),
  (5, [0, 0, 0, 0, 0, 1, 1, 1, 6, 6, 6]),
  (1, [0, 0, 0, 0, 0, 0, 1, 1, 1, 6, 6]),
  (1, [0, 1, 1, 6, 6, 6, 6, 6, 6, 6, 6]),
  (4, [1, 1, 6, 6, 6, 6, 6, 6, 6, 6, 6]),
  (1, [0, 0, 1, 1, 6, 6, 6, 6, 6, 6, 6]),
  (3, [0, 0, 0, 1, 1, 6, 6, 6, 6, 6, 6]),
  (3, [0, 0, 0, 0, 1, 1, 6, 6, 6, 6, 6]),
  (1, [0, 0, 0, 0, 0, 1, 1, 6, 6, 6, 6]),
  (3, [0, 0, 0, 0, 0, 0, 1, 1, 6, 6, 6]),
  (4, [0, 0, 0, 0, 0, 0, 0, 1, 1, 6, 6]),
  (3, [0, 0, 1, 6, 6, 6, 6, 6, 6, 6, 6]),
  (5, [0, 1, 6, 6, 6, 6, 6, 6, 6, 6, 6]),
  (5, [0, 0, 0, 0, 1, 6, 6, 6, 6, 6, 6]),
  (2, [0, 0, 0, 0, 0, 0, 1, 6, 6, 6, 6]),
  (3, [0, 0, 0, 0, 0, 0, 0, 1, 6, 6, 6]),
  (1, [0, 0, 0, 0, 0, 0, 0, 0, 1, 6, 6]),
  (6895, [0, 0, 6, 6, 6, 6, 6, 6, 6, 6, 6]),
  (294, [0, 6, 6, 6, 6, 6, 6, 6, 6, 6, 6]),
  (70082, [0, 0, 0, 6, 6, 6, 6, 6, 6, 6, 6]),
  (390333, [0, 0, 0, 0, 6, 6, 6, 6, 6, 6, 6]),
  (1219733, [0, 0, 0, 0, 0, 6, 6, 6, 6, 6, 6]),
  (2034763, [0, 0, 0, 0, 0, 0, 6, 6, 6, 6, 6]),
  (1781543, [0, 0, 0, 0, 0, 0, 0, 6, 6, 6, 6]),
  (825600, [0, 0, 0, 0, 0, 0, 0, 0, 6, 6, 6]),
  (192578, [0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 6])]

def legal (c : List (Nat × List Int)) : Bool := c.all fun (m,xs) =>
  (m > 0) && xs.length == 11 && xs.all (fun a => 0 ≤ a && a ≤ 6)
def fullSum (c : List (Nat × List Int)) : List Int :=
  c.foldl (fun p (m,xs) => List.zipWith (·+·) p
    ((word ((List.range 7).map Int.ofNat ++ xs)).map (· * (m:Int)))) (List.replicate 19 0)

theorem certificateLegal : legal certificate = true := by decide

theorem certificateExact : fullSum certificate = expectedOrder := by decide

theorem wholeIdentity : scaledOrder descent = fullSum certificate := by
  rw [descentExact, orderCoefficients, certificateExact]

-- Polynomial evaluation is Horner-equivalent. The cap below six is
-- impossible because the scaled order polynomial vanishes at -6 while
-- every degree-18 word with shifts <= 5 is strictly positive there.
def eval (p : List Int) (t : Int) : Int := p.foldr (fun a b => a+t*b) 0

theorem endpointZero : eval expectedOrder (-6) = 0 := by decide

#print axioms literalPoset
#print axioms literalIdeals
#print axioms transitionsCheck
#print axioms encodedExact
#print axioms decodeExact
#print axioms descentExact
#print axioms orderCoefficients
#print axioms certificateLegal
#print axioms certificateExact
#print axioms wholeIdentity
#print axioms endpointZero
end FourCellBalancedException34
