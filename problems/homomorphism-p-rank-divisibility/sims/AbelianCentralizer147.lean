import Std

namespace AbelianCentralizer147

def T (t : Nat) := t*(t+1)/2
def C (t : Nat) := t*(t+1)*(t+2)/6
def ti (b : Nat) : Nat := (List.range (b+1)).foldl (fun t u => if T u <= b then u else t) 0
def M (b : Nat) : Nat := C (ti b)+T (b-T (ti b))
def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)
def mac : Nat → Nat → Nat
  | 0, _ => 0
  | d+1, b =>
    if b=0 then 0 else
      let a := (List.range (b+d+2)).foldl (fun t u => if choose u (d+1) <= b then u else t) 0
      choose (a+1) (d+2) + mac d (b-choose a (d+1))
def F (b : Nat) : Nat := [0,1,2,3,4,6,8,10,12,15,17][b]?.getD 0

theorem macaulay3_small : (List.range 11).map (mac 3) = [0,1,2,3,5,6,7,9,10,12,15] := by decide

theorem all_shadow_budgets : ∀ r b : Fin 11, 0<b.val → b.val<=r.val →
    F b.val + mac 3 (r.val-b.val) <= F r.val := by decide

theorem rank_one_base : M 14 < 4*4+2*4+9 := by decide
theorem rank_two_base : M 12 < 3*3+4*3+9 := by decide

theorem rank_one_higher_bases :
    M 17 < 5*5+2*5+11 ∧ M 20 < 6*6+2*6+13 ∧
    M 23 < 7*7+2*7+16 ∧ M 26 < 8*8+2*8+18 := by decide

theorem rank_two_higher_bases :
    M 15 < 4*4+4*4+11 ∧ M 18 < 5*5+4*5+13 ∧
    M 21 < 6*6+4*6+16 ∧ M 24 < 7*7+4*7+18 := by decide

theorem rank_one_cap (q : Nat) (hq : 4<=q) : 2*(2*q+10) < (q+2)*(q+3) := by
  obtain ⟨z,hz⟩ : ∃ z, q=z+4 := ⟨q-4,by omega⟩
  rw [hz]; simp [Nat.add_mul,Nat.mul_add]; omega

theorem rank_two_cap (q : Nat) (hq : 3<=q) : 2*(2*q+6) < (q+3)*(q+4) := by
  obtain ⟨z,hz⟩ : ∃ z, q=z+3 := ⟨q-3,by omega⟩
  rw [hz]; simp [Nat.add_mul,Nat.mul_add]; omega

theorem smaller_base_increment (q e a : Nat) :
    (q+1)*(q+1)+2*e*(q+1)+a = q*q+2*e*q+a+2*q+2*e+1 := by
  simp [Nat.add_mul,Nat.mul_add]; omega

#print axioms macaulay3_small
#print axioms all_shadow_budgets
#print axioms rank_one_base
#print axioms rank_two_base
#print axioms rank_one_higher_bases
#print axioms rank_two_higher_bases
#print axioms rank_one_cap
#print axioms rank_two_cap
#print axioms smaller_base_increment
end AbelianCentralizer147
