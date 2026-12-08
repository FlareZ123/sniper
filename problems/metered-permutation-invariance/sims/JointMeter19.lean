import Std

namespace JointMeter19

/-- The active set is a subset of previous arrivals, indexed by a fixed schedule. -/
abbrev Schedule := Nat → Nat → Prop

def Occ (S : Schedule) (x : Nat → Nat) (j z : Nat) : Prop :=
  ∃ i, i < j ∧ S i j ∧ x i = z

def Seen (x : Nat → Nat) (j z : Nat) : Prop := ∃ i, i < j ∧ x i = z

def FirstFree (A : Nat → Prop) (a x : Nat) : Prop :=
  a ≤ x ∧ ¬ A x ∧ ∀ z, a ≤ z → z < x → A z

def Trace (S : Schedule) (m : Nat) (a x : Nat → Nat) : Prop :=
  ∀ j, j < m → FirstFree (Occ S x j) (a j) (x j)

def classicalSchedule : Schedule := fun _ _ => True

def meter (t : Nat) : Schedule := fun i j => j - t ≤ i

theorem occ_classical (x : Nat → Nat) (j z : Nat) :
    Occ classicalSchedule x j z ↔ Seen x j z := by
  simp [Occ, Seen, classicalSchedule]

theorem firstFree_compare {A B : Nat → Prop} {a x y : Nat}
    (hx : FirstFree A a x) (hy : FirstFree B a y)
    (sub : ∀ z, A z → B z) : x ≤ y := by
  apply Nat.le_of_not_gt
  intro h
  exact hy.2.1 (sub y (hx.2.2 y hy.1 h))

theorem firstFree_unique {A : Nat → Prop} {a x y : Nat}
    (hx : FirstFree A a x) (hy : FirstFree A a y) : x = y := by
  exact Nat.le_antisymm (firstFree_compare hx hy (fun _ z => z))
    (firstFree_compare hy hx (fun _ z => z))

theorem trace_unique {S : Schedule} {m : Nat} {a x y : Nat → Nat}
    (hx : Trace S m a x) (hy : Trace S m a y) : ∀ j, j < m → x j = y j := by
  intro j
  induction j using Nat.strongRecOn with
  | ind j ih =>
    intro hj
    have he : Occ S x j = Occ S y j := by
      funext z
      apply propext
      constructor
      · rintro ⟨i,hi,hs,eq⟩
        exact ⟨i,hi,hs,by rwa [← ih i hi (by omega)]⟩
      · rintro ⟨i,hi,hs,eq⟩
        exact ⟨i,hi,hs,by rwa [ih i hi (by omega)]⟩
    have hxj := hx j hj
    rw [he] at hxj
    exact firstFree_unique hxj (hy j hj)

/-- A least free site exists whenever at least one free site above a exists. -/
theorem firstFree_exists {A : Nat → Prop} {a : Nat}
    (hf : ∃ z, a ≤ z ∧ ¬ A z) : ∃ x, FirstFree A a x := by
  obtain ⟨z,haz,hz⟩ := hf
  induction z using Nat.strongRecOn with
  | ind z ih =>
    classical
    by_cases h : ∀ w, a ≤ w → w < z → A w
    · exact ⟨z,haz,hz,h⟩
    · have he : ∃ w, a ≤ w ∧ w < z ∧ ¬ A w := by
        apply Classical.byContradiction
        intro hn
        apply h
        intro w haw hwz
        apply Classical.byContradiction
        intro hw
        exact hn ⟨w,haw,hwz,hw⟩
      obtain ⟨w,haw,hwz,hw⟩ := he
      exact ih w hwz haw hw

/-- Any finite prefix has an upper bound on its outcomes. -/
theorem seen_bound (x : Nat → Nat) (j : Nat) : ∃ b, ∀ z, Seen x j z → z ≤ b := by
  induction j with
  | zero => exact ⟨0,by rintro z ⟨i,hi,_⟩; omega⟩
  | succ j ih =>
    obtain ⟨b,hb⟩ := ih
    refine ⟨max b (x j),?_⟩
    rintro z ⟨i,hi,he⟩
    by_cases e : i=j
    · subst i; subst z; exact Nat.le_max_right _ _
    · exact Nat.le_trans (hb z ⟨i,by omega,he⟩) (Nat.le_max_left _ _)

