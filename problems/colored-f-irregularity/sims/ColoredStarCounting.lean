import Std

namespace ColoredStarCounting

/-- Binomial recurrence, including the zero convention. -/
def binom : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => binom n (k+1) + binom n k

@[simp] theorem binom_zero_right (n : Nat) : binom n 0 = 1 := by cases n <;> rfl

/-- Ordered bitmasks encode unordered selected subsets, not embeddings. -/
def masks : Nat → Nat → List (List Bool)
  | 0, 0 => [[]]
  | 0, _+1 => []
  | n+1, 0 => (masks n 0).map (false :: ·)
  | n+1, k+1 => (masks n (k+1)).map (false :: ·) ++ (masks n k).map (true :: ·)

def ones : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 1 else 0) + ones bs

theorem masks_length (n k : Nat) : (masks n k).length = binom n k := by
  induction n generalizing k with
  | zero => cases k <;> rfl
  | succ n ih => cases k <;> simp [masks, binom, ih]

theorem mem_masks (n k : Nat) (bs : List Bool) :
    bs ∈ masks n k ↔ bs.length = n ∧ ones bs = k := by
  induction n generalizing k bs with
  | zero => cases k <;> cases bs <;> simp [masks, ones]
  | succ n ih =>
    cases k <;> cases bs with
    | nil => simp [masks]
    | cons b bs => cases b <;> simp [masks, ones, ih] <;> omega

theorem nodup_cons_map {α : Type} (b : α) (xs : List (List α)) (h : xs.Nodup) :
    (xs.map (b :: ·)).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp_all [List.nodup_cons, List.mem_map]

theorem masks_nodup (n k : Nat) : (masks n k).Nodup := by
  induction n generalizing k with
  | zero => cases k <;> simp [masks]
  | succ n ih =>
    cases k with
    | zero => exact nodup_cons_map false _ (ih 0)
    | succ k =>
      rw [masks, List.nodup_append]
      refine ⟨nodup_cons_map false _ (ih _), nodup_cons_map true _ (ih _), ?_⟩
      intro a ha b hb
      obtain ⟨x, _, rfl⟩ := List.mem_map.mp ha
      obtain ⟨y, _, rfl⟩ := List.mem_map.mp hb
      simp

def selected (i : Nat) (bs : List Bool) : Bool := bs[i]? == some true

@[simp] theorem selected_zero (b : Bool) (bs : List Bool) : selected 0 (b::bs) = b := by
  cases b <;> rfl

@[simp] theorem selected_succ (i : Nat) (b : Bool) (bs : List Bool) :
    selected (i+1) (b::bs) = selected i bs := rfl

@[simp] theorem filter_all_false {α : Type} (xs : List α) : xs.filter (fun _ => false) = [] := by
  induction xs <;> simp_all

@[simp] theorem filter_all_true {α : Type} (xs : List α) : xs.filter (fun _ => true) = xs := by
  induction xs <;> simp_all

theorem zero_selected (n i : Nat) : ((masks n 0).filter (selected i)).length = 0 := by
  induction n generalizing i with
  | zero => simp [masks, selected]
  | succ n ih =>
    rw [masks]
    cases i <;> simp [List.filter_map, Function.comp_def, ih]

