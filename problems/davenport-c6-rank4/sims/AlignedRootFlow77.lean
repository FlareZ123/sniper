import Std

namespace AlignedRootFlow77

-- An integer bounded-flow lemma for the directed K4, independent of p.
-- Edge order c=12, v=23, d=34, z=13, w=24, u=14.
theorem box_difference (ls us lt ut ld ud : Int)
    (hs : ls ≤ us) (ht : lt ≤ ut) (hd : ld ≤ ud)
    (h1 : ls ≤ ut+ud) (h2 : lt+ld ≤ us) :
    ∃ s t : Int, ls ≤ s ∧ s ≤ us ∧ lt ≤ t ∧ t ≤ ut ∧ ld ≤ s-t ∧ s-t ≤ ud := by
  let t := max lt (ls-ud)
  let s := max ls (t+ld)
  refine ⟨s,t,?_,?_,?_,?_,?_,?_⟩ <;> dsimp [s,t] <;> omega

theorem bounded_flow (C V D Z W U A B R : Int)
    (hc : 0 ≤ C) (hv : 0 ≤ V) (hd : 0 ≤ D)
    (hz : 0 ≤ Z) (hw : 0 ≤ W) (hu : 0 ≤ U)
    (hs : max 0 (A-U) ≤ min A (C+Z))
    (ht : max (-B) (-V) ≤ min (W-B) C)
    (hdi : max 0 R ≤ min (R+D) (V+Z))
    (h1 : max 0 (A-U) ≤ min (W-B) C + min (R+D) (V+Z))
    (h2 : max (-B) (-V) + max 0 R ≤ min A (C+Z)) :
    ∃ c v d z w u : Int,
      (0≤c ∧ c≤C) ∧ (0≤v ∧ v≤V) ∧ (0≤d ∧ d≤D) ∧
      (0≤z ∧ z≤Z) ∧ (0≤w ∧ w≤W) ∧ (0≤u ∧ u≤U) ∧
      c+z+u=A ∧ v+w-c=B ∧ d-v-z= -R := by
  obtain ⟨s,t,hls,hus,hlt,hut,hld,hud⟩ :=
    box_difference (max 0 (A-U)) (min A (C+Z)) (max (-B) (-V)) (min (W-B) C)
      (max 0 R) (min (R+D) (V+Z)) hs ht hdi h1 h2
  let c := max 0 (max (s-Z) t)
  have hcb : 0≤c ∧ c≤C ∧ c≤s ∧ s-Z≤c ∧ t≤c ∧ c≤t+V := by
    dsimp [c]
    omega
  refine ⟨c,c-t,s-t-R,s-c,B+t,A-s,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> omega

-- A proper nonempty zero selection with a partial edge. Divisibility is
-- expressed by integral net flows divisible by p, not by an unchecked search.
def PartialZero (p C V D Z W U : Int) : Prop :=
  ∃ c v d z w u : Int,
    (0≤c ∧ c≤C) ∧ (0≤v ∧ v≤V) ∧ (0≤d ∧ d≤D) ∧
    (0≤z ∧ z≤Z) ∧ (0≤w ∧ w≤W) ∧ (0≤u ∧ u≤U) ∧
    (p ∣ c+z+u) ∧ (p ∣ v+w-c) ∧ (p ∣ d-v-z) ∧
    ((0<c ∧ c<C) ∨ (0<v ∧ v<V) ∨ (0<d ∧ d<D) ∨
     (0<z ∧ z<Z) ∨ (0<w ∧ w<W) ∨ (0<u ∧ u<U))

-- Common multiplicity assumptions: all six roots occur, with at most
-- p-3 copies each, and their total is at least 3p-3.
def Base (p C V D Z W U : Int) : Prop :=
  5≤p ∧ (1≤C ∧ C≤p-3) ∧ (1≤V ∧ V≤p-3) ∧ (1≤D ∧ D≤p-3) ∧
  (1≤Z ∧ Z≤p-3) ∧ (1≤W ∧ W≤p-3) ∧ (1≤U ∧ U≤p-3) ∧
  3*p-3≤C+V+D+Z+W+U

