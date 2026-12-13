import Std

namespace TriangulationMultiplicity120

/-- Independent-set incident edge count is at most the number of triangular
faces; Euler and edge partition then force n-2 edges in the complementary cover. -/
theorem core_edges (n e f eC eI : Nat) (hn : 3 ≤ n)
    (he : e + 6 = 3*n) (hf : f + 4 = 2*n)
    (hpart : e = eC + eI) (hcorner : eI ≤ f) : n-2 ≤ eC := by omega

theorem cover_two (n M eC : Nat) (h : n-2 ≤ eC) (hM : eC ≤ M) : n ≤ M+2 := by omega

/-- On at least three core vertices, the multiplicity bound and planar
simple-edge bound imply the sharp linear relation. -/
theorem cover_many (n c M eC eS : Nat) (_hc : 3 ≤ c)
    (h : n-2 ≤ eC) (hm : eC ≤ M*eS) (hs : eS ≤ 3*(c-2)) :
    n-2 ≤ (3*M)*(c-2) := by
  have h1 := Nat.mul_le_mul_left M hs
  have h2 : M*(3*(c-2)) = (3*M)*(c-2) := by ac_rfl
  omega

/-- Exact positive-integer ceiling characterization. -/
def cdiv (a b : Nat) : Nat := (a-1)/b+1

theorem cdiv_le_iff (a b k : Nat) (ha : 0 < a) (hb : 0 < b) :
    cdiv a b ≤ k ↔ a ≤ b*k := by
  unfold cdiv
  have ht := Nat.div_lt_iff_lt_mul (k := b) hb (x := a-1) (y := k)
  constructor <;> intro h
  · have hh : (a-1)/b < k := by omega
    have h' := ht.mp hh
    rw [Nat.mul_comm] at h'
    omega
  · have h' : a-1 < k*b := by rw [Nat.mul_comm]; omega
    have hh := ht.mpr h'
    omega

theorem exact_core_lower (n c M : Nat) (hn : 3 ≤ n) (hM : 0 < M) (hc : 3 ≤ c)
    (h : n-2 ≤ (3*M)*(c-2)) : 2+cdiv (n-2) (3*M) ≤ c := by
  have hh := (cdiv_le_iff (n-2) (3*M) (c-2) (by omega) (by omega)).2 h
  omega

theorem minimal_core_feasible (n M : Nat) (hn : 3 ≤ n) (hM : 0 < M) :
    let c := 2+cdiv (n-2) (3*M)
    3 ≤ c ∧ c ≤ n ∧ n-2 ≤ (3*M)*(c-2) := by
  dsimp
  have hb : 0 < 3*M := by omega
  have ha : 0 < n-2 := by omega
  have h1 : 0 < cdiv (n-2) (3*M) := by simp [cdiv]
  have h2 : n-2 ≤ (3*M)*(n-2) := by
    have hh := Nat.mul_le_mul_right (n-2) (show 1 ≤ 3*M by omega)
    simpa using hh
  have h3 := (cdiv_le_iff (n-2) (3*M) (n-2) ha hb).2 h2
  have h4 := (cdiv_le_iff (n-2) (3*M) (cdiv (n-2) (3*M)) ha hb).1 (Nat.le_refl _)
  have h5 : 2+cdiv (n-2) (3*M)-2 = cdiv (n-2) (3*M) := by omega
  rw [h5]
  omega

/-- Digon and ordinary-face insertion budgets fill every integer count up to
capacity. This is the exact arithmetic for the attaining construction. -/
theorem split_capacity (c M a : Nat) (_hc : 3 ≤ c) (_hM : 1 ≤ M)
    (h : a ≤ (M-1)*(3*c-6)+(2*c-4)) :
    ∃ d t : Nat, d+t=a ∧ d≤(M-1)*(3*c-6) ∧ t≤2*c-4 := by
  refine ⟨min a ((M-1)*(3*c-6)), a-min a ((M-1)*(3*c-6)), ?_, ?_, ?_⟩ <;> omega

theorem capacity_identity (c M : Nat) (hc : 3 ≤ c) (hM : 1 ≤ M) :
    (M-1)*(3*c-6)+(2*c-4)+c = (3*M)*(c-2)+2 := by
  have h1 : 3*c-6 = 3*(c-2) := by omega
  rw [h1]
  have h2 : (M-1)*3*(c-2) + 3*(c-2) = M*3*(c-2) := by
    have hx : M-1+1=M := by omega
    calc
      (M-1)*3*(c-2) + 3*(c-2) = ((M-1)+1)*3*(c-2) := by simp [Nat.add_mul]
      _ = M*3*(c-2) := by rw [hx]
  rw [← Nat.mul_assoc]
  have h3 : M*3*(c-2) = (3*M)*(c-2) := by ac_rfl
  omega

/-- Exact order and independent domination count for a chain of K4 blocks,
with M-1 ears on each of the six internal edges. -/
theorem block_budget (M k s : Nat) (hM : 2 ≤ M) (hs : s ≤ k) :
    let a := 6*k*(M-1)
    let n := 4*k+a
    let size := a-(3*(M-1)-1)*s
    n = (6*M-2)*k ∧ (3*M-2)*k ≤ size := by
  dsimp
  have h1 : 6*k*(M-1) + 6*k = 6*M*k := by
    have h : M-1+1=M := by omega
    calc
      6*k*(M-1)+6*k = 6*k*(M-1+1) := by simp [Nat.mul_add]
      _ = 6*M*k := by rw [h]; ac_rfl
  have h2 : (6*M-2)*k+2*k=6*M*k := by
    rw [← Nat.add_mul]; congr 1; omega
  have h3 : (3*(M-1)-1)*k+(3*M-2)*k=6*k*(M-1) := by
    rw [← Nat.add_mul]
    have h : 3*(M-1)-1+(3*M-2)=6*(M-1) := by omega
    rw [h]; ac_rfl
  have h4 := Nat.mul_le_mul_left (3*(M-1)-1) hs
  omega

#print axioms core_edges
#print axioms cover_two
#print axioms cover_many
#print axioms cdiv_le_iff
#print axioms exact_core_lower
#print axioms minimal_core_feasible
#print axioms split_capacity
#print axioms capacity_identity
#print axioms block_budget

end TriangulationMultiplicity120
