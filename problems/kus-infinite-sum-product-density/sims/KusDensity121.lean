import Std

namespace KusDensity121

def count (p : Nat → Bool) (n : Nat) : Nat := (List.range n).countP p

theorem union_count (p q : Nat → Bool) (xs : List Nat) :
    xs.countP (fun n => p n || q n) ≤ xs.countP p + xs.countP q := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.countP_cons]
    cases hp : p x <;> cases hq : q x <;> simp_all <;> omega

theorem finite_union_count (ps : List (Nat → Bool)) (xs : List Nat) :
    xs.countP (fun n => ps.any (fun p => p n)) ≤ (ps.map (fun p => xs.countP p)).sum := by
  induction ps with
  | nil => simp [List.countP_false]
  | cons p ps ih =>
    simp only [List.any_cons, List.map_cons, List.sum_cons]
    have h := union_count p (fun n => ps.any (fun q => q n)) xs
    omega

theorem prefix_split (p : Nat → Bool) (n m : Nat) :
    count p (n + m) = count p n + count (fun x => p (n + x)) m := by
  simp [count, List.range_add, Function.comp_def]

theorem periodic_shift (p : Nat → Bool) (M : Nat)
    (hp : ∀ x, p (M + x) = p x) (q x : Nat) :
    p (M * q + x) = p x := by
  induction q with
  | zero => simp
  | succ q ih =>
    rw [Nat.mul_succ, show M * q + M + x = M + (M * q + x) by omega, hp, ih]

theorem periodic_blocks (p : Nat → Bool) (M : Nat)
    (hp : ∀ x, p (M + x) = p x) (q : Nat) :
    count p (M * q) = q * count p M := by
  induction q with
  | zero => simp [count]
  | succ q ih =>
    rw [Nat.mul_succ, prefix_split, ih, Nat.succ_mul]
    congr 1
    apply List.countP_congr
    intro x _
    rw [periodic_shift p M hp q x]

theorem periodic_prefix_bound (p : Nat → Bool) (M : Nat) (hM : 0 < M)
    (hp : ∀ x, p (M + x) = p x) (X : Nat) :
    count p X ≤ (X / M) * count p M + M := by
  have hsplit := Nat.div_add_mod X M
  have hrem := Nat.mod_lt X hM
  have htail : count (fun x => p (M * (X / M) + x)) (X % M) ≤ X % M := by
    simpa [count] using (List.countP_le_length (p := fun x => p (M * (X / M) + x)) (l := List.range (X % M)))
  calc
    count p X = count p (M * (X / M) + X % M) := by rw [hsplit]
    _ = count p (M * (X / M)) + count (fun x => p (M * (X / M) + x)) (X % M) := prefix_split p _ _
    _ ≤ (X / M) * count p M + M := by rw [periodic_blocks p M hp]; omega

-- Integer-scaled form of #bad <= epsilon X + M, and <= 2 epsilon X after activation.
theorem activated_scaled_bound (p : Nat → Bool) (M D E X : Nat)
    (hM : 0 < M) (hp : ∀ x, p (M + x) = p x)
    (hbad : D * count p M ≤ E * M) (hactivate : D * M ≤ E * X) :
    D * count p X ≤ 2 * E * X := by
  have h := Nat.mul_le_mul_left D (periodic_prefix_bound p M hM hp X)
  have hb := Nat.mul_le_mul_left (X / M) hbad
  have hx : M * (X / M) ≤ X := by
    have he := Nat.div_add_mod X M
    omega
  have hm := Nat.mul_le_mul_left E hx
  rw [Nat.mul_add, Nat.mul_left_comm D (X / M)] at h
  rw [Nat.mul_left_comm (X / M) E M, Nat.mul_comm (X / M) M] at hb
  rw [Nat.mul_assoc, Nat.two_mul]
  omega

-- Literal unbounded subsets of the positive integers.
def UnboundedPos (B : Nat → Prop) : Prop := ∀ n, ∃ b, n < b ∧ B b

