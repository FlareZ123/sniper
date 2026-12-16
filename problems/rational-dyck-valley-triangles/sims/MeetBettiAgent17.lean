import Std

namespace MeetBettiAgent17

/-- A list of antichain layer sizes with a budget, degree, and product lower bound. -/
def LayerWitness (n k v : Nat) (ls : List Nat) : Prop :=
  ls.length = k ∧ ls.sum ≤ n ∧ (∀ s ∈ ls, 2 ≤ s) ∧ v ≤ (ls.map (· - 1)).prod

/-- The arithmetic recurrence step: if each positive child has a layer witness,
then the sum has a witness obtained by adjoining one layer to a largest child.
The parent charges the number of children plus one vertex. -/
theorem layer_step (vals : List Nat) (n k : Nat)
    (hb : vals.length + 1 ≤ n)
    (hw : ∀ v ∈ vals, 0 < v → ∃ ls, LayerWitness (n - (vals.length + 1)) k v ls)
    (hp : 0 < vals.sum) : ∃ ls, LayerWitness n (k+1) vals.sum ls := by
  have hn : vals ≠ [] := by intro h; simp [h] at hp
  let v := vals.max hn
  have hm : v ∈ vals := List.max_mem hn
  have hv : vals.sum ≤ v * vals.length := List.sum_le_max_mul_length_nat hn
  have hvp : 0 < v := by
    by_cases hz : v = 0
    · simp [hz] at hv
      omega
    · omega
  obtain ⟨ls, hl, hs, ha, hprod⟩ := hw v hm hvp
  refine ⟨(vals.length+1)::ls, ?_, ?_, ?_, ?_⟩
  · simp [hl]
  · simp only [List.sum_cons]
    omega
  · intro s hs'
    simp only [List.mem_cons] at hs'
    rcases hs' with h|h
    · subst s; cases vals with
      | nil => contradiction
      | cons a rest => simp
    · exact ha s h
  · simp only [List.map_cons, List.prod_cons]
    have he : vals.length + 1 - 1 = vals.length := by omega
    rw [he]
    calc
      vals.sum ≤ v * vals.length := hv
      _ = vals.length * v := Nat.mul_comm ..
      _ ≤ vals.length * (ls.map (· - 1)).prod := Nat.mul_le_mul_left _ hprod

/-- A witness remains valid when the available budget increases. -/
theorem witness_mono {n m k v : Nat} {ls : List Nat} (h : LayerWitness n k v ls) (hn : n ≤ m) :
    LayerWitness m k v ls := by
  obtain ⟨hl, hs, ha, hp⟩ := h
  exact ⟨hl, Nat.le_trans hs hn, ha, hp⟩

/-- Universal coefficient witness for any numerical upper-filter recurrence with the
meet-closed size-decrease rule. The topology-to-recurrence bridge is analytic. -/
theorem recurrence_witness {σ : Type} (size : σ → Nat) (children : σ → List σ)
    (betti : σ → Nat → Nat)
    (hzero : ∀ s, betti s 0 = if size s = 0 then 1 else 0)
    (hrec : ∀ s k, betti s (k+1) = ((children s).map (fun c => betti c k)).sum)
    (hparent : ∀ s, children s ≠ [] → (children s).length+1 ≤ size s)
    (hchild : ∀ s c, c ∈ children s → size c ≤ size s - ((children s).length+1)) :
    ∀ k s, 0 < betti s k → ∃ ls, LayerWitness (size s) k (betti s k) ls := by
  intro k
  induction k with
  | zero =>
    intro s hp
    rw [hzero] at hp ⊢
    by_cases hz : size s = 0
    · simp [hz, LayerWitness]
    · simp [hz] at hp
  | succ k ih =>
    intro s hp
    rw [hrec] at hp ⊢
    let vals := (children s).map (fun c => betti c k)
    have hlen : vals.length = (children s).length := by simp [vals]
    have hc : children s ≠ [] := by
      intro he
      simp [he] at hp
    apply layer_step vals (size s) k
    · rw [hlen]; exact hparent s hc
    · intro v hm hv
      obtain ⟨c, hcm, heq⟩ := List.mem_map.mp hm
      subst v
      obtain ⟨ls, hw⟩ := ih c hv
      exact ⟨ls, witness_mono hw (by rw [hlen]; exact hchild s c hcm)⟩
    · exact hp

