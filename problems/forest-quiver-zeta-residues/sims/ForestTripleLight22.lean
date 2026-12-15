import Std
namespace ForestTripleLight22
theorem outerShort (d : Nat) (hd : 1 <= d) (hd' : d <= 60) :
    3 * d - 1 < 242 - d := by omega
def exp (d c j s : Int) : Int := 1089 * (1-s) + (847+d)*j-c
theorem reflection (d c j s : Int) :
    exp d c j s + exp d (3*d-c) (3-j) (1-s) = 3630 := by
  simp only [exp, Int.mul_sub, Int.add_mul]
  omega
theorem reflectionMod (d c j s : Int) :
    (exp d c j s + exp d (3*d-c) (3-j) (1-s)) % 2420 = 1210 := by
  rw [reflection]
  decide
theorem diagonalNoCross (m q c c' j j' : Nat)
    (hc : c <= m) (hc' : m <= c') (hj : q < j) (hj' : j' <= q)
    (mono : c <= c' -> j <= j') : False := by
  have hcc : c <= c' := by omega
  have h := mono hcc
  omega
theorem widthChord (d c j : Int) (_hd : 0 <= d) (hc : 0 <= c)
    (hc' : c <= 3*d) (hj : 0 <= j) (hj' : j <= 3) :
    3*(c-j*d) <= 3*c+j*(3*d-2*c) ∧
    -3*(c-j*d) <= 3*c+j*(3*d-2*c) := by
  have h : j=0 ∨ j=1 ∨ j=2 ∨ j=3 := by omega
  rcases h with h | h | h | h <;> subst j <;> simp only [Int.zero_mul, Int.one_mul, Int.mul_sub] <;> omega
theorem smallWidth (d : Nat) (hd : d <= 5) : 3*d*(3*d-1) < 220 := by
  have h : d=0 ∨ d=1 ∨ d=2 ∨ d=3 ∨ d=4 ∨ d=5 := by omega
  rcases h with h | h | h | h | h | h <;> subst d <;> decide
theorem scalarValues :
    (18*(42-16)) % 41 = (1+16) % 41 ∧
    (13*(42-8)) % 41 = (41-(1+8)) % 41 ∧
    (19*(42-5)) % 41 = (1+5) % 41 ∧
    (16*(42-23)) % 41 = (41-(1+23)) % 41 := by decide
theorem scalarNoMinusOne (a b : Nat)
    (ha : a=1 ∨ a=18 ∨ a=13) (hb : b=1 ∨ b=19 ∨ b=16) :
    (a*b)%41 ≠ 40 := by
  rcases ha with h | h | h <;> subst a <;>
    rcases hb with h | h | h <;> subst b <;> decide
theorem atMostOneZero (d : Int) (hd : d <= 60) : 2*(242-d)>363 := by omega
theorem coarseResidual (d A c : Int) (hA : A=242-d)
    (h : A+121+c=363) : c=d := by omega
theorem tieAB (a b c d y z : Int) (h1 : a=b-z) (h2 : a<=c-y) (h3 : a<=d-y-z) :
    z=b-a ∧ y<=c-a ∧ y<=d-b := by omega
theorem tieAC (a b c d y z : Int) (h1 : a=c-y) (h2 : a<=b-z) (h3 : a<=d-y-z) :
    y=c-a ∧ z<=b-a ∧ z<=d-c := by omega
theorem tieAD (a b c d y z : Int) (h1 : a=d-y-z) (h2 : a<=b-z) (h3 : a<=c-y) :
    y+z=d-a ∧ y<=c-a ∧ z<=b-a := by omega
theorem tieBC (a b c d y z : Int) (h1 : b-z=c-y) (h2 : b-z<=a) (h3 : b-z<=d-y-z) :
    z=y+(b-c) ∧ z>=b-a ∧ y<=d-b := by omega
theorem tieBD (a b c d y z : Int) (h1 : b-z=d-y-z) (h2 : b-z<=a) (h3 : b-z<=c-y) :
    y=d-b ∧ z>=b-a ∧ z>=b-c+y := by omega
theorem tieCD (a b c d y z : Int) (h1 : c-y=d-y-z) (h2 : c-y<=a) (h3 : c-y<=b-z) :
    z=d-c ∧ y>=c-a ∧ y>=c-b+z := by omega
end ForestTripleLight22
#print axioms ForestTripleLight22.reflection
#print axioms ForestTripleLight22.widthChord
#print axioms ForestTripleLight22.scalarNoMinusOne
#print axioms ForestTripleLight22.tieBC
