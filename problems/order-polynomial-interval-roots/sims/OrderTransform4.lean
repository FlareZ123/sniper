import Std

namespace OrderTransform4

-- Pascal recursion, with integer values for convenient signed algebra.
def binom : Nat -> Nat -> Int
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, k + 1 => binom n k + binom n (k+1)

theorem binom_zero_of_lt (n k : Nat) (h : n < k) : binom n k = 0 := by
  induction n generalizing k with
  | zero => cases k with
    | zero => omega
    | succ k => rfl
  | succ n ih => cases k with
    | zero => omega
    | succ k =>
      change binom n k + binom n (k+1) = 0
      rw [ih k (by omega), ih (k+1) (by omega)]
      rfl

def B (L r t : Nat) : Int := binom (t+L) (L+r+1)
def W (L r t : Nat) : Int := binom (t+L) (L+r)
def nabla (g : Int -> Int) (t : Int) : Int := g t - g (t-1)

-- t is the number of terms, so the summation index is j=1,...,t.
def weightedSum (L r : Nat) (g : Int -> Int) : Nat -> Int
  | 0 => 0
  | t+1 => weightedSum L r g t + W L r t * g (Int.ofNat (t+1))

theorem B_zero (L r : Nat) : B L r 0 = 0 := by
  unfold B
  apply binom_zero_of_lt
  omega

theorem B_succ (L r t : Nat) : B L r (t+1) = B L r t + W L r t := by
  unfold B W
  rw [show t+1+L = (t+L)+1 by omega]
  change binom (t+L) (L+r) + binom (t+L) (L+r+1) = _
  exact Int.add_comm _ _

theorem W_next (L r t : Nat) : W L (r+1) t = B L r t := rfl

-- One exact Abel summation step, for an arbitrary integer-valued function.
theorem abel (L r t : Nat) (g : Int -> Int) :
    weightedSum L r g t = B L r t * g (Int.ofNat t) - weightedSum L (r+1) (nabla g) t := by
  induction t with
  | zero => simp [weightedSum, B_zero]
  | succ t ih =>
    rw [weightedSum, weightedSum, ih, B_succ, W_next]
    have he : Int.ofNat (t+1) - 1 = Int.ofNat t := by simp
    simp only [nabla, he, Int.add_mul, Int.mul_sub]
    omega

-- The first d terms of the alternating finite-difference expression.
def expansion (L : Nat) : Nat -> (Int -> Int) -> Nat -> Nat -> Int
  | _, _, 0, _ => 0
  | r, g, d+1, t => B L r t * g (Int.ofNat t) - expansion L (r+1) (nabla g) d t

def differences : Nat -> (Int -> Int) -> (Int -> Int)
  | 0, g => g
  | d+1, g => differences d (nabla g)

theorem exactExpansion (L r d t : Nat) (g : Int -> Int)
    (hz : forall j : Int, differences d g j = 0) :
    weightedSum L r g t = expansion L r g d t := by
  induction d generalizing r g with
  | zero =>
    have hg : forall j : Int, g j = 0 := hz
    induction t with
    | zero => rfl
    | succ t ih => simp [weightedSum, expansion, hg, ih]
  | succ d ih =>
    rw [abel, expansion]
    rw [ih (r+1) (nabla g) hz]

#print axioms binom_zero_of_lt
#print axioms B_succ
#print axioms abel
#print axioms exactExpansion

-- A second implementation of the exact 1022-vertex certificate, using
-- integer coefficient lists (ascending powers) and no floating point.
abbrev Poly := List Int

def padd : Poly -> Poly -> Poly
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::padd p q

def pscale (a : Int) (p : Poly) : Poly := p.map (a * .)
def pmul : Poly -> Poly -> Poly
  | [], _ => []
  | a::p, q => padd (pscale a q) (0 :: pmul p q)

def pshiftMinus : Poly -> Poly
  | [] => []
  | a::p => padd [a] (pmul [-1,1] (pshiftMinus p))

def pdiff (p : Poly) : Poly := padd p (pscale (-1) (pshiftMinus p))
def trim (p : Poly) : Poly := ((p.reverse).dropWhile (· == 0)).reverse

def p4 : Poly := [0,-1,0,10,15,6] -- 30 times sum j^4
def p5 : Poly := [0,0,-1,0,5,6,2] -- 12 times sum j^5
def p9 : Poly := [0,0,-3,0,10,0,-14,0,15,10,2] -- 20 times sum j^9

theorem powerSum4 : trim (pdiff p4) = [0,0,0,0,30] := by decide +kernel
theorem powerSum5 : trim (pdiff p5) = [0,0,0,0,0,12] := by decide +kernel
theorem powerSum9 : trim (pdiff p9) = [0,0,0,0,0,0,0,0,0,20] := by decide +kernel

def f : Poly := pmul p4 (pmul p5 p9)

-- Loop carries the numerator N_r, factor Q_r = prod (ell-t), and
-- r-th backward difference. N_r = (L+r+1)*N_(r-1) + Q_r*Delta^r f.
def nextNum (L r : Nat) (s : Poly × Poly × Poly) : Poly × Poly × Poly :=
  let q := pmul s.2.1 [Int.ofNat r,-1]
  let g := trim (pdiff s.2.2)
  (trim (padd (pscale (Int.ofNat (L+r+1)) s.1) (pmul q g)), q, g)

def numerator (L d : Nat) (p : Poly) : Poly :=
  ((List.range d).foldl (fun s r => nextNum L (r+1) s) (p,[1],p)).1

def cert : Poly := numerator 1000 21 f

-- b^d p(a/b), with b>0 in each tested evaluation.
def evalScaled (p : Poly) (d : Nat) (a b : Int) : Int :=
  ((List.range (d+1)).map fun i => p[i]! * a^i * b^(d-i)).sum

-- p(x/(1+x))*(1+x)^d, avoiding exponential Pascal recursion.
def ppow (p : Poly) : Nat -> Poly
  | 0 => [1]
  | n+1 => pmul p (ppow p n)

def mobius (p : Poly) (d : Nat) : Poly :=
  (List.range (d+1)).foldl (fun s i => padd s (List.replicate i 0 ++
    pscale p[i]! (ppow [1,1] (d-i)))) []

def sgns (p : Poly) : List Bool := p.filterMap (fun x =>
  if x < 0 then some false else if x > 0 then some true else none)
def variations : List Bool -> Nat
  | [] => 0
  | [_] => 0
  | a::b::s => (if a == b then 0 else 1) + variations (b::s)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exactThreeCertificate :
  cert.length = 22 ∧
  evalScaled cert 21 0 1 < 0 ∧
  evalScaled cert 21 19 100 > 0 ∧
  evalScaled cert 21 53 100 < 0 ∧
  evalScaled cert 21 62 100 > 0 ∧
  evalScaled cert 21 1 1 > 0 ∧
  variations (sgns (mobius cert 21)) = 3 := by decide +kernel

#print axioms powerSum4
#print axioms powerSum5
#print axioms powerSum9
#print axioms exactThreeCertificate
end OrderTransform4
