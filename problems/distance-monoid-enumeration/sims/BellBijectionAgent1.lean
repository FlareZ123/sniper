import Std

namespace BellBijectionAgent1

/-- The block-minimum map, extended by singleton blocks above n and at zero. -/
structure RootCode (n : Nat) where
  mu : Nat → Nat
  pos : ∀ t, 0 < t → 0 < mu t
  le : ∀ t, mu t ≤ t
  idem : ∀ t, mu (mu t) = mu t
  tail : ∀ t, n < t → mu t = t

/-- Complexity-at-most-two distance monoid on [0,n], extended by max above n. -/
structure DM2 (n : Nat) where
  add : Nat → Nat → Nat
  zero : ∀ x, add 0 x = x
  comm : ∀ x y, add x y = add y x
  infl : ∀ x y, max x y ≤ add x y
  mono : ∀ {x x' y y'}, x ≤ x' → y ≤ y' → add x y ≤ add x' y'
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
  del : ∀ {x y z}, x ≤ y → y ≤ z → add x (add y z) = add y z
  tail : ∀ {x y}, n ≤ max x y → add x y = max x y

private theorem leastExists (p : Nat → Prop) (h : ∃ t, p t) :
    ∃ z, p z ∧ ∀ w, p w → z ≤ w := by
  obtain ⟨t, ht⟩ := h
  induction t using Nat.strongRecOn with
  | ind t ih =>
    by_cases hlt : ∃ u, u < t ∧ p u
    · obtain ⟨u, hu, hpu⟩ := hlt
      exact ih u hu hpu
    · refine ⟨t, ht, ?_⟩
      intro w hw
      by_cases htw : t ≤ w
      · exact htw
      · exact False.elim (hlt ⟨w, by omega, hw⟩)

private noncomputable def least (p : Nat → Prop) (h : ∃ t, p t) : Nat :=
  Classical.choose (leastExists p h)

private theorem least_spec (p : Nat → Prop) (h : ∃ t, p t) : p (least p h) :=
  (Classical.choose_spec (leastExists p h)).1

private theorem least_min (p : Nat → Prop) (h : ∃ t, p t) {w : Nat} (hw : p w) :
    least p h ≤ w := (Classical.choose_spec (leastExists p h)).2 w hw

def qual {n : Nat} (c : RootCode n) (x y z : Nat) : Prop :=
  max x y ≤ z ∧ min x y < c.mu (z+1)

private theorem qual_exists {n : Nat} (c : RootCode n) (x y : Nat) :
    ∃ z, qual c x y z := by
  let z := max n (max x y)
  have hz : n < z+1 := by dsimp [z]; omega
  refine ⟨z, ?_⟩
  unfold qual
  rw [c.tail (z+1) hz]
  dsimp [z]
  omega

noncomputable def plus {n : Nat} (c : RootCode n) (x y : Nat) : Nat :=
  least (qual c x y) (qual_exists c x y)

theorem plus_spec {n : Nat} (c : RootCode n) (x y : Nat) : qual c x y (plus c x y) :=
  least_spec _ _

theorem plus_min {n : Nat} (c : RootCode n) {x y z : Nat} (h : qual c x y z) :
    plus c x y ≤ z := least_min _ _ h

theorem plus_zero {n : Nat} (c : RootCode n) (y : Nat) : plus c 0 y = y := by
  have hq : qual c 0 y y := by
    unfold qual
    simp [c.pos (y+1) (by omega)]
  have h := (plus_spec c 0 y).1
  have hm := plus_min c hq
  omega

theorem plus_comm {n : Nat} (c : RootCode n) (x y : Nat) : plus c x y = plus c y x := by
  have h1 := plus_spec c x y
  have h2 := plus_spec c y x
  unfold qual at h1 h2
  apply Nat.le_antisymm
  · apply plus_min c
    unfold qual
    simpa only [Nat.max_comm x y, Nat.min_comm x y] using h2
  · apply plus_min c
    unfold qual
    simpa only [Nat.max_comm y x, Nat.min_comm y x] using h1

theorem plus_mono {n : Nat} (c : RootCode n) {x x' y y' : Nat}
    (hx : x ≤ x') (hy : y ≤ y') : plus c x y ≤ plus c x' y' := by
  have h := plus_spec c x' y'
  unfold qual at h
  apply plus_min c
  unfold qual
  omega

