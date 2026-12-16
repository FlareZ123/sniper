import Std

/-! Exact integer-polynomial certificates for path-square Turan and shifted
supermultiplicativity. Polynomials are ascending coefficient lists; trailing
zeros are irrelevant. No floating-point arithmetic is used. -/
namespace PathSquareCertificates
abbrev P := List Int

def norm (p : P) : P := (p.reverse.dropWhile (· == 0)).reverse

def coeff (p : P) (i : Nat) : Int := p[i]?.getD 0

def add (p q : P) : P := norm ((List.range (max p.length q.length)).map
  (fun i => coeff p i + coeff q i))

def scale (c : Int) (p : P) : P := norm (p.map (c * ·))

def sub (p q : P) : P := add p (scale (-1) q)

def mul (p q : P) : P := norm ((List.range (p.length + q.length)).map
  (fun k => (List.range (k+1)).foldl (fun s i => s + coeff p i * coeff q (k-i)) 0))

def sum (ps : List P) : P := ps.foldl add []

def mon (k : Nat) : P := List.replicate k 0 ++ [1]

def pow (p : P) : Nat → P
  | 0 => [1]
  | n+1 => mul p (pow p n)

def compose (p q : P) : P := sum (p.zipIdx.map (fun (c,i) => scale c (pow q i)))

def interval (lo hi : Int) (p : P) : P :=
  sum (p.zipIdx.map (fun (c,i) => scale c (mul (pow [lo,hi] i)
    (pow [1,1] (p.length-1-i)))))

def nonneg (p : P) : Bool := p.all (fun c => c >= 0)

-- u D(w), with entries polynomials in u.
def d : List P := [[0,1],[0,-1],[-2,2],[-3,2,-1],[2,-2],[0,-1],[0,-1]]
def nu (i : Nat) : Int := if i == 0 || i == 2 then 1 else 0

-- T_k = u^k h_k, as integer polynomials in u.
def extendT (ts : List P) : List P :=
  let k := ts.length
  ts ++ [sub (scale (nu k) (mon k)) (sum ((List.range (min 6 k)).map (fun i =>
    mul (mul (d[i+1]?.getD []) (mon i)) (ts[k-i-1]?.getD []))))]

def ts : List P := [[1], [0, 1], [0, 2], [0, 0, 7, -4, 1], [0, 0, 4, 4, -4, 2], [0, 0, 0, 24, -24, 11], [0, 0, 0, 8, 41, -62, 43, -10, 1], [0, 0, 0, 0, 68, -65, 16, 30, -16, 3], [0, 0, 0, 0, 16, 198, -391, 356, -138, 22, 1], [0, 0, 0, 0, 0, 176, -9, -389, 619, -394, 129, -17, 1], [0, 0, 0, 0, 0, 32, 728, -1584, 1585, -606, -53, 138, -39, 4], [0, 0, 0, 0, 0, 0, 432, 784, -3623, 5552, -4263, 1837, -381, 24, 3], [0, 0, 0, 0, 0, 0, 64, 2320, -4583, 2996, 2278, -5024, 3766, -1422, 282, -24, 1], [0, 0, 0, 0, 0, 0, 0, 1024, 4792, -19187, 31023, -26396, 12212, -1910, -760, 436, -75, 5], [0, 0, 0, 0, 0, 0, 0, 128, 6768, -8918, -11218, 48124, -64914, 49250, -22280, 5824, -698, 2, 6]]

def checkT (k : Nat) : Bool := (extendT (ts.take k)).getLast? == ts[k]?

-- raw = u^(i+j+6) times the coefficient of x^i y^j in
-- D(x)D(y) [sum h_(k+l+4) x^k y^l - H(x)H(y)].
def raw (i j : Nat) : P := sub
  (sum ((List.range (i+1)).flatMap (fun r => (List.range (j+1)).map (fun s =>
    mul (mul (mul (d[r]?.getD []) (d[s]?.getD [])) (mon (r+s)))
      (ts[i+j+4-r-s]?.getD [])))))
  (scale (nu i * nu j) (mon (i+j+6)))