/-- The unbounded operational trace exists for every fixed schedule. -/
theorem trace_exists (S : Schedule) (m : Nat) (a : Nat → Nat) : ∃ x, Trace S m a x := by
  induction m with
  | zero => exact ⟨a,by intro j hj; omega⟩
  | succ m ih =>
    obtain ⟨x,hx⟩ := ih
    obtain ⟨b,hb⟩ := seen_bound x m
    have hf : ¬ Occ S x m (max (a m) b + 1) := by
      rintro ⟨i,hi,_,he⟩
      have h := hb _ ⟨i,hi,he⟩
      omega
    obtain ⟨v,hv⟩ := firstFree_exists (A:=Occ S x m) (a:=a m)
      ⟨max (a m) b + 1,by omega,hf⟩
    let y : Nat → Nat := fun j => if j=m then v else x j
    have he (j : Nat) (hj : j≤m) : Occ S y j = Occ S x j := by
      funext z
      apply propext
      constructor
      · rintro ⟨i,hi,hs,hz⟩
        exact ⟨i,hi,hs,by simpa [y,show i≠m by omega] using hz⟩
      · rintro ⟨i,hi,hs,hz⟩
        exact ⟨i,hi,hs,by simpa [y,show i≠m by omega] using hz⟩
    refine ⟨y,?_⟩
    intro j hj
    rw [he j (by omega)]
    by_cases h : j=m
    · subst j; simpa [y] using hv
    · simpa [y,h] using hx j (by omega)

/-- Classical domination for all schedules, without assuming nested active sets across schedules. -/
theorem classical_domination {S : Schedule} {m : Nat} {a x c : Nat → Nat}
    (hx : Trace S m a x) (hc : Trace classicalSchedule m a c) :
    ∀ j, j < m → x j ≤ c j ∧ Seen c (j+1) (x j) := by
  intro j
  induction j using Nat.strongRecOn with
  | ind j ih =>
    intro hj
    have sub : ∀ z, Occ S x j z → Occ classicalSchedule c j z := by
      rintro z ⟨i,hi,_,eq⟩
      obtain ⟨k,hk,hz⟩ := (ih i hi (by omega)).2
      exact ⟨k,by omega,trivial,hz.trans eq⟩
    have hle := firstFree_compare (hx j hj) (hc j hj) sub
    refine ⟨hle,?_⟩
    by_cases e : x j=c j
    · exact ⟨j,by omega,e.symm⟩
    · obtain ⟨k,hk,_,hz⟩ := (hc j hj).2.2 (x j) (hx j hj).1 (by omega)
      exact ⟨k,by omega,hz⟩

/-- Every integer between a preference and its outcome already occurs in the classical history. -/
theorem classical_interval {m : Nat} {a c : Nat → Nat}
    (hc : Trace classicalSchedule m a c) {j z : Nat}
    (hj : j<m) (ha : a j ≤ z) (hz : z ≤ c j) : Seen c (j+1) z := by
  by_cases e : z=c j
  · exact ⟨j,by omega,e.symm⟩
  · obtain ⟨i,hi,_,he⟩ := (hc j hj).2.2 z ha (by omega)
    exact ⟨i,by omega,he⟩

/-- Classical outcomes are distinct. -/
theorem classical_injective {m : Nat} {a c : Nat → Nat}
    (hc : Trace classicalSchedule m a c) {i j : Nat} (hi : i<m) (hj : j<m)
    (he : c i = c j) : i=j := by
  rcases Nat.lt_trichotomy i j with h|h|h
  · exact False.elim ((hc j hj).2.1 ⟨i,h,trivial,he⟩)
  · exact h
  · exact False.elim ((hc i hi).2.1 ⟨j,h,trivial,he.symm⟩)

/-- If no preference exceeds p, every classical site above p has a predecessor in the history. -/
theorem tail_no_gap {m : Nat} {a c : Nat → Nat} {p z : Nat}
    (hc : Trace classicalSchedule m a c) (hp : ∀ j, j<m → a j ≤ p)
    (hz : Seen c m z) (h : p<z) : Seen c m (z-1) := by
  obtain ⟨j,hj,he⟩ := hz
  obtain ⟨i,hi,hi'⟩ := classical_interval hc hj (z:=z-1) (by have := hp j hj; omega) (by omega)
  exact ⟨i,by omega,hi'⟩

/-- Re-embedding a finite set with preserved order and every used interval preserved
    transports the exact first-free relation. No assumption of density outside used intervals. -/
theorem firstFree_transport {A B C : Nat → Prop} {f : Nat → Nat} {a x : Nat}
    (hx : FirstFree A a x)
    (ha : C a) (hc : C x)
    (ord : ∀ u v, C u → C v → (u≤v ↔ f u≤f v))
    (occ : ∀ z, B z ↔ ∃ u, A u ∧ C u ∧ f u=z)
    (inC : ∀ u, a≤u → u≤x → C u)
    (cover : ∀ z, f a≤z → z<f x → ∃ u, a≤u ∧ u<x ∧ f u=z) :
    FirstFree B (f a) (f x) := by
  refine ⟨(ord a x ha hc).mp hx.1,?_,?_⟩
  · intro hb
    obtain ⟨u,hu,huC,he⟩ := (occ _).mp hb
    have hux : u=x := Nat.le_antisymm
      ((ord u x huC hc).mpr (by omega)) ((ord x u hc huC).mpr (by omega))
    exact hx.2.1 (hux ▸ hu)
  · intro z h1 h2
    obtain ⟨u,hu,hux,he⟩ := cover z h1 h2
    exact (occ z).mpr ⟨u,hx.2.2 u hu hux,inC u hu (by omega),he⟩

