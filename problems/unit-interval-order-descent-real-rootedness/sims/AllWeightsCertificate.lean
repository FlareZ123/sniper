import Std

/-! Finite sign certificates for arbitrary fractional length-two edges.
The parameter x=2u clears all rational endpoints. Polynomials are ascending
integer coefficient lists, with trailing zeros removed. -/
namespace AllWeightsCertificate
abbrev P := List Int

def norm (p : P) : P := (p.reverse.dropWhile (· == 0)).reverse

def coeff (p : P) (i : Nat) : Int := p[i]?.getD 0

def add (p q : P) : P := norm ((List.range (max p.length q.length)).map
  (fun i => coeff p i + coeff q i))

def scale (c : Int) (p : P) : P := norm (p.map (c * ·))

def mul (p q : P) : P := norm ((List.range (p.length + q.length)).map
  (fun k => (List.range (k+1)).foldl (fun s i => s + coeff p i * coeff q (k-i)) 0))

def sum (ps : List P) : P := ps.foldl add []

def pow (p : P) : Nat → P
  | 0 => [1]
  | n+1 => mul p (pow p n)

def compose (p q : P) : P := sum (p.zipIdx.map (fun (c,i) => scale c (pow q i)))

def interval (lo hi : Int) (p : P) : P :=
  sum (p.zipIdx.map (fun (c,i) => scale c (mul (pow [lo,hi] i)
    (pow [1,1] (p.length-1-i)))))

def nonneg (p : P) : Bool := p.all (fun c => c >= 0)
def positive (p : P) : Bool := !p.isEmpty && p.all (fun c => c > 0)

-- 2x times Dbar, x=2u.
def d : List P := [[0,2],[0,-2],[-8,4],[-12,4,-1],[8,-2],[0,-2]]
def q1 : List P := [[1],[1]]
-- 10x times Q on 2<=u<=9/2.
def q2 : List P := [[0,10],[0,10],[40,-10],[0,1],[-40,10]]
-- 2x^2 times Q on 9/2<=u<=11/2 and u>=11/2.
def q3 : List P := [[0,0,2],[0,0,2],[0,8,-2],[0,0,2],[-48,28,-8,1]]
def q4 : List P := [[0,0,2],[0,0,2],[0,8,-2],[0,-8,4],[-16,4,-4,1]]

def wmul (p q : List P) : List P := (List.range (p.length+q.length-1)).map
  (fun k => sum ((List.range (k+1)).map (fun i => mul (p[i]?.getD []) (q[k-i]?.getD []))))

def check (q : List P) (tr : P → P) : Bool :=
  let den := (wmul d q).drop 1
  let num := wmul [[1],[],[1]] q
  den.all (fun p => nonneg (tr (scale (-1) p))) &&
  num.all (fun p => nonneg (tr p)) &&
  positive (tr (scale (-1) (den[2]?.getD []))) &&
  (num.take 3).all (fun p => positive (tr p))

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem region1 : check q1 (interval 2 4) = true := by decide
theorem region2a : check q2 (interval 4 6) = true := by decide
theorem region2b : check q2 (interval 6 9) = true := by decide
theorem region3 : check q3 (interval 9 11) = true := by decide
theorem region4 : check q4 (fun p => compose p [11,1]) = true := by decide

#print axioms region1
#print axioms region2a
#print axioms region2b
#print axioms region3
#print axioms region4
end AllWeightsCertificate
