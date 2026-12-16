import PowerBurning16

namespace SlaterBurning16
open PowerBurning16

/-- A graph map into the integer path is nonexpanding. -/
def Lipschitz {V : Type} (adj : V → V → Prop) (level : V → Nat) : Prop :=
  ∀ u v, adj u v → level u ≤ level v+1 ∧ level v ≤ level u+1

theorem reach_level {V : Type} {adj : V → V → Prop} {level : V → Nat}
    (hl : Lipschitz adj level) {t : Nat} {u v : V} (h : Reach adj t u v) :
    level u ≤ level v+t ∧ level v ≤ level u+t := by
  induction h with
  | refl _ => omega
  | step h ha ih => have := hl _ _ ha; omega
  | wait h ih => omega

def interval (a r : Nat) : List Nat :=
  (List.range (2*r+1)).map (fun j => a-r+j)

theorem interval_mem (a r b : Nat) (h1 : a ≤ b+r) (h2 : b ≤ a+r) :
    b ∈ interval a r := by
  unfold interval
  apply List.mem_map.mpr
  refine ⟨b-(a-r), List.mem_range.mpr (by omega), ?_⟩
  omega

theorem interval_length (a r : Nat) : (interval a r).length = 2*r+1 := by
  simp [interval]

theorem radius_sum (k : Nat) :
    ((List.finRange k).map (fun i => 2*(k-1-i.val)+1)).sum = k*k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [List.finRange_succ, List.map_cons, List.sum_cons, List.map_map]
    have he : (fun i : Fin k => 2*(k+1-1-(Fin.succ i).val)+1) =
        (fun i : Fin k => 2*(k-1-i.val)+1) := by
      funext i; simp [Fin.val_succ]; omega
    simp only [Function.comp_def,Fin.val_zero,Nat.sub_zero,Nat.add_sub_cancel] at *
    rw [he,ih]
    simp [Nat.succ_mul,Nat.mul_succ]; omega

/-- A level map meeting every integer from 0 to m forces m+1 <= k^2
    for every k-round ball cover, hence for every legal burning schedule. -/
theorem burning_level_bound {V : Type} {adj : V → V → Prop} (level : V → Nat)
    (hl : Lipschitz adj level) (m : Nat) (hs : ∀ j ≤ m, ∃ v, level v=j)
    {k : Nat} (hb : BurnsIn adj k) : m+1 ≤ k*k := by
  obtain ⟨ign,hign⟩ := hb
  let cover := (List.finRange k).flatMap (fun i => interval (level (ign i)) (k-1-i.val))
  have sub : List.range (m+1) ⊆ cover := by
    intro j hj
    have hjm : j ≤ m := by have := List.mem_range.mp hj; omega
    obtain ⟨v,hv⟩ := hs j hjm
    obtain ⟨i,hi⟩ := hign v
    obtain ⟨h1,h2⟩ := reach_level hl hi
    rw [hv] at h1 h2
    exact List.mem_flatMap.mpr ⟨i,List.mem_finRange i,interval_mem _ _ _ h1 h2⟩
  have h := List.nodup_range.length_le_of_subset sub
  rw [List.length_range] at h
  have hlen : cover.length = k*k := by
    unfold cover
    rw [List.length_flatMap]
    simp only [interval_length]
    exact radius_sum k
  omega

theorem radius_level_bound {V : Type} {adj : V → V → Prop} (level : V → Nat)
    (hl : Lipschitz adj level) (u v c : V) (r : Nat)
    (h0 : level u=0) (h1 : Reach adj r c u) (h2 : Reach adj r c v) : level v ≤ 2*r := by
  have hcu := reach_level hl h1
  have hcv := reach_level hl h2
  omega

/-- Book K2 joined to N isolated vertices, with m triangles chained at hub 0.
    Tail pair 2*i,2*i+1 consists of spine endpoint and satellite. -/
abbrev BookV (N m : Nat) := Fin (N+2+2*m)

def bookLevel {N m : Nat} (u : BookV N m) : Nat :=
  if u.val<N+2 then 0 else (u.val-(N+2))/2+1

def bookSpine {N m : Nat} (u : BookV N m) : Prop :=
  u.val=0 ∨ (N+2≤u.val ∧ (u.val-(N+2))%2=0)

instance {N m : Nat} (u : BookV N m) : Decidable (bookSpine u) := by
  unfold bookSpine; infer_instance

def bookAdj {N m : Nat} (u v : BookV N m) : Prop :=
  u ≠ v ∧ ((u.val<N+2 ∧ v.val<N+2 ∧ (u.val<2 ∨ v.val<2)) ∨
    (N+2≤u.val ∧ N+2≤v.val ∧ bookLevel u=bookLevel v) ∨
    (bookSpine u ∧ bookLevel v=bookLevel u+1) ∨
    (bookSpine v ∧ bookLevel u=bookLevel v+1))

