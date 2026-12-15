import Std

namespace Agent68.TerminalCompression

abbrev State := List Nat

def Admissible (a : Nat) (h : State) : Prop :=
  h.Pairwise (fun x y => x ≤ y) ∧ ∀ i : Fin h.length, 0 < h[i.val] ∧ h[i.val] ≤ i.val+1+a

instance (a : Nat) (h : State) : Decidable (Admissible a h) := by
  unfold Admissible
  infer_instance

def erasePair (h : State) (j : Nat) : State := h.take j ++ h.drop (j+2)
def prev (h : State) : State := h.take (h.length-1)
def top : State → Nat
  | [] => 0
  | x::xs => max x (top xs)

def Legal (a : Nat) (h : State) (j : Nat) : Prop :=
  j+1 < h.length ∧ h[j]? = h[j+1]? ∧ Admissible a (erasePair h j)

instance (a : Nat) (h : State) (j : Nat) : Decidable (Legal a h j) := by
  unfold Legal
  infer_instance

def appendSum (f : State → Nat) (k : State) (M lim : Nat) : Nat :=
  (if M < lim then f (k++[M]) else 0) +
  ((List.range lim).map (fun u => if M < u then f (k++[u]) else 0)).sum

def B (a : Nat) : Nat → State → Nat → Nat
  | 0, _, d => if d=0 then 1 else 0
  | n+1, h, d =>
    B a n (prev h) d +
    match d with
    | 0 => 0
    | d+1 => ((List.range h.length).map (fun j =>
        if Legal a h j then appendSum (fun k => B a n k d) (erasePair h j) (top h) (n+1+a)
        else 0)).sum

-- The recurrence indexes every adjacent equal pair, rather than grouping
-- a color of multiplicity c into its c-1 equal pair positions.

theorem sumMapLe {α : Type} (l : List α) (f g : α → Nat)
    (hle : ∀ x ∈ l, f x ≤ g x) : (l.map f).sum ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (hle x (by simp)) (ih (fun y hy => hle y (by simp [hy])))

theorem admissible_map (a : Nat) (h : State) (φ : Nat → Nat)
    (ha : Admissible a h) (hm : ∀ x y, x ≤ y → φ x ≤ φ y)
    (hd : ∀ x, 0 < x → 0 < φ x ∧ φ x ≤ x) : Admissible a (h.map φ) := by
  constructor
  · rw [List.pairwise_map]
    exact ha.1.imp (fun hxy => hm _ _ hxy)
  · intro i
    let j : Fin h.length := ⟨i.val, by simpa using i.isLt⟩
    have hj := ha.2 j
    have hz := hd h[j.val] hj.1
    simp only [List.getElem_map]
    exact ⟨hz.1, Nat.le_trans hz.2 hj.2⟩

theorem erasePair_map (h : State) (j : Nat) (φ : Nat → Nat) :
    erasePair (h.map φ) j = (erasePair h j).map φ := by
  simp [erasePair, List.map_take, List.map_drop]

theorem prev_map (h : State) (φ : Nat → Nat) :
    prev (h.map φ) = (prev h).map φ := by
  simp [prev, List.map_take]

theorem legal_map (a : Nat) (h : State) (j : Nat) (φ : Nat → Nat)
    (hl : Legal a h j) (hm : ∀ x y, x ≤ y → φ x ≤ φ y)
    (hd : ∀ x, 0 < x → 0 < φ x ∧ φ x ≤ x) : Legal a (h.map φ) j := by
  refine ⟨by simpa using hl.1, ?_, ?_⟩
  · simp only [List.getElem?_map, hl.2.1]
  · rw [erasePair_map]
    exact admissible_map a _ φ hl.2.2 hm hd

theorem erasePair_length (h : State) (j : Nat) (hj : j+1 < h.length) :
    (erasePair h j).length = h.length-2 := by
  simp [erasePair, List.length_take, List.length_drop]
  omega

theorem prev_length (h : State) : (prev h).length = h.length-1 := by
  simp [prev, List.length_take]

