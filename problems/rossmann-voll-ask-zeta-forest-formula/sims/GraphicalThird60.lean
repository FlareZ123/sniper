import Std

namespace Agent60Third

set_option maxHeartbeats 5000000

def iter {α : Type} (p : α → α) : Nat → α → α
  | 0, x => x
  | n+1, x => iter p n (p x)

def Rooted {N : Nat} (adj : Fin N → Fin N → Prop) (r : Fin N) (p : Fin N → Fin N) : Prop :=
  p r = r ∧ (∀ v, v ≠ r → adj v (p v)) ∧ ∀ v, iter p N v = r

def weight {N : Nat} (b : Fin N → Int) (p : Fin N → Fin N) : Int :=
  (List.ofFn (fun v => b v + b (p v))).sum

def form {N : Nat} (b : Fin N → Int) (p : Fin N → Fin N) : Int :=
  2 * (List.ofFn b).sum - weight b p

-- A proper nonempty set not containing the root cannot be parent-closed.
theorem not_closed {N : Nat} {adj : Fin N → Fin N → Prop} {r : Fin N}
    {p : Fin N → Fin N} (hp : Rooted adj r p) (S : Fin N → Prop)
    (hr : ¬ S r) (v : Fin N) (hv : S v) : ¬ (∀ w, S w → S (p w)) := by
  intro hc
  have ih : ∀ (k : Nat) (w : Fin N), S w → S (iter p k w) := by
    intro k
    induction k with
    | zero => intro w hw; exact hw
    | succ k h => intro w hw; exact h (p w) (hc w hw)
  have he := ih N v hv
  rw [hp.2.2 v] at he
  exact hr he

instance {N : Nat} (adj : Fin N → Fin N → Prop) [∀ u v, Decidable (adj u v)]
    (r : Fin N) (p : Fin N → Fin N) : Decidable (Rooted adj r p) := by unfold Rooted; infer_instance

-- A two-cycle is forbidden by rootedness.
theorem no_pair {N : Nat} {adj : Fin N → Fin N → Prop} {r : Fin N}
    {p : Fin N → Fin N} (hp : Rooted adj r p) (u v : Fin N)
    (hu : u ≠ r) (hv : v ≠ r) (h1 : p u = v) (h2 : p v = u) : False := by
  apply not_closed hp (fun w => w = u ∨ w = v) (by intro h; rcases h with h | h; exact hu h.symm; exact hv h.symm) u (Or.inl rfl)
  intro w hw
  rcases hw with rfl | rfl
  · exact Or.inr h1
  · exact Or.inl h2

def adj14 (u v : Fin 15) : Prop :=
  u ≠ v ∧ (u.val = 14 ∨ v.val = 14 ∨
    (min u.val v.val, max u.val v.val) ∈ ([(0,3),(0,6),(1,4),(1,6),(2,5),(3,4),(3,5),(3,13),(4,5),(6,10),(7,10),(7,13),(8,11),(8,13),(9,12),(10,11),(10,12),(11,12)] : List (Nat × Nat)))
