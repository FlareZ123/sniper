import P3Exact9

/-! Exact proper four-vertex path capacity for arbitrary local budgets.
The endpoint misses are balanced cyclic words, and the two middle players
cover complementary intervals of central differences. -/
namespace P4Exact9
open P3Exact9

-- The right inner player indexes the view by (outer leaf, other inner).
def Wins4 (q a b c d : Nat) : Prop :=
  ∃ L R : End q, ∃ M N : Mid q,
    (∀ y, (L y).length ≤ a) ∧ (∀ z, (R z).length ≤ d) ∧
    (∀ x z, (M x z).length ≤ b) ∧ (∀ w y, (N w y).length ≤ c) ∧
    ∀ x y z w, x ≠ y → y ≠ z → w ≠ z →
      x ∈ L y ∨ y ∈ M x z ∨ z ∈ N w y ∨ w ∈ R z

-- A side is safe on the central pair if no endpoint colour can make both
-- its players fail; this quantifies over all possible proper outer views.
def Safe {q : Nat} (L : End q) (M : Mid q) (y z : Fin q) : Prop :=
  ∀ x, x ≠ y → x ∉ L y → y ∈ M x z

noncomputable def safeList {q : Nat} (L : End q) (M : Mid q) (z : Fin q) : List (Fin q) := by
  classical
  exact (List.finRange q).filter (fun y => decide (y ≠ z ∧ Safe L M y z))

theorem safe_mem {q : Nat} (L : End q) (M : Mid q) (y z : Fin q) :
    y ∈ safeList L M z ↔ y ≠ z ∧ Safe L M y z := by
  classical
  simp [safeList,List.mem_finRange]

theorem safe_nd {q : Nat} (L : End q) (M : Mid q) (z : Fin q) :
    (safeList L M z).Nodup := by
  classical
  exact List.filter_sublist.nodup (List.nodup_finRange _)

theorem safe_size {q : Nat} (L : End q) (M : Mid q) (z : Fin q) :
    (safeList L M z).length ≤ q-1 := by
  have hs : safeList L M z ⊆ (List.finRange q).erase z := by
    intro y hy
    exact (List.mem_erase_of_ne (safe_mem L M y z |>.mp hy).1).mpr (List.mem_finRange y)
  have h := (safe_nd L M z).length_le_of_subset hs
  rw [List.length_erase_of_mem (List.mem_finRange z),List.length_finRange] at h
  exact h

-- For each fixed other-inner colour z, double-count the pairs (y,x)
-- which force y into the guess list M(x,z).
theorem safe_count {q a b : Nat} (L : End q) (M : Mid q)
    (hL : ∀ y, (L y).length ≤ a) (hM : ∀ x z, (M x z).length ≤ b) (z : Fin q) :
    (q-1-a)*(safeList L M z).length ≤ q*b := by
  let A := tagged (safeList L M z) (fun y => miss L y)
  let C := (List.finRange q).flatMap (fun x => (M x z).map (fun y => (y,x)))
  have hnd : A.Nodup := tagged_nodup _ _ (safe_nd L M z) (miss_nd L)
  have hlow : (q-1-a)*(safeList L M z).length ≤ A.length := by
    exact flat_lower _ _ _ (fun y _ => by simpa using miss_lower L hL y)
  have hup : C.length ≤ b*q := by
    have h := flat_upper (List.finRange q) (fun x => (M x z).map (fun y => (y,x))) b (by
      intro x hx; simpa using hM x z)
    simpa [C] using h
  have hs : A ⊆ C := by
    intro p hp
    obtain ⟨y,hy,hp⟩ := List.mem_flatMap.mp hp
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hp
    obtain ⟨_,hSafe⟩ := (safe_mem L M y z).mp hy
    obtain ⟨hne,hnL⟩ := (miss_mem L x y).mp hx
    exact List.mem_flatMap.mpr ⟨x,List.mem_finRange _,List.mem_map.mpr ⟨y,hSafe x hne hnL,rfl⟩⟩
  exact Nat.le_trans hlow (Nat.le_trans (hnd.length_le_of_subset hs) (by simpa [Nat.mul_comm] using hup))

