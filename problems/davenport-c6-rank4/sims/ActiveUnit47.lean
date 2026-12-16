import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option linter.unusedVariables false
set_option maxRecDepth 8192
namespace ActiveUnit47

/-- A 3 by 3 matrix in row-major order. -/
structure Mat (K : Type) where
  x00 : K
  x01 : K
  x02 : K
  x10 : K
  x11 : K
  x12 : K
  x20 : K
  x21 : K
  x22 : K

variable {K : Type} [CommRing K]

def Mat.add (x y : Mat K) : Mat K :=
  ⟨x.x00+y.x00,x.x01+y.x01,x.x02+y.x02,
   x.x10+y.x10,x.x11+y.x11,x.x12+y.x12,
   x.x20+y.x20,x.x21+y.x21,x.x22+y.x22⟩

def Mat.transpose (x : Mat K) : Mat K :=
  ⟨x.x00,x.x10,x.x20,x.x01,x.x11,x.x21,x.x02,x.x12,x.x22⟩

def Mat.mul (x y : Mat K) : Mat K :=
  ⟨x.x00*y.x00+x.x01*y.x10+x.x02*y.x20,
   x.x00*y.x01+x.x01*y.x11+x.x02*y.x21,
   x.x00*y.x02+x.x01*y.x12+x.x02*y.x22,
   x.x10*y.x00+x.x11*y.x10+x.x12*y.x20,
   x.x10*y.x01+x.x11*y.x11+x.x12*y.x21,
   x.x10*y.x02+x.x11*y.x12+x.x12*y.x22,
   x.x20*y.x00+x.x21*y.x10+x.x22*y.x20,
   x.x20*y.x01+x.x21*y.x11+x.x22*y.x21,
   x.x20*y.x02+x.x21*y.x12+x.x22*y.x22⟩

-- Rows A0,A1,A2; columns C1,C2,C3; singleton B_j.
-- B0=B1+B2; C0=C1+C2+C3; A3=0.  k=1.
def f1 (p r a e : K) : Mat K :=
  ⟨0,p,-p+a-e,a,p-a,-p,-e,a-1,0⟩
def f2 (p r a e : K) : Mat K :=
  ⟨r,0,e-r+1-a,-a,e,0,a+r-1,1-a,-r⟩
def f3 (p r a e : K) : Mat K :=
  ⟨a-e,e+1-a,0,-e-1+a,0,e+1-a,0,e-a,a-e⟩

-- U expresses the A basis in C coordinates; V expresses C in A.
def gramA (f u : Mat K) : Mat K := f.mul u
def gramC (f v : Mat K) : Mat K := v.transpose.mul f

def qa (t : Nat) (h : Mat K) : K :=
  h.x00 + (if t=1 then h.x11 else -h.x11) + (if t=2 then h.x22 else -h.x22)
def da (t : Nat) (h : Mat K) : K :=
  if t=1 then h.x01 else if t=2 then h.x02 else -h.x12

def qc (t : Nat) (g : Mat K) : K :=
  g.x00+g.x01+g.x02+g.x10+g.x11+g.x12+g.x20+g.x21+g.x22
  + (if t=1 then g.x00 else -g.x00)
  + (if t=2 then g.x11 else -g.x11)
  + (if t=3 then g.x22 else -g.x22)
def dc (t : Nat) (g : Mat K) : K :=
  if t=1 then g.x00+g.x10+g.x20-g.x12
  else if t=2 then g.x01+g.x11+g.x21-g.x02
  else g.x02+g.x12+g.x22-g.x01