theorem plus_tail {n : Nat} (c : RootCode n) {x y : Nat} (h : n ≤ max x y) :
    plus c x y = max x y := by
  apply Nat.le_antisymm
  · apply plus_min c
    unfold qual
    rw [c.tail _ (by omega)]
    omega
  · exact (plus_spec c x y).1

theorem plus_fixed_iff {n : Nat} (c : RootCode n) {x y : Nat} (hxy : x ≤ y) :
    plus c x y = y ↔ x < c.mu (y+1) := by
  constructor
  · intro h
    have hs := plus_spec c x y
    rw [h] at hs
    exact (by simpa only [Nat.min_eq_left hxy] using hs.2)
  · intro h
    apply Nat.le_antisymm
    · apply plus_min c
      exact ⟨by omega, by simpa only [Nat.min_eq_left hxy] using h⟩
    · have h := (plus_spec c x y).1
      omega

private theorem sorted_three {n : Nat} (c : RootCode n) {x y z : Nat}
    (hxy : x ≤ y) (hyz : y ≤ z) :
    plus c x (plus c y z) = plus c y z ∧
    plus c y (plus c x z) = plus c y z ∧
    plus c z (plus c x y) = plus c y z := by
  let v := plus c y z
  let w := plus c x y
  let p := c.mu (v+1)
  have hv := plus_spec c y z
  change max y z ≤ v ∧ min y z < p at hv
  have hp : y < p := by omega
  have hzv : z ≤ v := by omega
  have hpv : p ≤ v+1 := c.le _
  have hpp : c.mu p = p := c.idem _
  have hxv : plus c x v = v := (plus_fixed_iff c (by omega)).2 (by omega)
  have hyv : plus c y v = v := (plus_fixed_iff c (by omega)).2 hp
  have hwp : w ≤ p-1 := by
    apply plus_min c
    unfold qual
    have h : p-1+1 = p := by omega
    rw [h,hpp]
    omega
  have hwv : w ≤ v := by omega
  have hyw : y ≤ w := by have h := (plus_spec c x y).1; change max x y ≤ w at h; omega
  have hzw : plus c z w = v := by
    apply Nat.le_antisymm
    · apply plus_min c
      change max z w ≤ v ∧ min z w < p
      omega
    · have h := plus_mono c (Nat.le_refl z) hyw
      rw [plus_comm c z y] at h
      exact h
  have hxzlo : z ≤ plus c x z := by have h := (plus_spec c x z).1; omega
  have hxzhi : plus c x z ≤ v := plus_mono c hxy (Nat.le_refl z)
  have hyxz : plus c y (plus c x z) = v := by
    apply Nat.le_antisymm
    · have h := plus_mono c (Nat.le_refl y) hxzhi
      rw [hyv] at h
      exact h
    · exact plus_mono c (Nat.le_refl y) hxzlo
  exact ⟨hxv,hyxz,hzw⟩

theorem plus_assoc {n : Nat} (c : RootCode n) (x y z : Nat) :
    plus c (plus c x y) z = plus c x (plus c y z) := by
  rcases Nat.le_total x y with hxy | hyx
  · rcases Nat.le_total y z with hyz | hzy
    · obtain ⟨a,b,d⟩ := sorted_three c hxy hyz
      simpa only [plus_comm c (plus c x y) z] using d.trans a.symm
    · rcases Nat.le_total x z with hxz | hzx
      · obtain ⟨a,b,d⟩ := sorted_three c hxz hzy
        rw [plus_comm c (plus c x y) z, plus_comm c y z]
        exact b.trans a.symm
      · obtain ⟨a,b,d⟩ := sorted_three c hzx hxy
        rw [plus_comm c (plus c x y) z, plus_comm c y z]
        exact a.trans b.symm
  · rcases Nat.le_total x z with hxz | hzx
    · obtain ⟨a,b,d⟩ := sorted_three c hyx hxz
      rw [plus_comm c x y, plus_comm c (plus c y x) z]
      exact d.trans b.symm
    · rcases Nat.le_total y z with hyz | hzy
      · obtain ⟨a,b,d⟩ := sorted_three c hyz hzx
        rw [plus_comm c x y, plus_comm c (plus c y x) z]
        exact b.trans d.symm
      · obtain ⟨a,b,d⟩ := sorted_three c hzy hyx
        rw [plus_comm c x y, plus_comm c (plus c y x) z, plus_comm c y z]
        exact a.trans d.symm

