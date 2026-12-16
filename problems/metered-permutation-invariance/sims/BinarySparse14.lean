import Std
namespace BinarySparse14

theorem full_path_bound (T A q r J U : Nat)
    (hr : r < T) (hA : A < T) (hlen : J*T+U=q*T+r) :
    q*A+r ≤ J*A+U := by
  have hJ : J ≤ q := by
    by_cases hn : J ≤ q
    · exact hn
    · have h : q+1 ≤ J := by omega
      have hm := Nat.mul_le_mul_right T h
      rw [Nat.add_mul, Nat.one_mul] at hm
      omega
  obtain ⟨z,hz⟩ := Nat.exists_eq_add_of_le hJ
  subst q
  simp [Nat.add_mul] at hlen ⊢
  have hm := Nat.mul_le_mul_left z (Nat.le_of_lt hA)
  omega

theorem full_path_equal (T A q r J U : Nat)
    (hr : r < T) (hA : A < T) (hlen : J*T+U=q*T+r)
    (heq : J*A+U=q*A+r) : J=q ∧ U=r := by
  have hJ : J ≤ q := by
    by_cases hn : J ≤ q
    · exact hn
    · have h : q+1 ≤ J := by omega
      have hm := Nat.mul_le_mul_right T h
      rw [Nat.add_mul, Nat.one_mul] at hm
      omega
  obtain ⟨z,hz⟩ := Nat.exists_eq_add_of_le hJ
  subst q
  simp [Nat.add_mul] at hlen heq ⊢
  by_cases hz : z=0
  · subst z; simp_all
  · have hlt : z*A < z*T := Nat.mul_lt_mul_of_pos_left hA (by omega)
    omega

theorem shortened_jump_bound (T A q r J U e : Nat)
    (hr : r<T) (he : e<T) (hepos : e>0) (hA : A<T)
    (hlen : J*T+U=q*T+r+e) :
    (q*A+min r A) ≤ J*A+U := by
  have hJ : J ≤ q+1 := by
    by_cases hn : J ≤ q+1
    · exact hn
    · have h : q+2 ≤ J := by omega
      have hm := Nat.mul_le_mul_right T h
      rw [Nat.add_mul] at hm
      omega
  by_cases h : J=q+1
  · subst J; rw [Nat.add_mul, Nat.one_mul]; omega
  · have hh : J≤q := by omega
    obtain ⟨z,hz⟩ := Nat.exists_eq_add_of_le hh
    subst q
    simp [Nat.add_mul] at hlen ⊢
    have hm := Nat.mul_le_mul_left z (Nat.le_of_lt hA)
    omega

theorem shortened_jump_equal_no_units (T A q r J U e : Nat)
    (hr : r<T) (he : e<T) (hepos : e>0) (hA : A<T)
    (hlen : J*T+U=q*T+r+e)
    (heq : J*A+U=q*A+min r A) : J=q+1 ∧ U=0 := by
  have hJ : J ≤ q+1 := by
    by_cases hn : J ≤ q+1
    · exact hn
    · have h : q+2 ≤ J := by omega
      have hm := Nat.mul_le_mul_right T h
      rw [Nat.add_mul] at hm
      omega
  by_cases h : J=q+1
  · subst J; rw [Nat.add_mul, Nat.one_mul] at heq; omega
  · have hh : J≤q := by omega
    obtain ⟨z,hz⟩ := Nat.exists_eq_add_of_le hh
    subst q
    simp [Nat.add_mul] at hlen heq ⊢
    have hm := Nat.mul_le_mul_left z (Nat.le_of_lt hA)
    omega

theorem full_deficit (base cost hits h : Nat)
    (hc : base≤cost) (hh : hits≤h) (hcost : hits≤cost)
    (heq : cost-hits+h=base) : cost=base ∧ hits=h := by omega

theorem first_block_shift (T A r : Nat) (hA : A+2≤T)
    (hr1 : 1≤r) (hrA : r≤A) :
    (T-1)+r=T ∨ (T<(T-1)+r ∧ (T-1)+r≤T+A) := by omega

theorem later_block_max (T A j h r : Nat) (hA : A+2≤T)
    (hj : 2≤j) (hh : 2≤h) (hr : h≤r) :
    T+A < j*(T-1)+r ∧ 2*T≤j*(T-1)+r := by
  have hm := Nat.mul_le_mul_right (T-1) hj
  omega

theorem first_later_disjoint (T A r : Nat) (hA : A+2≤T) (hr : r≤A) :
    (T-1)+r < 2*T := by omega

theorem recover_block (T j r : Nat) (hT : 1<T) (hr1 : 1≤r) (hrT : r<T) :
    (j*(T-1)+r-1)/(T-1)=j := by
  have he : j*(T-1)+r-1=j*(T-1)+(r-1) := by omega
  rw [he, Nat.mul_comm j (T-1), Nat.mul_add_div (by omega : 0<T-1), Nat.div_eq_of_lt (by omega : r-1<T-1)]
  omega

#print axioms full_path_bound
#print axioms full_path_equal
#print axioms shortened_jump_bound
#print axioms shortened_jump_equal_no_units
#print axioms full_deficit
#print axioms first_block_shift
#print axioms later_block_max
#print axioms first_later_disjoint
#print axioms recover_block
end BinarySparse14
