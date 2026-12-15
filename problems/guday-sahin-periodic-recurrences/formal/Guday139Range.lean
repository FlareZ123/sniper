import Guday139Count
namespace Guday139Range
open Guday139Count

-- The three sorted entries of a nonzero correction are spaced by at least 3.
theorem ordered_bounds (m a b c : Nat) (hab : a<b) (hbc : b<c)
    (hc : c≤m) (hr : a%3=b%3 ∧ b%3=c%3) :
    9≤a+b+c ∧ a+b+c+9≤3*m := by omega

theorem excess_member_bounds (m d : Nat) (v : Triple)
    (hv : v ∈ (triples m).filter (E d)) : 9≤d ∧ d+9≤3*m := by
  rcases v with ⟨a,b,c⟩
  rw [List.mem_filter,mem_triples] at hv
  obtain ⟨⟨ham,hbm,hcm⟩,he⟩ := hv
  have hp : total (a,b,c)=d ∧ numDistinct (a,b,c) ∧ resEqual (a,b,c) := by
    change decide (total (a,b,c)=d ∧ numDistinct (a,b,c) ∧ resEqual (a,b,c))=true at he
    exact of_decide_eq_true he
  simp only [total,numDistinct,resEqual] at hp
  obtain ⟨hd,hnd,hres⟩ := hp
  have ho : (a<b ∧ b<c) ∨ (a<c ∧ c<b) ∨ (b<a ∧ a<c) ∨
    (b<c ∧ c<a) ∨ (c<a ∧ a<b) ∨ (c<b ∧ b<a) := by omega
  rcases ho with h|h|h|h|h|h
  · have := ordered_bounds m a b c h.1 h.2 hcm hres; omega
  · have := ordered_bounds m a c b h.1 h.2 hbm (by omega); omega
  · have := ordered_bounds m b a c h.1 h.2 hcm (by omega); omega
  · have := ordered_bounds m b c a h.1 h.2 ham (by omega); omega
  · have := ordered_bounds m c a b h.1 h.2 hbm (by omega); omega
  · have := ordered_bounds m c b a h.1 h.2 ham (by omega); omega

-- One equally spaced triple suffices at every possible interior degree.
def sixAt (a : Nat) : List Triple := [(a,a+3,a+6),(a,a+6,a+3),
    (a+3,a,a+6),(a+3,a+6,a),(a+6,a,a+3),(a+6,a+3,a)]

theorem nodup_sixAt (a : Nat) : (sixAt a).Nodup := by
  simp [sixAt,List.nodup_cons] <;> omega

theorem sixAt_subset (m d : Nat) (hd : d%3=0) (hlo : 9≤d)
    (hhi : d+9≤3*m) : sixAt (d/3-3) ⊆ (triples m).filter (E d) := by
  intro v hv
  simp [sixAt] at hv
  have hsum : 3*(d/3-3)+9=d := by omega
  have hbound : d/3-3+6≤m := by omega
  rcases hv with rfl|rfl|rfl|rfl|rfl|rfl <;>
    apply List.mem_filter.mpr <;> constructor
  all_goals first
    | rw [mem_triples]; dsimp; omega
    | unfold E; apply decide_eq_true; simp only [total,numDistinct,resEqual]; omega

theorem exact_excess_range (m d : Nat) (hd : d%3=0) :
    0<Ecount m d ↔ 9≤d ∧ d+9≤3*m := by
  constructor
  · intro h
    unfold Ecount at h
    obtain ⟨v,hv⟩ := List.exists_mem_of_ne_nil _ (List.length_pos_iff.mp h)
    exact excess_member_bounds m d v hv
  · intro h
    have hl := (nodup_sixAt (d/3-3)).length_le_of_subset (sixAt_subset m d hd h.1 h.2)
    change 6 ≤ Ecount m d at hl
    omega

theorem six_excess_lower_bound (m d : Nat) (hd : d%3=0)
    (hlo : 9≤d) (hhi : d+9≤3*m) : 6≤Ecount m d := by
  exact (nodup_sixAt (d/3-3)).length_le_of_subset (sixAt_subset m d hd hlo hhi)

-- Exact pointwise range for the literal conjectured formula, using no division of counts.
theorem literal_count_failure_iff (m d : Nat) (hd : d%3=0) :
    2*Acount m d+Tcount m d ≠ 2*Wcount m d ↔ 9≤d ∧ d+9≤3*m := by
  have h := exact_excess m d hd
  rw [←exact_excess_range m d hd]
  omega

theorem literal_count_minimum_failure (m d : Nat) (hd : d%3=0)
    (hlo : 9≤d) (hhi : d+9≤3*m) :
    2*Wcount m d+6 ≤ 2*Acount m d+Tcount m d := by
  have h := exact_excess m d hd
  have h6 := six_excess_lower_bound m d hd hlo hhi
  omega

-- The previous order bound is ceil(m/r) r^2, so the sharp bound improves
-- it precisely when the remainder is nonzero.
def ceildiv (m r : Nat) : Nat := m/r + (if m%r=0 then 0 else 1)

theorem strict_order_improvement_iff (m r : Nat) (hr : 0<r) :
    m*r < ceildiv m r*r*r ↔ m%r≠0 := by
  rw [Nat.mul_lt_mul_right hr]
  unfold ceildiv
  have hdiv := Nat.div_add_mod m r
  have hmod := Nat.mod_lt m hr
  by_cases h : m%r=0
  · simp [h]
    rw [Nat.mul_comm (m/r) r]
    omega
  · simp [h,Nat.add_mul,Nat.one_mul]
    rw [Nat.mul_comm (m/r) r]
    omega

#print axioms ordered_bounds
#print axioms excess_member_bounds
#print axioms nodup_sixAt
#print axioms sixAt_subset
#print axioms exact_excess_range
#print axioms six_excess_lower_bound
#print axioms literal_count_failure_iff
#print axioms literal_count_minimum_failure
#print axioms strict_order_improvement_iff
end Guday139Range