theorem prev_admissible (a : Nat) (h : State) (ha : Admissible a h) : Admissible a (prev h) := by
  constructor
  · exact ha.1.take
  · intro i
    have hi0 : i.val < h.length-1 := by simpa [prev, List.length_take] using i.isLt
    have hi : i.val < h.length := by omega
    let j : Fin h.length := ⟨i.val,hi⟩
    have hj := ha.2 j
    simpa [prev, List.getElem_take] using hj


theorem top_mem_le (h : State) (x : Nat) (hx : x ∈ h) : x ≤ top h := by
  induction h with
  | nil => simp at hx
  | cons y ys ih =>
    simp only [List.mem_cons] at hx
    simp only [top]
    rcases hx with rfl | hx
    · exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih hx) (Nat.le_max_right _ _)

theorem top_pos (a : Nat) (h : State) (ha : Admissible a h) (hne : h ≠ []) : 0 < top h := by
  cases h with
  | nil => contradiction
  | cons x xs =>
    have hp := (ha.2 ⟨0, by simp⟩).1
    have hx : 0 < x := by simpa using hp
    exact Nat.lt_of_lt_of_le hx (top_mem_le (x::xs) x (by simp))

theorem top_map (h : State) (φ : Nat → Nat) (h0 : φ 0=0)
    (hm : ∀ x y, x ≤ y → φ x ≤ φ y) : top (h.map φ) = φ (top h) := by
  induction h with
  | nil => simp [top,h0]
  | cons x xs ih =>
    simp only [List.map_cons, top, ih]
    by_cases h : x ≤ top xs
    · rw [Nat.max_eq_right h, Nat.max_eq_right (hm _ _ h)]
    · have h' : top xs ≤ x := by omega
      rw [Nat.max_eq_left h', Nat.max_eq_left (hm _ _ h')]

theorem erasePair_mem (h : State) (j x : Nat) (hx : x ∈ erasePair h j) : x ∈ h := by
  simp only [erasePair,List.mem_append] at hx
  rcases hx with hx | hx
  · exact List.mem_of_mem_take hx
  · exact List.mem_of_mem_drop hx

theorem append_admissible (a : Nat) (k : State) (u : Nat) (hk : Admissible a k)
    (hmax : ∀ x ∈ k, x ≤ u) (hp : 0 < u) (hb : u ≤ k.length+1+a) :
    Admissible a (k++[u]) := by
  constructor
  · rw [List.pairwise_append]
    refine ⟨hk.1, by simp, ?_⟩
    intro x hx y hy
    simp at hy
    subst y
    exact hmax x hx
  · intro i
    by_cases h : i.val < k.length
    · rw [List.getElem_append_left h]
      exact hk.2 ⟨i.val,h⟩
    · have hi : i.val = k.length := by
        have hi0 := i.isLt
        simp at hi0
        omega
      have he : (k++[u])[i.val] = u := by
        rw [List.getElem_append_right (by omega)]
        simp [hi]
      rw [he,hi]
      exact ⟨hp,hb⟩

def capped (φ : Nat → Nat) (M x : Nat) : Nat := if x ≤ M then φ x else x

theorem capped_mono (φ : Nat → Nat) (M : Nat)
    (hm : ∀ x y, x ≤ y → φ x ≤ φ y)
    (hd : ∀ x, 0 < x → 0 < φ x ∧ φ x ≤ x) (h0 : φ 0=0) :
    ∀ x y, x ≤ y → capped φ M x ≤ capped φ M y := by
  intro x y hxy
  unfold capped
  split <;> split
  · exact hm _ _ hxy
  · have hx : φ x ≤ x := by
      by_cases h : x=0
      · simp [h,h0]
      · exact (hd x (by omega)).2
    omega
  · omega
  · exact hxy

theorem capped_down (φ : Nat → Nat) (M : Nat)
    (hd : ∀ x, 0 < x → 0 < φ x ∧ φ x ≤ x) :
    ∀ x, 0 < x → 0 < capped φ M x ∧ capped φ M x ≤ x := by
  intro x hx
  unfold capped
  split
  · exact hd _ hx
  · omega

