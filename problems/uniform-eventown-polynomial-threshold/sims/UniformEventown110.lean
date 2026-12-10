import Lean

/-! A core-Lean development for the uniform modular Eventown bound.
The universe is an arbitrary finite list without repetitions; sets are Boolean
predicates supported on the universe. A family is a list of distinct such sets.
No external libraries or axioms are required. -/
namespace UniformEventown110

universe u v w
variable {α : Type u} {β : Type v}

abbrev BSet (α : Type u) := α → Bool

def card (X : List α) (A : BSet α) : Nat := X.countP A

def supported (X : List α) (A : BSet α) : Prop := ∀ x, A x = true → x ∈ X

def sub (A B : BSet α) : Prop := ∀ x, A x = true → B x = true

def inter (A B : BSet α) : BSet α := fun x => A x && B x

def diff (A B : BSet α) : BSet α := fun x => A x && !B x

def uni (A B : BSet α) : BSet α := fun x => A x || B x

def empty : BSet α := fun _ => false

def one [DecidableEq α] (x : α) : BSet α := fun y => decide (y = x)

def ofList [DecidableEq α] (s : List α) : BSet α := fun x => decide (x ∈ s)

def family (X : List α) (F : List (BSet α)) (k l r : Nat) : Prop :=
  X.Nodup ∧ F.Nodup ∧ (∀ A ∈ F, supported X A ∧ card X A = k) ∧
  (∀ A ∈ F, ∀ B ∈ F, card X (inter A B) % l = r)

@[simp] theorem card_nil (A : BSet α) : card [] A = 0 := rfl
@[simp] theorem card_cons (x : α) (X : List α) (A : BSet α) :
    card (x::X) A = card X A + if A x then 1 else 0 := List.countP_cons
@[simp] theorem card_empty (X : List α) : card X (empty : BSet α) = 0 := by
  simp [card, empty]

theorem card_le_length (X : List α) (A : BSet α) : card X A ≤ X.length := List.countP_le_length

theorem card_congr {X : List α} {A B : BSet α}
    (h : ∀ x ∈ X, A x = B x) : card X A = card X B := by
  induction X with
  | nil => rfl
  | cons x X ih =>
    rw [card_cons, card_cons, h x (by simp), ih (fun y hy => h y (by simp [hy]))]

theorem card_mono_on {X : List α} {A B : BSet α}
    (h : ∀ x ∈ X, A x = true → B x = true) : card X A ≤ card X B := by
  induction X with
  | nil => simp
  | cons x X ih =>
    rw [card_cons, card_cons]
    have ht := ih (fun y hy => h y (by simp [hy]))
    have hx := h x (by simp)
    cases ha : A x <;> cases hb : B x <;> simp_all <;> omega

theorem card_mono {X : List α} {A B : BSet α} (h : sub A B) : card X A ≤ card X B :=
  card_mono_on (fun x _ => h x)

theorem card_split (X : List α) (A B : BSet α) :
    card X (inter A B) + card X (diff A B) = card X A := by
  induction X with
  | nil => simp
  | cons x X ih =>
    cases ha : A x <;> cases hb : B x <;> simp [card_cons, inter, diff, ha, hb] <;> omega

theorem card_filter (X : List α) (A B : BSet α) :
    card (X.filter B) A = card X (inter A B) := by
  simp only [card, List.countP_filter]
  rfl

theorem card_pos {X : List α} {A : BSet α} :
    0 < card X A ↔ ∃ x ∈ X, A x = true := List.countP_pos_iff

theorem card_zero {X : List α} {A : BSet α} :
    card X A = 0 ↔ ∀ x ∈ X, A x = false := by
  simp [card, List.countP_eq_zero]

theorem card_full {X : List α} {A : BSet α} :
    card X A = X.length ↔ ∀ x ∈ X, A x = true := List.countP_eq_length

theorem card_inter_comm (X : List α) (A B : BSet α) :
    card X (inter A B) = card X (inter B A) := by
  apply card_congr
  intro x hx
  simp [inter, Bool.and_comm]

theorem card_inter_self (X : List α) (A : BSet α) : card X (inter A A) = card X A := by
  apply card_congr
  simp [inter]

theorem card_inter_le (X : List α) (A B : BSet α) : card X (inter A B) ≤ card X A := by
  have := card_split X A B
  omega

theorem card_inter_le_right (X : List α) (A B : BSet α) : card X (inter A B) ≤ card X B := by
  rw [card_inter_comm]; exact card_inter_le X B A

theorem card_inter_eq_of_sub {X : List α} {A B : BSet α} (h : sub A B) :
    card X (inter A B) = card X A := by
  apply card_congr
  intro x hx
  have hx' := h x
  cases ha : A x <;> simp_all [inter]

theorem sub_of_card_inter_eq {X : List α} {A B : BSet α} (hA : supported X A)
    (h : card X (inter A B) = card X A) : sub A B := by
  have hs := card_split X A B
  have hz : card X (diff A B) = 0 := by omega
  intro x ha
  have hzero := card_zero.mp hz x (hA x ha)
  simp [diff, ha] at hzero
  exact hzero

theorem sub_antisymm {A B : BSet α} (h1 : sub A B) (h2 : sub B A) : A = B := by
  funext x
  have h1x := h1 x; have h2x := h2 x
  cases ha : A x <;> cases hb : B x <;> simp_all

theorem sub_refl (A : BSet α) : sub A A := fun _ h => h

theorem sub_trans {A B C : BSet α} (h1 : sub A B) (h2 : sub B C) : sub A C :=
  fun x hx => h2 x (h1 x hx)

theorem card_eq_length_filter (X : List α) (A : BSet α) : card X A = (X.filter A).length := List.countP_eq_length_filter

theorem supported_inter_left {X : List α} {A B : BSet α} (hA : supported X A) : supported X (inter A B) := by
  intro x hx
  exact hA x (Bool.and_eq_true_iff.mp hx).1

theorem supported_diff {X : List α} {A B : BSet α} (hA : supported X A) : supported X (diff A B) := by
  intro x hx
  exact hA x (Bool.and_eq_true_iff.mp hx).1

theorem supported_uni {X : List α} {A B : BSet α} (hA : supported X A) (hB : supported X B) : supported X (uni A B) := by
  intro x hx
  rcases Bool.or_eq_true_iff.mp hx with h | h
  · exact hA x h
  · exact hB x h

theorem inter_eq_self_of_sub {A B : BSet α} (h : sub A B) : inter A B = A := by
  funext x
  have hx := h x
  cases ha : A x <;> simp_all [inter]

theorem card_uni_disjoint (X : List α) (A B : BSet α)
    (h : ∀ x ∈ X, A x = true → B x = false) :
    card X (uni A B) = card X A + card X B := by
  induction X with
  | nil => simp
  | cons x X ih =>
    have ht := ih (fun y hy => h y (by simp [hy]))
    have hx := h x (by simp)
    cases ha : A x <;> cases hb : B x <;> simp_all [card_cons, uni] <;> omega

-- A congruent cardinal either equals the smallest residue or reaches the next one.
theorem mod_lower {z l r : Nat} (h : z % l = r) : r ≤ z := by
  rw [← h]
  exact Nat.mod_le _ _

theorem mod_next {z l r : Nat} (hl : 0 < l) (hr : r < l) (h : z % l = r) (hz : r < z) :
    r + l ≤ z := by
  have hd := Nat.mod_add_div z l
  rw [h] at hd
  have hq : 0 < z / l := by
    by_cases hq : z / l = 0
    · rw [hq, Nat.mul_zero, Nat.add_zero] at hd
      omega
    · exact Nat.pos_of_ne_zero hq
  have hmul := Nat.mul_le_mul_left l hq
  simp at hmul
  omega

theorem mod_zero_positive {z l : Nat} (hl : 0 < l) (h : z % l = 0) (hz : 0 < z) : l ≤ z := by
  have := mod_next hl hl h hz
  omega

-- A Boolean containment test, evaluated on the ground set.
def contains (X : List α) (S A : BSet α) : Bool := X.all (fun x => !S x || A x)

theorem contains_iff {X : List α} {S A : BSet α} (hs : supported X S) :
    contains X S A = true ↔ sub S A := by
  constructor
  · intro h x hx
    have hh := List.all_eq_true.mp h x (hs x hx)
    simpa [hx] using hh
  · intro h
    apply List.all_eq_true.mpr
    intro x hx
    cases he : S x
    · simp [he]
    · simp [he, h x he]

def link (X : List α) (F : List (BSet α)) (S : BSet α) : List (BSet α) :=
  (F.filter (contains X S)).map (fun A => diff A S)

theorem link_length (X : List α) (F : List (BSet α)) (S : BSet α) :
    (link X F S).length = card F (contains X S) := by
  simp [link, card_eq_length_filter]

theorem ground_minus_length (X : List α) (S : BSet α) :
    (X.filter (fun x => !S x)).length + card X S = X.length := by
  have h := List.length_eq_countP_add_countP S (l := X)
  simp only [card, List.countP_eq_length_filter] at h ⊢
  have he : (fun a => decide (¬S a = true)) = (fun a => !S a) := by
    funext a
    cases S a <;> decide
  rw [he] at h
  omega

theorem diff_injective_on_supersets {S A B : BSet α} (ha : sub S A) (hb : sub S B)
    (h : diff A S = diff B S) : A = B := by
  funext x
  have he := congrFun h x
  cases hs : S x
  · simpa [diff, hs] using he
  · rw [ha x hs, hb x hs]

theorem link_nodup {X : List α} {F : List (BSet α)} {S : BSet α}
    (hF : F.Nodup) (hs : supported X S) : (link X F S).Nodup := by
  unfold link List.Nodup
  rw [List.pairwise_map]
  have hf : (F.filter (contains X S)).Nodup := List.Nodup.sublist List.filter_sublist hF
  apply List.Pairwise.imp_of_mem _ hf
  intro A B hA hB hne heq
  exact hne (diff_injective_on_supersets (contains_iff hs |>.mp (List.mem_filter.mp hA).2)
    (contains_iff hs |>.mp (List.mem_filter.mp hB).2) heq)

theorem diff_supported_on_complement {X : List α} {A S : BSet α} (ha : supported X A) :
    supported (X.filter (fun x => !S x)) (diff A S) := by
  intro x hx
  rcases Bool.and_eq_true_iff.mp hx with ⟨h1,h2⟩
  exact List.mem_filter.mpr ⟨ha x h1,h2⟩

theorem removed_inter_card {X : List α} {S A B : BSet α}
    (ha : sub S A) (hb : sub S B) :
    card (X.filter (fun x => !S x)) (inter (diff A S) (diff B S)) + card X S = card X (inter A B) := by
  rw [card_filter]
  have heq : inter (inter (diff A S) (diff B S)) (fun x => !S x) = diff (inter A B) S := by
    funext x
    cases ha : A x <;> cases hb : B x <;> cases hs : S x <;> simp [inter, diff, ha, hb, hs]
  rw [heq]
  have hsub : sub S (inter A B) := fun x hx => Bool.and_eq_true_iff.mpr ⟨ha x hx,hb x hx⟩
  have hs := card_split X (inter A B) S
  rw [card_inter_comm, card_inter_eq_of_sub hsub] at hs
  omega

theorem mod_cancel_add {x y s l : Nat} (hl : 0 < l)
    (h : (x+s) % l = (y+s) % l) : x % l = y % l := by
  have ha := Nat.add_mod_eq_add_mod_right (l - s % l) h
  have hsl : s % l + (l - s % l) = l := by
    have := Nat.mod_lt s hl
    omega
  have h0 : (s + (l - s % l)) % l = 0 := by
    rw [Nat.add_mod]
    rw [← Nat.add_mod]
    have he := Nat.mod_add_div s l
    have hh : s + (l - s % l) = l * (s / l + 1) := by
      rw [Nat.mul_add, Nat.mul_one]
      omega
    rw [hh, Nat.mul_mod_right]
  rw [Nat.add_assoc, Nat.add_assoc, Nat.add_mod, Nat.add_mod y, h0, Nat.add_zero, Nat.add_zero,
      Nat.mod_mod, Nat.mod_mod] at ha
  exact ha

theorem link_family {X : List α} {F : List (BSet α)} {S : BSet α} {k l s : Nat}
    (hl : 0 < l) (hF : family X F k l (k % l)) (hs : supported X S) (hsc : card X S = s)
    (hsk : s ≤ k) :
    family (X.filter (fun x => !S x)) (link X F S) (k-s) l ((k-s)%l) := by
  rcases hF with ⟨hnX,hnF,hU,hM⟩
  refine ⟨List.Nodup.sublist List.filter_sublist hnX, link_nodup hnF hs, ?_, ?_⟩
  · intro A hA
    rcases List.mem_map.mp hA with ⟨A0,hA0,rfl⟩
    rcases List.mem_filter.mp hA0 with ⟨ha,hsub⟩
    have hsub' := (contains_iff hs).mp hsub
    refine ⟨diff_supported_on_complement (hU A0 ha).1, ?_⟩
    have he := removed_inter_card (X := X) hsub' hsub'
    rw [card_inter_self, card_inter_self, hsc, (hU A0 ha).2] at he
    omega
  · intro A hA B hB
    rcases List.mem_map.mp hA with ⟨A0,hA0,rfl⟩
    rcases List.mem_map.mp hB with ⟨B0,hB0,rfl⟩
    rcases List.mem_filter.mp hA0 with ⟨ha,hsa⟩
    rcases List.mem_filter.mp hB0 with ⟨hb,hsb⟩
    have he := removed_inter_card (X := X) ((contains_iff hs).mp hsa) ((contains_iff hs).mp hsb)
    rw [hsc] at he
    apply mod_cancel_add (s := s) hl
    rw [he, Nat.sub_add_cancel hsk]
    exact hM A0 ha B0 hb

-- Binomial coefficients and enumeration of sublists of specified length.
def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, k+1 => choose n k + choose n (k+1)

@[simp] theorem choose_zero_right (n : Nat) : choose n 0 = 1 := by cases n <;> rfl
@[simp] theorem choose_zero_succ (k : Nat) : choose 0 (k+1) = 0 := rfl
@[simp] theorem choose_succ_succ (n k : Nat) : choose (n+1) (k+1) = choose n k + choose n (k+1) := rfl

def picks : List α → Nat → List (List α)
  | _, 0 => [[]]
  | [], _+1 => []
  | x::xs, k+1 => (picks xs k).map (fun s => x::s) ++ picks xs (k+1)

@[simp] theorem picks_zero (xs : List α) : picks xs 0 = [[]] := by cases xs <;> rfl
@[simp] theorem picks_nil_succ (k : Nat) : picks ([] : List α) (k+1) = [] := rfl
@[simp] theorem picks_cons_succ (x : α) (xs : List α) (k : Nat) :
    picks (x::xs) (k+1) = (picks xs k).map (fun s => x::s) ++ picks xs (k+1) := rfl

