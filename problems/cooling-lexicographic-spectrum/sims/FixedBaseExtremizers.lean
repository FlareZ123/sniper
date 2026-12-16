import FixedBaseSpectrum

/-! A small exhaustive certificate for the exceptional n=6 extremizer.
The search lists precisely a superset of every legal schedule, with
soundness proved by induction for arbitrary finite alphabets and metrics.
The final comparisons use ordinary kernel reduction, not native_decide. -/
namespace FixedBaseSpectrum
namespace FiniteReplay

variable {A : Type}

def revSeq (s : Nat→A) : Nat→List A
  | 0 => []
  | n+1 => s n :: revSeq s n

-- Earliest preceding source in the reverse list has gap g.
def allowed (d : A→A→Nat) (w : A) (g : Nat) : List A→Bool
  | [] => true
  | u::us => decide (g+1≤d u w) && allowed d w (g+1) us

def tailAllowed (d : A→A→Nat) (w : A) (g : Nat) : List A→Bool
  | [] => true
  | u::us => decide (g≤d u w) && tailAllowed d w (g+1) us

theorem allowed_of_distances (d : A→A→Nat) (s : Nat→A) (w : A) (n g : Nat)
    (h : ∀ i, i<n → g+n-i≤d (s i) w) : allowed d w g (revSeq s n)=true := by
  induction n generalizing g with
  | zero => rfl
  | succ n ih =>
    have hlast : g+1≤d (s n) w := by have := h n (by omega); omega
    have hprev : ∀ i, i<n → (g+1)+n-i≤d (s i) w := by
      intro i hi; have := h i (by omega); omega
    simp [revSeq,allowed,hlast,ih (g+1) hprev]

theorem tail_of_distances (d : A→A→Nat) (s : Nat→A) (w : A) (n g : Nat)
    (h : ∀ i, i<n → g+n-1-i≤d (s i) w) : tailAllowed d w g (revSeq s n)=true := by
  induction n generalizing g with
  | zero => rfl
  | succ n ih =>
    have hlast : g≤d (s n) w := by have := h n (by omega); omega
    have hprev : ∀ i, i<n → (g+1)+n-1-i≤d (s i) w := by
      intro i hi; have := h i (by omega); omega
    simp [revSeq,tailAllowed,hlast,ih (g+1) hprev]

def schedules (d : A→A→Nat) (vertices : List A) : Nat→List (List A)
  | 0 => [[]]
  | n+1 => (schedules d vertices n).flatMap fun rev =>
      (vertices.filter fun w => allowed d w 1 rev).map fun w => w::rev

theorem legal_in_schedules (d : A→A→Nat) (vertices : List A) (hall : ∀ a, a∈vertices)
    (s : Nat→A) (n : Nat) (hs : Legal d s n) : revSeq s n ∈ schedules d vertices n := by
  induction n with
  | zero => simp [revSeq,schedules]
  | succ n ih =>
    have hprev : Legal d s n := by intro i j hi hj; exact hs i j hi (by omega)
    have ha := allowed_of_distances d s (s n) n 1 (by intro i hi; have := hs i n hi (by omega); omega)
    simp only [revSeq,schedules,List.mem_flatMap,List.mem_map,List.mem_filter]
    exact ⟨revSeq s n,ih hprev,s n,⟨hall _,ha⟩,rfl⟩

def hasTail (d : A→A→Nat) (vertices : List A) (n : Nat) : Bool :=
  (schedules d vertices n).any fun rev => vertices.any fun w => tailAllowed d w 1 rev

theorem tail_implies_check (d : A→A→Nat) (vertices : List A) (hall : ∀ a, a∈vertices)
    (n : Nat) (ht : Tail d n) : hasTail d vertices n=true := by
  obtain ⟨_,s,hs,w,hw⟩ := ht
  have hrev := legal_in_schedules d vertices hall s n hs
  have ha := tail_of_distances d s w n 1 (by intro i hi; have := hw i hi; omega)
  simp only [hasTail,List.any_eq_true]
  exact ⟨revSeq s n,hrev,w,hall w,ha⟩

-- The eleven-vertex tree is the path 0--...--8 with leaf 9 at 3 and leaf 10 at 5.
abbrev V := Fin 11

def pos (v : V) : Nat := if v.val=9 then 3 else if v.val=10 then 5 else v.val

def off (v : V) : Nat := if v.val≥9 then 1 else 0

def dist (u v : V) : Nat := if u=v then 0 else
  pos u - pos v + (pos v - pos u) + off u + off v

def verts : List V := List.ofFn id

theorem all_verts : ∀ v : V, v∈verts := by decide