-- If there are no endpoint misses, the entire side is safe.
def SideCap (q a b : Nat) : Nat :=
  if q-1-a=0 then q-1 else min (q-1) (q*b/(q-1-a))

theorem cap_le (q a b : Nat) : SideCap q a b ≤ q-1 := by
  unfold SideCap
  split
  · omega
  · exact Nat.min_le_left _ _

theorem cap_budget (q a b : Nat) : (q-1-a)*SideCap q a b ≤ q*b := by
  unfold SideCap
  split
  · rename_i h; simp [h]
  · have h := Nat.mul_le_mul_left (q-1-a) (Nat.min_le_right (q-1) (q*b/(q-1-a)))
    exact Nat.le_trans h (by rw [Nat.mul_comm]; exact Nat.div_mul_le_self _ _)

theorem safe_cap {q a b : Nat} (L : End q) (M : Mid q)
    (hL : ∀ y, (L y).length ≤ a) (hM : ∀ x z, (M x z).length ≤ b) (z : Fin q) :
    (safeList L M z).length ≤ SideCap q a b := by
  unfold SideCap
  split
  · exact safe_size L M z
  · rename_i hn
    have hp : 0 < q-1-a := by omega
    apply Nat.le_min.mpr
    refine ⟨safe_size L M z,?_⟩
    exact (Nat.le_div_iff_mul_le hp).mpr (by simpa [Nat.mul_comm] using safe_count L M hL hM z)

-- The central pair must be safe from at least one side; otherwise combine
-- the two independent outer-colour witnesses to make all four players miss.
theorem pair_cover {q : Nat} (L R : End q) (M N : Mid q)
    (hwin : ∀ x y z w, x ≠ y → y ≠ z → w ≠ z →
      x ∈ L y ∨ y ∈ M x z ∨ z ∈ N w y ∨ w ∈ R z)
    (y z : Fin q) (hyz : y ≠ z) : Safe L M y z ∨ Safe R N z y := by
  classical
  by_cases h : Safe L M y z
  · exact Or.inl h
  · apply Or.inr
    have hex : ∃ x, x ≠ y ∧ x ∉ L y ∧ y ∉ M x z := by
      apply Classical.byContradiction
      intro hn
      apply h
      intro x hxy hxL
      apply Classical.byContradiction
      intro hyM
      exact hn ⟨x,hxy,hxL,hyM⟩
    obtain ⟨x,hxy,hxL,hyM⟩ := hex
    intro w hwz hwR
    rcases hwin x y z w hxy hyz hwz with h|h|h|h
    · exact False.elim (hxL h)
    · exact False.elim (hyM h)
    · exact h
    · exact False.elim (hwR h)

theorem necessary4 {q a b c d : Nat} (hq : 0<q) (h : Wins4 q a b c d) :
    q-1 ≤ SideCap q a b + SideCap q d c := by
  obtain ⟨L,R,M,N,hL,hR,hM,hN,hwin⟩ := h
  let P := tagged (List.finRange q) (fun z => (List.finRange q).erase z)
  let PL := tagged (List.finRange q) (safeList L M)
  let PR := (List.finRange q).flatMap (fun y => (safeList R N y).map (fun z => (z,y)))
  have hPnd : P.Nodup := tagged_nodup _ _ (List.nodup_finRange _) (fun z => (List.nodup_finRange _).erase z)
  have hPlow : (q-1)*q ≤ P.length := by
    have h := flat_lower (List.finRange q) (fun z => ((List.finRange q).erase z).map (fun y => (z,y))) (q-1) (by
      intro z hz
      simp [List.length_erase_of_mem hz])
    simpa [P,tagged] using h
  have hPLup : PL.length ≤ SideCap q a b * q := by
    have h := flat_upper (List.finRange q) (fun z => (safeList L M z).map (fun y => (z,y))) (SideCap q a b) (by
      intro z hz; simpa using safe_cap L M hL hM z)
    simpa [PL,tagged] using h
  have hPRup : PR.length ≤ SideCap q d c * q := by
    have h := flat_upper (List.finRange q) (fun y => (safeList R N y).map (fun z => (z,y))) (SideCap q d c) (by
      intro y hy; simpa using safe_cap R N hR hN y)
    simpa [PR] using h
  have hsub : P ⊆ PL ++ PR := by
    intro p hp
    obtain ⟨z,hz,hp⟩ := List.mem_flatMap.mp hp
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hp
    have hyz : y ≠ z := ((List.nodup_finRange _).mem_erase_iff.mp hy).1
    rcases pair_cover L R M N hwin y z hyz with h|h
    · exact List.mem_append.mpr (Or.inl (List.mem_flatMap.mpr ⟨z,hz,List.mem_map.mpr
        ⟨y,(safe_mem L M y z).mpr ⟨hyz,h⟩,rfl⟩⟩))
    · exact List.mem_append.mpr (Or.inr (List.mem_flatMap.mpr ⟨y,List.mem_finRange _,List.mem_map.mpr
        ⟨z,(safe_mem R N z y).mpr ⟨Ne.symm hyz,h⟩,rfl⟩⟩))
  have hbound := Nat.le_trans hPlow (hPnd.length_le_of_subset hsub)
  rw [List.length_append] at hbound
  have hsum : (q-1)*q ≤ (SideCap q a b + SideCap q d c)*q := by
    rw [Nat.add_mul]
    omega
  exact Nat.le_of_mul_le_mul_right hsum hq