instance (u v : Fin 15) : Decidable (adj14 u v) := by unfold adj14; infer_instance
def p1 (v : Fin 15) : Fin 15 := Fin.ofNat 15 (#[14,4,5,0,3,3,1,14,11,12,7,10,10,8,14][v.val]!)
theorem p1_rooted : Rooted adj14 (14 : Fin 15) p1 := by decide
def p2 (v : Fin 15) : Fin 15 := Fin.ofNat 15 (#[6,4,14,0,5,2,1,10,13,12,6,8,11,7,14][v.val]!)
theorem p2_rooted : Rooted adj14 (14 : Fin 15) p2 := by decide
def p3 (v : Fin 15) : Fin 15 := Fin.ofNat 15 (#[6,4,14,0,5,2,1,13,13,12,7,8,11,3,14][v.val]!)
theorem p3_rooted : Rooted adj14 (14 : Fin 15) p3 := by decide

theorem certificate_identity (b : Fin 15 → Int) (hr : b 14 = 0) :
  form b p1 + form b p2 + form b p3 = b 2 + 3*b 9 := by
  simp [form, weight, List.ofFn_succ, p1, p2, p3, Fin.ofNat, hr]
  omega

theorem certificate_upper (b : Fin 15 → Int) (k z : Int) (hr : b 14 = 0)
    (hb : ∀ i : Fin 15, b i ≤ k)
    (hz : ∀ p : Fin 15 → Fin 15, Rooted adj14 14 p → z ≤ form b p) : 3*z ≤ 4*k := by
  have h1 := hz p1 p1_rooted
  have h2 := hz p2 p2_rooted
  have h3 := hz p3 p3_rooted
  have he := certificate_identity b hr
  have hb2 := hb 2
  have hb9 := hb 9
  omega

def witness (v : Fin 15) : Int := #[3,3,3,2,2,2,1,3,3,3,2,2,2,1,0][v.val]!
def ind (P : Prop) [Decidable P] : Int := if P then 1 else 0

theorem ind_nonneg (P : Prop) [Decidable P] : 0 ≤ ind P := by unfold ind; split <;> omega
theorem ind_le_one (P : Prop) [Decidable P] : ind P ≤ 1 := by unfold ind; split <;> omega

theorem ind_true (P : Prop) [Decidable P] (h : ind P = 1) : P := by
  unfold ind at h
  split at h
  · assumption
  · omega

def occ {N : Nat} (p : Fin N → Fin N) (u v : Fin N) : Int := ind (p u = v) + ind (p v = u)

theorem occ_le_one {N : Nat} {adj : Fin N → Fin N → Prop} {r : Fin N}
    {p : Fin N → Fin N} (hp : Rooted adj r p) (u v : Fin N) (hu : u ≠ r) (hv : v ≠ r) :
    occ p u v ≤ 1 := by
  unfold occ ind
  split <;> split
  · rename_i h1 h2
    exact False.elim (no_pair hp u v hu hv h1 h2)
  all_goals omega

theorem seven_ind_bound (A B C D E F G : Prop) [Decidable A] [Decidable B] [Decidable C]
    [Decidable D] [Decidable E] [Decidable F] [Decidable G]
    (h : ¬ (A ∧ B ∧ C ∧ D ∧ E ∧ F ∧ G)) :
    ind A + ind B + ind C + ind D + ind E + ind F + ind G ≤ 6 := by
  have hA := ind_le_one A
  have hB := ind_le_one B
  have hC := ind_le_one C
  have hD := ind_le_one D
  have hE := ind_le_one E
  have hF := ind_le_one F
  have hG := ind_le_one G
  by_cases hh : ind A + ind B + ind C + ind D + ind E + ind F + ind G ≤ 6
  · exact hh
  · exact False.elim (h ⟨ind_true A (by omega), ind_true B (by omega), ind_true C (by omega), ind_true D (by omega), ind_true E (by omega), ind_true F (by omega), ind_true G (by omega)⟩)

def S0 (v : Fin 15) : Prop := v.val < 7
def S1 (v : Fin 15) : Prop := 7 ≤ v.val ∧ v.val < 14
instance (v : Fin 15) : Decidable (S0 v) := by unfold S0; infer_instance
instance (v : Fin 15) : Decidable (S1 v) := by unfold S1; infer_instance
theorem child0 : ∀ v : Fin 15, adj14 0 v → witness 0 + witness v ≤ 3 + ind (S0 v) + ind (v = 3) := by decide
theorem child1 : ∀ v : Fin 15, adj14 1 v → witness 1 + witness v ≤ 3 + ind (S0 v) + ind (v = 4) := by decide
theorem child2 : ∀ v : Fin 15, adj14 2 v → witness 2 + witness v ≤ 3 + ind (S0 v) + ind (v = 5) := by decide
theorem child3 : ∀ v : Fin 15, adj14 3 v → witness 3 + witness v ≤ 3 + ind (S0 v) + ind (v = 0) := by decide
theorem child4 : ∀ v : Fin 15, adj14 4 v → witness 4 + witness v ≤ 3 + ind (S0 v) + ind (v = 1) := by decide
theorem child5 : ∀ v : Fin 15, adj14 5 v → witness 5 + witness v ≤ 3 + ind (S0 v) + ind (v = 2) := by decide
theorem child6 : ∀ v : Fin 15, adj14 6 v → witness 6 + witness v ≤ 3 + ind (S0 v) := by decide
theorem child7 : ∀ v : Fin 15, adj14 7 v → witness 7 + witness v ≤ 3 + ind (S1 v) + ind (v = 10) := by decide
theorem child8 : ∀ v : Fin 15, adj14 8 v → witness 8 + witness v ≤ 3 + ind (S1 v) + ind (v = 11) := by decide
theorem child9 : ∀ v : Fin 15, adj14 9 v → witness 9 + witness v ≤ 3 + ind (S1 v) + ind (v = 12) := by decide
theorem child10 : ∀ v : Fin 15, adj14 10 v → witness 10 + witness v ≤ 3 + ind (S1 v) + ind (v = 7) := by decide
theorem child11 : ∀ v : Fin 15, adj14 11 v → witness 11 + witness v ≤ 3 + ind (S1 v) + ind (v = 8) := by decide
theorem child12 : ∀ v : Fin 15, adj14 12 v → witness 12 + witness v ≤ 3 + ind (S1 v) + ind (v = 9) := by decide
theorem child13 : ∀ v : Fin 15, adj14 13 v → witness 13 + witness v ≤ 3 + ind (S1 v) := by decide

theorem lower_weight (p : Fin 15 → Fin 15) (hp : Rooted adj14 14 p) : weight witness p ≤ 60 := by
  have h0 := child0 (p 0) (hp.2.1 0 (by decide))
  have h1 := child1 (p 1) (hp.2.1 1 (by decide))
  have h2 := child2 (p 2) (hp.2.1 2 (by decide))
  have h3 := child3 (p 3) (hp.2.1 3 (by decide))
  have h4 := child4 (p 4) (hp.2.1 4 (by decide))
  have h5 := child5 (p 5) (hp.2.1 5 (by decide))
  have h6 := child6 (p 6) (hp.2.1 6 (by decide))
  have h7 := child7 (p 7) (hp.2.1 7 (by decide))
  have h8 := child8 (p 8) (hp.2.1 8 (by decide))
  have h9 := child9 (p 9) (hp.2.1 9 (by decide))
  have h10 := child10 (p 10) (hp.2.1 10 (by decide))
  have h11 := child11 (p 11) (hp.2.1 11 (by decide))
  have h12 := child12 (p 12) (hp.2.1 12 (by decide))
  have h13 := child13 (p 13) (hp.2.1 13 (by decide))
  have hocc0_3 := occ_le_one hp 0 3 (by decide) (by decide)
  have hocc1_4 := occ_le_one hp 1 4 (by decide) (by decide)
  have hocc2_5 := occ_le_one hp 2 5 (by decide) (by decide)
  have hocc7_10 := occ_le_one hp 7 10 (by decide) (by decide)
  have hocc8_11 := occ_le_one hp 8 11 (by decide) (by decide)
  have hocc9_12 := occ_le_one hp 9 12 (by decide) (by decide)
  have hn0 := not_closed hp S0 (by decide) 0 (by decide)
  have he0 : ¬ (S0 (p 0) ∧ S0 (p 1) ∧ S0 (p 2) ∧ S0 (p 3) ∧ S0 (p 4) ∧ S0 (p 5) ∧ S0 (p 6)) := by
    intro h
    apply hn0
    intro v hv
    have hs : ∀ w : Fin 15, S0 w → w = 0 ∨ w = 1 ∨ w = 2 ∨ w = 3 ∨ w = 4 ∨ w = 5 ∨ w = 6 := by decide
    rcases hs v hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact h.1
    · exact h.2.1
    · exact h.2.2.1
    · exact h.2.2.2.1
    · exact h.2.2.2.2.1
    · exact h.2.2.2.2.2.1
    · exact h.2.2.2.2.2.2
  have hcnt0 : ind (S0 (p 0)) + ind (S0 (p 1)) + ind (S0 (p 2)) + ind (S0 (p 3)) + ind (S0 (p 4)) + ind (S0 (p 5)) + ind (S0 (p 6)) ≤ 6 := by
    exact seven_ind_bound (S0 (p 0)) (S0 (p 1)) (S0 (p 2)) (S0 (p 3)) (S0 (p 4)) (S0 (p 5)) (S0 (p 6)) he0
  have hn1 := not_closed hp S1 (by decide) 7 (by decide)
  have he1 : ¬ (S1 (p 7) ∧ S1 (p 8) ∧ S1 (p 9) ∧ S1 (p 10) ∧ S1 (p 11) ∧ S1 (p 12) ∧ S1 (p 13)) := by
    intro h
    apply hn1
    intro v hv
    have hs : ∀ w : Fin 15, S1 w → w = 7 ∨ w = 8 ∨ w = 9 ∨ w = 10 ∨ w = 11 ∨ w = 12 ∨ w = 13 := by decide
    rcases hs v hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · exact h.1
    · exact h.2.1
    · exact h.2.2.1
    · exact h.2.2.2.1
    · exact h.2.2.2.2.1
    · exact h.2.2.2.2.2.1
    · exact h.2.2.2.2.2.2
  have hcnt1 : ind (S1 (p 7)) + ind (S1 (p 8)) + ind (S1 (p 9)) + ind (S1 (p 10)) + ind (S1 (p 11)) + ind (S1 (p 12)) + ind (S1 (p 13)) ≤ 6 := by
    exact seven_ind_bound (S1 (p 7)) (S1 (p 8)) (S1 (p 9)) (S1 (p 10)) (S1 (p 11)) (S1 (p 12)) (S1 (p 13)) he1
  have hroot := hp.1
  have hweight : weight witness p = (witness 0 + witness (p 0)) + (witness 1 + witness (p 1)) + (witness 2 + witness (p 2)) + (witness 3 + witness (p 3)) + (witness 4 + witness (p 4)) + (witness 5 + witness (p 5)) + (witness 6 + witness (p 6)) + (witness 7 + witness (p 7)) + (witness 8 + witness (p 8)) + (witness 9 + witness (p 9)) + (witness 10 + witness (p 10)) + (witness 11 + witness (p 11)) + (witness 12 + witness (p 12)) + (witness 13 + witness (p 13)) := by
    have hz : witness 14 = 0 := by decide
    simp [weight, List.ofFn_succ, hroot, hz]
    omega
  unfold occ at hocc0_3 hocc1_4 hocc2_5 hocc7_10 hocc8_11 hocc9_12
  omega

theorem witness_lower (p : Fin 15 → Fin 15) (hp : Rooted adj14 14 p) : 4 ≤ form witness p := by
  have hw := lower_weight p hp
  have hs : (List.ofFn witness).sum = 32 := by decide
  unfold form
  omega

theorem witness_attained : form witness p1 = 4 := by decide

#print axioms certificate_upper
#print axioms witness_lower
#print axioms witness_attained

end Agent60Third
