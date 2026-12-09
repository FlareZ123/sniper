import Std
namespace CappedCharge45

def Capped (E : Nat → Nat → Prop) : Prop :=
  ∀ i r t j, i < r → r < t → t < j → E i t → E r j → E i j

theorem leastBelow (P : Nat → Prop) (n : Nat)
    (h : ∃ x, x < n ∧ P x) :
    ∃ x, x < n ∧ P x ∧ ∀ y, P y → x ≤ y := by
  induction n with
  | zero => obtain ⟨x,hx,_⟩ := h; omega
  | succ n ih =>
    by_cases hn : ∃ x, x < n ∧ P x
    · obtain ⟨x,hx,hP,hmin⟩ := ih hn
      exact ⟨x,by omega,hP,hmin⟩
    · obtain ⟨x,hx,hP⟩ := h
      have he : x = n := by
        apply Classical.byContradiction
        intro hc
        exact hn ⟨x,by omega,hP⟩
      subst x
      refine ⟨n,by omega,hP,?_⟩
      intro y hy
      apply Classical.byContradiction
      intro hc
      exact hn ⟨y,by omega,hy⟩

theorem greatestBelow (P : Nat → Prop) (n : Nat)
    (h : ∃ x, x < n ∧ P x) :
    ∃ x, x < n ∧ P x ∧ ∀ y, y < n → P y → y ≤ x := by
  induction n with
  | zero => obtain ⟨x,hx,_⟩ := h; omega
  | succ n ih =>
    by_cases hn : P n
    · exact ⟨n,by omega,hn,by intro y hy _; omega⟩
    · obtain ⟨x,hx,hP⟩ := h
      have hxn : x < n := by
        apply Classical.byContradiction
        intro hc
        have he : x = n := by omega
        exact hn (he ▸ hP)
      obtain ⟨z,hz,hPz,hmax⟩ := ih ⟨x,hxn,hP⟩
      refine ⟨z,by omega,hPz,?_⟩
      intro y hy hPy
      have hyn : y < n := by
        apply Classical.byContradiction
        intro hc
        have he : y = n := by omega
        exact hn (he ▸ hPy)
      exact hmax y hyn hPy

def First (E : Nat → Nat → Prop) (m b i f : Nat) : Prop :=
  m ≤ f ∧ f < b ∧ E i f ∧ ∀ t, m ≤ t → t < b → E i t → f ≤ t

def Last (E : Nat → Nat → Prop) (a m j r : Nat) : Prop :=
  a ≤ r ∧ r < m ∧ E r j ∧ ∀ t, a ≤ t → t < m → E t j → t ≤ r

theorem first_exists (E : Nat → Nat → Prop) {m b i : Nat}
    (h : ∃ t, m ≤ t ∧ t < b ∧ E i t) : ∃ f, First E m b i f := by
  obtain ⟨t,hm,ht,he⟩ := h
  obtain ⟨f,hf,⟨hmf,hef⟩,hmin⟩ :=
    leastBelow (fun x => m ≤ x ∧ E i x) b ⟨t,ht,hm,he⟩
  exact ⟨f,hmf,hf,hef,fun x hm' _ hx => hmin x ⟨hm',hx⟩⟩

theorem last_exists (E : Nat → Nat → Prop) {a m j : Nat}
    (h : ∃ t, a ≤ t ∧ t < m ∧ E t j) : ∃ r, Last E a m j r := by
  obtain ⟨t,ha,ht,he⟩ := h
  obtain ⟨r,hr,⟨har,her⟩,hmax⟩ :=
    greatestBelow (fun x => a ≤ x ∧ E x j) m ⟨t,ht,ha,he⟩
  exact ⟨r,har,hr,her,fun x ha' hx he' => hmax x hx ⟨ha',he'⟩⟩

def LReach (E : Nat → Nat → Prop) (m i ell : Nat) : Prop :=
  i ≤ ell ∧ ell < m ∧ (ell = i ∨ (ell+1 < m ∧ E i (ell+1))) ∧
  ∀ t, i < t → t < m → E i t → t ≤ ell+1

def RReach (E : Nat → Nat → Prop) (m j p : Nat) : Prop :=
  m ≤ p ∧ p ≤ j ∧ (p = j ∨ ∃ t, m ≤ t ∧ t+1 = p ∧ E t j) ∧
  ∀ t, m ≤ t → t < j → E t j → p ≤ t+1

