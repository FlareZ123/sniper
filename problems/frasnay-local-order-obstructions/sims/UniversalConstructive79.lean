import Std

/-! Agent 79: constructive Frasnay [C], all degrees, literal local ranks.
Only Std, no external group library. A subgroup of permutations is represented
by its carrier of endofunctions, closed under identity, composition, and right
quotient (the latter is ordinary inverse multiplication for bijections). -/
namespace FrasnayConstructive79

variable {α : Type} [DecidableEq α]

def swap (a b : α) (x : α) : α := if x = a then b else if x = b then a else x

theorem swap_left (a b : α) : swap a b a = b := by simp [swap]

theorem swap_right (a b : α) : swap a b b = a := by
  by_cases h : b = a
  · subst b; simp [swap]
  · simp [swap, h]

theorem swap_other {a b x : α} (ha : x ≠ a) (hb : x ≠ b) : swap a b x = x := by
  simp [swap, ha, hb]

theorem swap_self (a : α) : swap a a = id := by
  funext x
  by_cases h : x = a
  · subst x; simp [swap]
  · simp [swap,h]

theorem swap_symm (a b : α) : swap a b = swap b a := by
  funext x
  by_cases ha : x = a
  · subst x; rw [swap_left, swap_right]
  · by_cases hb : x = b
    · subst x; rw [swap_right, swap_left]
    · rw [swap_other ha hb, swap_other hb ha]

theorem swap_twice (a b x : α) : swap a b (swap a b x) = x := by
  by_cases ha : x = a
  · subst x; rw [swap_left, swap_right]
  · by_cases hb : x = b
    · subst x; rw [swap_right, swap_left]
    · rw [swap_other ha hb, swap_other ha hb]

theorem swap_injective (a b : α) : Function.Injective (swap a b) := by
  intro x y heq
  have h := congrArg (swap a b) heq
  simpa only [swap_twice] using h

theorem swap_natural {β : Type} [DecidableEq β] (f : α → β)
    (hf : Function.Injective f) (a b : α) :
    f ∘ swap a b = swap (f a) (f b) ∘ f := by
  funext x
  change f (swap a b x) = swap (f a) (f b) (f x)
  by_cases ha : x = a
  · subst x; rw [swap_left, swap_left]
  · by_cases hb : x = b
    · subst x; rw [swap_right, swap_right]
    · have hfa : f x ≠ f a := fun e => ha (hf e)
      have hfb : f x ≠ f b := fun e => hb (hf e)
      rw [swap_other ha hb, swap_other hfa hfb]

structure PermCarrier (α : Type) where
  mem : (α → α) → Prop
  one : mem id
  mul : ∀ {f g}, mem f → mem g → mem (f ∘ g)
  quot : ∀ {f g}, mem (f ∘ g) → mem g → mem f

namespace PermCarrier

variable (G : PermCarrier α)

def linked (a b : α) : Prop := G.mem (swap a b)

theorem linked_refl (a : α) : G.linked a a := by
  unfold linked; rw [swap_self]; exact G.one

theorem linked_symm {a b : α} (h : G.linked a b) : G.linked b a := by
  unfold linked at *; rw [swap_symm]; exact h

theorem conjugate_swap {f : α → α} (hm : G.mem f) (hi : Function.Injective f)
    {a b : α} (hs : G.linked a b) : G.linked (f a) (f b) := by
  apply G.quot (g := f)
  · rw [← swap_natural f hi]
    exact G.mul hm hs
  · exact hm

theorem linked_trans {a b c : α} (hab : G.linked a b) (hbc : G.linked b c) : G.linked a c := by
  by_cases hca : c = a
  · subst c; exact G.linked_refl a
  by_cases hcb : c = b
  · subst c; exact hab
  have h := G.conjugate_swap hab (swap_injective a b) hbc
  rw [swap_right, swap_other hca hcb] at h
  exact h

