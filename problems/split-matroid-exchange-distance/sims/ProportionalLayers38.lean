import Std

namespace ProportionalLayers38

-- Fractional edge weight 1/m satisfies the residual lower bound, cross-multiplied.
theorem fractional_lower (m v n : Nat) (hm : 1 ≤ m) (hn : n ≤ m*v) :
    m*(n-(m-1)*v) ≤ n := by
  have h := Nat.mul_le_mul_left (m-1) hn
  have he : m=(m-1)+1 := by omega
  have h1 : m*n = (m-1)*n+n := by
    calc
      m*n = ((m-1)+1)*n := congrArg (·*n) he
      _ = (m-1)*n+n := by rw [Nat.add_mul, Nat.one_mul]
  have h2 : (m-1)*(m*v) = m*((m-1)*v) := by
    rw [← Nat.mul_assoc, Nat.mul_comm (m-1) m, Nat.mul_assoc]
  rw [h2] at h
  rw [Nat.mul_sub_left_distrib, h1]
  omega

-- Integral selection with the lower bound preserves all residual quotas.
theorem residual_quota (m v n x : Nat) (hx : n-(m-1)*v ≤ x) :
    n-x ≤ (m-1)*v := by omega

-- Exact feasible rows lift by concatenation of disjoint layer rows.
theorem flatten_feasible (L : List (List Nat)) (s v : Nat) (p : Nat → Bool)
    (hlen : ∀ l ∈ L, l.length = s)
    (hcap : ∀ l ∈ L, List.countP p l ≤ v)
    (hnd : ∀ l ∈ L, l.Nodup)
    (hdisj : L.Pairwise (fun a b => ∀ x ∈ a, ∀ y ∈ b, x ≠ y)) :
    L.flatten.length = L.length*s ∧ List.countP p L.flatten ≤ L.length*v ∧ L.flatten.Nodup := by
  induction L with
  | nil => simp
  | cons a t ih =>
    have htlen : ∀ l ∈ t, l.length = s := fun l hl => hlen l (List.mem_cons_of_mem _ hl)
    have htcap : ∀ l ∈ t, List.countP p l ≤ v := fun l hl => hcap l (List.mem_cons_of_mem _ hl)
    have htnd : ∀ l ∈ t, l.Nodup := fun l hl => hnd l (List.mem_cons_of_mem _ hl)
    have hpair := List.pairwise_cons.mp hdisj
    have H := ih htlen htcap htnd hpair.2
    have hal := hlen a (by simp)
    have hac := hcap a (by simp)
    have han := hnd a (by simp)
    rw [List.flatten_cons, List.length_append, List.countP_append, List.length_cons,
        H.1, hal, Nat.add_mul, Nat.one_mul, Nat.add_mul, Nat.one_mul]
    refine ⟨Nat.add_comm _ _, ?_, List.nodup_append.mpr ⟨han,H.2.2,?_⟩⟩
    · omega
    · intro x hx y hy
      obtain ⟨b,hb,hyb⟩ := List.mem_flatten.mp hy
      exact hpair.1 b hb x hx y hyb

-- Actual removal/insertion membership lifts through unchanged disjoint layers.
theorem lift_membership (old new frozen : List Nat) (a b : Nat)
    (ha : a ∉ frozen)
    (hstep : ∀ x, x ∈ new ↔ x=b ∨ (x∈old ∧ x≠a)) :
    ∀ x, x ∈ new++frozen ↔ x=b ∨ (x∈old++frozen ∧ x≠a) := by
  intro x
  rw [List.mem_append, List.mem_append, hstep]
  by_cases h : x=a
  · subst x
    simp [ha]
  · simp [h]
    constructor
    · intro h0
      rcases h0 with (h0|h0)|h0
      · exact Or.inl h0
      · exact Or.inr (Or.inl h0)
      · exact Or.inr (Or.inr h0)
    · intro h0
      rcases h0 with h0|(h0|h0)
      · exact Or.inl (Or.inl h0)
      · exact Or.inl (Or.inr h0)
      · exact Or.inr h0

-- Every local path is charged its layer rank times k-1.
theorem layer_cost (costs : List Nat) (s k : Nat)
    (h : ∀ c ∈ costs, c ≤ s*(k-1)) :
    costs.sum ≤ (costs.length*s)*(k-1) := by
  induction costs with
  | nil => simp
  | cons a t ih =>
    have ha := h a (by simp)
    have ht := ih (fun c hc => h c (List.mem_cons_of_mem _ hc))
    rw [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul, Nat.add_mul]
    omega

-- The nonproportional layer obstruction has four demanded edges, only three slots.
theorem nonproportional_hall (b0 b1 x0 x1 x2 : Nat)
    (h0 : 2≤b0) (h1 : 2≤b1) (hx0 : x0≤1) (hx1 : x1≤1) (hx2 : x2≤1) :
    b0+b1 > x0+x1+x2 := by omega

#print axioms fractional_lower
#print axioms residual_quota
#print axioms flatten_feasible
#print axioms lift_membership
#print axioms layer_cost
#print axioms nonproportional_hall
end ProportionalLayers38
