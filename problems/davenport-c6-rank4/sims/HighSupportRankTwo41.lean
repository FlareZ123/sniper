import Lean
open Lean.Grind

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace HighSupportRankTwo41

-- Support flags: 1 = a-axis, 2 = b-axis, 3 = mixed.
def hasA (s : Nat) : Bool := s == 1 || s == 3
def hasB (s : Nat) : Bool := s == 2 || s == 3
def triplePossible (i j k : Nat) : Bool :=
  (hasA i && hasA j && hasA k) == (hasB i && hasB j && hasB k)
def rowPossible (a b c d : Nat) : Bool :=
  triplePossible a b c && triplePossible a b d && triplePossible a c d && triplePossible b c d

def countFlag (f : Nat) (xs : List Nat) : Nat := (xs.filter (· == f)).length

theorem fourNonzeroRow :
  ([1,2,3].all fun a => [1,2,3].all fun b => [1,2,3].all fun c =>
   [1,2,3].all fun d => !rowPossible a b c d ||
   (a == 3 && b == 3 && c == 3 && d == 3) ||
   (countFlag 1 [a,b,c,d] == 2 && countFlag 2 [a,b,c,d] == 2)) = true := by decide

def H : List Nat := [0,1,2,3]
def dirs : List Nat := [1,2,3]
def coset (i d : Nat) : List Nat := [i, i ^^^ d]
def sums (xs ys : List Nat) : List Nat := xs.flatMap fun i => ys.map fun j => i ^^^ j

def sameSet (xs ys : List Nat) : Bool :=
  H.all fun i => xs.contains i == ys.contains i

theorem distinctDirectionsCover :
  (dirs.all fun d => dirs.all fun e => H.all fun a => H.all fun b =>
    d == e || sameSet (sums (coset a d) (coset b e)) H) = true := by decide

theorem equalDirectionsComplement :
  (dirs.all fun d => H.all fun a => H.all fun b => H.all fun c => H.all fun e =>
    (coset a d).contains c || (coset b d).contains e ||
    sameSet (sums (coset a d) (coset b d)) (sums (coset c d) (coset e d))) = true := by decide

theorem threeSplitRows :
  (dirs.all fun d => H.all fun a => H.all fun b => H.all fun c =>
    H.all fun a' => H.all fun b' => H.all fun c' =>
    (coset a d).contains a' || (coset b d).contains b' || (coset c d).contains c' ||
    (sums (sums (coset a d) (coset b d)) (coset c d)).contains 0 ||
    (sums (sums (coset a' d) (coset b' d)) (coset c' d)).contains 0) = true := by decide

theorem threeIndicesCoverBoth :
  (dirs.all fun d => H.all fun a => H.all fun b => H.all fun x =>
    (H.filter (· != x)).any (fun i => (coset a d).contains (i ^^^ b))) = true := by decide

variable {R : Type} [CommRing R]

theorem tripleRatios (a b c d : R)
    (h1 : a*b*c = -1) (h2 : a*b*d = -1)
    (h3 : a*c*d = -1) (h4 : b*c*d = -1) : a = b ∧ b = c ∧ c = d := by
  have h12 : d*(a*b*c) = c*(a*b*d) := by grind
  have h13 : d*(a*b*c) = b*(a*c*d) := by grind
  have h14 : d*(a*b*c) = a*(b*c*d) := by grind
  grind

theorem distinctRootCoefficient (a b : R) (h : a*a*a = -1)
    (hz : 1 + a*a*b = 0) : a = b := by
  have hh : a*(1+a*a*b) = a + (a*a*a)*b := by grind
  grind

theorem pairedMagnitudes (a b x y u : R) (hu : a*u = 1)
    (h1 : a*x+b*y=0) (h2 : a*y+b*x=0) : x*x=y*y := by
  have h : (a*x+b*y)*x-(a*y+b*x)*y = a*(x*x-y*y) := by grind
  have h0 : a*(x*x-y*y)=0 := by grind
  have h3 : u*(a*(x*x-y*y))=(a*u)*(x*x-y*y) := by grind
  grind

theorem sameRatioSquares (a b c r u : R) (hr : r*r = 1) (hb : b = r*c)
    (ha : a = r*b) (hc : a = r*c) (hu : c*u = 1) : a=b ∧ b=c := by
  have h : (r-1)*c=0 := by grind
  have h1 : u*((r-1)*c)=(r-1)*(c*u) := by grind
  grind

theorem singularRowRatios (a b c d u : R) (hu : 3*u = 1)
    (h1 : a+b+c=0) (h2 : a+b+d=0)
    (h3 : a+c+d=0) (h4 : b+c+d=0) : a=0 ∧ b=0 ∧ c=0 ∧ d=0 := by
  have ha : a=b := by grind
  have hb : b=c := by grind
  have hc : c=d := by grind
  have hz : 3*a=0 := by grind
  have h : u*(3*a)=(3*u)*a := by grind
  rw [hz, hu] at h
  grind

#print axioms fourNonzeroRow
#print axioms distinctDirectionsCover
#print axioms equalDirectionsComplement
#print axioms threeSplitRows
#print axioms threeIndicesCoverBoth
#print axioms tripleRatios
#print axioms distinctRootCoefficient
#print axioms pairedMagnitudes
#print axioms sameRatioSquares
#print axioms singularRowRatios
end HighSupportRankTwo41
