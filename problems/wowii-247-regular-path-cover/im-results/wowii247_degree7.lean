import Std

namespace Wowii247

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def block (v : Fin 58) : Nat := if v.val < 2 then 0 else (v.val - 2) / 8 + 1
def slot (v : Fin 58) : Nat := (v.val - 2) % 8

def adj (u v : Fin 58) : Bool :=
  if u == v then false
  else if block u == 0 then block v != 0 && slot v == u.val
  else if block v == 0 then slot u == v.val
  else block u == block v && !(slot u + slot v == 1)

def vertices : List (Fin 58) := List.ofFn id

def selected : List (Fin 58) := [0,1,2,11,18,26,34,42,50]

theorem adj_symm : ∀ u v : Fin 58, adj u v = adj v u := by decide

theorem adj_irrefl : ∀ u : Fin 58, adj u u = false := by decide

theorem degree_seven : ∀ u : Fin 58, vertices.countP (adj u) = 7 := by decide

theorem total_domination : ∀ u : Fin 58, selected.any (adj u) = true := by decide

theorem selected_size : selected.length = 9 := by decide

theorem crossing : ∀ u v : Fin 58, adj u v = true → block u = 0 ∨ block v = 0 ∨ block u = block v := by decide

def repsFrom (prev : Nat) : List Nat → List Nat
| [] => []
| a :: l => if a = 0 ∨ a = prev then repsFrom a l else a :: repsFrom a l

def goodFrom (prev : Nat) : List Nat → Prop
| [] => True
| a :: l => (prev = 0 ∨ a = 0 ∨ prev = a) ∧ goodFrom a l

theorem reps_cover (l : List Nat) (prev x : Nat) (hx : x ∈ l) (hn : x ≠ 0) (hp : x ≠ prev) : x ∈ repsFrom prev l := by
  induction l generalizing prev with
  | nil => simp at hx
  | cons a l ih =>
    by_cases h : x = a
    · subst a
      simp [repsFrom, hn, hp]
    · have htail : x ∈ l := by simpa [h] using hx
      have hh := ih a htail h
      by_cases ha : a = 0 ∨ a = prev
      · simpa [repsFrom, ha] using hh
      · simp [repsFrom, ha, hh]

theorem reps_bound (l : List Nat) (prev : Nat) (hg : goodFrom prev l) :
    (repsFrom prev l).length ≤ l.count 0 + (if prev = 0 then 1 else 0) := by
  induction l generalizing prev with
  | nil => simp [repsFrom]
  | cons a l ih =>
    have h := ih a (show goodFrom a l from hg.2)
    by_cases ha : a = 0
    · subst a
      simp [repsFrom] at h ⊢
      omega
    · by_cases hp : prev = 0
      · subst prev
        simp [repsFrom, ha] at h ⊢
        omega
      · have heq : prev = a := by rcases hg.1 with h1 | h2 | h3; contradiction; contradiction; exact h3
        subst prev
        simp [repsFrom, ha] at h ⊢
        omega

def validFrom (prev : Option (Fin 58)) : List (Fin 58) → Prop
| [] => True
| a :: l => (match prev with | none => True | some p => adj p a = true) ∧ validFrom (some a) l

def validBool (prev : Option (Fin 58)) : List (Fin 58) → Bool
| [] => true
| a :: l => (match prev with | none => true | some p => adj p a) && validBool (some a) l

theorem valid_bool (prev : Option (Fin 58)) (l : List (Fin 58)) (h : validBool prev l = true) : validFrom prev l := by
  induction l generalizing prev with
  | nil => trivial
  | cons a l ih =>
    cases prev <;> simp [validBool, validFrom] at h ⊢
    · exact ih (some a) h
    · exact ⟨h.1, ih (some a) h.2⟩

def labelOf : Option (Fin 58) → Nat
| none => 0
| some a => block a

theorem valid_good (l : List (Fin 58)) (prev : Option (Fin 58)) (h : validFrom prev l) :
  goodFrom (labelOf prev) (l.map block) := by
  induction l generalizing prev with
  | nil => trivial
  | cons a l ih =>
    refine And.intro ?_ (ih (some a) h.2)
    cases prev with
    | none => exact Or.inl rfl
    | some p => exact crossing p a h.1

