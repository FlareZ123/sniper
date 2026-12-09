import Std

namespace Detour27

-- The undirected graph P_12 with chords 1--7 and 3--11.
def adj : Nat → List Nat
  | 0 => [1]
  | 1 => [0,2,7]
  | 2 => [1,3]
  | 3 => [2,4,11]
  | 4 => [3,5]
  | 5 => [4,6]
  | 6 => [5,7]
  | 7 => [1,6,8]
  | 8 => [7,9]
  | 9 => [8,10]
  | 10 => [9,11]
  | 11 => [3,10]
  | _ => []

def valid : List Nat → Bool
  | [] => true
  | [_] => true
  | u::v::xs => (adj u).contains v && valid (v::xs)

def IsPath (p : List Nat) (u v : Nat) : Prop :=
  p.head? = some u ∧ p.getLast? = some v ∧ p.Nodup ∧
  p.all (fun x => decide (x < 12)) = true ∧ valid p = true

def paths : Nat → Nat → List Nat → List (List Nat)
  | 0,u,_ => [[u]]
  | k+1,u,b => [[u]] ++ (((adj u).filter (fun v => !(u::b).contains v)).flatMap
       (fun v => (paths k v (u::b)).map (fun q => u::q)))

-- Every valid, nonrepeating path disjoint from the banned list is enumerated
-- if the fuel is at least its edge length.
theorem paths_complete (t : List Nat) : ∀ k u b,
    t.length ≤ k → (u::t).Nodup →
    (∀ x ∈ u::t, x ∉ b) → valid (u::t) = true → u::t ∈ paths k u b := by
  induction t with
  | nil =>
    intro k u b _ _ _ _
    cases k <;> simp [paths]
  | cons v t ih =>
    intro k u b hl hn hd hv
    cases k with
    | zero => simp at hl
    | succ k =>
      have hn' := List.nodup_cons.mp hn
      have hv' : (adj u).contains v = true ∧ valid (v::t) = true := by
        simpa [valid] using hv
      have hf : v ∈ (adj u).filter (fun w => !(u::b).contains w) := by
        apply List.mem_filter.mpr
        constructor
        · exact List.contains_iff_mem.mp hv'.1
        · have hvu : v ≠ u := by
            intro e
            apply hn'.1
            simp [e]
          have hvb : v ∉ b := hd v (by simp)
          simp [hvu, hvb]
      have hd' : ∀ x ∈ v::t, x ∉ u::b := by
        intro x hx
        rw [List.mem_cons]
        intro h
        rcases h with e|hb
        · exact hn'.1 (e ▸ hx)
        · exact hd x (List.mem_cons.mpr (Or.inr hx)) hb
      have hi := ih k v (u::b) (by simpa using hl) hn'.2 hd' hv'.2
      rw [paths]
      apply List.mem_append.mpr
      right
      apply List.mem_flatMap.mpr
      exact ⟨v, hf, List.mem_map.mpr ⟨v::t, hi, rfl⟩⟩

-- Every simple path of the 12-vertex graph has at most 12 vertices.
theorem path_length_le {p : List Nat} {u v : Nat} (h : IsPath p u v) : p.length ≤ 12 := by
  have sub : p ⊆ List.range 12 := by
    intro x hx
    apply List.mem_range.mpr
    exact of_decide_eq_true (List.all_eq_true.mp h.2.2.2.1 x hx)
  have := h.2.2.1.length_le_of_subset sub
  simpa using this

theorem path_enumerated {p : List Nat} {u v : Nat} (h : IsPath p u v) : p ∈ paths 11 u [] := by
  have hl := path_length_le h
  cases p with
  | nil => simp [IsPath] at h
  | cons a t =>
    have he : a = u := by simpa using h.1
    subst a
    apply paths_complete t 11 u []
    · simp at hl; omega
    · exact h.2.2.1
    · simp
    · exact h.2.2.2.2

def checkPair (u v c L : Nat) : Bool :=
  (paths 11 u []).all (fun p =>
    if p.getLast? == some v then
      decide (p.length ≤ L) && (!p.contains c || decide (p.length < L))
    else true)

