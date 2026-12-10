import Std

namespace ChainClique11

/-- Finite product of chains, with variable coordinate bounds. -/
abbrev Mask {n : Nat} (k : Fin n → Nat) := (i : Fin n) → Fin (k i + 1)

def leMask {n : Nat} {k : Fin n → Nat} (a b : Mask k) : Prop :=
  ∀ i, (a i).val ≤ (b i).val

def complement {n : Nat} {k : Fin n → Nat} (a : Mask k) : Mask k :=
  fun i => ⟨k i - (a i).val, by omega⟩

theorem complement_involutive {n : Nat} {k : Fin n → Nat} (a : Mask k) :
    complement (complement a) = a := by
  funext i
  apply Fin.ext
  change k i - (k i - (a i).val) = (a i).val
  have := (a i).isLt
  omega

def compatible {n : Nat} {k : Fin n → Nat} (a b : Mask k) : Prop :=
  ∃ i, k i < (a i).val + (b i).val

theorem not_compatible_iff {n : Nat} {k : Fin n → Nat} (a b : Mask k) :
    ¬ compatible a b ↔ leMask b (complement a) := by
  constructor
  · intro h i
    change (b i).val ≤ k i - (a i).val
    have hn : ¬ k i < (a i).val + (b i).val := fun hi => h ⟨i,hi⟩
    have := (a i).isLt
    omega
  · intro h ⟨i, hi⟩
    specialize h i
    change (b i).val ≤ k i - (a i).val at h
    have := (a i).isLt
    omega

theorem compatible_symm {n : Nat} {k : Fin n → Nat} {a b : Mask k}
    (h : compatible a b) : compatible b a := by
  obtain ⟨i,hi⟩ := h
  exact ⟨i, by omega⟩

/-- A mixed-radix encoding, strictly increasing along proper coordinatewise inclusion. -/
def rank : {n : Nat} → {k : Fin n → Nat} → Mask k → Nat
  | 0, _, _ => 0
  | n+1, k, a => (a 0).val + (k 0 + 1) * rank (k := fun i : Fin n => k i.succ) (fun i => a i.succ)

theorem rank_mono {n : Nat} {k : Fin n → Nat} {a b : Mask k}
    (h : leMask a b) : rank a ≤ rank b := by
  induction n with
  | zero => exact Nat.le_refl _
  | succ n ih =>
    have ht : leMask (k := fun i : Fin n => k i.succ) (fun i => a i.succ) (fun i => b i.succ) := fun i => h i.succ
    have hr := ih ht
    have h0 := h 0
    change (a 0).val + (k 0 + 1) * rank (fun i : Fin n => a i.succ) ≤ (b 0).val + (k 0 + 1) * rank (fun i : Fin n => b i.succ)
    exact Nat.add_le_add h0 (Nat.mul_le_mul_left _ hr)

theorem rank_injective {n : Nat} {k : Fin n → Nat} {a b : Mask k}
    (h : rank a = rank b) : a = b := by
  induction n with
  | zero => funext i; exact Fin.elim0 i
  | succ n ih =>
    change (a 0).val + (k 0 + 1) * rank (fun i : Fin n => a i.succ) = (b 0).val + (k 0 + 1) * rank (fun i : Fin n => b i.succ) at h
    have hmod := congrArg (fun x : Nat => x % (k 0 + 1)) h
    have h0 : (a 0).val = (b 0).val := by
      simpa [Nat.add_mod, Nat.mod_eq_of_lt (a 0).isLt, Nat.mod_eq_of_lt (b 0).isLt] using hmod
    have hmul : (k 0 + 1) * rank (fun i : Fin n => a i.succ) = (k 0 + 1) * rank (fun i : Fin n => b i.succ) := by omega
    have hr : rank (fun i : Fin n => a i.succ) = rank (fun i : Fin n => b i.succ) := Nat.eq_of_mul_eq_mul_left (by omega) hmul
    have ht := ih hr
    funext i
    refine Fin.cases ?_ (fun j => ?_) i
    · exact Fin.ext h0
    · exact congrFun ht j

def better {n : Nat} {k : Fin n → Nat} (w : Mask k → Nat) (a b : Mask k) : Prop :=
  w b < w a ∨ (w a = w b ∧ rank b < rank a)

def monotoneWeight {n : Nat} {k : Fin n → Nat} (w : Mask k → Nat) : Prop :=
  ∀ a b, leMask a b → w a ≤ w b

def upward {n : Nat} {k : Fin n → Nat} (P : Mask k → Prop) : Prop :=
  ∀ a b, leMask a b → P a → P b

/-- Either forced by the upward feasibility constraint, or the strictly better complement side. -/
def selected {n : Nat} {k : Fin n → Nat} (w : Mask k → Nat) (P : Mask k → Prop) (a : Mask k) : Prop :=
  P a ∧ (¬ P (complement a) ∨ better w a (complement a))

