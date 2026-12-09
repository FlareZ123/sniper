import Std

namespace E6Witness16

def P (q : Nat) : Nat := q^3 + q^2 + q + 1
def mu (q : Nat) : Nat := (q^3 + 1) * P q
def innerSize (q : Nat) : Nat := (q-1) * mu q
def outerSize (q : Nat) : Nat := q^5 * mu q
def innerDegree (q : Nat) : Nat := q^6
def outerDegree (q : Nat) : Nat := q^3 * P q

theorem mu_split (q : Nat) : mu q = outerDegree q + P q := by
  simp [mu, outerDegree, Nat.add_mul]

theorem inner_degree_positive (q : Nat) (hq : 2 ≤ q) : 0 < innerDegree q := by
  exact Nat.pow_pos (by omega : 0 < q)

theorem outer_degree_positive (q : Nat) (hq : 2 ≤ q) : 0 < outerDegree q := by
  unfold outerDegree P
  exact Nat.mul_pos (Nat.pow_pos (by omega : 0 < q)) (by omega)

theorem inner_degree_lt_mu (q : Nat) (hq : 2 ≤ q) : innerDegree q < mu q := by
  have h : q^3 < q^3 + 1 := Nat.lt_succ_self _
  have hP : q^3 ≤ P q := by unfold P; omega
  have hp : 0 < q^3 := Nat.pow_pos (by omega : 0 < q)
  have hs : q^3 * q^3 < (q^3+1) * q^3 := Nat.mul_lt_mul_of_pos_right h hp
  have ht : (q^3+1) * q^3 ≤ (q^3+1) * P q := Nat.mul_le_mul_left _ hP
  rw [← Nat.pow_add] at hs
  exact Nat.lt_of_lt_of_le hs ht

theorem inner_complement_positive (q : Nat) (hq : 2 ≤ q) : innerDegree q < innerSize q := by
  have h1 : 1 ≤ q-1 := by omega
  have h2 : mu q ≤ innerSize q := by
    simpa [innerSize] using Nat.mul_le_mul_right (mu q) h1
  exact Nat.lt_of_lt_of_le (inner_degree_lt_mu q hq) h2

theorem outer_complement_positive (q : Nat) (hq : 2 ≤ q) : outerDegree q < outerSize q := by
  have hP : 0 < P q := by unfold P; omega
  have hd : outerDegree q < mu q := by rw [mu_split]; omega
  have h1 : 1 ≤ q^5 := Nat.pow_pos (by omega : 0 < q)
  have h2 : mu q ≤ outerSize q := by
    simpa [outerSize] using Nat.mul_le_mul_right (mu q) h1
  exact Nat.lt_of_lt_of_le hd h2

theorem edge_complement_positive (q m : Nat) (hq : 2 ≤ q) (hm : q^7 ≤ m) : innerDegree q < m := by
  have hp : 0 < q^6 := Nat.pow_pos (by omega : 0 < q)
  have h : q^6 * 1 < q^6 * q := Nat.mul_lt_mul_of_pos_left (by omega : 1 < q) hp
  rw [Nat.mul_one, ← Nat.pow_succ] at h
  exact Nat.lt_of_lt_of_le h hm

-- A complement of a regular bipartite block of size m has degree m-d.
theorem degree_complement (m d : Nat) (h : d < m) : 0 < m-d := by omega

-- Abstract split of the neighborhood count into the polar projection
-- intersection and the exclusive external neighbors.
theorem filtered_partition_count {α : Type} (L : List α) (p : α → Bool) :
    (L.filter p).length + (L.filter (fun x => !p x)).length = L.length := by
  induction L with
  | nil => simp
  | cons a t ih =>
    cases h : p a <;> simp [h] <;> omega

-- No-cross-block edges plus regularity in each block suffice for the whole
-- side's cardinality relation (the Hall bridge is in the manuscript).
theorem external_count (n projection exclusive : Nat)
    (h : n = projection + exclusive) : exclusive = n - projection := by omega

#print axioms mu_split
#print axioms inner_degree_positive
#print axioms outer_degree_positive
#print axioms inner_degree_lt_mu
#print axioms inner_complement_positive
#print axioms outer_complement_positive
#print axioms edge_complement_positive
#print axioms degree_complement
#print axioms filtered_partition_count
#print axioms external_count

end E6Witness16
