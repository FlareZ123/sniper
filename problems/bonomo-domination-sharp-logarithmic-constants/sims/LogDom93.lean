import Std
namespace LogDom93

abbrev V (m n : Nat) := Sum (Fin m) (Fin n × Bool)

def Adj {m n : Nat} (inc : Fin n → Fin m → Prop) : V m n → V m n → Prop
  | .inl a, .inl b => a ≠ b
  | .inl a, .inr (e, _) => inc e a
  | .inr (e, _), .inl a => inc e a
  | .inr _, .inr _ => False

def Cover {m n : Nat} (inc : Fin n → Fin m → Prop) (l : List (Fin m)) : Prop :=
  ∀ e, ∃ s ∈ l, inc e s

def Roman {m n : Nat} (inc : Fin n → Fin m → Prop) (f : V m n → Fin 3) : Prop :=
  ∀ v, f v = 0 → ∃ w, Adj inc v w ∧ f w = 2

def weight {m n : Nat} (f : V m n → Nat) : Nat :=
  ((List.finRange m).map (fun s => f (.inl s))).sum +
  ((List.finRange n).map (fun e => f (.inr (e,false)) + f (.inr (e,true)))).sum

theorem filter_cost {α : Type} (l : List α) (p : α → Bool) (w : α → Nat) (k : Nat)
    (h : ∀ a ∈ l, p a = true → k ≤ w a) : k * (l.filter p).length ≤ (l.map w).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ht := ih (fun b hb => h b (by simp [hb]))
    by_cases hp : p a = true
    · have ha := h a (by simp) hp
      simp [hp, Nat.mul_add]
      omega
    · simp [hp]
      omega

theorem two_filter_cost {α : Type} (l : List α) (p q : α → Bool) (w : α → Nat)
    (h : ∀ a ∈ l, (if p a then 1 else 0) + (if q a then 1 else 0) ≤ w a) :
    (l.filter p).length + (l.filter q).length ≤ (l.map w).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ht := ih (fun b hb => h b (by simp [hb]))
    have ha := h a (by simp)
    cases hp : p a <;> cases hq : q a <;> simp [hp,hq] at ha ⊢ <;> omega

theorem sum_le_const_mul {α : Type} (l : List α) (w : α → Nat) (k : Nat)
    (h : ∀ a ∈ l, w a ≤ k) : (l.map w).sum ≤ k*l.length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ht := ih (fun b hb => h b (by simp [hb]))
    have ha := h a (by simp)
    simp [Nat.mul_add]
    omega

theorem roman_extract {m n : Nat} (inc : Fin n → Fin m → Prop)
    (hcov : ∀ e, ∃ s, inc e s) (f : V m n → Fin 3) (hf : Roman inc f) :
    ∃ l : List (Fin m), Cover inc l ∧ 2*l.length ≤ weight (fun v => (f v).val) := by
  classical
  let sel := (List.finRange m).filter (fun s => decide (f (.inl s) = 2))
  let bad := (List.finRange n).filter (fun e => decide (¬ ∃ s ∈ sel, inc e s))
  let pick : Fin n → Fin m := fun e => Classical.choose (hcov e)
  have hsel (s : Fin m) : s ∈ sel ↔ f (.inl s) = 2 := by simp [sel]
  have hbad (e : Fin n) : e ∈ bad ↔ ¬ ∃ s ∈ sel, inc e s := by simp [bad]
  have htwins (e : Fin n) (he : e ∈ bad) (b : Bool) : f (.inr (e,b)) ≠ 0 := by
    intro hz
    obtain ⟨w, hw, h2⟩ := hf (.inr (e,b)) hz
    cases w with
    | inl s => exact (hbad e).mp he ⟨s, (hsel s).mpr h2, hw⟩
    | inr p => exact hw
  refine ⟨sel ++ bad.map pick, ?_, ?_⟩
  · intro e
    by_cases he : ∃ s ∈ sel, inc e s
    · obtain ⟨s,hs,hi⟩ := he
      exact ⟨s, by simp [hs], hi⟩
    · exact ⟨pick e, by exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨e, (hbad e).mpr he, rfl⟩)), Classical.choose_spec (hcov e)⟩
  · have hs : 2*sel.length ≤ ((List.finRange m).map (fun s => (f (.inl s)).val)).sum := by
      apply filter_cost
      intro s _ h
      have hh : f (.inl s) = 2 := by simpa using h
      simp [hh]
    have hb : 2*bad.length ≤ ((List.finRange n).map (fun e => (f (.inr (e,false))).val + (f (.inr (e,true))).val)).sum := by
      apply filter_cost
      intro e he h
      have hh : e ∈ bad := (hbad e).mpr (of_decide_eq_true h)
      have h0 := htwins e hh false
      have h1 := htwins e hh true
      have h0' : 0 < (f (.inr (e,false))).val := by omega
      have h1' : 0 < (f (.inr (e,true))).val := by omega
      omega
    simp [weight, Nat.mul_add]
    omega