-- Demand [0, 1, 0, -1]; edge V is forced partial.
theorem partial_0 (p C V D Z W U : Int) (base : Base p C V D Z W U)
    (h : (2 ≤ V) ∧ (p+1 ≤ V+W) ∧ (p ≤ D+W) ∧ (p ≤ D+W+U)) :
    PartialZero p C V D Z W U := by
  unfold Base at base
  obtain ⟨c,v,d,z,w,u,hc,hv,hd,hz,hw,hu,hA,hB,hR⟩ :=
    bounded_flow (C) (V-2) (D) (Z) (W) (U) (0) ((1*p) - 1) (0 - 1)
      (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
      (by omega) (by omega) (by omega) (by omega) (by omega)
  refine ⟨(c),(v+1),(d),(z),(w),(u),?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · exact ⟨(0:Int), by omega⟩
  · exact ⟨(1:Int), by omega⟩
  · exact ⟨(0:Int), by omega⟩
  · exact Or.inr (Or.inl ⟨by omega,by omega⟩)

-- Demand [1, 0, 0, -1]; edge C is forced partial.
theorem partial_3 (p C V D Z W U : Int) (base : Base p C V D Z W U)
    (h : (2 ≤ C) ∧ (p+1 ≤ C+Z+U) ∧ (p+1 ≤ C+D+U) ∧ (p ≤ D+W+U)) :
    PartialZero p C V D Z W U := by
  unfold Base at base
  obtain ⟨c,v,d,z,w,u,hc,hv,hd,hz,hw,hu,hA,hB,hR⟩ :=
    bounded_flow (C-2) (V) (D) (Z) (W) (U) ((1*p) - 1) (0 + 1) (0)
      (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
      (by omega) (by omega) (by omega) (by omega) (by omega)
  refine ⟨(c+1),(v),(d),(z),(w),(u),?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · exact ⟨(1:Int), by omega⟩
  · exact ⟨(0:Int), by omega⟩
  · exact ⟨(0:Int), by omega⟩
  · exact Or.inl ⟨by omega,by omega⟩

-- Demand [1, 0, 0, -1]; edge V is forced partial.
theorem partial_4 (p C V D Z W U : Int) (base : Base p C V D Z W U)
    (h : (2 ≤ V) ∧ (p ≤ C+Z+U) ∧ (p+1 ≤ C+D+U) ∧ (p ≤ D+W+U)) :
    PartialZero p C V D Z W U := by
  unfold Base at base
  obtain ⟨c,v,d,z,w,u,hc,hv,hd,hz,hw,hu,hA,hB,hR⟩ :=
    bounded_flow (C) (V-2) (D) (Z) (W) (U) ((1*p)) (0 - 1) (0 - 1)
      (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
      (by omega) (by omega) (by omega) (by omega) (by omega)
  refine ⟨(c),(v+1),(d),(z),(w),(u),?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · exact ⟨(1:Int), by omega⟩
  · exact ⟨(0:Int), by omega⟩
  · exact ⟨(0:Int), by omega⟩
  · exact Or.inr (Or.inl ⟨by omega,by omega⟩)

-- Demand [1, 0, 0, -1]; edge D is forced partial.
theorem partial_5 (p C V D Z W U : Int) (base : Base p C V D Z W U)
    (h : (2 ≤ D) ∧ (p ≤ C+Z+U) ∧ (p+1 ≤ C+D+U) ∧ (p+1 ≤ D+W+U)) :
    PartialZero p C V D Z W U := by
  unfold Base at base
  obtain ⟨c,v,d,z,w,u,hc,hv,hd,hz,hw,hu,hA,hB,hR⟩ :=
    bounded_flow (C) (V) (D-2) (Z) (W) (U) ((1*p)) (0) (0 + 1)
      (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
      (by omega) (by omega) (by omega) (by omega) (by omega)
  refine ⟨(c),(v),(d+1),(z),(w),(u),?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · exact ⟨(1:Int), by omega⟩
  · exact ⟨(0:Int), by omega⟩
  · exact ⟨(0:Int), by omega⟩
  · exact Or.inr (Or.inr (Or.inl ⟨by omega,by omega⟩))

-- Demand [1, 0, 0, -1]; edge Z is forced partial.
theorem partial_6 (p C V D Z W U : Int) (base : Base p C V D Z W U)
    (h : (2 ≤ Z) ∧ (p+1 ≤ C+Z+U) ∧ (p ≤ C+D+U) ∧ (p ≤ D+W+U)) :
    PartialZero p C V D Z W U := by
  unfold Base at base
  obtain ⟨c,v,d,z,w,u,hc,hv,hd,hz,hw,hu,hA,hB,hR⟩ :=
    bounded_flow (C) (V) (D) (Z-2) (W) (U) ((1*p) - 1) (0) (0 - 1)
      (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
      (by omega) (by omega) (by omega) (by omega) (by omega)
  refine ⟨(c),(v),(d),(z+1),(w),(u),?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · exact ⟨(1:Int), by omega⟩
  · exact ⟨(0:Int), by omega⟩
  · exact ⟨(0:Int), by omega⟩
  · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨by omega,by omega⟩)))

-- Demand [1, 0, 0, -1]; edge W is forced partial.
theorem partial_7 (p C V D Z W U : Int) (base : Base p C V D Z W U)
    (h : (2 ≤ W) ∧ (p ≤ C+Z+U) ∧ (p ≤ C+D+U) ∧ (p+1 ≤ D+W+U)) :
    PartialZero p C V D Z W U := by
  unfold Base at base
  obtain ⟨c,v,d,z,w,u,hc,hv,hd,hz,hw,hu,hA,hB,hR⟩ :=
    bounded_flow (C) (V) (D) (Z) (W-2) (U) ((1*p)) (0 - 1) (0)
      (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
      (by omega) (by omega) (by omega) (by omega) (by omega)
  refine ⟨(c),(v),(d),(z),(w+1),(u),?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · exact ⟨(1:Int), by omega⟩
  · exact ⟨(0:Int), by omega⟩
  · exact ⟨(0:Int), by omega⟩
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨by omega,by omega⟩))))

