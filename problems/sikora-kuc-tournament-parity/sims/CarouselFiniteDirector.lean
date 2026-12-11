import Std

namespace CarouselNearFull

theorem sum_le_length_mul (B : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, x ≤ B) : xs.sum ≤ xs.length * B := by
  induction xs with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht : ∀ x ∈ t, x ≤ B := by
      intro x hx
      exact h x (by simp [hx])
    have hh := ih ht
    simp only [List.sum_cons, List.length_cons, Nat.add_mul]
    omega

/-- The deletion ledger: if all n deletion counts are bounded by B and
    their sum is nB, each individual count is B. -/
theorem sum_eq_length_mul_forces_each (B : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, x ≤ B) (hs : xs.sum = xs.length * B) :
    ∀ x ∈ xs, x = B := by
  induction xs with
  | nil => simp
  | cons a t ih =>
    have ha : a ≤ B := h a (by simp)
    have ht : ∀ x ∈ t, x ≤ B := by
      intro x hx
      exact h x (by simp [hx])
    have hb := sum_le_length_mul B t ht
    simp only [List.sum_cons, List.length_cons, Nat.add_mul] at hs
    have hae : a = B := by omega
    have hte : t.sum = t.length * B := by omega
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact hae
    · exact ih ht hte x hx

/-- Exact incidence algebra for n=2r+1 and m=2k+1.
    a,b stand for binomial(r+k+1,m), binomial(r+k,m). -/
theorem odd_deletion_identity (r k a b : Nat) (hkr : k ≤ r)
    (hbin : (r-k)*a=(r+k+1)*b) :
    (2*r+1-(2*k+1))*(a+b)=(2*r+1)*(2*b) := by
  have hsub : 2*r+1-(2*k+1)=2*(r-k) := by omega
  rw [hsub]
  calc
    2*(r-k)*(a+b) = 2*((r-k)*a+(r-k)*b) := by
      simp [Nat.mul_add, Nat.mul_assoc]
    _ = 2*((r+k+1)*b+(r-k)*b) := by rw [hbin]
    _ = 2*((r+k+1+(r-k))*b) := by rw [← Nat.add_mul]
    _ = (2*r+1)*(2*b) := by
      have he : r+k+1+(r-k)=2*r+1 := by omega
      rw [he]
      ac_rfl

/-- Under the four-vertex cone deletion cover, the strict near-full range
    n<4m/3 rules out equality on odd hosts. This uses only the exact
    deletion-incidence ratio, not any graph representation assumption. -/
theorem cone_strict_deficit (n m L B : Nat) (hm : m ≤ n)
    (hL : 0 < L) (hrel : n*B=(n-m)*L) (hrange : 3*n < 4*m) :
    4*B < L := by
  have hp : 4*(n-m) < n := by omega
  have hmul := Nat.mul_lt_mul_of_pos_right hp hL
  have he : n*(4*B)=4*(n*B) := by ac_rfl
  have hn : n*(4*B)<n*L := by
    calc
      n*(4*B) = 4*(n*B) := he
      _ = (4*(n-m))*L := by rw [hrel, Nat.mul_assoc]
      _ < n*L := hmul
  exact Nat.lt_of_mul_lt_mul_left hn

/-- A stronger bound on an individual nonlocal odd host: at most four
    deletion families can cover its carousel copies. -/
theorem cone_scaled_bound (n m L B C : Nat) (hrel : n*B=(n-m)*L)
    (hc : C ≤ 4*B) : n*C ≤ 4*(n-m)*L := by
  calc
    n*C ≤ n*(4*B) := Nat.mul_le_mul_left n hc
    _ = 4*(n*B) := by ac_rfl
    _ = 4*(n-m)*L := by rw [hrel, Nat.mul_assoc]

/-- Four old degrees in a five-set after adjoining a new vertex. A regular
    extension is possible iff every old degree is 1 or 2 and the new
    incident edge bits are exactly 2-d_i. The fifth degree then equals 2. -/
theorem regular_extension (d0 d1 d2 d3 e0 e1 e2 e3 : Nat)
    (hd : d0+d1+d2+d3=6)
    (he0 : e0≤1) (he1 : e1≤1) (he2 : e2≤1) (he3 : e3≤1) :
    ((d0+e0=2 ∧ d1+e1=2 ∧ d2+e2=2 ∧ d3+e3=2 ∧
      (1-e0)+(1-e1)+(1-e2)+(1-e3)=2) ↔
    (1≤d0 ∧ d0≤2 ∧ 1≤d1 ∧ d1≤2 ∧ 1≤d2 ∧ d2≤2 ∧ 1≤d3 ∧ d3≤2 ∧
     e0=2-d0 ∧ e1=2-d1 ∧ e2=2-d2 ∧ e3=2-d3)) := by
  constructor
  · intro h
    rcases h with ⟨h0,h1,h2,h3,h4⟩
    omega
  · intro h
    rcases h with ⟨h00,h01,h10,h11,h20,h21,h30,h31,h0,h1,h2,h3⟩
    omega

/-- A deletion search with a ceiling threshold: the sum of the deletion
    counts cannot exceed length * (target-1) unless a branch survives. -/
theorem threshold_survives (xs : List Nat) (target : Nat)
    (ht : 0 < target) (hs : xs.length * (target-1) < xs.sum) :
    ∃ x ∈ xs, target ≤ x := by
  apply Classical.byContradiction
  intro h
  have hb : ∀ x ∈ xs, x ≤ target-1 := by
    intro x hx
    have hlt : ¬ target ≤ x := fun hh => h ⟨x, hx, hh⟩
    omega
  exact Nat.not_lt_of_ge (sum_le_length_mul (target-1) xs hb) hs

/-- Adjoining a vertex to an even-sized subset can create a regular
    odd subset only by the forced incident edge bits. -/
theorem forced_incident_bit (k d e : Nat) (he : e ≤ 1) :
    d+e=k ↔ (k-1≤d ∧ d≤k ∧ e=k-d) := by omega

#print axioms threshold_survives
#print axioms forced_incident_bit
#print axioms sum_eq_length_mul_forces_each
#print axioms odd_deletion_identity
#print axioms cone_strict_deficit
#print axioms cone_scaled_bound
#print axioms regular_extension
end CarouselNearFull