-- Computation of the exact small search.  No native_decide or unchecked table.
theorem no_seven : schedules dist verts 7=[] := by decide

theorem no_six_tail : hasTail dist verts 6=false := by decide

def order6 (i : Nat) : V :=
  if i=0 then 0 else if i=1 then 2 else if i=2 then 9 else
  if i=3 then 10 else if i=4 then 6 else 8

theorem order6_finite : ∀ i j : Fin 6, i.val<j.val → j.val+1≤i.val+dist (order6 i.val) (order6 j.val) := by decide

theorem order6_legal : Legal dist order6 6 := by
  intro i j hi hj
  exact order6_finite ⟨i,by omega⟩ ⟨j,hj⟩ hi

theorem base_manual_six : ManualMax dist 6 := by
  refine ⟨⟨order6,order6_legal⟩,?_⟩
  intro e he
  by_cases hb : e≤6
  · exact hb
  · obtain ⟨s,hs⟩ := he
    have h7 : Legal dist s 7 := by intro i j hi hj; exact hs i j hi (by omega)
    have h := legal_in_schedules dist verts all_verts s 7 h7
    rw [no_seven] at h
    simp at h

theorem base_cooling_six : CoolingMax dist 6 := by
  obtain ⟨c,hc⟩ := cooling_exists (0:V) 10 (by decide : ∀ x y : V, dist x y≤10)
  rcases cooling_cases base_manual_six hc with h | h
  · rwa [h] at hc
  · have htail := (cooling_succ_iff_tail base_manual_six).mp (h ▸ hc)
    have hcheck := tail_implies_check dist verts all_verts 6 htail
    rw [no_six_tail] at hcheck
    contradiction

def treeAdj (u v : V) : Prop :=
  (u.val≤8 ∧ v.val≤8 ∧ (u.val+1=v.val ∨ v.val+1=u.val)) ∨
  (u.val=9 ∧ v.val=3) ∨ (u.val=3 ∧ v.val=9) ∨
  (u.val=10 ∧ v.val=5) ∨ (u.val=5 ∧ v.val=10)

instance (u v : V) : Decidable (treeAdj u v) := by unfold treeAdj; infer_instance

theorem dist_zero : ∀ u v : V, dist u v=0 → u=v := by decide

theorem dist_diag : ∀ u : V, dist u u=0 := by decide

theorem dist_step : ∀ u y z : V, treeAdj y z → dist u z≤dist u y+1 := by decide

theorem dist_predecessor : ∀ u v : V, 0<dist u v → ∃ z, treeAdj z v ∧ dist u z+1=dist u v := by decide

theorem tree_sym : ∀ u v, treeAdj u v → treeAdj v u := by decide

theorem tree_loop : ∀ u, ¬ treeAdj u u := by decide

theorem tree_neighbor : ∀ u, ∃ v, treeAdj u v := by decide

