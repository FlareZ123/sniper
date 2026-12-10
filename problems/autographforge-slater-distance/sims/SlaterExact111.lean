import Std

namespace SlaterExact111

/-- The distance-at-most relation; waiting is allowed. -/
inductive Reach {V : Type} (adj : V → V → Prop) : Nat → V → V → Prop
| refl (v : V) : Reach adj 0 v v
| step {t u v w} : Reach adj t u v → adj v w → Reach adj (t+1) u w
| wait {t u v} : Reach adj t u v → Reach adj (t+1) u v

def BurnsIn {V : Type} (adj : V → V → Prop) (k : Nat) : Prop :=
  ∃ ign : Fin k → V, ∀ v, ∃ i : Fin k, Reach adj i.val (ign i) v

/-- General cardinality argument via explicit lists of covered labels. -/
theorem list_cover_bound {k m : Nat} (C : Fin k → List Nat)
    (hc : ∀ j < m, ∃ i, j ∈ C i) :
    m ≤ ((List.finRange k).map (fun i => (C i).length)).sum := by
  have sub : List.range m ⊆ (List.finRange k).flatMap C := by
    intro j hj
    obtain ⟨i,hi⟩ := hc j (List.mem_range.mp hj)
    exact List.mem_flatMap.mpr ⟨i,List.mem_finRange i,hi⟩
  have h := List.nodup_range.length_le_of_subset sub
  rw [List.length_range,List.length_flatMap] at h
  exact h

/-- Square-chain level map: each step changes the level by at most one. -/
def Lipschitz {V : Type} (adj : V → V → Prop) (lev : V → Nat) : Prop :=
  ∀ u v, adj u v → lev u ≤ lev v+1 ∧ lev v ≤ lev u+1

theorem reach_level {V : Type} {adj : V → V → Prop} {lev : V → Nat}
    (h : Lipschitz adj lev) {r : Nat} {u v : V} (hr : Reach adj r u v) :
    lev u ≤ lev v+r ∧ lev v ≤ lev u+r := by
  induction hr with
  | refl _ => omega
  | step hr ha ih => have := h _ _ ha; omega
  | wait hr ih => omega

def ballLabels (a r : Nat) : List Nat := (List.range (2*r+1)).map (fun j => a-r+j)

theorem ballLabels_mem (a r b : Nat) (h1 : a ≤ b+r) (h2 : b ≤ a+r) :
    b ∈ ballLabels a r := by
  apply List.mem_map.mpr
  refine ⟨b-(a-r),List.mem_range.mpr (by omega),?_⟩
  omega

theorem radius_sum (k : Nat) : ((List.finRange k).map (fun i => 2*i.val+1)).sum = k*k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [List.finRange_succ_last,List.map_append,List.map_singleton,List.sum_append,List.sum_singleton,List.map_map]
    simp only [Function.comp_def,Fin.val_castSucc,Fin.val_last]
    rw [ih]
    simp [Nat.succ_mul,Nat.mul_succ]
    omega

theorem quotient_lower {V : Type} (adj : V → V → Prop) (lev : V → Nat)
    (hl : Lipschitz adj lev) (m k : Nat) (hs : ∀ j < m, ∃ v, lev v=j)
    (hb : BurnsIn adj k) : m ≤ k*k := by
  obtain ⟨ign,hi⟩ := hb
  let C := fun i : Fin k => ballLabels (lev (ign i)) i.val
  have hc : ∀ j < m, ∃ i, j ∈ C i := by
    intro j hj
    obtain ⟨v,hv⟩ := hs j hj
    obtain ⟨i,hr⟩ := hi v
    obtain ⟨h1,h2⟩ := reach_level hl hr
    rw [hv] at h1 h2
    exact ⟨i,ballLabels_mem _ _ _ h1 h2⟩
  have h := list_cover_bound C hc
  simpa [C,ballLabels,radius_sum] using h

/-- An abstract square-chain, with at least one vertex at each level, and
    singleton even levels. All edges join adjacent levels. -/
abbrev SquareV (m : Nat) (width : Nat → Nat) := (i : Fin (2*m+3)) × Fin (width i.val)

