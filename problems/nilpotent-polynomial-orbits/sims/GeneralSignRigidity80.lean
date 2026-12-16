import Std

namespace SignRigidity80

def B (a k : Int) := 1+a*(a-1)*k
def d (a k : Int) := k*(a*k-1)
def L (a k c : Int) := 1+(a-1)*(k-1+c*B a k)

theorem terminal_identity (a k c : Int) :
  1+(a-1)*B a k+(k-1)*B a k*(B a k-1)+c*B a k*(B a k-1)*(B a k-a)
    = a*(1+(a-1)*d a k*L a k c) := by
  simp [B,d,L]
  grind

theorem parity_L (a k c z : Int) (ha : a=2*z+1) : L a k c = 1+2*(z*(k-1+c*B a k)) := by
  simp [L]
  grind

theorem negative_congruence (D z k j : Int) (a : Int)
    (ha : a=4*D*z-1) (hb : B a k = -1-2*D*j) :
    2*(k+1+D*j) = 4*D*z*k*(3-4*D*z) := by
  simp [B] at hb
  grind

theorem even_base_congruence (D z k : Int) (a : Int) (ha : a=4*D*z-1) :
    a*k-1 = 4*D*z*k-(k+1) := by grind

theorem odd_product (i j k : Int) : (2*i+1)*(2*j+1)*(2*k+1) =
    2*(4*i*j*k+2*i*j+2*i*k+2*j*k+i+j+k)+1 := by grind

theorem two_adic_contradiction (D u v w z : Int) (hD : D ≠ 0)
    (h : 4*D*z = D*(2*u+1)*(2*v+1)*(2*w+1)) : False := by
  have h1 : D*(4*z-(2*u+1)*(2*v+1)*(2*w+1))=0 := by grind
  have h2 : 4*z-(2*u+1)*(2*v+1)*(2*w+1)=0 := (Int.mul_eq_zero.mp h1).resolve_left hD
  rw [odd_product] at h2
  omega

def bexp : List Bool → Nat
  | [] => 0
  | b::bs => 2*bexp bs + (if b then 1 else 0)

def mpow (a m : Int) : List Bool → Int
  | [] => 1 % m
  | b::bs => let r := mpow a m bs; (r*r*(if b then a else 1)) % m

theorem mpow_correct (a m : Int) (bs : List Bool) :
  mpow a m bs = a^(bexp bs) % m := by
  induction bs with
  | nil => simp [mpow,bexp]
  | cons b bs ih =>
    rw [mpow,ih,bexp,Nat.two_mul,Int.pow_add,Int.pow_add]
    have hb : (if b then a else 1) = a^(if b then 1 else 0 : Nat) := by cases b <;> simp [Int.pow_succ]
    rw [hb]
    let x := a^(bexp bs)
    let y := a^(if b then 1 else 0 : Nat)
    change ((x%m)*(x%m)*y)%m = (x*x*y)%m
    have hh := Int.mul_emod x x m
    rw [Int.mul_emod ((x%m)*(x%m)) y m, ← hh, ← Int.mul_emod]

def bits89628 : List Bool := [false, false, true, true, true, false, false, false, false, true, true, true, true, false, true, false, true]
theorem bits89628_value : bexp bits89628 = 89628 := by decide
def bits1390664 : List Bool := [false, false, false, true, false, false, true, false, false, false, false, true, true, true, false, false, true, false, true, false, true]
theorem bits1390664_value : bexp bits1390664 = 1390664 := by decide

theorem negative_five_modular_witness : (-5:Int)^89628 % 1767952224 = 59957137 := by
  rw [← bits89628_value, ← mpow_correct]
  decide
theorem negative_thirteen_modular_witness : (-13:Int)^1390664 % 284515748160 = 1583080801 := by
  rw [← bits1390664_value, ← mpow_correct]
  decide

#print axioms mpow_correct
#print axioms terminal_identity
#print axioms parity_L
#print axioms negative_congruence
#print axioms even_base_congruence
#print axioms odd_product
#print axioms two_adic_contradiction
#print axioms negative_five_modular_witness
#print axioms negative_thirteen_modular_witness
end SignRigidity80