theorem all_injective_of_swaps (L : List α) (hall : ∀ a b, G.linked a b)
    (f : α → α) (hf : Function.Injective f) (hfix : ∀ x, x ∉ L → f x = x) : G.mem f := by
  induction L generalizing f with
  | nil =>
    have heq : f = id := by funext x; exact hfix x (by simp)
    rw [heq]; exact G.one
  | cons a L ih =>
    let s := swap a (f a)
    let g := s ∘ f
    have hg : Function.Injective g := fun x y h => hf (swap_injective a (f a) h)
    have hgf : ∀ x, x ∉ L → g x = x := by
      intro x hx
      by_cases hxa : x = a
      · subst x; exact swap_right a (f a)
      · have hfx : f x = x := hfix x (by simp [hxa,hx])
        have hfa : x ≠ f a := by
          intro heq
          apply hxa
          apply hf
          exact hfx.trans heq
        change swap a (f a) (f x) = x
        rw [hfx,swap_other hxa hfa]
    have hgm := ih g hg hgf
    have hsm : G.mem s := hall a (f a)
    have heq : s ∘ g = f := by
      funext x; exact swap_twice a (f a) (f x)
    rw [← heq]
    exact G.mul hsm hgm

/-- If every consecutive pair in a list is linked, any two members are linked. -/
theorem linked_list (L : List α)
    (h : ∀ P x y Q, L = P ++ x :: y :: Q → G.linked x y) :
    ∀ x y, x ∈ L → y ∈ L → G.linked x y := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have ht : ∀ P x y Q, L = P ++ x :: y :: Q → G.linked x y := by
      intro P x y Q heq
      apply h (a :: P) x y Q
      simpa only [List.cons_append] using congrArg (List.cons a) heq
    have ha : ∀ x, x ∈ L → G.linked a x := by
      intro x hx
      cases L with
      | nil => simp at hx
      | cons b Q =>
        have hab := h [] a b Q rfl
        exact G.linked_trans hab (ih ht b x (by simp) hx)
    intro x y hx hy
    rcases List.mem_cons.mp hx with hxa | hx
    · rcases List.mem_cons.mp hy with hya | hy
      · rw [hxa,hya]; exact G.linked_refl a
      · rw [hxa]; exact ha y hy
    · rcases List.mem_cons.mp hy with hya | hy
      · rw [hya]; exact G.linked_symm (ha x hx)
      · exact ih ht x y hx hy

end PermCarrier

/-- A rank position is zero-based; distinguished label is `none`. -/
abbrev Label (n : Nat) := Option (Fin (n+1))
def first (n : Nat) : Fin (n+1) := 0
def last (n : Nat) : Fin (n+1) := Fin.last n

def endSwap (n : Nat) : Fin (n+1) → Fin (n+1) := swap (first n) (last n)

def chart (n : Nat) (om : Label n) (j : Fin (n+1)) : Label n :=
  match om with
  | none => some (endSwap n j)
  | some a => if j = a then none else some j

def naturalRank (n : Nat) (x : Label n) : Fin (n+1) := x.getD (first n)

def chartRank (n : Nat) (om x : Label n) : Fin (n+1) :=
  match om with
  | none => endSwap n (naturalRank n x)
  | some a => x.getD a

theorem rank_chart (n : Nat) (om : Label n) (j : Fin (n+1)) :
    chartRank n om (chart n om j) = j := by
  cases om with
  | none => exact swap_twice _ _ _
  | some a =>
    by_cases h : j = a
    · subst j; simp [chart,chartRank]
    · simp [chart,chartRank,h]

theorem chart_avoids (n : Nat) (om : Label n) (j : Fin (n+1)) : chart n om j ≠ om := by
  cases om with
  | none => simp [chart]
  | some a =>
    by_cases h : j = a
    · simp [chart,h]
    · simp [chart,h]

