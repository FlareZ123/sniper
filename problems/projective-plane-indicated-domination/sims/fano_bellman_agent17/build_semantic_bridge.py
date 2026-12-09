from pathlib import Path
p=Path('fano_audit/FanoGameSemanticsAgent17.lean')
s='''import FanoBellmanCertificateAgent17
set_option maxRecDepth 200000
set_option maxHeartbeats 0
set_option Elab.async false

namespace FanoGameCertificateAgent17

/- This companion imports every frozen Bellman chunk; it does not reprove them. -/
theorem row_of_chunk (a k : Nat) (hk : k < 128)
    (h : checkChunk a 128 = true) : value (a+k) = bellman (a+k) := by
  have hh := List.all_eq_true.mp h k (List.mem_range.mpr hk)
  simpa [checkRow] using hh

theorem certified_bellman (u : Nat) (hu : u < 16384) : value u = bellman u := by
'''
def tree(lo,hi,indent):
    if hi-lo==1:
        a=128*lo
        return indent+f'have h := row_of_chunk {a} (u-{a}) (by omega) chunk_{lo:03d}\n'+indent+f'have he : {a} + (u-{a}) = u := by omega\n'+indent+'simpa only [he] using h\n'
    mid=(lo+hi)//2
    return indent+f'by_cases h{mid} : u < {128*mid}\n'+indent+'·\n'+tree(lo,mid,indent+'  ')+indent+'·\n'+tree(mid,hi,indent+'  ')