theorem selected_length (n k i : Nat) (hi : i < n+1) :
    ((masks (n+1) (k+1)).filter (selected i)).length = binom n k := by
  induction n generalizing k i with
  | zero =>
    have e : i = 0 := by omega
    subst i
    cases k <;> simp [masks, selected, binom]
  | succ n ih =>
    rw [masks]
    cases i with
    | zero => simp [List.filter_append, List.filter_map, Function.comp_def, masks_length]
    | succ i =>
      have hi' : i < n+1 := by omega
      cases k with
      | zero =>
        simp [List.filter_append, List.filter_map, Function.comp_def, ih 0 i hi', zero_selected]
      | succ k =>
        simp [List.filter_append, List.filter_map, Function.comp_def,
          ih (k+1) i hi', ih k i hi', binom]

/-- Actual selected vertex list, in the fixed order of the neighbor list. -/
def selectVertices {α : Type} : List α → List Bool → List α
  | x::xs, b::bs => if b then x :: selectVertices xs bs else selectVertices xs bs
  | _, _ => []

theorem select_mem {α : Type} (xs : List α) (bs : List Bool) {x : α}
    (h : x ∈ selectVertices xs bs) : x ∈ xs := by
  induction xs generalizing bs with
  | nil => simp [selectVertices] at h
  | cons y ys ih =>
    cases bs with
    | nil => simp [selectVertices] at h
    | cons b bs =>
      cases b <;> simp [selectVertices] at h
      · exact List.mem_cons.mpr (Or.inr (ih bs h))
      · rcases h with e|h
        · exact List.mem_cons.mpr (Or.inl e)
        · exact List.mem_cons.mpr (Or.inr (ih bs h))

theorem select_inj {α : Type} (xs : List α) (h : xs.Nodup)
    (b c : List Bool) (hb : b.length = xs.length) (hc : c.length = xs.length)
    (eq : selectVertices xs b = selectVertices xs c) : b = c := by
  induction xs generalizing b c with
  | nil => cases b <;> cases c <;> simp_all
  | cons x xs ih =>
    cases b with
    | nil => simp at hb
    | cons p b =>
      cases c with
      | nil => simp at hc
      | cons q c =>
        simp at hb hc
        obtain ⟨hn, hd⟩ := List.nodup_cons.mp h
        cases p <;> cases q <;> simp [selectVertices] at eq ⊢
        · exact ih hd b c hb hc eq
        · exfalso
          apply hn
          apply select_mem xs b
          rw [eq]
          simp
        · exfalso
          apply hn
          apply select_mem xs c
          rw [← eq]
          simp
        · exact ih hd b c hb hc eq

theorem select_length {α : Type} (xs : List α) (bs : List Bool)
    (h : bs.length = xs.length) : (selectVertices xs bs).length = ones bs := by
  induction xs generalizing bs with
  | nil => cases bs <;> simp_all [selectVertices, ones]
  | cons x xs ih =>
    cases bs with
    | nil => simp at h
    | cons b bs =>
      simp at h
      cases b <;> simp [selectVertices, ones, ih bs h, Nat.add_comm]

theorem sublist_mask {α : Type} {ys xs : List α} (h : ys.Sublist xs) :
    ∃ bs, bs.length = xs.length ∧ selectVertices xs bs = ys := by
  induction h with
  | slnil => exact ⟨[], rfl, rfl⟩
  | cons x h ih =>
    obtain ⟨bs, hl, hs⟩ := ih
    exact ⟨false::bs, by simp [hl], by simpa [selectVertices] using hs⟩
  | cons_cons x h ih =>
    obtain ⟨bs, hl, hs⟩ := ih
    exact ⟨true::bs, by simp [hl], by simp [selectVertices, hs]⟩

theorem sublist_exact_mask {α : Type} {ys xs : List α} (h : ys.Sublist xs) :
    ∃ bs ∈ masks xs.length ys.length, selectVertices xs bs = ys := by
  obtain ⟨bs, hl, hs⟩ := sublist_mask h
  refine ⟨bs, (mem_masks _ _ _).mpr ⟨hl, ?_⟩, hs⟩
  rw [← select_length xs bs hl, hs]

theorem nodup_cons_product {α : Type} (xs : List α) (ys : List (List α))
    (hx : xs.Nodup) (hy : ys.Nodup) :
    (xs.flatMap (fun x => ys.map (x :: ·))).Nodup := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    obtain ⟨hn, hd⟩ := List.nodup_cons.mp hx
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨nodup_cons_map x ys hy, ih hd, ?_⟩
    intro u hu v hv
    obtain ⟨us, _, rfl⟩ := List.mem_map.mp hu
    obtain ⟨z, hz, hv⟩ := List.mem_flatMap.mp hv
    obtain ⟨vs, _, rfl⟩ := List.mem_map.mp hv
    intro eq
    apply hn
    have e : x = z := (List.cons.inj eq).1
    rwa [e]

/-- Literal stars have one mask per leaf type, whose neighbor lists are disjoint. -/
def choices : List (Nat × Nat) → List (List (List Bool))
  | [] => [[]]
  | (d,k)::rest => (masks d k).flatMap (fun b => (choices rest).map (b :: ·))

def validChoices : List (Nat × Nat) → List (List Bool) → Prop
  | [], [] => True
  | (d,k)::ds, b::bs => b.length = d ∧ ones b = k ∧ validChoices ds bs
  | _, _ => False

theorem choices_mem (ds : List (Nat × Nat)) (bs : List (List Bool)) :
    bs ∈ choices ds ↔ validChoices ds bs := by
  induction ds generalizing bs with
  | nil => cases bs <;> simp [choices, validChoices]
  | cons p ds ih =>
    rcases p with ⟨d,k⟩
    cases bs with
    | nil => simp [choices, validChoices]
    | cons b bs =>
      simp [choices, validChoices, List.mem_flatMap, List.mem_map, mem_masks, ih, and_assoc]
      constructor
      · rintro ⟨a, ha, hk, hv, rfl⟩
        exact ⟨ha,hk,hv⟩
      · rintro ⟨ha,hk,hv⟩
        exact ⟨b,ha,hk,hv,rfl⟩

theorem choices_nodup (ds : List (Nat × Nat)) : (choices ds).Nodup := by
  induction ds with
  | nil => simp [choices]
  | cons p ds ih =>
    rcases p with ⟨d,k⟩
    exact nodup_cons_product _ _ (masks_nodup d k) ih

theorem flatMap_const_length {α β : Type} (xs : List α) (f : α → List β)
    (m : Nat) (h : ∀ x ∈ xs, (f x).length = m) :
    (xs.flatMap f).length = xs.length * m := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp [List.flatMap_cons, h x (by simp), ih (fun y hy => h y (by simp [hy])), Nat.succ_mul, Nat.add_comm]

theorem choices_length (ds : List (Nat × Nat)) :
    (choices ds).length = (ds.map (fun p => binom p.1 p.2)).prod := by
  induction ds with
  | nil => rfl
  | cons p ds ih =>
    rcases p with ⟨d,k⟩
    rw [choices, flatMap_const_length _ _ (choices ds).length (by simp), masks_length, ih]
    rfl

/-- Distinguished leaf in the first type; relabeling types puts any type first. -/
def containing (d k i : Nat) (rest : List (Nat × Nat)) : List (List (List Bool)) :=
  ((masks (d+1) (k+1)).filter (selected i)).flatMap (fun b => (choices rest).map (b :: ·))

theorem containing_length (d k i : Nat) (hi : i < d+1) (rest : List (Nat × Nat)) :
    (containing d k i rest).length = binom d k * (rest.map (fun p => binom p.1 p.2)).prod := by
  rw [containing, flatMap_const_length _ _ (choices rest).length (by simp), selected_length d k i hi, choices_length]

/-- A more direct form: omission of the larger center produces the smaller
    count regardless of the choice of tag. -/
theorem omission_gap (T x y u v A : Nat) (hx : x ≤ T) (hy : y ≤ T)
    (hu : u ≤ A) (h : x + A < y) :
    T - y + u < T - x + v := by omega

#print axioms mem_masks
#print axioms masks_nodup
#print axioms selected_length
#print axioms select_inj
#print axioms sublist_exact_mask
#print axioms choices_mem
#print axioms choices_nodup
#print axioms choices_length
#print axioms containing_length
#print axioms omission_gap

end ColoredStarCounting