theorem chart_rank (n : Nat) {om x : Label n} (h : x ≠ om) :
    chart n om (chartRank n om x) = x := by
  cases om with
  | none =>
    cases x with
    | none => contradiction
    | some a => simp [chart,chartRank,naturalRank,endSwap,swap_twice]
  | some a =>
    cases x with
    | none => simp [chart,chartRank]
    | some b =>
      have hba : b ≠ a := fun e => h (congrArg some e)
      simp [chart,chartRank,hba]

structure GlobalOrder (n : Nat) where
  word : List (Label n)
  len : word.length = n+2
  nodup : word.Nodup
  covers : ∀ x, x ∈ word

def atPos {β : Type} {k : Nat} (L : List β) (h : L.length = k) (j : Fin k) : β :=
  L[j.val]'(by rw [h]; exact j.isLt)

theorem atPos_inj {β : Type} {k : Nat} {L : List β} {h : L.length = k}
    (hd : L.Nodup) : Function.Injective (atPos L h) := by
  intro i j he
  apply Fin.ext
  exact (hd.getElem_inj).mp he

theorem atPos_surj {β : Type} {k : Nat} {L : List β} {h : L.length = k}
    (hc : ∀ x, x ∈ L) : Function.Surjective (atPos L h) := by
  intro x
  obtain ⟨i,hi,he⟩ := List.mem_iff_getElem.mp (hc x)
  exact ⟨⟨i, by omega⟩,he⟩

theorem atPos_congr {β : Type} {k : Nat} {L M : List β} {hL : L.length = k} {hM : M.length = k}
    (he : L = M) : atPos L hL = atPos M hM := by subst M; rfl

theorem atPos_map {β γ : Type} {k : Nat} (L : List β) (h : L.length = k) (f : β → γ) :
    atPos (L.map f) (by simp [h]) = f ∘ atPos L h := by
  funext j; simp [atPos,List.getElem_map]

namespace GlobalOrder
variable {n : Nat} (θ : GlobalOrder n)

def deleted (i : Label n) : List (Label n) := θ.word.erase i

theorem deleted_len (i : Label n) : (θ.deleted i).length = n+1 := by
  rw [deleted,List.length_erase_of_mem (θ.covers i),θ.len]
  omega

theorem deleted_avoids (i : Label n) (j : Fin (n+1)) :
    atPos (θ.deleted i) (θ.deleted_len i) j ≠ i := by
  intro he
  have hm : atPos (θ.deleted i) (θ.deleted_len i) j ∈ θ.deleted i := List.getElem_mem _
  rw [he] at hm
  exact θ.nodup.not_mem_erase hm

def relative (i : Label n) : Fin (n+1) → Fin (n+1) :=
  chartRank n i ∘ atPos (θ.deleted i) (θ.deleted_len i)

def natural : Fin (n+1) → Fin (n+1) := naturalRank n ∘ atPos (θ.deleted none) (θ.deleted_len none)

theorem relative_inj (i : Label n) : Function.Injective (θ.relative i) := by
  intro j k heq
  apply atPos_inj (L := θ.deleted i) (h := θ.deleted_len i) (θ.nodup.erase i)
  have he := congrArg (chart n i) heq
  change chart n i (chartRank n i (atPos (θ.deleted i) (θ.deleted_len i) j)) =
    chart n i (chartRank n i (atPos (θ.deleted i) (θ.deleted_len i) k)) at he
  rw [chart_rank n (θ.deleted_avoids i j), chart_rank n (θ.deleted_avoids i k)] at he
  exact he

