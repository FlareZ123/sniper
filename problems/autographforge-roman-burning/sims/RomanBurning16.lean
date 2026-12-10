import Std

namespace RomanBurning16

variable {V : Type} (A : V → V → Prop)

inductive Walk : Nat → V → V → Prop where
  | nil (v : V) : Walk 0 v v
  | cons {l : Nat} {x y z : V} : A x y → Walk l y z → Walk (l+1) x z

def Ball (r : Nat) (x y : V) : Prop := ∃ l, l ≤ r ∧ Walk A l x y

def BurnCover (k : Nat) : Prop := ∃ c : Fin k → V, ∀ v, ∃ i : Fin k, Ball A i.val (c i) v

theorem ball_self (r : Nat) (v : V) : Ball A r v v := ⟨0, Nat.zero_le _, Walk.nil v⟩
theorem ball_mono {r s : Nat} {x y : V} (h : r ≤ s) (hxy : Ball A r x y) : Ball A s x y := by
  obtain ⟨l, hl, hw⟩ := hxy
  exact ⟨l, Nat.le_trans hl h, hw⟩
theorem ball_edge {x y : V} (h : A x y) : Ball A 1 x y := ⟨1, by decide, Walk.cons h (Walk.nil y)⟩
theorem ball_two {x y z : V} (h : A x y) (g : A y z) : Ball A 2 x z :=
  ⟨2, by decide, Walk.cons h (Walk.cons g (Walk.nil z))⟩