theorem capped_map_erase (h : State) (j : Nat) (φ : Nat → Nat) :
    (erasePair h j).map (capped φ (top h)) = (erasePair h j).map φ := by
  apply List.map_congr_left
  intro x hx
  simp [capped,top_mem_le h x (erasePair_mem h j x hx)]


theorem appendSum_le (f g : State → Nat) (k l : State) (M N lim : Nat)
    (hNM : N ≤ M)
    (hfirst : M < lim → f (k++[M]) ≤ g (l++[N]))
    (htail : ∀ u, M < u → u < lim → f (k++[u]) ≤ g (l++[u])) :
    appendSum f k M lim ≤ appendSum g l N lim := by
  unfold appendSum
  apply Nat.add_le_add
  · by_cases hm : M < lim
    · have hn : N < lim := by omega
      simp only [ite_eq_left hm,ite_eq_left hn]
      exact hfirst hm
    · simp [hm]
  · apply sumMapLe
    intro u hu
    by_cases hm : M < u
    · have hn : N < u := by omega
      simp only [ite_eq_left hm,ite_eq_left hn]
      exact htail u hm (List.mem_range.mp hu)
    · simp [hm]

-- Full all-order coalescence for the exact adjacent-pair recurrence.
theorem compression (a n : Nat) (h : State) (φ : Nat → Nat) (d : Nat)
    (hlen : h.length=n) (ha : Admissible a h) (h0 : φ 0=0)
    (hm : ∀ x y, x ≤ y → φ x ≤ φ y)
    (hd : ∀ x, 0 < x → 0 < φ x ∧ φ x ≤ x) :
    B a n h d ≤ B a n (h.map φ) d := by
  induction n generalizing h φ d with
  | zero => simp [B]
  | succ n ih =>
    have hp : (prev h).length=n := by rw [prev_length,hlen]; omega
    have hlucky : B a n (prev h) d ≤ B a n (prev (h.map φ)) d := by
      rw [prev_map]
      exact ih (prev h) φ d hp (prev_admissible a h ha) h0 hm hd
    cases d with
    | zero => simpa [B] using hlucky
    | succ d =>
      simp only [B]
      apply Nat.add_le_add hlucky
      simp only [List.length_map]
      apply sumMapLe
      intro j hj
      by_cases hl : Legal a h j
      · have hl' := legal_map a h j φ hl hm hd
        simp only [ite_eq_left hl, ite_eq_left hl']
        rw [erasePair_map,top_map h φ h0 hm]
        have hne : h ≠ [] := by intro he; simp [he] at hlen
        have hM : 0 < top h := top_pos a h ha hne
        have hdown := (hd _ hM).2
        let ψ := capped φ (top h)
        have hcomp (u : Nat) (hu : top h ≤ u) (hub : u < n+1+a) :
            B a n (erasePair h j++[u]) d ≤
            B a n ((erasePair h j).map φ++[ψ u]) d := by
          have hklen := erasePair_length h j hl.1
          have hjl := hl.1
          have hn : 1 ≤ n := by omega
          have hclen : (erasePair h j++[u]).length=n := by simp [hklen,hlen]; omega
          have hca : Admissible a (erasePair h j++[u]) := by
            apply append_admissible a _ u hl.2.2
            · intro x hx
              exact Nat.le_trans (top_mem_le h x (erasePair_mem h j x hx)) hu
            · omega
            · omega
          have hψ0 : ψ 0=0 := by simp [ψ,capped,h0]
          have hc := ih _ ψ d hclen hca hψ0 (capped_mono φ _ hm hd h0) (capped_down φ _ hd)
          simpa [List.map_append,capped_map_erase h j φ,ψ] using hc
        apply appendSum_le _ _ _ _ _ _ _ hdown
        · intro hlim
          have hc := hcomp (top h) (Nat.le_refl _) hlim
          simpa [ψ,capped] using hc
        · intro u hu hlim
          have hc := hcomp u (Nat.le_of_lt hu) hlim
          have hnu : ¬u≤top h := by omega
          simpa [ψ,capped,hnu] using hc
      · simp [hl]

#print axioms compression

end Agent68.TerminalCompression
