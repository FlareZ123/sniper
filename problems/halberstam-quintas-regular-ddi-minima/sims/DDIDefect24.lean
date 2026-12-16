import Std
namespace DDIDefect24

/-- A baseline minimum stays unchanged iff a baseline minimizer is unshifted. -/
theorem shifted_min_zero (d n : Nat) (c e : Nat → Nat)
    (hle : ∀ i, i<n → d ≤ c i) :
    (∃ i, i<n ∧ c i+e i=d) ↔ (∃ i, i<n ∧ c i=d ∧ e i=0) := by
  constructor
  · rintro ⟨i,hi,he⟩
    have := hle i hi
    exact ⟨i,hi,by omega,by omega⟩
  · rintro ⟨i,hi,hc,he⟩
    exact ⟨i,hi,by omega⟩

/-- If every minimizer is shifted by one, the minimum increases by exactly one. -/
theorem shifted_min_one (d n : Nat) (c e : Nat → Nat)
    (hle : ∀ i, i<n → d ≤ c i) 
    (hmin : ∃ i, i<n ∧ c i=d)
    (hshift : ∀ i, i<n → c i=d → e i=1) :
    (∀ i, i<n → d+1 ≤ c i+e i) ∧ (∃ i, i<n ∧ c i+e i=d+1) := by
  constructor
  · intro i hi
    have hl := hle i hi
    by_cases h : c i=d
    · have := hshift i hi h
      omega
    · omega
  · obtain ⟨i,hi,hc⟩ := hmin
    exact ⟨i,hi,by have := hshift i hi hc; omega⟩

/-- Missing-incidence and all-exception charge, not only full signatures. -/
theorem connector_cost (r b z f : Nat)
    (hb : b ≤ r) (hz : z+1 ≤ r) (hf : f ≤ r)
    (he : 0 < f → b+z+1 ≤ r) :
    b+z+f+1 ≤ 2*r := by
  by_cases h : f=0
  · omega
  · have := he (by omega)
    omega

theorem sum_cost (r : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, x+1 ≤ 2*r) :
    xs.sum+xs.length ≤ 2*r*xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons,List.length_cons,Nat.mul_succ]
    omega

theorem sum_saving (r e : Nat) (xs : List Nat)
    (he : e+1 ≤ r) (h : ∀ x ∈ xs, x+1 ≤ 2*r) :
    (e::xs).sum+(e::xs).length+r ≤ 2*r*(e::xs).length := by
  have ht := sum_cost r xs h
  simp only [List.sum_cons,List.length_cons,Nat.mul_succ]
  omega

/-- Two credits per long vertex; at most two empty signatures and 2*l singleton signatures. -/
theorem exact_bound (d r l cost N n0 n1 : Nat)
    (hl : l ≤ r) (hc : cost+l+r ≤ 2*r*l)
    (hn : 2*N ≤ cost+2*n0+n1) (h0 : n0 ≤ 2) (h1 : n1 ≤ 2*l)
    (hd : d ≤ N+r) : d ≤ r*r+r+2 := by
  have hm := Nat.mul_le_mul_left (2*r) hl
  have he : 2*r*r=2*(r*r) := by rw [Nat.mul_assoc]
  omega

theorem small_case (d r : Nat) (hr : 0 < r) (hd : d+1 ≤ 3*r) :
    d ≤ r*r+r+2 := by
  by_cases h : r=1
  · subst r; omega
  · have hm := Nat.mul_le_mul_left r (show 2≤r by omega)
    omega

/-- Three-credit inequality once small signatures have been compressed. -/
theorem asymptotic_bound (d r l cost N small : Nat)
    (hl : l ≤ r) (hc : cost+l+r ≤ 2*r*l)
    (hn : 3*N ≤ cost+3*small) (hd : d ≤ N+r) :
    3*d ≤ 2*r*r+r+3*small := by
  have hm := Nat.mul_le_mul_left (2*r-1) hl
  by_cases h : r=0
  · subst r; simp at *; omega
  · have he : (2*r-1)*l+l=2*r*l := by
      have hh : 2*r-1+1=2*r := by omega
      calc
        _ = (2*r-1)*l+1*l := by simp
        _ = 2*r*l := by rw [← Nat.add_mul,hh]
    have he2 : (2*r-1)*r+r=2*r*r := by
      have hh : 2*r-1+1=2*r := by omega
      calc
        _ = (2*r-1)*r+1*r := by simp
        _ = 2*r*r := by rw [← Nat.add_mul,hh]
    omega
end DDIDefect24
#print axioms DDIDefect24.shifted_min_zero
#print axioms DDIDefect24.shifted_min_one
#print axioms DDIDefect24.connector_cost
#print axioms DDIDefect24.sum_cost
#print axioms DDIDefect24.sum_saving
#print axioms DDIDefect24.exact_bound
#print axioms DDIDefect24.small_case
#print axioms DDIDefect24.asymptotic_bound
