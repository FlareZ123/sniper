import Std

namespace GohSharpDirector

-- Literal sumset of B=[0,m), C=[t,t+n), translated to nonnegative integers.
def InSum (m n t z : Nat) : Prop :=
  ∃ a b : Nat, (a < m ∨ (t ≤ a ∧ a < t+n)) ∧ b < m ∧ z = a+b

def Edge (m n t i j : Nat) : Prop :=
  i < n ∧ j < n ∧ i ≠ j ∧ ¬ InSum m n t (t+i+(t+j))

theorem sum_membership (m n t z : Nat) (hm : 0 < m) (hn : 0 < n) :
    InSum m n t z ↔ z ≤ 2*m-2 ∨ (t ≤ z ∧ z ≤ t+m+n-2) := by
  constructor
  · rintro ⟨a,b,ha,hb,rfl⟩
    rcases ha with ha | ⟨ha,ha'⟩ <;> omega
  · intro hz
    rcases hz with hz | ⟨hz,hz'⟩
    · by_cases h : z < m
      · exact ⟨z,0,Or.inl h,hm,by omega⟩
      · refine ⟨m-1,z-(m-1),Or.inl (by omega),by omega,by omega⟩
    · by_cases h : z < t+n
      · exact ⟨z,0,Or.inr ⟨hz,h⟩,hm,by omega⟩
      · refine ⟨t+n-1,z-(t+n-1),Or.inr ⟨by omega,by omega⟩,by omega,by omega⟩

theorem edge_iff (m n d i j : Nat) (hm : 0 < m) (hd : 0 < d)
    (hn : d < n) :
    Edge m n (m+d-1) i j ↔ i<n ∧ j<n ∧ i≠j ∧ n ≤ d+i+j := by
  unfold Edge
  rw [sum_membership _ _ _ _ hm (by omega)]
  omega

