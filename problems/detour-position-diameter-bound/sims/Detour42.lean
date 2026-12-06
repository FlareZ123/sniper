import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Detour42
abbrev Graph (n : Nat) := Fin n → Fin n → Bool

/-- A tail extends a path whose last vertex is x and whose visited vertices
    are in seen. Each new vertex must be adjacent and not visited before. -/
def Tail {n : Nat} (G : Graph n) (seen : List (Fin n)) (x : Fin n) : List (Fin n) → Prop
  | [] => True
  | y::ys => y ∉ seen ∧ G x y = true ∧ Tail G (y::seen) y ys

theorem tail_avoids {n : Nat} (G : Graph n) (seen : List (Fin n)) (x : Fin n)
    (q : List (Fin n)) (h : Tail G seen x q) : ∀ z ∈ q, z ∉ seen := by
  induction q generalizing seen x with
  | nil => simp
  | cons y ys ih =>
    intro z hz
    rcases List.mem_cons.mp hz with rfl | hz
    · exact h.1
    · have he := ih (y::seen) y h.2.2 z hz
      exact fun hm => he (List.mem_cons_of_mem _ hm)

theorem tail_nodup {n : Nat} (G : Graph n) (seen : List (Fin n)) (x : Fin n)
    (q : List (Fin n)) (h : Tail G seen x q) : q.Nodup := by
  induction q generalizing seen x with
  | nil => simp
  | cons y ys ih =>
    apply List.nodup_cons.mpr
    exact ⟨fun hm => tail_avoids G (y::seen) y ys h.2.2 y hm (by simp), ih (y::seen) y h.2.2⟩

/-- Arbitrary simple path from u to v; no prescribed enumerator in the definition. -/
def Path {n : Nat} (G : Graph n) (u v : Fin n) (p : List (Fin n)) : Prop :=
  ∃ q, p = u::q ∧ Tail G [u] u q ∧ (u::q).getLast? = some v

theorem path_length {n : Nat} (G : Graph n) (u v : Fin n) (p : List (Fin n))
    (hp : Path G u v p) : p.length ≤ n := by
  obtain ⟨q,rfl,hq,_⟩ := hp
  have hn : (u::q).Nodup := List.nodup_cons.mpr
    ⟨fun hm => tail_avoids G [u] u q hq u hm (by simp), tail_nodup G [u] u q hq⟩
  have he := hn.length_le_of_subset (l₂ := List.finRange n) (fun {a} _ => List.mem_finRange a)
  simpa using he

def tails {n : Nat} (G : Graph n) : Nat → List (Fin n) → Fin n → List (List (Fin n))
  | 0, _, _ => [[]]
  | fuel+1, seen, x => [] :: ((List.finRange n).filter (fun y => !seen.contains y && G x y)).flatMap
      (fun y => (tails G fuel (y::seen) y).map (List.cons y))

theorem not_contains_iff {n : Nat} (seen : List (Fin n)) (a : Fin n) : (!seen.contains a) = true ↔ a ∉ seen := by
  constructor
  · intro h hm
    simp at h
    exact h hm
  · intro h
    cases hh : seen.contains a
    · rfl
    · exact False.elim (h (List.contains_iff_mem.mp hh))

theorem tails_iff {n : Nat} (G : Graph n) (fuel : Nat) (seen : List (Fin n)) (x : Fin n)
    (q : List (Fin n)) : q ∈ tails G fuel seen x ↔ Tail G seen x q ∧ q.length ≤ fuel := by
  induction fuel generalizing seen x q with
  | zero => cases q <;> simp [tails,Tail]
  | succ fuel ih =>
    cases q with
    | nil => simp [tails,Tail]
    | cons y ys =>
      simp only [tails,List.mem_cons,List.cons_ne_nil,false_or,List.mem_flatMap,List.mem_map,List.mem_filter,
        List.mem_finRange,true_and,Bool.and_eq_true,not_contains_iff, List.cons.injEq,
        Tail,List.length_cons,Nat.add_le_add_iff_right]
      constructor
      · rintro ⟨a,⟨ha,hG⟩,b,hb,hab⟩
        obtain ⟨rfl,rfl⟩ := hab
        exact ⟨⟨ha,hG,(ih _ _ _).mp hb |>.1⟩,(ih _ _ _).mp hb |>.2⟩
      · rintro ⟨⟨ha,hG,hT⟩,hl⟩
        exact ⟨y,⟨ha,hG⟩,ys,(ih _ _ _).mpr ⟨hT,hl⟩,rfl,rfl⟩