theorem product_rectangle_impossible
    (A B C : Nat → Prop) (v : Nat → Nat → Nat) (lo hi cut : Nat → Nat)
    (hgap : ∀ j, hi j < 2 * lo j)
    (hadd : ∀ j b c, 0 < b → 0 < c → v j (b * c) = v j b + v j c)
    (havoid : ∀ b c, 0 < b → 0 < c → ∃ j, v j b = 0 ∧ v j c = 0)
    (hwindow : ∀ j n, cut j ≤ n → A n → lo j ≤ v j n ∧ v j n ≤ hi j)
    (hB : UnboundedPos B) (hC : UnboundedPos C) :
    ¬ (∀ b c, B b → C c → A (b * c)) := by
  intro hrect
  obtain ⟨b0, hb0, hBb0⟩ := hB 0
  obtain ⟨c0, hc0, hCc0⟩ := hC 0
  obtain ⟨j, hvb0, hvc0⟩ := havoid b0 c0 hb0 hc0
  obtain ⟨b, hb, hBb⟩ := hB (cut j)
  obtain ⟨c, hc, hCc⟩ := hC (cut j)
  have hbpos : 0 < b := by omega
  have hcpos : 0 < c := by omega
  have h1 : cut j ≤ b * c0 := by
    have := Nat.le_mul_of_pos_right b hc0
    omega
  have h2 : cut j ≤ b0 * c := by
    have := Nat.le_mul_of_pos_left c hb0
    omega
  have h3 : cut j ≤ b * c := by
    have := Nat.le_mul_of_pos_right b hcpos
    omega
  have e1 := (hwindow j _ h1 (hrect b c0 hBb hCc0)).1
  have e2 := (hwindow j _ h2 (hrect b0 c hBb0 hCc)).1
  have e3 := (hwindow j _ h3 (hrect b c hBb hCc)).2
  rw [hadd j b c0 hbpos hc0, hvc0, Nat.add_zero] at e1
  rw [hadd j b0 c hb0 hcpos, hvb0, Nat.zero_add] at e2
  rw [hadd j b c hbpos hcpos] at e3
  have := hgap j
  omega

-- Q1.7 combinatorial conclusion from the analytic eventual-separation property.
theorem sum_product_rectangle_impossible
    (A B C : Nat → Prop) (h : Nat → Int)
    (hmul : ∀ b c, h (b*c) = h b * h c)
    (hneg : ∀ x, A x → h x = -1)
    (hsep : ∀ c c0, 0 < c → 0 < c0 → ∃ N, ∀ b, N ≤ b → A (b+c0) → A (b*c) → h c = 1)
    (hB : UnboundedPos B) (hC : UnboundedPos C) :
    ¬ ((∀ b c, B b → C c → A (b+c)) ∧ (∀ b c, B b → C c → A (b*c))) := by
  rintro ⟨hs, hp⟩
  obtain ⟨b0, hb0, hBb0⟩ := hB 0
  obtain ⟨c0, hc0, hCc0⟩ := hC 0
  obtain ⟨N, hN⟩ := hsep c0 c0 hc0 hc0
  obtain ⟨b, hb, hBb⟩ := hB N
  have hc1 := hN b (by omega) (hs b c0 hBb hCc0) (hp b c0 hBb hCc0)
  obtain ⟨M, hM⟩ := hsep b b0 (by omega) hb0
  obtain ⟨c, hc, hCc⟩ := hC M
  have hb1 := hM c (by omega) (by rw [Nat.add_comm]; exact hs b0 c hBb0 hCc)
    (by rw [Nat.mul_comm]; exact hp b c hBb hCc)
  have hz := hneg (b*c0) (hp b c0 hBb hCc0)
  rw [hmul, hb1, hc1] at hz
  omega

#print axioms periodic_prefix_bound
#print axioms activated_scaled_bound
#print axioms product_rectangle_impossible
#print axioms sum_product_rectangle_impossible

end KusDensity121