def baseTable : List (List P) := [[[0, 4, 4, -5, 2], [0, 20, -28, 15, -2], [0, 17, -22, 19, -6, 1], [0, -14, 24, -9, 2], [0, 0, 9, -4, 1], [0, 0, 7, -4, 1]], [[0, 20, -28, 15, -2], [8, -3, -10, 17, -8, 1], [12, -27, 30, -11, 0, 1], [-8, 14, 1, -7, 3], [0, 4, 2, -4, 2], [0, 4, -3, 0, 1]], [[0, 17, -22, 19, -6, 1], [12, -27, 30, -11, 0, 1], [18, -32, 38, -20, 8], [-12, 24, -18, 8, 2], [0, 6, -5, 5, 1], [0, 6, -6, 5]], [[0, -14, 24, -9, 2], [-8, 14, 1, -7, 3], [-12, 24, -18, 8, 2], [8, -16, 0, 9], [0, -4, 2, 5], [0, -4, 4, 2]], [[0, 0, 9, -4, 1], [0, 4, 2, -4, 2], [0, 6, -5, 5, 1], [0, -4, 2, 5], [0, 0, 2, 3], [0, 0, 2, 1]], [[0, 0, 7, -4, 1], [0, 4, -3, 0, 1], [0, 6, -6, 5], [0, -4, 4, 2], [0, 0, 2, 1], [0, 0, 2]]]
def base (i j : Nat) : P := (baseTable[i]?.getD [])[j]?.getD []

def indices (n : Nat) : List (Nat × Nat) := (List.range n).flatMap (fun i =>
  (List.range n).map (fun j => (i,j)))

def triangle (n : Nat) : List (Nat × Nat) := (indices n).filter (fun (i,j) => i <= j)

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Check that removing powers of u is exact, not truncation of nonzero terms.
theorem t0 : checkT 0 = true := by decide
theorem t1 : checkT 1 = true := by decide
theorem t2 : checkT 2 = true := by decide
theorem t3 : checkT 3 = true := by decide
theorem t4 : checkT 4 = true := by decide
theorem t5 : checkT 5 = true := by decide
theorem t6 : checkT 6 = true := by decide
theorem t7 : checkT 7 = true := by decide
theorem t8 : checkT 8 = true := by decide
theorem t9 : checkT 9 = true := by decide
theorem t10 : checkT 10 = true := by decide
theorem t11 : checkT 11 = true := by decide
theorem t12 : checkT 12 = true := by decide
theorem t13 : checkT 13 = true := by decide
theorem t14 : checkT 14 = true := by decide
theorem base0_0 : raw 0 0 == mul (mon (0+0+3)) (base 0 0) := by decide
theorem base0_1 : raw 0 1 == mul (mon (0+1+3)) (base 0 1) := by decide
theorem base0_2 : raw 0 2 == mul (mon (0+2+3)) (base 0 2) := by decide
theorem base0_3 : raw 0 3 == mul (mon (0+3+3)) (base 0 3) := by decide
theorem base0_4 : raw 0 4 == mul (mon (0+4+3)) (base 0 4) := by decide
theorem base0_5 : raw 0 5 == mul (mon (0+5+3)) (base 0 5) := by decide
theorem base1_1 : raw 1 1 == mul (mon (1+1+3)) (base 1 1) := by decide
theorem base1_2 : raw 1 2 == mul (mon (1+2+3)) (base 1 2) := by decide
theorem base1_3 : raw 1 3 == mul (mon (1+3+3)) (base 1 3) := by decide
theorem base1_4 : raw 1 4 == mul (mon (1+4+3)) (base 1 4) := by decide
theorem base1_5 : raw 1 5 == mul (mon (1+5+3)) (base 1 5) := by decide
theorem base2_2 : raw 2 2 == mul (mon (2+2+3)) (base 2 2) := by decide
theorem base2_3 : raw 2 3 == mul (mon (2+3+3)) (base 2 3) := by decide
theorem base2_4 : raw 2 4 == mul (mon (2+4+3)) (base 2 4) := by decide
theorem base2_5 : raw 2 5 == mul (mon (2+5+3)) (base 2 5) := by decide
theorem base3_3 : raw 3 3 == mul (mon (3+3+3)) (base 3 3) := by decide
theorem base3_4 : raw 3 4 == mul (mon (3+4+3)) (base 3 4) := by decide
theorem base3_5 : raw 3 5 == mul (mon (3+5+3)) (base 3 5) := by decide
theorem base4_4 : raw 4 4 == mul (mon (4+4+3)) (base 4 4) := by decide
theorem base4_5 : raw 4 5 == mul (mon (4+5+3)) (base 4 5) := by decide
theorem base5_5 : raw 5 5 == mul (mon (5+5+3)) (base 5 5) := by decide