def paths {n : Nat} (G : Graph n) (u v : Fin n) : List (List (Fin n)) :=
  ((tails G n [u] u).map (List.cons u)).filter (fun p => p.getLast? == some v)

theorem paths_iff {n : Nat} (G : Graph n) (u v : Fin n) (p : List (Fin n)) :
    p ∈ paths G u v ↔ Path G u v p := by
  simp only [paths,List.mem_filter,List.mem_map,beq_iff_eq,Path]
  constructor
  · rintro ⟨⟨q,hq,rfl⟩,hl⟩
    exact ⟨q,rfl,(tails_iff G n [u] u q).mp hq |>.1,hl⟩
  · rintro ⟨q,rfl,hq,hl⟩
    have hb := path_length G u v (u::q) ⟨q,rfl,hq,hl⟩
    exact ⟨⟨q,(tails_iff G n [u] u q).mpr ⟨hq,by simp at hb; omega⟩,rfl⟩,hl⟩

/-- A detour is a longest arbitrary simple path between its endpoints. -/
def Detour {n : Nat} (G : Graph n) (u v : Fin n) (p : List (Fin n)) : Prop :=
  Path G u v p ∧ ∀ q, Path G u v q → q.length ≤ p.length

def Position {n : Nat} (G : Graph n) (S : List (Fin n)) : Prop :=
  ∀ u ∈ S, ∀ v ∈ S, ∀ w ∈ S, u ≠ v → u ≠ w → v ≠ w →
    ∀ p, Detour G u v p → w ∉ p

/-- Check a lower witness of length L, an exact upper bound L, and a strict
    upper bound for every path containing the third mark. Length is vertices. -/
def pairCheck {n : Nat} (G : Graph n) (u v w : Fin n) (L : Nat) : Bool :=
  let ps := paths G u v
  ps.any (fun p => p.length == L) && ps.all (fun p => p.length ≤ L) &&
    ps.all (fun p => !p.contains w || p.length < L)

theorem pair_sound {n : Nat} (G : Graph n) (u v w : Fin n) (L : Nat)
    (h : pairCheck G u v w L = true) :
    (∃ p, Detour G u v p ∧ p.length = L) ∧ (∀ p, Detour G u v p → w ∉ p) := by
  simp only [pairCheck,Bool.and_eq_true,List.any_eq_true,List.all_eq_true,beq_iff_eq,decide_eq_true_eq] at h
  obtain ⟨⟨⟨p,hp,hL⟩,hub⟩,havoid⟩ := h
  have hP : Path G u v p := (paths_iff G u v p).mp hp
  have hd : Detour G u v p := ⟨hP,fun q hq => hL ▸ hub q ((paths_iff G u v q).mpr hq)⟩
  refine ⟨⟨p,hd,hL⟩,?_⟩
  intro q hq hw
  have hbad := havoid q ((paths_iff G u v q).mpr hq.1)
  have hlt : q.length < L := by simpa [hw] using hbad
  have hge := hq.2 p hP
  omega

def pathEdge {n : Nat} (u v : Fin n) : Bool := u.val+1 == v.val || v.val+1 == u.val

def chord {n : Nat} (u v : Fin n) (a b : Nat) : Bool :=
  (u.val == a && v.val == b) || (u.val == b && v.val == a)

def G11 : Graph 11 := fun u v => pathEdge u v || chord u v 0 6 || chord u v 1 9 || chord u v 3 8

def G12 : Graph 12 := fun u v => pathEdge u v || chord u v 1 7 || chord u v 3 11

