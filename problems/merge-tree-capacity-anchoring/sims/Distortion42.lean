import Lean
set_option maxHeartbeats 1000000

namespace Distortion42

structure Mat (n : Nat) where
  d : Fin n → Fin n → Rat
  sym : ∀ i j, d i j = d j i
  tri : ∀ i j h, d i j ≤ max (d i h) (d h j)
  diag : ∀ i j, d i i ≤ d i j
  nonneg : ∀ i, 0 ≤ d i i

abbrev Lab (n m : Nat) := Sum (Fin n) (Fin m)
variable {n m k : Nat}
variable (M : Mat n) (N : Mat m)

def Feas (σ : Fin n → Fin m) (τ : Fin m → Fin n) (L : Rat) : Prop :=
  0 ≤ L ∧
  (∀ i i', N.d (σ i) (σ i') ≤ M.d i i' + L) ∧
  (∀ j j', M.d (τ j) (τ j') ≤ N.d j j' + L) ∧
  (∀ i, M.d i (τ (σ i)) ≤ M.d i i + 2*L) ∧
  (∀ j, N.d j (σ (τ j)) ≤ N.d j j + 2*L)

def mx (τ : Fin m → Fin n) : Lab n m → Fin n
  | .inl i => i
  | .inr j => τ j

def ny (σ : Fin n → Fin m) : Lab n m → Fin m
  | .inl i => σ i
  | .inr j => j

def tm (t s : Rat) : Lab n m → Rat
  | .inl i => M.d i i + 2*t
  | .inr j => N.d j j + t+s

def tn (t s : Rat) : Lab n m → Rat
  | .inl i => M.d i i + t+s
  | .inr j => N.d j j + 2*s

def Inc (σ : Fin n → Fin m) (τ : Fin m → Fin n) (t s : Rat) (u v : Lab n m) : Prop :=
  (tm M N t s u < M.d (mx τ u) (mx τ v) ∧
   tm M N t s v < M.d (mx τ u) (mx τ v)) ∨
  (tn M N t s u < N.d (ny σ u) (ny σ v) ∧
   tn M N t s v < N.d (ny σ u) (ny σ v))

def Anti (σ : Fin n → Fin m) (τ : Fin m → Fin n) (t s : Rat) (f : Fin (k+1) → Lab n m) : Prop :=
  ∀ i j, i ≠ j → Inc M N σ τ t s (f i) (f j)

def Cap (σ : Fin n → Fin m) (τ : Fin m → Fin n) (L : Rat) (k : Nat) : Prop :=
  ∀ t s, 0 ≤ t → 0 ≤ s → t+s=L → ∀ f : Fin (k+1) → Lab n m, ¬ Anti M N σ τ t s f

def B (σ : Fin n → Fin m) (i0 : Fin n) (L : Rat) (j : Fin m) : Prop := N.d j (σ i0) ≤ L
instance (σ : Fin n → Fin m) (i0 : Fin n) (L : Rat) (j : Fin m) : Decidable (B N σ i0 L j) := by unfold B; infer_instance

def surg (σ : Fin n → Fin m) (τ : Fin m → Fin n) (i0 : Fin n) (L : Rat) (j : Fin m) : Fin n :=
  if B N σ i0 L j then i0 else τ j

def repl (σ : Fin n → Fin m) (i0 : Fin n) (L : Rat) : Lab n m → Lab n m
  | .inl i => .inl i
  | .inr j => if B N σ i0 L j then .inl i0 else .inr j

def affected (σ : Fin n → Fin m) (i0 : Fin n) (L : Rat) : Lab n m → Prop
  | .inl _ => False
  | .inr j => B N σ i0 L j
instance (σ : Fin n → Fin m) (i0 : Fin n) (L : Rat) (u : Lab n m) : Decidable (affected N σ i0 L u) := by cases u <;> unfold affected <;> infer_instance

-- A close point cannot change a strictly farther distance in an ultrametric.
theorem close_far {a b c : Fin m} {L : Rat} (h : N.d a b ≤ L) (hf : L < N.d a c) : N.d a c = N.d b c := by
  have t1 := N.tri a c b
  have t2 := N.tri b c a
  have hs := N.sym b a
  grind

