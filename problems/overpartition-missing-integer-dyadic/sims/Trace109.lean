import Std
namespace Trace109

theorem shift1 (L x q v : Nat) (hv : v < 3*L)
    (hx : x = q*(3*L)+v) :
    (x+16*L)/(3*L) = q+5+(if 2*L ≤ v then 1 else 0) := by
  by_cases h : 2*L ≤ v
  · simp only [ite_eq_left h]
    apply Nat.div_eq_of_lt_le <;> simp only [Nat.add_mul] <;> omega
  · simp only [ite_eq_right h]
    apply Nat.div_eq_of_lt_le <;> simp only [Nat.add_mul] <;> omega

theorem shift2 (L x q v : Nat) (hv : v < 3*L)
    (hx : x = q*(3*L)+v) :
    (x+32*L)/(3*L) = q+10+(if L ≤ v then 1 else 0) := by
  by_cases h : L ≤ v
  · simp only [ite_eq_left h]
    apply Nat.div_eq_of_lt_le <;> simp only [Nat.add_mul] <;> omega
  · simp only [ite_eq_right h]
    apply Nat.div_eq_of_lt_le <;> simp only [Nat.add_mul] <;> omega

theorem lowerFloor (L x q v : Nat) (hv : v < 3*L)
    (hx : x = q*(3*L)+v) :
    x/L = 3*q+(if 2*L ≤ v then 2 else if L ≤ v then 1 else 0) := by
  have he : (3*q)*L = q*(3*L) := by
    ac_rfl
  by_cases h : 2*L ≤ v
  · simp only [ite_eq_left h]
    apply Nat.div_eq_of_lt_le <;> simp only [Nat.add_mul, he] <;> omega
  · by_cases h' : L ≤ v
    · simp only [ite_eq_right h, ite_eq_left h']
      apply Nat.div_eq_of_lt_le <;> simp only [Nat.add_mul, he] <;> omega
    · simp only [ite_eq_right h, ite_eq_right h']
      apply Nat.div_eq_of_lt_le <;> simp only [Nat.add_mul, he] <;> omega

def e (m r : Nat) := (r+(16*r)/m)%2

theorem triple (L r q v : Nat) (hodd : L%2=1) (hv : v<3*L)
    (hx : 16*r=q*(3*L)+v) :
    let A := e (3*L) r
    let B := e (3*L) (r+L)
    let C := e (3*L) (r+2*L)
    (B+A)%2=(if 2*L≤v then 1 else 0) ∧
    (C+A)%2=(if L≤v then 1 else 0) ∧
    (A+B+C)%2=e L r := by
  have h0 : 16*r/(3*L)=q := by
    apply Nat.div_eq_of_lt_le
    · omega
    · simp only [Nat.add_mul]; omega
  have h1 : 16*(r+L)/(3*L)=q+5+(if 2*L≤v then 1 else 0) := by
    rw [Nat.mul_add]; exact shift1 L (16*r) q v hv hx
  have h2 : 16*(r+2*L)/(3*L)=q+10+(if L≤v then 1 else 0) := by
    have he : 16*(r+2*L)=16*r+32*L := by omega
    rw [he]; exact shift2 L (16*r) q v hv hx
  have hl := lowerFloor L (16*r) q v hv hx
  dsimp [e]
  rw [h0,h1,h2,hl]
  by_cases h : 2*L≤v <;> by_cases h' : L≤v <;>
    simp only [h,h',ite_true,ite_false] <;> omega

theorem nonconstant (L r q v : Nat) (hodd : L%2=1) (hv : v<3*L)
    (hx : 16*r=q*(3*L)+v) :
    (e (3*L) r ≠ e (3*L) (r+L) ∨ e (3*L) r ≠ e (3*L) (r+2*L)) ↔ L≤v := by
  have hh := triple L r q v hodd hv hx
  dsimp only at hh
  obtain ⟨hb, hc, _⟩ := hh
  have h0 : e (3*L) r < 2 := Nat.mod_lt _ (by decide)
  have h1 : e (3*L) (r+L) < 2 := Nat.mod_lt _ (by decide)
  have h2 : e (3*L) (r+2*L) < 2 := Nat.mod_lt _ (by decide)
  by_cases h : 2*L≤v <;> by_cases h' : L≤v <;>
    simp [h,h'] at hb hc ⊢ <;> omega

theorem complement (m r f : Nat) (hm : m%2=1) (_hr : 0<r) (hrm : r<m)
    (hf : 16*r/m=f) (hc : 16*(m-r)/m=15-f) (hb:f≤15) :
    e m r = e m (m-r) := by
  simp only [e,hf,hc]
  omega

theorem threePhaseMismatch (a b c y : Nat)
    (h : a≠b ∨ a≠c) :
    1 ≤ (if a≠y then 1 else 0)+(if b≠y then 1 else 0)+(if c≠y then 1 else 0) := by
  by_cases h1:a=y <;> by_cases h2:b=y <;> by_cases h3:c=y <;>
    simp [h1,h2,h3] <;> omega

#print axioms shift1
#print axioms shift2
#print axioms lowerFloor
#print axioms triple
#print axioms nonconstant
#print axioms complement
#print axioms threePhaseMismatch
end Trace109
