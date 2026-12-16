import Std

namespace RainbowGap93

inductive Color where
  | zero | red | blue
  deriving DecidableEq, Repr

abbrev V (n m M : Nat) := Sum (Fin n) (Fin m × Fin M)

def adj {n m M : Nat} (inc : Fin m → Fin n → Prop) : V n m M → V n m M → Prop
  | .inl u, .inl v => u ≠ v
  | .inl u, .inr (e, _) => inc e u
  | .inr (e, _), .inl u => inc e u
  | .inr _, .inr _ => False

def Has {n m M : Nat} (inc : Fin m → Fin n → Prop)
    (f : V n m M → Color) (v : V n m M) (c : Color) : Prop :=
  ∃ w, adj inc v w ∧ f w = c

def Outer {n m M : Nat} (inc : Fin m → Fin n → Prop) (f : V n m M → Color) : Prop :=
  ∀ v, f v = .zero → Has inc f v .red ∧ Has inc f v .blue

def Double {n m M : Nat} (inc : Fin m → Fin n → Prop) (f : V n m M → Color) : Prop :=
  ∀ v, (f v = .red ∨ Has inc f v .red) ∧ (f v = .blue ∨ Has inc f v .blue)

def TwoColorable {n m : Nat} (inc : Fin m → Fin n → Prop) : Prop :=
  ∃ b : Fin n → Bool, ∀ e, ∃ u v, inc e u ∧ inc e v ∧ b u = false ∧ b v = true

def edgeWeight {n m M : Nat} (f : V n m M → Color) (e : Fin m) : Nat :=
  ((List.finRange M).filter (fun i => f (.inr (e,i)) != .zero)).length

def weight {n m M : Nat} (f : V n m M → Color) : Nat :=
  ((List.finRange n).filter (fun u => f (.inl u) != .zero)).length +
  ((List.finRange m).map (edgeWeight f)).sum

theorem symmetric {n m M : Nat} (inc : Fin m → Fin n → Prop) (v w : V n m M) :
    adj inc v w ↔ adj inc w v := by
  cases v <;> cases w <;> simp [adj, ne_comm]

theorem loopless {n m M : Nat} (inc : Fin m → Fin n → Prop) (v : V n m M) :
    ¬ adj inc v v := by cases v <;> simp [adj]

theorem double_to_outer {n m M : Nat} (inc : Fin m → Fin n → Prop) (f : V n m M → Color)
    (h : Double inc f) : Outer inc f := by
  intro v hv
  obtain ⟨hr,hb⟩ := h v
  simp [hv] at hr hb
  exact ⟨hr,hb⟩

def label {n m M : Nat} (b : Fin n → Bool) : V n m M → Color
  | .inl u => if b u then .blue else .red
  | .inr _ => .zero

theorem yes_gap {n m M : Nat} (inc : Fin m → Fin n → Prop) (hm : 0 < m)
    (hc : TwoColorable inc) : ∃ f : V n m M → Color, Double inc f ∧ weight f ≤ n := by
  obtain ⟨b,hb⟩ := hc
  refine ⟨label b, ?_, ?_⟩
  · intro w
    cases w with
    | inl a =>
      obtain ⟨u,v,_,_,hu,hv⟩ := hb ⟨0,hm⟩
      constructor
      · by_cases h : a = u
        · left; simp [label,h,hu]
        · right; exact ⟨.inl u, h, by simp [label,hu]⟩
      · by_cases h : a = v
        · left; simp [label,h,hv]
        · right; exact ⟨.inl v, h, by simp [label,hv]⟩
    | inr p =>
      obtain ⟨e,i⟩ := p
      obtain ⟨u,v,hu,hv,bu,bv⟩ := hb e
      exact ⟨Or.inr ⟨.inl u,hu,by simp [label,bu]⟩,
        Or.inr ⟨.inl v,hv,by simp [label,bv]⟩⟩
  · have h : ∀ e : Fin m, edgeWeight (label (M:=M) b) e = 0 := by
      intro e; simp [edgeWeight,label]
    have hz : ((List.finRange m).map (edgeWeight (label (M:=M) b))).sum = 0 := by
      have hmz : (List.finRange m).map (edgeWeight (label (M:=M) b)) = (List.finRange m).map (fun _ => 0) := by
        apply List.map_congr_left
        intro e _
        exact h e
      rw [hmz]
      generalize List.finRange m = l
      induction l with
      | nil => rfl
      | cons a t ih => simp [ih]
    unfold weight
    rw [hz, Nat.add_zero]
    simpa using List.length_filter_le (l := List.finRange n) (p := fun u => label (m:=m) (M:=M) b (.inl u) != .zero)

theorem sum_ge_of_mem {x : Nat} {xs : List Nat} (h : x ∈ xs) : x ≤ xs.sum := by
  induction xs with
  | nil => simp at h
  | cons a t ih =>
    simp only [List.mem_cons] at h
    simp only [List.sum_cons]
    rcases h with rfl | h
    · omega
    · have := ih h; omega

theorem full_edge_weight {n m M : Nat} (f : V n m M → Color) (e : Fin m)
    (h : ∀ i, f (.inr (e,i)) ≠ .zero) : M ≤ weight f := by
  have he : edgeWeight f e = M := by
    unfold edgeWeight
    rw [List.filter_eq_self.mpr]
    · simp
    · intro i _; simpa using h i
  have hmem : edgeWeight f e ∈ (List.finRange m).map (edgeWeight f) := by simp
  have hs := sum_ge_of_mem hmem
  unfold weight
  omega

theorem no_gap {n m M : Nat} (inc : Fin m → Fin n → Prop)
    (hn : ¬ TwoColorable inc) (f : V n m M → Color) (hf : Outer inc f) : M ≤ weight f := by
  classical
  by_cases h : ∃ e : Fin m, ∀ i : Fin M, f (.inr (e,i)) ≠ .zero
  · obtain ⟨e,he⟩ := h
    exact full_edge_weight f e he
  · exfalso
    apply hn
    refine ⟨fun u => decide (f (.inl u) = .blue), ?_⟩
    intro e
    have hi : ∃ i : Fin M, f (.inr (e,i)) = .zero := by
      apply Classical.byContradiction
      intro hnz
      apply h
      refine ⟨e,fun i hi => hnz ⟨i,hi⟩⟩
    obtain ⟨i,hi⟩ := hi
    obtain ⟨⟨u,hu,ru⟩,⟨v,hv,bv⟩⟩ := hf (.inr (e,i)) hi
    cases u with
    | inr p => exact False.elim hu
    | inl u =>
      cases v with
      | inr p => exact False.elim hv
      | inl v => exact ⟨u,v,hu,hv,by simp [ru],by simp [bv]⟩

theorem no_gap_double {n m M : Nat} (inc : Fin m → Fin n → Prop)
    (hn : ¬ TwoColorable inc) (f : V n m M → Color) (hf : Double inc f) : M ≤ weight f :=
  no_gap inc hn f (double_to_outer inc f hf)

#print axioms symmetric
#print axioms loopless
#print axioms double_to_outer
#print axioms yes_gap
#print axioms no_gap
#print axioms no_gap_double

end RainbowGap93