theorem left_reach_exists (E : Nat → Nat → Prop) {i m : Nat}
    (h : i < m) : ∃ ell, LReach E m i ell := by
  let P := fun e => e = i ∨ (i < e ∧ e+1 < m ∧ E i (e+1))
  obtain ⟨ell,hel,hP,hmax⟩ := greatestBelow P m ⟨i,h,Or.inl rfl⟩
  refine ⟨ell,?_,hel,?_,?_⟩
  · rcases hP with hP | ⟨hP,_,_⟩ <;> omega
  · rcases hP with hP | ⟨_,h1,h2⟩
    · exact Or.inl hP
    · exact Or.inr ⟨h1,h2⟩
  · intro t hit htm he
    have hmem : P (t-1) := by
      by_cases hti : t-1 = i
      · exact Or.inl hti
      · refine Or.inr ⟨by omega,by omega,?_⟩
        have ht : t-1+1 = t := by omega
        simpa [ht] using he
    have hle := hmax (t-1) (by omega) hmem
    omega

theorem right_reach_exists (E : Nat → Nat → Prop) {m j : Nat}
    (h : m ≤ j) : ∃ p, RReach E m j p := by
  let P := fun p => p = j ∨ (∃ t, m ≤ t ∧ t < j ∧ t+1 = p ∧ E t j)
  obtain ⟨p,hp,hP,hmin⟩ := leastBelow P (j+1) ⟨j,by omega,Or.inl rfl⟩
  refine ⟨p,?_,by omega,?_,?_⟩
  · rcases hP with hP | ⟨t,ht,_,he,_⟩ <;> omega
  · rcases hP with hP | ⟨t,ht,_,he,hE⟩
    · exact Or.inl hP
    · exact Or.inr ⟨t,ht,he,hE⟩
  · intro t ht htj he
    exact hmin (t+1) (Or.inr ⟨t,ht,htj,rfl,he⟩)