s+=tree(0,128,'  ')
s+='''
-- Only the inexpensive table-range bound is newly evaluated; no Bellman row is rerun.
theorem values_below_cap_check :
    (List.range 16384).all (fun u => decide (value u < 14)) = true := by
  decide +kernel

theorem values_below_cap (u : Nat) (hu : u < 16384) : value u < 14 := by
  have h := List.all_eq_true.mp values_below_cap_check u (List.mem_range.mpr hu)
  simpa using h

def clearVertex (u k : Nat) : Nat := if hasBit u k then u - (1 <<< k) else u

theorem clearVertex_le (u k : Nat) : clearVertex u k ≤ u := by
  unfold clearVertex
  split
  · exact Nat.sub_le _ _
  · exact Nat.le_refl _

theorem clearVertex_lt (u k : Nat) (h : hasBit u k = true) : clearVertex u k < u := by
  have hu : 0 < u := by
    have hn : u ≠ 0 := by
      intro hz
      simp [hz, hasBit] at h
    omega
  have hk : 0 < (1 : Nat) <<< k := Nat.shiftLeft_pos_iff.mpr (by decide)
  simpa [clearVertex, h] using Nat.sub_lt hu hk

theorem clearList_le (xs : List Nat) (u : Nat) : xs.foldl clearVertex u ≤ u := by
  induction xs generalizing u with
  | nil => simp
  | cons k xs ih =>
    exact Nat.le_trans (ih (clearVertex u k)) (clearVertex_le u k)

theorem clearList_lt (xs : List Nat) (u i : Nat)
    (hi : i ∈ xs) (hb : hasBit u i = true) : xs.foldl clearVertex u < u := by
  induction xs generalizing u with
  | nil => simp at hi
  | cons k xs ih =>
    simp only [List.mem_cons] at hi
    simp only [List.foldl_cons]
    by_cases hc : hasBit u k = true
    · exact Nat.lt_of_le_of_lt (clearList_le xs (clearVertex u k)) (clearVertex_lt u k hc)
    · have he : clearVertex u k = u := by simp [clearVertex, hc]
      rw [he]
      rcases hi with hi | hi
      · subst k; contradiction
      · exact ih u hi hb

-- A small finite symmetry fact for the fourteen neighborhoods, not a state enumeration.
theorem reply_symmetry_check :
    (List.range 14).all (fun i => (replies i).all (fun j => (replies j).contains i)) = true := by
  decide +kernel

theorem reply_symmetric (i j : Nat) (hi : i < 14) (hj : j ∈ replies i) : i ∈ replies j := by
  have h := List.all_eq_true.mp reply_symmetry_check i (List.mem_range.mpr hi)
  have h' := List.all_eq_true.mp h j hj
  simpa using h'

theorem legal_child_lt (u i j : Nat) (hi : i < 14)
    (hb : hasBit u i = true) (hj : j ∈ replies i) : child u j < u := by
  exact clearList_lt (replies j) u i (reply_symmetric i j hi hj) hb

def legalIndications (u : Nat) : List Nat := (List.range 14).filter (hasBit u)
def replyScore (f : Nat → Nat) (u i : Nat) : Nat :=
  (replies i).foldl (fun m j => max m (f (child u j))) 0

def moveScores (f : Nat → Nat) (u : Nat) : List Nat :=
  (legalIndications u).map (fun i => 1 + replyScore f u i)

theorem fold_congr_on {α β : Type} (xs : List α) (f g : β → α → β)
    (h : ∀ x ∈ xs, ∀ b, f b x = g b x) (b : β) : xs.foldl f b = xs.foldl g b := by
  induction xs generalizing b with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.foldl_cons]
    rw [h x (by simp) b]
    apply ih
    intro y hy b
    exact h y (by simp [hy]) b

theorem moveScores_congr (f g : Nat → Nat) (u : Nat)
    (h : ∀ i ∈ legalIndications u, ∀ j ∈ replies i, f (child u j) = g (child u j)) :
    moveScores f u = moveScores g u := by
  apply List.map_congr_left
  intro i hi
  congr 1
  apply fold_congr_on
  intro j hj m
  rw [h i hi j hj]

theorem bellman_as_scores (u : Nat) :
    bellman u = if u = 0 then 0 else (moveScores value u).foldl min 14 := by
  simp [bellman, moveScores, legalIndications, replyScore, replyMaximum,
    List.foldl_map, List.foldl_filter]

theorem fold_min_bridge (xs : List Nat) (a b : Nat) :
    xs.foldl min (min a b) = min a (xs.foldl min b) := by
  induction xs generalizing b with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.foldl_cons]
    rw [Nat.min_assoc]
    exact ih (min b x)

theorem actual_min_of_below_cap (xs : List Nat) (h : xs.foldl min 14 < 14) :
    xs.min?.getD 0 = xs.foldl min 14 := by
  cases xs with
  | nil => simp at h
  | cons x xs =>
    simp only [List.min?_cons', Option.getD_some, List.foldl_cons]
    have he := fold_min_bridge xs 14 x
    simp only [List.foldl_cons] at h
    rw [he] at h ⊢
    omega

/-- Literal minimum over legal indications and maximum over all legal closed-neighborhood
replies, using well-founded recursion on the numeric undominated mask. The guard supplies
Lean's termination proof; legal_child_lt proves that no legal move ever takes its fallback. -/
def gameValue (u : Nat) : Nat :=
  if u = 0 then 0 else
    (moveScores (fun w => if _h : w < u then gameValue w else 0) u).min?.getD 0
termination_by u

theorem gameValue_recursion (u : Nat) :
    gameValue u = if u = 0 then 0 else (moveScores gameValue u).min?.getD 0 := by
  rw [gameValue.eq_def]
  congr 1
  apply congrArg (fun xs : List Nat => xs.min?.getD 0)
  apply moveScores_congr
  intro i hi j hj
  have hh := List.mem_filter.mp hi
  have hc := legal_child_lt u i j (List.mem_range.mp hh.1) hh.2 hj
  simp [hc]

theorem gameValue_eq_certified (u : Nat) (hu : u < 16384) : gameValue u = value u := by
  induction u using Nat.strongRecOn with
  | ind u ih =>
    by_cases hz : u = 0
    · subst u
      simpa [gameValue] using empty_value.symm
    · rw [gameValue_recursion, ite_eq_right hz]
      have hs : moveScores gameValue u = moveScores value u := by
        apply moveScores_congr
        intro i hi j hj
        have hh := List.mem_filter.mp hi
        have hc := legal_child_lt u i j (List.mem_range.mp hh.1) hh.2 hj
        exact ih (child u j) hc (by omega)
      rw [hs]
      have hr := certified_bellman u hu
      rw [bellman_as_scores, ite_eq_right hz] at hr
      have hb : (moveScores value u).foldl min 14 < 14 := by
        rw [←hr]
        exact values_below_cap u hu
      rw [actual_min_of_below_cap _ hb, ←hr]

/-- The ordinary (uncapped) legal-game minimax equation on valid masks. -/
def LegalMinimax (f : Nat → Nat) : Prop :=
  ∀ u, u < 16384 →
    f u = if u = 0 then 0 else (moveScores f u).min?.getD 0

theorem gameValue_is_legalMinimax : LegalMinimax gameValue := by
  intro u _hu
  exact gameValue_recursion u

theorem legalMinimax_unique (f : Nat → Nat) (hf : LegalMinimax f)
    (u : Nat) (hu : u < 16384) : f u = gameValue u := by
  induction u using Nat.strongRecOn with
  | ind u ih =>
    rw [hf u hu, gameValue_recursion u]
    by_cases hz : u = 0
    · simp only [hz, ite_true]
    · simp only [ite_eq_right hz]
      apply congrArg (fun xs : List Nat => xs.min?.getD 0)
      apply moveScores_congr
      intro i hi j hj
      have hh := List.mem_filter.mp hi
      have hc := legal_child_lt u i j (List.mem_range.mp hh.1) hh.2 hj
      exact ih (child u j) hc (by omega)

theorem legalIndications_nonempty (u : Nat) (hu : u < 16384) (hne : u ≠ 0) :
    legalIndications u ≠ [] := by
  intro he
  have hr := certified_bellman u hu
  rw [bellman_as_scores, ite_eq_right hne] at hr
  have hv : value u = 14 := by simpa [moveScores, he] using hr
  have hb := values_below_cap u hu
  omega

theorem reply_self_check :
    (List.range 14).all (fun i => (replies i).contains i) = true := by
  decide +kernel

theorem reply_self (i : Nat) (hi : i < 14) : i ∈ replies i := by
  have h := List.all_eq_true.mp reply_self_check i (List.mem_range.mpr hi)
  simpa using h

theorem actual_full_game_value : gameValue 16383 = 8 := by
  rw [gameValue_eq_certified 16383 (by decide), full_value]

#print axioms legal_child_lt
#print axioms certified_bellman
#print axioms gameValue_recursion
#print axioms gameValue_eq_certified
#print axioms values_below_cap_check
#print axioms legalMinimax_unique
#print axioms legalIndications_nonempty
#print axioms actual_full_game_value
end FanoGameCertificateAgent17
'''
p.write_text(s)
