import Std
namespace AdjacentMoments2

-- Pascal recurrence, returning binomial coefficient n choose k (zero outside).
def pascal (n : Nat) : List Nat :=
  (List.range n).foldl (fun row _ => List.zipWith (·+·) (0::row) (row++[0])) [1]

def choose (n k : Nat) : Nat := (pascal n)[k]?.getD 0

-- Alternating finite difference in the two scalar moment recurrences.
def residue (p D step r k lim : Nat) : Int :=
  ((List.range (lim+1)).map fun l =>
    (-1 : Int)^l * (choose D l : Int) * ((r-step*l : Nat) : Int)^(k-1)).sum % (p:Int)

def mu (m r q p k : Nat) : Int := residue p (m/q) q r k (r/q)
def lam (m r p k : Nat) : Int := residue p (m-p) 1 r k (m-p)

def primeTest (p : Nat) : Bool :=
  p≥2 && (List.range' 2 (p-2)).all (fun d => p%d != 0)

-- Everything checked here is a necessary arithmetic hypothesis of the
-- mixed/ordinary moment lemma, not an assumption that such a basis exists.
def condition (m r q p : Nat) : Bool :=
  let M := m/q
  let j := m-p
  let K := M+j-1
  let N := choose m r
  primeTest p && primeTest q && p != q &&
  (m%q == 0) && (r%q != 0) && (q%p != 0) &&
  (N%q == 0) && (N%p == 0) && (N%(p*p) != 0) &&
  (r<p) && (p≤m) && (j<r) && (M<p) && (K<p-1) &&
  (List.range' 1 M).all (fun k => mu m r q p k != 0) &&
  (List.range' (j+1) (K-j)).all (fun k => lam m r p k != 0)

theorem residual7 : condition 7 3 7 5 = true := by decide
theorem residual15 : condition 15 7 5 13 = true := by decide
theorem residual63 : condition 63 31 3 43 = true := by decide

-- Exact values aid an independent replay and avoid any ambiguous sign convention.
theorem mu63 : (List.range' 1 21).map (mu 63 31 3 43) =
  [28,29,3,24,37,30,21,31,38,35,40,8,20,6,36,42,21,4,15,19,22] := by decide
theorem lambda63 : (List.range' 21 20).map (lam 63 31 43) =
  [2,22,4,1,41,21,36,9,10,24,30,29,15,36,35,41,15,36,33,19] := by decide

#print axioms residual7
#print axioms residual15
#print axioms residual63
#print axioms mu63
#print axioms lambda63
end AdjacentMoments2