abbrev Label := Bool × Bool

def Has (l : Label) (c : Bool) : Bool := if c then l.2 else l.1

def Count (l : Label) : Nat := (if l.1 then 1 else 0) + (if l.2 then 1 else 0)

def Rainbow {m n : Nat} (inc : Fin n → Fin m → Prop) (f : V m n → Label) : Prop :=
  ∀ v, f v = (false,false) → ∀ c, ∃ w, Adj inc v w ∧ Has (f w) c = true

theorem rainbow_extract {m n : Nat} (inc : Fin n → Fin m → Prop)
    (hcov : ∀ e, ∃ s, inc e s) (f : V m n → Label) (hf : Rainbow inc f) :
    ∃ l : List (Fin m), Cover inc l ∧ 2*l.length ≤ weight (fun v => Count (f v)) := by
  classical
  let sel : Bool → List (Fin m) := fun c => (List.finRange m).filter (fun s => Has (f (.inl s)) c)
  let bad : Bool → List (Fin n) := fun c => (List.finRange n).filter (fun e => decide (¬ ∃ s ∈ sel c, inc e s))
  let pick : Fin n → Fin m := fun e => Classical.choose (hcov e)
  let l : Bool → List (Fin m) := fun c => sel c ++ (bad c).map pick
  have hsel (c : Bool) (s : Fin m) : s ∈ sel c ↔ Has (f (.inl s)) c = true := by simp [sel]
  have hbad (c : Bool) (e : Fin n) : e ∈ bad c ↔ ¬ ∃ s ∈ sel c, inc e s := by simp [bad]
  have hcover (c : Bool) : Cover inc (l c) := by
    intro e
    by_cases he : ∃ s ∈ sel c, inc e s
    · obtain ⟨s,hs,hi⟩ := he
      exact ⟨s, by simp [l,hs], hi⟩
    · exact ⟨pick e, by exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨e, (hbad c e).mpr he, rfl⟩)), Classical.choose_spec (hcov e)⟩
  have htwins (c : Bool) (e : Fin n) (he : e ∈ bad c) (b : Bool) : f (.inr (e,b)) ≠ (false,false) := by
    intro hz
    obtain ⟨w, hw, hc⟩ := hf (.inr (e,b)) hz c
    cases w with
    | inl s => exact (hbad c e).mp he ⟨s, (hsel c s).mpr hc, hw⟩
    | inr p => exact hw
  have hpos (a : Label) (ha : a ≠ (false,false)) : 1 ≤ Count a := by
    obtain ⟨r,b⟩ := a
    cases r <;> cases b <;> simp [Count] at ha ⊢
  have hs : (sel false).length + (sel true).length ≤ ((List.finRange m).map (fun s => Count (f (.inl s)))).sum := by
    apply two_filter_cost
    intro s _
    simp [Has, Count]
  have hb : (bad false).length + (bad true).length ≤ ((List.finRange n).map (fun e => Count (f (.inr (e,false))) + Count (f (.inr (e,true))))).sum := by
    apply two_filter_cost
    intro e he
    by_cases h0 : e ∈ bad false
    · have h0' := hpos _ (htwins false e h0 false)
      have h1' := hpos _ (htwins false e h0 true)
      split <;> split <;> omega
    · by_cases h1 : e ∈ bad true
      · have h0' := hpos _ (htwins true e h1 false)
        have h1' := hpos _ (htwins true e h1 true)
        split <;> split <;> omega
      · have hn0 : ¬ (¬ ∃ s ∈ sel false, inc e s) := fun hh => h0 ((hbad false e).mpr hh)
        have hn1 : ¬ (¬ ∃ s ∈ sel true, inc e s) := fun hh => h1 ((hbad true e).mpr hh)
        simp only [decide_eq_false hn0, decide_eq_false hn1, Bool.false_eq_true, ite_false, Nat.zero_add, Nat.zero_le]
  have hsum : (l false).length + (l true).length ≤ weight (fun v => Count (f v)) := by
    simp [l,weight]; omega
  by_cases h : (l false).length ≤ (l true).length
  · exact ⟨l false, hcover false, by omega⟩
  · exact ⟨l true, hcover true, by omega⟩

