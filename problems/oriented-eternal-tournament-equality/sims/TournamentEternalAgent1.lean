import Std

namespace TournamentEternal

def vertices (n : Nat) := List.range n
def guards (n s : Nat) := (vertices n).filter (fun v => s.testBit v)
def valid (n g s : Nat) : Bool := decide (s < 2^n) && ((guards n s).length == g)
def move (s v u : Nat) := (s ^^^ (1 <<< v)) ||| (1 <<< u)
def stepOK (n : Nat) (arc : Nat → Nat → Bool) (accept : Nat → Bool) (s : Nat) : Bool :=
  (vertices n).all fun u => s.testBit u || (guards n s).any (fun v => arc v u && accept (move s v u))
def stateList (n g : Nat) := (List.range (2^n)).filter (valid n g)
def prune (n : Nat) (arc : Nat → Nat → Bool) (L : List Nat) := L.filter (stepOK n arc L.contains)
def round (n g : Nat) (arc : Nat → Nat → Bool) : Nat → List Nat
| 0 => stateList n g
| t+1 => prune n arc (round n g arc t)

/-- A winning family is nonempty, consists of valid states and admits a legal response
    to every unoccupied vertex that stays in the family. -/
def Stable (n g : Nat) (arc : Nat → Nat → Bool) (F : Nat → Prop) : Prop :=
  (∃ s, F s) ∧ (∀ s, F s → valid n g s = true) ∧
  (∀ s, F s → ∀ u, u < n → s.testBit u = false →
    ∃ v, v < n ∧ s.testBit v = true ∧ arc v u = true ∧ F (move s v u))

theorem stable_in_round (n g : Nat) (arc : Nat → Nat → Bool) (F : Nat → Prop)
    (h : Stable n g arc F) (t s : Nat) (hs : F s) : s ∈ round n g arc t := by
  induction t generalizing s with
  | zero =>
    simp only [round, stateList, List.mem_filter, List.mem_range]
    have hv := h.2.1 s hs
    simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at hv
    exact ⟨hv.1, h.2.1 s hs⟩
  | succ t ih =>
    simp only [round, prune, List.mem_filter]
    refine ⟨ih s hs, ?_⟩
    simp only [stepOK, List.all_eq_true, vertices, List.mem_range]
    intro u hu
    cases hb : s.testBit u with
    | true => simp
    | false =>
      obtain ⟨v,hv,hsv,ha,hm⟩ := h.2.2 s hs u hu hb
      simp only [Bool.false_or, List.any_eq_true]
      refine ⟨v, ?_, ?_⟩
      · simp [guards, vertices, hv, hsv]
      · simp only [Bool.and_eq_true, List.contains_iff_mem]
        exact ⟨ha, ih _ hm⟩

theorem empty_round_no_stable (n g : Nat) (arc : Nat → Nat → Bool) (t : Nat)
    (he : round n g arc t = []) : ¬ ∃ F, Stable n g arc F := by
  rintro ⟨F,hF⟩
  obtain ⟨s,hs⟩ := hF.1
  have hm := stable_in_round n g arc F hF t s hs
  rw [he] at hm
  exact List.not_mem_nil hm

theorem fixed_round_stable (n g : Nat) (arc : Nat → Nat → Bool) (t : Nat)
    (hne : round n g arc t ≠ []) (hfix : round n g arc (t+1) = round n g arc t) :
    ∃ F, Stable n g arc F := by
  let L := round n g arc t
  have valid_of_mem : ∀ t s, s ∈ round n g arc t → valid n g s = true := by
    intro t
    induction t with
    | zero => simp [round, stateList]
    | succ t ih =>
      intro s hs
      simp only [round, prune, List.mem_filter] at hs
      exact ih s hs.1
  refine ⟨fun s => s ∈ L, ?_, ?_, ?_⟩
  · cases h : L with
    | nil => exact False.elim (hne h)
    | cons s ss => exact ⟨s, by simp⟩
  · intro s hs
    exact valid_of_mem t s hs
  · intro s hs u hu hb
    have hm : s ∈ round n g arc (t+1) := by rw [hfix]; exact hs
    simp only [round, prune, List.mem_filter] at hm
    have ha := hm.2
    simp only [stepOK, List.all_eq_true, vertices, List.mem_range] at ha
    specialize ha u hu
    simp only [hb, Bool.false_or, List.any_eq_true] at ha
    obtain ⟨v,hv,hva⟩ := ha
    simp only [guards, vertices, List.mem_filter, List.mem_range] at hv
    simp only [Bool.and_eq_true, List.contains_iff_mem] at hva
    exact ⟨v,hv.1,hv.2,hva.1,hva.2⟩

def paley7 (v u : Nat) : Bool := ([1,2,4] : List Nat).contains ((u+7-v)%7)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
 theorem paley7_three_fixed : round 7 3 paley7 2 = round 7 3 paley7 1 ∧ round 7 3 paley7 1 ≠ [] := by decide

theorem paley7_three_stable : ∃ F, Stable 7 3 paley7 F :=
  fixed_round_stable 7 3 paley7 1 paley7_three_fixed.2 paley7_three_fixed.1

#print axioms stable_in_round
#print axioms empty_round_no_stable
#print axioms fixed_round_stable
#print axioms paley7_three_stable
end TournamentEternal