-- All 42 necessary equations: six per nonzero B singleton for
-- symmetry, then Q,D for t=1,2,3 and j=0,1,2,3 in this order.
def eqs (p r a e : K) (u v : Mat K) : List K :=
  let fs1 := f1 p r a e
  let fs2 := f2 p r a e
  let fs3 := f3 p r a e
  let fs0 := fs1.add fs2
  let h0 := gramA fs0 u
  let h1 := gramA fs1 u
  let h2 := gramA fs2 u
  let h3 := gramA fs3 u
  let g0 := gramC fs0 v
  let g1 := gramC fs1 v
  let g2 := gramC fs2 v
  let g3 := gramC fs3 v
  [
  h1.x01-h1.x10,
  g1.x01-g1.x10,
  h1.x02-h1.x20,
  g1.x02-g1.x20,
  h1.x12-h1.x21,
  g1.x12-g1.x21,
  h2.x01-h2.x10,
  g2.x01-g2.x10,
  h2.x02-h2.x20,
  g2.x02-g2.x20,
  h2.x12-h2.x21,
  g2.x12-g2.x21,
  h3.x01-h3.x10,
  g3.x01-g3.x10,
  h3.x02-h3.x20,
  g3.x02-g3.x20,
  h3.x12-h3.x21,
  g3.x12-g3.x21,
  qa 1 h0 + qc 1 g0 - 2,
  da 1 h0 - dc 1 g1,
  qa 1 h1 + qc 1 g1,
  da 1 h1 - dc 1 g0,
  qa 1 h2 - qc 1 g2,
  da 1 h2 + dc 1 g3,
  qa 1 h3 - qc 1 g3,
  da 1 h3 + dc 1 g2,
  qa 2 h0 + qc 2 g0 - 2,
  da 2 h0 - dc 2 g2,
  qa 2 h1 - qc 2 g1,
  da 2 h1 + dc 2 g3,
  qa 2 h2 + qc 2 g2,
  da 2 h2 - dc 2 g0,
  qa 2 h3 - qc 2 g3,
  da 2 h3 + dc 2 g1,
  qa 3 h0 + qc 3 g0 - 2,
  da 3 h0 - dc 3 g3,
  qa 3 h1 - qc 3 g1,
  da 3 h1 + dc 3 g2,
  qa 3 h2 - qc 3 g2,
  da 3 h2 + dc 3 g1,
  qa 3 h3 + qc 3 g3,
  da 3 h3 - dc 3 g0]

def dot : List K → List K → K
  | x::xs, y::ys => x*y + dot xs ys
  | _, _ => 0

theorem dot_zero (xs ys : List K) (h : ∀ y ∈ ys, y = 0) : dot xs ys = 0 := by
  induction xs generalizing ys with
  | nil => simp [dot]
  | cons x xs ih =>
    cases ys with
    | nil => simp [dot]
    | cons y ys =>
      have hy : y = 0 := h y (by simp)
      have hz : ∀ z ∈ ys, z = 0 := by intro z hz; exact h z (by simp [hz])
      simp [dot,hy,ih ys hz]
      grind

-- Integer multiplier certificate (denominator cleared).
def weights (p r a e : K) : List K := [
  196*a - 252*e + 32*r - 196,
  -444*a + 724*e + 160*r - 1108,
  164*a - 220*e + 32*r - 798,
  388*a - 444*e - 32*r - 772,
  -12*a - 100*e + 330,
  680*a - 904*e - 128*r - 60,
  -200*a + 256*e + 490,
  -554*a + 778*e + 1056,
  -232*a + 288*e,
  -646*a + 870*e + 1660,
  14*a - 70*e - 16,
  -340*a + 396*e + 670,
  -1252*a + 1308*e,
  4716*a - 4996*e - 128*r - 2600,
  -888*a + 832*e - 32*r + 888,
  3688*a - 3632*e + 32*r - 2228,
  724*a - 836*e - 724,
  742*a - 798*e + 160*r - 780,
  -96*a + 152*e + 468,
  -2640*a + 2584*e - 32*r + 1476,
  124*a - 152*e + 16*r - 496,
  2584*a - 2584*e - 1420,
  97*a - 97*e - 281,
  2822*a - 2878*e + 32*r - 1950,
  -827*a + 855*e + 391,
  2142*a - 2030*e - 346,
  68*a - 124*e - 165,
  484*a - 428*e - 128*r + 1036,
  -62*a + 62*e + 32*r + 335,
  -664*a + 720*e + 64*r - 222,
  -96*a + 124*e + 165,
  -428*a + 428*e + 128*r - 1036,
  -256*a + 228*e - 32*r + 111,
  -112*e + 64*r - 352,
  28*a - 28*e - 319,
  38*a - 38*e - 32*r + 520,
  134*a - 162*e - 16*r - 19,
  -66*a + 10*e - 174,
  -169*a + 197*e + 132,
  56*e + 32*r - 208,
  -5*a + 5*e + 296,
  -12*a + 12*e - 724]

theorem certificate (p r a e : K) (u v : Mat K) :
    dot (weights p r a e) (eqs p r a e u v) = (32 : K) := by
  cases u; cases v
  simp [weights,eqs,dot,gramA,gramC,f1,f2,f3,Mat.add,Mat.mul,Mat.transpose,qa,da,qc,dc]
  grind

theorem impossible (p r a e : K) (u v : Mat K) (h32 : (32 : K) ≠ 0)
    (h : ∀ y ∈ eqs p r a e u v, y = 0) : False := by
  have hz := dot_zero (weights p r a e) (eqs p r a e u v) h
  have hc := certificate p r a e u v
  exact h32 (hc.symm.trans hz)
#print axioms certificate
#print axioms impossible
end ActiveUnit47