-- A maximal matching partition, constructed by recursive deletion of adjacent pairs.
theorem matching_partition [DecidableEq V] (loopfree : ∀ v, ¬ A v v)
    (S : List V) (nd : S.Nodup) :
    ∃ (P : List (V × V)) (U : List V),
      S.length = 2 * P.length + U.length ∧
      (∀ q ∈ P, A q.1 q.2) ∧
      (∀ v ∈ S, v ∈ U ∨ ∃ q ∈ P, v = q.1 ∨ v = q.2) ∧
      (∀ v ∈ U, ∀ w ∈ U, ¬ A v w) := by
  classical
  by_cases h : ∃ x ∈ S, ∃ y ∈ S, A x y
  · obtain ⟨x, hx, y, hy, hxy⟩ := h
    have hne : y ≠ x := by
      intro e
      subst y
      exact loopfree x hxy
    have hy' : y ∈ S.erase x := (List.mem_erase_of_ne hne).mpr hy
    let T := (S.erase x).erase y
    have hT : T.length = S.length - 2 := by
      simp [T, List.length_erase_of_mem hx, List.length_erase_of_mem hy']
      omega
    have hS : 2 ≤ S.length := by
      have hp := List.length_pos_of_mem hy'
      rw [List.length_erase_of_mem hx] at hp
      omega
    have ht : T.length < S.length := by omega
    obtain ⟨P, U, hlen, hedge, hcover, hind⟩ := matching_partition loopfree T ((nd.erase x).erase y)
    refine ⟨(x,y)::P, U, ?_, ?_, ?_, hind⟩
    · simp only [List.length_cons]; omega
    · intro q hq
      simp only [List.mem_cons] at hq
      rcases hq with rfl | hq
      · exact hxy
      · exact hedge q hq
    · intro v hv
      by_cases e : v = x
      · exact Or.inr ⟨(x,y), by simp, Or.inl e⟩
      by_cases f : v = y
      · exact Or.inr ⟨(x,y), by simp, Or.inr f⟩
      have hvT : v ∈ T := (List.mem_erase_of_ne f).mpr ((List.mem_erase_of_ne e).mpr hv)
      rcases hcover v hvT with hu | ⟨q,hq,hv⟩
      · exact Or.inl hu
      · exact Or.inr ⟨q, by simp [hq], hv⟩
  · refine ⟨[], S, by simp, by simp, ?_, ?_⟩
    · intro v hv; exact Or.inl hv
    · intro v hv w hw hvw; exact h ⟨v,hv,w,hw,hvw⟩
termination_by S.length

-- A center list can be assigned distinct consecutive radii, starting at an offset.
def centerAt (C : List V) (offset : Nat) (fallback : V) (k : Nat) (i : Fin k) : V :=
  if h : offset ≤ i.val ∧ i.val - offset < C.length then C[i.val-offset]'h.2 else fallback

theorem center_assignment (C : List V) (offset : Nat) (fallback : V) (k : Nat)
    (hcap : C.length + offset ≤ k) (v : V) (hv : ∃ x ∈ C, Ball A offset x v) :
    ∃ i : Fin k, Ball A i.val (centerAt C offset fallback k i) v := by
  obtain ⟨x,hx,hball⟩ := hv
  obtain ⟨j,hj,hget⟩ := List.mem_iff_getElem.mp hx
  let i : Fin k := ⟨j+offset, by omega⟩
  have hi : centerAt C offset fallback k i = x := by
    unfold centerAt
    have h : offset ≤ i.val ∧ i.val - offset < C.length := by dsimp [i]; omega
    rw [dite_eq_left h]
    have he : i.val-offset = j := by dsimp [i]; omega
    simpa [he] using hget
  refine ⟨i, ?_⟩
  rw [hi]
  exact ball_mono A (by dsimp [i]; omega) hball

theorem fallback_zero (C : List V) (fallback : V) (k : Nat) (hk : 0 < k) :
    centerAt C 1 fallback k ⟨0,hk⟩ = fallback := by
  simp [centerAt]

-- Roman labels: D = vertices labeled 2, S = vertices labeled 1.
-- The zero condition is that every vertex outside D and S has a D-neighbor.
theorem roman_cover [DecidableEq V] (sym : ∀ x y, A x y → A y x)
    (loopfree : ∀ v, ¬ A v v) (noiso : ∀ v, ∃ w, A v w)
    (fallback : V) (D S : List V) (nd : S.Nodup)
    (roman : ∀ v, v ∈ D ∨ v ∈ S ∨ ∃ x ∈ D, A x v) :
    BurnCover A (D.length + S.length / 2 + 1) := by
  obtain ⟨P,U,hlen,hedge,hcover,hind⟩ := matching_partition A loopfree S nd
  let C := D ++ P.map Prod.fst
  let k := D.length + S.length / 2 + 1
  have hC : C.length = D.length + P.length := by simp [C]
  have hlenk : k = C.length + U.length / 2 + 1 := by
    dsimp [k]; omega
  have base : ∀ v, v ∉ U → ∃ x ∈ C, Ball A 1 x v := by
    intro v hn
    rcases roman v with hv | hv | ⟨x,hx,he⟩
    · exact ⟨v, by simp [C,hv], ball_self A 1 v⟩
    · rcases hcover v hv with hu | ⟨q,hq,eq⟩
      · exact False.elim (hn hu)
      · have hc : q.1 ∈ C := by
          apply List.mem_append.mpr
          exact Or.inr (List.mem_map.mpr ⟨q,hq,rfl⟩)
        rcases eq with e | e
        · exact ⟨q.1,hc, e ▸ ball_self A 1 q.1⟩
        · exact ⟨q.1,hc, e ▸ ball_edge A (hedge q hq)⟩
    · exact ⟨x, by simp [C,hx], ball_edge A he⟩
  by_cases ht : U.length ≥ 2
  · have hcap : C.length + 2 ≤ k := by omega
    refine ⟨centerAt C 2 fallback k, ?_⟩
    intro v
    apply center_assignment A C 2 fallback k hcap v
    by_cases hu : v ∈ U
    · obtain ⟨w, hvw⟩ := noiso v
      have hn : w ∉ U := fun hw => hind v hu w hw hvw
      obtain ⟨x,hx,l,hl,hw⟩ := base w hn
      refine ⟨x,hx, ?_⟩
      cases hw with
      | nil z => exact ball_mono A (by decide : 1 ≤ 2) (ball_edge A (sym _ _ hvw))
      | cons hxy hrest =>
        cases hrest with
        | nil z => exact ball_two A hxy (sym _ _ hvw)
        | cons h1 h2 => omega
    · obtain ⟨x,hx,hb⟩ := base v hu
      exact ⟨x,hx,ball_mono A (by decide : 1 ≤ 2) hb⟩
  · have hcap : C.length + 1 ≤ k := by omega
    cases U with
    | nil =>
      refine ⟨centerAt C 1 fallback k, ?_⟩
      intro v
      exact center_assignment A C 1 fallback k hcap v (base v (by simp))
    | cons u us =>
      have hus : us = [] := by
        apply List.length_eq_zero_iff.mp
        simp only [List.length_cons] at ht
        omega
      subst us
      refine ⟨centerAt C 1 u k, ?_⟩
      intro v
      by_cases h : v = u
      · subst v
        have hk : 0 < k := by omega
        refine ⟨⟨0,hk⟩, ?_⟩
        rw [fallback_zero C u k hk]
        exact ball_self A 0 u
      · exact center_assignment A C 1 u k hcap v (base v (by simp [h]))

-- Literal numerical conclusion for the least burning-cover length.
theorem roman_lower_bound [DecidableEq V] (sym : ∀ x y, A x y → A y x)
    (loopfree : ∀ v, ¬ A v v) (noiso : ∀ v, ∃ w, A v w)
    (fallback : V) (D S : List V) (nd : S.Nodup)
    (roman : ∀ v, v ∈ D ∨ v ∈ S ∨ ∃ x ∈ D, A x v)
    (b : Nat) (minimal : ∀ k, BurnCover A k → b ≤ k) :
    2*b ≤ 2*D.length + S.length + 2 := by
  have h := minimal _ (roman_cover A sym loopfree noiso fallback D S nd roman)
  omega

#print axioms matching_partition
#print axioms center_assignment
#print axioms roman_cover
#print axioms roman_lower_bound
end RomanBurning16

namespace RomanBurning16

variable {V : Type} (A : V → V → Prop)

theorem walk_append {l m : Nat} {x y z : V} (h : Walk A l x y) (g : Walk A m y z) :
    Walk A (l+m) x z := by
  induction h with
  | nil v => simpa using g
  | cons hxy _ ih =>
    have w := Walk.cons hxy (ih g)
    simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using w

theorem ball_trans {r s : Nat} {x y z : V} (h : Ball A r x y) (g : Ball A s y z) :
    Ball A (r+s) x z := by
  obtain ⟨l,hl,h⟩ := h
  obtain ⟨m,hm,g⟩ := g
  exact ⟨l+m,by omega,walk_append A h g⟩

-- Two lists assigned disjoint successive radius intervals.
theorem split_assignment (L C : List V) (offset : Nat) (fallback : V) (k : Nat)
    (hL : L.length ≤ offset) (hC : C.length + offset ≤ k)
    (cover : ∀ v, v ∈ L ∨ ∃ x ∈ C, Ball A offset x v) : BurnCover A k := by
  refine ⟨fun i => if i.val < offset then centerAt L 0 fallback k i else centerAt C offset fallback k i, ?_⟩
  intro v
  rcases cover v with h | h
  · obtain ⟨j,hj,hget⟩ := List.mem_iff_getElem.mp h
    let i : Fin k := ⟨j, by omega⟩
    have hi : i.val < offset := by dsimp [i]; omega
    refine ⟨i, ?_⟩
    simp only [ite_eq_left hi]
    have hh : 0 ≤ i.val ∧ i.val-0 < L.length := by simpa [i] using hj
    unfold centerAt
    rw [dite_eq_left hh]
    simp only [Nat.sub_zero, i]
    rw [hget]
    exact ball_self A _ v
  · obtain ⟨x,hx,hb⟩ := h
    obtain ⟨j,hj,hget⟩ := List.mem_iff_getElem.mp hx
    let i : Fin k := ⟨j+offset,by omega⟩
    have hi : ¬ i.val < offset := by dsimp [i]; omega
    refine ⟨i, ?_⟩
    simp only [ite_eq_right hi]
    have hh : offset ≤ i.val ∧ i.val-offset < C.length := by dsimp [i]; omega
    unfold centerAt
    rw [dite_eq_left hh]
    have he : i.val-offset = j := by dsimp [i]; omega
    have hcv : C[i.val-offset] = x := by simpa [he] using hget
    rw [hcv]
    exact ball_mono A (by dsimp [i]; omega) hb

-- Two lists assigned radii starting at 1 and 1+length L, respectively.
theorem mixed_assignment (L C : List V) (fallback : V) (k : Nat)
    (hcap : L.length + C.length + 1 ≤ k) (hn : 1 ≤ L.length)
    (cover : ∀ v, (∃ x ∈ L, Ball A 1 x v) ∨ ∃ x ∈ C, Ball A 2 x v) : BurnCover A k := by
  refine ⟨fun i => if i.val < L.length+1 then centerAt L 1 fallback k i else centerAt C (L.length+1) fallback k i, ?_⟩
  intro v
  rcases cover v with h | h
  · obtain ⟨x,hx,hb⟩ := h
    obtain ⟨j,hj,hget⟩ := List.mem_iff_getElem.mp hx
    let i : Fin k := ⟨j+1,by omega⟩
    have hi : i.val < L.length+1 := by dsimp [i]; omega
    refine ⟨i, ?_⟩
    simp only [ite_eq_left hi]
    have hh : 1 ≤ i.val ∧ i.val-1 < L.length := by dsimp [i]; omega
    unfold centerAt
    rw [dite_eq_left hh]
    have he : i.val-1 = j := by simp [i]
    have hcv : L[i.val-1] = x := by simpa [he] using hget
    rw [hcv]
    exact ball_mono A (by dsimp [i]; omega) hb
  · obtain ⟨x,hx,hb⟩ := h
    obtain ⟨j,hj,hget⟩ := List.mem_iff_getElem.mp hx
    let i : Fin k := ⟨j+L.length+1,by omega⟩
    have hi : ¬ i.val < L.length+1 := by dsimp [i]; omega
    refine ⟨i, ?_⟩
    simp only [ite_eq_right hi]
    have hh : L.length+1 ≤ i.val ∧ i.val-(L.length+1) < C.length := by dsimp [i]; omega
    unfold centerAt
    rw [dite_eq_left hh]
    have he : i.val-(L.length+1) = j := by dsimp [i]; omega
    have hcv : C[i.val-(L.length+1)] = x := by simpa [he] using hget
    rw [hcv]
    exact ball_mono A (by dsimp [i]; omega) hb

-- Auxiliary graph on 2-labeled vertices: distinct vertices at distance at most 2.
def NearPair (x y : V) : Prop := x ≠ y ∧ (A x y ∨ ∃ z, A z x ∧ A z y)

theorem nearpair_ball (sym : ∀ x y, A x y → A y x) {x y : V} (h : NearPair A x y) :
    Ball A 2 x y := by
  rcases h.2 with he | ⟨z,hx,hy⟩
  · exact ball_mono A (by decide : 1 ≤ 2) (ball_edge A he)
  · exact ball_two A (sym _ _ hx) hy

theorem pair_midpoint {x y : V} (h : NearPair A x y) :
    ∃ z, Ball A 1 z x ∧ Ball A 1 z y := by
  rcases h.2 with he | ⟨z,hx,hy⟩
  · exact ⟨x,ball_self A 1 x,ball_edge A he⟩
  · exact ⟨z,ball_edge A hx,ball_edge A hy⟩

noncomputable def midpoint (fallback : V) (q : V × V) : V := by
  classical
  exact if h : ∃ z, Ball A 1 z q.1 ∧ Ball A 1 z q.2 then Classical.choose h else fallback

theorem midpoint_spec (fallback : V) (q : V × V) (h : NearPair A q.1 q.2) :
    Ball A 1 (midpoint A fallback q) q.1 ∧ Ball A 1 (midpoint A fallback q) q.2 := by
  classical
  unfold midpoint
  rw [dite_eq_left (pair_midpoint A h)]
  exact Classical.choose_spec (pair_midpoint A h)

-- The zero condition of a double Roman function with no 1-labels.
def DoubleRoman (D T : List V) : Prop := ∀ v, v ∈ D ∨ v ∈ T ∨ (∃ x ∈ D, A x v) ∨
    ∃ x ∈ T, ∃ y ∈ T, x ≠ y ∧ A x v ∧ A y v

-- At most two 2-labels and no 3-labels, both endpoints explicitly accounted for.
theorem double_small_one_pair (T : List V) (u w : V)
    (hT : ∀ v ∈ T, v = u ∨ v = w) (dr : DoubleRoman A [] T) : BurnCover A 2 := by
  refine ⟨fun i => if i.val = 0 then w else u, ?_⟩
  have hu : ∀ v, Ball A 1 u v → ∃ i : Fin 2, Ball A i.val ((fun i : Fin 2 => if i.val = 0 then w else u) i) v := by
    intro v h
    exact ⟨⟨1,by decide⟩,by simpa using h⟩
  have hw : ∃ i : Fin 2, Ball A i.val ((fun i : Fin 2 => if i.val = 0 then w else u) i) w :=
    ⟨⟨0,by decide⟩,by simpa using ball_self A 0 w⟩
  intro v
  rcases dr v with h | h | ⟨x,h,_⟩ | ⟨x,hx,y,hy,hn,hxv,hyv⟩
  · simp at h
  · rcases hT v h with rfl | rfl
    · exact hu v (ball_self A 1 v)
    · exact hw
  · simp at h
  · rcases hT x hx with rfl | rfl
    · exact hu v (ball_edge A hxv)
    · rcases hT y hy with rfl | rfl
      · exact hu v (ball_edge A hyv)
      · exact False.elim (hn rfl)

-- Four 2-labels and no 3-labels: one pair uses radius 2, the remaining
-- two vertices use radii 1 and 0. Every zero not adjacent to the first
-- pair must be adjacent to both remaining vertices.
theorem double_small_two_pairs (T : List V) (x y u w z : V)
    (hx : Ball A 1 z x) (hy : Ball A 1 z y)
    (hT : ∀ v ∈ T, (v = x ∨ v = y) ∨ (v = u ∨ v = w))
    (dr : DoubleRoman A [] T) : BurnCover A 3 := by
  refine ⟨fun i => if i.val=0 then w else if i.val=1 then u else z, ?_⟩
  let c : Fin 3 → V := fun i => if i.val=0 then w else if i.val=1 then u else z
  have hz : ∀ v, Ball A 2 z v → ∃ i : Fin 3, Ball A i.val (c i) v := by
    intro v h; exact ⟨⟨2,by decide⟩,by simpa [c] using h⟩
  have hu : ∀ v, Ball A 1 u v → ∃ i : Fin 3, Ball A i.val (c i) v := by
    intro v h; exact ⟨⟨1,by decide⟩,by simpa [c] using h⟩
  have hw : ∃ i : Fin 3, Ball A i.val (c i) w :=
    ⟨⟨0,by decide⟩,by simpa [c] using ball_self A 0 w⟩
  intro v
  change ∃ i : Fin 3, Ball A i.val (c i) v
  rcases dr v with h | h | ⟨t,h,_⟩ | ⟨t,ht,s,hs,hn,htv,hsv⟩
  · simp at h
  · rcases hT v h with (rfl | rfl) | (rfl | rfl)
    · exact hz v (ball_mono A (by decide : 1≤2) hx)
    · exact hz v (ball_mono A (by decide : 1≤2) hy)
    · exact hu v (ball_self A 1 v)
    · exact hw
  · simp at h
  · rcases hT t ht with (rfl | rfl) | (rfl | rfl)
    · exact hz v (ball_trans A hx (ball_edge A htv))
    · exact hz v (ball_trans A hy (ball_edge A htv))
    · exact hu v (ball_edge A htv)
    · rcases hT s hs with (rfl | rfl) | (rfl | rfl)
      · exact hz v (ball_trans A hx (ball_edge A hsv))
      · exact hz v (ball_trans A hy (ball_edge A hsv))
      · exact hu v (ball_edge A hsv)
      · exact False.elim (hn rfl)

end RomanBurning16

namespace RomanBurning16

variable {V : Type} (A : V → V → Prop)

theorem double_roman_cover [DecidableEq V] (sym : ∀ x y, A x y → A y x)
    (loopfree : ∀ v, ¬ A v v) (noiso : ∀ v, ∃ w, A v w)
    (fallback : V) (D T : List V) (nd : T.Nodup) (dr : DoubleRoman A D T) :
    BurnCover A (D.length + 2*T.length / 3 + 1) := by
  classical
  obtain ⟨P,U,hlen,hpair,hcover,hind⟩ := matching_partition (NearPair A) (fun v h => h.1 rfl) T nd
  let M := P.map (midpoint A fallback)
  let C := D ++ M
  let k := D.length + 2*T.length / 3 + 1
  have hM : M.length = P.length := by simp [M]
  have hC : C.length = D.length + P.length := by simp [C,hM]
  have hbudget : k = C.length + (P.length+2*U.length)/3 + 1 := by
    dsimp [k]; omega
  have pair_covered : ∀ v ∈ T, v ∉ U → ∃ z ∈ M, Ball A 1 z v := by
    intro v hv hnu
    rcases hcover v hv with hu | ⟨q,hq,eq⟩
    · exact False.elim (hnu hu)
    have hb := midpoint_spec A fallback q (hpair q hq)
    refine ⟨midpoint A fallback q,List.mem_map.mpr ⟨q,hq,rfl⟩,?_⟩
    rcases eq with e | e
    · exact e ▸ hb.1
    · exact e ▸ hb.2
  have mixcover : ∀ v, v ∉ U → (∃ z ∈ D, Ball A 1 z v) ∨ ∃ z ∈ M, Ball A 2 z v := by
    intro v hnu
    rcases dr v with hd | ht | ⟨x,hx,hxv⟩ | ⟨x,hx,y,hy,hn,hxv,hyv⟩
    · exact Or.inl ⟨v,hd,ball_self A 1 v⟩
    · obtain ⟨z,hz,hzv⟩ := pair_covered v ht hnu
      exact Or.inr ⟨z,hz,ball_mono A (by decide : 1≤2) hzv⟩
    · exact Or.inl ⟨x,hx,ball_edge A hxv⟩
    · have hnear : NearPair A x y := ⟨hn,Or.inr ⟨v,sym _ _ hxv,sym _ _ hyv⟩⟩
      by_cases hxu : x ∈ U
      · have hyu : y ∉ U := fun h => hind x hxu y h hnear
        obtain ⟨z,hz,hzy⟩ := pair_covered y hy hyu
        exact Or.inr ⟨z,hz,ball_trans A hzy (ball_edge A hyv)⟩
      · obtain ⟨z,hz,hzx⟩ := pair_covered x hx hxu
        exact Or.inr ⟨z,hz,ball_trans A hzx (ball_edge A hxv)⟩
  have base : ∀ v, v ∉ U → ∃ z ∈ C, Ball A 2 z v := by
    intro v hv
    rcases mixcover v hv with ⟨z,hz,hb⟩ | ⟨z,hz,hb⟩
    · exact ⟨z,List.mem_append.mpr (Or.inl hz),ball_mono A (by decide : 1≤2) hb⟩
    · exact ⟨z,List.mem_append.mpr (Or.inr hz),hb⟩
  have nearU : ∀ v ∈ U, ∃ z ∈ C, Ball A 3 z v := by
    intro v hv
    obtain ⟨w,hvw⟩ := noiso v
    have hne : v ≠ w := fun e => loopfree v (e ▸ hvw)
    have frompair : ∀ x ∈ T, NearPair A x v → ∃ z ∈ C, Ball A 3 z v := by
      intro x hx hn
      have hxu : x ∉ U := fun h => hind x h v hv hn
      obtain ⟨z,hz,hzx⟩ := pair_covered x hx hxu
      exact ⟨z,List.mem_append.mpr (Or.inr hz),ball_trans A hzx (nearpair_ball A sym hn)⟩
    rcases dr w with hd | ht | ⟨x,hx,hxw⟩ | ⟨x,hx,y,hy,hxy,hxw,hyw⟩
    · exact ⟨w,List.mem_append.mpr (Or.inl hd),ball_mono A (by decide : 1≤3) (ball_edge A (sym _ _ hvw))⟩
    · exact frompair w ht ⟨Ne.symm hne,Or.inl (sym _ _ hvw)⟩
    · exact ⟨x,List.mem_append.mpr (Or.inl hx),ball_mono A (by decide : 2≤3) (ball_two A hxw (sym _ _ hvw))⟩
    · by_cases hxv : x = v
      · have hyv : y ≠ v := by intro e; exact hxy (hxv.trans e.symm)
        exact frompair y hy ⟨hyv,Or.inr ⟨w,sym _ _ hyw,sym _ _ hvw⟩⟩
      · exact frompair x hx ⟨hxv,Or.inr ⟨w,sym _ _ hxw,sym _ _ hvw⟩⟩
  by_cases hlarge : 6 ≤ P.length + 2*U.length
  · have hcap : C.length+3 ≤ k := by omega
    refine ⟨centerAt C 3 fallback k,?_⟩
    intro v
    apply center_assignment A C 3 fallback k hcap v
    by_cases hu : v ∈ U
    · exact nearU v hu
    · obtain ⟨z,hz,hb⟩ := base v hu
      exact ⟨z,hz,ball_mono A (by decide : 2≤3) hb⟩
  by_cases hmed : 3 ≤ P.length + 2*U.length
  · apply split_assignment A U C 2 fallback k (by omega) (by omega)
    intro v
    by_cases hu : v ∈ U
    · exact Or.inl hu
    · exact Or.inr (base v hu)
  by_cases hp : P.length = 0
  · have hp' : P = [] := List.length_eq_zero_iff.mp hp
    have hU : U.length ≤ 1 := by omega
    have hcap : D.length+1 ≤ k := by omega
    have hbase : ∀ v, v ∉ U → ∃ z ∈ D, Ball A 1 z v := by
      intro v hv
      rcases mixcover v hv with h | ⟨z,hz,_⟩
      · exact h
      · simp [M,hp'] at hz
    apply split_assignment A U D 1 fallback k hU hcap
    intro v
    by_cases hu : v ∈ U
    · exact Or.inl hu
    · exact Or.inr (hbase v hu)
  have hU : U = [] := List.length_eq_zero_iff.mp (by omega)
  have allmix : ∀ v, (∃ z ∈ D, Ball A 1 z v) ∨ ∃ z ∈ M, Ball A 2 z v := by
    intro v; exact mixcover v (by simp [hU])
  by_cases hd : 1 ≤ D.length
  · exact mixed_assignment A D M fallback k (by omega) hd allmix
  have hd' : D = [] := List.length_eq_zero_iff.mp (by omega)
  have hT : ∀ v ∈ T, ∃ q ∈ P, v = q.1 ∨ v = q.2 := by
    intro v hv
    have h := hcover v hv
    simpa [hU] using h
  have dr' : DoubleRoman A [] T := by simpa [hd'] using dr
  cases P with
  | nil => simp at hp
  | cons q qs =>
    cases qs with
    | nil =>
      have hk : k = 2 := by simp at hlen; omega
      have ht' : ∀ v ∈ T, v = q.1 ∨ v = q.2 := by
        intro v hv
        simpa using hT v hv
      change BurnCover A k
      rw [hk]
      exact double_small_one_pair A T q.1 q.2 ht' dr'
    | cons q' qs' =>
      have hqs : qs' = [] := List.length_eq_zero_iff.mp (by simp at hlarge hmed; omega)
      subst qs'
      have hk : k = 3 := by simp at hlen; omega
      have ht' : ∀ v ∈ T, (v = q.1 ∨ v = q.2) ∨ (v = q'.1 ∨ v = q'.2) := by
        intro v hv
        obtain ⟨r,hr,he⟩ := hT v hv
        simp only [List.mem_cons,List.mem_nil_iff,or_false] at hr
        rcases hr with rfl | rfl
        · exact Or.inl he
        · exact Or.inr he
      have hb := midpoint_spec A fallback q (hpair q (by simp))
      change BurnCover A k
      rw [hk]
      exact double_small_two_pairs A T q.1 q.2 q'.1 q'.2 _ hb.1 hb.2 ht' dr'

theorem double_roman_lower_bound [DecidableEq V] (sym : ∀ x y, A x y → A y x)
    (loopfree : ∀ v, ¬ A v v) (noiso : ∀ v, ∃ w, A v w)
    (fallback : V) (D T : List V) (nd : T.Nodup) (dr : DoubleRoman A D T)
    (b : Nat) (minimal : ∀ k, BurnCover A k → b ≤ k) :
    3*b ≤ 3*D.length + 2*T.length + 3 := by
  have h := minimal _ (double_roman_cover A sym loopfree noiso fallback D T nd dr)
  omega

#print axioms double_roman_cover
#print axioms double_roman_lower_bound
end RomanBurning16

namespace RomanBurning16

variable {V : Type} (A : V → V → Prop)

-- Full double Roman condition, allowing label 1.
def DoubleRomanAll (D T S : List V) : Prop :=
  (∀ v, v ∈ D ∨ v ∈ T ∨ v ∈ S ∨ (∃ x ∈ D, A x v) ∨
    ∃ x ∈ T, ∃ y ∈ T, x ≠ y ∧ A x v ∧ A y v) ∧
  (∀ v ∈ S, (∃ x ∈ D, A x v) ∨ ∃ x ∈ T, A x v)

-- Eliminate 1-labels without increasing weight: either erase a 1 adjacent
-- to a 3, or promote an adjacent 2 to 3 while erasing the 1.
theorem normalize_double_roman [DecidableEq V] (D T S : List V) (nd : T.Nodup)
    (dr : DoubleRomanAll A D T S) :
    ∃ D' T' : List V, T'.Nodup ∧ DoubleRoman A D' T' ∧
      3*D'.length + 2*T'.length ≤ 3*D.length + 2*T.length + S.length := by
  cases S with
  | nil =>
    refine ⟨D,T,nd,?_,by simp⟩
    intro v
    rcases dr.1 v with h | h | h | h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
    · simp at h
    · exact Or.inr (Or.inr (Or.inl h))
    · exact Or.inr (Or.inr (Or.inr h))
  | cons u S =>
    rcases dr.2 u (by simp) with hD | ⟨x,hx,hxu⟩
    · have hnew : DoubleRomanAll A D T S := by
        constructor
        · intro v
          rcases dr.1 v with h | h | h | h | h
          · exact Or.inl h
          · exact Or.inr (Or.inl h)
          · rcases List.mem_cons.mp h with e | h
            · exact Or.inr (Or.inr (Or.inr (Or.inl (e ▸ hD))))
            · exact Or.inr (Or.inr (Or.inl h))
          · exact Or.inr (Or.inr (Or.inr (Or.inl h)))
          · exact Or.inr (Or.inr (Or.inr (Or.inr h)))
        · intro v hv; exact dr.2 v (by simp [hv])
      obtain ⟨D',T',hn,hr,hw⟩ := normalize_double_roman D T S nd hnew
      exact ⟨D',T',hn,hr,by simp; omega⟩
    · let Dn := x::D
      let Tn := T.erase x
      have hlen : Tn.length + 1 = T.length := by
        have hp := List.length_pos_of_mem hx
        simp [Tn,List.length_erase_of_mem hx]; omega
      have grow : ∀ v, v ∈ D → v ∈ Dn := by intro v hv; simp [Dn,hv]
      have liftedD : ∀ v, (∃ y ∈ D, A y v) → ∃ y ∈ Dn, A y v := by
        intro v h; obtain ⟨y,hy,hyv⟩ := h; exact ⟨y,grow y hy,hyv⟩
      have oldT : ∀ v ∈ T, v ∈ Dn ∨ v ∈ Tn := by
        intro v hv
        by_cases e : v=x
        · exact Or.inl (by simp [Dn,e])
        · exact Or.inr ((List.mem_erase_of_ne e).mpr hv)
      have hnew : DoubleRomanAll A Dn Tn S := by
        constructor
        · intro v
          rcases dr.1 v with h | h | h | h | ⟨y,hy,z,hz,hn,hyv,hzv⟩
          · exact Or.inl (grow v h)
          · rcases oldT v h with hv | hv
            · exact Or.inl hv
            · exact Or.inr (Or.inl hv)
          · rcases List.mem_cons.mp h with e | hv
            · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨x,by simp [Dn],e ▸ hxu⟩)))
            · exact Or.inr (Or.inr (Or.inl hv))
          · exact Or.inr (Or.inr (Or.inr (Or.inl (liftedD v h))))
          · rcases oldT y hy with hdy | hty
            · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨y,hdy,hyv⟩)))
            · rcases oldT z hz with hdz | htz
              · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨z,hdz,hzv⟩)))
              · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨y,hty,z,htz,hn,hyv,hzv⟩)))
        · intro v hv
          rcases dr.2 v (by simp [hv]) with h | ⟨y,hy,hyv⟩
          · exact Or.inl (liftedD v h)
          · rcases oldT y hy with hdy | hty
            · exact Or.inl ⟨y,hdy,hyv⟩
            · exact Or.inr ⟨y,hty,hyv⟩
      obtain ⟨D',T',hn,hr,hw⟩ := normalize_double_roman Dn Tn S (nd.erase x) hnew
      have hDlen : Dn.length = D.length+1 := by simp [Dn]
      exact ⟨D',T',hn,hr,by simp; omega⟩
termination_by S.length

theorem double_roman_all_lower_bound [DecidableEq V] (sym : ∀ x y, A x y → A y x)
    (loopfree : ∀ v, ¬ A v v) (noiso : ∀ v, ∃ w, A v w)
    (fallback : V) (D T S : List V) (nd : T.Nodup) (dr : DoubleRomanAll A D T S)
    (b : Nat) (minimal : ∀ k, BurnCover A k → b ≤ k) :
    3*b ≤ 3*D.length + 2*T.length + S.length + 3 := by
  obtain ⟨D',T',hn,hr,hw⟩ := normalize_double_roman A D T S nd dr
  have h := double_roman_lower_bound A sym loopfree noiso fallback D' T' hn hr b minimal
  omega

#print axioms normalize_double_roman
#print axioms double_roman_all_lower_bound
end RomanBurning16