instance {N m : Nat} (u v : BookV N m) : Decidable (bookAdj u v) := by
  unfold bookAdj; infer_instance

theorem book_symm {N m : Nat} (u v : BookV N m) : bookAdj u v → bookAdj v u := by
  unfold bookAdj; grind

theorem book_irrefl {N m : Nat} (u : BookV N m) : ¬ bookAdj u u := by
  simp [bookAdj]

theorem book_lipschitz (N m : Nat) : Lipschitz (@bookAdj N m) bookLevel := by
  intro u v ha
  rcases ha.2 with h | h | h | h
  · simp [bookLevel,h.1,h.2.1]
  · omega
  · omega
  · omega

theorem book_surject (N m : Nat) (j : Nat) (hj : j≤m) :
    ∃ v : BookV N m, bookLevel v=j := by
  by_cases h : j=0
  · subst j; exact ⟨⟨0,by omega⟩,by simp [bookLevel]⟩
  · let v : BookV N m := ⟨N+2+2*(j-1),by omega⟩
    refine ⟨v,?_⟩
    have hlt : ¬ v.val<N+2 := by dsimp [v]; omega
    simp [bookLevel,hlt,v]; omega

theorem book_burn_lower (N m k : Nat) (h : BurnsIn (@bookAdj N m) k) : m+1 ≤ k*k :=
  burning_level_bound bookLevel (book_lipschitz N m) m (book_surject N m) h

/-- K2,N plus m four-cycles chained at opposite vertices, attached at hub 0.
    Tail triple consists of two middle vertices then one new spine endpoint. -/
abbrev SquareV (N m : Nat) := Fin (N+2+3*m)

def squareLevel {N m : Nat} (u : SquareV N m) : Nat :=
  if u.val<N+2 then 0 else
    let j := u.val-(N+2)
    2*(j/3)+ (if j%3=2 then 2 else 1)

def squareAdj {N m : Nat} (u v : SquareV N m) : Prop :=
  u ≠ v ∧ ((u.val<N+2 ∧ v.val<N+2 ∧ ((u.val<2 ∧ 2≤v.val) ∨ (v.val<2 ∧ 2≤u.val))) ∨
    (squareLevel v=squareLevel u+1 ∧ (u.val=0 ∨ N+2≤u.val)) ∨
    (squareLevel u=squareLevel v+1 ∧ (v.val=0 ∨ N+2≤v.val)))

instance {N m : Nat} (u v : SquareV N m) : Decidable (squareAdj u v) := by
  unfold squareAdj; infer_instance

theorem square_symm {N m : Nat} (u v : SquareV N m) : squareAdj u v → squareAdj v u := by
  unfold squareAdj; grind

theorem square_irrefl {N m : Nat} (u : SquareV N m) : ¬ squareAdj u u := by
  simp [squareAdj]

theorem square_lipschitz (N m : Nat) : Lipschitz (@squareAdj N m) squareLevel := by
  intro u v ha
  rcases ha.2 with h | h | h
  · simp [squareLevel,h.1,h.2.1]
  · omega
  · omega

theorem square_surject (N m : Nat) (j : Nat) (hj : j≤2*m) :
    ∃ v : SquareV N m, squareLevel v=j := by
  by_cases h : j=0
  · subst j; exact ⟨⟨0,by omega⟩,by simp [squareLevel]⟩
  · by_cases he : j%2=0
    · let v : SquareV N m := ⟨N+2+3*(j/2-1)+2,by omega⟩
      refine ⟨v,?_⟩
      have hlt : ¬ v.val<N+2 := by dsimp [v]; omega
      unfold squareLevel
      rw [ite_eq_right hlt]
      have hd : v.val-(N+2)=3*(j/2-1)+2 := by dsimp [v]; omega
      rw [hd]
      dsimp only
      have hm : (3*(j/2-1)+2)%3=2 := by omega
      rw [ite_eq_left hm]
      omega
    · let v : SquareV N m := ⟨N+2+3*(j/2),by omega⟩
      refine ⟨v,?_⟩
      have hlt : ¬ v.val<N+2 := by dsimp [v]; omega
      unfold squareLevel
      rw [ite_eq_right hlt]
      have hd : v.val-(N+2)=3*(j/2) := by dsimp [v]; omega
      rw [hd]
      dsimp only
      have hm : ¬ (3*(j/2))%3=2 := by omega
      rw [ite_eq_right hm]
      omega

theorem square_burn_lower (N m k : Nat) (h : BurnsIn (@squareAdj N m) k) : 2*m+1 ≤ k*k :=
  burning_level_bound squareLevel (square_lipschitz N m) (2*m) (square_surject N m) h

/-- The Slater number is the least t for which the t largest closed
    degrees sum to at least the graph order. Two distinct vertices
    with sufficient combined closed degree give an upper bound of 2. -/