-- Q scaled by a positive monomial or integer multiple; coefficients in w.
def q1 : List P := [[1],[1]]
def q2 : List P := [[0,10],[0,10],[20,-10],[0,1],[-20,10]]
def q3 : List P := [[0,0,1],[0,0,1],[0,2,-1],[0,-2,2],[-2,1,-3,1]]

def wmul (p q : List P) : List P := (List.range (p.length+q.length-1)).map
  (fun k => sum ((List.range (k+1)).map (fun i => mul (p[i]?.getD []) (q[k-i]?.getD []))))

def transformed (q : List P) (i j : Nat) : P :=
  sum ((List.range (min (i+1) q.length)).flatMap (fun r =>
    (List.range (min (j+1) q.length)).map (fun s =>
      mul (mul (q[r]?.getD []) (q[s]?.getD [])) (base (i-r) (j-s)))))

-- Exact denominator signs after multiplication by Q.
def denCheck (q : List P) (tr : P → P) : Bool :=
  ((wmul d q).drop 1).all (fun p => nonneg (tr (scale (-1) p)))

def numCheck (q : List P) (tr : P → P) : Bool :=
  (wmul [[1],[],[1]] q).all (fun p => nonneg (tr p))

theorem den1 : denCheck q1 (interval 1 2) = true := by decide
theorem den2a : denCheck q2 (interval 2 3) = true := by decide
theorem den2b : denCheck q2 (interval 3 6) = true := by decide
theorem den3 : denCheck q3 (fun p => compose p [6,1]) = true := by decide
theorem num1 : numCheck q1 (interval 1 2) = true := by decide
theorem num2 : numCheck q2 (interval 2 6) = true := by decide
theorem num3 : numCheck q3 (fun p => compose p [6,1]) = true := by decide

