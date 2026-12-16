import Std

namespace MixedDoubleExtra35

def ind (b : Bool) : Int := if b then 1 else 0

def row (y x : Nat) : Int :=
  ind (y == 14*x % 67) - 2*ind (y == 13*x % 67)
    - ind (y == (13*x+1) % 67) + ind (y == 12*x % 67)
    + 2*ind (y == (12*x+1) % 67) - ind (y == (11*x+1) % 67)

def rowSum (ys : List Nat) (x : Nat) : Int :=
  (ys.map (fun y => row y x)).sum

def signed (pos neg : List Nat) (x : Nat) : Int :=
  ind (pos.contains x) - ind (neg.contains x)

def ys1 : List Nat := [4,15,20]
def ys2 : List Nat := [6,11,22]
def p1 : List Nat := [11,18,24,25,29,45]
def n1 : List Nat := [20,26,32,49,50,53]
def p2 : List Nat := [10,13,34,40,59,63]
def n2 : List Nat := [7,8,21,37,42,48]

theorem rows_one : ∀ x : Fin 67, rowSum ys1 x.val = signed p1 n1 x.val := by decide

theorem rows_two : ∀ x : Fin 67, rowSum ys2 x.val = signed p2 n2 x.val := by decide

theorem supports :
    (p1 ++ n1 ++ p2 ++ n2).Nodup ∧
    (p1 ++ n1 ++ p2 ++ n2).all (fun x => 1 < x && x < 67) = true ∧
    p1.length = 6 ∧ n1.length = 6 ∧ p2.length = 6 ∧ n2.length = 6 := by decide

theorem affine_balance :
    ys1.length = ys2.length ∧ ys1.sum % 67 = ys2.sum % 67 ∧
    (p1 ++ n2).sum % 67 = (n1 ++ p2).sum % 67 := by decide

theorem padding :
    (p1 ++ n2).length = 12 ∧ (n1 ++ p2).length = 12 ∧
    12 ≤ 14 ∧ 12 ≤ 70 - 14 := by decide

theorem order_three : 29*12 % 67 = 13 ∧ 29^3 % 67 = 1 ∧ 29 % 67 ≠ 1 := by decide

#print axioms rows_one
#print axioms rows_two
#print axioms supports
#print axioms affine_balance
#print axioms padding
#print axioms order_three
end MixedDoubleExtra35