-- Upper direction: a cover labels its selected set vertices with full weight.
def CoverLabel {m n : Nat} (l : List (Fin m)) : V m n → Fin 3
  | .inl s => if s ∈ l then 2 else 0
  | .inr _ => 0

def RainbowCoverLabel {m n : Nat} (l : List (Fin m)) : V m n → Label
  | .inl s => if s ∈ l then (true,true) else (false,false)
  | .inr _ => (false,false)

theorem sum_indicator {α : Type} (l : List α) (p : α → Bool) :
    (l.map (fun a => if p a then 2 else 0)).sum = 2*(l.filter p).length := by
  induction l with
  | nil => simp
  | cons a l ih => cases h : p a <;> simp [h,ih,Nat.mul_add] <;> omega

theorem cover_label_weight {m n : Nat} (l : List (Fin m)) :
    weight (fun v : V m n => (CoverLabel l v).val) ≤ 2*l.length := by
  let sel := (List.finRange m).filter (fun s => decide (s ∈ l))
  have hn : sel.Nodup := List.Nodup.sublist List.filter_sublist (List.nodup_finRange m)
  have hsub : sel ⊆ l := by
    intro a ha
    simpa [sel] using ha
  have hlen := hn.length_le_of_subset hsub
  have hsum : ((List.finRange m).map (fun s => (CoverLabel l (.inl s : V m n)).val)).sum = 2*sel.length := by
    have he : (List.finRange m).map (fun s => (CoverLabel l (.inl s : V m n)).val) = (List.finRange m).map (fun s => if decide (s ∈ l) then 2 else 0) := by
      apply List.map_congr_left
      intro s _
      by_cases hs : s ∈ l <;> simp [CoverLabel,hs]
    rw [he,sum_indicator]
  have hz : ((List.finRange n).map (fun e => (CoverLabel l (.inr (e,false) : V m n)).val + (CoverLabel l (.inr (e,true) : V m n)).val)).sum = 0 := by
    change ((List.finRange n).map (fun _ => 0)).sum = 0
    generalize List.finRange n = t
    induction t with
    | nil => simp
    | cons a t ih => simp [ih]
  unfold weight
  rw [hsum,hz]
  omega