/-- An interval map with unit steps on a source interval covers its entire target interval. -/
theorem unit_interval_cover {f : Nat → Nat} {a x : Nat}
    (hax : a≤x) (step : ∀ u, a≤u → u<x → f (u+1)=f u+1) :
    ∀ z, f a≤z → z<f x → ∃ u, a≤u ∧ u<x ∧ f u=z := by
  have affine : ∀ v, a≤v → v≤x → f v = f a+(v-a) := by
    intro v
    induction v using Nat.strongRecOn with
    | ind v ih =>
      intro hav hvx
      by_cases e : v=a
      · subst v; simp
      · have hv : a≤v-1 := by omega
        have prev := ih (v-1) (by omega) hv (by omega)
        have st := step (v-1) hv (by omega)
        have he : v-1+1=v := by omega
        rw [he,prev] at st
        omega
  intro z hz hzx
  have h := affine x hax (by omega)
  let u := a+(z-f a)
  have hau : a≤u := by dsimp [u]; omega
  have hux : u<x := by dsimp [u]; omega
  refine ⟨u,hau,hux,?_⟩
  have hh := affine u hau (by omega)
  have he : u-a = z-f a := by dsimp [u]; omega
  rw [hh,he]
  omega

/-- An adjacency-preserving order re-embedding of the entire classical history
    transports the complete trace of EVERY fixed schedule, not merely one insertion. -/
theorem trace_transport {S : Schedule} {m : Nat} {a x c f : Nat → Nat}
    (hx : Trace S m a x) (hc : Trace classicalSchedule m a c)
    (ord : ∀ u v, Seen c m u → Seen c m v → (u≤v ↔ f u≤f v))
    (step : ∀ u, Seen c m u → Seen c m (u+1) → f (u+1)=f u+1) :
    Trace S m (f ∘ a) (f ∘ x) := by
  intro j hj
  have interval (u : Nat) (ha : a j ≤ u) (hu : u ≤ x j) : Seen c m u := by
    obtain ⟨i,hi,he⟩ := classical_interval hc hj ha
      (Nat.le_trans hu (classical_domination hx hc j hj).1)
    exact ⟨i,by omega,he⟩
  have ha := interval (a j) (Nat.le_refl _) (hx j hj).1
  have hcx := interval (x j) (hx j hj).1 (Nat.le_refl _)
  apply firstFree_transport (C:=Seen c m) (hx j hj) ha hcx ord
  · intro z
    constructor
    · rintro ⟨i,hi,hs,he⟩
      obtain ⟨k,hk,hz⟩ := (classical_domination hx hc i (by omega)).2
      exact ⟨x i,⟨i,hi,hs,rfl⟩,⟨k,by omega,hz⟩,he⟩
    · rintro ⟨u,⟨i,hi,hs,he⟩,_,hf⟩
      exact ⟨i,hi,hs,by simpa [Function.comp_def,he] using hf⟩
  · exact interval
  · apply unit_interval_cover (hx j hj).1
    intro u hau hux
    exact step u (interval u hau (by omega)) (interval (u+1) (by omega) (by omega))

/-- The selected subword has its ORIGINAL active-index incidences. -/
def SelectedTrace (S : Schedule) (I : Nat → Prop) (m : Nat) (a x : Nat → Nat) : Prop :=
  ∀ j, j<m → I j → FirstFree (Occ (fun i j => S i j ∧ I i) x j) (a j) (x j)

/-- An independent component of a trace is obtained by deleting arrivals
    whose outcomes cannot lie in the closed interval tested by first-free. -/
theorem trace_select {S : Schedule} {I : Nat → Prop} {m : Nat} {a x : Nat → Nat}
    (hx : Trace S m a x)
    (sep : ∀ i j, i<j → j<m → I j → a j ≤ x i → x i ≤ x j → I i) :
    SelectedTrace S I m a x := by
  intro j hj hjI
  refine ⟨(hx j hj).1,?_,?_⟩
  · rintro ⟨i,hi,⟨hs,_⟩,he⟩
    exact (hx j hj).2.1 ⟨i,hi,hs,he⟩
  · intro z ha hz
    obtain ⟨i,hi,hs,he⟩ := (hx j hj).2.2 z ha hz
    exact ⟨i,hi,⟨hs,sep i j hi hj hjI (by omega) (by omega)⟩,he⟩