theorem better_of_ne {n : Nat} {k : Fin n → Nat} (w : Mask k → Nat) {a b : Mask k}
    (hne : a ≠ b) : better w a b ∨ better w b a := by
  have hr : rank a ≠ rank b := fun he => hne (rank_injective he)
  unfold better
  omega

theorem selection_exclusive {n : Nat} {k : Fin n → Nat} (w : Mask k → Nat) (P : Mask k → Prop) (a : Mask k) :
    ¬ (selected w P a ∧ selected w P (complement a)) := by
  intro ⟨ha,hb⟩
  have h1 := ha.2.resolve_left (by simpa using hb.1)
  have h2 := hb.2.resolve_left (by simpa [complement_involutive] using ha.1)
  simp only [complement_involutive, better] at h1 h2
  omega

theorem selection_complete {n : Nat} {k : Fin n → Nat} (w : Mask k → Nat) (P : Mask k → Prop) (a : Mask k)
    (hn : a ≠ complement a) (hp : P a ∨ P (complement a)) : selected w P a ∨ selected w P (complement a) := by
  classical
  simp only [selected, complement_involutive]
  rcases hp with hp | hp
  · by_cases hc : P (complement a)
    · rcases better_of_ne w hn with hw | hw
      · exact Or.inl ⟨hp, Or.inr hw⟩
      · exact Or.inr ⟨hc, Or.inr hw⟩
    · exact Or.inl ⟨hp, Or.inl hc⟩
  · by_cases ha : P a
    · rcases better_of_ne w hn with hw | hw
      · exact Or.inl ⟨ha, Or.inr hw⟩
      · exact Or.inr ⟨hp, Or.inr hw⟩
    · exact Or.inr ⟨hp, Or.inl ha⟩

theorem selected_weight_max {n : Nat} {k : Fin n → Nat} (w : Mask k → Nat) (P : Mask k → Prop) {a : Mask k}
    (ha : selected w P a) (hb : P (complement a)) : w (complement a) ≤ w a := by
  rcases ha.2 with h | h
  · exact False.elim (h hb)
  · unfold better at h
    omega

/-- The selected middle classes are mutually adjacent, even to themselves in the support relation. -/
theorem selected_compatible {n : Nat} {k : Fin n → Nat} {w : Mask k → Nat} {P : Mask k → Prop}
    (hw : monotoneWeight w) (hp : upward P) {a b : Mask k}
    (ha : selected w P a) (hb : selected w P b) : compatible a b := by
  classical
  apply Classical.byContradiction
  intro h
  have hba := (not_compatible_iff a b).mp h
  have hab := (not_compatible_iff b a).mp (fun hh => h (compatible_symm hh))
  have hpa := hp b (complement a) hba hb.1
  have hpb := hp a (complement b) hab ha.1
  have hwa := hw b (complement a) hba
  have hwb := hw a (complement b) hab
  have hra := rank_mono hba
  have hrb := rank_mono hab
  have h1 := ha.2.resolve_left (by simpa using hpa)
  have h2 := hb.2.resolve_left (by simpa using hpb)
  unfold better at h1 h2
  omega

/-- A self-complementary middle class may contribute a single vertex alongside all winners. -/
theorem selected_compatible_center {n : Nat} {k : Fin n → Nat} {w : Mask k → Nat} {P : Mask k → Prop}
    (hw : monotoneWeight w) (hp : upward P) {a c : Mask k}
    (ha : selected w P a) (hc : complement c = c) : compatible a c := by
  classical
  obtain ⟨i,hi⟩ := selected_compatible hw hp ha ha
  have hh : k i - (c i).val = (c i).val := congrArg (fun x : Mask k => (x i).val) hc
  have := (c i).isLt
  exact ⟨i, by omega⟩

/-- The per-pair upper bound, with two optional sides and arbitrary clique contributions. -/
theorem pair_upper (u v x y : Nat) (hx : x ≤ u) (hy : y ≤ v) (hd : x = 0 ∨ y = 0) :
    x + y ≤ max u v := by
  rcases hd with h | h <;> omega

theorem sum_pointwise {α : Type} (l : List α) (f g : α → Nat) (h : ∀ a ∈ l, f a ≤ g a) :
    (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a r ih =>
    have ha := h a (by simp)
    have hr := ih (fun b hb => h b (by simp [hb]))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem pairs_upper {α : Type} (pairs : List (α × α)) (w c : α → Nat)
    (hc : ∀ a, c a ≤ w a) (hd : ∀ p ∈ pairs, c p.1 = 0 ∨ c p.2 = 0) :
    (pairs.map fun p => c p.1 + c p.2).sum ≤ (pairs.map fun p => max (w p.1) (w p.2)).sum := by
  exact sum_pointwise pairs _ _ (fun p hp => pair_upper _ _ _ _ (hc p.1) (hc p.2) (hd p hp))

#print axioms complement_involutive
#print axioms not_compatible_iff
#print axioms rank_mono
#print axioms rank_injective
#print axioms selection_exclusive
#print axioms selection_complete
#print axioms selected_weight_max
#print axioms selected_compatible
#print axioms selected_compatible_center
#print axioms pairs_upper

end ChainClique11