theorem cover_roman {m n : Nat} (inc : Fin n → Fin m → Prop) (hn : 0 < n)
    (l : List (Fin m)) (hc : Cover inc l) :
    Roman inc (CoverLabel l) ∧ weight (fun v : V m n => (CoverLabel l v).val) ≤ 2*l.length := by
  refine ⟨?_,cover_label_weight l⟩
  intro v hv
  cases v with
  | inl s =>
    have hs : s ∉ l := by
      intro h; simp [CoverLabel,h] at hv
    obtain ⟨t,ht,_⟩ := hc ⟨0,hn⟩
    have hne : s ≠ t := fun h => hs (h ▸ ht)
    exact ⟨.inl t,hne,by simp [CoverLabel,ht]⟩
  | inr p =>
    obtain ⟨t,ht,hi⟩ := hc p.1
    exact ⟨.inl t,hi,by simp [CoverLabel,ht]⟩

theorem cover_rainbow {m n : Nat} (inc : Fin n → Fin m → Prop) (hn : 0 < n)
    (l : List (Fin m)) (hc : Cover inc l) :
    Rainbow inc (RainbowCoverLabel l) ∧ weight (fun v : V m n => Count (RainbowCoverLabel l v)) ≤ 2*l.length := by
  constructor
  · intro v hv c
    cases v with
    | inl s =>
      have hs : s ∉ l := by
        intro h; simp [RainbowCoverLabel,h] at hv
      obtain ⟨t,ht,_⟩ := hc ⟨0,hn⟩
      have hne : s ≠ t := fun h => hs (h ▸ ht)
      exact ⟨.inl t,hne,by cases c <;> simp [RainbowCoverLabel,Has,ht]⟩
    | inr p =>
      obtain ⟨t,ht,hi⟩ := hc p.1
      exact ⟨.inl t,hi,by cases c <;> simp [RainbowCoverLabel,Has,ht]⟩
  · have he : (fun v : V m n => Count (RainbowCoverLabel l v)) = (fun v => (CoverLabel l v).val) := by
      funext v
      cases v with
      | inl s => by_cases hs : s ∈ l <;> simp [RainbowCoverLabel,CoverLabel,Count,hs]
      | inr p => simp [RainbowCoverLabel,CoverLabel,Count]
    rw [he]
    exact cover_label_weight l

-- Local scaled-mass implication for weak numeric LP rounding. Numerators are
-- over a common positive denominator Q. k = s+1, X is the self mass,
-- Y the neighbor mass, L the scale numerator, d the deterministic sum.
theorem weak_residual_mass (s X Y L Q d : Nat)
    (hLP : (s+1)*X+Y ≥ (s+1)*L) (hself : X < Q) (hfloor : d ≤ s) :
    X+Y+2*s*Q ≥ (s+1)*L+d*Q := by
  have hx : s*X ≤ s*Q := Nat.mul_le_mul_left s (Nat.le_of_lt hself)
  have hd : d*Q ≤ s*Q := Nat.mul_le_mul_right Q hfloor
  rw [Nat.add_mul, Nat.one_mul] at hLP
  rw [Nat.mul_assoc, Nat.two_mul]
  omega

theorem closed_residual_mass (s Y L Q d : Nat)
    (hLP : Y ≥ (s+1)*L) (hfloor : d ≤ s) :
    Y+s*Q ≥ (s+1)*L+d*Q := by
  have hd : d*Q ≤ s*Q := Nat.mul_le_mul_right Q hfloor
  omega

theorem weak_total_mass (s X Y L Q : Nat)
    (hLP : (s+1)*X+Y ≥ (s+1)*L) (hself : X < Q) :
    X+Y+s*Q ≥ (s+1)*L := by
  have hx : s*X ≤ s*Q := Nat.mul_le_mul_left s (Nat.le_of_lt hself)
  rw [Nat.add_mul, Nat.one_mul] at hLP
  omega

#print axioms cover_roman
#print axioms cover_rainbow
#print axioms weak_total_mass
#print axioms roman_extract
#print axioms rainbow_extract
#print axioms weak_residual_mass
#print axioms closed_residual_mass
end LogDom93
