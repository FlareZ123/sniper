import Std

namespace NearMax147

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
def F (b : Nat) : Nat := [0,1,2,3,4,6,8,10,11,14,17][b]?.getD 0

theorem near_max_table : ∀ r b : Fin 11, 0<b.val → b.val<=r.val →
    F b.val + mac 3 (r.val-b.val) <= F r.val := by decide

theorem cost_eleven_nonconcentrated : ∀ b : Fin 11, 0<b.val →
    F b.val + mac 3 (11-b.val) <= 18 := by decide

theorem small_base_exclusions :
  M 10 < 1+10+12 ∧ M 12 < 4+12+12 ∧ M 11 < 1+6+15 ∧
  M 13 < 1+18+19 ∧ M 15 < 4+32+19 ∧ M 17 < 9+18+19 := by decide

theorem small_marked_rank_bases :
  M 18 < 5*5+2*5+12 ∧ M 23 < 7*7+2*7+15 ∧ M 29 < 9*9+2*9+19 ∧
  M 16 < 4*4+4*4+12 ∧ M 21 < 6*6+4*6+15 ∧ M 27 < 8*8+4*8+19 := by decide

theorem triangular_cap (q : Nat) (hq : 1<=q) : 2*(2*q+11) < (q+4)*(q+5) := by
  obtain ⟨z,hz⟩ : ∃ z, q=z+1 := ⟨q-1,by omega⟩
  rw [hz]; simp [Nat.add_mul,Nat.mul_add]; omega

theorem marked_rank_one_cap (q : Nat) (hq : 4<=q) : 2*(2*q+11) < (q+2)*(q+3) := by
  obtain ⟨z,hz⟩ : ∃ z, q=z+4 := ⟨q-4,by omega⟩
  rw [hz]; simp [Nat.add_mul,Nat.mul_add]; omega

theorem marked_rank_two_cap (q : Nat) (hq : 4<=q) : 2*(2*q+11) < (q+3)*(q+4) := by
  have h := marked_rank_one_cap q hq
  simp [Nat.add_mul,Nat.mul_add] at h ⊢
  omega

#print axioms near_max_table
#print axioms cost_eleven_nonconcentrated
#print axioms small_base_exclusions
#print axioms small_marked_rank_bases
#print axioms triangular_cap
#print axioms marked_rank_one_cap
#print axioms marked_rank_two_cap
end NearMax147
