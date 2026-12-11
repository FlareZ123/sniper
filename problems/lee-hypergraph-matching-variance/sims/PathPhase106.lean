import Std

namespace PathPhase106
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- Route arbitrary vertex charges on a path, with a private port at the
-- first endpoint and a zero sentinel at the other endpoint.
def route : List Int → List Int
  | [] => [0]
  | b::bs => let xs := route bs; (b-xs.headD 0)::xs

def adjacentSums : List Int → List Int
  | [] => []
  | [_] => []
  | a::b::cs => (a+b)::adjacentSums (b::cs)

theorem route_nonempty (bs : List Int) : route bs ≠ [] := by
  cases bs <;> simp [route]

theorem route_length (bs : List Int) : (route bs).length = bs.length+1 := by
  induction bs with
  | nil => rfl
  | cons b bs ih => simp [route, ih]

theorem route_last (bs : List Int) : (route bs).getLast? = some 0 := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    unfold route
    cases h : route bs with
    | nil => exact False.elim (route_nonempty bs h)
    | cons x xs => simpa [h] using ih

theorem route_correct (bs : List Int) : adjacentSums (route bs) = bs := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    unfold route
    cases h : route bs with
    | nil => exact False.elim (route_nonempty bs h)
    | cons x xs =>
      change (b-x+x)::adjacentSums (x::xs) = b::bs
      rw [h] at ih
      rw [ih]
      congr 1
      omega

theorem route_bound (bs : List Int) (x : Int) (hx : x ∈ route bs) :
    x.natAbs ≤ (bs.map Int.natAbs).sum := by
  induction bs generalizing x with
  | nil => simp [route] at hx; simp [hx]
  | cons b bs ih =>
    simp only [route, List.mem_cons] at hx
    simp only [List.map_cons, List.sum_cons]
    rcases hx with h | h
    · subst x
      have hhead : (route bs).headD 0 ∈ route bs := by
        cases e : route bs with
        | nil => exact False.elim (route_nonempty bs e)
        | cons a as => simp
      have hb := ih _ hhead
      have hs := Int.natAbs_sub_le b ((route bs).headD 0)
      omega
    · have h' := ih _ h
      omega

-- Removing a bounded number of edges perturbs the signed occupancy by at
-- most the number of deleted vertices, for the barrier-transfer argument.
theorem deletion_margin (l r s delta m : Int) (h1 : l-r ≤ delta*m)
    (h2 : r-l ≤ delta*m) (hs : 0 ≤ s) :
    l-(r-s) ≤ delta*m+s ∧ (r-s)-l ≤ delta*m+s := by omega

-- Simultaneous weight and slope synthesis: clearing denominators from
-- p=3b/(3b+n), rho=-(b*(nu*rplus+(n-nu)*rminus)+n)/(b*(3b+n)).
theorem synthesisLinear (b n nu rp rm : Int) :
    b*(nu*rp+(n-nu)*rm)+n = b*n*rm+n + b*nu*(rp-rm) := by grind

-- Numerical margin replay using fixed-point upper/lower log bounds.
def scale : Nat := 1000000000000
def ceilDiv (n d : Nat) : Nat := (n+d-1)/d

def unitLogUpper (p q : Nat) : Nat :=
  let a := p-q
  let b := p+q
  (List.range 12).foldl (fun t i =>
    let j := 2*i+1
    t + ceilDiv (2*scale*a^j) (j*b^j)) 0 +
  ceilDiv (2*scale*a^25*b^2) (25*b^25*(b^2-a^2))

def unitLogLower (p q : Nat) : Nat :=
  let a := p-q
  let b := p+q
  (List.range 12).foldl (fun t i =>
    let j := 2*i+1
    t + (2*scale*a^j)/(j*b^j)) 0

def logUpper : Nat → Nat → Nat → Nat
  | 0, p, q => unitLogUpper p q
  | n+1, p, q => if p ≤ 2*q then unitLogUpper p q
    else unitLogUpper 2 1 + logUpper n p (2*q)
def logLower : Nat → Nat → Nat → Nat
  | 0, p, q => unitLogLower p q
  | n+1, p, q => if p ≤ 2*q then unitLogLower p q
    else unitLogLower 2 1 + logLower n p (2*q)

def fUpperNumerator : Int :=
    2*18161*(logUpper 16 100000 18161 : Int)
    -10*81839*(logLower 16 100000 81839 : Int)
    +6*63678*(logUpper 16 100000 63678 : Int)
def dfUpper : Int :=
    2*(logUpper 16 100000 18161 : Int)
    +10*(logUpper 16 100000 81839 : Int)
    -12*(logLower 16 100000 63678 : Int)
def dfLower : Int :=
    2*(logLower 16 100000 18161 : Int)
    +10*(logLower 16 100000 81839 : Int)
    -12*(logUpper 16 100000 63678 : Int)

theorem diagonalValue : fUpperNumerator < 100000*703820000000 := by decide

theorem diagonalSlope : -23000000 < dfLower ∧ dfUpper < 23000000 := by decide

theorem purePhaseMargin : 64*703960000000 < 65*unitLogLower 199999 100000 := by decide

theorem barrierMargin : (703870:Nat)+20<703960 := by decide

#print axioms route_nonempty
#print axioms route_length
#print axioms route_last
#print axioms route_correct
#print axioms route_bound
#print axioms deletion_margin
#print axioms synthesisLinear
#print axioms diagonalValue
#print axioms diagonalSlope
#print axioms purePhaseMargin
#print axioms barrierMargin
end PathPhase106
