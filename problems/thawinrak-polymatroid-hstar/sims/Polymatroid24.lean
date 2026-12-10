import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Polymatroid24

-- Row k -> binom(n+k,n), 0 <= k <= m.
def multiRow (n m : Nat) : Array Nat := Id.run do
  let mut a := #[1]
  for i in [1:m+1] do
    a := a.push (a[a.size-1]! * (n+i) / i)
  return a

def sizes : Array Nat := #[3,561,600]
def dim : Nat := sizes.foldl (· + ·) 0

def latticeCounts : Array Int := Id.run do
  let n := dim
  let tot := multiRow n (2*n)
  let rows := sizes.map (fun a => (multiRow (a-1) (2*n), multiRow (n-a) (2*n)))
  let mut ans := #[]
  for t in [0:n+1] do
    let mut bad := 0
    for (u,v) in rows do
      for s in [t+1:2*t+1] do
        bad := bad + u[s]! * v[2*t-s]!
    ans := ans.push ((tot[2*t]! : Int) - (bad : Int))
  return ans

-- Multiply by (1-z)^(n+1), retaining the first n+1 coefficients.
def numerator : Array Int := Id.run do
  let mut a := latticeCounts
  for _ in [0:dim+1] do
    for k in [0:dim] do
      let j := dim-k
      a := a.set! j (a[j]! - a[j-1]!)
  return a

def rev564 : Array Int := (numerator.extract 0 565).reverse

def evalnum (a : Array Int) (p q : Int) : Int := Id.run do
  let mut v := 0
  let mut w := 1
  for k in [0:a.size] do
    v := p*v + a[a.size-1-k]!*w
    w := w*q
  return v

def deriv (a : Array Int) : Array Int := Id.run do
  let mut d := #[]
  for j in [1:a.size] do
    d := d.push ((j : Int)*a[j]!)
  return d

def p : Int := -120341
def q : Int := 79524000

def laguerreNumerator : Int :=
  let a := rev564
  let b := deriv a
  let c := deriv b
  evalnum b p q ^ 2 - evalnum a p q * evalnum c p q

-- The proposition checks the numerator of the Ehrhart series from counts,
-- not an imported table or a floating-point root approximation.
theorem exact_counterexample_certificate :
    dim = 1164 ∧ numerator.size = 1165 ∧ numerator[0]! = 1 ∧
    numerator[564]! > 0 ∧
    (numerator.extract 565 1165).all (· == 0) = true ∧
    laguerreNumerator < 0 := by
  native_decide

#print axioms exact_counterexample_certificate

end Polymatroid24
