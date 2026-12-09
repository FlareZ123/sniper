import Std

namespace Agent34SharpPalette

def pascal : Nat -> List Nat
| 0 => [1]
| n+1 => let r := pascal n; List.zipWith (·+·) (0::r) (r++[0])

def residueMass (p a : Nat) : Nat :=
  ((List.range 13).zip (pascal 12)).foldl
    (fun s z => if z.1 % p == a then s + z.2 else s) 0

theorem pascal12 : pascal 12 = [1,12,66,220,495,792,924,792,495,220,66,12,1] := by decide

theorem twelveFairSmall :
  ([5,6,7,8,9,10,11,12] : List Nat).all
    (fun p => (List.range p).all (fun a => residueMass p a <= 948)) = true := by decide

theorem twelveFairNoWrap : (pascal 12).all (fun a => a <= 924) = true := by decide

theorem twelveFairSlack : (948*128+4096)*4 <= 4096*128 := by decide

theorem probabilitySlack : 1+4+2+4 <= 2^10 := by decide

-- Every high vertex retains enough of both disjoint random and repair pools.
theorem highBudget (degree marker rich a b s t : Nat)
    (hd : 8*(s+t+10) <= degree) (hm : 2*marker <= degree+1)
    (hr : rich <= 2) (hpart : a+b+marker+rich = degree)
    (ha : a <= b+2) (hb : b <= a+2) : s+t+1 <= a ∧ s+t+1 <= b := by
  constructor <;> omega

-- A high vertex with fewer than ell available low neighbors has few low neighbors in total.
theorem poorLow (low marker available ell : Nat)
    (hmark : 2*marker <= low+1) (hpart : available+marker=low)
    (hpoor : available < ell) : low+1 <= 2*ell := by omega

theorem highNeighborTail (q h : Nat) (hq : q <= h*h) : 6*q <= h*(6*h) := by
  calc
    6*q <= 6*(h*h) := Nat.mul_le_mul_left 6 hq
    _ = h*(6*h) := by ac_rfl

theorem lllTail (x : Nat) (hx : 27 <= x) : 3*(6*x+1) < x*x := by
  have hm : 27*x <= x*x := Nat.mul_le_mul_right x hx
  omega

theorem dependencySize (d : Nat) (hd : 2 <= d) :
    d+1 <= 2*d ∧ 2*d+2 <= 3*d := by omega

theorem markerPower (b : Nat) : 4*b+8 <= 2^(b+4) := by
  induction b with
  | zero => decide
  | succ b ih =>
    rw [show b+1+4=b+4+1 by omega, Nat.pow_succ]
    omega

#print axioms pascal12
#print axioms twelveFairSmall
#print axioms twelveFairNoWrap
#print axioms twelveFairSlack
#print axioms probabilitySlack
#print axioms highBudget
#print axioms poorLow
#print axioms highNeighborTail
#print axioms lllTail
#print axioms dependencySize
#print axioms markerPower
end Agent34SharpPalette