/-- Conversely independent subtraces assemble, provided all outcomes in the
    other component are outside the tested closed interval. -/
theorem trace_assemble {S : Schedule} {I : Nat → Prop} {m : Nat} {a x : Nat → Nat}
    (hI : SelectedTrace S I m a x) (hJ : SelectedTrace S (fun i => ¬ I i) m a x)
    (sep : ∀ i j, i<j → j<m → a j ≤ x i → x i ≤ x j → (I i ↔ I j)) :
    Trace S m a x := by
  classical
  intro j hj
  by_cases hjI : I j
  · have h := hI j hj hjI
    refine ⟨h.1,?_,?_⟩
    · rintro ⟨i,hi,hs,he⟩
      exact h.2.1 ⟨i,hi,⟨hs,(sep i j hi hj (by have := h.1; omega) (by omega)).mpr hjI⟩,he⟩
    · intro z ha hz
      obtain ⟨i,hi,⟨hs,_⟩,he⟩ := h.2.2 z ha hz
      exact ⟨i,hi,hs,he⟩
  · have h := hJ j hj hjI
    refine ⟨h.1,?_,?_⟩
    · rintro ⟨i,hi,hs,he⟩
      exact h.2.1 ⟨i,hi,⟨hs,fun hIi => hjI ((sep i j hi hj (by have := h.1; omega) (by omega)).mp hIi)⟩,he⟩
    · intro z ha hz
      obtain ⟨i,hi,⟨hs,_⟩,he⟩ := h.2.2 z ha hz
      exact ⟨i,hi,hs,he⟩

/-- Gap-separated classical histories partition every schedule's actual trace
    into independent low and high components at the same arrival indices. -/
theorem classical_gap_split {S : Schedule} {m g : Nat} {a x c : Nat → Nat}
    (hx : Trace S m a x) (hc : Trace classicalSchedule m a c)
    (gap : ¬ Seen c m g) :
    SelectedTrace S (fun j => a j<g) m a x ∧
      SelectedTrace S (fun j => ¬ a j<g) m a x := by
  have side (j : Nat) (hj : j<m) : a j≤x j ∧ (a j<g ↔ x j<g) := by
    refine ⟨(hx j hj).1,?_⟩
    constructor
    · intro ha
      apply Nat.lt_of_not_ge
      intro hn
      obtain ⟨i,hi,he⟩ := classical_interval hc hj (z:=g) (by omega)
        (Nat.le_trans (by omega : g≤x j) (classical_domination hx hc j hj).1)
      exact gap ⟨i,by omega,he⟩
    · intro h; have := (hx j hj).1; omega
  constructor
  · apply trace_select hx
    intro i j hi hj hI hai hxi
    have hs := side j hj
    exact (side i (by omega)).2.mpr (by have := hs.2.mp hI; omega)
  · apply trace_select hx
    intro i j hi hj hI hai hxi
    have hs := side i (by omega)
    intro hiI
    have := hs.2.mp hiI
    omega

/-- A cutoff in a consecutive terminal run yields the exact bounded-difference condition. -/
theorem terminal_cutoff {h f n : Nat} (hh : h≤n) :
    n<f ↔ n-h<f-h := by omega

/-- Pascal binomial coefficients (Std-only). -/
def binom : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1,k+1 => binom n k + binom n (k+1)

theorem binom_mono (n d k : Nat) : binom n k ≤ binom (n+d) k := by
  induction d with
  | zero => simp
  | succ d ih =>
    apply Nat.le_trans ih
    cases k with
    | zero => simp [binom]
    | succ k =>
      change binom (n+d) (k+1) ≤ binom (n+d+1) (k+1)
      rw [binom]
      omega

/-- Each shifted Newton coefficient of a difference of two cutoff counts is nonnegative. -/
theorem cutoff_coefficient_nonnegative {m H F j : Nat}
    (h : H≤F) (hf : F≤m) : binom (m-F) j ≤ binom (m-H) j := by
  have hh : m-H=(m-F)+(F-H) := by omega
  rw [hh]
  exact binom_mono _ _ _

#print axioms trace_exists
#print axioms trace_unique
#print axioms classical_domination
#print axioms classical_interval
#print axioms classical_injective
#print axioms tail_no_gap
#print axioms firstFree_transport
#print axioms unit_interval_cover
#print axioms trace_transport
#print axioms trace_select
#print axioms trace_assemble
#print axioms classical_gap_split
#print axioms terminal_cutoff
#print axioms cutoff_coefficient_nonnegative

end JointMeter19