noncomputable def decode {n : Nat} (c : RootCode n) : DM2 n where
  add := plus c
  zero := plus_zero c
  comm := plus_comm c
  infl := fun x y => (plus_spec c x y).1
  mono := plus_mono c
  assoc := plus_assoc c
  del := fun hxy hyz => (sorted_three c hxy hyz).1
  tail := plus_tail c

def cutPred {n : Nat} (d : DM2 n) (t x : Nat) : Prop :=
  x = t ∨ (0 < x ∧ x < t ∧ t-1 < d.add x (t-1))

private theorem cut_exists {n : Nat} (d : DM2 n) (t : Nat) : ∃ x, cutPred d t x :=
  ⟨t, Or.inl rfl⟩

noncomputable def extract {n : Nat} (d : DM2 n) (t : Nat) : Nat :=
  least (cutPred d t) (cut_exists d t)

theorem extract_spec {n : Nat} (d : DM2 n) (t : Nat) : cutPred d t (extract d t) :=
  least_spec _ _

theorem extract_min {n : Nat} (d : DM2 n) {t x : Nat} (h : cutPred d t x) :
    extract d t ≤ x := least_min _ _ h

theorem extract_le {n : Nat} (d : DM2 n) (t : Nat) : extract d t ≤ t :=
  extract_min d (Or.inl rfl)

theorem extract_pos {n : Nat} (d : DM2 n) (t : Nat) (ht : 0 < t) : 0 < extract d t := by
  rcases extract_spec d t with h | h
  · omega
  · exact h.1

theorem extract_moves {n : Nat} (d : DM2 n) {t : Nat} (ht : extract d t < t) :
    t-1 < d.add (extract d t) (t-1) := by
  rcases extract_spec d t with h | h
  · omega
  · exact h.2.2

theorem extract_fixed_iff {n : Nat} (d : DM2 n) {x y : Nat} (hxy : x ≤ y) :
    d.add x y = y ↔ x < extract d (y+1) := by
  constructor
  · intro h
    by_cases hlt : x < extract d (y+1)
    · exact hlt
    · have he : extract d (y+1) ≤ x := by omega
      have hm := extract_moves d (t := y+1) (by omega)
      have hmono := d.mono he (Nat.le_refl y)
      simp only [Nat.add_sub_cancel] at hm
      omega
  · intro h
    have hl := d.infl x y
    by_cases he : d.add x y = y
    · exact he
    · have hx : 0 < x := by
        by_cases hx : x = 0
        · rw [hx, d.zero] at he
          exact False.elim (he rfl)
        · omega
      have hq : cutPred d (y+1) x := by
        right
        simp only [Nat.add_sub_cancel]
        exact ⟨hx,by omega,by omega⟩
      have hmin := extract_min d hq
      omega

theorem extract_idem {n : Nat} (d : DM2 n) (t : Nat) :
    extract d (extract d t) = extract d t := by
  let a := extract d t
  let b := extract d a
  change b = a
  have ha := extract_le d t
  change a ≤ t at ha
  have hb := extract_le d a
  change b ≤ a at hb
  by_cases hat : a = t
  · change extract d a = a
    rw [hat]
    exact hat
  · by_cases hba : b = a
    · exact hba
    · have hlt : b < a := by omega
      have hat' : a < t := by omega
      have hmovea := extract_moves d (t := t) hat'
      change t-1 < d.add a (t-1) at hmovea
      have hmoveb := extract_moves d (t := a) hlt
      change a-1 < d.add b (a-1) at hmoveb
      have ha0 : 0 < a := by omega
      have ht0 : t-1+1 = t := by omega
      have hfixa : d.add (a-1) (t-1) = t-1 := by
        apply (extract_fixed_iff d (by omega)).2
        rw [ht0]
        change a-1 < a
        omega
      have hfixb : d.add b (t-1) = t-1 := by
        apply (extract_fixed_iff d (by omega)).2
        rw [ht0]
        exact hlt
      have hmono := d.mono (show a ≤ d.add b (a-1) by omega) (Nat.le_refl (t-1))
      rw [d.assoc, hfixa, hfixb] at hmono
      omega

theorem extract_tail {n : Nat} (d : DM2 n) (t : Nat) (ht : n < t) : extract d t = t := by
  have h := extract_le d t
  by_cases he : extract d t = t
  · exact he
  · have hm := extract_moves d (t := t) (by omega)
    have htail := d.tail (x := extract d t) (y := t-1) (by omega)
    omega

noncomputable def encode {n : Nat} (d : DM2 n) : RootCode n where
  mu := extract d
  pos := extract_pos d
  le := extract_le d
  idem := extract_idem d
  tail := extract_tail d