theorem relative_surj (i : Label n) : Function.Surjective (θ.relative i) := by
  intro j
  have hm : chart n i j ∈ θ.deleted i :=
    (List.mem_erase_of_ne (chart_avoids n i j)).mpr (θ.covers _)
  obtain ⟨k,hk,he⟩ := List.mem_iff_getElem.mp hm
  let k' : Fin (n+1) := ⟨k,by rw [← θ.deleted_len i]; exact hk⟩
  refine ⟨k', ?_⟩
  change chartRank n i ((θ.deleted i)[k]'hk) = j
  rw [he,rank_chart]

theorem relative_zero : θ.relative none = endSwap n ∘ θ.natural := rfl

theorem natural_inj : Function.Injective θ.natural := by
  intro j k he
  apply θ.relative_inj none
  rw [θ.relative_zero]
  exact congrArg (endSwap n) he

/-- Actual deletion and rank comparison for consecutive labels. -/
theorem adjacent_compare {L R : List (Label n)} {i j : Label n}
    (hw : θ.word = L ++ i :: j :: R) (f g : Label n → Fin (n+1))
    (s : Fin (n+1) → Fin (n+1))
    (ho : ∀ x, x ≠ i → x ≠ j → f x = s (g x))
    (hm : f j = s (g i)) :
    f ∘ atPos (θ.deleted i) (θ.deleted_len i) =
      s ∘ (g ∘ atPos (θ.deleted j) (θ.deleted_len j)) := by
  have hd := θ.nodup
  rw [hw] at hd
  obtain ⟨_, ht, hdis⟩ := List.nodup_append.mp hd
  obtain ⟨hi, hjt⟩ := List.nodup_cons.mp ht
  obtain ⟨hj, _⟩ := List.nodup_cons.mp hjt
  have hij : i ≠ j := by intro e; exact hi (by simp [e])
  have hiL : i ∉ L := fun h => hdis i h i (by simp) rfl
  have hjL : j ∉ L := fun h => hdis j h j (by simp) rfl
  have ei : θ.deleted i = L ++ j :: R := by
    simp [deleted, hw, List.erase_append_right _ hiL]
  have ej : θ.deleted j = L ++ i :: R := by
    rw [deleted,hw,List.erase_append_right _ hjL,List.erase_cons]
    simp [hij]
  have hmL : L.map f = L.map (s ∘ g) := List.map_congr_left fun x hx =>
    ho x (fun e => hiL (e ▸ hx)) (fun e => hjL (e ▸ hx))
  have hmR : R.map f = R.map (s ∘ g) := List.map_congr_left fun x hx =>
    ho x (fun e => hi (by rw [← e]; simp [hx])) (fun e => hj (e ▸ hx))
  have he : (θ.deleted i).map f = (θ.deleted j).map (s ∘ g) := by
    rw [ei,ej,List.map_append,List.map_append,List.map_cons,List.map_cons,hmL,hmR]
    simp [hm,Function.comp_def]
  have hpos : atPos (k := n+1) ((θ.deleted i).map f) (by simp [θ.deleted_len]) =
      atPos (k := n+1) ((θ.deleted j).map (s ∘ g)) (by simp [θ.deleted_len]) := by
    exact atPos_congr he
  rw [atPos_map,atPos_map] at hpos
  exact hpos

theorem adjacent_positive {L R : List (Label n)} {a b : Fin (n+1)}
    (hw : θ.word = L ++ some a :: some b :: R) :
    θ.relative (some a) = swap a b ∘ θ.relative (some b) := by
  apply θ.adjacent_compare hw
  · intro x ha hb
    cases x with
    | none => exact (swap_right a b).symm
    | some c =>
      have hca : c ≠ a := fun e => ha (congrArg some e)
      have hcb : c ≠ b := fun e => hb (congrArg some e)
      exact (swap_other hca hcb).symm
  · exact (swap_left a b).symm

theorem zero_before {L R : List (Label n)} {a : Fin (n+1)}
    (hw : θ.word = L ++ none :: some a :: R) : θ.natural = θ.relative (some a) := by
  apply θ.adjacent_compare hw (naturalRank n) (chartRank n (some a)) id
  · intro x hn _; cases x with
    | none => contradiction
    | some c => rfl
  · rfl

theorem zero_after {L R : List (Label n)} {a : Fin (n+1)}
    (hw : θ.word = L ++ some a :: none :: R) : θ.relative (some a) = θ.natural := by
  apply θ.adjacent_compare hw (chartRank n (some a)) (naturalRank n) id
  · intro x _ hn; cases x with
    | none => contradiction
    | some c => rfl
  · rfl

/-- Splitting a global order at its distinguished label. -/
theorem split : ∃ A B : List (Fin (n+1)),
    θ.word = A.map some ++ none :: B.map some := by
  obtain ⟨L,R,hw⟩ := List.append_of_mem (θ.covers none)
  have hd := θ.nodup
  rw [hw] at hd
  obtain ⟨_, ht, hdis⟩ := List.nodup_append.mp hd
  have hnR : none ∉ R := (List.nodup_cons.mp ht).1
  have hnL : none ∉ L := fun h => hdis none h none (by simp) rfl
  have hmap (U : List (Label n)) (hn : none ∉ U) :
      (U.map (naturalRank n)).map some = U := by
    rw [List.map_map]
    calc
      U.map (some ∘ naturalRank n) = U.map id := ?_
      _ = U := List.map_id U
    apply List.map_congr_left
    intro x hx
    cases x with
    | none => exact False.elim (hn hx)
    | some a => rfl
  exact ⟨L.map (naturalRank n),R.map (naturalRank n),by rw [hmap L hnL,hmap R hnR]; exact hw⟩

theorem split_len {A B : List (Fin (n+1))}
    (hw : θ.word = A.map some ++ none :: B.map some) : (A ++ B).length = n+1 := by
  have h := θ.len
  rw [hw] at h
  simp at h ⊢
  omega

theorem split_natural {A B : List (Fin (n+1))}
    (hw : θ.word = A.map some ++ none :: B.map some) :
    θ.natural = atPos (A ++ B) (θ.split_len hw) := by
  have hnone : none ∉ A.map some := by simp
  have he : θ.deleted none = (A ++ B).map some := by
    rw [deleted,hw,List.erase_append_right _ hnone,List.erase_cons_head,List.map_append]
  have hh : atPos (θ.deleted none) (θ.deleted_len none) =
      atPos ((A ++ B).map some) (by rw [List.length_map]; exact θ.split_len hw) := atPos_congr he
  rw [atPos_map (A ++ B) (θ.split_len hw)] at hh
  unfold natural
  rw [hh]
  rfl

theorem split_covers {A B : List (Fin (n+1))}
    (hw : θ.word = A.map some ++ none :: B.map some) (x : Fin (n+1)) :
    x ∈ A ∨ x ∈ B := by
  have hx := θ.covers (some x)
  rw [hw] at hx
  simpa using hx

theorem natural_mem (G : PermCarrier (Fin (n+1))) (hgen : ∀ i, G.mem (θ.relative i))
    {A B : List (Fin (n+1))} (hw : θ.word = A.map some ++ none :: B.map some) :
    G.mem θ.natural := by
  cases B with
  | cons b Q =>
    rw [θ.zero_before (L := A.map some) (R := Q.map some) (a := b) (by simpa using hw)]
    exact hgen (some b)
  | nil =>
    rcases List.eq_nil_or_concat A with hA | ⟨P,a,hA⟩
    · have h := θ.split_len hw
      simp [hA] at h
    · have hw' : θ.word = P.map some ++ some a :: none :: [] := by
        simpa [hA,List.concat_eq_append,List.map_append,List.append_assoc] using hw
      rw [← θ.zero_after hw']
      exact hgen (some a)

theorem linked_sides (G : PermCarrier (Fin (n+1)))
    (hgen : ∀ i, G.mem (θ.relative i)) {A B : List (Fin (n+1))}
    (hw : θ.word = A.map some ++ none :: B.map some) :
    (∀ x y, x ∈ A → y ∈ A → G.linked x y) ∧
    (∀ x y, x ∈ B → y ∈ B → G.linked x y) := by
  constructor
  · apply G.linked_list
    intro P a b Q hA
    have he : θ.word = P.map some ++ some a :: some b :: (Q.map some ++ none :: B.map some) := by
      simpa [hA,List.map_append,List.append_assoc] using hw
    apply G.quot (g := θ.relative (some b))
    · rw [← θ.adjacent_positive he]; exact hgen (some a)
    · exact hgen (some b)
  · apply G.linked_list
    intro P a b Q hB
    have he : θ.word = (A.map some ++ none :: P.map some) ++ some a :: some b :: Q.map some := by
      simpa [hB,List.map_append,List.append_assoc] using hw
    apply G.quot (g := θ.relative (some b))
    · rw [← θ.adjacent_positive he]; exact hgen (some a)
    · exact hgen (some b)

theorem first_in_left {A B : List (Fin (n+1))}
    (hw : θ.word = A.map some ++ none :: B.map some) (ha : A ≠ []) :
    θ.natural (first n) ∈ A := by
  have hA : 0 < A.length := List.length_pos_iff.mpr ha
  rw [θ.split_natural hw]
  change (A ++ B)[0]'(by have h := θ.split_len hw; omega) ∈ A
  rw [List.getElem_append_left hA]
  exact List.getElem_mem hA

theorem last_in_right {A B : List (Fin (n+1))}
    (hw : θ.word = A.map some ++ none :: B.map some) (hb : B ≠ []) :
    θ.natural (last n) ∈ B := by
  have hB : 0 < B.length := List.length_pos_iff.mpr hb
  have hl := θ.split_len hw
  simp only [List.length_append] at hl
  rw [θ.split_natural hw]
  change (A ++ B)[n]'(by simp; omega) ∈ B
  rw [List.getElem_append_right (by omega : A.length ≤ n)]
  exact List.getElem_mem (by omega)

/-- Frasnay [C]: these explicit charts force the full symmetric group in every degree. -/
theorem universal (G : PermCarrier (Fin (n+1)))
    (hgen : ∀ i, G.mem (θ.relative i)) : ∀ f, Function.Injective f → G.mem f := by
  obtain ⟨A,B,hw⟩ := θ.split
  have ht := θ.natural_mem G hgen hw
  have hs : G.linked (first n) (last n) := by
    apply G.quot (g := θ.natural)
    · change G.mem (endSwap n ∘ θ.natural)
      rw [← θ.relative_zero]; exact hgen none
    · exact ht
  obtain ⟨hA,hB⟩ := θ.linked_sides G hgen hw
  have hall : ∀ x y, G.linked x y := by
    intro x y
    rcases θ.split_covers hw x with hx | hx <;> rcases θ.split_covers hw y with hy | hy
    · exact hA x y hx hy
    · have ha : A ≠ [] := by intro e; simp [e] at hx
      have hb : B ≠ [] := by intro e; simp [e] at hy
      exact G.linked_trans (hA x _ hx (θ.first_in_left hw ha))
        (G.linked_trans (G.conjugate_swap ht θ.natural_inj hs) (hB _ y (θ.last_in_right hw hb) hy))
    · have ha : A ≠ [] := by intro e; simp [e] at hy
      have hb : B ≠ [] := by intro e; simp [e] at hx
      exact G.linked_symm (G.linked_trans (hA y _ hy (θ.first_in_left hw ha))
        (G.linked_trans (G.conjugate_swap ht θ.natural_inj hs) (hB _ x (θ.last_in_right hw hb) hx)))
    · exact hB x y hx hy
  intro f hf
  exact G.all_injective_of_swaps (List.finRange (n+1)) hall f hf (fun x hx => False.elim (hx (List.mem_finRange x)))

end GlobalOrder

#print axioms FrasnayConstructive79.rank_chart
#print axioms FrasnayConstructive79.chart_rank
#print axioms FrasnayConstructive79.GlobalOrder.relative_inj
#print axioms FrasnayConstructive79.GlobalOrder.relative_surj
#print axioms FrasnayConstructive79.GlobalOrder.adjacent_positive
#print axioms FrasnayConstructive79.GlobalOrder.universal

end FrasnayConstructive79