def sqAdj {m : Nat} {width : Nat → Nat} (u v : SquareV m width) : Prop :=
  u.1.val+1=v.1.val ∨ v.1.val+1=u.1.val

theorem sqSymm {m : Nat} {width : Nat → Nat} (u v : SquareV m width) :
    sqAdj u v → sqAdj v u := by unfold sqAdj; omega

theorem sqIrrefl {m : Nat} {width : Nat → Nat} (u : SquareV m width) :
    ¬ sqAdj u u := by unfold sqAdj; omega

theorem sq_lower (m k : Nat) (width : Nat → Nat) (hw : ∀ i, 0 < width i)
    (hb : BurnsIn (@sqAdj m width) k) : 2*m+3 ≤ k*k := by
  apply quotient_lower (@sqAdj m width) (fun v => v.1.val) (by intro u v ha; change u.1.val ≤ v.1.val+1 ∧ v.1.val ≤ u.1.val+1; unfold sqAdj at ha; omega) (2*m+3) k _ hb
  intro j hj
  exact ⟨⟨⟨j,hj⟩,⟨0,hw j⟩⟩,rfl⟩

/-- Interval cover arithmetic: the ascending odd lengths tile [0,k²). -/
theorem square_tiling (k j : Nat) (hj : j < k*k) :
    ∃ r : Fin k, r.val*r.val ≤ j ∧ j < (r.val+1)*(r.val+1) := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : j < k*k
    · obtain ⟨r,h1,h2⟩ := ih h
      exact ⟨r.castSucc,h1,h2⟩
    · exact ⟨⟨k,by omega⟩,Nat.le_of_not_gt h,hj⟩

theorem square_center_distance (r j L : Nat) (hj : j ≤ L)
    (h1 : r*r ≤ j) (h2 : j < (r+1)*(r+1)) :
    min (r*r+r) L ≤ j+r ∧ j ≤ min (r*r+r) L+r := by
  have he : (r+1)*(r+1)=r*r+2*r+1 := by
    simp [Nat.add_mul,Nat.mul_add]; omega
  omega

/-- If a square-chain center and target are on different levels, a path of
    exactly their level difference exists, by stepping to any vertex in
    the adjacent level. -/
theorem sq_up {m : Nat} {width : Nat → Nat} (hw : ∀ i, 0 < width i)
    (u v : SquareV m width) (r : Nat) (h : u.1.val+r=v.1.val) (hr : 0<r) :
    Reach sqAdj r u v := by
  induction r generalizing v with
  | zero => omega
  | succ r ih =>
    by_cases h0 : r=0
    · subst r
      exact .step (.refl u) (Or.inl h)
    · let w : SquareV m width := ⟨⟨u.1.val+r,by have := v.1.isLt; omega⟩,⟨0,hw _⟩⟩
      have hrw : Reach sqAdj r u w := ih w rfl (by omega)
      exact .step hrw (Or.inl (by dsimp [w]; omega))

theorem sq_down {m : Nat} {width : Nat → Nat} (hw : ∀ i, 0 < width i)
    (u v : SquareV m width) (r : Nat) (h : v.1.val+r=u.1.val) (hr : 0<r) :
    Reach sqAdj r u v := by
  induction r generalizing v with
  | zero => omega
  | succ r ih =>
    by_cases h0 : r=0
    · subst r
      exact .step (.refl u) (Or.inr h)
    · let w : SquareV m width := ⟨⟨v.1.val+1,by have := u.1.isLt; omega⟩,⟨0,hw _⟩⟩
      have hrw : Reach sqAdj r u w := ih w (by dsimp [w]; omega) (by omega)
      exact .step hrw (Or.inr rfl)

theorem reach_mono {V : Type} {adj : V → V → Prop} {u v : V} {s r : Nat}
    (h : Reach adj s u v) (hle : s≤r) : Reach adj r u v := by
  induction r with
  | zero =>
    have he : s=0 := by omega
    rw [he] at h
    exact h
  | succ r ih =>
    by_cases he : s=r+1
    · subst s; exact h
    · exact .wait (ih (by omega))