-- The shifted supermultiplicativity numerator has degrees 6,9,9 in
-- each variable in the three ranges. Symmetry permits triangular checks.
theorem super1_0 : ((List.range 7).map (· + 0)).all (fun j => nonneg ((interval 1 2) (transformed q1 0 j))) = true := by decide
theorem super1_1 : ((List.range 6).map (· + 1)).all (fun j => nonneg ((interval 1 2) (transformed q1 1 j))) = true := by decide
theorem super1_2 : ((List.range 5).map (· + 2)).all (fun j => nonneg ((interval 1 2) (transformed q1 2 j))) = true := by decide
theorem super1_3 : ((List.range 4).map (· + 3)).all (fun j => nonneg ((interval 1 2) (transformed q1 3 j))) = true := by decide
theorem super1_4 : ((List.range 3).map (· + 4)).all (fun j => nonneg ((interval 1 2) (transformed q1 4 j))) = true := by decide
theorem super1_5 : ((List.range 2).map (· + 5)).all (fun j => nonneg ((interval 1 2) (transformed q1 5 j))) = true := by decide
theorem super1_6 : ((List.range 1).map (· + 6)).all (fun j => nonneg ((interval 1 2) (transformed q1 6 j))) = true := by decide
theorem super2_0 : ((List.range 10).map (· + 0)).all (fun j => nonneg ((interval 2 6) (transformed q2 0 j))) = true := by decide
theorem super2_1 : ((List.range 9).map (· + 1)).all (fun j => nonneg ((interval 2 6) (transformed q2 1 j))) = true := by decide
theorem super2_2 : ((List.range 8).map (· + 2)).all (fun j => nonneg ((interval 2 6) (transformed q2 2 j))) = true := by decide
theorem super2_3 : ((List.range 7).map (· + 3)).all (fun j => nonneg ((interval 2 6) (transformed q2 3 j))) = true := by decide
theorem super2_4 : ((List.range 6).map (· + 4)).all (fun j => nonneg ((interval 2 6) (transformed q2 4 j))) = true := by decide
theorem super2_5 : ((List.range 5).map (· + 5)).all (fun j => nonneg ((interval 2 6) (transformed q2 5 j))) = true := by decide
theorem super2_6 : ((List.range 4).map (· + 6)).all (fun j => nonneg ((interval 2 6) (transformed q2 6 j))) = true := by decide
theorem super2_7 : ((List.range 3).map (· + 7)).all (fun j => nonneg ((interval 2 6) (transformed q2 7 j))) = true := by decide
theorem super2_8 : ((List.range 2).map (· + 8)).all (fun j => nonneg ((interval 2 6) (transformed q2 8 j))) = true := by decide
theorem super2_9 : ((List.range 1).map (· + 9)).all (fun j => nonneg ((interval 2 6) (transformed q2 9 j))) = true := by decide
theorem super3_0 : ((List.range 10).map (· + 0)).all (fun j => nonneg ((fun p => compose p [6,1]) (transformed q3 0 j))) = true := by decide
theorem super3_1 : ((List.range 9).map (· + 1)).all (fun j => nonneg ((fun p => compose p [6,1]) (transformed q3 1 j))) = true := by decide
theorem super3_2 : ((List.range 8).map (· + 2)).all (fun j => nonneg ((fun p => compose p [6,1]) (transformed q3 2 j))) = true := by decide
theorem super3_3 : ((List.range 7).map (· + 3)).all (fun j => nonneg ((fun p => compose p [6,1]) (transformed q3 3 j))) = true := by decide
theorem super3_4 : ((List.range 6).map (· + 4)).all (fun j => nonneg ((fun p => compose p [6,1]) (transformed q3 4 j))) = true := by decide
theorem super3_5 : ((List.range 5).map (· + 5)).all (fun j => nonneg ((fun p => compose p [6,1]) (transformed q3 5 j))) = true := by decide
theorem super3_6 : ((List.range 4).map (· + 6)).all (fun j => nonneg ((fun p => compose p [6,1]) (transformed q3 6 j))) = true := by decide
theorem super3_7 : ((List.range 3).map (· + 7)).all (fun j => nonneg ((fun p => compose p [6,1]) (transformed q3 7 j))) = true := by decide
theorem super3_8 : ((List.range 2).map (· + 8)).all (fun j => nonneg ((fun p => compose p [6,1]) (transformed q3 8 j))) = true := by decide
theorem super3_9 : ((List.range 1).map (· + 9)).all (fun j => nonneg ((fun p => compose p [6,1]) (transformed q3 9 j))) = true := by decide

#print axioms t14
#print axioms base5_5
#print axioms den1
#print axioms den2a
#print axioms den2b
#print axioms den3
#print axioms num1
#print axioms num2
#print axioms num3
#print axioms super1_0
#print axioms super2_0
#print axioms super3_0
end PathSquareCertificates