-- The two positive cyclic gaps across a proper central edge sum to q.
theorem gap_reverse {q : Nat} (y z : Fin q) (hyz : y ≠ z) : gap y z + gap z y = q := by
  have hv : y.val ≠ z.val := fun h => hyz (Fin.ext h)
  have hy := y.isLt
  have hz := z.isLt
  unfold gap
  split <;> split <;> omega

-- Reuse the already kernel-checked mechanical-word construction, swapping
-- its arguments: interval of permitted central gaps, balanced endpoint misses.
theorem safe_explicit {q e r : Nat} (hq : 0<q) (x y z : Fin q)
    (hxy : x ≠ y) (hyz : y ≠ z) (he : gap z y ≤ e) :
    x ∈ right hq r y ∨ y ∈ middle hq e r z x := by
  by_cases hx : x ∈ right hq r y
  · exact Or.inl hx
  · apply Or.inr
    have hp := gap_pos z y (Ne.symm hyz)
    have hb := right_miss hq x y hxy hx
    apply List.mem_map.mpr
    refine ⟨gap z y,?_,back_gap hq z y⟩
    apply List.mem_filter.mpr
    constructor
    · apply List.mem_range'.mpr
      refine ⟨gap z y-1,?_,?_⟩ <;> omega
    · rw [bit_gap_cycle hq r z y x,hb]
      decide

theorem sufficient_split {q a b c d e f : Nat} (hq : 0<q)
    (hs : e+f=q-1) (hL : (q-1-a)*e≤q*b) (hR : (q-1-d)*f≤q*c) :
    Wins4 q a b c d := by
  let r := q-1-a
  let t := q-1-d
  refine ⟨right hq r,right hq t,fun x z => middle hq e r z x,fun w y => middle hq f t y w,
    right_cap hq,right_cap hq,?_,?_,?_⟩
  · intro x z
    exact middle_cap hq (by omega) (by simpa [r,Nat.mul_comm] using hL) z x
  · intro w y
    exact middle_cap hq (by omega) (by simpa [t,Nat.mul_comm] using hR) y w
  · intro x y z w hxy hyz hwz
    by_cases h : gap z y ≤ e
    · rcases safe_explicit hq x y z hxy hyz h with h|h
      · exact Or.inl h
      · exact Or.inr (Or.inl h)
    · have hp := gap_reverse y z hyz
      have hf : gap y z ≤ f := by omega
      rcases safe_explicit hq w z y hwz (Ne.symm hyz) hf with h|h
      · exact Or.inr (Or.inr (Or.inr h))
      · exact Or.inr (Or.inr (Or.inl h))