theorem picks_length (xs : List α) (k : Nat) : (picks xs k).length = choose xs.length k := by
  induction xs generalizing k with
  | nil => cases k <;> rfl
  | cons x xs ih => cases k <;> simp [ih]

theorem mem_picks {xs T : List α} {k : Nat} :
    T ∈ picks xs k ↔ List.Sublist T xs ∧ T.length = k := by
  induction xs generalizing T k with
  | nil => cases k <;> cases T <;> simp
  | cons x xs ih =>
    cases k with
    | zero => cases T <;> simp
    | succ k =>
      simp only [picks_cons_succ, List.mem_append, List.mem_map, ih]
      constructor
      · intro h
        rcases h with ⟨S,⟨hs,hlen⟩,rfl⟩ | ⟨hs,hlen⟩
        · exact ⟨hs.cons_cons x, by simp [hlen]⟩
        · exact ⟨hs.cons x,hlen⟩
      · intro ⟨hs,hlen⟩
        rcases List.sublist_cons_iff.mp hs with h | ⟨S,heq,hs'⟩
        · exact Or.inr ⟨h,hlen⟩
        · subst T
          exact Or.inl ⟨S,⟨hs',by simpa using hlen⟩,rfl⟩

theorem card_ofList [DecidableEq α] {X S : List α} (hX : X.Nodup) (hS : S.Nodup)
    (hs : S ⊆ X) : card X (ofList S) = S.length := by
  rw [card_eq_length_filter]
  have hf : (X.filter (ofList S)).Nodup := List.Nodup.sublist List.filter_sublist hX
  have h1 : X.filter (ofList S) ⊆ S := by
    intro x hx
    simpa [ofList] using (List.mem_filter.mp hx).2
  have h2 : S ⊆ X.filter (ofList S) := by
    intro x hx
    exact List.mem_filter.mpr ⟨hs hx, by simp [ofList,hx]⟩
  exact Nat.le_antisymm (hf.length_le_of_subset h1) (hS.length_le_of_subset h2)

theorem supported_ofList [DecidableEq α] {X S : List α} (hs : S ⊆ X) : supported X (ofList S) := by
  intro x hx
  exact hs (by simpa [ofList] using hx)

theorem sub_ofList_iff [DecidableEq α] {S : List α} {A : BSet α} :
    sub (ofList S) A ↔ ∀ x ∈ S, A x = true := by
  constructor
  · intro h x hx
    exact h x (by simp [ofList,hx])
  · intro h x hx
    exact h x (by simpa [ofList] using hx)

theorem exists_pick_sub [DecidableEq α] {X : List α} {A : BSet α} {s : Nat}
    (h : s ≤ card X A) : ∃ T ∈ picks X s, sub (ofList T) A := by
  let T := (X.filter A).take s
  have hT : List.Sublist T X := (List.take_sublist s _).trans List.filter_sublist
  have hlen : T.length = s := by
    simp [T, ← card_eq_length_filter, Nat.min_eq_left h]
  refine ⟨T, mem_picks.mpr ⟨hT,hlen⟩, sub_ofList_iff.mpr ?_⟩
  intro x hx
  have hm := (List.take_sublist s (X.filter A)).subset hx
  exact (List.mem_filter.mp hm).2

theorem choose_mono_left {a b : Nat} (h : a ≤ b) (t : Nat) : choose a t ≤ choose b t := by
  induction b with
  | zero =>
    have ha : a = 0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases ha : a = b+1
    · subst a; exact Nat.le_refl _
    · have h' : a ≤ b := by omega
      have hb := ih h'
      cases t with
      | zero => simp
      | succ t => rw [choose_succ_succ]; omega

theorem choose_le_pow (k t : Nat) : choose k t ≤ k^t := by
  induction k generalizing t with
  | zero => cases t <;> simp
  | succ k ih =>
    cases t with
    | zero => simp
    | succ t =>
      rw [choose_succ_succ]
      have h1 := ih t
      have h2 := ih (t+1)
      rw [Nat.pow_succ] at h2 ⊢
      have hm : k^t ≤ (k+1)^t := Nat.pow_le_pow_left (Nat.le_succ k) t
      have hmul := Nat.mul_le_mul_right (k+1) hm
      rw [Nat.mul_add, Nat.mul_one] at hmul
      omega

theorem choose_pos {a t : Nat} (h : t ≤ a) : 0 < choose a t := by
  induction a generalizing t with
  | zero =>
    have ht : t = 0 := by omega
    subst t
    decide
  | succ a ih =>
    cases t with
    | zero => simp
    | succ t =>
      rw [choose_succ_succ]
      have hp := ih (t:=t) (by omega)
      omega

theorem choose_above {a t : Nat} (h : a < t) : choose a t = 0 := by
  induction a generalizing t with
  | zero => cases t <;> simp_all
  | succ a ih =>
    cases t with
    | zero => omega
    | succ t =>
      rw [choose_succ_succ, ih (by omega : a < t), ih (by omega : a < t+1)]

theorem choose_one (a : Nat) : choose a 1 = a := by
  induction a with
  | zero => rfl
  | succ a ih => simp [ih, Nat.add_comm]

-- Cardinality bound for a union of uniformly bounded links. No disjointness assumed.
theorem card_any_le {γ : Type w} (F : List γ) (L : List β) (p : β → γ → Bool) :
    card F (fun A => L.any (fun S => p S A)) ≤ (L.map (fun S => card F (p S))).sum := by
  induction L with
  | nil => simp [card]
  | cons S L ih =>
    simp only [List.map_cons, List.sum_cons]
    have he : (fun A => (S::L).any (fun T => p T A)) = uni (p S) (fun A => L.any (fun T => p T A)) := rfl
    rw [he]
    have hsplit := card_split F (uni (p S) (fun A => L.any (fun T => p T A))) (p S)
    have he1 : inter (uni (p S) (fun A => L.any (fun T => p T A))) (p S) = p S := by
      funext A
      cases h : p S A <;> simp [inter,uni,h]
    have he2 : sub (diff (uni (p S) (fun A => L.any (fun T => p T A))) (p S)) (fun A => L.any (fun T => p T A)) := by
      intro A h
      cases ha : p S A <;> simp_all [diff,uni]
    rw [he1] at hsplit
    have hb := card_mono (X := F) he2
    omega

theorem sum_map_le_mul (L : List β) (f : β → Nat) (B : Nat)
    (h : ∀ s ∈ L, f s ≤ B) : (L.map f).sum ≤ L.length * B := by
  induction L with
  | nil => simp
  | cons s L ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    have h1 := h s (by simp)
    have h2 := ih (fun x hx => h x (by simp [hx]))
    omega

theorem covered_length_le {γ : Type w} (F : List γ) (L : List β) (p : β → γ → Bool) (B : Nat)
    (hcov : ∀ A ∈ F, ∃ S ∈ L, p S A = true)
    (hbound : ∀ S ∈ L, card F (p S) ≤ B) : F.length ≤ L.length * B := by
  have he : card F (fun A => L.any (fun S => p S A)) = F.length := by
    apply card_full.mpr
    intro A hA
    rcases hcov A hA with ⟨S,hS,hp⟩
    exact List.any_eq_true.mpr ⟨S,hS,hp⟩
  have h1 := card_any_le F L p
  rw [he] at h1
  exact Nat.le_trans h1 (sum_map_le_mul L _ B hbound)

theorem covered_card_le {γ : Type w} (F : List γ) (P : γ → Bool) (L : List β) (p : β → γ → Bool) (B : Nat)
    (hcov : ∀ A ∈ F, P A = true → ∃ S ∈ L, p S A = true)
    (hbound : ∀ S ∈ L, card F (p S) ≤ B) : card F P ≤ L.length * B := by
  rw [card_eq_length_filter]
  apply covered_length_le (F.filter P) L p B
  · intro A hA
    exact hcov A (List.mem_filter.mp hA).1 (List.mem_filter.mp hA).2
  · intro S hS
    rw [card_filter]
    exact Nat.le_trans (card_inter_le F (p S) P) (hbound S hS)

theorem card_one [DecidableEq α] {X : List α} (hX : X.Nodup) {z : α} (hz : z ∈ X) :
    card X (one z) = 1 := by
  have he : one z = ofList [z] := by
    funext x
    simp [one,ofList]
  rw [he]
  exact card_ofList hX (by simp) (by simpa using hz)

theorem supported_one [DecidableEq α] {X : List α} {z : α} (hz : z ∈ X) : supported X (one z) := by
  intro x hx
  have he : x = z := by simpa [one] using hx
  simpa [he] using hz

theorem sub_uni {A B C : BSet α} (ha : sub A C) (hb : sub B C) : sub (uni A B) C := by
  intro x hx
  rcases Bool.or_eq_true_iff.mp hx with h | h
  · exact ha x h
  · exact hb x h

theorem sub_left_uni (A B : BSet α) : sub A (uni A B) := by
  intro x hx
  simp [uni,hx]

theorem sub_right_uni (A B : BSet α) : sub B (uni A B) := by
  intro x hx
  simp [uni,hx]

theorem one_sub [DecidableEq α] {A : BSet α} {z : α} (hz : A z = true) : sub (one z) A := by
  intro x hx
  have he : x = z := by simpa [one] using hx
  simpa [he] using hz

theorem add_point_card [DecidableEq α] {X : List α} {S : BSet α} {z : α}
    (hX : X.Nodup) (hz : z ∈ X) (hnot : S z = false) : card X (uni S (one z)) = card X S + 1 := by
  rw [card_uni_disjoint X S (one z), card_one hX hz]
  intro x hx hs
  by_cases he : x = z
  · subst x
    simp_all
  · simp [one,he]

theorem card_inter_lt_of_not_sub {X : List α} {S W : BSet α} (hs : supported X S)
    (hn : ¬ sub S W) : card X (inter S W) < card X S := by
  have hle := card_inter_le X S W
  by_cases he : card X (inter S W) = card X S
  · exact False.elim (hn (sub_of_card_inter_eq hs he))
  · omega

theorem exists_extension {X : List α} {S A W : BSet α} (ha : sub S A)
    (h : card X (inter S W) < card X (inter A W)) :
    ∃ z ∈ X, W z = true ∧ S z = false ∧ A z = true := by
  have he : inter (inter A W) S = inter S W := by
    funext x
    have hx := ha x
    cases hs : S x <;> cases hw : W x <;> cases hh : A x <;> simp_all [inter]
  have hsplit := card_split X (inter A W) S
  rw [he] at hsplit
  have hpos : 0 < card X (diff (inter A W) S) := by omega
  rcases card_pos.mp hpos with ⟨z,hz,hz'⟩
  exact ⟨z,hz,by simpa [diff,inter,Bool.and_eq_true_iff, and_comm, and_left_comm, and_assoc] using hz'⟩

