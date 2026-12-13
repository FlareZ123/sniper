import Std

namespace Agent60

set_option maxHeartbeats 3000000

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

def adj11 (u v : Fin 12) : Prop :=
  u ≠ v ∧ (u.val = 11 ∨ v.val = 11 ∨
    (min u.val v.val, max u.val v.val) ∈
      ([(0,1),(0,2),(0,3),(1,2),(1,4),(2,8),(2,9),(5,6),(5,7),(5,8),(6,7),(6,9),(7,10)] : List (Nat × Nat)))

instance (u v : Fin 12) : Decidable (adj11 u v) := by unfold adj11; infer_instance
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

-- The numerical upper certificate is a weighted sum of eight actual rooted
-- spanning trees, where tree validity includes every adjacency and root reachability.
def p1 (v : Fin 12) : Fin 12 := Fin.ofNat 12 (#[3,2,0,11,1,8,9,6,2,2,7,11][v.val]!)
theorem p1_rooted : Rooted adj11 (11 : Fin 12) p1 := by decide
def p2 (v : Fin 12) : Fin 12 := Fin.ofNat 12 (#[3,0,0,11,1,6,9,6,5,2,7,11][v.val]!)
theorem p2_rooted : Rooted adj11 (11 : Fin 12) p2 := by decide
def p3 (v : Fin 12) : Fin 12 := Fin.ofNat 12 (#[3,0,1,11,1,8,5,6,2,6,7,11][v.val]!)
theorem p3_rooted : Rooted adj11 (11 : Fin 12) p3 := by decide
def p4 (v : Fin 12) : Fin 12 := Fin.ofNat 12 (#[3,0,1,11,1,8,9,5,2,2,7,11][v.val]!)
theorem p4_rooted : Rooted adj11 (11 : Fin 12) p4 := by decide
def p5 (v : Fin 12) : Fin 12 := Fin.ofNat 12 (#[3,4,8,11,11,8,9,6,11,2,7,11][v.val]!)
theorem p5_rooted : Rooted adj11 (11 : Fin 12) p5 := by decide
def p6 (v : Fin 12) : Fin 12 := Fin.ofNat 12 (#[3,0,9,11,1,6,9,5,5,11,7,11][v.val]!)
theorem p6_rooted : Rooted adj11 (11 : Fin 12) p6 := by decide
def p7 (v : Fin 12) : Fin 12 := Fin.ofNat 12 (#[3,0,8,11,1,8,9,5,11,2,7,11][v.val]!)
theorem p7_rooted : Rooted adj11 (11 : Fin 12) p7 := by decide
def p8 (v : Fin 12) : Fin 12 := Fin.ofNat 12 (#[3,0,8,11,1,7,5,10,5,6,11,11][v.val]!)
theorem p8_rooted : Rooted adj11 (11 : Fin 12) p8 := by decide

def cert12 (b : Fin 12 → Int) : Int := 1 * form b p1 + 2 * form b p2 + 1 * form b p3 + 1 * form b p4 + 2 * form b p5 + 2 * form b p6 + 2 * form b p7 + 1 * form b p8
theorem certificate_identity (b : Fin 12 → Int) (hr : b 11 = 0) :
  cert12 b = 10*b 4 + 11*b 10 := by
  simp [cert12, form, weight, List.ofFn_succ, p1, p2, p3, p4, p5, p6, p7, p8, Fin.ofNat, hr]
  omega

theorem certificate_upper (b : Fin 12 → Int) (k z : Int) (hr : b 11 = 0)
    (hb : ∀ i : Fin 12, b i ≤ k)
    (hz : ∀ p : Fin 12 → Fin 12, Rooted adj11 11 p → z ≤ form b p) : 4*z ≤ 7*k := by
  have h1 := hz p1 p1_rooted
  have h2 := hz p2 p2_rooted
  have h3 := hz p3 p3_rooted
  have h4 := hz p4 p4_rooted
  have h5 := hz p5 p5_rooted
  have h6 := hz p6 p6_rooted
  have h7 := hz p7 p7_rooted
  have h8 := hz p8 p8_rooted
  have he := certificate_identity b hr
  unfold cert12 at he
  have hb3 := hb 3
  have hb4 := hb 4
  have hb8 := hb 8
  have hb9 := hb 9
  have hb10 := hb 10
  omega

-- Independent check of the matching lower witness: parent choices are arbitrary,
-- not merely the eight trees in the upper certificate.
def witness (v : Fin 12) : Int := #[2,2,2,4,4,3,3,1,4,4,4,0][v.val]!
def ind (P : Prop) [Decidable P] : Int := if P then 1 else 0

theorem ind_nonneg (P : Prop) [Decidable P] : 0 ≤ ind P := by unfold ind; split <;> omega
theorem ind_le_one (P : Prop) [Decidable P] : ind P ≤ 1 := by unfold ind; split <;> omega

theorem ind_true (P : Prop) [Decidable P] (h : ind P = 1) : P := by
  unfold ind at h
  split at h
  · assumption
  · omega

theorem five_ind_bound (P Q R S T : Prop) [Decidable P] [Decidable Q] [Decidable R]
    [Decidable S] [Decidable T] (h : ¬ (P ∧ Q ∧ R ∧ S ∧ T)) :
    ind P + ind Q + ind R + ind S + ind T ≤ 4 := by
  have hP := ind_le_one P
  have hQ := ind_le_one Q
  have hR := ind_le_one R
  have hS := ind_le_one S
  have hT := ind_le_one T
  by_cases hh : ind P + ind Q + ind R + ind S + ind T ≤ 4
  · exact hh
  · exact False.elim (h ⟨ind_true P (by omega), ind_true Q (by omega), ind_true R (by omega), ind_true S (by omega), ind_true T (by omega)⟩)

def occ {N : Nat} (p : Fin N → Fin N) (u v : Fin N) : Int := ind (p u = v) + ind (p v = u)

theorem occ_le_one {N : Nat} {adj : Fin N → Fin N → Prop} {r : Fin N}
    {p : Fin N → Fin N} (hp : Rooted adj r p) (u v : Fin N) (hu : u ≠ r) (hv : v ≠ r) :
    occ p u v ≤ 1 := by
  unfold occ ind
  split <;> split
  · rename_i h1 h2
    exact False.elim (no_pair hp u v hu hv h1 h2)
  all_goals omega

theorem child0 : ∀ v : Fin 12, adj11 0 v → witness 0 + witness v ≤ 4 + 2 * ind (v = 3) := by decide
theorem child1 : ∀ v : Fin 12, adj11 1 v → witness 1 + witness v ≤ 4 + 2 * ind (v = 4) := by decide
theorem child2 : ∀ v : Fin 12, adj11 2 v → witness 2 + witness v ≤ 4 + 2 * ind (v = 8) + 2 * ind (v = 9) := by decide
theorem child3 : ∀ v : Fin 12, adj11 3 v → witness 3 + witness v ≤ 4 + 2 * ind (v = 0) := by decide
theorem child4 : ∀ v : Fin 12, adj11 4 v → witness 4 + witness v ≤ 4 + 2 * ind (v = 1) := by decide
theorem child5 : ∀ v : Fin 12, adj11 5 v → witness 5 + witness v ≤ 4 + 3 * ind (v = 8) + 2 * ind (v = 6) := by decide
theorem child6 : ∀ v : Fin 12, adj11 6 v → witness 6 + witness v ≤ 4 + 2 * ind (v = 5) + 3 * ind (v = 9) := by decide
theorem child7 : ∀ v : Fin 12, adj11 7 v → witness 7 + witness v ≤ 4 + 1 * ind (v = 10) := by decide
theorem child8 : ∀ v : Fin 12, adj11 8 v → witness 8 + witness v ≤ 4 + 2 * ind (v = 2) + 3 * ind (v = 5) := by decide
theorem child9 : ∀ v : Fin 12, adj11 9 v → witness 9 + witness v ≤ 4 + 3 * ind (v = 6) + 2 * ind (v = 2) := by decide
theorem child10 : ∀ v : Fin 12, adj11 10 v → witness 10 + witness v ≤ 4 + 1 * ind (v = 7) := by decide

theorem lower_weight (p : Fin 12 → Fin 12) (hp : Rooted adj11 11 p) : weight witness p ≤ 59 := by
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
  have hocc0_3 := occ_le_one hp 0 3 (by decide) (by decide)
  have hocc1_4 := occ_le_one hp 1 4 (by decide) (by decide)
  have hocc7_10 := occ_le_one hp 7 10 (by decide) (by decide)
  have hocc2_8 := occ_le_one hp 2 8 (by decide) (by decide)
  have hocc5_8 := occ_le_one hp 5 8 (by decide) (by decide)
  have hocc5_6 := occ_le_one hp 5 6 (by decide) (by decide)
  have hocc6_9 := occ_le_one hp 6 9 (by decide) (by decide)
  have hocc2_9 := occ_le_one hp 2 9 (by decide) (by decide)
  let S : Fin 12 → Prop := fun w => w = 2 ∨ w = 5 ∨ w = 6 ∨ w = 8 ∨ w = 9
  have hn := not_closed hp S (by decide) 2 (by decide)
  have he : ¬ (S (p 2) ∧ S (p 5) ∧ S (p 6) ∧ S (p 8) ∧ S (p 9)) := by
    intro h
    apply hn
    intro v hv
    change v = 2 ∨ v = 5 ∨ v = 6 ∨ v = 8 ∨ v = 9 at hv
    rcases hv with rfl | rfl | rfl | rfl | rfl
    · exact h.1
    · exact h.2.1
    · exact h.2.2.1
    · exact h.2.2.2.1
    · exact h.2.2.2.2
  have eq2 : ∀ v : Fin 12, adj11 2 v → (if S v then (1 : Int) else 0) = ind (v = 8) + ind (v = 9) := by
    dsimp [S]
    decide
  have e2 := eq2 (p 2) (hp.2.1 2 (by decide))
  have eq5 : ∀ v : Fin 12, adj11 5 v → (if S v then (1 : Int) else 0) = ind (v = 8) + ind (v = 6) := by
    dsimp [S]
    decide
  have e5 := eq5 (p 5) (hp.2.1 5 (by decide))
  have eq6 : ∀ v : Fin 12, adj11 6 v → (if S v then (1 : Int) else 0) = ind (v = 5) + ind (v = 9) := by
    dsimp [S]
    decide
  have e6 := eq6 (p 6) (hp.2.1 6 (by decide))
  have eq8 : ∀ v : Fin 12, adj11 8 v → (if S v then (1 : Int) else 0) = ind (v = 2) + ind (v = 5) := by
    dsimp [S]
    decide
  have e8 := eq8 (p 8) (hp.2.1 8 (by decide))
  have eq9 : ∀ v : Fin 12, adj11 9 v → (if S v then (1 : Int) else 0) = ind (v = 6) + ind (v = 2) := by
    dsimp [S]
    decide
  have e9 := eq9 (p 9) (hp.2.1 9 (by decide))
  have hcnt : (if S (p 2) then (1:Int) else 0) + (if S (p 5) then (1:Int) else 0) + (if S (p 6) then (1:Int) else 0) + (if S (p 8) then (1:Int) else 0) + (if S (p 9) then (1:Int) else 0) ≤ 4 := by
    exact five_ind_bound (S (p 2)) (S (p 5)) (S (p 6)) (S (p 8)) (S (p 9)) he
  have hroot := hp.1
  have hweight : weight witness p = (witness 0 + witness (p 0)) + (witness 1 + witness (p 1)) + (witness 2 + witness (p 2)) + (witness 3 + witness (p 3)) + (witness 4 + witness (p 4)) + (witness 5 + witness (p 5)) + (witness 6 + witness (p 6)) + (witness 7 + witness (p 7)) + (witness 8 + witness (p 8)) + (witness 9 + witness (p 9)) + (witness 10 + witness (p 10)) := by
    have hz : witness 11 = 0 := by decide
    simp [weight, List.ofFn_succ, hroot, hz]
    omega
  unfold occ at hocc0_3 hocc1_4 hocc7_10 hocc2_8 hocc5_8 hocc5_6 hocc6_9 hocc2_9
  omega

theorem witness_lower (p : Fin 12 → Fin 12) (hp : Rooted adj11 11 p) : 7 ≤ form witness p := by
  have hw := lower_weight p hp
  have hs : (List.ofFn witness).sum = 33 := by decide
  unfold form
  omega

-- Concrete tree attains the lower witness.
theorem witness_attained : form witness p1 = 7 := by decide

#print axioms certificate_upper
#print axioms witness_lower
#print axioms witness_attained

end Agent60
