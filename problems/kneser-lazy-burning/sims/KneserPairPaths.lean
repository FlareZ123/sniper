import Std

namespace KneserPairPaths

-- On a finite even vertex set V, a fixed-point-free involution is exactly
-- a perfect matching; its unordered pairs are the hypergraph vertices.
def Matching {V : Type} (m : V → V) : Prop :=
  (∀ x, m (m x)=x) ∧ (∀ x, m x≠x)

def Force {V : Type} (B : V → V → Prop) (x y : V) : Prop :=
  ∃ m : V → V, Matching m ∧ m x=y ∧ ∀ z, z≠x → z≠y → B z (m z)

def Step {V : Type} (B : V → V → Prop) (x y : V) : Prop := B x y ∨ Force B x y

theorem matching_injective {V : Type} {m : V → V} (hm : Matching m) :
    Function.Injective m := by
  intro x y h
  have h' := congrArg m h
  rw [hm.1 x,hm.1 y] at h'
  exact h'

def sw {V : Type} [DecidableEq V] (x y z : V) : V :=
  if z=x then y else if z=y then x else z

theorem sw_involutive {V : Type} [DecidableEq V] (x y z : V) :
    sw x y (sw x y z)=z := by
  by_cases hxy : x=y
  · subst y
    by_cases hz : z=x <;> simp [sw,hz]
  · by_cases hx : z=x
    · subst z
      simp [sw,hxy,Ne.symm hxy]
    · by_cases hy : z=y
      · subst z
        simp [sw,hxy,Ne.symm hxy]
      · simp [sw,hx,hy]

def relink {V : Type} [DecidableEq V] (m : V → V) (x y z : V) : V :=
  sw x y (m (sw x y z))

theorem relink_matching {V : Type} [DecidableEq V] {m : V → V} (hm : Matching m)
    (x y : V) : Matching (relink m x y) := by
  constructor
  · intro z
    simp only [relink,sw_involutive,hm.1]
  · intro z h
    have he := congrArg (sw x y) h
    simp only [relink,sw_involutive] at he
    exact hm.2 _ he

-- Relinking two disjoint pairs swaps their partners and leaves all others.
theorem relink_left {V : Type} [DecidableEq V] {m : V → V} (hm : Matching m)
    {x y : V} (hxy : x≠y) (hmy : m x≠y) : relink m x y x=m y := by
  have h1 : m y≠x := by
    intro h
    have he := congrArg m h
    rw [hm.1 y] at he
    exact hmy he.symm
  simp [relink,sw,h1,hm.2 y]

theorem relink_right {V : Type} [DecidableEq V] {m : V → V} (hm : Matching m)
    {x y : V} (hxy : x≠y) (hmy : m x≠y) : relink m x y y=m x := by
  simp [relink,sw,Ne.symm hxy,hm.2 x,hmy]

theorem relink_mleft {V : Type} [DecidableEq V] {m : V → V} (hm : Matching m)
    {x y : V} (hmy : m x≠y) : relink m x y (m x)=y := by
  simp [relink,sw,hm.2 x,hmy,hm.1 x]

theorem relink_mright {V : Type} [DecidableEq V] {m : V → V} (hm : Matching m)
    {x y : V} (hxy : x≠y) (hmy : m x≠y) : relink m x y (m y)=x := by
  have h1 : m y≠x := by
    intro h
    have he := congrArg m h
    rw [hm.1 y] at he
    exact hmy he.symm
  simp [relink,sw,hm.2 y,h1,hm.1 y,Ne.symm hxy]

theorem relink_other {V : Type} [DecidableEq V] {m : V → V} (hm : Matching m)
    {x y z : V} (hx : z≠x) (hy : z≠y) (hmx : z≠m x) (hmy : z≠m y) :
    relink m x y z=m z := by
  have h1 : m z≠x := by
    intro h
    have he := congrArg m h
    rw [hm.1 z] at he
    exact hmx he
  have h2 : m z≠y := by
    intro h
    have he := congrArg m h
    rw [hm.1 z] at he
    exact hmy he
  simp [relink,sw,hx,hy,h1,h2]

-- A path lists one representative per distinct matching pair, in reverse
-- order. The cross edge from the old final partner to the next representative
-- is burned. No pair can recur: both u and M u are excluded from the list.
inductive AltPath {V : Type} (M : V → V) (B : V → V → Prop) (s : V) :
    V → List V → Prop where
  | single : AltPath M B s s [s]
  | extend {t u : V} {xs : List V} : AltPath M B s t xs →
      u∉xs → M u∉xs → B (M t) u → AltPath M B s u (u::xs)

theorem path_start_mem {V : Type} {M : V → V} {B : V → V → Prop} {s t : V} {xs : List V}
    (h : AltPath M B s t xs) : s∈xs := by
  induction h with
  | single => simp
  | extend _ _ _ _ ih => exact List.mem_cons.mpr (Or.inr ih)

