import Std
set_option maxHeartbeats 0

-- All arithmetic layer-count exclusions; Pollard, Cauchy-Davenport and
-- finite-set/linear-algebra bridges are proved in the accompanying text.
theorem fiveSeven (p : Nat) (hp : p >= 17)
    (h : 3 + 3*11 + min p 21 <= 49) : False := by omega

theorem fiveSupport (D : Nat) (hD : 11 <= D) (h : 3 + 3*D <= 36) : D=11 := by omega

theorem sixSupport (D : Nat) (hD : 13 <= D) (ho : D % 2 = 1)
    (h : 4+4*D <= 64) : D=13 ∨ D=15 := by omega

theorem sixFifteen (p : Nat) (hp : p >= 19)
    (h : 4+4*15+min p 29 <= 81) : False := by omega

theorem sixTen (p : Nat) (hp : p >= 23)
    (h : 4+4*13+2*min p 25 <= 100) : False := by omega

theorem degreeSixHighRow (m : Nat) (_hm : m=6 ∨ m=7) (bad : Nat)
    (hb : bad >= 4) (active : Nat) (ha : active+bad<=7) : m-active>=m-3 := by omega

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

theorem binomialCaps : choose 10 5=252 ∧ choose 11 5=462 := by decide

theorem generalLayerIdentity (h j : Int) :
    h*j+(h+2)*h*j*(j-1)-(h*j)^2=h*j*(2*j-h-1) := by grind

#print axioms fiveSeven
#print axioms fiveSupport
#print axioms sixSupport
#print axioms sixFifteen
#print axioms sixTen
#print axioms degreeSixHighRow
#print axioms binomialCaps
#print axioms generalLayerIdentity
