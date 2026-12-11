import Std
set_option maxRecDepth 8192
set_option maxHeartbeats 0

namespace ScalarC9Agent119

def p : Nat := 17

def addK (a b : Nat) : Nat :=
  ((a % p + b % p) % p) + p * ((a / p + b / p) % p)

def subK (a b : Nat) : Nat :=
  ((a % p + p - b % p) % p) + p * ((a / p + p - b / p) % p)

def mulK (a b : Nat) : Nat :=
  ((a % p * (b % p) + 3 * (a / p) * (b / p)) % p) +
    p * ((a % p * (b / p) + a / p * (b % p)) % p)

def normK (a : Nat) : Nat :=
  ((a % p)^2 + 3 * p^2 - 3 * (a / p)^2) % p

def powK (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => mulK a (powK a n)

def fieldElements := List.range 289

def U := fieldElements.filter (fun t => normK t == 1)

def U2 := U.filter (fun t => powK t 9 == 1)

def C := U

def D := U.map (addK 1)

def graphDisjoint (L M : Nat × Nat) : Bool :=
  normK (subK L.1 M.1) != normK (subK L.2 M.2)

def tradeLines : List (Nat × Nat) := (U2.map (fun b => (0,b))) ++ (U2.map (fun b => (1,b)))

def regularLines : List (Nat × Nat) :=
  (fieldElements.filter (fun t => !(C.contains t || D.contains t))).map (fun t => (t,0))

def graphLines := tradeLines ++ regularLines

theorem unitCircleSize : U.length = 18 := by decide

theorem halfCircleExact : U2 = [1,32,42,75,97,216,228,263,287] := by decide

theorem circleIntersection : C.filter (fun t => D.contains t) = [43,264] := by decide

theorem allTradeLinesDisjoint : tradeLines.all (fun L => tradeLines.all (fun M => L == M || graphDisjoint L M)) = true := by decide

theorem regularCount : regularLines.length = 255 := by decide

theorem totalSpreadSize : graphLines.length + 1 = 274 := by decide

theorem sharedSlotsOpposite : (C.filter (fun t => D.contains t)).all (fun t => powK (subK t 1) 9 == subK 0 (powK t 9)) = true := by decide

-- The two circle footprints meet at two slopes, so their two half-rulings
-- leave positive deficiency 16. The projective-geometric extension argument
-- is analytic; the statements here check exact finite scalar data only.
theorem deficiency : 290 - (graphLines.length + 1) = 16 := by decide

-- Numerical cases of the weighted Cayley-Bacharach lemma, for no-four-coplanar
-- support. h2>=8 and h3>=11 are geometric hypotheses in their applicable ranges.
theorem smallSupportNoArc (d n : Nat) (hd : 2 ≤ d) (hd8 : d ≤ 8)
    (hn : 3*d+2 ≤ n) (h20 : n ≤ 20) (hsize : n ≤ 4*d-2)
    (h4 : d = 4 → 16 ≤ n) (h5 : d = 5 → 19 ≤ n)
    (h6 : d = 6 → 22 ≤ n) : False := by omega

theorem residualTooSmall (d n r : Nat) (hd : 4 ≤ d) (h : n ≤ 4*d)
    (hr : 4*(d-1)-1 ≤ n-r) (hres : 2*d-2 ≤ r) : False := by omega

#print axioms unitCircleSize
#print axioms halfCircleExact
#print axioms circleIntersection
#print axioms allTradeLinesDisjoint
#print axioms regularCount
#print axioms totalSpreadSize
#print axioms sharedSlotsOpposite
#print axioms deficiency
#print axioms smallSupportNoArc
#print axioms residualTooSmall
end ScalarC9Agent119
