import Lean

/- Supporting scalar arithmetic for the prime-core cyclic-convolution gate.
   The Fourier/cyclotomic identities are proved in the manuscript. -/

def pairSum (xs : List (Nat × Nat)) : Nat :=
  (xs.map (fun x => x.1 * x.2)).sum

theorem convolution_bound (xs : List (Nat × Nat)) (B : Nat)
    (h : ∀ x ∈ xs, x.1 ≤ B) :
    pairSum xs ≤ B * (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp [pairSum]
  | cons a xs ih =>
    have ha : a.1 ≤ B := h a (by simp)
    have ht : ∀ x ∈ xs, x.1 ≤ B := by
      intro x hx
      exact h x (by simp [hx])
    have h1 := Nat.mul_le_mul_right a.2 ha
    have h2 := ih ht
    simp only [pairSum, List.map_cons, List.sum_cons] at *
    rw [Nat.mul_add]
    omega

theorem sum_bound (xs : List Nat) (B : Nat)
    (h : ∀ x ∈ xs, x ≤ B) : xs.sum ≤ xs.length * B := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : a ≤ B := h a (by simp)
    have ht : ∀ x ∈ xs, x ≤ B := by
      intro x hx
      exact h x (by simp [hx])
    have h2 := ih ht
    simp only [List.sum_cons, List.length_cons]
    rw [Nat.add_mul, Nat.one_mul]
    omega

theorem centered_table (q x s B : Nat)
    (hx : x ≤ B) (hs : s ≤ q * B) :
    (Int.ofNat q * Int.ofNat x - Int.ofNat s).natAbs ≤ q*B := by
  have hqx : q*x ≤ q*B := Nat.mul_le_mul_left q hx
  have hqxi : (q : Int) * (x : Int) ≤ (q : Int) * (B : Int) := by exact_mod_cast hqx
  have hsi : (s : Int) ≤ (q : Int) * (B : Int) := by exact_mod_cast hs
  have hpos : 0 ≤ (q : Int) * (x : Int) := Int.mul_nonneg (by omega) (by omega)
  have hB : 0 ≤ (q : Int) * (B : Int) := Int.mul_nonneg (by omega) (by omega)
  have hleft : -((q : Int) * (B : Int)) ≤ (q : Int)*(x : Int)-(s : Int) := by omega
  have hright : (q : Int)*(x : Int)-(s : Int) ≤ (q : Int)*(B : Int) := by omega
  apply Int.ofNat_le.mp
  change (↑(((q : Int) * (x : Int) - (s : Int)).natAbs) : Int) ≤ ↑(q*B)
  rw [Int.natCast_mul]
  by_cases hsgn : 0 ≤ (q : Int)*(x : Int)-(s : Int)
  · rw [Int.natAbs_of_nonneg hsgn]
    exact hright
  · have hneg : (q : Int)*(x : Int)-(s : Int) ≤ 0 := by omega
    rw [Int.ofNat_natAbs_of_nonpos hneg]
    omega

/- A core mean mu<=1 plus a centered numerator bounded by T/M;
   if M>=T the cleared upper bound is at most 2. -/
theorem threshold_gate (M T : Nat) (h : T ≤ M) : M+T ≤ 2*M := by omega

theorem tower_gate (M x s q : Nat)
    (hx : x ≤ M) (hs : s ≤ q*M) : q*x+s ≤ 2*q*M := by
  have hxq := Nat.mul_le_mul_left q hx
  rw [Nat.mul_assoc]
  omega

theorem dense_power (p a v J : Nat) (hp : 1 ≤ p) (h : a ≤ J*v) :
    p^a ≤ (p^v)^J := by
  have h1 : p^a ≤ p^(J*v) := Nat.pow_le_pow_right hp h
  rw [Nat.mul_comm J v] at h1
  rw [Nat.pow_mul] at h1
  exact h1

theorem product_bound (xs : List (Nat × Nat))
    (h : ∀ x ∈ xs, x.1 ≤ x.2) :
    (xs.map Prod.fst).prod ≤ (xs.map Prod.snd).prod := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha : a.1 ≤ a.2 := h a (by simp)
    have ht : ∀ x ∈ xs, x.1 ≤ x.2 := by
      intro x hx
      exact h x (by simp [hx])
    simp only [List.map_cons, List.prod_cons]
    exact Nat.mul_le_mul ha (ih ht)

#print axioms convolution_bound
#print axioms sum_bound
#print axioms centered_table
#print axioms threshold_gate
#print axioms tower_gate
#print axioms dense_power
#print axioms product_bound