private theorem RootCode.ext_mu {n : Nat} {c c' : RootCode n} (h : c.mu = c'.mu) : c = c' := by
  cases c
  cases c'
  cases h
  rfl

private theorem DM2.ext_add {n : Nat} {d d' : DM2 n} (h : d.add = d'.add) : d = d' := by
  cases d
  cases d'
  cases h
  rfl

theorem encode_decode {n : Nat} (c : RootCode n) : encode (decode c) = c := by
  apply RootCode.ext_mu
  funext t
  change extract (decode c) t = c.mu t
  let a := c.mu t
  let b := extract (decode c) t
  change b = a
  have ha : a ≤ t := c.le t
  have hb : b ≤ t := extract_le (decode c) t
  by_cases ht : t = 0
  · omega
  · have h : t-1+1 = t := by omega
    by_cases he : b = a
    · exact he
    · rcases Nat.lt_or_gt_of_ne he with hba | hab
      · have hbfix : plus c b (t-1) = t-1 := by
          apply (plus_fixed_iff c (by omega)).2
          rw [h]
          exact hba
        have hcontra := (extract_fixed_iff (decode c) (x := b) (y := t-1) (by omega)).1 hbfix
        rw [h] at hcontra
        change b < b at hcontra
        omega
      · have hafix : (decode c).add a (t-1) = t-1 := by
          apply (extract_fixed_iff (decode c) (by omega)).2
          rw [h]
          exact hab
        have hcontra := (plus_fixed_iff c (x := a) (y := t-1) (by omega)).1 hafix
        rw [h] at hcontra
        change a < a at hcontra
        omega

private theorem decode_encode_sorted {n : Nat} (d : DM2 n) {x y : Nat} (hxy : x ≤ y) :
    plus (encode d) x y = d.add x y := by
  let u := d.add x y
  have hyu : y ≤ u := by have h := d.infl x y; omega
  have hxu : d.add x u = u := d.del (Nat.le_refl x) hxy
  have hqual : qual (encode d) x y u := by
    change max x y ≤ u ∧ min x y < extract d (u+1)
    rw [Nat.min_eq_left hxy]
    exact ⟨by omega, (extract_fixed_iff d (by omega)).1 hxu⟩
  have h1 := plus_min (encode d) hqual
  let z := plus (encode d) x y
  have h2 := plus_spec (encode d) x y
  change max x y ≤ z ∧ min x y < extract d (z+1) at h2
  rw [Nat.min_eq_left hxy] at h2
  have hxz : d.add x z = z := (extract_fixed_iff d (by omega)).2 h2.2
  have h3 := d.mono (Nat.le_refl x) (show y ≤ z by omega)
  rw [hxz] at h3
  change z = u
  exact Nat.le_antisymm h1 h3

theorem decode_encode {n : Nat} (d : DM2 n) : decode (encode d) = d := by
  apply DM2.ext_add
  funext x y
  change plus (encode d) x y = d.add x y
  rcases Nat.le_total x y with hxy | hyx
  · exact decode_encode_sorted d hxy
  · rw [plus_comm (encode d) x y, d.comm x y]
    exact decode_encode_sorted d hyx

#print axioms encode_decode
#print axioms decode_encode


/-- Restrict a partition to its initial segment [1,m]. -/
def truncCode {n : Nat} (c : RootCode n) (m : Nat) : RootCode m where
  mu := fun t => if t ≤ m then c.mu t else t
  pos := by intro t ht; split <;> first | exact c.pos t ht | exact ht
  le := by intro t; split <;> first | exact c.le t | omega
  idem := by
    intro t
    by_cases h : t ≤ m
    · have hmu : c.mu t ≤ m := Nat.le_trans (c.le t) h
      simp [h,hmu,c.idem]
    · simp [h]
  tail := by intro t ht; simp [show ¬t ≤ m by omega]

