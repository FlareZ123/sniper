import Std

/-! Kernel-checked combinatorial and degree-budget lemmas for the analytic
central-polynomial proof in im-results/central-polynomial-bound-agent43.md.
No finite-field or matrix-algebra formalization is claimed by this file. -/
namespace P9Agent43

/-- The nonvanishing two Vandermonde factors force a path to close: the
last label is in the first exhaustive list but cannot be in its interior. -/
theorem vandermonde_path_closes {α : Type} (a b : α) (middle : List α)
    (exhausts : ∀ x : α, x ∈ a :: middle)
    (lastDistinct : (middle ++ [b]).Nodup) : b = a := by
  rcases List.mem_cons.mp (exhausts b) with h | h
  · exact h
  · exact False.elim ((List.nodup_append.mp lastDistinct).2.2 b h b (by simp) rfl)

/-- Abstract degree accounting for iterated scaled scalar multiplication. -/
theorem product_degree {α : Type} (mul : α → α → α)
    (good : α → Nat → Prop) (C K : Nat)
    (combine : ∀ a b i j, good a i → good b j → good (mul a b) (i+j+C))
    (mono : ∀ a i j, i ≤ j → good a i → good a j)
    (a : α) (xs : List α) (ha : good a K)
    (hx : ∀ x ∈ xs, good x K) :
    good (xs.foldl mul a) ((xs.length+1)*(K+C)) := by
  induction xs generalizing a with
  | nil =>
    simpa using mono a K (K+C) (by omega) ha
  | cons x xs ih =>
    -- Use a direct more general fold bound with the initial degree allowed to vary.
    have foldBound : ∀ (ys : List α) (z : α) (B : Nat), good z B →
        (∀ y ∈ ys, good y K) → good (ys.foldl mul z) (B + ys.length*(K+C)) := by
      intro ys
      induction ys with
      | nil => intro z B hz _; simpa using hz
      | cons y ys ih' =>
        intro z B hz hy
        have hy' := hy y (by simp)
        have htail : ∀ y' ∈ ys, good y' K := fun y' hy' => hy y' (by simp [hy'])
        have h := ih' (mul z y) (B+K+C) (combine z y B K hz hy') htail
        simpa [List.foldl, Nat.succ_mul, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using h
    have h := foldBound (x :: xs) a K ha hx
    exact mono _ _ _ (by simp [Nat.add_mul, Nat.add_assoc]; omega) h

/-- The score is at least e-1, and its size is controlled by the ideal dimension. -/
theorem score_bounds (e t d : Nat) (he : 0 < e) (ht : 0 < t)
    (hd : e*t ≤ d) : e-1 ≤ (e-1)*t ∧ (e-1)*t ≤ d ∧ e ≤ d := by
  exact ⟨Nat.le_mul_of_pos_right (e-1) ht,
    Nat.le_trans (Nat.mul_le_mul_right t (by omega)) hd,
    Nat.le_trans (Nat.le_mul_of_pos_right e ht) hd⟩

/-- The central-selector cost absorbs the field-size exponent, uniformly for q≥2. -/
theorem selector_envelope (q d e t : Nat) (hq : 2 ≤ q)
    (he : 0 < e) (ht : 0 < t) (hd : e*t ≤ d) :
    2^(d-(e-1)*t) * q^e ≤ 2*q^d := by
  obtain ⟨hs, _, hed⟩ := score_bounds e t d he ht hd
  have hsub : d-(e-1)*t ≤ (d-e)+1 := by omega
  calc
    2^(d-(e-1)*t)*q^e ≤ 2^((d-e)+1)*q^e :=
      Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) hsub)
    _ = 2*(2^(d-e)*q^e) := by rw [Nat.pow_succ]; ac_rfl
    _ ≤ 2*(q^(d-e)*q^e) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hq _))
    _ = 2*q^d := by rw [← Nat.pow_add, Nat.sub_add_cancel hed]