theorem extension_cover_bound [DecidableEq α] {X : List α} {F : List (BSet α)} {S W : BSet α} {s k B : Nat}
    (hX : X.Nodup) (hs : supported X S) (hsc : card X S = s) (hw : card X W ≤ k)
    (hcov : ∀ A ∈ F, sub S A → card X (inter S W) < card X (inter A W))
    (hb : ∀ T, supported X T → card X T = s+1 → card F (contains X T) ≤ B) :
    card F (contains X S) ≤ k*B := by
  let L := X.filter (diff W S)
  have hL : L.length ≤ k := by
    rw [← card_eq_length_filter]
    exact Nat.le_trans (by apply card_mono; intro x hx; exact (Bool.and_eq_true_iff.mp hx).1) hw
  have hbound := covered_card_le F (contains X S) L (fun z => contains X (uni S (one z))) B
    (by
      intro A hA hSA
      have hsub := (contains_iff hs).mp hSA
      rcases exists_extension hsub (hcov A hA hsub) with ⟨z,hz,hW,hS,hA'⟩
      refine ⟨z,List.mem_filter.mpr ⟨hz,by simp [diff,hW,hS]⟩,?_⟩
      exact (contains_iff (supported_uni hs (supported_one hz))).mpr (sub_uni hsub (one_sub hA')))
    (by
      intro z hz
      have hm := List.mem_filter.mp hz
      have hz0 : S z = false := by simpa [diff,Bool.and_eq_true_iff] using (Bool.and_eq_true_iff.mp hm.2).2
      exact hb _ (supported_uni hs (supported_one hm.1)) (by rw [add_point_card hX hm.1 hz0,hsc]))
  exact Nat.le_trans hbound (Nat.mul_le_mul_right B hL)

theorem fixed_extension_bound [DecidableEq α] {X : List α} {F : List (BSet α)} {S : BSet α} {s B : Nat} {z : α}
    (hX : X.Nodup) (hs : supported X S) (hsc : card X S = s) (hz : z ∈ X) (hn : S z = false)
    (hc : ∀ A ∈ F, sub S A → A z = true)
    (hb : ∀ T, supported X T → card X T = s+1 → card F (contains X T) ≤ B) :
    card F (contains X S) ≤ B := by
  let T := uni S (one z)
  have hT := supported_uni hs (supported_one hz)
  have hst := hb T hT (by rw [show T = uni S (one z) from rfl, add_point_card hX hz hn, hsc])
  apply Nat.le_trans (card_mono_on (B := contains X T) ?_) hst
  intro A hA hsa
  have hsub := (contains_iff hs).mp hsa
  exact (contains_iff hT).mpr (sub_uni hsub (one_sub (hc A hA hsub)))

-- If no r-subset is contained in the whole family, a union of links of
-- (r+1)-subsets bounds the family. The cover has k * choose(k,r) terms.
theorem noncommon_cover [DecidableEq α] {X : List α} {F : List (BSet α)} {k l r B : Nat}
    (hF : family X F k l r)
    (hn : ¬ ∃ S : BSet α, supported X S ∧ card X S = r ∧ ∀ A ∈ F, sub S A)
    (hb : ∀ T, supported X T → card X T = r+1 → card F (contains X T) ≤ B) :
    F.length ≤ choose k r * (k*B) := by
  classical
  by_cases he : F = []
  · simp [he]
  · have hne : F ≠ [] := he
    obtain ⟨A0,hA0⟩ := List.exists_mem_of_ne_nil F hne
    let X0 := X.filter A0
    let L := picks X0 r
    have hlen : X0.length = k := by rw [← card_eq_length_filter]; exact (hF.2.2.1 A0 hA0).2
    have hsub0 : List.Sublist X0 X := List.filter_sublist
    have hbound := covered_length_le F L (fun T => contains X (ofList T)) (k*B)
      (by
        intro A hA
        have hm := mod_lower (hF.2.2.2 A hA A0 hA0)
        have hcard : r ≤ card X0 A := by rw [card_filter]; exact hm
        rcases exists_pick_sub hcard with ⟨T,hT,hsub⟩
        have hS := supported_ofList ((mem_picks.mp hT).1.trans hsub0).subset
        exact ⟨T,hT,(contains_iff hS).mpr hsub⟩)
      (by
        intro T hT
        have hsub := (mem_picks.mp hT).1.trans hsub0
        have hS := supported_ofList hsub.subset
        have hsc : card X (ofList T) = r := by
          rw [card_ofList hF.1 (List.Nodup.sublist hsub hF.1) hsub.subset]
          exact (mem_picks.mp hT).2
        have hnot : ¬ ∀ A ∈ F, sub (ofList T) A := by
          intro h
          exact hn ⟨ofList T,hS,hsc,h⟩
        have hex : ∃ W ∈ F, ¬ sub (ofList T) W := by
          by_cases h : ∃ W ∈ F, ¬ sub (ofList T) W
          · exact h
          · exfalso
            apply hnot
            intro W hW
            by_cases hw : sub (ofList T) W
            · exact hw
            · exact False.elim (h ⟨W,hW,hw⟩)
        rcases hex with ⟨W,hW,hnW⟩
        apply extension_cover_bound hF.1 hS hsc (by rw [(hF.2.2.1 W hW).2]; exact Nat.le_refl _) _ hb
        intro A hA _
        have hlt := card_inter_lt_of_not_sub hS hnW
        have hge := mod_lower (hF.2.2.2 A hA W hW)
        omega)
    simpa [L,picks_length,hlen] using hbound

-- A block has constant incidence on its points; it need not be a maximal
-- incidence class. We take a maximum disjoint packing of l-point blocks.
def disjoint (A B : BSet α) : Prop := ∀ x, A x = true → B x = false

theorem disjoint_symm {A B : BSet α} (h : disjoint A B) : disjoint B A := by
  intro x hx
  have he := h x
  cases ha : A x <;> simp_all

theorem disjoint_inter_zero {X : List α} {A B : BSet α} (h : disjoint A B) : card X (inter A B) = 0 := by
  apply card_zero.mpr
  intro x _
  have he := h x
  cases ha : A x <;> simp_all [inter]

theorem disjoint_of_inter_zero {X : List α} {A B : BSet α} (ha : supported X A)
    (h : card X (inter A B) = 0) : disjoint A B := by
  intro x hx
  have hh := card_zero.mp h x (ha x hx)
  simpa [inter,hx] using hh

theorem inter_pos_of_not_disjoint {X : List α} {A B : BSet α} (ha : supported X A)
    (h : ¬disjoint A B) : 0 < card X (inter A B) := by
  by_cases he : card X (inter A B) = 0
  · exact False.elim (h (disjoint_of_inter_zero ha he))
  · omega

def block (X : List α) (F : List (BSet α)) (l : Nat) (S : BSet α) : Prop :=
  supported X S ∧ card X S = l ∧ ∀ A ∈ F, sub S A ∨ disjoint S A

def packing (X : List α) (F : List (BSet α)) (l : Nat) (L : List (BSet α)) : Prop :=
  (∀ S ∈ L, block X F l S) ∧ List.Pairwise disjoint L

def unions (L : List (BSet α)) : BSet α := fun x => L.any (fun S => S x)

@[simp] theorem unions_nil : unions ([] : List (BSet α)) = empty := rfl
@[simp] theorem unions_cons (S : BSet α) (L : List (BSet α)) : unions (S::L) = uni S (unions L) := rfl

theorem sub_unions {L : List (BSet α)} {S : BSet α} (hS : S ∈ L) : sub S (unions L) := by
  intro x hx
  exact List.any_eq_true.mpr ⟨S,hS,hx⟩

theorem unions_supported {X : List α} {L : List (BSet α)}
    (h : ∀ S ∈ L, supported X S) : supported X (unions L) := by
  intro x hx
  rcases List.any_eq_true.mp hx with ⟨S,hS,hx'⟩
  exact h S hS x hx'

theorem disjoint_unions {S : BSet α} {L : List (BSet α)}
    (h : ∀ T ∈ L, disjoint S T) : disjoint S (unions L) := by
  intro x hx
  by_cases h0 : unions L x = false
  · exact h0
  · have hh : unions L x = true := by cases he : unions L x <;> simp_all
    rcases List.any_eq_true.mp hh with ⟨T,hT,hx'⟩
    rw [h T hT x hx] at hx'
    contradiction

theorem disjoint_inter_of_disjoint {A B C : BSet α} (h : disjoint A B) :
    disjoint (inter C A) (inter C B) := by
  intro x hx
  have h1 := (Bool.and_eq_true_iff.mp hx).2
  simp [inter, h x h1]

theorem card_unions {X : List α} {L : List (BSet α)} {l : Nat}
    (hL : List.Pairwise disjoint L) (hC : ∀ S ∈ L, card X S = l) :
    card X (unions L) = l * L.length := by
  induction L with
  | nil => simp
  | cons S L ih =>
    rcases List.pairwise_cons.mp hL with ⟨hS,hL'⟩
    rw [unions_cons, card_uni_disjoint X S (unions L) (fun x _ hx => disjoint_unions hS x hx),
      hC S (by simp), ih hL' (fun T hT => hC T (by simp [hT]))]
    simp [Nat.mul_add,Nat.add_comm]

theorem card_inter_unions {X : List α} {L : List (BSet α)} {l : Nat} {A : BSet α}
    (hL : List.Pairwise disjoint L) (hS : ∀ S ∈ L, supported X S ∧ card X S = l)
    (hA : ∀ S ∈ L, sub S A ∨ disjoint S A) :
    card X (inter A (unions L)) = l * card L (fun S => contains X S A) := by
  induction L with
  | nil => simp [inter,empty,card]
  | cons S L ih =>
    rcases List.pairwise_cons.mp hL with ⟨hSL,hL'⟩
    rw [unions_cons]
    have he : inter A (uni S (unions L)) = uni (inter A S) (inter A (unions L)) := by
      funext x
      simp [inter,uni,Bool.and_or_distrib_left]
    rw [he, card_uni_disjoint X _ _ (fun x _ hx => disjoint_inter_of_disjoint (C:=A) (disjoint_unions hSL) x hx)]
    rw [ih hL' (fun T hT => hS T (by simp [hT])) (fun T hT => hA T (by simp [hT]))]
    have hSS := hS S (by simp)
    by_cases hc : contains X S A = true
    · have hs := (contains_iff hSS.1).mp hc
      rw [card_inter_comm,card_inter_eq_of_sub hs,hSS.2,card_cons]
      simp [hc,Nat.mul_add,Nat.add_comm]
    · have hd : disjoint S A := by
        rcases hA S (by simp) with hs | hd
        · exact False.elim (hc ((contains_iff hSS.1).mpr hs))
        · exact hd
      rw [card_inter_comm,disjoint_inter_zero hd,card_cons]
      simp [hc]

theorem exists_max_nat (P : Nat → Prop) (h0 : P 0) (N : Nat) (hN : ∀ d, P d → d ≤ N) :
    ∃ d, P d ∧ ∀ e, P e → e ≤ d := by
  classical
  induction N with
  | zero => exact ⟨0,h0,hN⟩
  | succ N ih =>
    by_cases h : P (N+1)
    · exact ⟨N+1,h,hN⟩
    · apply ih
      intro d hd
      have hd' := hN d hd
      have hne : d ≠ N+1 := fun he => h (he ▸ hd)
      omega

theorem maximum_packing {X : List α} {F : List (BSet α)} {l : Nat} (hl : 0 < l) :
    ∃ L, packing X F l L ∧ ∀ S, block X F l S → ¬disjoint S (unions L) := by
  let P := fun d => ∃ L : List (BSet α), packing X F l L ∧ L.length = d
  have h0 : P 0 := ⟨[],by simp [packing],rfl⟩
  have hN : ∀ d, P d → d ≤ X.length := by
    intro d hd
    rcases hd with ⟨L,hL,rfl⟩
    have he := card_unions hL.2 (fun S hS => (hL.1 S hS).2.1)
    have hc := card_le_length X (unions L)
    have hm := Nat.mul_le_mul_right L.length hl
    simp at hm
    omega
  obtain ⟨d,hd,hmax⟩ := exists_max_nat P h0 X.length hN
  rcases hd with ⟨L,hL,hlen⟩
  refine ⟨L,hL,?_⟩
  intro S hs hdis
  have hL' : packing X F l (S::L) := by
    constructor
    · intro T hT
      rcases List.mem_cons.mp hT with rfl | hT
      · exact hs
      · exact hL.1 T hT
    · apply List.pairwise_cons.mpr
      refine ⟨?_,hL.2⟩
      intro T hT x hx
      have h0 := hdis x hx
      by_cases ht : T x = true
      · have hh := sub_unions hT x ht
        simp_all
      · cases he : T x <;> simp_all
  have hle := hmax (L.length+1) ⟨S::L,hL',rfl⟩
  omega

theorem block_inter_all_or_none {X : List α} {F : List (BSet α)} {l : Nat} {S A B : BSet α}
    (hs : block X F l S) (ha : A ∈ F) (hb : B ∈ F) : sub S (inter A B) ∨ disjoint S (inter A B) := by
  rcases hs.2.2 A ha with h1 | h1
  · rcases hs.2.2 B hb with h2 | h2
    · exact Or.inl (fun x hx => Bool.and_eq_true_iff.mpr ⟨h1 x hx,h2 x hx⟩)
    · exact Or.inr (fun x hx => by simp [inter,h2 x hx])
  · exact Or.inr (fun x hx => by simp [inter,h1 x hx])

theorem card_residual_inter_mod {X : List α} {F L : List (BSet α)} {k l : Nat} {A B : BSet α}
    (hl : 0 < l) (hF : family X F k l 0) (hL : packing X F l L) (ha : A ∈ F) (hb : B ∈ F) :
    card X (diff (inter A B) (unions L)) % l = 0 := by
  have he := card_inter_unions hL.2 (fun S hS => ⟨(hL.1 S hS).1,(hL.1 S hS).2.1⟩)
    (fun S hS => block_inter_all_or_none (hL.1 S hS) ha hb)
  have hs := card_split X (inter A B) (unions L)
  have hm := hF.2.2.2 A ha B hb
  rw [← hs,he,Nat.add_mod] at hm
  simpa using hm

theorem card_residual_mod {X : List α} {F L : List (BSet α)} {k l : Nat} {A : BSet α}
    (hl : 0 < l) (hF : family X F k l 0) (hL : packing X F l L) (ha : A ∈ F) :
    card X (diff A (unions L)) % l = 0 := by
  have h := card_residual_inter_mod hl hF hL ha ha
  have he : inter A A = A := inter_eq_self_of_sub (sub_refl A)
  simpa [he] using h

theorem residual_inter_eq {A B G : BSet α} : inter (diff A G) B = diff (inter A B) G := by
  funext x
  cases ha : A x <;> cases hb : B x <;> cases hg : G x <;> simp [inter,diff,ha,hb,hg]

theorem residual_inter_both_eq {A B G : BSet α} : inter (diff A G) (diff B G) = diff (inter A B) G := by
  funext x
  cases ha : A x <;> cases hb : B x <;> cases hg : G x <;> simp [inter,diff,ha,hb,hg]

theorem residual_disjoint (A G : BSet α) : disjoint (diff A G) G := by
  intro x hx
  simpa [diff,Bool.and_eq_true_iff] using (Bool.and_eq_true_iff.mp hx).2

theorem residual_not_single_block {X : List α} {F L : List (BSet α)} {k l : Nat} {A : BSet α}
    (hl : 0 < l) (hF : family X F k l 0) (hL : packing X F l L)
    (hmax : ∀ S, block X F l S → ¬disjoint S (unions L)) (ha : A ∈ F) :
    card X (diff A (unions L)) ≠ l := by
  intro hc
  let R := diff A (unions L)
  have hR : supported X R := supported_diff (hF.2.2.1 A ha).1
  have hblock : block X F l R := by
    refine ⟨hR,hc,?_⟩
    intro B hB
    have hm : card X (inter R B) % l = 0 := by
      rw [show R = diff A (unions L) from rfl, residual_inter_eq]
      exact card_residual_inter_mod hl hF hL ha hB
    by_cases hz : card X (inter R B) = 0
    · exact Or.inr (disjoint_of_inter_zero hR hz)
    · have hpos : 0 < card X (inter R B) := Nat.pos_of_ne_zero hz
      have hge := mod_zero_positive hl hm hpos
      have hle := card_inter_le X R B
      exact Or.inl (sub_of_card_inter_eq hR (by change card X R = l at hc; omega))
  exact hmax R hblock (residual_disjoint A (unions L))

theorem residual_size_ge_two {X : List α} {F L : List (BSet α)} {k l : Nat} {A : BSet α}
    (hl : 0 < l) (hF : family X F k l 0) (hL : packing X F l L)
    (hmax : ∀ S, block X F l S → ¬disjoint S (unions L)) (ha : A ∈ F)
    (hpos : 0 < card X (diff A (unions L))) : 2*l ≤ card X (diff A (unions L)) := by
  let s := card X (diff A (unions L))
  have hmod : s % l = 0 := card_residual_mod hl hF hL ha
  have hne : s ≠ l := residual_not_single_block hl hF hL hmax ha
  have hpos' : 0 < s := hpos
  have he := Nat.mod_add_div s l
  rw [hmod,Nat.zero_add] at he
  have hq : 2 ≤ s/l := by
    by_cases h0 : s/l = 0
    · rw [h0,Nat.mul_zero] at he
      omega
    · by_cases h1 : s/l = 1
      · rw [h1,Nat.mul_one] at he
        omega
      · have hp := Nat.pos_of_ne_zero h0
        omega
  have hh := Nat.mul_le_mul_left l hq
  rw [he] at hh
  simpa [Nat.mul_comm] using hh

theorem card_remove_point [DecidableEq α] {X : List α} {A : BSet α} {x : α}
    (hX : X.Nodup) (hx : x ∈ X) (hA : A x = true) :
    card X (diff A (one x)) + 1 = card X A := by
  have h := card_split X A (one x)
  rw [card_inter_comm,card_inter_eq_of_sub (one_sub hA),card_one hX hx] at h
  omega

theorem inter_diff_right {A B C : BSet α} : inter A (diff B C) = diff (inter A B) C := by
  funext x
  cases ha : A x <;> cases hb : B x <;> cases hc : C x <;> simp [inter,diff,ha,hb,hc]

theorem sub_inter_left (A B : BSet α) : sub (inter A B) A := fun _ h => (Bool.and_eq_true_iff.mp h).1

theorem sub_inter_right (A B : BSet α) : sub (inter A B) B := fun _ h => (Bool.and_eq_true_iff.mp h).2

theorem sub_diff_left (A B : BSet α) : sub (diff A B) A := fun _ h => (Bool.and_eq_true_iff.mp h).1

theorem residual_degree [DecidableEq α] {X : List α} {F L : List (BSet α)} {k l B : Nat}
    (hl : 0 < l) (hF : family X F k l 0) (hL : packing X F l L)
    (hmax : ∀ S, block X F l S → ¬disjoint S (unions L))
    {x : α} (hx : x ∈ X) (hxG : unions L x = false) {A0 : BSet α} (hA0 : A0 ∈ F) (hxA : A0 x = true)
    (hb : ∀ T, supported X T → card X T = l+1 → card F (contains X T) ≤ B) :
    card F (fun A => A x) ≤ choose (card X (diff A0 (unions L))-1) (l-1) * (k*B) := by
  classical
  let G := unions L
  let R0 := diff A0 G
  let X0 := X.filter (diff R0 (one x))
  let C := picks X0 (l-1)
  have hxR0 : R0 x = true := by simp [R0,diff,hxA,G,hxG]
  have hX0 : List.Sublist X0 X := List.filter_sublist
  have hlen : X0.length = card X R0 - 1 := by
    rw [← card_eq_length_filter]
    have he := card_remove_point hF.1 hx hxR0
    omega
  have hbound := covered_card_le F (fun A => A x) C (fun T => contains X (uni (ofList T) (one x))) (k*B)
    (by
      intro A hA hxA'
      have hmod := card_residual_inter_mod hl hF hL hA hA0
      have hm : card X (inter A R0) % l = 0 := by
        rw [show R0 = diff A0 G from rfl, inter_diff_right]
        exact hmod
      have hpos : 0 < card X (inter A R0) := card_pos.mpr ⟨x,hx,by simp [inter,hxA',hxR0]⟩
      have hge := mod_zero_positive hl hm hpos
      have hcard : l-1 ≤ card X0 A := by
        rw [card_filter,inter_diff_right]
        have he := card_remove_point (A := inter A R0) hF.1 hx (by simp [inter,hxA',hxR0])
        omega
      rcases exists_pick_sub hcard with ⟨T,hT,hsub⟩
      have hS := supported_uni (supported_ofList ((mem_picks.mp hT).1.trans hX0).subset) (supported_one hx)
      exact ⟨T,hT,(contains_iff hS).mpr (sub_uni hsub (one_sub hxA'))⟩)
    (by
      intro T hT
      let S := uni (ofList T) (one x)
      have hsubT := (mem_picks.mp hT).1
      have hsuppT := hsubT.trans hX0
      have hS : supported X S := supported_uni (supported_ofList hsuppT.subset) (supported_one hx)
      have hTx : ofList T x = false := by
        by_cases he : x ∈ T
        · have hm := List.mem_filter.mp (hsubT.subset he)
          simp [diff,one] at hm
        · simp [ofList,he]
      have hsc : card X S = l := by
        rw [show S = uni (ofList T) (one x) from rfl, add_point_card hF.1 hx hTx,
          card_ofList hF.1 (List.Nodup.sublist hsuppT hF.1) hsuppT.subset, (mem_picks.mp hT).2]
        omega
      have hd : disjoint S G := by
        intro y hy
        rcases Bool.or_eq_true_iff.mp hy with ht | h1
        · have hyt : y ∈ T := by simpa [ofList] using ht
          have he := (List.mem_filter.mp (hsubT.subset hyt)).2
          simp [diff,R0,Bool.and_eq_true_iff] at he
          exact he.1.2
        · have he : y = x := by simpa [one] using h1
          subst y
          exact hxG
      have hn : ¬ ∀ W ∈ F, sub S W ∨ disjoint S W := by
        intro h
        exact hmax S ⟨hS,hsc,h⟩ hd
      have hex : ∃ W ∈ F, ¬sub S W ∧ ¬disjoint S W := by
        by_cases he : ∃ W ∈ F, ¬sub S W ∧ ¬disjoint S W
        · exact he
        · exfalso
          apply hn
          intro W hW
          by_cases hsW : sub S W
          · exact Or.inl hsW
          · by_cases hdW : disjoint S W
            · exact Or.inr hdW
            · exact False.elim (he ⟨W,hW,hsW,hdW⟩)
      rcases hex with ⟨W,hW,hnW,hdW⟩
      let WR := diff W G
      have hWR : card X WR ≤ k := Nat.le_trans (card_mono (sub_diff_left W G)) (by rw [(hF.2.2.1 W hW).2]; exact Nat.le_refl _)
      have hSW : inter S WR = inter S W := by
        funext y
        have he := hd y
        cases hsy : S y <;> cases hwy : W y <;> cases hgy : G y <;> simp_all [WR,inter,diff]
      change card F (contains X S) ≤ k*B
      apply extension_cover_bound hF.1 hS hsc hWR _ hb
      intro A hA hSA
      have hlt := card_inter_lt_of_not_sub hS hnW
      have hpos := inter_pos_of_not_disjoint hS hdW
      have hsub : sub (inter S WR) (inter A WR) := fun y hy =>
        Bool.and_eq_true_iff.mpr ⟨hSA y (Bool.and_eq_true_iff.mp hy).1,(Bool.and_eq_true_iff.mp hy).2⟩
      have hge := card_mono (X:=X) hsub
      rw [hSW] at hge
      have hmod : card X (inter A WR) % l = 0 := by
        rw [show WR = diff W G from rfl,inter_diff_right]
        exact card_residual_inter_mod hl hF hL hA hW
      have hpos2 : 0 < card X (inter A WR) := Nat.lt_of_lt_of_le hpos hge
      have hge2 := mod_zero_positive hl hmod hpos2
      rw [hSW]
      omega)
  simpa [C,picks_length,hlen,R0,G] using hbound


-- Integral weighting permits the incidence argument without rationals.
def fact : Nat → Nat
  | 0 => 1
  | n+1 => fact n * (n+1)

theorem fact_pos (n : Nat) : 0 < fact n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos ih (Nat.succ_pos n)

theorem dvd_fact {d n : Nat} (hd : 0 < d) (h : d ≤ n) : d ∣ fact n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases he : d = n+1
    · subst d
      exact Nat.dvd_mul_left _ _
    · exact Nat.dvd_trans (ih (by omega)) (Nat.dvd_mul_right _ _)

theorem sum_map_add (L : List β) (f g : β → Nat) :
    (L.map (fun x => f x + g x)).sum = (L.map f).sum + (L.map g).sum := by
  induction L with
  | nil => simp
  | cons a L ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem sum_map_ge_mul (L : List β) (f : β → Nat) (B : Nat)
    (h : ∀ s ∈ L, B ≤ f s) : L.length * B ≤ (L.map f).sum := by
  induction L with
  | nil => simp
  | cons s L ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    have h1 := h s (by simp)
    have h2 := ih (fun x hx => h x (by simp [hx]))
    omega

theorem sum_map_filter (L : List β) (P : β → Bool) (w : β → Nat) :
    ((L.filter P).map w).sum = (L.map (fun x => if P x then w x else 0)).sum := by
  induction L with
  | nil => simp
  | cons a L ih => cases h : P a <;> simp [h,ih]

theorem weighted_incidence (F : List β) (R : List α) (P : β → α → Bool) (w : α → Nat) :
    (F.map (fun A => ((R.filter (P A)).map w).sum)).sum =
    (R.map (fun x => card F (fun A => P A x) * w x)).sum := by
  induction F with
  | nil =>
    simp [card]
    induction R with
    | nil => rfl
    | cons x R ih => simp [← ih]
  | cons A F ih =>
    simp only [List.map_cons,List.sum_cons,ih,card_cons,Nat.add_mul]
    rw [sum_map_add,sum_map_filter]
    rw [Nat.add_comm]
    congr 1
    apply congrArg List.sum
    apply congrArg (fun f => R.map f)
    funext x
    cases P A x <;> simp

theorem coarse_binom {s k l : Nat} (hl : 2 ≤ l) (hs : s ≤ k) :
    choose (s-1) (l-1) ≤ s * k^(l-2) := by
  calc
    choose (s-1) (l-1) ≤ (s-1)^(l-1) := choose_le_pow _ _
    _ = (s-1)^(l-2) * (s-1) := by rw [← Nat.pow_succ]; congr 1; omega
    _ ≤ k^(l-2)*s := Nat.mul_le_mul (Nat.pow_le_pow_left (by omega) _) (by omega)
    _ = _ := Nat.mul_comm ..

theorem min_residual_degree [DecidableEq α] {X : List α} {F L : List (BSet α)} {k l B : Nat}
    (hl : 2 ≤ l) (hk : 0 < k) (hF : family X F k l 0) (hL : packing X F l L)
    (hmax : ∀ S, block X F l S → ¬disjoint S (unions L))
    (hb : ∀ T, supported X T → card X T = l+1 → card F (contains X T) ≤ B) :
    ∃ s : α → Nat, ∀ x ∈ X.filter (fun x => !(unions L x)),
       0 < s x ∧ s x ≤ k ∧ card F (fun A => A x) ≤ s x * (k^(l-1)*B) ∧
       ∀ A ∈ F, A x = true → s x ≤ card X (diff A (unions L)) := by
  classical
  have hex : ∀ x, ∃ d : Nat, x ∈ X.filter (fun x => !(unions L x)) →
       0 < d ∧ d ≤ k ∧ card F (fun A => A x) ≤ d * (k^(l-1)*B) ∧
       ∀ A ∈ F, A x = true → d ≤ card X (diff A (unions L)) := by
    intro x
    by_cases hx : x ∈ X.filter (fun x => !(unions L x))
    · have hxx := List.mem_filter.mp hx
      have hxG : unions L x = false := by simpa using hxx.2
      let V := F.filter (fun A => A x)
      by_cases hV : V = []
      · refine ⟨1,fun _ => ⟨by omega,by omega,?_,?_⟩⟩
        · rw [card_eq_length_filter,show F.filter (fun A => A x) = V from rfl,hV]; simp
        · intro A hA hAx
          have he : A ∈ V := List.mem_filter.mpr ⟨hA,hAx⟩
          simp [hV] at he
      · let W := V.map (fun A => card X (diff A (unions L)))
        have hW : W ≠ [] := by simpa [W] using hV
        let d := W.min hW
        have hd : d ∈ W := List.min_mem hW
        rcases List.mem_map.mp hd with ⟨A0,hA0,he⟩
        have hAA := List.mem_filter.mp hA0
        have hpos : 0 < d := by
          rw [← he]
          exact card_pos.mpr ⟨x,hxx.1,by simp [diff,hAA.2,hxG]⟩
        have hle : d ≤ k := by
          rw [← he,← (hF.2.2.1 A0 hAA.1).2]
          exact card_mono (sub_diff_left _ _)
        refine ⟨d,fun _ => ⟨hpos,hle,?_,?_⟩⟩
        · have hb1 := residual_degree (by omega : 0 < l) hF hL hmax hxx.1 hxG hAA.1 hAA.2 hb
          rw [he] at hb1
          calc
            card F (fun A => A x) ≤ choose (d-1) (l-1) * (k*B) := hb1
            _ ≤ (d*k^(l-2)) * (k*B) := Nat.mul_le_mul_right _ (coarse_binom hl hle)
            _ = d*(k^(l-1)*B) := by
              rw [show l-1 = (l-2)+1 by omega,Nat.pow_succ]
              simp only [Nat.mul_assoc]
        · intro A hA hAx
          have hmem : card X (diff A (unions L)) ∈ W := List.mem_map.mpr ⟨A,List.mem_filter.mpr ⟨hA,hAx⟩,rfl⟩
          exact List.min_le_of_mem hmem
    · exact ⟨1,fun h => False.elim (hx h)⟩
  exact ⟨fun x => Classical.choose (hex x), fun x hx => Classical.choose_spec (hex x) hx⟩

theorem residual_bad_bound [DecidableEq α] {X : List α} {F L : List (BSet α)} {k l B : Nat}
    (hl : 2 ≤ l) (hk : 0 < k) (hF : family X F k l 0) (hL : packing X F l L)
    (hmax : ∀ S, block X F l S → ¬disjoint S (unions L))
    (hb : ∀ T, supported X T → card X T = l+1 → card F (contains X T) ≤ B) :
    card F (fun A => decide (0 < card X (diff A (unions L)))) ≤
       (X.length-l*L.length) * (k^(l-1)*B) := by
  classical
  let R := X.filter (fun x => !(unions L x))
  let bad := F.filter (fun A => decide (0 < card X (diff A (unions L))))
  let E := k^(l-1)*B
  obtain ⟨s,hs⟩ := min_residual_degree hl hk hF hL hmax hb
  let w := fun x => fact k / s x
  have hcardR (A : BSet α) : card R A = card X (diff A (unions L)) := by
    rw [card_filter]
    apply card_congr
    intro x _
    simp [R,diff,inter,Bool.and_comm]
  have hrow : ∀ A ∈ bad, fact k ≤ ((R.filter A).map w).sum := by
    intro A hA
    have hAA := List.mem_filter.mp hA
    let d := card R A
    have hd : 0 < d := by rw [show d = card R A from rfl,hcardR]; simpa using hAA.2
    have hdk : d ≤ k := by
      rw [show d = card R A from rfl,hcardR,← (hF.2.2.1 A hAA.1).2]
      exact card_mono (sub_diff_left _ _)
    have h := sum_map_ge_mul (R.filter A) w (fact k / d) (by
      intro x hx
      have hxx := List.mem_filter.mp hx
      have hS := hs x hxx.1
      exact Nat.div_le_div_left (by rw [show d = card R A from rfl,hcardR]; exact hS.2.2.2 A hAA.1 hxx.2) hS.1)
    rw [← card_eq_length_filter,show card R A = d from rfl,Nat.mul_comm, Nat.div_mul_cancel (dvd_fact hd hdk)] at h
    exact h
  have hsum := sum_map_ge_mul bad (fun A => ((R.filter A).map w).sum) (fact k) hrow
  rw [weighted_incidence] at hsum
  have hcol : ∀ x ∈ R, card bad (fun A => A x) * w x ≤ E * fact k := by
    intro x hx
    have hS := hs x hx
    have hdeg : card bad (fun A => A x) ≤ card F (fun A => A x) := by
      rw [show bad = F.filter _ from rfl,card_filter]
      exact card_inter_le _ _ _
    calc
      card bad (fun A => A x) * w x ≤ (s x * E) * w x := Nat.mul_le_mul_right _ (Nat.le_trans hdeg hS.2.2.1)
      _ = E * (w x * s x) := by simp [Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc]
      _ = E * fact k := by rw [show w x = fact k / s x from rfl,Nat.div_mul_cancel (dvd_fact hS.1 hS.2.1)]
  have htot := sum_map_le_mul R (fun x => card bad (fun A => A x) * w x) (E * fact k) hcol
  have hcombine := Nat.le_trans hsum htot
  rw [← Nat.mul_assoc] at hcombine
  have hbad := Nat.le_of_mul_le_mul_right hcombine (fact_pos k)
  have hR : R.length = X.length - l * L.length := by
    have he := ground_minus_length X (unions L)
    rw [card_unions hL.2 (fun S hS => (hL.1 S hS).2.1)] at he
    change R.length + l*L.length = X.length at he
    omega
  rw [hR] at hbad
  simpa [bad, E, card_eq_length_filter] using hbad


theorem block_signature {X : List α} {F L : List (BSet α)} {l k : Nat}
    (hF : family X F k l 0) (hL : packing X F l L) {A : BSet α} (ha : A ∈ F)
    (hg : sub A (unions L)) : unions (L.filter (fun S => contains X S A)) = A := by
  apply sub_antisymm
  · intro x hx
    rcases List.any_eq_true.mp hx with ⟨S,hS,hxS⟩
    have he := List.mem_filter.mp hS
    exact (contains_iff (hL.1 S he.1).1).mp he.2 x hxS
  · intro x hx
    obtain ⟨S,hS,hxS⟩ := List.any_eq_true.mp (hg x hx)
    rcases (hL.1 S hS).2.2 A ha with hs | hd
    · exact List.any_eq_true.mpr ⟨S,List.mem_filter.mpr ⟨hS,(contains_iff (hL.1 S hS).1).mpr hs⟩,hxS⟩
    · have h := hd x hxS
      simp_all

theorem good_bound {X : List α} {F L : List (BSet α)} {l t : Nat}
    (hl : 0 < l) (hF : family X F (l*t) l 0) (hL : packing X F l L) :
    card F (fun A => decide (card X (diff A (unions L)) = 0)) ≤ choose L.length t := by
  classical
  let G := F.filter (fun A => decide (card X (diff A (unions L)) = 0))
  let sig := fun A => L.filter (fun S => contains X S A)
  have hsub : ∀ A ∈ G, sub A (unions L) := by
    intro A hA
    have h := List.mem_filter.mp hA
    have hz : card X (diff A (unions L)) = 0 := by simpa using h.2
    intro x hx
    have hxx := (hF.2.2.1 A h.1).1 x hx
    have h0 := card_zero.mp hz x hxx
    cases he : unions L x <;> simp_all [diff]
  have hsig : ∀ A ∈ G, unions (sig A) = A := by
    intro A ha
    exact block_signature hF hL (List.mem_filter.mp ha).1 (hsub A ha)
  have hlen : ∀ A ∈ G, (sig A).length = t := by
    intro A ha
    have hm := List.mem_filter.mp ha
    have he := card_inter_unions hL.2 (fun S hS => ⟨(hL.1 S hS).1,(hL.1 S hS).2.1⟩) (fun S hS => (hL.1 S hS).2.2 A hm.1)
    rw [card_inter_eq_of_sub (hsub A ha),(hF.2.2.1 A hm.1).2,card_eq_length_filter] at he
    exact Nat.eq_of_mul_eq_mul_left hl he.symm
  have hN : (G.map sig).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ (List.Nodup.sublist List.filter_sublist hF.2.1)
    intro A B ha hb hne he
    apply hne
    rw [← hsig A ha,← hsig B hb,he]
  have hp : G.map sig ⊆ picks L t := by
    intro T ht
    obtain ⟨A,ha,rfl⟩ := List.mem_map.mp ht
    exact mem_picks.mpr ⟨List.filter_sublist,hlen A ha⟩
  have h := hN.length_le_of_subset hp
  rw [List.length_map,picks_length] at h
  simpa [G,card_eq_length_filter] using h

-- Exact binomial identities, proved from Pascal's recursion.
theorem choose_mul (a t : Nat) : (t+1)*choose (a+1) (t+1) = (a+1)*choose a t := by
  induction a generalizing t with
  | zero => cases t <;> simp [choose]
  | succ a ih =>
    cases t with
    | zero => simp [choose_one, Nat.add_comm, Nat.add_left_comm]
    | succ t =>
      have h1 := ih t
      have h2 := ih (t+1)
      have h3 := choose_succ_succ a t
      calc
        (t+1+1)*choose (a+1+1) (t+1+1) = (t+1)*choose (a+1) (t+1) + choose (a+1) (t+1) + (t+1+1)*choose (a+1) (t+1+1) := by
          rw [choose_succ_succ (a+1) (t+1)]
          simp only [Nat.mul_add,Nat.add_mul,Nat.one_mul]
        _ = (a+1+1)*choose (a+1) (t+1) := by
          rw [h1,h2]
          rw [h3] at ⊢
          simp only [Nat.mul_add,Nat.add_mul,Nat.one_mul]; omega

theorem choose_mul_pred {a t : Nat} (ha : 0 < a) (ht : 0 < t) :
    t*choose a t = a*choose (a-1) (t-1) := by
  cases a with
  | zero => omega
  | succ a =>
    cases t with
    | zero => omega
    | succ t => exact choose_mul a t

theorem choose_mul_pred2 {a t : Nat} (ha : 2 ≤ a) (ht : 2 ≤ t) :
    a*(a-1)*choose (a-2) (t-2) = t*(t-1)*choose a t := by
  have h1 := choose_mul_pred (by omega : 0 < a) (by omega : 0 < t)
  have h2 := choose_mul_pred (by omega : 0 < a-1) (by omega : 0 < t-1)
  rw [show a-1-1 = a-2 by omega,show t-1-1 = t-2 by omega] at h2
  calc
    a*(a-1)*choose (a-2) (t-2) = a*((a-1)*choose (a-2) (t-2)) := Nat.mul_assoc ..
    _ = a*((t-1)*choose (a-1) (t-1)) := by rw [← h2]
    _ = (t-1)*(a*choose (a-1) (t-1)) := by simp [Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc]
    _ = (t-1)*(t*choose a t) := by rw [← h1]
    _ = _ := by simp [Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc]

theorem choose_scaled_mono {a d t : Nat} (hd : d ≤ a) (ht : 0 < t) :
    a*choose d t ≤ d*choose a t := by
  by_cases he : d=0
  · subst d
    cases t <;> simp_all
  · have hd0 : 0 < d := Nat.pos_of_ne_zero he
    have ha0 : 0 < a := by omega
    have h := choose_mono_left (by omega : d-1 ≤ a-1) (t-1)
    have h1 := choose_mul_pred hd0 ht
    have h2 := choose_mul_pred ha0 ht
    have heq : t*(a*choose d t) = a*d*choose (d-1) (t-1) := by
      calc
        t*(a*choose d t) = a*(t*choose d t) := by simp [Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc]
        _ = _ := by rw [h1,Nat.mul_assoc]
    have heq2 : t*(d*choose a t) = a*d*choose (a-1) (t-1) := by
      calc
        t*(d*choose a t) = d*(t*choose a t) := by simp [Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc]
        _ = _ := by rw [h2]; simp [Nat.mul_comm,Nat.mul_left_comm,Nat.mul_assoc]
    apply Nat.le_of_mul_le_mul_left (c:=t) _ ht
    rw [heq,heq2]
    exact Nat.mul_le_mul_left _ h

theorem deficit_scaled {a d t : Nat} (hd : d ≤ a) (ht : 0 < t) :
    (a-d)*choose a t ≤ a*(choose a t-choose d t) := by
  have h1 := choose_scaled_mono hd ht
  have h2 := choose_mono_left hd t
  rw [Nat.sub_mul,Nat.mul_sub]
  omega


theorem residual_deficit {n l k a d t : Nat} (hl : 2 ≤ l) (hk : k=l*t)
    (ht : 2 ≤ t) (hta : t ≤ a) (ha : a=n/l) (hd : d<a)
    (hn : 2*k^(l+1) ≤ n) :
    (n-l*d)*(k^(l-1)*choose (a-2) (t-2)) < choose a t-choose d t := by
  have hl0 : 0 < l := by omega
  have hk0 : 0 < k := by rw [hk]; exact Nat.mul_pos hl0 (by omega)
  have he := Nat.mod_add_div n l
  have hq := Nat.mod_lt n hl0
  rw [← ha] at he
  have hR : n-l*d < 2*l*(a-d) := by
    have he2 : l*(a-d) = l*a-l*d := Nat.mul_sub ..
    have he3 : l ≤ l*(a-d) := by
      simpa using Nat.mul_le_mul_left l (show 1 ≤ a-d by omega)
    rw [show 2*l*(a-d) = 2*(l*(a-d)) by rw [Nat.mul_assoc],he2] at ⊢
    omega
  have hcmp : 2*l*k^(l-1)*t*(t-1) ≤ a-1 := by
    have h1 : l*(2*l*k^(l-1)*t*(t-1)) = 2*k^l*(k-l) := by
      have hkt : l*(t-1) = k-l := by rw [Nat.mul_sub,hk,Nat.mul_one]
      rw [← hkt,show k^l = k^(l-1)*k by rw [← Nat.pow_succ]; congr 1; omega, hk]
      simp only [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm]
    have h2 : 2*k^l*(k-l) = 2*k^(l+1) - 2*k^l*l := by
      rw [Nat.mul_sub,Nat.pow_succ,← Nat.mul_assoc]
    have hp : 1 ≤ k^l := Nat.one_le_pow _ _ hk0
    have h3 : 2*l ≤ 2*k^l*l := by
      simpa [Nat.mul_assoc] using Nat.mul_le_mul_right l (Nat.mul_le_mul_left 2 hp)
    have hlk : l≤k := by
      rw [hk]
      simpa using Nat.mul_le_mul_left l (show 1≤t by omega)
    have hbound : 2*k^l*l≤2*k^(l+1) := by
      rw [Nat.pow_succ,← Nat.mul_assoc]
      exact Nat.mul_le_mul_left _ hlk
    have h4 : 2*k^l*(k-l) + 2*l ≤ n := by omega
    have h5 : 2*k^l*(k-l) ≤ l*(a-1) := by
      have hx : l*(a-1)=l*a-l := by rw [Nat.mul_sub,Nat.mul_one]
      omega
    rw [← h1] at h5
    exact Nat.le_of_mul_le_mul_left h5 hl0
  let E := k^(l-1)*choose (a-2) (t-2)
  have hE : 0 < E := Nat.mul_pos (Nat.pow_pos hk0) (choose_pos (by omega))
  have hbad : (n-l*d)*E < 2*l*(a-d)*E := Nat.mul_lt_mul_of_pos_right hR hE
  have hbin := choose_mul_pred2 (by omega : 2 ≤ a) ht
  have hscale : a*(2*l*(a-d)*E) ≤ (a-d)*choose a t := by
    have hs : (a-1)*(a*(2*l*(a-d)*E)) = (2*l*k^(l-1)*t*(t-1))*((a-d)*choose a t) := by
      calc
        (a-1)*(a*(2*l*(a-d)*E)) = 2*l*k^(l-1)*(a-d)*(a*(a-1)*choose (a-2) (t-2)) := by
          simp [E,Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm]
        _ = _ := by rw [hbin]; simp [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm]
    apply Nat.le_of_mul_le_mul_left (c:=a-1) _ (by omega)
    rw [hs]
    exact Nat.mul_le_mul_right _ hcmp
  have hf := Nat.lt_of_lt_of_le (Nat.mul_lt_mul_of_pos_left hbad (by omega : 0 < a)) hscale
  have hg := deficit_scaled (Nat.le_of_lt hd) (by omega : 0<t)
  exact Nat.lt_of_mul_lt_mul_left (Nat.lt_of_lt_of_le hf hg)

-- A threshold is inherited by every proper link.
theorem pow_gap {x y p : Nat} (h : x ≤ y) (hp : 0 < p) : x^p+(y-x) ≤ y^p := by
  induction y with
  | zero => simp_all
  | succ y ih =>
    by_cases he : x=y+1
    · subst x; simp
    · have hxy : x≤y := by omega
      have h1 := ih hxy
      have h2 := Nat.pow_lt_pow_left (Nat.lt_succ_self y) (by omega : p≠0)
      change y^p < (y+1)^p at h2
      omega

theorem link_threshold {n k s l : Nat} (hkn : k≤n) (hn : 2*k^(l+1)≤n) (hs : s≤k) :
    k-s ≤ n-s ∧ 2*(k-s)^(l+1)≤n-s := by
  have he := pow_gap (Nat.sub_le k s) (by omega : 0<l+1)
  rw [show k-(k-s)=s by omega] at he
  omega

theorem floor_data {n k l : Nat} (hl : 0<l) (hkn : k≤n) :
    let r := k%l
    let a := (n-r)/l
    let t := k/l
    t≤a ∧ k=l*t+r ∧ n=l*a+r+(n-r)%l := by
  dsimp
  have hr := Nat.mod_le k l
  have h1 := Nat.mod_add_div k l
  have h2 := Nat.mod_add_div (n-k%l) l
  have h3 := Nat.div_le_div_right (show k-k%l≤n-k%l by omega) (c:=l)
  have h4 : (k-k%l)/l = k/l := by
    rw [show k-k%l=l*(k/l) by omega,Nat.mul_div_cancel_left _ hl]
  rw [h4] at h3
  omega

theorem floor_link_one {n k l : Nat} (hl : 0<l) (hkn : k≤n) (ht : 0<k/l) :
    let r := k%l
    let a := (n-r)/l
    let t := k/l
    let k' := k-(r+1)
    let n' := n-(r+1)
    k'/l=t-1 ∧ k'%l=l-1 ∧ (n'-k'%l)/l=a-1 := by
  dsimp
  obtain ⟨hta,hk,hn⟩ := floor_data hl hkn
  have hq := Nat.mod_lt (n-k%l) hl
  have he1 : k-(k%l+1) = l*(k/l-1)+(l-1) := by
    rw [Nat.mul_sub,Nat.mul_one]
    have h := Nat.mul_le_mul_left l (show 1≤k/l by omega)
    simp at h
    omega
  rw [he1, Nat.mul_add_mod, Nat.mod_eq_of_lt (by omega : l-1<l)]
  have hdiv : (l*(k/l-1)+(l-1))/l=k/l-1 := by
    rw [Nat.mul_add_div hl, Nat.div_eq_of_lt (by omega : l-1<l),Nat.add_zero]
  have ha : (n-(k%l+1)-(l-1))/l = (n-k%l)/l-1 := by
    have hm := Nat.mul_le_mul_left l (show 1≤(n-k%l)/l by omega)
    simp at hm
    have h := Nat.div_add_mod (n-k%l) l
    rw [show n-(k%l+1)-(l-1)=l*((n-k%l)/l-1)+(n-k%l)%l by rw [Nat.mul_sub,Nat.mul_one]; omega]
    rw [Nat.mul_add_div hl,Nat.div_eq_of_lt hq,Nat.add_zero]
  exact ⟨hdiv,rfl,ha⟩


theorem noncore_threshold {n k l : Nat} (hl : 2≤l) (ht : 0<k/l) (hkn : k≤n)
    (hn : 2*k^(l+1)≤n) : k/l*k^l < (n-k%l)/l := by
  obtain ⟨hta,hk,he⟩ := floor_data (by omega : 0<l) hkn
  have hr := Nat.mod_lt k (by omega : 0<l)
  have hq := Nat.mod_lt (n-k%l) (by omega : 0<l)
  have hlk : l≤k := by
    have h := Nat.mul_le_mul_left l (show 1≤k/l by omega)
    simp at h
    omega
  have hk0 : 0<k := by omega
  have h1 : l*(k/l*k^l) ≤ k^(l+1) := by
    rw [← Nat.mul_assoc,Nat.pow_succ,Nat.mul_comm (k^l) k]
    exact Nat.mul_le_mul_right _ (by omega)
  have hp : k≤k^l := by
    rw [show l=(l-1)+1 by omega,Nat.pow_succ]
    simpa using Nat.mul_le_mul_right k (Nat.one_le_pow (l-1) k hk0)
  have h2 : 2*l ≤ k^(l+1) := by
    rw [Nat.pow_succ]
    exact Nat.mul_le_mul (by omega : 2≤k^l) hlk
  have h3 : l*(k/l*k^l)<l*((n-k%l)/l) := by omega
  exact Nat.lt_of_mul_lt_mul_left h3

theorem floor_link_core {n k l : Nat} (hl : 0<l) (hkn : k≤n) :
    let r := k%l
    (k-r)/l=k/l ∧ (k-r)%l=0 ∧ ((n-r)-(k-r)%l)/l=(n-r)/l := by
  dsimp
  have h := Nat.mod_add_div k l
  rw [show k-k%l=l*(k/l) by omega,Nat.mul_div_cancel_left _ hl,Nat.mul_mod_right,Nat.sub_zero]
  simp

theorem floor_link_two {n k l : Nat} (hl : 2≤l) (hkn : k≤n) (hr : k%l=0) (ht : 2≤k/l) :
    (k-(l+1))/l=k/l-2 ∧ (k-(l+1))%l=l-1 ∧
    ((n-(l+1))-(k-(l+1))%l)/l=n/l-2 := by
  obtain ⟨hta,hk,he⟩ := floor_data (by omega : 0<l) hkn
  simp [hr] at hk he hta
  have hq := Nat.mod_lt n (by omega : 0<l)
  have hm := Nat.mul_le_mul_left l ht
  have h1 : k-(l+1) = l*(k/l-2)+(l-1) := by
    rw [Nat.mul_sub]
    omega
  have h2 : n-(l+1)-(l-1)=l*(n/l-2)+n%l := by
    rw [Nat.mul_sub]
    have h := Nat.mul_le_mul_left l (show 2≤n/l by omega)
    omega
  rw [h1,Nat.mul_add_mod,Nat.mod_eq_of_lt (by omega : l-1<l)]
  refine ⟨?_,rfl,?_⟩
  · rw [Nat.mul_add_div (by omega : 0<l),Nat.div_eq_of_lt (by omega : l-1<l),Nat.add_zero]
  · rw [h2,Nat.mul_add_div (by omega : 0<l),Nat.div_eq_of_lt hq,Nat.add_zero]

theorem small_family {X : List α} {F : List (BSet α)} {k l : Nat} (hk : k<l)
    (hF : family X F k l (k%l)) : F.length≤1 := by
  have heq : ∀ A∈F, ∀ B∈F, A=B := by
    intro A ha B hb
    have hm := hF.2.2.2 A ha B hb
    have hle := card_inter_le X A B
    rw [(hF.2.2.1 A ha).2] at hle
    rw [Nat.mod_eq_of_lt (by omega : card X (inter A B)<l),Nat.mod_eq_of_lt hk] at hm
    apply sub_antisymm
    · exact sub_of_card_inter_eq (hF.2.2.1 A ha).1 (hm.trans (hF.2.2.1 A ha).2.symm)
    · rw [card_inter_comm] at hm
      exact sub_of_card_inter_eq (hF.2.2.1 B hb).1 (hm.trans (hF.2.2.1 B hb).2.symm)
  cases F with
  | nil => simp
  | cons A Fs =>
    have hn := (List.nodup_cons.mp hF.2.1).1
    cases Fs with
    | nil => simp
    | cons B Bs =>
      have he := heq A (by simp) B (by simp)
      simp [he] at hn

theorem packing_length_le {X : List α} {F L : List (BSet α)} {l : Nat}
    (hl : 0<l) (hL : packing X F l L) : L.length ≤ X.length/l := by
  have he := card_unions hL.2 (fun S hS => (hL.1 S hS).2.1)
  have h := card_le_length X (unions L)
  rw [he] at h
  exact (Nat.le_div_iff_mul_le hl).2 (by simpa [Nat.mul_comm] using h)

theorem good_bad_sum (F : List (BSet α)) (X : List α) (G : BSet α) :
    card F (fun A => decide (card X (diff A G)=0)) + card F (fun A => decide (0<card X (diff A G))) = F.length := by
  induction F with
  | nil => simp
  | cons A F ih =>
    by_cases h : card X (diff A G)=0
    · simp [card_cons,h,← ih,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]
    · have hp : 0<card X (diff A G) := Nat.pos_of_ne_zero h
      simp [card_cons,h,hp,← ih,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm]

theorem no_bad_of_small_residual {X : List α} {F L : List (BSet α)} {k l : Nat}
    (hl : 0<l) (hF : family X F k l 0) (hL : packing X F l L)
    (hmax : ∀ S, block X F l S → ¬disjoint S (unions L))
    (hsmall : k < 2*l ∨ X.length-l*L.length < 2*l) :
    card F (fun A => decide (0<card X (diff A (unions L)))) = 0 := by
  apply card_zero.mpr
  intro A hA
  have hle : card X (diff A (unions L))≤k := Nat.le_trans (card_mono (sub_diff_left _ _)) (by rw [(hF.2.2.1 A hA).2]; exact Nat.le_refl _)
  have hle2 : card X (diff A (unions L))≤X.length-l*L.length := by
    have h := ground_minus_length X (unions L)
    rw [card_unions hL.2 (fun S hS => (hL.1 S hS).2.1)] at h
    have he : card (X.filter (fun x => !(unions L x))) A = card X (diff A (unions L)) := by
      rw [card_filter]
      apply card_congr
      intro x _
      rfl
    have hc := card_le_length (X.filter (fun x => !(unions L x))) A
    omega
  by_cases hp : 0<card X (diff A (unions L))
  · have hge := residual_size_ge_two hl hF hL hmax hA hp
    omega
  · simp [hp]

-- Full cardinality statement, for every modulus and every residue.
theorem uniform_bound [DecidableEq α] (l k : Nat) (hl : 2≤l) {X : List α} {F : List (BSet α)}
    (hkn : k≤X.length) (hn : 2*k^(l+1)≤X.length) (hF : family X F k l (k%l)) :
    F.length ≤ choose ((X.length-k%l)/l) (k/l) := by
  classical
  induction k using Nat.strongRecOn generalizing X F with
  | ind k ih =>
    have hl0 : 0<l := by omega
    obtain ⟨hta,hk,hN⟩ := floor_data hl0 hkn
    let r := k%l
    let a := (X.length-r)/l
    let t := k/l
    change F.length ≤ choose a t
    change t≤a at hta
    change k=l*t+r at hk
    by_cases ht : t=0
    · rw [ht,choose_zero_right]
      have hklt : k<l := by
        have h := Nat.mod_lt k hl0
        rw [ht,Nat.mul_zero,Nat.zero_add] at hk
        exact hk ▸ h
      exact small_family hklt hF
    · have ht0 : 0<t := Nat.pos_of_ne_zero ht
      have hk0 : 0<k := by
        have h := Nat.mul_pos hl0 ht0
        omega
      have linkBound (s : Nat) (hs : 0<s) (hsk : s≤k) (S : BSet α) (hS : supported X S) (hsc : card X S=s) :
          card F (contains X S) ≤ choose ((X.length-s-(k-s)%l)/l) ((k-s)/l) := by
        have hth := link_threshold hkn hn hsk
        have he := ground_minus_length X S
        rw [hsc] at he
        have hlen : (X.filter (fun x => !S x)).length = X.length-s := by omega
        have hlink := link_family hl0 hF hS hsc hsk
        have hh := ih (k-s) (by omega) (X:=X.filter (fun x => !S x)) (F:=link X F S)
          (by rw [hlen]; exact hth.1) (by rw [hlen]; exact hth.2) hlink
        rw [link_length,hlen] at hh
        exact hh
      by_cases hr : r=0
      · have hF0 : family X F (l*t) l 0 := by
          rw [hr,Nat.add_zero] at hk
          simpa [← hk,← hr,r] using hF
        have hk' : k=l*t := by omega
        have ha : a=X.length/l := by simp [a,hr]
        obtain ⟨L,hL,hmax⟩ := maximum_packing (X:=X) (F:=F) hl0
        let d := L.length
        have hda : d≤a := by rw [ha]; exact packing_length_le hl0 hL
        have hgood := good_bound hl0 hF0 hL
        have hsum := good_bad_sum F X (unions L)
        by_cases hd : d=a
        · have hsmall : X.length-l*L.length<2*l := by
            have h := Nat.mod_add_div X.length l
            have hq := Nat.mod_lt X.length hl0
            change L.length=a at hd
            rw [hd,ha]
            omega
          have hb := no_bad_of_small_residual hl0 hF0 hL hmax (Or.inr hsmall)
          change card F _ ≤ choose d t at hgood
          rw [hd] at hgood
          omega
        · have hdl : d<a := by omega
          by_cases ht1 : t=1
          · have hsmall : l*t<2*l := by simp [ht1]; omega
            have hb := no_bad_of_small_residual hl0 hF0 hL hmax (Or.inl hsmall)
            have hc := choose_mono_left hda t
            change card F _ ≤ choose d t at hgood
            omega
          · have ht2 : 2≤t := by omega
            have hk2 : l+1≤k := by
              have h := Nat.mul_le_mul_left l ht2
              omega
            have hfloor := floor_link_two hl hkn hr ht2
            change (k-(l+1))/l=t-2 ∧ (k-(l+1))%l=l-1 ∧ ((X.length-(l+1))-(k-(l+1))%l)/l=X.length/l-2 at hfloor
            have hb : ∀ S, supported X S → card X S=l+1 → card F (contains X S)≤choose (a-2) (t-2) := by
              intro S hS hsc
              have he := linkBound (l+1) (by omega) hk2 S hS hsc
              rw [hfloor.1,hfloor.2.2,← ha] at he
              exact he
            have hFzero : family X F k l 0 := by simpa [← hr,r] using hF
            have hbad := residual_bad_bound hl hk0 hFzero hL hmax hb
            have hdef := residual_deficit hl hk' ht2 hta ha hdl hn
            change card F _ ≤ (X.length-l*d)*(k^(l-1)*choose (a-2) (t-2)) at hbad
            change card F _ ≤ choose d t at hgood
            have hc := choose_mono_left hda t
            omega
      · have hr0 : 0<r := Nat.pos_of_ne_zero hr
        by_cases hc : ∃ S : BSet α, supported X S ∧ card X S=r ∧ ∀ A∈F, sub S A
        · obtain ⟨S,hS,hsc,hsub⟩ := hc
          have hB := linkBound r hr0 (Nat.mod_le k l) S hS hsc
          have hfloor := floor_link_core hl0 hkn
          change (k-r)/l=t ∧ (k-r)%l=0 ∧ ((X.length-r)-(k-r)%l)/l=a at hfloor
          rw [hfloor.1,hfloor.2.2] at hB
          have he : card F (contains X S)=F.length := card_full.mpr (fun A hA => (contains_iff hS).mpr (hsub A hA))
          omega
        · have hsr : r+1≤k := by
            have h := Nat.mul_pos hl0 ht0
            omega
          have hfloor := floor_link_one hl0 hkn ht0
          change (k-(r+1))/l=t-1 ∧ (k-(r+1))%l=l-1 ∧ ((X.length-(r+1))-(k-(r+1))%l)/l=a-1 at hfloor
          have hb : ∀ S, supported X S → card X S=r+1 → card F (contains X S)≤choose (a-1) (t-1) := by
            intro S hS hsc
            have h := linkBound (r+1) (by omega) hsr S hS hsc
            rw [hfloor.1,hfloor.2.2] at h
            exact h
          have hcover := noncommon_cover hF hc hb
          have hrlt : r<l := Nat.mod_lt k hl0
          have hpow : choose k r*k ≤ k^l := by
            calc
              choose k r*k ≤ k^r*k := Nat.mul_le_mul_right _ (choose_le_pow _ _)
              _ = k^(r+1) := (Nat.pow_succ ..).symm
              _ ≤ k^l := Nat.pow_le_pow_right hk0 (by omega)
          have hbound : F.length ≤ k^l*choose (a-1) (t-1) := by
            rw [← Nat.mul_assoc] at hcover
            exact Nat.le_trans hcover (Nat.mul_le_mul_right _ hpow)
          have hcmp := noncore_threshold hl ht0 hkn hn
          change t*k^l<a at hcmp
          have hbin := choose_mul_pred (by omega : 0<a) ht0
          have hp : 0<choose (a-1) (t-1) := choose_pos (by omega)
          have hlt : t*(k^l*choose (a-1) (t-1)) < t*choose a t := by
            rw [← Nat.mul_assoc,hbin]
            exact Nat.mul_lt_mul_of_pos_right hcmp hp
          exact Nat.le_trans hbound (Nat.le_of_lt (Nat.lt_of_mul_lt_mul_left hlt))


-- A structural equality statement, with the unused remainder allowed.
def block_system (X : List α) (C : BSet α) (L : List (BSet α)) (l : Nat) : Prop :=
    List.Pairwise disjoint L ∧ ∀ S∈L, supported X S ∧ card X S=l ∧ disjoint C S

def block_core_form (X : List α) (F : List (BSet α)) (k l : Nat) : Prop :=
    ∃ C : BSet α, ∃ L : List (BSet α),
      supported X C ∧ card X C=k%l ∧ L.length=(X.length-k%l)/l ∧ block_system X C L l ∧
      ∀ A, A∈F ↔ ∃ T∈picks L (k/l), A=uni C (unions T)

theorem arbitrary_blocks [DecidableEq α] {X : List α} {l a : Nat} (hX : X.Nodup) (h : l*a≤X.length) :
    ∃ L : List (BSet α), L.length=a ∧ List.Pairwise disjoint L ∧ ∀ S∈L, supported X S ∧ card X S=l := by
  induction a generalizing X with
  | zero => exact ⟨[],by simp⟩
  | succ a ih =>
    have hl : l≤X.length := by rw [Nat.mul_succ] at h; omega
    let U := X.take l
    let V := X.drop l
    have hU : U.Sublist X := List.take_sublist ..
    have hV : V.Sublist X := List.drop_sublist ..
    have hD : l*a≤V.length := by simp [V,Nat.mul_succ] at h ⊢; omega
    obtain ⟨L,hlen,hpair,hL⟩ := ih (List.Nodup.sublist hV hX) hD
    refine ⟨ofList U::L,by simp [hlen],?_,?_⟩
    · apply List.pairwise_cons.mpr
      refine ⟨?_,hpair⟩
      intro S hS x hx
      by_cases h : S x=true
      · have hxU : x∈U := by simpa [ofList] using hx
        have hxV := (hL S hS).1 x h
        have he : (U++V).Nodup := by simpa [U,V,List.take_append_drop] using hX
        exact False.elim ((List.nodup_append.mp he).2.2 x hxU x hxV rfl)
      · cases he : S x <;> simp_all
    · intro S hS
      rcases List.mem_cons.mp hS with rfl | hs
      · refine ⟨supported_ofList hU.subset,?_⟩
        rw [card_ofList hX (List.Nodup.sublist hU hX) hU.subset]
        simp [U,Nat.min_eq_left hl]
      · have hss := hL S hs
        refine ⟨fun x hx => hV.subset (hss.1 x hx),?_⟩
        rw [← hss.2]
        rw [card_eq_length_filter,card_eq_length_filter]
        apply Nat.le_antisymm
        · apply (List.Nodup.sublist List.filter_sublist hX).length_le_of_subset
          intro x hx
          have h := List.mem_filter.mp hx
          exact List.mem_filter.mpr ⟨hss.1 x h.2,h.2⟩
        · apply (List.Nodup.sublist List.filter_sublist (List.Nodup.sublist hV hX)).length_le_of_subset
          intro x hx
          have h := List.mem_filter.mp hx
          exact List.mem_filter.mpr ⟨hV.subset h.1,h.2⟩

theorem subset_equal_length {U V : List β} (hN : U.Nodup) (hs : U⊆V) (hlen : U.length=V.length) : V⊆U := by
  classical
  intro v hv
  by_cases hu : v∈U
  · exact hu
  · have hsub : U⊆V.erase v := by
      intro u huu
      apply (List.mem_erase_of_ne (by intro he; exact hu (he ▸ huu))).mpr
      exact hs huu
    have hh := hN.length_le_of_subset hsub
    rw [List.length_erase_of_mem hv] at hh
    have hpos : 0<V.length := List.length_pos_of_mem hv
    omega

theorem all_good_form {X : List α} {F L : List (BSet α)} {l t : Nat}
    (hl : 0<l) (hF : family X F (l*t) l 0) (hL : packing X F l L)
    (hgood : ∀ A∈F, sub A (unions L)) (hlen : F.length=choose L.length t) :
    ∀ A, A∈F ↔ ∃ T∈picks L t, A=unions T := by
  classical
  let sig := fun A => L.filter (fun S => contains X S A)
  have hsig : ∀ A∈F, unions (sig A)=A := fun A ha => block_signature hF hL ha (hgood A ha)
  have hslen : ∀ A∈F, (sig A).length=t := by
    intro A ha
    have he := card_inter_unions hL.2 (fun S hS => ⟨(hL.1 S hS).1,(hL.1 S hS).2.1⟩) (fun S hS => (hL.1 S hS).2.2 A ha)
    rw [card_inter_eq_of_sub (hgood A ha),(hF.2.2.1 A ha).2,card_eq_length_filter] at he
    exact Nat.eq_of_mul_eq_mul_left hl he.symm
  have hN : (F.map sig).Nodup := by
    apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ hF.2.1
    intro A B ha hb hne he
    apply hne
    rw [← hsig A ha,← hsig B hb,he]
  have hp : F.map sig ⊆ picks L t := by
    intro T ht
    obtain ⟨A,ha,rfl⟩ := List.mem_map.mp ht
    exact mem_picks.mpr ⟨List.filter_sublist,hslen A ha⟩
  have hrev : picks L t ⊆ F.map sig := subset_equal_length hN hp (by rw [List.length_map,picks_length,hlen])
  intro A
  constructor
  · intro ha
    exact ⟨sig A, hp (List.mem_map.mpr ⟨A,ha,rfl⟩),(hsig A ha).symm⟩
  · intro ⟨T,ht,he⟩
    obtain ⟨B,hB,hBsig⟩ := List.mem_map.mp (hrev ht)
    rw [he,← hBsig,hsig B hB]
    exact hB


theorem sub_of_residual_zero {X : List α} {A G : BSet α} (hA : supported X A) (hz : card X (diff A G)=0) : sub A G := by
  intro x hx
  have h := card_zero.mp hz x (hA x hx)
  cases he : G x <;> simp_all [diff]

theorem zero_equality [DecidableEq α] {X : List α} {F : List (BSet α)} {k l : Nat}
    (hl : 2≤l) (hkn : k≤X.length) (hn : 2*k^(l+1)≤X.length) (hr : k%l=0)
    (ht : 0<k/l) (hF : family X F k l 0) (heq : F.length=choose (X.length/l) (k/l)) :
    ∃ L, L.length=X.length/l ∧ List.Pairwise disjoint L ∧
      (∀ S∈L, supported X S ∧ card X S=l) ∧
      ∀ A, A∈F ↔ ∃ T∈picks L (k/l), A=unions T := by
  classical
  have hl0 : 0<l := by omega
  obtain ⟨hta,hk,hN⟩ := floor_data hl0 hkn
  simp [hr] at hta hk hN
  let t := k/l
  let a := X.length/l
  change t≤a at hta
  change k=l*t at hk
  change F.length=choose a t at heq
  have hF0 : family X F (l*t) l 0 := hk ▸ hF
  obtain ⟨L,hL,hmax⟩ := maximum_packing (X:=X) (F:=F) hl0
  let d := L.length
  have hd : d≤a := packing_length_le hl0 hL
  have hgood := good_bound hl0 hF0 hL
  change card F _≤choose d t at hgood
  have hsum := good_bad_sum F X (unions L)
  have hda : d=a := by
    apply Classical.byContradiction
    intro hne
    have hdl : d<a := by omega
    by_cases ht1 : t=1
    · have hsmall : k<2*l := by rw [hk,ht1,Nat.mul_one]; omega
      have hb := no_bad_of_small_residual hl0 hF hL hmax (Or.inl hsmall)
      rw [ht1,choose_one] at hgood heq
      omega
    · have ht2 : 2≤t := by omega
      have hk2 : l+1≤k := by
        have h := Nat.mul_le_mul_left l ht2
        omega
      have hfloor := floor_link_two hl hkn hr ht2
      change (k-(l+1))/l=t-2 ∧ (k-(l+1))%l=l-1 ∧ ((X.length-(l+1))-(k-(l+1))%l)/l=a-2 at hfloor
      have hb : ∀ S, supported X S → card X S=l+1 → card F (contains X S)≤choose (a-2) (t-2) := by
        intro S hS hsc
        have hf : family X F k l (k%l) := by simpa [hr] using hF
        have hlink := link_family hl0 hf hS hsc hk2
        have hth := link_threshold hkn hn hk2
        have he := ground_minus_length X S
        rw [hsc] at he
        have hlen : (X.filter (fun x => !S x)).length=X.length-(l+1) := by omega
        have hh := uniform_bound l (k-(l+1)) hl (by rw [hlen]; exact hth.1) (by rw [hlen]; exact hth.2) hlink
        rw [link_length,hlen,hfloor.1,hfloor.2.2] at hh
        exact hh
      have hk0 : 0<k := by rw [hk]; exact Nat.mul_pos hl0 ht
      have hbad := residual_bad_bound hl hk0 hF hL hmax hb
      change card F _ ≤ (X.length-l*d)*(k^(l-1)*choose (a-2) (t-2)) at hbad
      have hdef := residual_deficit hl hk ht2 hta rfl hdl hn
      have hc := choose_mono_left hd t
      omega
  have hsmall : X.length-l*L.length<2*l := by
    have h := Nat.mod_add_div X.length l
    have hq := Nat.mod_lt X.length hl0
    change L.length=a at hda
    rw [hda]
    change X.length-l*(X.length/l)<2*l
    omega
  have hb := no_bad_of_small_residual hl0 hF hL hmax (Or.inr hsmall)
  have hsub : ∀ A∈F, sub A (unions L) := by
    intro A hA
    have h := card_zero.mp hb A hA
    have hz : card X (diff A (unions L))=0 := by
      apply Classical.byContradiction
      intro hn
      have hp := Nat.pos_of_ne_zero hn
      simp [hp] at h
    exact sub_of_residual_zero (hF.2.2.1 A hA).1 hz
  have hlen : F.length=choose L.length t := by change F.length=choose d t; rw [heq,hda]
  exact ⟨L,hda,hL.2,fun S hS => ⟨(hL.1 S hS).1,(hL.1 S hS).2.1⟩,all_good_form hl0 hF0 hL hsub hlen⟩

theorem card_supported_complement {X : List α} {A C : BSet α} (hA : supported (X.filter (fun x => !C x)) A) :
    supported X A ∧ disjoint C A ∧ card X A=card (X.filter (fun x => !C x)) A := by
  refine ⟨fun x hx => (List.mem_filter.mp (hA x hx)).1,?_,?_⟩
  · intro x hx
    by_cases he : A x=true
    · have h := (List.mem_filter.mp (hA x he)).2
      simp [hx] at h
    · cases h : A x <;> simp_all
  · rw [card_filter]
    apply card_congr
    intro x hx
    by_cases he : A x=true
    · have h := (List.mem_filter.mp (hA x he)).2
      simp [inter,he,h]
    · cases h : A x <;> simp_all [inter]

theorem small_equality [DecidableEq α] {X : List α} {F : List (BSet α)} {k l : Nat}
    (hl : 0<l) (hF : family X F k l (k%l)) (hk : k<l) (heq : F.length=1) : block_core_form X F k l := by
  obtain ⟨C,hC⟩ := List.length_eq_one_iff.mp heq
  have hcc : C∈F := by simp [hC]
  have hs := (hF.2.2.1 C hcc).1
  have hsc := (hF.2.2.1 C hcc).2
  let X' := X.filter (fun x => !C x)
  have hX' : X'.Nodup := List.Nodup.sublist List.filter_sublist hF.1
  have hlen := ground_minus_length X C
  change X'.length+card X C=X.length at hlen
  rw [hsc] at hlen
  have hlen' : X'.length=X.length-k := by omega
  have hb : l*((X.length-k)/l)≤X'.length := by
    rw [hlen']
    have he := Nat.mod_add_div (X.length-k) l
    omega
  obtain ⟨L,hLlen,hpair,hL⟩ := arbitrary_blocks hX' hb
  unfold block_core_form
  rw [Nat.mod_eq_of_lt hk,Nat.div_eq_of_lt hk]
  refine ⟨C,L,hs,hsc,hLlen,⟨hpair,?_⟩,?_⟩
  · intro S hS
    have h := card_supported_complement (hL S hS).1
    exact ⟨h.1,h.2.2.trans (hL S hS).2,h.2.1⟩
  · intro A
    have he : uni C empty = C := by funext x; simp [uni,empty]
    simp [hC,he]

-- All maximizers have exactly the classical core/block form.
theorem uniform_equality [DecidableEq α] (l k : Nat) (hl : 2≤l) {X : List α} {F : List (BSet α)}
    (hkn : k≤X.length) (hn : 2*k^(l+1)≤X.length) (hF : family X F k l (k%l))
    (heq : F.length=choose ((X.length-k%l)/l) (k/l)) : block_core_form X F k l := by
  classical
  have hl0 : 0<l := by omega
  by_cases ht : k/l=0
  · have hk : k<l := by
      apply Classical.byContradiction
      intro h
      have hpos := Nat.div_pos (by omega : l≤k) hl0
      omega
    rw [ht,choose_zero_right] at heq
    exact small_equality hl0 hF hk heq
  · have ht0 : 0<k/l := Nat.pos_of_ne_zero ht
    by_cases hr : k%l=0
    · have hF0 : family X F k l 0 := by simpa [hr] using hF
      rw [hr,Nat.sub_zero] at heq
      obtain ⟨L,hLlen,hpair,hL,hform⟩ := zero_equality hl hkn hn hr ht0 hF0 heq
      refine ⟨empty,L,?_,?_,?_,⟨hpair,?_⟩,?_⟩
      · intro x hx; simp [empty] at hx
      · simp [hr]
      · simp [hr,hLlen]
      · intro S hS
        exact ⟨(hL S hS).1,(hL S hS).2,fun x hx => by simp [empty] at hx⟩
      · intro A
        have h : ∀ T : List (BSet α), uni empty (unions T)=unions T := by intro T; funext x; simp [uni,empty]
        simpa [h] using hform A
    · let r := k%l
      let a := (X.length-r)/l
      let t := k/l
      have hr0 : 0<r := Nat.pos_of_ne_zero hr
      obtain ⟨hta,hk,hN⟩ := floor_data hl0 hkn
      change t≤a at hta
      change k=l*t+r at hk
      have hcommon : ∃ S : BSet α, supported X S ∧ card X S=r ∧ ∀ A∈F, sub S A := by
        apply Classical.byContradiction
        intro hc
        have hsr : r+1≤k := by
          have h := Nat.mul_pos hl0 (show 0<t from ht0)
          omega
        have hfloor := floor_link_one hl0 hkn ht0
        change (k-(r+1))/l=t-1 ∧ (k-(r+1))%l=l-1 ∧ ((X.length-(r+1))-(k-(r+1))%l)/l=a-1 at hfloor
        have hb : ∀ S, supported X S → card X S=r+1 → card F (contains X S)≤choose (a-1) (t-1) := by
          intro S hS hsc
          have hlink := link_family hl0 hF hS hsc hsr
          have hth := link_threshold hkn hn hsr
          have he := ground_minus_length X S
          rw [hsc] at he
          have hlen : (X.filter (fun x => !S x)).length=X.length-(r+1) := by omega
          have hh := uniform_bound l (k-(r+1)) hl (by rw [hlen]; exact hth.1) (by rw [hlen]; exact hth.2) hlink
          rw [link_length,hlen,hfloor.1,hfloor.2.2] at hh
          exact hh
        have hcover := noncommon_cover hF hc hb
        have hrlt : r<l := Nat.mod_lt k hl0
        have hk0 : 0<k := by omega
        have hpow : choose k r*k≤k^l := by
          calc
            choose k r*k ≤ k^r*k := Nat.mul_le_mul_right _ (choose_le_pow _ _)
            _ = k^(r+1) := (Nat.pow_succ ..).symm
            _ ≤ k^l := Nat.pow_le_pow_right hk0 (by omega)
        have hbound : F.length≤k^l*choose (a-1) (t-1) := by
          rw [← Nat.mul_assoc] at hcover
          exact Nat.le_trans hcover (Nat.mul_le_mul_right _ hpow)
        have hcmp := noncore_threshold hl ht0 hkn hn
        change t*k^l<a at hcmp
        have hbin := choose_mul_pred (by omega : 0<a) ht0
        have hp : 0<choose (a-1) (t-1) := choose_pos (by omega)
        have hlt : t*(k^l*choose (a-1) (t-1))<t*choose a t := by
          rw [← Nat.mul_assoc,hbin]
          exact Nat.mul_lt_mul_of_pos_right hcmp hp
        have hlt' := Nat.lt_of_mul_lt_mul_left hlt
        change F.length=choose a t at heq
        omega
      obtain ⟨C,hC,hCc,hsub⟩ := hcommon
      let X' := X.filter (fun x => !C x)
      let F' := link X F C
      have hrr : r≤k := Nat.mod_le k l
      have hlink := link_family hl0 hF hC hCc hrr
      have hth := link_threshold hkn hn hrr
      have hlen := ground_minus_length X C
      rw [hCc] at hlen
      change X'.length+r=X.length at hlen
      have hlen' : X'.length=X.length-r := by omega
      have hfloor := floor_link_core hl0 hkn
      change (k-r)/l=t ∧ (k-r)%l=0 ∧ ((X.length-r)-(k-r)%l)/l=a at hfloor
      have hF' : family X' F' (k-r) l 0 := by simpa [X',F',hfloor.2.1] using hlink
      have hFlen : F'.length=F.length := by
        rw [show F'=link X F C from rfl,link_length,card_full.mpr (fun A hA => (contains_iff hC).mpr (hsub A hA))]
      have heq' : F'.length=choose (X'.length/l) ((k-r)/l) := by rw [hFlen,heq,hlen',hfloor.1]
      obtain ⟨L,hLlen,hpair,hL,hform⟩ := zero_equality hl (by rw [hlen']; exact hth.1) (by rw [hlen']; exact hth.2) hfloor.2.1 (by rw [hfloor.1]; exact ht0) hF' heq'
      refine ⟨C,L,hC,hCc,by rw [hLlen,hlen'],⟨hpair,?_⟩,?_⟩
      · intro S hS
        have h := card_supported_complement (hL S hS).1
        exact ⟨h.1,h.2.2.trans (hL S hS).2,h.2.1⟩
      · intro A
        constructor
        · intro hA
          have hmem : diff A C∈F' := List.mem_map.mpr ⟨A,List.mem_filter.mpr ⟨hA,(contains_iff hC).mpr (hsub A hA)⟩,rfl⟩
          obtain ⟨T,hT,h⟩ := (hform (diff A C)).mp hmem
          rw [hfloor.1] at hT
          refine ⟨T,hT,?_⟩
          rw [← h]
          funext x
          have hs := hsub A hA x
          cases ha : A x <;> cases hc : C x <;> simp [ha,hc,uni,diff] at hs ⊢
        · intro ⟨T,hT,he⟩
          have hmem : unions T∈F' := (hform (unions T)).mpr ⟨T,by rw [hfloor.1]; exact hT,rfl⟩
          obtain ⟨B,hB,h⟩ := List.mem_map.mp hmem
          have hBF := (List.mem_filter.mp hB).1
          have heB : B=uni C (unions T) := by
            rw [← h]
            funext x
            have hs := hsub B hBF x
            cases hb : B x <;> cases hc : C x <;> simp [hb,hc,uni,diff] at hs ⊢
          rw [← heB] at he
          rw [he]
          exact hBF


theorem pairwise_disjoint_of_ne {L : List (BSet α)} (hL : List.Pairwise disjoint L)
    {S T : BSet α} (hs : S∈L) (ht : T∈L) (hne : S≠T) : disjoint S T := by
  induction L generalizing S T with
  | nil => simp at hs
  | cons A L ih =>
    obtain ⟨hA,hL'⟩ := List.pairwise_cons.mp hL
    rcases List.mem_cons.mp hs with heS | hs1
    · subst S
      rcases List.mem_cons.mp ht with heT | ht1
      · subst T; exact False.elim (hne rfl)
      · exact hA T ht1
    · rcases List.mem_cons.mp ht with heT | ht1
      · subst T; exact disjoint_symm (hA S hs1)
      · exact ih hL' hs1 ht1 hne

theorem packing_nodup {X : List α} {L : List (BSet α)} {l : Nat} (hl : 0<l)
    (hL : List.Pairwise disjoint L) (hS : ∀ S∈L, card X S=l) : L.Nodup := by
  apply List.Pairwise.imp_of_mem _ hL
  intro S T hs ht hd he
  subst T
  have hz := disjoint_inter_zero (X:=X) hd
  rw [card_inter_self,hS S hs] at hz
  omega

theorem ordered_sublist_unique {L T U : List β} (hL : L.Nodup) (hT : T.Sublist L) (hU : U.Sublist L)
    (hm : ∀ x, x∈T ↔ x∈U) : T=U := by
  induction L generalizing T U with
  | nil => simp_all
  | cons a L ih =>
    obtain ⟨ha,hL'⟩ := List.nodup_cons.mp hL
    rcases List.sublist_cons_iff.mp hT with hT' | ⟨T',rfl,hT'⟩
    · rcases List.sublist_cons_iff.mp hU with hU' | ⟨U',rfl,hU'⟩
      · exact ih hL' hT' hU' hm
      · have h := (hm a).mpr (by simp)
        exact False.elim (ha (hT'.subset h))
    · rcases List.sublist_cons_iff.mp hU with hU' | ⟨U',rfl,hU'⟩
      · have h := (hm a).mp (by simp)
        exact False.elim (ha (hU'.subset h))
      · congr 1
        apply ih hL' hT' hU'
        intro x
        by_cases hx : x=a
        · subst x
          have h1 : a∉T' := fun h => ha (hT'.subset h)
          have h2 : a∉U' := fun h => ha (hU'.subset h)
          simp [h1,h2]
        · simpa [List.mem_cons,hx] using hm x

theorem picks_nodup {L : List β} (hL : L.Nodup) (t : Nat) : (picks L t).Nodup := by
  induction L generalizing t with
  | nil => cases t <;> simp
  | cons a L ih =>
    obtain ⟨ha,hL'⟩ := List.nodup_cons.mp hL
    cases t with
    | zero => simp
    | succ t =>
      rw [picks_cons_succ,List.nodup_append]
      refine ⟨?_,ih hL' (t+1),?_⟩
      · apply List.pairwise_map.mpr
        apply List.Pairwise.imp _ (ih hL' t)
        intro T U hne he
        exact hne (List.cons.inj he).2
      · intro T hT U hU he
        obtain ⟨T',hT',rfl⟩ := List.mem_map.mp hT
        have hm : a∈U := by rw [← he]; simp
        exact ha ((mem_picks.mp hU).1.subset hm)

theorem sublist_unions_injective {X : List α} {L T U : List (BSet α)} {l : Nat} (hl : 0<l)
    (hL : List.Pairwise disjoint L) (hS : ∀ S∈L, card X S=l)
    (hT : T.Sublist L) (hU : U.Sublist L) (he : unions T=unions U) : T=U := by
  classical
  apply ordered_sublist_unique (packing_nodup hl hL hS) hT hU
  intro S
  have hdir (P Q : List (BSet α)) (hp : P.Sublist L) (hq : Q.Sublist L)
      (heq : unions P=unions Q) (hsp : S∈P) : S∈Q := by
    by_cases hsq : S∈Q
    · exact hsq
    · have hdis : ∀ A∈Q, disjoint S A := by
        intro A hA
        exact pairwise_disjoint_of_ne hL (hp.subset hsp) (hq.subset hA) (fun h => hsq (h ▸ hA))
      have hc : 0<card X S := by rw [hS S (hp.subset hsp)]; exact hl
      obtain ⟨x,hx,hxS⟩ := card_pos.mp hc
      have hxP := sub_unions hsp x hxS
      rw [heq] at hxP
      have hxQ := disjoint_unions hdis x hxS
      simp_all
  exact ⟨hdir T U hT hU he,hdir U T hU hT he.symm⟩

theorem union_core_injective {C A B : BSet α} (ha : disjoint C A) (hb : disjoint C B)
    (he : uni C A=uni C B) : A=B := by
  funext x
  have h := congrFun he x
  cases hc : C x
  · simpa [uni,hc] using h
  · rw [ha x hc,hb x hc]

theorem core_construction {X : List α} {C : BSet α} {L : List (BSet α)} {l t r : Nat}
    (hl : 0<l) (hr : r<l) (hX : X.Nodup) (hC : supported X C) (hCc : card X C=r)
    (hL : block_system X C L l) :
    let F := (picks L t).map (fun T => uni C (unions T))
    family X F (l*t+r) l r ∧ F.length=choose L.length t := by
  classical
  dsimp
  have hpair := hL.1
  have hS : ∀ S∈L, card X S=l := fun S hs => (hL.2 S hs).2.1
  have hN := packing_nodup hl hpair hS
  have hdis (T : List (BSet α)) (hT : T.Sublist L) : disjoint C (unions T) :=
    disjoint_unions (fun S hs => (hL.2 S (hT.subset hs)).2.2)
  have hsupp (T : List (BSet α)) (hT : T.Sublist L) : supported X (unions T) :=
    unions_supported (fun S hs => (hL.2 S (hT.subset hs)).1)
  refine ⟨⟨hX,?_,?_,?_⟩,by simp [picks_length]⟩
  · apply List.pairwise_map.mpr
    apply List.Pairwise.imp_of_mem _ (picks_nodup hN t)
    intro T U ht hu hne he
    have hT := (mem_picks.mp ht).1
    have hU := (mem_picks.mp hu).1
    exact hne (sublist_unions_injective hl hpair hS hT hU (union_core_injective (hdis T hT) (hdis U hU) he))
  · intro A hA
    obtain ⟨T,hT,rfl⟩ := List.mem_map.mp hA
    obtain ⟨ht,hlen⟩ := mem_picks.mp hT
    refine ⟨supported_uni hC (hsupp T ht),?_⟩
    rw [card_uni_disjoint X _ _ (fun x _ hx => hdis T ht x hx), hCc,
      card_unions (List.Pairwise.sublist ht hpair) (fun S hs => hS S (ht.subset hs)),hlen,Nat.add_comm]
  · intro A hA B hB
    obtain ⟨T,hT,rfl⟩ := List.mem_map.mp hA
    obtain ⟨U,hU,rfl⟩ := List.mem_map.mp hB
    have ht := (mem_picks.mp hT).1
    have hu := (mem_picks.mp hU).1
    have he : inter (uni C (unions T)) (uni C (unions U)) = uni C (inter (unions T) (unions U)) := by
      funext x
      cases hc : C x <;> simp [inter,uni,hc]
    have hd : disjoint C (inter (unions T) (unions U)) := by
      intro x hx
      simp [inter,hdis T ht x hx]
    have hwhole : ∀ S∈U, sub S (unions T) ∨ disjoint S (unions T) := by
      intro S hs
      by_cases he : S∈T
      · exact Or.inl (sub_unions he)
      · exact Or.inr (disjoint_unions (fun V hv => pairwise_disjoint_of_ne hpair (hu.subset hs) (ht.subset hv) (fun h => he (h ▸ hv))))
    rw [he,card_uni_disjoint X _ _ (fun x _ hx => hd x hx),hCc]
    rw [card_inter_unions (List.Pairwise.sublist hu hpair) (fun S hs => ⟨(hL.2 S (hu.subset hs)).1,hS S (hu.subset hs)⟩) hwhole]
    rw [Nat.add_comm,Nat.mul_add_mod,Nat.mod_eq_of_lt hr]

-- Existence of an attaining family, with no large-ground-set hypothesis.
theorem uniform_attainment [DecidableEq α] (l k : Nat) (hl : 0<l) {X : List α}
    (hX : X.Nodup) (hkn : k≤X.length) :
    ∃ F : List (BSet α), family X F k l (k%l) ∧
      F.length=choose ((X.length-k%l)/l) (k/l) ∧ block_core_form X F k l := by
  let r := k%l
  let a := (X.length-r)/l
  let t := k/l
  obtain ⟨hta,hk,hN⟩ := floor_data hl hkn
  have hr : r<l := Nat.mod_lt k hl
  have hrn : r≤X.length := Nat.le_trans (Nat.mod_le k l) hkn
  let C := ofList (X.take r)
  have hC : supported X C := supported_ofList (List.take_sublist r X).subset
  have hCc : card X C=r := by
    rw [show C=ofList (X.take r) from rfl,card_ofList hX (List.Nodup.sublist (List.take_sublist r X) hX) (List.take_sublist r X).subset]
    simp [Nat.min_eq_left hrn]
  let X' := X.filter (fun x => !C x)
  have hX' : X'.Nodup := List.Nodup.sublist List.filter_sublist hX
  have hlen := ground_minus_length X C
  rw [hCc] at hlen
  change X'.length+r=X.length at hlen
  have hlen' : X'.length=X.length-r := by omega
  have hb : l*a≤X'.length := by
    rw [hlen']
    exact Nat.mul_div_le _ _
  obtain ⟨L,hLlen,hpair,hL⟩ := arbitrary_blocks hX' hb
  have hsys : block_system X C L l := by
    refine ⟨hpair,?_⟩
    intro S hs
    have h := card_supported_complement (hL S hs).1
    exact ⟨h.1,h.2.2.trans (hL S hs).2,h.2.1⟩
  let F := (picks L t).map (fun T => uni C (unions T))
  have hcon := core_construction (t:=t) hl hr hX hC hCc hsys
  change family X F (l*t+r) l r ∧ F.length=choose L.length t at hcon
  change k=l*t+r at hk
  refine ⟨F,?_,?_,C,L,hC,hCc,hLlen,hsys,?_⟩
  · rw [hk] at ⊢
    rw [Nat.mul_add_mod,Nat.mod_eq_of_lt hr]
    exact hcon.1
  · rw [hcon.2,hLlen]
  · intro A
    change A∈F ↔ ∃ T∈picks L t,A=uni C (unions T)
    constructor
    · intro h
      obtain ⟨T,hT,he⟩ := List.mem_map.mp h
      exact ⟨T,hT,he.symm⟩
    · intro ⟨T,hT,he⟩
      exact List.mem_map.mpr ⟨T,hT,he.symm⟩

end UniformEventown110
#print axioms UniformEventown110.uniform_bound
#print axioms UniformEventown110.uniform_equality
#print axioms UniformEventown110.uniform_attainment
