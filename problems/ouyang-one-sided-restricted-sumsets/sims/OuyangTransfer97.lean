import Std

namespace OuyangTransfer97

def choose2 (n : Nat) : Nat := n * (n - 1) / 2

def balanced (s k : Nat) : Nat :=
  k * choose2 (s / k) + (s % k) * (s / k)

def ka (m : Nat) : Nat := choose2 m - 22 * (m - 12)
def kx (m : Nat) : Nat := choose2 (m + 10) - 22 * (m - 2)
def cost (m w : Nat) : Nat := if w <= 1 then 0 else 10 - ka m / (w - 1)
def req (m : Nat) : Nat := balanced (14 * (m - 1)) (m + 10)

theorem pollard_transfer (m w s : Int)
    (h : 2 * (m - 2 - s) <= 2 * m - w) : w <= 2 * s + 4 := by
  omega

theorem support_charge (T K r x m : Int)
    (h1 : T <= 2 * K + 4 * r)
    (h2 : 2 * K + 2 * r * (m - 2) <= x * (x - 1)) :
    2 * r * (m - 4) <= x * (x - 1) - T := by
  simp only [Int.mul_sub] at h2 ⊢
  omega

theorem cost14 : forall w : Fin 14, 6 * (w.val - 5) <= 7 * cost 14 w.val := by decide

theorem cost15 : forall w : Fin 14, 7 * (w.val - 4) <= 9 * cost 15 w.val := by decide

theorem cost16 : forall w : Fin 14, 8 * (w.val - 4) <= 9 * cost 16 w.val := by decide

theorem bound14 : 6 * ((14 - 12) * 91 + 5 * ka 14) + 11 * 7 * kx 14 < 6 * req 14 := by decide

theorem bound15 : 7 * ((15 - 12) * 91 + 4 * ka 15) + 11 * 9 * kx 15 < 7 * req 15 := by decide

theorem bound16 : 8 * ((16 - 12) * 91 + 4 * ka 16) + 11 * 9 * kx 16 < 8 * req 16 := by decide

theorem bound17to24 : forall i : Fin 8,
    let m := 17 + i.val
    (m - 12) * 91 + 13 * ka m < req m := by decide

#print axioms pollard_transfer
#print axioms support_charge
#print axioms cost14
#print axioms cost15
#print axioms cost16
#print axioms bound14
#print axioms bound15
#print axioms bound16
#print axioms bound17to24

end OuyangTransfer97