theorem B_pair (σ : Fin n → Fin m) (i0 : Fin n) (L : Rat) (j j' : Fin m)
    (h : B N σ i0 L j) (h' : B N σ i0 L j') : N.d j j' ≤ L := by
  unfold B at h h'
  have t := N.tri j j' (σ i0)
  have hs := N.sym (σ i0) j'
  grind

theorem anchorB (σ : Fin n → Fin m) (τ : Fin m → Fin n) (i0 : Fin n) (L : Rat)
    (h0 : M.d i0 i0 = 0) (h : Feas M N σ τ L) : B N σ i0 L (σ i0) := by
  unfold B
  have f := h.2.1 i0 i0
  grind

theorem anchor_surg (σ : Fin n → Fin m) (τ : Fin m → Fin n) (i0 : Fin n) (L : Rat)
    (h0 : M.d i0 i0 = 0) (h : Feas M N σ τ L) : surg N σ τ i0 L (σ i0) = i0 := by
  simp [surg, anchorB M N σ τ i0 L h0 h]

theorem reverse_mixed (σ : Fin n → Fin m) (τ : Fin m → Fin n) (i0 : Fin n) (L : Rat)
    (h0 : M.d i0 i0 = 0) (h : Feas M N σ τ L) (j j' : Fin m)
    (hj : B N σ i0 L j) (hj' : ¬ B N σ i0 L j') : M.d i0 (τ j') ≤ N.d j j' + L := by
  unfold B at hj hj'
  have f := h.2.2.2.1 i0
  have r := h.2.2.1 (σ i0) j'
  have t := M.tri i0 (τ j') (τ (σ i0))
  have ht := N.sym (σ i0) j
  have hh : N.d (σ i0) j ≤ L := by grind
  have hf : L < N.d (σ i0) j' := by have := N.sym (σ i0) j'; grind
  have eq := close_far N hh hf
  grind

theorem feas_surg (σ : Fin n → Fin m) (τ : Fin m → Fin n) (i0 : Fin n) (L : Rat)
    (h0 : M.d i0 i0 = 0) (h : Feas M N σ τ L) : Feas M N σ (surg N σ τ i0 L) L := by
  have hl := h.1
  refine ⟨h.1,h.2.1,?_,?_,?_⟩
  · intro j j'
    by_cases hj : B N σ i0 L j <;> by_cases hj' : B N σ i0 L j'
    · simp [surg,hj,hj',h0]
      have hn := N.nonneg j
      have hd := N.diag j j'
      grind
    · simpa [surg,hj,hj'] using reverse_mixed M N σ τ i0 L h0 h j j' hj hj'
    · have hrev := reverse_mixed M N σ τ i0 L h0 h j' j hj' hj
      rw [M.sym i0 (τ j), N.sym j' j] at hrev
      simpa [surg,hj,hj'] using hrev
    · simpa [surg,hj,hj'] using h.2.2.1 j j'
  · intro i
    by_cases hi : B N σ i0 L (σ i)
    · simp [surg,hi]
      have ha := M.nonneg i
      have c1 := h.2.2.2.1 i
      have c2 := h.2.2.2.1 i0
      have r := h.2.2.1 (σ i) (σ i0)
      have t1 := M.tri i i0 (τ (σ i))
      have t2 := M.tri (τ (σ i)) i0 (τ (σ i0))
      have hs := M.sym (τ (σ i0)) i0
      unfold B at hi
      grind
    · simpa [surg,hi] using h.2.2.2.1 i
  · intro j
    by_cases hj : B N σ i0 L j
    · simp [surg,hj]
      have hb := N.nonneg j
      unfold B at hj
      grind
    · simpa [surg,hj] using h.2.2.2.2 j

-- Early part: pull any new antichain back to an old one.
theorem mx_repl (σ : Fin n → Fin m) (τ : Fin m → Fin n) (i0 : Fin n) (L : Rat) (u : Lab n m) :
    mx (surg N σ τ i0 L) u = mx τ (repl N σ i0 L u) := by
  cases u with
  | inl i => rfl
  | inr j => by_cases h : B N σ i0 L j <;> simp [mx,surg,repl,h]

theorem repl_no (σ : Fin n → Fin m) (i0 : Fin n) (L : Rat) (u : Lab n m) (h : ¬ affected N σ i0 L u) :
    repl N σ i0 L u = u := by
  cases u with
  | inl i => rfl
  | inr j => simp [affected] at h; simp [repl,h]

theorem repl_yes (σ : Fin n → Fin m) (i0 : Fin n) (L : Rat) (u : Lab n m) (h : affected N σ i0 L u) :
    repl N σ i0 L u = .inl i0 := by
  cases u with
  | inl i => simp [affected] at h
  | inr j => simp [affected] at h; simp [repl,h]

theorem tm_repl_le (σ : Fin n → Fin m) (i0 : Fin n) (L t s t0 s0 : Rat)
    (h0 : M.d i0 i0 = 0) (hl : 0 ≤ L) (ht : t0 ≤ t) (hs : s0 ≤ s)
    (hlen : t0+s0=L) (ht0 : 2*t0 ≤ L) (hnew : L ≤ t+s) (u : Lab n m) :
    tm M N t0 s0 (repl N σ i0 L u) ≤ tm M N t s u := by
  cases u with
  | inl i => simp [repl,tm]; grind
  | inr j =>
    by_cases hj : B N σ i0 L j
    · simp [repl,tm,hj,h0]
      have hb := N.nonneg j
      grind
    · simp [repl,tm,hj]; grind

theorem tn_repl_le (σ : Fin n → Fin m) (i0 : Fin n) (L t s t0 s0 : Rat)
    (h0 : M.d i0 i0 = 0) (ht : t0 ≤ t) (hs : s0 ≤ s)
    (hlen : t0+s0=L) (hs1 : L ≤ 2*s) (u : Lab n m) :
    tn M N t0 s0 (repl N σ i0 L u) ≤ tn M N t s u := by
  cases u with
  | inl i => simp [repl,tn]; grind
  | inr j =>
    by_cases hj : B N σ i0 L j
    · simp [repl,tn,hj,h0]
      have hb := N.nonneg j
      grind
    · simp [repl,tn,hj]; grind

theorem N_repl_far (σ : Fin n → Fin m) (i0 : Fin n) (L : Rat) (u : Lab n m) (c : Fin m)
    (hf : L < N.d (ny σ u) c) : N.d (ny σ u) c = N.d (ny σ (repl N σ i0 L u)) c := by
  cases u with
  | inl i => rfl
  | inr j =>
    by_cases hj : B N σ i0 L j
    · have hclose : N.d j (σ i0) ≤ L := hj
      have hfar : L < N.d j c := hf
      simpa [ny,repl,hj] using close_far N hclose hfar
    · simp [ny,repl,hj]

theorem affected_threshold (σ : Fin n → Fin m) (i0 : Fin n) (L t s : Rat) (u : Lab n m)
    (h : affected N σ i0 L u) (hs : L ≤ 2*s) : L ≤ tn M N t s u := by
  cases u with
  | inl i => simp [affected] at h
  | inr j => simp [tn]; have hb := N.nonneg j; grind

theorem early_inc (σ : Fin n → Fin m) (τ : Fin m → Fin n) (i0 : Fin n) (L t s t0 s0 : Rat)
    (h0 : M.d i0 i0 = 0) (hl : 0 ≤ L) (ht : t0 ≤ t) (hs : s0 ≤ s)
    (hlen : t0+s0=L) (ht0 : 2*t0 ≤ L) (hs1 : L ≤ 2*s) (hnew : L ≤ t+s)
    (u v : Lab n m) (h : Inc M N σ (surg N σ τ i0 L) t s u v) :
    Inc M N σ τ t0 s0 (repl N σ i0 L u) (repl N σ i0 L v) := by
  have mu := tm_repl_le M N σ i0 L t s t0 s0 h0 hl ht hs hlen ht0 hnew u
  have mv := tm_repl_le M N σ i0 L t s t0 s0 h0 hl ht hs hlen ht0 hnew v
  have nu := tn_repl_le M N σ i0 L t s t0 s0 h0 ht hs hlen hs1 u
  have nv := tn_repl_le M N σ i0 L t s t0 s0 h0 ht hs hlen hs1 v
  rcases h with hm|hn
  · left
    rw [mx_repl N σ τ i0 L u,mx_repl N σ τ i0 L v] at hm
    exact ⟨by grind,by grind⟩
  · right
    by_cases hu : affected N σ i0 L u <;> by_cases hv : affected N σ i0 L v
    · have lb := affected_threshold M N σ i0 L t s u hu hs1
      have hf : L < N.d (ny σ u) (ny σ v) := by grind
      have eq1 := N_repl_far N σ i0 L u (ny σ v) hf
      have hf2 : L < N.d (ny σ v) (ny σ (repl N σ i0 L u)) := by
        have := N.sym (ny σ (repl N σ i0 L u)) (ny σ v)
        grind
      have eq2 := N_repl_far N σ i0 L v (ny σ (repl N σ i0 L u)) hf2
      have eq3 := N.sym (ny σ v) (ny σ (repl N σ i0 L u))
      have eq4 := N.sym (ny σ (repl N σ i0 L v)) (ny σ (repl N σ i0 L u))
      exact ⟨by grind,by grind⟩
    · rw [repl_no N σ i0 L v hv] at nv ⊢
      have lb := affected_threshold M N σ i0 L t s u hu hs1
      have hf : L < N.d (ny σ u) (ny σ v) := by grind
      have eq := N_repl_far N σ i0 L u (ny σ v) hf
      exact ⟨by grind,by grind⟩
    · rw [repl_no N σ i0 L u hu] at nu ⊢
      have lb := affected_threshold M N σ i0 L t s v hv hs1
      have hf : L < N.d (ny σ v) (ny σ u) := by have := N.sym (ny σ v) (ny σ u); grind
      have eq := N_repl_far N σ i0 L v (ny σ u) hf
      have eq1 := N.sym (ny σ v) (ny σ u)
      have eq2 := N.sym (ny σ (repl N σ i0 L v)) (ny σ u)
      exact ⟨by grind,by grind⟩
    · rw [repl_no N σ i0 L u hu] at nu ⊢
      rw [repl_no N σ i0 L v hv] at nv ⊢
      exact ⟨by grind,by grind⟩

-- Late part: every target fibre is a chain.
theorem fin_inj_le {a b : Nat} (f : Fin a → Fin b) (h : Function.Injective f) : a ≤ b := by
  have hn : ((List.finRange a).map f).Nodup := by
    rw [List.nodup_iff_pairwise_ne,List.pairwise_map]
    apply List.Pairwise.imp (l := List.finRange a) (R := fun x y => x ≠ y)
    · intro x y hxy hEq
      exact hxy (h hEq)
    · exact List.nodup_iff_pairwise_ne.mp (List.nodup_finRange a)
  have hsub : (List.finRange a).map f ⊆ List.finRange b := by intro x _; exact List.mem_finRange x
  have hlen := hn.length_le_of_subset hsub
  simpa using hlen

theorem late_diag (σ : Fin n → Fin m) (τ : Fin m → Fin n) (L t s : Rat)
    (h : Feas M N σ τ L) (hL : L ≤ t+s) (hs : 0 ≤ s) (u : Lab n m) :
    N.d (ny σ u) (ny σ u) ≤ tn M N t s u := by
  cases u with
  | inl i => simp [ny,tn]; have f := h.2.1 i i; grind
  | inr j => simp [ny,tn]; grind

theorem late_close (σ : Fin n → Fin m) (τ : Fin m → Fin n) (L t s : Rat)
    (h : Feas M N σ τ L) (hL : L ≤ t+s) (ht : L ≤ t) (u : Lab n m) :
    M.d (mx τ u) (τ (ny σ u)) ≤ tm M N t s u := by
  cases u with
  | inl i => simp [mx,ny,tm]; have f := h.2.2.2.1 i; grind
  | inr j => simp [mx,ny,tm]; have f := h.2.2.1 j j; grind

theorem late_same (σ : Fin n → Fin m) (τ : Fin m → Fin n) (L t s : Rat)
    (h : Feas M N σ τ L) (hL : L ≤ t+s) (ht : L ≤ t) (hs : 0 ≤ s)
    (u v : Lab n m) (heq : ny σ u = ny σ v) : ¬ Inc M N σ τ t s u v := by
  intro hi
  have d := late_diag M N σ τ L t s h hL hs u
  have c1 := late_close M N σ τ L t s h hL ht u
  have c2 := late_close M N σ τ L t s h hL ht v
  have tr := M.tri (mx τ u) (mx τ v) (τ (ny σ v))
  have sy := M.sym (τ (ny σ v)) (mx τ v)
  rw [heq] at d c1
  rcases hi with hm|hn <;> grind

theorem late_noAnti (σ : Fin n → Fin m) (τ : Fin m → Fin n) (L t s : Rat)
    (h : Feas M N σ τ L) (hL : L ≤ t+s) (ht : L ≤ t) (hs : 0 ≤ s) (hk : m ≤ k)
    (f : Fin (k+1) → Lab n m) : ¬ Anti M N σ τ t s f := by
  intro ha
  have hinj : Function.Injective (fun i => ny σ (f i)) := by
    intro i j hEq
    by_cases hij : i = j
    · exact hij
    · exact False.elim (late_same M N σ τ L t s h hL ht hs _ _ hEq (ha i j hij))
  have hle := fin_inj_le _ hinj
  omega

theorem early_noAnti (σ : Fin n → Fin m) (τ : Fin m → Fin n) (i0 : Fin n) (L t s : Rat)
    (h0 : M.d i0 i0 = 0) (hl : 0 ≤ L) (ht : 0 ≤ t) (hs : 0 ≤ s)
    (hnew : L ≤ t+s) (hs1 : L ≤ 2*s) (hc : Cap M N σ τ L k)
    (f : Fin (k+1) → Lab n m) : ¬ Anti M N σ (surg N σ τ i0 L) t s f := by
  intro ha
  let t0 := max 0 (L-s)
  let s0 := L-t0
  have ht0 : 0 ≤ t0 := by dsimp [t0]; grind
  have hs0 : 0 ≤ s0 := by dsimp [s0,t0]; grind
  have ht0' : t0 ≤ t := by dsimp [t0]; grind
  have hs0' : s0 ≤ s := by dsimp [s0,t0]; grind
  have hsum : t0+s0=L := by dsimp [s0]; grind
  have ht0half : 2*t0 ≤ L := by dsimp [t0]; grind
  apply hc t0 s0 ht0 hs0 hsum (fun i => repl N σ i0 L (f i))
  intro i j hij
  exact early_inc M N σ τ i0 L t s t0 s0 h0 hl ht0' hs0' hsum ht0half hs1 hnew _ _ (ha i j hij)

theorem anchor_factor_three_halves (σ : Fin n → Fin m) (τ : Fin m → Fin n) (i0 : Fin n) (L L' : Rat)
    (h0 : M.d i0 i0 = 0) (h : Feas M N σ τ L) (hc : Cap M N σ τ L k)
    (hk : m ≤ k) (hL : 3*L ≤ 2*L') :
    Feas M N σ (surg N σ τ i0 L) L' ∧ Cap M N σ (surg N σ τ i0 L) L' k ∧
    surg N σ τ i0 L (σ i0) = i0 := by
  have h' := feas_surg M N σ τ i0 L h0 h
  have hle : L ≤ L' := by have := h.1; grind
  refine ⟨?_,?_,anchor_surg M N σ τ i0 L h0 h⟩
  · refine ⟨by have := h.1; grind,?_,?_,?_,?_⟩
    · intro i j; have := h'.2.1 i j; grind
    · intro i j; have := h'.2.2.1 i j; grind
    · intro i; have := h'.2.2.2.1 i; grind
    · intro j; have := h'.2.2.2.2 j; grind
  · intro t s ht hs hts f
    have hnew : L ≤ t+s := by grind
    by_cases hs1 : L ≤ 2*s
    · exact early_noAnti M N σ τ i0 L t s h0 h.1 ht hs hnew hs1 hc f
    · have ht1 : L ≤ t := by grind
      exact late_noAnti M N σ (surg N σ τ i0 L) L t s h' hnew ht1 hs hk f

#print axioms feas_surg
#print axioms early_inc
#print axioms fin_inj_le
#print axioms anchor_factor_three_halves
end Distortion42