def allReps (P : List (List (Fin 58))) : List Nat :=
  P.flatMap (fun p => repsFrom 0 (p.map block))

theorem allReps_cover (P : List (List (Fin 58))) (v : Fin 58) (hv : v ∈ P.flatten) (hn : block v ≠ 0) :
    block v ∈ allReps P := by
  obtain ⟨p,hp,hvp⟩ := List.mem_flatten.mp hv
  apply List.mem_flatMap.mpr
  refine ⟨p,hp,reps_cover (p.map block) 0 (block v) ?_ hn hn⟩
  exact List.mem_map.mpr ⟨v,hvp,rfl⟩

theorem allReps_bound (P : List (List (Fin 58))) (h : ∀ p ∈ P, validFrom none p) :
    (allReps P).length ≤ (P.flatten.map block).count 0 + P.length := by
  induction P with
  | nil => simp [allReps]
  | cons p P ih =>
    have hb := reps_bound (p.map block) 0 (valid_good p none (h p (by simp)))
    have hi := ih (fun q hq => h q (by simp [hq]))
    simp [allReps, List.map_append, List.count_append] at *
    omega

theorem separators (L : List (Fin 58)) (h : L.Nodup) : (L.map block).count 0 ≤ 2 := by
  rw [List.count_eq_countP, List.countP_map, List.countP_eq_length_filter]
  have hf : (L.filter ((fun x => x == 0) ∘ block)).Nodup := List.Pairwise.filter _ h
  have hsub : L.filter ((fun x => x == 0) ∘ block) ⊆ ([0,1] : List (Fin 58)) := by
    intro v hv
    have hv0 := (List.mem_filter.mp hv).2
    have hv' : (block v == 0) = true := hv0
    have hfin : ∀ w : Fin 58, (block w == 0) = true → w ∈ ([0,1] : List (Fin 58)) := by decide
    exact hfin v hv'
  exact hf.length_le_of_subset hsub

theorem path_cover_lower (P : List (List (Fin 58)))
    (hn : P.flatten.Nodup)
    (hc : ∀ v : Fin 58, v ∈ P.flatten)
    (hp : ∀ p ∈ P, validFrom none p) :
    5 ≤ P.length := by
  have hsub : [1,2,3,4,5,6,7] ⊆ allReps P := by
    intro x hx
    have hfin : ∀ y : Fin 8, y.val ∈ [1,2,3,4,5,6,7] → ∃ v : Fin 58, block v = y.val := by decide
    have hxle : x < 8 := by simp at hx; omega
    obtain ⟨v,hv⟩ := hfin ⟨x,hxle⟩ hx
    have hx0 : x ≠ 0 := by simp at hx; omega
    have hvx : block v = x := hv
    have hmem := allReps_cover P v (hc v) (by rwa [hvx])
    rwa [hvx] at hmem
  have h7 : 7 ≤ (allReps P).length := List.Nodup.length_le_of_subset (by decide : [1,2,3,4,5,6,7].Nodup) hsub
  have hb := allReps_bound P hp
  have hz := separators P.flatten hn
  omega

-- All vertices reach separator 0 along a walk of at most four edges.
def rootWalk (v : Fin 58) : List (Fin 58) :=
  if v.val = 0 then [0] else if v.val = 1 then [1,3,4,2,0]
  else if slot v = 0 then [v,0]
  else if slot v = 1 then [v,Fin.ofNat 58 (v.val+1),Fin.ofNat 58 (v.val-1),0]
  else [v,Fin.ofNat 58 (v.val - slot v),0]

theorem rootWalk_valid : ∀ v : Fin 58, validFrom none (rootWalk v) := by
  have h : ∀ v : Fin 58, validBool none (rootWalk v) = true := by decide
  intro v
  exact valid_bool none (rootWalk v) (h v)
theorem rootWalk_ends : ∀ v : Fin 58, (rootWalk v).head? = some v ∧ (rootWalk v).getLast? = some 0 := by decide

#print axioms degree_seven
#print axioms total_domination
#print axioms path_cover_lower
#print axioms rootWalk_valid
#print axioms rootWalk_ends
end Wowii247