theorem trunc_natural {n m : Nat} (c : RootCode n) {x y : Nat}
    (hx : x ≤ m) (hy : y ≤ m) :
    plus (truncCode c m) x y = min m (plus c x y) := by
  let d := truncCode c m
  let a := plus d x y
  let b := plus c x y
  change a = min m b
  have ha : qual d x y a := plus_spec d x y
  have hb : qual c x y b := plus_spec c x y
  have ham : a ≤ m := by
    apply plus_min d
    unfold qual
    rw [d.tail (m+1) (by omega)]
    omega
  have hlow : ∀ t, t < m → (qual d x y t ↔ qual c x y t) := by
    intro t ht
    have h : t+1 ≤ m := by omega
    change (max x y ≤ t ∧ min x y < (if t+1 ≤ m then c.mu (t+1) else t+1)) ↔ _
    simp [h,qual]
  by_cases hb_m : b < m
  · have hab : a ≤ b := plus_min d ((hlow b hb_m).2 hb)
    have hba : b ≤ a := plus_min c ((hlow a (by omega)).1 ha)
    omega
  · by_cases ha_m : a < m
    · have hba : b ≤ a := plus_min c ((hlow a ha_m).1 ha)
      omega
    · omega

/-- Idempotents correspond to block minima shifted down one rank. -/
theorem idempotent_iff {n : Nat} (c : RootCode n) (x : Nat) :
    plus c x x = x ↔ c.mu (x+1) = x+1 := by
  rw [plus_fixed_iff c (Nat.le_refl x)]
  have h := c.le (x+1)
  omega

/-- Entrywise order is the reverse pointwise order on block minima. -/
theorem order_iff {n : Nat} (c d : RootCode n) :
    (∀ x y, plus c x y ≤ plus d x y) ↔ (∀ t, d.mu t ≤ c.mu t) := by
  constructor
  · intro h t
    by_cases ht : t = 0
    · subst t
      have hc := c.le 0
      have hd := d.le 0
      omega
    · by_cases hle : d.mu t ≤ c.mu t
      · exact hle
      · have hx : c.mu t ≤ t-1 := by have hd := d.le t; omega
        have hs : plus d (c.mu t) (t-1) = t-1 := by
          apply (plus_fixed_iff d hx).2
          rw [show t-1+1=t by omega]
          omega
        have ho := h (c.mu t) (t-1)
        rw [hs] at ho
        have hi := (plus_spec c (c.mu t) (t-1)).1
        have hf : plus c (c.mu t) (t-1) = t-1 := by omega
        have hbad := (plus_fixed_iff c hx).1 hf
        rw [show t-1+1=t by omega] at hbad
        omega
  · intro h x y
    apply plus_min c
    have hs := plus_spec d x y
    exact ⟨hs.1, Nat.lt_of_lt_of_le hs.2 (h _)⟩

#print axioms trunc_natural
#print axioms idempotent_iff
#print axioms order_iff