theorem path_end_mem {V : Type} {M : V → V} {B : V → V → Prop} {s t : V} {xs : List V}
    (h : AltPath M B s t xs) : t∈xs := by
  cases h <;> simp

-- The actual new perfect matching uses every cross edge of the path, the
-- target edge joining its two exposed ends, and unchanged original matching
-- pairs elsewhere. The last invariant makes arbitrary extension constructive.
theorem path_witness {V : Type} [DecidableEq V] {M : V → V} {B : V → V → Prop}
    (hM : Matching M) (hMB : ∀ v, B v (M v)) (hSym : ∀ x y, B x y → B y x)
    {s t : V} {xs : List V} (hp : AltPath M B s t xs) :
    ∃ m : V → V, Matching m ∧ m s=M t ∧
      (∀ z, z≠s → z≠M t → B z (m z)) ∧
      (∀ z, z∉xs → M z∉xs → m z=M z) := by
  induction hp with
  | single => exact ⟨M,hM,rfl,fun z _ _ => hMB z,fun _ _ _ => rfl⟩
  | @extend t u xs hp huf humf hcross ih =>
    obtain ⟨m,hm,hms,hB,hout⟩ := ih
    have hs : s∈xs := path_start_mem hp
    have ht : t∈xs := path_end_mem hp
    have hsu : s≠u := by intro h; exact huf (h ▸ hs)
    have hmtu : M t≠u := by
      intro h
      have he := congrArg M h
      rw [hM.1 t] at he
      exact humf (he ▸ ht)
    have hmsu : m s≠u := by rw [hms]; exact hmtu
    have hmu : m u=M u := hout u huf humf
    let m' := relink m s u
    refine ⟨m',relink_matching hm s u,?_,?_,?_⟩
    · change relink m s u s=M u
      rw [relink_left hm hsu hmsu,hmu]
    · intro z hzs hzmu
      by_cases hzu : z=u
      · subst z
        change B u (relink m s u u)
        rw [relink_right hm hsu hmsu,hms]
        exact hSym _ _ hcross
      · by_cases hzmt : z=M t
        · subst z
          change B (M t) (relink m s u (M t))
          rw [← hms,relink_mleft hm hmsu,hms]
          exact hcross
        · have hzms : z≠m s := by rw [hms]; exact hzmt
          have hzmu' : z≠m u := by rw [hmu]; exact hzmu
          change B z (relink m s u z)
          rw [relink_other hm hzs hzu hzms hzmu']
          exact hB z hzs hzmt
    · intro z hz hMz
      have hzu : z≠u := by intro h; exact hz (List.mem_cons.mpr (Or.inl h))
      have hzxs : z∉xs := fun h => hz (List.mem_cons.mpr (Or.inr h))
      have hMzu : M z≠u := by intro h; exact hMz (List.mem_cons.mpr (Or.inl h))
      have hMzxs : M z∉xs := fun h => hMz (List.mem_cons.mpr (Or.inr h))
      have hzms : z≠m s := by
        rw [hms]
        intro h
        have he := congrArg M h
        rw [hM.1 t] at he
        exact hMzxs (he.symm ▸ ht)
      have hzmu : z≠m u := by
        rw [hmu]
        intro h
        have he := congrArg M h
        rw [hM.1 u] at he
        exact hMzu he
      have hzs : z≠s := by intro h; exact hzxs (h.symm ▸ hs)
      change relink m s u z=M z
      rw [relink_other hm hzs hzu hzms hzmu,hout z hzxs hMzxs]

theorem simple_path_force {V : Type} [DecidableEq V] {M : V → V} {B : V → V → Prop}
    (hM : Matching M) (hMB : ∀ v, B v (M v)) (hSym : ∀ x y, B x y → B y x)
    {s t : V} {xs : List V} (hp : AltPath M B s t xs) : Force B s (M t) := by
  obtain ⟨m,hm,hms,hB,_⟩ := path_witness hM hMB hSym hp
  exact ⟨m,hm,hms,hB⟩

-- A single burned edge between distinct matching pairs forces its two
-- partner endpoints in one synchronous round.
theorem partner_force {V : Type} [DecidableEq V] {M : V → V} {B : V → V → Prop}
    (hM : Matching M) (hMB : ∀ v, B v (M v)) (hSym : ∀ x y, B x y → B y x)
    {x y : V} (hxy : x≠y) (hmy : M x≠y) (hB : B x y) : Force B (M x) (M y) := by
  have hp : AltPath M B (M x) (M x) [M x] := AltPath.single
  have hy : y∉[M x] := by simp [Ne.symm hmy]
  have hMy : M y∉[M x] := by
    simp only [List.mem_singleton]
    intro h
    exact hxy ((matching_injective hM h).symm)
  have he : B (M (M x)) y := by rw [hM.1 x]; exact hB
  exact simple_path_force hM hMB hSym (AltPath.extend hp hy hMy he)

#print axioms relink_matching
#print axioms simple_path_force
#print axioms partner_force

end KneserPairPaths
