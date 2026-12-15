import Std
namespace TraceResidue133
abbrev Bit := Fin 2
abbrev Four := Fin 4

def parity (x : Four) : Bit := Fin.ofNat 2 x.val
def binom2 (x : Four) : Bit := if x.val ≥ 2 then 1 else 0
def neg4 (x : Four) : Four := Fin.ofNat 4 (4-x.val)
def lift2 (x : Bit) : Four := Fin.ofNat 4 (2*x.val)

theorem choose_add : ∀ x y : Four,
    binom2 (x+y) = binom2 x + binom2 y + parity x * parity y := by decide

theorem choose_neg : ∀ x : Four,
    binom2 (neg4 x) = binom2 x + parity x := by decide

theorem parity_add : ∀ x y : Four,
    parity (x+y) = parity x + parity y := by decide

def sum4 : List Four → Four
  | [] => 0
  | x::xs => x + sum4 xs

def sumChoose : List Four → Bit
  | [] => 0
  | x::xs => binom2 x + sumChoose xs

def pairs : List Four → Bit
  | [] => 0
  | x::xs => parity x * parity (sum4 xs) + pairs xs

theorem add_assoc4 : ∀ x y z : Bit, x+y+z = x+z+y := by decide

theorem sum_choose (xs : List Four) :
    binom2 (sum4 xs) = sumChoose xs + pairs xs := by
  induction xs with
  | nil => decide
  | cons x xs ih =>
    simp only [sum4, sumChoose, pairs, choose_add, ih]
    exact (show ∀ a b c d : Bit, a + (b+c) + d = (a+b) + (d+c) from by decide)
      (binom2 x) (sumChoose xs) (pairs xs) (parity x * parity (sum4 xs))

theorem recover_mod4 : ∀ (c R : Four) (eta : Bit),
    parity c = parity R → binom2 c = binom2 (neg4 R) + eta →
    c = neg4 R + lift2 eta := by decide

theorem strip_recover : ∀ (c R : Four) (eta : Bit),
    parity c = parity R → binom2 c = binom2 (neg4 R) + eta →
    neg4 c = R + lift2 eta := by decide

#print axioms choose_add
#print axioms choose_neg
#print axioms sum_choose
#print axioms recover_mod4
#print axioms strip_recover
end TraceResidue133