theorem sufficient4 {q a b c d : Nat} (hq : 0<q)
    (h : q-1 ≤ SideCap q a b + SideCap q d c) : Wins4 q a b c d := by
  let e := SideCap q a b
  let f := q-1-e
  have he := cap_le q a b
  have hf : f ≤ SideCap q d c := by omega
  exact sufficient_split hq (show e+f=q-1 by omega) (cap_budget q a b)
    (Nat.le_trans (Nat.mul_le_mul_left (q-1-d) hf) (cap_budget q d c))

/-- Exact heterogeneous criterion, including zero budgets and q=1. -/
theorem exact_heterogeneous4 (q a b c d : Nat) (hq : 0<q) :
    Wins4 q a b c d ↔ q-1 ≤ SideCap q a b + SideCap q d c :=
  ⟨necessary4 hq,sufficient4 hq⟩

/-- An equivalent multiplication-only criterion. -/
theorem exact_split4 (q a b c d : Nat) (hq : 0<q) : Wins4 q a b c d ↔
    ∃ e f, e+f=q-1 ∧ (q-1-a)*e≤q*b ∧ (q-1-d)*f≤q*c := by
  constructor
  · intro h
    have hc := necessary4 hq h
    let e := SideCap q a b
    let f := q-1-e
    have he := cap_le q a b
    have hf : f ≤ SideCap q d c := by omega
    exact ⟨e,f,by omega,cap_budget q a b,
      Nat.le_trans (Nat.mul_le_mul_left (q-1-d) hf) (cap_budget q d c)⟩
  · rintro ⟨e,f,hs,hL,hR⟩
    exact sufficient_split hq hs hL hR

-- In the symmetric case the criterion simplifies exactly to a+2b+1.
theorem symmetric4 (q a b : Nat) (hq : 0<q) :
    Wins4 q a b b a ↔ q ≤ a+2*b+1 := by
  constructor
  · intro h
    obtain ⟨e,f,hs,hL,hR⟩ := (exact_split4 q a b b a hq).mp h
    have hsum : (q-1-a)*(q-1) ≤ 2*(q*b) := by
      calc
        (q-1-a)*(q-1) = (q-1-a)*(e+f) := congrArg (fun x => (q-1-a)*x) hs.symm
        _ = (q-1-a)*e+(q-1-a)*f := Nat.mul_add _ _ _
        _ ≤ 2*(q*b) := by omega
    apply Classical.byContradiction
    intro hn
    have hr : 2*b+1 ≤ q-1-a := by omega
    have hh := Nat.mul_le_mul_right (q-1) hr
    have h1 : (2*b+1)*(q-1) ≤ 2*(q*b) := Nat.le_trans hh hsum
    have h2 : (2*b+1)*(q-1) = 2*((q-1)*b)+(q-1) := by
      rw [Nat.add_mul,Nat.one_mul,Nat.mul_assoc,Nat.mul_comm b (q-1)]
    have h3 : q*b=(q-1)*b+b := by
      calc
        q*b = ((q-1)+1)*b := congrArg (fun x => x*b) (by omega)
        _ = (q-1)*b+b := by rw [Nat.add_mul,Nat.one_mul]
    -- q-1 exceeds 2b under the strict contrary hypothesis.
    omega
  · intro h
    let e := (q-1)/2
    let f := q-1-e
    have hs : e+f=q-1 := by omega
    have hr : q-1-a ≤ 2*b := by omega
    have he : 2*e≤q := by omega
    have hf : 2*f≤q := by omega
    have bound (g : Nat) (hg : 2*g≤q) : (q-1-a)*g≤q*b := by
      calc
        (q-1-a)*g ≤ (2*b)*g := Nat.mul_le_mul_right g hr
        _ = (2*g)*b := by ac_rfl
        _ ≤ q*b := Nat.mul_le_mul_right b hg
    exact sufficient_split hq hs (bound e he) (bound f hf)

/-- Every positive palette wins on P4 with uniform budget s iff q≤3s+1. -/
theorem uniform4 (q s : Nat) (hq : 0<q) : Wins4 q s s s s ↔ q≤3*s+1 := by
  have h := symmetric4 q s s hq
  rw [h]
  omega

#print axioms safe_count
#print axioms necessary4
#print axioms sufficient4
#print axioms exact_heterogeneous4
#print axioms exact_split4
#print axioms symmetric4
#print axioms uniform4
end P4Exact9
