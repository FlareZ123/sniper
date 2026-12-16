import Quintic66Base

namespace Quintic66

-- A list of vertex numbers represents a subset in the canonical input order.
def cliques (adj : Nat → Nat → Bool) : List Nat → List (List Nat)
  | [] => [[]]
  | u::us =>
    let L := cliques adj us
    L ++ (L.filter (fun C => C.all (adj u))).map (fun C => u::C)

theorem mem_cliques (adj : Nat → Nat → Bool) (C V : List Nat) :
    C ∈ cliques adj V ↔ C.Sublist V ∧ C.Pairwise (fun u v => adj u v = true) := by
  induction V generalizing C with
  | nil => cases C <;> simp [cliques]
  | cons u us ih =>
    simp only [cliques,List.mem_append,List.mem_map,List.mem_filter,List.all_eq_true]
    constructor
    · intro h
      rcases h with h | ⟨S,⟨hs,ha⟩,rfl⟩
      · exact ⟨(ih C).mp h |>.1.cons u, (ih C).mp h |>.2⟩
      · have hh := (ih S).mp hs
        exact ⟨hh.1.cons_cons u,List.pairwise_cons.mpr ⟨ha,hh.2⟩⟩
    · rintro ⟨hsub,hpair⟩
      rcases List.sublist_cons_iff.mp hsub with h | ⟨S,rfl,hs⟩
      · exact Or.inl ((ih C).mpr ⟨h,hpair⟩)
      · have hh := List.pairwise_cons.mp hpair
        exact Or.inr ⟨S,⟨(ih S).mpr ⟨hs,hh.2⟩,hh.1⟩,rfl⟩

theorem nodup_map_cons (u : Nat) (L : List (List Nat)) (h : L.Nodup) :
    (L.map (fun C => u::C)).Nodup := by
  induction L with
  | nil => simp
  | cons C L ih =>
    rcases List.nodup_cons.mp h with ⟨hn,hL⟩
    apply List.nodup_cons.mpr
    constructor
    · intro hm
      rcases List.mem_map.mp hm with ⟨S,hs,eq⟩
      exact hn ((List.cons.inj eq).2 ▸ hs)
    · exact ih hL

theorem cliques_nodup (adj : Nat → Nat → Bool) (V : List Nat) (hV : V.Nodup) :
    (cliques adj V).Nodup := by
  induction V with
  | nil => simp [cliques]
  | cons u us ih =>
    rcases List.nodup_cons.mp hV with ⟨hu,hus⟩
    have hL := ih hus
    simp only [cliques]
    apply List.nodup_append.mpr
    refine ⟨hL,nodup_map_cons u _ (List.Nodup.sublist List.filter_sublist hL),?_⟩
    intro C hc D hd eq
    rcases List.mem_map.mp hd with ⟨S,_,rfl⟩
    have hsub := (mem_cliques adj C us).mp hc |>.1
    have hm : u ∈ C := by rw [eq]; simp
    exact hu (hsub.subset hm)

-- Complement H: K5 (0..4), K5,5 (5..9 and 10..14), cross-neighbors 0 and 1.
def side (u : Nat) : Nat := if u < 5 then 0 else if u < 10 then 1 else 2

def H (u v : Nat) : Bool :=
  decide (u ≠ v ∧ ((side u = 0 ∧ side v = 0) ∨
    (side u = 1 ∧ side v = 2) ∨ (side u = 2 ∧ side v = 1) ∨
    (side u = 1 ∧ v = 0) ∨ (u = 0 ∧ side v = 1) ∨
    (side u = 2 ∧ v = 1) ∨ (u = 1 ∧ side v = 2)))

def G (u v : Nat) : Bool := decide (u ≠ v) && !H u v

theorem H_symm (u v : Nat) : H u v = H v u := by
  unfold H
  by_cases h : u = v <;> simp [h,eq_comm, and_comm, or_comm, or_left_comm]

theorem H_loopless (u : Nat) : H u u = false := by simp [H]

theorem G_symm (u v : Nat) : G u v = G v u := by
  unfold G
  rw [H_symm u v]
  simp [eq_comm]

theorem G_loopless (u : Nat) : G u u = false := by simp [G]

def independentCount (adj : Nat → Nat → Bool) (n k : Nat) : Nat :=
  (cliques (fun u v => decide (u ≠ v) && !adj u v) (List.range n)).countP (fun S => S.length == k)

-- On distinct vertices, the graph G's nonedges are exactly H's edges.
theorem complement_twice (u v : Nat) : (decide (u ≠ v) && !G u v) = H u v := by
  by_cases h : u = v
  · subst v; simp [H,G]
  · simp [G,h]

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem witness_counts : (List.range 16).map (independentCount G 15) =
    [1,15,45,10,5,1,0,0,0,0,0,0,0,0,0,0] := by decide

theorem special_negative (n : Nat) (p : Coeff) (h : Special n p) : F n p.a p.b p.c p.d < 0 := by
  rcases h with ⟨rfl,al,ah,bl,cl,dl⟩
  rw [bl,cl,dl]
  have he : p.a = 41 ∨ p.a = 42 ∨ p.a = 43 ∨ p.a = 44 ∨ p.a = 45 := by omega
  rcases he with h | h | h | h | h <;> rw [h] <;> decide

#print axioms mem_cliques
#print axioms cliques_nodup
#print axioms H_symm
#print axioms G_symm
#print axioms complement_twice
#print axioms witness_counts
#print axioms special_negative
end Quintic66
