import Std

namespace GroupedTwoCost26

structure Item where
  score : Nat
  aCost : Nat
  cCost : Nat
  deriving DecidableEq, Repr

def zeroItem : Item := ⟨0, 0, 0⟩

-- A choice vector picks exactly one option, including the zero option,
-- from each disjoint incompatibility group.
inductive Legal : List (List Item) → List Item → Prop where
  | nil : Legal [] []
  | cons {g gs x xs} : x ∈ zeroItem :: g → Legal gs xs → Legal (g :: gs) (x :: xs)

def score : List Item → Nat
  | [] => 0
  | x :: xs => x.score + score xs

def costA : List Item → Nat
  | [] => 0
  | x :: xs => x.aCost + costA xs

def costC : List Item → Nat
  | [] => 0
  | x :: xs => x.cCost + costC xs

-- The exact saturated dynamic program, written in the opposite group
-- order to the array implementation. b is a capacity, not an exact cost.
-- Each recursive state represents a score threshold and a budget.
def bound : List (List Item) → Nat → Nat → Nat → Nat
  | [], s, _, e => if s = 0 then 0 else e+1
  | g :: gs, s, b, e =>
    ((zeroItem :: g).map fun x =>
      if x.aCost ≤ b then min (e+1) (x.cCost + bound gs (s-x.score) (b-x.aCost) e)
      else e+1).foldr min (e+1)

theorem fold_min_le_of_mem (l : List Nat) (z x : Nat) (h : x ∈ l) :
    l.foldr min z ≤ x := by
  induction l with
  | nil => simp at h
  | cons a l ih =>
    simp only [List.mem_cons] at h
    simp only [List.foldr_cons]
    rcases h with rfl | h
    · exact Nat.min_le_left _ _
    · exact Nat.le_trans (Nat.min_le_right _ _) (ih h)

theorem fold_min_le_init (l : List Nat) (z : Nat) : l.foldr min z ≤ z := by
  induction l with
  | nil => simp
  | cons a l ih => exact Nat.le_trans (Nat.min_le_right _ _) ih