def closedDegree {n : Nat} (adj : Fin n → Fin n → Prop) [DecidableRel adj] (v : Fin n) : Nat :=
  ((List.finRange n).filter (fun w => decide (v=w ∨ adj v w))).length

def slaterTwo {n : Nat} (adj : Fin n → Fin n → Prop) [DecidableRel adj] : Prop :=
  (∃ u v, u≠v ∧ n≤closedDegree adj u+closedDegree adj v) ∧
  ∀ v, closedDegree adj v<n

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem book_slater_two : slaterTwo (@bookAdj 21 10) := by
  constructor
  · exact ⟨0,1,by decide,by decide⟩
  · decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem square_slater_two : slaterTwo (@squareAdj 32 8) := by
  constructor
  · exact ⟨0,1,by decide,by decide⟩
  · decide

theorem book_refutation : slaterTwo (@bookAdj 21 10) ∧
    ∀ k ≤ 3, ¬ BurnsIn (@bookAdj 21 10) k := by
  refine ⟨book_slater_two,?_⟩
  intro k hk h
  have := book_burn_lower 21 10 k h
  have hsq := Nat.mul_le_mul hk hk
  omega

theorem square_refutation : slaterTwo (@squareAdj 32 8) ∧
    ∀ k ≤ 4, ¬ BurnsIn (@squareAdj 32 8) k := by
  refine ⟨square_slater_two,?_⟩
  intro k hk h
  have := square_burn_lower 32 8 k h
  have hsq := Nat.mul_le_mul hk hk
  omega

theorem book_radius_lower (N m r : Nat) (c : BookV N m)
    (hr : ∀ v, Reach bookAdj r c v) : m ≤ 2*r := by
  obtain ⟨u,hu⟩ := book_surject N m 0 (by omega)
  obtain ⟨v,hv⟩ := book_surject N m m (by omega)
  rw [←hv]
  exact radius_level_bound bookLevel (book_lipschitz N m) u v c r hu (hr u) (hr v)

theorem book_diameter_witness (N m : Nat) : ∃ u v : BookV N m,
    ∀ t, Reach bookAdj t u v → m ≤ t := by
  obtain ⟨u,hu⟩ := book_surject N m 0 (by omega)
  obtain ⟨v,hv⟩ := book_surject N m m (by omega)
  refine ⟨u,v,?_⟩
  intro t ht
  have h := (reach_level (book_lipschitz N m) ht).2
  omega

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem book_even_degrees : ∀ v : BookV 21 10,
    (closedDegree bookAdj v)%2=1 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem square_even_degrees : ∀ v : SquareV 32 8,
    (closedDegree squareAdj v)%2=1 := by decide

-- The square chain and the core are bipartite using the same two colors.
def squareColor {N m : Nat} (u : SquareV N m) : Nat :=
  if u.val<N+2 then (if u.val<2 then 0 else 1) else squareLevel u%2

theorem square_color_edge (N m : Nat) (u v : SquareV N m) (ha : squareAdj u v) :
    squareColor u ≠ squareColor v := by
  rcases ha.2 with h | h | h
  · rcases h with ⟨hu,hv,hh⟩
    rcases hh with hh | hh
    · have hnot : ¬ v.val<2 := by omega
      simp [squareColor,hu,hv,hh.1,hnot]
    · have hnot : ¬ u.val<2 := by omega
      simp [squareColor,hu,hv,hh.1,hnot]
  · rcases h with ⟨hlev,hcase⟩
    have hv : ¬ v.val<N+2 := by
      intro h; simp [squareLevel,h] at hlev
    rcases hcase with h0 | htail
    · have hu : u.val<N+2 := by omega
      have hu2 : u.val<2 := by omega
      have hl0 : squareLevel u=0 := by simp [squareLevel,hu]
      simp [squareColor,hu,hv,hu2,hlev,hl0]
    · have hu : ¬ u.val<N+2 := by omega
      simp [squareColor,hu,hv,hlev]; omega
  · rcases h with ⟨hlev,hcase⟩
    have hu : ¬ u.val<N+2 := by
      intro h; simp [squareLevel,h] at hlev
    rcases hcase with h0 | htail
    · have hv : v.val<N+2 := by omega
      have hv2 : v.val<2 := by omega
      have hl0 : squareLevel v=0 := by simp [squareLevel,hv]
      simp [squareColor,hu,hv,hv2,hlev,hl0]
    · have hv : ¬ v.val<N+2 := by omega
      simp [squareColor,hu,hv,hlev]; omega


#print axioms reach_level
#print axioms radius_sum
#print axioms burning_level_bound
#print axioms radius_level_bound
#print axioms book_burn_lower
#print axioms square_burn_lower
#print axioms book_slater_two
#print axioms square_slater_two
#print axioms book_refutation
#print axioms square_refutation
#print axioms book_radius_lower
#print axioms book_diameter_witness
#print axioms book_even_degrees
#print axioms square_even_degrees
#print axioms square_color_edge
end SlaterBurning16