theorem simple11 : (∀ u, G11 u u = false) ∧ (∀ u v, G11 u v = G11 v u) := by decide

theorem simple12 : (∀ u, G12 u u = false) ∧ (∀ u v, G12 u v = G12 v u) := by decide

def S11 : List (Fin 11) := [2,7,10]
def S12 : List (Fin 12) := [0,2,6]

theorem check11 :
    pairCheck G11 2 7 10 10 = true ∧ pairCheck G11 7 2 10 10 = true ∧
    pairCheck G11 2 10 7 10 = true ∧ pairCheck G11 10 2 7 10 = true ∧
    pairCheck G11 7 10 2 10 = true ∧ pairCheck G11 10 7 2 10 = true := by decide

theorem check12 :
    pairCheck G12 0 2 6 9 = true ∧ pairCheck G12 2 0 6 9 = true ∧
    pairCheck G12 0 6 2 11 = true ∧ pairCheck G12 6 0 2 11 = true ∧
    pairCheck G12 2 6 0 11 = true ∧ pairCheck G12 6 2 0 11 = true := by decide

theorem position11 : Position G11 S11 := by
  intro u hu v hv w hw huv huw hvw
  simp [S11] at hu hv hw
  rcases hu with rfl | rfl | rfl <;> rcases hv with rfl | rfl | rfl <;> rcases hw with rfl | rfl | rfl <;> try contradiction
  · exact (pair_sound _ _ _ _ _ check11.1).2
  · exact (pair_sound _ _ _ _ _ check11.2.2.1).2
  · exact (pair_sound _ _ _ _ _ check11.2.1).2
  · exact (pair_sound _ _ _ _ _ check11.2.2.2.2.1).2
  · exact (pair_sound _ _ _ _ _ check11.2.2.2.1).2
  · exact (pair_sound _ _ _ _ _ check11.2.2.2.2.2).2

theorem position12 : Position G12 S12 := by
  intro u hu v hv w hw huv huw hvw
  simp [S12] at hu hv hw
  rcases hu with rfl | rfl | rfl <;> rcases hv with rfl | rfl | rfl <;> rcases hw with rfl | rfl | rfl <;> try contradiction
  · exact (pair_sound _ _ _ _ _ check12.1).2
  · exact (pair_sound _ _ _ _ _ check12.2.2.1).2
  · exact (pair_sound _ _ _ _ _ check12.2.1).2
  · exact (pair_sound _ _ _ _ _ check12.2.2.2.2.1).2
  · exact (pair_sound _ _ _ _ _ check12.2.2.2.1).2
  · exact (pair_sound _ _ _ _ _ check12.2.2.2.2.2).2

theorem hamilton11 : Path G11 0 10 (List.finRange 11) := (paths_iff _ _ _ _).mp (by decide)
theorem hamilton12 : Path G12 0 11 (List.finRange 12) := (paths_iff _ _ _ _).mp (by decide)

/-- There is a connected simple graph on n vertices with a Hamilton path and a
    detour-position set of size three. This contradicts dp <= n-D+1 = 2. -/
def Violation (n : Nat) : Prop := ∃ G : Graph n,
    (∀ u, G u u = false) ∧ (∀ u v, G u v = G v u) ∧
    (∃ u v p, Path G u v p ∧ p.length = n) ∧
    (∀ u v p, Path G u v p → p.length ≤ n) ∧
    (∃ S, S.Nodup ∧ S.length = 3 ∧ Position G S)

theorem counterexample11 : Violation 11 :=
  ⟨G11,simple11.1,simple11.2,⟨0,10,List.finRange 11,hamilton11,by decide⟩,
    path_length G11,⟨S11,by decide,rfl,position11⟩⟩

theorem counterexample12 : Violation 12 :=
  ⟨G12,simple12.1,simple12.2,⟨0,11,List.finRange 12,hamilton12,by decide⟩,
    path_length G12,⟨S12,by decide,rfl,position12⟩⟩

#print axioms tails_iff
#print axioms paths_iff
#print axioms pair_sound
#print axioms counterexample11
#print axioms counterexample12
end Detour42
