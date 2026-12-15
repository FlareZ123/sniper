import Lean

/-!
Finite exact-depth certificates for the four depth-three primes in
arXiv:2612.16423, Conjecture 6.8 / Section 6.5.

The quotient-ring arithmetic and Lucas ladder are evaluated by Lean's kernel.
The link between five iterations of F_p^p and the canonical lift is Lemma 4.13
of the paper; this file formalizes the finite arithmetic, not that general
p-adic lemma or the infinitude/finiteness conjectures.
-/

abbrev Quad := Nat × Nat

def qAdd (u v : Quad) (m : Nat) : Quad :=
  ((u.1 + v.1) % m, (u.2 + v.2) % m)

def qNeg (u : Quad) (m : Nat) : Quad :=
  ((m - u.1 % m) % m, (m - u.2 % m) % m)

def qSub (u v : Quad) (m : Nat) : Quad := qAdd u (qNeg v m) m

/-- Multiplication in (Z/mZ)[X]/(X^2+d). -/
def qMul (u v : Quad) (m d : Nat) : Quad :=
  ((u.1 * v.1 + m - (d * u.2 * v.2) % m) % m,
   (u.1 * v.2 + u.2 * v.1) % m)

/-- Binary Lucas pair (V_n(t), V_(n+1)(t)) in the quadratic quotient. -/
def lucasPair (n : Nat) (t : Quad) (m d : Nat) : Quad × Quad :=
  if h : n < 2 then
    if n = 0 then ((2 % m, 0), t)
    else (t, qSub (qMul t t m d) (2 % m, 0) m)
  else
    let (a, b) := lucasPair (n / 2) t m d
    let two := (2 % m, 0)
    let even := qSub (qMul a a m d) two m
    let odd := qSub (qMul a b m d) t m
    let next := qSub (qMul b b m d) two m
    if n % 2 = 0 then (even, odd) else (odd, next)
termination_by n
decreasing_by omega

def lucasV (n : Nat) (t : Quad) (m d : Nat) : Quad :=
  (lucasPair n t m d).1

/-- F_p(x)=2-V_p(2-x), acting on the chosen quadratic quotient. -/
def fP (p m d : Nat) (x : Quad) : Quad :=
  qSub (2 % m, 0) (lucasV p (qSub (2 % m, 0) x m) m d) m

def iterateF (p m d : Nat) : Nat → Quad → Quad
  | 0, x => x
  | n + 1, x => iterateF p m d n (fP p m d x)

/-- Five blocks of p iterations give the canonical lift modulo p^6
    by Lemma 4.13 of the source paper. -/
def canonicalLift (p d : Nat) (x : Quad) : Quad :=
  iterateF p (p ^ 6) d (5 * p) x

def exactDepthThree (p d : Nat) (x : Quad) : Bool :=
  let m := p ^ 6
  let contact := qAdd (canonicalLift p d x)
    (canonicalLift p d (qNeg x m)) m
  let p3 := p ^ 3
  let p4 := p ^ 4
  contact.1 % p3 == 0 && contact.2 % p3 == 0 &&
    !(contact.1 % p4 == 0 && contact.2 % p4 == 0)

example : exactDepthThree 41 0 (20, 0) = true := by native_decide
example : exactDepthThree 61 26 (0, 1) = true := by native_decide
example : exactDepthThree 101 0 (31, 0) = true := by native_decide
example : exactDepthThree 39103 0 (12100, 0) = true := by native_decide

/-- Euler-criterion witness that -26 is a nonsquare modulo 61. -/
example : 35 ^ 30 % 61 = 60 := by decide