theorem fold_min_mem_or_init (l : List Nat) (z : Nat) :
    l.foldr min z ∈ l ∨ l.foldr min z = z := by
  induction l with
  | nil => exact Or.inr rfl
  | cons a l ih =>
    simp only [List.foldr_cons]
    by_cases h : a ≤ l.foldr min z
    · rw [Nat.min_eq_left h]
      exact Or.inl (List.mem_cons_self)
    · rw [Nat.min_eq_right (by omega)]
      rcases ih with h' | h'
      · exact Or.inl (List.mem_cons_of_mem _ h')
      · exact Or.inr h'

theorem bound_le_saturation (gs : List (List Item)) (s b e : Nat) :
    bound gs s b e ≤ e+1 := by
  cases gs with
  | nil => simp [bound]; split <;> omega
  | cons g gs => exact fold_min_le_init _ _

-- Soundness of every terminal exclusion: for every legal extension, the
-- table entry is at most the actual C-cost if its score and A-budget fit.
theorem bound_le_cost {gs : List (List Item)} {xs : List Item}
    (h : Legal gs xs) (s b e : Nat) (hs : s ≤ score xs)
    (ha : costA xs ≤ b) : bound gs s b e ≤ costC xs := by
  induction h generalizing s b with
  | nil =>
    simp only [score, Nat.le_zero] at hs
    simp [bound, hs, costC]
  | @cons g gs x xs hx ht ih =>
    simp only [score] at hs
    simp only [costA] at ha
    have hb : x.aCost ≤ b := by omega
    have htailS : s-x.score ≤ score xs := by omega
    have htailA : costA xs ≤ b-x.aCost := by omega
    have htail := ih (s-x.score) (b-x.aCost) htailS htailA
    simp only [bound, costC]
    let val := min (e+1) (x.cCost + bound gs (s-x.score) (b-x.aCost) e)
    have hm : val ∈ (zeroItem :: g).map (fun y =>
      if y.aCost ≤ b then min (e+1) (y.cCost + bound gs (s-y.score) (b-y.aCost) e)
      else e+1) := by
      apply List.mem_map.mpr
      exact ⟨x, hx, by simp [val, hb]⟩
    apply Nat.le_trans (fold_min_le_of_mem _ _ _ hm)
    exact Nat.le_trans (Nat.min_le_right _ _) (by omega)

theorem exclusion {gs : List (List Item)} {s b e : Nat}
    (h : e < bound gs s b e) :
    ¬ ∃ xs, Legal gs xs ∧ s ≤ score xs ∧ costA xs ≤ b ∧ costC xs ≤ e := by
  rintro ⟨xs, hl, hs, ha, hc⟩
  have := bound_le_cost hl s b e hs ha
  omega

-- Completeness below saturation: whenever the DP says the target is
-- attainable within budget, an actual legal choice realizes its cost.
theorem witness_of_bound (gs : List (List Item)) (s b e : Nat)
    (h : bound gs s b e ≤ e) :
    ∃ xs, Legal gs xs ∧ s ≤ score xs ∧ costA xs ≤ b ∧
          costC xs = bound gs s b e := by
  induction gs generalizing s b with
  | nil =>
    have hs : s = 0 := by
      by_cases hn : s = 0
      · exact hn
      · simp [bound, hn] at h; omega
    exact ⟨[], Legal.nil, by simp [score, hs], by simp [costA], by simp [costC, bound, hs]⟩
  | cons g gs ih =>
    let vals := (zeroItem :: g).map (fun x =>
      if x.aCost ≤ b then min (e+1) (x.cCost + bound gs (s-x.score) (b-x.aCost) e)
      else e+1)
    have heq : bound (g :: gs) s b e = vals.foldr min (e+1) := rfl
    have hm : bound (g :: gs) s b e ∈ vals := by
      rw [heq]
      rcases fold_min_mem_or_init vals (e+1) with hm | hz
      · exact hm
      · rw [heq, hz] at h; omega
    obtain ⟨x, hx, he⟩ := List.mem_map.mp hm
    have hb : x.aCost ≤ b := by
      by_cases hn : x.aCost ≤ b
      · exact hn
      · simp [hn] at he
        omega
    rw [if_pos hb] at he
    have hval : x.cCost + bound gs (s-x.score) (b-x.aCost) e ≤ e := by
      by_cases hn : x.cCost + bound gs (s-x.score) (b-x.aCost) e ≤ e
      · exact hn
      · have hm' : min (e+1) (x.cCost + bound gs (s-x.score) (b-x.aCost) e) = e+1 :=
          Nat.min_eq_left (by omega)
        rw [hm'] at he
        omega
    have ht : bound gs (s-x.score) (b-x.aCost) e ≤ e := by omega
    obtain ⟨xs, hl, hs, ha, hc⟩ := ih (s-x.score) (b-x.aCost) ht
    have he' : min (e+1) (x.cCost + bound gs (s-x.score) (b-x.aCost) e) =
        x.cCost + bound gs (s-x.score) (b-x.aCost) e := Nat.min_eq_right (by omega)
    rw [he'] at he
    refine ⟨x::xs, Legal.cons hx hl, ?_, ?_, ?_⟩
    · simp only [score]; omega
    · simp only [costA]; omega
    · simp only [costC]; omega

-- Integer coefficient coarsening is a relaxation, never a new assumption.
theorem floor_sum_le (as : List Nat) (q : Nat) (hq : 0 < q) :
    (as.map fun a => a / q).sum ≤ as.sum / q := by
  induction as with
  | nil => simp
  | cons a as ih =>
    simp only [List.map_cons, List.sum_cons]
    have h₁ : a / q * q ≤ a := Nat.div_mul_le_self _ _
    have h₂ : as.sum / q * q ≤ as.sum := Nat.div_mul_le_self _ _
    apply (Nat.le_div_iff_mul_le hq).2
    rw [Nat.add_mul]
    have h₃ : (List.map (fun a => a / q) as).sum * q ≤ as.sum / q * q :=
      Nat.mul_le_mul_right q ih
    omega

theorem floor_row {as : List Nat} {b q : Nat} (hq : 0 < q) (h : as.sum ≤ b) :
    (as.map fun a => a / q).sum ≤ b / q :=
  Nat.le_trans (floor_sum_le as q hq) (Nat.div_le_div_right h)

-- Grouped exact dual uses a maximum per group, not a separate max per
-- Boolean variable. The zero option is represented by 0.
def groupedLoss (ps : List (Int × Int)) : Int := (ps.map fun p => p.1-p.2).sum

theorem group_loss_nonneg (ps : List (Int × Int))
    (h : ∀ p ∈ ps, p.2 ≤ p.1) : 0 ≤ groupedLoss ps := by
  induction ps with
  | nil => simp [groupedLoss]
  | cons p ps ih =>
    have hp := h p (List.mem_cons_self)
    have ht := ih (fun q hq => h q (List.mem_cons_of_mem _ hq))
    simp only [groupedLoss, List.map_cons, List.sum_cons] at *
    omega

theorem grouped_dual_loss (ps : List (Int × Int)) (delta : Int)
    (h : ∀ p ∈ ps, p.2 ≤ p.1) (hbudget : groupedLoss ps ≤ delta)
    (p : Int × Int) (hp : p ∈ ps) : p.1-p.2 ≤ delta := by
  induction ps generalizing delta with
  | nil => simp at hp
  | cons q qs ih =>
    have hq := h q (List.mem_cons_self)
    have htail : ∀ a ∈ qs, a.2 ≤ a.1 := fun a ha => h a (List.mem_cons_of_mem _ ha)
    have hn := group_loss_nonneg qs htail
    simp only [List.mem_cons] at hp
    have hb : q.1-q.2 + groupedLoss qs ≤ delta := by
      simpa [groupedLoss] using hbudget
    rcases hp with rfl | hp
    · omega
    · exact ih delta htail (by omega) hp

#print axioms fold_min_le_of_mem
#print axioms bound_le_cost
#print axioms exclusion
#print axioms witness_of_bound
#print axioms floor_sum_le
#print axioms floor_row
#print axioms grouped_dual_loss
end GroupedTwoCost26