def pred (n d i j : Nat) : Bool := decide (i ≠ j ∧ n ≤ d+i+j)
def degree (n d i : Nat) : Nat := (List.range' 0 n).countP (pred n d i)

theorem degree_zero (n d : Nat) (_hd : 0 < d) (hn : d < n) :
    degree n d 0 = d := by
  unfold degree
  have hsplit : n = (n-d)+d := by omega
  conv => lhs; arg 2; rw [hsplit, ← List.range'_append_1]
  simp only [List.countP_append]
  have hp : (List.range' 0 (n-d)).countP (pred n d 0) = 0 := by
    apply List.countP_eq_zero.mpr
    intro j hj
    simp [pred]
    rw [List.mem_range'] at hj
    rcases hj with ⟨k,hk,hj⟩
    omega
  have hq : (List.range' (0+(n-d)) d).countP (pred n d 0) = d := by
    have hh : (List.range' (0+(n-d)) d).countP (pred n d 0) = (List.range' (0+(n-d)) d).length := by
      apply List.countP_eq_length.mpr
      intro j hj
      rw [List.mem_range'] at hj
      rcases hj with ⟨k,hk,hj⟩
      simp [pred]
      omega
    simpa only [List.length_range'] using hh
  rw [hp,hq]
  omega

theorem degree_lower (n d i : Nat) (hd : 0 < d) (hn : d < n) (hi : i<n) :
    d ≤ degree n d i := by
  by_cases hzero : i=0
  · subst i; rw [degree_zero n d hd hn]; exact Nat.le_refl d
  · unfold degree
    have hsplit : n = (n-(d+1))+(d+1) := by omega
    conv => rhs; arg 2; rw [hsplit, ← List.range'_append_1]
    simp only [List.countP_append]
    let tail := List.range' (0+(n-(d+1))) (d+1)
    have htail : d ≤ tail.countP (pred n d i) := by
      have heq : tail.countP (fun j => !(pred n d i j)) = tail.count i := by
        rw [List.count_eq_countP]
        apply List.countP_congr
        intro j hj
        change j ∈ List.range' (0+(n-(d+1))) (d+1) at hj
        rw [List.mem_range'] at hj
        rcases hj with ⟨k,hk,hj⟩
        simp [pred]
        omega
      have hcount : tail.count i ≤ 1 := by
        have hn : tail.Nodup := List.nodup_range'
        exact List.nodup_iff_count.mp hn i
      have hlen : tail.length = d+1 := by simp [tail]
      have hpartition := List.length_eq_countP_add_countP (pred n d i) (l := tail)
      change tail.length = tail.countP (pred n d i) + tail.countP (fun j => !(pred n d i j)) at hpartition
      rw [hlen,heq] at hpartition
      omega
    change d ≤ _ + tail.countP (pred n d i)
    omega

-- Scalar part of the bound, conditional only on the LS and hole inequalities.
theorem sharp_lower_scalar (m n d D s : Nat) (hm : 0 < m) (hn : 0 < n)
    (hd : 0 < d) (hdegree : d < n) (hhole : m+n+d-2 ≤ D)
    (hLS : min D (2*m+n-2)+m ≤ s) :
    min (2*m+n+d-2) (3*m+n-2) ≤ s := by
  omega

theorem endpoint_bound (m n d s : Nat) (hd : d<n) (hs : 2*(m+n)-1 ≤ s) :
    min (2*m+n+d-2) (3*m+n-2) ≤ s := by omega

-- Union cardinality of two intervals with the explicit t=m+d-1.
theorem interval_union_count (m n d : Nat) (hm : 0 < m) (hn : 0 < n) (hd : 0 < d) :
    (if m+d-1 ≤ 2*m-1 then (m+d-1)+m+n-1 else (2*m-1)+(m+n-1))
      = min (2*m+n+d-2) (3*m+n-2) := by
  split <;> omega

-- An exact finite enumeration of the sumset, not a sampled cardinality.
def sumPred (m n t z : Nat) : Bool :=
  decide (z ≤ 2*m-2 ∨ (t ≤ z ∧ z ≤ t+m+n-2))
def sumCard (m n t : Nat) : Nat :=
  (List.range' 0 (t+m+n-1)).countP (sumPred m n t)

theorem sumPred_iff (m n t z : Nat) (hm : 0 < m) (hn : 0 < n) :
    sumPred m n t z = true ↔ InSum m n t z := by
  simp [sumPred, sum_membership _ _ _ _ hm hn]

theorem sum_exhaustive (m n t z : Nat) (hm : 0 < m) (hn : 0 < n)
    (ht : m ≤ t) (h : InSum m n t z) : z < t+m+n-1 := by
  rw [sum_membership _ _ _ _ hm hn] at h
  omega

theorem count_all (p : Nat → Bool) (s k : Nat)
    (h : ∀ z, s ≤ z → z < s+k → p z = true) :
    (List.range' s k).countP p = k := by
  have hh : (List.range' s k).countP p = (List.range' s k).length := by
    apply List.countP_eq_length.mpr
    intro j hj
    rw [List.mem_range'] at hj
    rcases hj with ⟨i,hi,hj⟩
    apply h <;> omega
  simpa only [List.length_range'] using hh

theorem count_none (p : Nat → Bool) (s k : Nat)
    (h : ∀ z, s ≤ z → z < s+k → p z = false) :
    (List.range' s k).countP p = 0 := by
  apply List.countP_eq_zero.mpr
  intro j hj
  rw [List.mem_range'] at hj
  rcases hj with ⟨i,hi,hj⟩
  have hh := h j (by omega) (by omega)
  simp [hh]

theorem sumCard_exact (m n d : Nat) (hm : 0 < m) (hn : 0 < n) (hd : 0 < d) :
    sumCard m n (m+d-1) = min (2*m+n+d-2) (3*m+n-2) := by
  unfold sumCard
  let t := m+d-1
  change (List.range' 0 (t+m+n-1)).countP (sumPred m n t) = _
  rw [← interval_union_count m n d hm hn hd]
  change _ = (if t ≤ 2*m-1 then t+m+n-1 else (2*m-1)+(m+n-1))
  split
  · rename_i h
    apply count_all
    intro z hz hz'
    simp [sumPred]
    omega
  · rename_i h
    have hs : t+m+n-1 = t+(m+n-1) := by omega
    conv => lhs; arg 2; rw [hs, ← List.range'_append_1]
    have hs' : t = (2*m-1)+(t-(2*m-1)) := by omega
    conv => lhs; arg 2; arg 1; rw [hs', ← List.range'_append_1]
    simp only [List.countP_append]
    have h1 := count_all (sumPred m n t) 0 (2*m-1) (by
      intro z hz hz'; simp [sumPred]; omega)
    have h2 := count_none (sumPred m n t) (0+(2*m-1)) (t-(2*m-1)) (by
      intro z hz hz'; simp [sumPred]; omega)
    have h3 := count_all (sumPred m n t) (0+t) (m+n-1) (by
      intro z hz hz'; simp [sumPred]; omega)
    rw [h1,h2,h3]
    omega

-- All positive-degree witnesses: the Boolean counts are literal edge counts.
theorem literal_degree_spec (m n d i j : Nat) (hm : 0 < m) (hd : 0 < d)
    (hn : d<n) (hi : i<n) (hj : j<n) :
    pred n d i j = true ↔ Edge m n (m+d-1) i j := by
  rw [edge_iff _ _ _ _ _ hm hd hn]
  simp [pred,hi,hj]

#print axioms sum_membership
#print axioms edge_iff
#print axioms degree_zero
#print axioms degree_lower
#print axioms sharp_lower_scalar
#print axioms endpoint_bound
#print axioms interval_union_count
#print axioms sumPred_iff
#print axioms sum_exhaustive
#print axioms sumCard_exact
#print axioms literal_degree_spec

end GohSharpDirector