-- Demand [1, 0, -1, 0]; edge C is forced partial.
theorem partial_9 (p C V D Z W U : Int) (base : Base p C V D Z W U)
    (h : (2 ≤ C) ∧ (p+1 ≤ C+Z+U) ∧ (p+1 ≤ C+Z) ∧ (p ≤ V+Z)) :
    PartialZero p C V D Z W U := by
  unfold Base at base
  obtain ⟨c,v,d,z,w,u,hc,hv,hd,hz,hw,hu,hA,hB,hR⟩ :=
    bounded_flow (C-2) (V) (D) (Z) (W) (U) ((1*p) - 1) (0 + 1) ((1*p))
      (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
      (by omega) (by omega) (by omega) (by omega) (by omega)
  refine ⟨(c+1),(v),(d),(z),(w),(u),?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · exact ⟨(1:Int), by omega⟩
  · exact ⟨(0:Int), by omega⟩
  · exact ⟨(-1:Int), by omega⟩
  · exact Or.inl ⟨by omega,by omega⟩

-- Demand [1, 0, -1, 0]; edge V is forced partial.
theorem partial_10 (p C V D Z W U : Int) (base : Base p C V D Z W U)
    (h : (2 ≤ V) ∧ (p ≤ C+Z+U) ∧ (p ≤ C+Z) ∧ (p+1 ≤ V+Z)) :
    PartialZero p C V D Z W U := by
  unfold Base at base
  obtain ⟨c,v,d,z,w,u,hc,hv,hd,hz,hw,hu,hA,hB,hR⟩ :=
    bounded_flow (C) (V-2) (D) (Z) (W) (U) ((1*p)) (0 - 1) ((1*p) - 1)
      (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
      (by omega) (by omega) (by omega) (by omega) (by omega)
  refine ⟨(c),(v+1),(d),(z),(w),(u),?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · exact ⟨(1:Int), by omega⟩
  · exact ⟨(0:Int), by omega⟩
  · exact ⟨(-1:Int), by omega⟩
  · exact Or.inr (Or.inl ⟨by omega,by omega⟩)

-- Demand [1, 1, -1, -1]; edge C is forced partial.
theorem partial_18 (p C V D Z W U : Int) (base : Base p C V D Z W U)
    (h : (2 ≤ C) ∧ (p+1 ≤ C+Z+U) ∧ (p+1 ≤ V+W) ∧ (2*p ≤ V+Z+W+U) ∧ (p ≤ D+W+U) ∧ (p ≤ V+Z)) :
    PartialZero p C V D Z W U := by
  unfold Base at base
  obtain ⟨c,v,d,z,w,u,hc,hv,hd,hz,hw,hu,hA,hB,hR⟩ :=
    bounded_flow (C-2) (V) (D) (Z) (W) (U) ((1*p) - 1) ((1*p) + 1) ((1*p))
      (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
      (by omega) (by omega) (by omega) (by omega) (by omega)
  refine ⟨(c+1),(v),(d),(z),(w),(u),?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · exact ⟨(1:Int), by omega⟩
  · exact ⟨(1:Int), by omega⟩
  · exact ⟨(-1:Int), by omega⟩
  · exact Or.inl ⟨by omega,by omega⟩

-- Demand [1, 1, -1, -1]; edge V is forced partial.
theorem partial_19 (p C V D Z W U : Int) (base : Base p C V D Z W U)
    (h : (2 ≤ V) ∧ (p ≤ C+Z+U) ∧ (p+1 ≤ V+W) ∧ (2*p+1 ≤ V+Z+W+U) ∧ (p ≤ D+W+U) ∧ (p+1 ≤ V+Z)) :
    PartialZero p C V D Z W U := by
  unfold Base at base
  obtain ⟨c,v,d,z,w,u,hc,hv,hd,hz,hw,hu,hA,hB,hR⟩ :=
    bounded_flow (C) (V-2) (D) (Z) (W) (U) ((1*p)) ((1*p) - 1) ((1*p) - 1)
      (by omega) (by omega) (by omega) (by omega) (by omega) (by omega)
      (by omega) (by omega) (by omega) (by omega) (by omega)
  refine ⟨(c),(v+1),(d),(z),(w),(u),?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
  · omega
  · omega
  · omega
  · omega
  · omega
  · omega
  · exact ⟨(1:Int), by omega⟩
  · exact ⟨(1:Int), by omega⟩
  · exact ⟨(-1:Int), by omega⟩
  · exact Or.inr (Or.inl ⟨by omega,by omega⟩)

theorem saturated_root_partial (p C V D Z W U : Int)
    (base : Base p C V D Z W U) : PartialZero p C V D Z W U := by
  apply Classical.byContradiction
  intro h
  have h0 : (V ≤ 1) ∨ (V+W ≤ p) ∨ (D+W+1 ≤ p) ∨ (D+W+U+1 ≤ p) := by
    have hn : ¬ ((2 ≤ V) ∧ (p+1 ≤ V+W) ∧ (p ≤ D+W) ∧ (p ≤ D+W+U)) := fun hcond => h (partial_0 p C V D Z W U base hcond)
    clear h base 
    omega
  have h3 : (C ≤ 1) ∨ (C+Z+U ≤ p) ∨ (C+D+U ≤ p) ∨ (D+W+U+1 ≤ p) := by
    have hn : ¬ ((2 ≤ C) ∧ (p+1 ≤ C+Z+U) ∧ (p+1 ≤ C+D+U) ∧ (p ≤ D+W+U)) := fun hcond => h (partial_3 p C V D Z W U base hcond)
    clear h base h0
    omega
  have h4 : (V ≤ 1) ∨ (C+Z+U+1 ≤ p) ∨ (C+D+U ≤ p) ∨ (D+W+U+1 ≤ p) := by
    have hn : ¬ ((2 ≤ V) ∧ (p ≤ C+Z+U) ∧ (p+1 ≤ C+D+U) ∧ (p ≤ D+W+U)) := fun hcond => h (partial_4 p C V D Z W U base hcond)
    clear h base h0 h3
    omega
  have h5 : (D ≤ 1) ∨ (C+Z+U+1 ≤ p) ∨ (C+D+U ≤ p) ∨ (D+W+U ≤ p) := by
    have hn : ¬ ((2 ≤ D) ∧ (p ≤ C+Z+U) ∧ (p+1 ≤ C+D+U) ∧ (p+1 ≤ D+W+U)) := fun hcond => h (partial_5 p C V D Z W U base hcond)
    clear h base h0 h3 h4
    omega
  have h6 : (Z ≤ 1) ∨ (C+Z+U ≤ p) ∨ (C+D+U+1 ≤ p) ∨ (D+W+U+1 ≤ p) := by
    have hn : ¬ ((2 ≤ Z) ∧ (p+1 ≤ C+Z+U) ∧ (p ≤ C+D+U) ∧ (p ≤ D+W+U)) := fun hcond => h (partial_6 p C V D Z W U base hcond)
    clear h base h0 h3 h4 h5
    omega
  have h7 : (W ≤ 1) ∨ (C+Z+U+1 ≤ p) ∨ (C+D+U+1 ≤ p) ∨ (D+W+U ≤ p) := by
    have hn : ¬ ((2 ≤ W) ∧ (p ≤ C+Z+U) ∧ (p ≤ C+D+U) ∧ (p+1 ≤ D+W+U)) := fun hcond => h (partial_7 p C V D Z W U base hcond)
    clear h base h0 h3 h4 h5 h6
    omega
  have h9 : (C ≤ 1) ∨ (C+Z+U ≤ p) ∨ (C+Z ≤ p) ∨ (V+Z+1 ≤ p) := by
    have hn : ¬ ((2 ≤ C) ∧ (p+1 ≤ C+Z+U) ∧ (p+1 ≤ C+Z) ∧ (p ≤ V+Z)) := fun hcond => h (partial_9 p C V D Z W U base hcond)
    clear h base h0 h3 h4 h5 h6 h7
    omega
  have h10 : (V ≤ 1) ∨ (C+Z+U+1 ≤ p) ∨ (C+Z+1 ≤ p) ∨ (V+Z ≤ p) := by
    have hn : ¬ ((2 ≤ V) ∧ (p ≤ C+Z+U) ∧ (p ≤ C+Z) ∧ (p+1 ≤ V+Z)) := fun hcond => h (partial_10 p C V D Z W U base hcond)
    clear h base h0 h3 h4 h5 h6 h7 h9
    omega
  have h18 : (C ≤ 1) ∨ (C+Z+U ≤ p) ∨ (V+W ≤ p) ∨ (V+Z+W+U+1 ≤ 2*p) ∨ (D+W+U+1 ≤ p) ∨ (V+Z+1 ≤ p) := by
    have hn : ¬ ((2 ≤ C) ∧ (p+1 ≤ C+Z+U) ∧ (p+1 ≤ V+W) ∧ (2*p ≤ V+Z+W+U) ∧ (p ≤ D+W+U) ∧ (p ≤ V+Z)) := fun hcond => h (partial_18 p C V D Z W U base hcond)
    clear h base h0 h3 h4 h5 h6 h7 h9 h10
    omega
  have h19 : (V ≤ 1) ∨ (C+Z+U+1 ≤ p) ∨ (V+W ≤ p) ∨ (V+Z+W+U ≤ 2*p) ∨ (D+W+U+1 ≤ p) ∨ (V+Z ≤ p) := by
    have hn : ¬ ((2 ≤ V) ∧ (p ≤ C+Z+U) ∧ (p+1 ≤ V+W) ∧ (2*p+1 ≤ V+Z+W+U) ∧ (p ≤ D+W+U) ∧ (p+1 ≤ V+Z)) := fun hcond => h (partial_19 p C V D Z W U base hcond)
    clear h base h0 h3 h4 h5 h6 h7 h9 h10 h18
    omega
  clear h
  unfold Base at base
  rcases h0 with h0_0 | h0_1 | h0_2 | h0_3
  · rcases h3 with h3_0 | h3_1 | h3_2 | h3_3
    · rcases h5 with h5_0 | h5_1 | h5_2 | h5_3
      · clear h4 h6 h7 h9 h10 h18 h19
        omega
      · clear h4 h6 h7 h9 h10 h18 h19
        omega
      · clear h4 h6 h7 h9 h10 h18 h19
        omega
      · clear h4 h6 h7 h9 h10 h18 h19
        omega
    · clear h4 h5 h6 h7 h9 h10 h18 h19
      omega
    · clear h4 h5 h6 h7 h9 h10 h18 h19
      omega
    · clear h4 h5 h6 h7 h9 h10 h18 h19
      omega
  · rcases h7 with h7_0 | h7_1 | h7_2 | h7_3
    · rcases h3 with h3_0 | h3_1 | h3_2 | h3_3
      · rcases h4 with h4_0 | h4_1 | h4_2 | h4_3
        · clear h5 h6 h9 h10 h18 h19
          omega
        · clear h5 h6 h9 h10 h18 h19
          omega
        · clear h5 h6 h9 h10 h18 h19
          omega
        · clear h5 h6 h9 h10 h18 h19
          omega
      · clear h4 h5 h6 h9 h10 h18 h19
        omega
      · clear h4 h5 h6 h9 h10 h18 h19
        omega
      · rcases h9 with h9_0 | h9_1 | h9_2 | h9_3
        · clear h4 h5 h6 h10 h18 h19
          omega
        · clear h4 h5 h6 h10 h18 h19
          omega
        · clear h4 h5 h6 h10 h18 h19
          omega
        · clear h4 h5 h6 h10 h18 h19
          omega
    · clear h3 h4 h5 h6 h9 h10 h18 h19
      omega
    · clear h3 h4 h5 h6 h9 h10 h18 h19
      omega
    · rcases h6 with h6_0 | h6_1 | h6_2 | h6_3
      · clear h3 h4 h5 h9 h10 h18 h19
        omega
      · clear h3 h4 h5 h9 h10 h18 h19
        omega
      · clear h3 h4 h5 h9 h10 h18 h19
        omega
      · rcases h9 with h9_0 | h9_1 | h9_2 | h9_3
        · clear h3 h4 h5 h10 h18 h19
          omega
        · clear h3 h4 h5 h10 h18 h19
          omega
        · clear h3 h4 h5 h10 h18 h19
          omega
        · clear h3 h4 h5 h10 h18 h19
          omega
  · rcases h3 with h3_0 | h3_1 | h3_2 | h3_3
    · rcases h4 with h4_0 | h4_1 | h4_2 | h4_3
      · clear h5 h6 h7 h9 h10 h18 h19
        omega
      · clear h5 h6 h7 h9 h10 h18 h19
        omega
      · rcases h6 with h6_0 | h6_1 | h6_2 | h6_3
        · clear h5 h7 h9 h10 h18 h19
          omega
        · clear h5 h7 h9 h10 h18 h19
          omega
        · rcases h19 with h19_0 | h19_1 | h19_2 | h19_3 | h19_4 | h19_5
          · clear h5 h7 h9 h10 h18
            omega
          · clear h5 h7 h9 h10 h18
            omega
          · clear h5 h7 h9 h10 h18
            omega
          · clear h5 h7 h9 h10 h18
            omega
          · clear h5 h7 h9 h10 h18
            omega
          · clear h5 h7 h9 h10 h18
            omega
        · clear h5 h7 h9 h10 h18 h19
          omega
      · clear h5 h6 h7 h9 h10 h18 h19
        omega
    · clear h4 h5 h6 h7 h9 h10 h18 h19
      omega
    · rcases h6 with h6_0 | h6_1 | h6_2 | h6_3
      · clear h4 h5 h7 h9 h10 h18 h19
        omega
      · clear h4 h5 h7 h9 h10 h18 h19
        omega
      · rcases h10 with h10_0 | h10_1 | h10_2 | h10_3
        · clear h4 h5 h7 h9 h18 h19
          omega
        · clear h4 h5 h7 h9 h18 h19
          omega
        · rcases h18 with h18_0 | h18_1 | h18_2 | h18_3 | h18_4 | h18_5
          · rcases h19 with h19_0 | h19_1 | h19_2 | h19_3 | h19_4 | h19_5
            · clear h4 h5 h7 h9
              omega
            · clear h4 h5 h7 h9
              omega
            · clear h4 h5 h7 h9
              omega
            · clear h4 h5 h7 h9
              omega
            · clear h4 h5 h7 h9
              omega
            · clear h4 h5 h7 h9
              omega
          · clear h4 h5 h7 h9 h19
            omega
          · clear h4 h5 h7 h9 h19
            omega
          · clear h4 h5 h7 h9 h19
            omega
          · clear h4 h5 h7 h9 h19
            omega
          · clear h4 h5 h7 h9 h19
            omega
        · clear h4 h5 h7 h9 h18 h19
          omega
      · rcases h9 with h9_0 | h9_1 | h9_2 | h9_3
        · clear h4 h5 h7 h10 h18 h19
          omega
        · clear h4 h5 h7 h10 h18 h19
          omega
        · clear h4 h5 h7 h10 h18 h19
          omega
        · clear h4 h5 h7 h10 h18 h19
          omega
    · rcases h9 with h9_0 | h9_1 | h9_2 | h9_3
      · clear h4 h5 h6 h7 h10 h18 h19
        omega
      · clear h4 h5 h6 h7 h10 h18 h19
        omega
      · clear h4 h5 h6 h7 h10 h18 h19
        omega
      · clear h4 h5 h6 h7 h10 h18 h19
        omega
  · rcases h9 with h9_0 | h9_1 | h9_2 | h9_3
    · clear h3 h4 h5 h6 h7 h10 h18 h19
      omega
    · clear h3 h4 h5 h6 h7 h10 h18 h19
      omega
    · clear h3 h4 h5 h6 h7 h10 h18 h19
      omega
    · clear h3 h4 h5 h6 h7 h10 h18 h19
      omega

#print axioms saturated_root_partial
end AlignedRootFlow77