theorem checkPair_sound {u v c L : Nat} (hc : checkPair u v c L = true)
    {p : List Nat} (hp : IsPath p u v) :
    p.length ≤ L ∧ (c ∈ p → p.length < L) := by
  have hx := List.all_eq_true.mp hc p (path_enumerated hp)
  simp [hp.2.1] at hx
  constructor
  · exact hx.1
  · intro hm
    exact hx.2.resolve_left (fun hn => hn hm)

def IsDetour (p : List Nat) (u v : Nat) : Prop :=
  IsPath p u v ∧ ∀ q : List Nat, IsPath q u v → q.length ≤ p.length

theorem detours_avoid {u v c L : Nat} (hc : checkPair u v c L = true)
    (q : List Nat) (hq : IsPath q u v) (hl : q.length = L)
    (p : List Nat) (hp : IsDetour p u v) : c ∉ p := by
  have hh := hp.2 q hq
  rw [hl] at hh
  intro hmem
  have := (checkPair_sound hc hp.1).2 hmem
  omega

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert02 : checkPair 0 2 6 9 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert20 : checkPair 2 0 6 9 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert06 : checkPair 0 6 2 11 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert60 : checkPair 6 0 2 11 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert26 : checkPair 2 6 0 11 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cert62 : checkPair 6 2 0 11 = true := by decide

theorem avoid02 (p : List Nat) (hp : IsDetour p 0 2) : 6 ∉ p :=
  detours_avoid cert02 [0,1,7,8,9,10,11,3,2] (by unfold IsPath; decide) rfl p hp

theorem avoid20 (p : List Nat) (hp : IsDetour p 2 0) : 6 ∉ p :=
  detours_avoid cert20 [2,3,11,10,9,8,7,1,0] (by unfold IsPath; decide) rfl p hp

theorem avoid06 (p : List Nat) (hp : IsDetour p 0 6) : 2 ∉ p :=
  detours_avoid cert06 [0,1,7,8,9,10,11,3,4,5,6] (by unfold IsPath; decide) rfl p hp

theorem avoid60 (p : List Nat) (hp : IsDetour p 6 0) : 2 ∉ p :=
  detours_avoid cert60 [6,5,4,3,11,10,9,8,7,1,0] (by unfold IsPath; decide) rfl p hp

theorem avoid26 (p : List Nat) (hp : IsDetour p 2 6) : 0 ∉ p :=
  detours_avoid cert26 [2,1,7,8,9,10,11,3,4,5,6] (by unfold IsPath; decide) rfl p hp

theorem avoid62 (p : List Nat) (hp : IsDetour p 6 2) : 0 ∉ p :=
  detours_avoid cert62 [6,5,4,3,11,10,9,8,7,1,2] (by unfold IsPath; decide) rfl p hp

theorem hamilton : IsPath (List.range 12) 0 11 := by unfold IsPath; decide

theorem detour_diameter_11 : ∃ p : List Nat,
    IsPath p 0 11 ∧ p.length = 12 ∧ ∀ q u v, IsPath q u v → q.length ≤ 12 :=
  ⟨List.range 12, hamilton, rfl, fun _ _ _ h => path_length_le h⟩

theorem triple_detour_position (a b c : Nat)
    (ha : a ∈ [0,2,6]) (hb : b ∈ [0,2,6]) (hc : c ∈ [0,2,6])
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (p : List Nat) (hp : IsDetour p a b) : c ∉ p := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at ha hb hc
  rcases ha with rfl|rfl|rfl <;> rcases hb with rfl|rfl|rfl <;>
    rcases hc with rfl|rfl|rfl <;>
    first
    | contradiction
    | exact avoid02 p hp
    | exact avoid20 p hp
    | exact avoid06 p hp
    | exact avoid60 p hp
    | exact avoid26 p hp
    | exact avoid62 p hp

#print axioms triple_detour_position
#print axioms detour_diameter_11
end Detour27