/-- The total-Betti recurrence admits a single layer witness, even if its
nonzero homology is in multiple dimensions. -/
theorem total_witness {σ : Type} (size : σ → Nat) (children : σ → List σ)
    (total : σ → Nat)
    (hzero : ∀ s, size s = 0 → total s = 1)
    (hrec : ∀ s, 0 < size s → total s = ((children s).map total).sum)
    (hparent : ∀ s, children s ≠ [] → (children s).length+1 ≤ size s)
    (hchild : ∀ s c, c ∈ children s → size c ≤ size s - ((children s).length+1)) :
    ∀ n s, size s = n → 0 < total s → ∃ k ls, LayerWitness n k (total s) ls := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro s hs hp
    by_cases hz : n = 0
    · have hzs : size s = 0 := by omega
      rw [hzero s hzs]
      exact ⟨0, [], by simp [LayerWitness]⟩
    · have hpos : 0 < size s := by omega
      rw [hrec s hpos] at hp ⊢
      let vals := (children s).map total
      have hl : vals.length = (children s).length := by simp [vals]
      have hn : vals ≠ [] := by intro he; simp [vals] at he; simp [he] at hp
      have hc : children s ≠ [] := by intro he; apply hn; simp [vals, he]
      let v := vals.max hn
      have hm : v ∈ vals := List.max_mem hn
      have hv : vals.sum ≤ v * vals.length := List.sum_le_max_mul_length_nat hn
      have hvp : 0 < v := by
        by_cases he : v = 0
        · simp [he] at hv; change 0 < vals.sum at hp; omega
        · omega
      obtain ⟨c, hcm, heq⟩ := List.mem_map.mp hm
      have hbudget := hchild s c hcm
      have hsmall : size c < n := by omega
      obtain ⟨k, ls, hw⟩ := ih (size c) hsmall c rfl (by rw [heq]; exact hvp)
      obtain ⟨hkl, hsum, hmin, hprod⟩ := hw
      have hb := hparent s hc
      refine ⟨k+1, (vals.length+1)::ls, ?_, ?_, ?_, ?_⟩
      · simp [hkl]
      · simp only [List.sum_cons]; omega
      · intro t ht
        simp only [List.mem_cons] at ht
        rcases ht with ht|ht
        · subst t
          have hlenpos : 0 < vals.length := List.length_pos_iff.mpr hn
          omega
        · exact hmin t ht
      · change vals.sum ≤ (((vals.length+1)::ls).map (·-1)).prod
        simp only [List.map_cons, List.prod_cons]
        have hsub : vals.length+1-1=vals.length := by omega
        rw [hsub]
        calc
          vals.sum ≤ v * vals.length := hv
          _ = vals.length * total c := by rw [heq, Nat.mul_comm]
          _ ≤ vals.length * (ls.map (·-1)).prod := Nat.mul_le_mul_left _ hprod

/-- Every possible positive degree k witness uses at least 2k vertices. -/
theorem layers_sum_ge (ls : List Nat) (h : ∀ s ∈ ls, 2 ≤ s) : 2*ls.length ≤ ls.sum := by
  induction ls with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ s ∈ xs, 2 ≤ s := fun s hs => h s (by simp [hs])
    have hi := ih ht
    simp only [List.length_cons, List.sum_cons]
    omega

theorem support_bound {n k v : Nat} {ls : List Nat} (h : LayerWitness n k v ls) : 2*k ≤ n := by
  obtain ⟨hl, hs, ha, _⟩ := h
  have := layers_sum_ge ls ha
  omega

/-- Integer balancing strictly increases a pair product whenever the factors differ by at least 2. -/
theorem pair_smoothing (a b : Nat) (h : a+2 ≤ b) : a*b < (a+1)*(b-1) := by
  obtain ⟨d, hd⟩ := Nat.exists_eq_add_of_le h
  rw [hd]
  have he : a + 2 + d - 1 = a + 1 + d := by omega
  rw [he]
  simp only [Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
  omega

/-- Large cost layers can always split into a layer of size four and a remainder. -/
theorem split_large (s : Nat) (h : 8 ≤ s) : s-1 < 3*(s-5) := by omega

/-- A dimension-independent exponential bound in integral fifth powers. -/
theorem factor_bound (s : Nat) (h : 2 ≤ s) : (s-1)^5 ≤ 4^s := by
  by_cases hs : s ≤ 7
  · have hh : s = 2 ∨ s = 3 ∨ s = 4 ∨ s = 5 ∨ s = 6 ∨ s = 7 := by omega
    rcases hh with hh|hh|hh|hh|hh|hh <;> subst s <;> decide
  · have hh : 8 ≤ s := by omega
    have hlt : s - 5 < s := by omega
    have hh2 : 2 ≤ s-4 := by omega
    have hrec : (s-4-1)^5 ≤ 4^(s-4) := factor_bound (s-4) hh2
    have hsplit : s-1 ≤ 3*(s-4-1) := by omega
    calc
      (s-1)^5 ≤ (3*(s-4-1))^5 := Nat.pow_le_pow_left hsplit _
      _ = 3^5*(s-4-1)^5 := by rw [Nat.mul_pow]
      _ ≤ 4^4*4^(s-4) := Nat.mul_le_mul (by decide) hrec
      _ = 4^s := by rw [← Nat.pow_add]; congr 1; omega
termination_by s

theorem layers_exponential (ls : List Nat) (h : ∀ s ∈ ls, 2 ≤ s) :
    ((ls.map (·-1)).prod)^5 ≤ 4^ls.sum := by
  induction ls with
  | nil => decide
  | cons a xs ih =>
    have ha := h a (by simp)
    have ht : ∀ s ∈ xs, 2 ≤ s := fun s hs => h s (by simp [hs])
    simp only [List.map_cons, List.prod_cons, List.sum_cons, Nat.mul_pow, Nat.pow_add]
    exact Nat.mul_le_mul (factor_bound a ha) (ih ht)

#print axioms layer_step
#print axioms witness_mono
#print axioms recurrence_witness
#print axioms total_witness
#print axioms layers_sum_ge
#print axioms support_bound
#print axioms pair_smoothing
#print axioms split_large
#print axioms factor_bound
#print axioms layers_exponential

end MeetBettiAgent17