/-- Cost of generating all scalar coefficients from a field of degree m:
initial defect ≤2C, scaled product overhead 3C, a unit obtained in ≤m
products and an E0-coefficient operation, structure constants in two such
unit costs and a product. A final word of ≤m generators plus one coordinate
extraction costs at most 19m²C. -/
theorem local_scalar_budget (m C : Nat) (hm : 1 ≤ m) :
    let unit := m*(2*C+3*C)+C
    let gen := 2*unit+3*C
    m*(gen+3*C)+C ≤ 19*m*m*C := by
  dsimp
  have hC : C ≤ m*C := Nat.le_mul_of_pos_left C (by omega)
  have hu : m*(2*C+3*C)+C ≤ 6*m*C := by
    rw [Nat.mul_add, ← Nat.mul_assoc, ← Nat.mul_assoc]
    have h2 : m*2*C = 2*(m*C) := by ac_rfl
    have h3 : m*3*C = 3*(m*C) := by ac_rfl
    have h6 : 6*m*C = 6*(m*C) := by ac_rfl
    rw [h2,h3,h6]
    omega
  have hg : 2*(m*(2*C+3*C)+C)+3*C ≤ 15*m*C := by
    have h := Nat.mul_le_mul_left 2 hu
    rw [show 6*m*C = 6*(m*C) by ac_rfl] at h
    rw [show 15*m*C = 15*(m*C) by ac_rfl]
    omega
  have hinner : 2*(m*(2*C+3*C)+C)+3*C+3*C ≤ 18*m*C := by
    rw [show 18*m*C = 18*(m*C) by ac_rfl]
    rw [show 15*m*C = 15*(m*C) by ac_rfl] at hg
    omega
  have houter := Nat.mul_le_mul_left m hinner
  rw [show m*(18*m*C) = 18*m*m*C by ac_rfl] at houter
  have hCC : C ≤ m*m*C := Nat.le_mul_of_pos_left C (Nat.mul_pos (by omega) (by omega))
  rw [show 18*m*m*C = 18*(m*m*C) by ac_rfl] at houter
  rw [show 19*m*m*C = 19*(m*m*C) by ac_rfl]
  omega

/-- A uniform recurrence cost bound; q=2 is included without a geometric-series division. -/
theorem unroll (A : Nat → Nat) (d q M : Nat) (hq : 2 ≤ q)
    (h0 : A 0 ≤ 1) (hs : ∀ k, k < d → A (k+1) ≤ 2*A k + M*q^(k+1)) :
    ∀ k, k ≤ d → A k ≤ (1+M*k)*q^k := by
  intro k
  induction k with
  | zero => intro _; simpa using h0
  | succ k ih =>
    intro hk
    have h := ih (by omega)
    have hh := hs k (by omega)
    calc
      A (k+1) ≤ 2*A k + M*q^(k+1) := hh
      _ ≤ q*((1+M*k)*q^k) + M*q^(k+1) :=
        Nat.add_le_add_right (Nat.mul_le_mul hq h) _
      _ = (1+M*(k+1))*q^(k+1) := by
        rw [Nat.mul_succ, ← Nat.add_assoc 1 (M*k) M, Nat.add_mul (1+M*k) M, Nat.pow_succ]
        congr 1
        ac_rfl

/-- Explicit final polynomial factor for M=1000*d^13*(n+d²). -/
theorem final_factor (d n : Nat) (hd : 1 ≤ d) (hn : 1 ≤ n) :
    1+1000*d^13*(n+d*d)*d ≤ 2001*d^16*n := by
  have h1 : 1 ≤ d*d := Nat.mul_pos (by omega) (by omega)
  have h2 : n ≤ n*(d*d) := Nat.le_mul_of_pos_right n (by omega)
  have h3 : d*d ≤ n*(d*d) := Nat.le_mul_of_pos_left (d*d) (by omega)
  have h4 : n+d*d ≤ 2*(n*(d*d)) := by omega
  have h5 := Nat.mul_le_mul_right d (Nat.mul_le_mul_left (1000*d^13) h4)
  have h6 : 1000*d^13*(2*(n*(d*d)))*d = 2000*d^16*n := by
    rw [show (16:Nat) = 13+1+1+1 by decide, Nat.pow_add, Nat.pow_add, Nat.pow_add]
    simp only [Nat.pow_one]
    rw [← show (1000:Nat)*2 = 2000 by decide]
    ac_rfl
  rw [h6] at h5
  have h7 : 1 ≤ d^16*n := Nat.mul_pos (Nat.pow_pos (by omega : 0 < d)) (by omega)
  rw [show 2000*d^16*n = 2000*(d^16*n) by ac_rfl] at h5
  rw [show 2001*d^16*n = 2001*(d^16*n) by ac_rfl]
  omega

#print axioms vandermonde_path_closes
#print axioms product_degree
#print axioms score_bounds
#print axioms selector_envelope
#print axioms local_scalar_budget
#print axioms unroll
#print axioms final_factor
end P9Agent43