theorem cross_iff (E : Nat → Nat → Prop) (cap : Capped E)
    {a m b i j f r : Nat} (hi : a ≤ i ∧ i < m) (hj : m ≤ j ∧ j < b)
    (hf : First E m b i f) (hr : Last E a m j r) :
    E i j ↔ i ≤ r ∧ f ≤ j := by
  rcases hf with ⟨hmf,hfb,hif,hmin⟩
  rcases hr with ⟨har,hrm,hrj,hmax⟩
  constructor
  · intro he
    exact ⟨hmax i hi.1 hi.2 he,hmin j hj.1 hj.2 he⟩
  · rintro ⟨hir,hfj⟩
    by_cases h : i = r
    · simpa [h] using hrj
    by_cases h' : f = j
    · simpa [h'] using hif
    exact cap i r f j (by omega) (by omega) (by omega) hif hrj

theorem forced_left (E : Nat → Nat → Prop) (cap : Capped E)
    {i r j m ell : Nat} (h : LReach E m i ell) (hj : m ≤ j)
    (hir : i ≤ r) (hre : r ≤ ell) (he : E r j) : E i j := by
  by_cases h' : i = r
  · simpa [h'] using he
  rcases h.2.2.1 with h' | ⟨ht,he'⟩
  · omega
  · exact cap i r (ell+1) j (by omega) (by omega) (by omega) he' he

theorem forced_right (E : Nat → Nat → Prop) (cap : Capped E)
    {i j f m p : Nat} (h : RReach E m j p) (hi : i < m)
    (hpf : p ≤ f) (hfj : f ≤ j) (he : E i f) : E i j := by
  by_cases h' : f = j
  · simpa [h'] using he
  rcases h.2.2.1 with h' | ⟨t,ht,heq,he'⟩
  · omega
  · exact cap i t f j (by omega) (by omega) (by omega) he he'

-- P describes the actual leaf-to-root chain, indexed by height.
-- Bounds are half-open; mid at level zero is unused.
structure Path (v : Nat) where
  lo : Nat → Nat
  mid : Nat → Nat
  hi : Nat → Nat
  contains : ∀ t, lo t ≤ v ∧ v < hi t
  nested : ∀ t u, t ≤ u → lo u ≤ lo t ∧ hi t ≤ hi u
  left_child : ∀ c, 0 < c → v < mid c → hi (c-1) = mid c
  right_child : ∀ c, 0 < c → mid c ≤ v → lo (c-1) = mid c

-- These predicates are weaker than actual residual membership: we retain
-- only the active edge and the consequence of the local reach filter.
def RowCharge {v : Nat} (P : Path v) (E : Nat → Nat → Prop) (c b : Nat) : Prop :=
  0 < b ∧ b < c ∧ v < P.mid b ∧ v < P.mid c ∧
  (∃ t, P.mid c ≤ t ∧ t < P.hi c ∧ E v t) ∧
  ∀ t, v < t → t < P.mid c → E v t → t < P.hi b

def ColCharge {v : Nat} (P : Path v) (E : Nat → Nat → Prop) (c b : Nat) : Prop :=
  0 < b ∧ b < c ∧ P.mid b ≤ v ∧ P.mid c ≤ v ∧
  (∃ t, P.lo c ≤ t ∧ t < P.mid c ∧ E t v) ∧
  ∀ t, P.mid c ≤ t → t < v → E t v → P.lo b ≤ t

theorem row_actual_charge {v : Nat} (P : Path v) (E : Nat → Nat → Prop)
    {c b ell f : Nat} (hb : 0 < b) (hbc : b < c)
    (hvb : v < P.mid b) (hvc : v < P.mid c)
    (hf : First E (P.mid c) (P.hi c) v f)
    (hl : LReach E (P.mid c) v ell) (hfilter : ell+1 < P.hi b) :
    RowCharge P E c b := by
  refine ⟨hb,hbc,hvb,hvc,⟨f,hf.1,hf.2.1,hf.2.2.1⟩,?_⟩
  intro t hvt htm he
  have hh := hl.2.2.2 t hvt htm he
  omega

theorem col_actual_charge {v : Nat} (P : Path v) (E : Nat → Nat → Prop)
    {c b p r : Nat} (hb : 0 < b) (hbc : b < c)
    (hvb : P.mid b ≤ v) (hvc : P.mid c ≤ v)
    (hr : Last E (P.lo c) (P.mid c) v r)
    (hp : RReach E (P.mid c) v p) (hfilter : P.lo b < p) :
    ColCharge P E c b := by
  refine ⟨hb,hbc,hvb,hvc,⟨r,hr.1,hr.2.1,hr.2.2.1⟩,?_⟩
  intro t hmt htv he
  have hh := hp.2.2.2 t hmt htv he
  omega

theorem row_no_repeat {v : Nat} (P : Path v) (E : Nat → Nat → Prop)
    {c d b : Nat} (hcd : c < d)
    (hc : RowCharge P E c b) (hd : RowCharge P E d b) : False := by
  rcases hc with ⟨hb,hbc,hvb,hvc,⟨t,ht1,ht2,he⟩,_⟩
  rcases hd with ⟨_,_,_,hvd,_,hd⟩
  have h1 := (P.nested b (c-1) (by omega)).2
  have h2 := P.left_child c (by omega) hvc
  have h3 := (P.nested c (d-1) (by omega)).2
  have h4 := P.left_child d (by omega) hvd
  have ht := hd t (by omega) (by omega) he
  omega

theorem col_no_repeat {v : Nat} (P : Path v) (E : Nat → Nat → Prop)
    {c d b : Nat} (hcd : c < d)
    (hc : ColCharge P E c b) (hd : ColCharge P E d b) : False := by
  rcases hc with ⟨hb,hbc,hbv,hcv,⟨t,ht1,ht2,he⟩,_⟩
  rcases hd with ⟨_,_,_,hdv,_,hd⟩
  have h1 := (P.nested b (c-1) (by omega)).1
  have h2 := P.right_child c (by omega) hcv
  have h3 := (P.nested c (d-1) (by omega)).1
  have h4 := P.right_child d (by omega) hdv
  have ht := hd t (by omega) (by omega) he
  omega

def Charged {v : Nat} (P : Path v) (E : Nat → Nat → Prop) (c b : Nat) : Prop :=
  RowCharge P E c b ∨ ColCharge P E c b

theorem charge_unique {v : Nat} (P : Path v) (E : Nat → Nat → Prop)
    {c d b : Nat} (hc : Charged P E c b) (hd : Charged P E d b) :
    c = d := by
  rcases hc with hc | hc <;> rcases hd with hd | hd
  · by_cases h : c = d
    · exact h
    · rcases Nat.lt_or_gt_of_ne h with hcd | hdc
      · exact False.elim (row_no_repeat P E hcd hc hd)
      · exact False.elim (row_no_repeat P E hdc hd hc)
  · have h1 := hc.2.2.1
    have h2 := hd.2.2.1
    omega
  · have h1 := hc.2.2.1
    have h2 := hd.2.2.1
    omega
  · by_cases h : c = d
    · exact h
    · rcases Nat.lt_or_gt_of_ne h with hcd | hdc
      · exact False.elim (col_no_repeat P E hcd hc hd)
      · exact False.elim (col_no_repeat P E hdc hd hc)

structure Member where
  cut : Nat
  near : Nat
  other : Nat
  deriving DecidableEq

def key (x : Member) : Nat × Nat := (x.near,x.other)

def Allowed {v : Nat} (P : Path v) (E : Nat → Nat → Prop) (H : Nat) (x : Member) : Prop :=
  x.cut ≤ H ∧ 0 < x.other ∧ x.other < x.cut ∧ Charged P E x.cut x.near

theorem member_key_injective {v : Nat} (P : Path v) (E : Nat → Nat → Prop)
    (H : Nat) {x y : Member}
    (hx : Allowed P E H x) (hy : Allowed P E H y) (hk : key x = key y) :
    x = y := by
  have hnear : x.near = y.near := congrArg Prod.fst hk
  have hother : x.other = y.other := congrArg Prod.snd hk
  have hc := charge_unique P E hx.2.2.2 (hnear.symm ▸ hy.2.2.2)
  cases x; cases y
  simp_all

theorem key_bounds {v : Nat} (P : Path v) (E : Nat → Nat → Prop)
    (H : Nat) {x : Member} (hx : Allowed P E H x) :
    0 < x.near ∧ x.near < H ∧ 0 < x.other ∧ x.other < H := by
  obtain ⟨hH,ho,hoc,hc⟩ := hx
  rcases hc with hc | hc
  · have h1 := hc.1
    have h2 := hc.2.1
    omega
  · have h1 := hc.1
    have h2 := hc.2.1
    omega

-- Distinct actual rectangles give distinct triples, since the two
-- comparison nodes of fixed heights on their respective point paths
-- are unique.  The following bound counts any such list.
theorem residual_count {v : Nat} (P : Path v) (E : Nat → Nat → Prop)
    (H : Nat) (l : List Member) (hn : l.Nodup)
    (ha : ∀ x ∈ l, Allowed P E H x) :
    l.length ≤ (H-1)*(H-1) := by
  let ks := (List.range' 1 (H-1)).flatMap
      (fun a => (List.range' 1 (H-1)).map (fun b => (a,b)))
  have hnodup : (l.map key).Nodup := by
    induction l with
    | nil => simp
    | cons x xs ih =>
      rw [List.nodup_cons] at hn
      rw [List.map_cons,List.nodup_cons]
      refine ⟨?_,ih hn.2 (by intro y hy; exact ha y (by simp [hy]))⟩
      intro hmem
      obtain ⟨y,hy,hkey⟩ := List.mem_map.mp hmem
      have hxy := member_key_injective P E H (ha y (by simp [hy])) (ha x (by simp)) hkey
      exact hn.1 (hxy ▸ hy)
  have hsub : l.map key ⊆ ks := by
    intro k hk
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp hk
    have ⟨hn1,hn2,ho1,ho2⟩ := key_bounds P E H (ha x hx)
    apply List.mem_flatMap.mpr
    refine ⟨x.near,?_,?_⟩
    · rw [List.mem_range'_1]; omega
    · apply List.mem_map.mpr
      refine ⟨x.other,?_,rfl⟩
      rw [List.mem_range'_1]; omega
  have hh := hnodup.length_le_of_subset hsub
  have hlen : ks.length = (H-1)*(H-1) := by
    dsimp [ks]
    generalize (H-1) = q
    have hl : ∀ s : List Nat,
        (s.flatMap (fun a => (List.range' 1 q).map (fun b => (a,b)))).length = s.length*q := by
      intro s
      induction s with
      | nil => simp
      | cons a t ih => simp [ih,Nat.add_mul,Nat.add_comm]
    rw [hl]
    simp
  simpa [hlen] using hh

#print axioms first_exists
#print axioms last_exists
#print axioms left_reach_exists
#print axioms right_reach_exists
#print axioms cross_iff
#print axioms forced_left
#print axioms forced_right
#print axioms row_actual_charge
#print axioms col_actual_charge
#print axioms charge_unique
#print axioms residual_count
end CappedCharge45
