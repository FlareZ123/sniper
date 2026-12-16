import Std

namespace SteinerTail127

theorem paritySeed (q W x : Nat) (hq : q % 2 = 1)
    (hl : q <= x) (hu : x <= W) :
    (x % 2 = 0 ∧ x <= W) ∨
    (∃ y : Nat, y % 2 = 0 ∧ y <= W ∧ x = q+y) := by
  by_cases he : x % 2 = 0
  · exact Or.inl ⟨he, hu⟩
  · exact Or.inr ⟨x-q, by omega, by omega, by omega⟩

theorem extendInterval (L w x : Nat) (hw : w <= L+1)
    (hx : x <= L+w) : x <= L ∨ ∃ y : Nat, y <= L ∧ x = w+y := by
  by_cases h : x <= L
  · exact Or.inl h
  · exact Or.inr ⟨x-w, by omega, by omega⟩

theorem doubleStep (L w v : Nat) (hw : w <= L+1) (hv : v <= 2*w) :
    v <= L+w+1 := by omega

variable {R : Type} [Lean.Grind.CommRing R]

def f12 (n a : R) : R := (a-1)*(n-a-1)*(a*a-n*a+2*n*n-10*n+12)

def binom3six (x : R) : R := x*(x-1)*(x-2)
def binom4twentyfour (x : R) : R := x*(x-1)*(x-2)*(x-3)

theorem surplusIdentity (n a : R) :
    2*f12 n a = binom4twentyfour n - binom4twentyfour a -
      binom4twentyfour (n-a) - 4*binom3six (n-1) := by
  simp [f12, binom4twentyfour, binom3six]
  grind

theorem firstDifference (n a : R) :
    f12 n (a+1) - f12 n a =
      2*(binom3six (n-a-1)-binom3six a) := by
  simp [f12, binom3six]
  grind

theorem thirdDifference (n a : R) :
    f12 n (a+3)-3*f12 n (a+2)+3*f12 n (a+1)-f12 n a =
      12*(n-2*a-3) := by
  simp [f12]
  grind

theorem fourthDifference (n a : R) :
    f12 n (a+4)-4*f12 n (a+3)+6*f12 n (a+2)-4*f12 n (a+1)+f12 n a = -24 := by
  simp [f12]
  grind

end SteinerTail127

#print axioms SteinerTail127.paritySeed
#print axioms SteinerTail127.extendInterval
#print axioms SteinerTail127.doubleStep
#print axioms SteinerTail127.surplusIdentity
#print axioms SteinerTail127.firstDifference
#print axioms SteinerTail127.thirdDifference
#print axioms SteinerTail127.fourthDifference
