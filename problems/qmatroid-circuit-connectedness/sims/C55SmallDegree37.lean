import Std.Tactic

/- Numeric and logical core of the small-ground-dimension and small-extension
   C55 theorem. The actual field multiplication, affine spaces and Kneser
   theorem are handled in the accompanying analytic manuscript. -/
namespace C55SmallDegree37

theorem star_sum (p : List (Nat × Nat))
    (h : ∀ x ∈ p, 2 ≤ x.1 + x.2) :
    2 * p.length ≤ (p.map Prod.fst).sum + (p.map Prod.snd).sum := by
  induction p with
  | nil => simp
  | cons x xs ih =>
    have hx : 2 ≤ x.1 + x.2 := h x (by simp)
    have ht : ∀ y ∈ xs, 2 ≤ y.1 + y.2 := by
      intro y hy
      exact h y (by simp [hy])
    have hi := ih ht
    simp only [List.length_cons, List.map_cons, List.sum_cons]
    omega

theorem star_excess (R s a t : Nat) (hr : 2 ≤ R)
    (h : 2*(R-1) ≤ a+t) (hcap : a+t ≤ s) : R ≤ s := by omega

theorem failed_partition_size (R n s : Nat) (decomp : n = 2*R+s)
    (excess : R ≤ s) : 3*R ≤ n := by omega

theorem small_corank_contraction (n R f m q : Nat)
    (hn : n ≤ R+3) (hq : 2 ≤ q)
    (hqdef : q+f=R) (hquot : m+f ≤ n) : m < 3*q := by omega

theorem quotient_degree_five (m e : Nat) (he : e ≤ 5) :
    e < m ∨ m ≤ 5 := by omega

theorem small_product_stabilizer (e s : Nat) (he : 2 ≤ e)
    (hs : 3 ≤ s ∧ s ≤ 4) (divides : e ∣ s) :
    (e=3 ∧ s=3) ∨ (e=4 ∧ s=4) ∨ (e=2 ∧ s=4) := by
  have hle : e ≤ s := Nat.le_of_dvd (by omega) divides
  have hecases : e=2 ∨ e=3 ∨ e=4 := by omega
  have hscases : s=3 ∨ s=4 := by omega
  rcases hecases with h | h | h <;> rcases hscases with h' | h' <;>
    subst e <;> subst s <;> omega

theorem stabilizer_span_full (a b : Nat) (ha : 3 ≤ a) (hb : a ≤ 4)
    (even : 2 ∣ a) (hba : b=4) : a=b := by omega

theorem field_degree_from_common_block (d n R : Nat) (hd : 2 ≤ d)
    (hn : n ≤ R+3) (hR : 3 ≤ R) (cap : d*R ≤ n) : d=2 ∧ R=3 ∧ n=6 := by
  have h : 2*R ≤ d*R := Nat.mul_le_mul_right R hd
  have hr : R=3 := by omega
  subst R
  omega

theorem saturated_circuit_lift (d c t : Nat) (hd : 2 ≤ d)
    (hc : 3 ≤ c) (ht : 1 ≤ t ∧ t ≤ 2) : c-1 ≤ d*(c-t) := by
  have h : 2*(c-t) ≤ d*(c-t) := Nat.mul_le_mul_right (c-t) hd
  omega

theorem quadratic_circuit_cut (c p t : Nat) (hc : c=3)
    (hp : p=2) (ht : t=1) : p<c ∧ t<p := by omega

#print axioms star_sum
#print axioms star_excess
#print axioms failed_partition_size
#print axioms small_corank_contraction
#print axioms quotient_degree_five
#print axioms small_product_stabilizer
#print axioms stabilizer_span_full
#print axioms field_degree_from_common_block
#print axioms saturated_circuit_lift
#print axioms quadratic_circuit_cut
end C55SmallDegree37