theorem tree_walk (u v : V) : Walk treeAdj u v (dist u v) := by
  generalize he : dist u v=n
  induction n using Nat.strongRecOn generalizing v with
  | ind n ih =>
    by_cases hz : n=0
    · have hzero : dist u v=0 := he.trans hz
      have heq := dist_zero u v hzero
      subst v
      rw [hz]
      exact Walk.nil u
    · obtain ⟨z,hz',he'⟩ := dist_predecessor u v (by omega)
      have hw := ih (dist u z) (by omega) z rfl
      have h := Walk.snoc hw hz'
      rwa [he',he] at h

theorem tree_shortest : IsShortest treeAdj dist := by
  refine ⟨tree_walk,?_⟩
  intro u v n hw
  induction hw with
  | nil => simp [dist_diag]
  | @snoc y z n w h ih =>
    have hb := dist_step u y z h
    omega

theorem diam8 : ∀ u v : V, dist u v≤8 := by decide

theorem diam_pair : ∀ u v : V, 8≤dist u v → (u=0 ∧ v=8) ∨ (u=8 ∧ v=0) := by decide

theorem near_end : ∀ a b c : V, 8≤dist a b → 7≤dist a c → dist c b≤1 := by decide

theorem unique_far : ∀ a b c : V, 8≤dist a b → 8≤dist a c → b=c := by decide

def order8 (i : Nat) : V×Bool :=
  (if i<2 then 0 else if i<4 then 9 else if i<6 then 10 else 8, i%2=1)

theorem order8_finite : ∀ i j : Fin 8, i.val<j.val → j.val+1≤i.val+lexDist dist emptyAdj (order8 i.val) (order8 j.val) := by decide

theorem order8_legal : Legal (lexDist dist emptyAdj) order8 8 := by
  intro i j hi hj
  exact order8_finite ⟨i,by omega⟩ ⟨j,hj⟩ hi

theorem product_manual_eight : ManualMax (lexDist dist emptyAdj) 8 := by
  refine ⟨⟨order8,order8_legal⟩,?_⟩
  intro e he
  have h := manual_bound (B:=8) (lex_bounded diam8) he
  omega

-- A tail after eight sources in a matching-complement inner graph is impossible.
theorem no_matching_tail {H : Type} [DecidableEq H] {adj : H→H→Bool}
    (hm : Matching adj) : ¬ Tail (lexDist dist adj) 8 := by
  rintro ⟨_,s,hs,w,hw⟩
  have hbig := hs 0 7 (by omega) (by omega)
  have hb : (s 0).1≠(s 7).1 := by
    intro h
    have := same_le_two (d:=dist) (adj:=adj) h
    omega
  rw [different_distance hb] at hbig
  have hpen := hs 0 6 (by omega) (by omega)
  have hb' : (s 0).1≠(s 6).1 := by
    intro h
    have := same_le_two (d:=dist) (adj:=adj) h
    omega
  rw [different_distance hb'] at hpen
  have hsame : (s 6).1=(s 7).1 := by
    by_cases he : (s 6).1=(s 7).1
    · exact he
    · have hsmall := near_end (s 0).1 (s 7).1 (s 6).1 (by omega) (by omega)
      have hlarge := hs 6 7 (by omega) (by omega)
      rw [different_distance he] at hlarge
      omega
  have hw0 := hw 0 (by omega)
  have hb'' : (s 0).1≠w.1 := by
    intro h
    have := same_le_two (d:=dist) (adj:=adj) h
    omega
  rw [different_distance hb''] at hw0
  have hlast : (s 7).1=w.1 := unique_far (s 0).1 (s 7).1 w.1 (by omega) (by omega)
  have hrep := repeated_pair hs (by omega : 6<7) (by omega) hsame
  have hw6 := hw 6 (by omega)
  have hnon := same_distance_two (d:=dist) (adj:=adj) (hsame.trans hlast) (by omega : 2≤lexDist dist adj (s 6) w)
  have heq := hm (s 6).2 (s 7).2 w.2 hrep.2.1 hnon.1 hrep.2.2 hnon.2
  have hw7 := hw 7 (by omega)
  simp [lexDist,hlast,heq] at hw7

theorem matching_cooling_eight : CoolingMax (lexDist dist (pathAdj (k:=3))) 8 := by
  have hM := manual_max_noncomplete (d:=dist) (adj:=emptyAdj) (adj':=pathAdj (k:=3))
    (p:=false) (q:=true) (p':=0) (q':=2) (by decide) rfl (by decide) (by decide) product_manual_eight
  obtain ⟨c,hc⟩ := cooling_exists ((0:V),(0:Fin 3)) 8 (lex_bounded diam8)
  rcases cooling_cases hM hc with he | he
  · rwa [he] at hc
  · have ht := (cooling_succ_iff_tail hM).mp (he ▸ hc)
    exact False.elim (no_matching_tail path3_matching ht)

theorem exact_six_graph :
    CompleteMax (prodAdj treeAdj (fun (_ _ : Unit) => false)) 6 ∧
    CompleteMax (prodAdj treeAdj edgeAdj) 7 ∧
    CompleteMax (prodAdj treeAdj (pathAdj (k:=3))) 8 ∧
    CompleteMax (prodAdj treeAdj (pathAdj (k:=4))) 9 := by
  have ⟨h0,h1,h2,h3⟩ := exact_representatives dist_diag (0:V) base_manual_six base_cooling_six product_manual_eight matching_cooling_eight
  exact ⟨(complete_max_iff_cooling (0,()) (graph_lex_distance tree_shortest tree_loop tree_sym tree_neighbor) 8 (lex_bounded diam8) 6).mpr h0,
    (complete_max_iff_cooling (0,false) (graph_lex_distance tree_shortest tree_loop tree_sym tree_neighbor) 8 (lex_bounded diam8) 7).mpr h1,
    (complete_max_iff_cooling (0,0) (graph_lex_distance tree_shortest tree_loop tree_sym tree_neighbor) 8 (lex_bounded diam8) 8).mpr h2,
    (complete_max_iff_cooling (0,0) (graph_lex_distance tree_shortest tree_loop tree_sym tree_neighbor) 8 (lex_bounded diam8) 9).mpr h3⟩

#print axioms no_seven
#print axioms no_six_tail
#print axioms base_cooling_six
#print axioms tree_shortest
#print axioms exact_six_graph
end FiniteReplay
end FixedBaseSpectrum