/-- Actual positive ranks: partitions are setoids on this finite type. -/
abbrev PosRank (n : Nat) := { t : Nat // 0 < t ∧ t ≤ n }
abbrev Partition (n : Nat) := Setoid (PosRank n)

private def relatedAt {n : Nat} (p : Partition n) (t : PosRank n) (s : Nat) : Prop :=
  ∃ hs : 0 < s ∧ s ≤ n, p.r ⟨s,hs⟩ t

private theorem related_exists {n : Nat} (p : Partition n) (t : PosRank n) :
    ∃ s, relatedAt p t s := ⟨t.val,t.property,p.iseqv.refl t⟩

private noncomputable def rootOf {n : Nat} (p : Partition n) (t : PosRank n) : Nat :=
  least (relatedAt p t) (related_exists p t)

private theorem root_spec {n : Nat} (p : Partition n) (t : PosRank n) :
    relatedAt p t (rootOf p t) := least_spec _ _

private theorem root_min {n : Nat} (p : Partition n) (t : PosRank n) {s : Nat}
    (hs : relatedAt p t s) : rootOf p t ≤ s := least_min _ _ hs

private theorem root_le {n : Nat} (p : Partition n) (t : PosRank n) : rootOf p t ≤ t.val :=
  root_min p t ⟨t.property,p.iseqv.refl t⟩

private theorem root_congr {n : Nat} (p : Partition n) {x y : PosRank n} (h : p.r x y) :
    rootOf p x = rootOf p y := by
  obtain ⟨hx,hrx⟩ := root_spec p x
  obtain ⟨hy,hry⟩ := root_spec p y
  exact Nat.le_antisymm
    (root_min p x ⟨hy,p.iseqv.trans hry (p.iseqv.symm h)⟩)
    (root_min p y ⟨hx,p.iseqv.trans hrx h⟩)

noncomputable def codeOf {n : Nat} (p : Partition n) : RootCode n where
  mu := fun t => if ht : 0 < t ∧ t ≤ n then rootOf p ⟨t,ht⟩ else t
  pos := by
    intro t ht
    split
    · rename_i h
      obtain ⟨hr,_⟩ := root_spec p ⟨t,h⟩
      exact hr.1
    · exact ht
  le := by
    intro t
    split
    · exact root_le p _
    · omega
  idem := by
    intro t
    by_cases h : 0 < t ∧ t ≤ n
    · simp only [dite_eq_left h]
      obtain ⟨hr,hrel⟩ := root_spec p ⟨t,h⟩
      simp only [dite_eq_left hr]
      exact root_congr p hrel
    · simp [h]
  tail := by intro t ht; simp [show ¬(0 < t ∧ t ≤ n) by omega]

@[instance_reducible] def partOf {n : Nat} (c : RootCode n) : Partition n where
  r := fun x y => c.mu x.val = c.mu y.val
  iseqv := ⟨fun _ => rfl, fun h => h.symm, fun h h' => h.trans h'⟩

theorem codeOf_partOf {n : Nat} (c : RootCode n) : codeOf (partOf c) = c := by
  apply RootCode.ext_mu
  funext t
  change (if ht : 0 < t ∧ t ≤ n then rootOf (partOf c) ⟨t,ht⟩ else t) = c.mu t
  by_cases h : 0 < t ∧ t ≤ n
  · simp only [dite_eq_left h]
    have hr : 0 < c.mu t ∧ c.mu t ≤ n := ⟨c.pos t h.1, Nat.le_trans (c.le t) h.2⟩
    have hrel : relatedAt (partOf c) ⟨t,h⟩ (c.mu t) := ⟨hr,c.idem t⟩
    have hle := root_min (partOf c) ⟨t,h⟩ hrel
    obtain ⟨hs,he⟩ := root_spec (partOf c) ⟨t,h⟩
    change c.mu (rootOf (partOf c) ⟨t,h⟩) = c.mu t at he
    have hl := c.le (rootOf (partOf c) ⟨t,h⟩)
    omega
  · simp only [dite_eq_right h]
    by_cases hz : t = 0
    · subst t
      have hl := c.le 0
      omega
    · exact (c.tail t (by omega)).symm

theorem partOf_codeOf {n : Nat} (p : Partition n) : partOf (codeOf p) = p := by
  have h : (partOf (codeOf p)).r = p.r := by
    funext x y
    apply propext
    change (codeOf p).mu x.val = (codeOf p).mu y.val ↔ p.r x y
    change (if h : 0 < x.val ∧ x.val ≤ n then rootOf p ⟨x.val,h⟩ else x.val) =
      (if h : 0 < y.val ∧ y.val ≤ n then rootOf p ⟨y.val,h⟩ else y.val) ↔ _
    simp only [dite_eq_left x.property, dite_eq_left y.property]
    constructor
    · intro he
      obtain ⟨hx,hrx⟩ := root_spec p x
      obtain ⟨hy,hry⟩ := root_spec p y
      have hs : (⟨rootOf p x,hx⟩ : PosRank n) = ⟨rootOf p y,hy⟩ := Subtype.ext he
      rw [hs] at hrx
      exact p.iseqv.trans (p.iseqv.symm hrx) hry
    · exact root_congr p
  generalize he : partOf (codeOf p) = q at h ⊢
  cases q
  cases p
  cases h
  rfl

/-- The finite monoid in the usual, unextended Fin (n+1) formulation. -/
structure FiniteDM2 (n : Nat) where
  add : Fin (n+1) → Fin (n+1) → Fin (n+1)
  zero : ∀ x, add 0 x = x
  comm : ∀ x y, add x y = add y x
  infl : ∀ x y, max x.val y.val ≤ (add x y).val
  mono : ∀ {x x' y y'}, x.val ≤ x'.val → y.val ≤ y'.val → (add x y).val ≤ (add x' y').val
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
  del : ∀ {x y z}, x.val ≤ y.val → y.val ≤ z.val → add x (add y z) = add y z

private theorem bounded_add {n : Nat} (d : DM2 n) {x y : Nat} (hx : x ≤ n) (hy : y ≤ n) :
    d.add x y ≤ n := by
  have h := d.mono hx hy
  have hn := d.tail (x := n) (y := n) (by omega)
  omega

def restrictDM {n : Nat} (d : DM2 n) : FiniteDM2 n where
  add := fun x y => ⟨d.add x.val y.val, by
    have h := bounded_add d (x := x.val) (y := y.val) (by omega) (by omega)
    omega⟩
  zero := by intro x; apply Fin.ext; exact d.zero x.val
  comm := by intro x y; apply Fin.ext; exact d.comm x.val y.val
  infl := fun x y => d.infl x.val y.val
  mono := d.mono
  assoc := by intro x y z; apply Fin.ext; exact d.assoc x.val y.val z.val
  del := by intro x y z hxy hyz; apply Fin.ext; exact d.del hxy hyz

private def extendAdd {n : Nat} (d : FiniteDM2 n) (x y : Nat) : Nat :=
  if h : x ≤ n ∧ y ≤ n then (d.add ⟨x,by omega⟩ ⟨y,by omega⟩).val else max x y

private theorem extend_in {n : Nat} (d : FiniteDM2 n) {x y : Nat} (hx : x ≤ n) (hy : y ≤ n) :
    extendAdd d x y = (d.add ⟨x,by omega⟩ ⟨y,by omega⟩).val := by
  unfold extendAdd
  simp [hx,hy]

private theorem extend_out {n : Nat} (d : FiniteDM2 n) {x y : Nat} (h : n < max x y) :
    extendAdd d x y = max x y := by
  unfold extendAdd
  simp [show ¬(x ≤ n ∧ y ≤ n) by omega]

private theorem extend_bounded {n : Nat} (d : FiniteDM2 n) {x y : Nat} (hx : x ≤ n) (hy : y ≤ n) :
    extendAdd d x y ≤ n := by
  rw [extend_in d hx hy]
  have h := (d.add ⟨x,by omega⟩ ⟨y,by omega⟩).isLt
  omega

private theorem extend_tail {n : Nat} (d : FiniteDM2 n) {x y : Nat} (h : n ≤ max x y) :
    extendAdd d x y = max x y := by
  by_cases hn : n < max x y
  · exact extend_out d hn
  · have hx : x ≤ n := by omega
    have hy : y ≤ n := by omega
    rw [extend_in d hx hy]
    have hi := d.infl ⟨x,by omega⟩ ⟨y,by omega⟩
    have hb := (d.add ⟨x,by omega⟩ ⟨y,by omega⟩).isLt
    change max x y ≤ (d.add ⟨x,by omega⟩ ⟨y,by omega⟩).val at hi
    omega

private theorem extend_infl {n : Nat} (d : FiniteDM2 n) (x y : Nat) :
    max x y ≤ extendAdd d x y := by
  by_cases h : n < max x y
  · rw [extend_out d h]
    omega
  · have hx : x ≤ n := by omega
    have hy : y ≤ n := by omega
    rw [extend_in d hx hy]
    exact d.infl ⟨x,by omega⟩ ⟨y,by omega⟩

private theorem extend_mono {n : Nat} (d : FiniteDM2 n) {x x' y y' : Nat}
    (hx : x ≤ x') (hy : y ≤ y') : extendAdd d x y ≤ extendAdd d x' y' := by
  by_cases h : n < max x' y'
  · rw [extend_out d h]
    by_cases h' : n < max x y
    · rw [extend_out d h']; omega
    · have hbounded := extend_bounded d (x := x) (y := y) (by omega) (by omega)
      omega
  · rw [extend_in d (x := x) (y := y) (by omega) (by omega),
        extend_in d (x := x') (y := y') (by omega) (by omega)]
    exact d.mono hx hy

private theorem extend_comm {n : Nat} (d : FiniteDM2 n) (x y : Nat) :
    extendAdd d x y = extendAdd d y x := by
  by_cases h : n < max x y
  · rw [extend_out d h,extend_out d (by omega),Nat.max_comm]
  · rw [extend_in d (x := x) (y := y) (by omega) (by omega),
        extend_in d (x := y) (y := x) (by omega) (by omega),d.comm]

private theorem extend_assoc {n : Nat} (d : FiniteDM2 n) (x y z : Nat) :
    extendAdd d (extendAdd d x y) z = extendAdd d x (extendAdd d y z) := by
  by_cases h : x ≤ n ∧ y ≤ n ∧ z ≤ n
  · have hxy := extend_bounded d h.1 h.2.1
    have hyz := extend_bounded d h.2.1 h.2.2
    rw [extend_in d hxy h.2.2,extend_in d h.1 hyz]
    have hexy := extend_in d h.1 h.2.1
    have heyz := extend_in d h.2.1 h.2.2
    -- Proof irrelevance makes the bounded casts agree after this equality.
    have hexy' : (⟨extendAdd d x y,by omega⟩ : Fin (n+1)) = d.add ⟨x,by omega⟩ ⟨y,by omega⟩ := Fin.ext hexy
    have heyz' : (⟨extendAdd d y z,by omega⟩ : Fin (n+1)) = d.add ⟨y,by omega⟩ ⟨z,by omega⟩ := Fin.ext heyz
    rw [hexy',heyz',d.assoc]
  · have hmax : n < max (max x y) z := by omega
    have hl : n < max (extendAdd d x y) z := by have hi := extend_infl d x y; omega
    have hr : n < max x (extendAdd d y z) := by have hi := extend_infl d y z; omega
    rw [extend_out d hl,extend_out d hr]
    have hleft : max (extendAdd d x y) z = max (max x y) z := by
      by_cases hxy : n < max x y
      · rw [extend_out d hxy]
      · have hb := extend_bounded d (x := x) (y := y) (by omega) (by omega)
        omega
    have hright : max x (extendAdd d y z) = max x (max y z) := by
      by_cases hyz : n < max y z
      · rw [extend_out d hyz]
      · have hb := extend_bounded d (x := y) (y := z) (by omega) (by omega)
        omega
    rw [hleft,hright,Nat.max_assoc]

private theorem extend_del {n : Nat} (d : FiniteDM2 n) {x y z : Nat}
    (hxy : x ≤ y) (hyz : y ≤ z) : extendAdd d x (extendAdd d y z) = extendAdd d y z := by
  by_cases hz : z ≤ n
  · have hy : y ≤ n := by omega
    have hx : x ≤ n := by omega
    have hb := extend_bounded d hy hz
    rw [extend_in d hx hb]
    have heyz := extend_in d hy hz
    have heyz' : (⟨extendAdd d y z,by omega⟩ : Fin (n+1)) = d.add ⟨y,by omega⟩ ⟨z,by omega⟩ := Fin.ext heyz
    rw [heyz',d.del hxy hyz]
    exact heyz.symm
  · rw [extend_out d (x := y) (y := z) (by omega),extend_out d (x := x) (y := max y z) (by omega)]
    omega

def extendDM {n : Nat} (d : FiniteDM2 n) : DM2 n where
  add := extendAdd d
  zero := by
    intro x
    by_cases hx : x ≤ n
    · rw [extend_in d (x := 0) (y := x) (by omega) hx]
      exact congrArg Fin.val (d.zero ⟨x,by omega⟩)
    · rw [extend_out d (by omega)]
      omega
  comm := extend_comm d
  infl := extend_infl d
  mono := extend_mono d
  assoc := extend_assoc d
  del := extend_del d
  tail := extend_tail d

theorem restrict_extend {n : Nat} (d : FiniteDM2 n) : restrictDM (extendDM d) = d := by
  have he : (restrictDM (extendDM d)).add = d.add := by
    funext x y
    apply Fin.ext
    exact extend_in d (x := x.val) (y := y.val) (by omega) (by omega)
  generalize h : restrictDM (extendDM d) = e at he ⊢
  cases e
  cases d
  cases he
  rfl

theorem extend_restrict {n : Nat} (d : DM2 n) : extendDM (restrictDM d) = d := by
  apply DM2.ext_add
  funext x y
  change extendAdd (restrictDM d) x y = d.add x y
  by_cases h : n < max x y
  · rw [extend_out (restrictDM d) h,d.tail (by omega)]
  · exact extend_in (restrictDM d) (x := x) (y := y) (by omega) (by omega)

/-- The required maps between actual finite partitions and finite monoid laws. -/
noncomputable def partitionToMonoid {n : Nat} (p : Partition n) : FiniteDM2 n :=
  restrictDM (decode (codeOf p))

@[instance_reducible] noncomputable def monoidToPartition {n : Nat} (d : FiniteDM2 n) : Partition n :=
  partOf (encode (extendDM d))

theorem partition_roundtrip {n : Nat} (p : Partition n) :
    monoidToPartition (partitionToMonoid p) = p := by
  unfold monoidToPartition partitionToMonoid
  rw [extend_restrict,encode_decode,partOf_codeOf]

theorem monoid_roundtrip {n : Nat} (d : FiniteDM2 n) :
    partitionToMonoid (monoidToPartition d) = d := by
  unfold monoidToPartition partitionToMonoid
  rw [codeOf_partOf,decode_encode,restrict_extend]

#print axioms partition_roundtrip
#print axioms monoid_roundtrip

end BellBijectionAgent1
