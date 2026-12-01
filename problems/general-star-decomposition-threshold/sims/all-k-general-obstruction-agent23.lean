import Std

namespace ConsecutiveStars

def Rep (k s : Nat) : Prop := ∃ a b : Nat, s = k*a + (k+1)*b

theorem rep_form (k s : Nat) : Rep k s ↔ ∃ q j : Nat, j ≤ q ∧ s = k*q + j := by
  constructor
  · rintro ⟨a,b,h⟩
    refine ⟨a+b,b,by omega,?_⟩
    rw [h, Nat.mul_add, Nat.add_mul]
    simp [Nat.one_mul, Nat.add_assoc]
  · rintro ⟨q,j,hj,h⟩
    refine ⟨q-j,j,?_⟩
    have heq : q-j+j=q := by omega
    calc
      s = k*q+j := h
      _ = k*(q-j+j)+j := by rw [heq]
      _ = k*(q-j)+(k+1)*j := by rw [Nat.mul_add,Nat.add_mul]; simp [Nat.one_mul]; omega

theorem forbidden_gap (k q : Nat) (hq : q+1 < k) : ¬ Rep k (k*q+q+1) := by
  intro h
  obtain ⟨p,j,hj,heq⟩ := (rep_form k _).mp h
  by_cases hp : p ≤ q
  · have hm := Nat.mul_le_mul_left k hp
    omega
  · have hm := Nat.mul_le_mul_left k (show q+1 ≤ p by omega)
    rw [Nat.mul_add, Nat.mul_one] at hm
    omega

theorem consecutive_obstruction (k r : Nat) (hk : 3 ≤ k)
    (hr : r ≤ k*(k-1)-1) (h0 : Rep k r) (h1 : Rep k (r+1)) :
    ∃ l : Nat, 2 ≤ l ∧ l ≤ k-1 ∧ ¬ Rep k (r+l) := by
  obtain ⟨q,j,hj,heq⟩ := (rep_form k r).mp h0
  have hpos : 0 < k*(k-1) := Nat.mul_pos (by omega) (by omega)
  have hq : q+1 < k := by
    by_cases h : q+1 < k
    · exact h
    · have hm := Nat.mul_le_mul_left k (show k-1 ≤ q by omega)
      omega
  have hjlt : j < q := by
    by_cases h : j < q
    · exact h
    · have hje : j=q := by omega
      have hbad : r+1=k*q+q+1 := by omega
      exact False.elim (forbidden_gap k q hq (hbad ▸ h1))
  refine ⟨q+1-j,by omega,by omega,?_⟩
  have hbad : r+(q+1-j)=k*q+q+1 := by omega
  rw [hbad]
  exact forbidden_gap k q hq

-- The graph proof reduces every legal orientation to this finite system.
-- r is the number of degree-k common neighbours that are sinks.
-- The adjacent twins have scores r and r+1, and hub l has score r+l.
theorem no_orientation_scores (k r : Nat) (hk : 3 ≤ k)
    (hr : r ≤ k*(k-1)-1) (h0 : Rep k r) (h1 : Rep k (r+1))
    (hHub : ∀ l : Nat, 2 ≤ l → l ≤ k-1 → Rep k (r+l)) : False := by
  obtain ⟨l,hlo,hhi,hbad⟩ := consecutive_obstruction k r hk hr h0 h1
  exact hbad (hHub l hlo hhi)

#print axioms no_orientation_scores
end ConsecutiveStars
