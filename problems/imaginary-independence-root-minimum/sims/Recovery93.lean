import Std
namespace Recovery93

def Avoids {α : Type} (M : α → Prop) (D : List α) : Prop :=
  ∀ x ∈ D, ¬ M x

theorem avoids_append {α : Type} (M : α → Prop) (D E : List α) :
    Avoids M (D ++ E) ↔ Avoids M D ∧ Avoids M E := by
  simp only [Avoids,List.mem_append]
  constructor
  · intro h
    exact ⟨fun x hx => h x (Or.inl hx), fun x hx => h x (Or.inr hx)⟩
  · intro h x hx
    exact hx.elim (h.1 x) (h.2 x)

theorem actual_union_feasible {α : Type} (valid : (α → Prop) → Prop)
    (M : α → Prop) (D E : List α) (hM : valid M)
    (hD : Avoids M D) (hE : Avoids M E) :
    ∃ N, valid N ∧ Avoids N (D ++ E) := by
  exact ⟨M,hM,(avoids_append M D E).2 ⟨hD,hE⟩⟩

theorem incompatible_recoveries {α : Type} (valid : (α → Prop) → Prop)
    (M : α → Prop) (D E : List α) (hM : valid M)
    (bad : ¬ ∃ N, valid N ∧ Avoids N (D ++ E)) :
    ¬ (Avoids M D ∧ Avoids M E) := by
  intro h
  exact bad (actual_union_feasible valid M D E hM h.1 h.2)

theorem avoids_flatten {α : Type} (M : α → Prop) (Ds : List (List α))
    (h : ∀ D ∈ Ds, Avoids M D) : Avoids M Ds.flatten := by
  induction Ds with
  | nil => simp [Avoids]
  | cons D Ds ih =>
    have hD := h D (by simp)
    have htail : ∀ E ∈ Ds, Avoids M E := by
      intro E hE
      exact h E (by simp [hE])
    exact (avoids_append M D Ds.flatten).2 ⟨hD,ih htail⟩

def hits : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 1 else 0)+hits bs

def PairExclusion : List Bool → Prop
  | [] => True
  | b::bs => (b = true → ∀ c ∈ bs, c = false) ∧ PairExclusion bs

theorem hits_zero (bs : List Bool) (h : ∀ b ∈ bs, b=false) : hits bs=0 := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    have hb := h b (by simp)
    have ht : ∀ c ∈ bs, c=false := by
      intro c hc
      exact h c (by simp [hc])
    simp [hits,hb,ih ht]

theorem group_at_most_one (bs : List Bool) (h : PairExclusion bs) : hits bs ≤ 1 := by
  induction bs with
  | nil => simp [hits]
  | cons b bs ih =>
    have hh : (b=true → ∀ c ∈ bs, c=false) ∧ PairExclusion bs := h
    cases b with
    | false => simpa [hits] using ih hh.2
    | true => simp [hits,hits_zero bs (hh.1 rfl)]

theorem hits_append (bs cs : List Bool) : hits (bs++cs)=hits bs+hits cs := by
  induction bs with
  | nil => simp [hits]
  | cons b bs ih => simp [hits,ih,Nat.add_assoc]

theorem partition_bound (groups : List (List Bool))
    (h : ∀ bs ∈ groups, PairExclusion bs) : hits groups.flatten ≤ groups.length := by
  induction groups with
  | nil => simp [hits]
  | cons bs groups ih =>
    have hb := group_at_most_one bs (h bs (by simp))
    have ht : ∀ cs ∈ groups, PairExclusion cs := by
      intro cs hc
      exact h cs (by simp [hc])
    have hh := ih ht
    simp only [List.flatten_cons,hits_append,List.length_cons]
    omega

#print axioms avoids_append
#print axioms actual_union_feasible
#print axioms incompatible_recoveries
#print axioms avoids_flatten
#print axioms hits_zero
#print axioms group_at_most_one
#print axioms hits_append
#print axioms partition_bound
end Recovery93