theorem sq_same {m : Nat} {width : Nat → Nat} (hw : ∀ i, 0 < width i)
    (u v : SquareV m width) (h : u.1.val=v.1.val) : Reach sqAdj 2 u v := by
  by_cases hn : u.1.val+1 < 2*m+3
  · let w : SquareV m width := ⟨⟨u.1.val+1,hn⟩,⟨0,hw _⟩⟩
    have h1 : sqAdj u w := Or.inl rfl
    have h2 : sqAdj w v := Or.inr (by dsimp [w]; omega)
    exact .step (.step (.refl u) h1) h2
  · have hp : u.1.val>0 := by omega
    let w : SquareV m width := ⟨⟨u.1.val-1,by have := u.1.isLt; omega⟩,⟨0,hw _⟩⟩
    have h1 : sqAdj u w := Or.inr (by dsimp [w]; omega)
    have h2 : sqAdj w v := Or.inl (by dsimp [w]; omega)
    exact .step (.step (.refl u) h1) h2

theorem sq_single {m : Nat} {width : Nat → Nat} (u v : SquareV m width)
    (h : u.1.val=v.1.val) (hw : width u.1.val=1) : u=v := by
  have hf : u.1=v.1 := Fin.ext h
  cases u with
  | mk i a =>
    cases v with
    | mk j b =>
      dsimp at hf hw
      subst j
      have hab : a=b := Fin.ext (by have := a.isLt; have := b.isLt; omega)
      subst b
      rfl

/-- The exact upper bound. Even levels need width one; odd levels arbitrary.
    For radius zero the interval is [0,0]. For radius one its center is level 2.
    All other radii are at least two and cover the entire level interval. -/
theorem sq_upper (m k : Nat) (width : Nat → Nat) (hw : ∀ i, 0 < width i)
    (he : ∀ i, i%2=0 → width i=1) (hk : 2*m+3 ≤ k*k) :
    BurnsIn (@sqAdj m width) k := by
  let center : Fin k → SquareV m width := fun i =>
    ⟨⟨min (i.val*i.val+i.val) (2*m+2),by omega⟩,⟨0,hw _⟩⟩
  refine ⟨center,?_⟩
  intro v
  obtain ⟨r,h1,h2⟩ := square_tiling k v.1.val (by have := v.1.isLt; omega)
  refine ⟨r,?_⟩
  let u := center r
  have hu : u.1.val=min (r.val*r.val+r.val) (2*m+2) := rfl
  have hd := square_center_distance r.val v.1.val (2*m+2) (by have := v.1.isLt; omega) h1 h2
  rw [←hu] at hd
  change Reach sqAdj r.val u v
  by_cases hlt : u.1.val < v.1.val
  · exact reach_mono (sq_up hw u v (v.1.val-u.1.val) (by omega) (by omega)) (by omega)
  · by_cases hgt : v.1.val < u.1.val
    · exact reach_mono (sq_down hw u v (u.1.val-v.1.val) (by omega) (by omega)) (by omega)
    · have hsame : u.1.val=v.1.val := by omega
      by_cases hr : 2≤r.val
      · exact reach_mono (sq_same hw u v hsame) hr
      · have hsmall : r.val=0 ∨ r.val=1 := by omega
        have even : u.1.val%2=0 := by
          rcases hsmall with h | h <;> simp [hu,h] <;> omega
        have heq : u=v := sq_single u v hsame (he _ even)
        rw [heq]
        exact reach_mono (.refl v) (by omega)

theorem square_exact (m k : Nat) (width : Nat → Nat) (hw : ∀ i, 0 < width i)
    (he : ∀ i, i%2=0 → width i=1) :
    BurnsIn (@sqAdj m width) k ↔ 2*m+3 ≤ k*k :=
  ⟨sq_lower m k width hw,sq_upper m k width hw he⟩

#print axioms list_cover_bound
#print axioms radius_sum
#print axioms quotient_lower
#print axioms square_tiling
#print axioms square_center_distance
#print axioms sq_up
#print axioms sq_down
#print axioms sq_same
#print axioms sq_single
#print axioms sq_lower
#print axioms sq_upper
#print axioms square_exact

end SlaterExact111
