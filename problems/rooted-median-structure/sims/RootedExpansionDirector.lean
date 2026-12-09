import Std

namespace RootedExpansionDirector

/-- Boolean majority is the unique coordinatewise median. -/
def maj (a b c : Bool) : Bool := (a && b) || (a && c) || (b && c)

def bitDist (a b : Bool) : Nat := if a = b then 0 else 1

theorem bit_triangle (a b c : Bool) : bitDist a c <= bitDist a b + bitDist b c := by
  cases a <;> cases b <;> cases c <;> decide

theorem bit_median_iff (a b c m : Bool) :
    (bitDist a m + bitDist m b = bitDist a b ∧
     bitDist b m + bitDist m c = bitDist b c ∧
     bitDist c m + bitDist m a = bitDist c a) ↔ m = maj a b c := by
  cases a <;> cases b <;> cases c <;> cases m <;> decide

/-- The arithmetic separating each factor's triangle deficit. -/
theorem sum_interval_iff (a b c p q r : Nat) (h : c <= a+b) (k : r <= p+q) :
    (a+p)+(b+q)=c+r ↔ a+b=c ∧ p+q=r := by omega

variable {V : Type} (d : V → V → Nat)

def interval (x m y : V) : Prop := d x m + d m y = d x y

def median (x y z m : V) : Prop :=
  interval d x m y ∧ interval d y m z ∧ interval d z m x

def productDist (x y : V × Bool) : Nat := d x.1 y.1 + bitDist x.2 y.2

theorem product_median_iff
    (tri : ∀ a b c : V, d a c <= d a b + d b c)
    (x y z m : V × Bool) :
    median (productDist d) x y z m ↔ median d x.1 y.1 z.1 m.1 ∧ m.2 = maj x.2 y.2 z.2 := by
  have hxy := sum_interval_iff (d x.1 m.1) (d m.1 y.1) (d x.1 y.1)
    (bitDist x.2 m.2) (bitDist m.2 y.2) (bitDist x.2 y.2)
    (tri x.1 m.1 y.1) (bit_triangle x.2 m.2 y.2)
  have hyz := sum_interval_iff (d y.1 m.1) (d m.1 z.1) (d y.1 z.1)
    (bitDist y.2 m.2) (bitDist m.2 z.2) (bitDist y.2 z.2)
    (tri y.1 m.1 z.1) (bit_triangle y.2 m.2 z.2)
  have hzx := sum_interval_iff (d z.1 m.1) (d m.1 x.1) (d z.1 x.1)
    (bitDist z.2 m.2) (bitDist m.2 x.2) (bitDist z.2 x.2)
    (tri z.1 m.1 x.1) (bit_triangle z.2 m.2 x.2)
  unfold median interval productDist
  rw [hxy, hyz, hzx]
  constructor
  · intro ⟨⟨a,p⟩,⟨b,q⟩,c,r⟩
    exact ⟨⟨a,b,c⟩,(bit_median_iff x.2 y.2 z.2 m.2).mp ⟨p,q,r⟩⟩
  · intro ⟨⟨a,b,c⟩,e⟩
    obtain ⟨p,q,r⟩ := (bit_median_iff x.2 y.2 z.2 m.2).mpr e
    exact ⟨⟨a,p⟩,⟨b,q⟩,c,r⟩

/-- A medico root in the base metric. -/
def medico (r : V) : Prop := ∀ x y, ∃ m, median d r x y m ∧ ∀ t, median d r x y t → t = m

/-- The expansion vertex set: a vertex with a bit must be in that piece. -/
def inPiece (P : Bool → V → Prop) (x : V × Bool) : Prop := P x.2 x.1

def convexPieces (P : Bool → V → Prop) : Prop :=
  ∀ i x y m, P i x → P i y → interval d x m y → P i m

theorem majority_has_pair (a b c : Bool) :
    (a = maj a b c ∧ b = maj a b c) ∨
    (b = maj a b c ∧ c = maj a b c) ∨
    (c = maj a b c ∧ a = maj a b c) := by
  cases a <;> cases b <;> cases c <;> decide

theorem lift_median (P : Bool → V → Prop) (cv : convexPieces d P)
    (x y z : V × Bool) (hx : inPiece P x) (hy : inPiece P y) (hz : inPiece P z)
    (m : V) (hm : median d x.1 y.1 z.1 m) :
    inPiece P (m, maj x.2 y.2 z.2) := by
  obtain ⟨hxy,hyz,hzx⟩ := hm
  rcases majority_has_pair x.2 y.2 z.2 with h | h | h
  · exact cv _ _ _ _ (h.1 ▸ hx) (h.2 ▸ hy) hxy
  · exact cv _ _ _ _ (h.1 ▸ hy) (h.2 ▸ hz) hyz
  · exact cv _ _ _ _ (h.1 ▸ hz) (h.2 ▸ hx) hzx

def medicoIn (P : Bool → V → Prop) (r : V × Bool) : Prop :=
    ∀ x y, inPiece P x → inPiece P y →
    ∃ m, inPiece P m ∧ median (productDist d) r x y m ∧
      ∀ t, inPiece P t → median (productDist d) r x y t → t = m

/-- Exact medico-root equivalence, in the actual sum metric of an expansion. -/
theorem expansion_medico_iff (P : Bool → V → Prop)
    (tri : ∀ a b c : V, d a c <= d a b + d b c)
    (cv : convexPieces d P) (cover : ∀ v, P false v ∨ P true v)
    (r : V × Bool) (hr : inPiece P r) :
    medicoIn d P r ↔ medico d r.1 := by
  constructor
  · intro h x y
    have hx : ∃ i, P i x := by rcases cover x with hx | hx; exact ⟨false,hx⟩; exact ⟨true,hx⟩
    have hy : ∃ i, P i y := by rcases cover y with hy | hy; exact ⟨false,hy⟩; exact ⟨true,hy⟩
    obtain ⟨i,hi⟩ := hx
    obtain ⟨j,hj⟩ := hy
    obtain ⟨m,_,hm,uniq⟩ := h (x,i) (y,j) hi hj
    obtain ⟨hm0,hm1⟩ := (product_median_iff d tri r (x,i) (y,j) m).mp hm
    refine ⟨m.1, hm0, ?_⟩
    intro t ht
    have hmem := lift_median d P cv r (x,i) (y,j) hr hi hj t ht
    have htprod := (product_median_iff d tri r (x,i) (y,j) (t, maj r.2 i j)).mpr ⟨ht,rfl⟩
    exact congrArg Prod.fst (uniq _ hmem htprod)
  · intro h x y hx hy
    obtain ⟨m,hm,uniq⟩ := h x.1 y.1
    let m' := (m, maj r.2 x.2 y.2)
    refine ⟨m',lift_median d P cv r x y hr hx hy m hm, (product_median_iff d tri r x y m').mpr ⟨hm,rfl⟩,?_⟩
    intro t _ ht
    obtain ⟨ht0,ht1⟩ := (product_median_iff d tri r x y t).mp ht
    exact Prod.ext (uniq t.1 ht0) ht1

/-- Medico roots in a Boolean family, using the exact cube majority operation. -/
def coordMaj {I : Type} (a b c : I → Bool) : I → Bool := fun i => maj (a i) (b i) (c i)

def cubeMedico {I : Type} (F : (I → Bool) → Prop) (r : I → Bool) : Prop :=
  F r ∧ ∀ x y, F x → F y → F (coordMaj r x y)

/-- Deleting any coordinates sends a medico root to a medico root. -/
theorem projection_medico {I J : Type} (f : J → I) (F : (I → Bool) → Prop)
    (r : I → Bool) (hr : cubeMedico F r) :
    cubeMedico (fun y => ∃ x, F x ∧ y = x ∘ f) (r ∘ f) := by
  refine ⟨⟨r, hr.1, rfl⟩, ?_⟩
  intro x y hx hy
  obtain ⟨a,ha,rfl⟩ := hx
  obtain ⟨b,hb,rfl⟩ := hy
  exact ⟨coordMaj r a b, hr.2 a b ha hb, rfl⟩

/-- The root locus is itself closed under the coordinatewise ternary majority. -/
theorem majority_root_identity (a b c x y : Bool) :
    maj (maj a b c) x y = maj a (maj b x y) (maj c x y) := by
  cases a <;> cases b <;> cases c <;> cases x <;> cases y <;> decide

theorem root_majority_closed {I : Type} (F : (I → Bool) → Prop)
    (a b c : I → Bool) (ha : cubeMedico F a) (hb : cubeMedico F b) (hc : cubeMedico F c) :
    cubeMedico F (coordMaj a b c) := by
  refine ⟨ha.2 b c hb.1 hc.1,?_⟩
  intro x y hx hy
  have e : coordMaj (coordMaj a b c) x y = coordMaj a (coordMaj b x y) (coordMaj c x y) := by
    funext i; exact majority_root_identity (a i) (b i) (c i) (x i) (y i)
  rw [e]
  exact ha.2 _ _ (hb.2 x y hx hy) (hc.2 x y hx hy)

/-- Punctured cube: all Boolean vectors except the all-true vector. -/
def punctured {I : Type} (x : I → Bool) : Prop := ∃ i, x i = false

/-- A root is medico in the punctured cube iff it is present and has at most one true bit. -/
theorem punctured_medico_iff {I : Type} [DecidableEq I] (r : I → Bool) :
    cubeMedico punctured r ↔ punctured r ∧ ∀ i j, r i = true → r j = true → i = j := by
  constructor
  · intro h
    refine ⟨h.1,?_⟩
    intro i j hi hj
    by_cases hn : i = j
    · exact hn
    exfalso
    let x : I → Bool := fun k => if k = i then false else true
    let y : I → Bool := fun k => if k = j then false else true
    have hx : punctured x := ⟨i, by simp [x]⟩
    have hy : punctured y := ⟨j, by simp [y]⟩
    obtain ⟨k,hk⟩ := h.2 x y hx hy
    by_cases hki : k = i
    · subst k; simp [coordMaj, maj, x, y, hi, hn] at hk
    · by_cases hkj : k = j
      · subst k; simp [coordMaj, maj, x, y, hj, Ne.symm hn] at hk
      · simp [coordMaj, maj, x, y, hki, hkj] at hk
  · intro ⟨hr,hs⟩
    refine ⟨hr,?_⟩
    intro x y hx hy
    obtain ⟨i,hi⟩ := hx
    obtain ⟨j,hj⟩ := hy
    by_cases h : i = j
    · subst j; exact ⟨i, by simp [coordMaj, maj, hi, hj]⟩
    · cases hri : r i
      · exact ⟨i,by simp [coordMaj, maj, hi, hri]⟩
      · cases hrj : r j
        · exact ⟨j,by simp [coordMaj, maj, hj, hrj]⟩
        · exact False.elim (h (hs i j hri hrj))

/-- Forgetting any one coordinate of the punctured cube gives the full cube. -/
theorem punctured_projection_full {I : Type} [DecidableEq I] (i : I)
    (y : {j : I // j ≠ i} → Bool) :
    ∃ x : I → Bool, punctured x ∧ ∀ j : {j : I // j ≠ i}, x j.val = y j := by
  let x : I → Bool := fun j => if h : j = i then false else y ⟨j,h⟩
  refine ⟨x, ⟨i,by simp [x]⟩,?_⟩
  intro j
  simp [x, j.property]

/-- Inclusion of Boolean supports. -/
def bitLe {I : Type} (a b : I → Bool) : Prop := ∀ i, a i = true → b i = true

def downClosed {I : Type} (F : (I → Bool) → Prop) : Prop :=
  ∀ a b, bitLe a b → F b → F a

def minimalMissing {I : Type} (F : (I → Bool) → Prop) (s : I → Bool) : Prop :=
  ¬ F s ∧ ∀ t, bitLe t s → ¬ bitLe s t → F t

theorem missing_bit {I : Type} (a b : I → Bool) (h : ¬ bitLe a b) :
    ∃ i, a i = true ∧ b i = false := by
  classical
  apply Classical.byContradiction
  intro hn
  apply h
  intro i hi
  cases e : b i
  · exact False.elim (hn ⟨i,hi,e⟩)
  · rfl

/-- Exact medico-root criterion for a downset with minimal nonfaces below every missing support.
    The minimal-nonface hypothesis follows by finite descent for finite I. -/
theorem downset_medico_iff {I : Type} [DecidableEq I] (F : (I → Bool) → Prop)
    (down : downClosed F)
    (minimal : ∀ t, ¬ F t → ∃ s, bitLe s t ∧ minimalMissing F s)
    (r : I → Bool) :
    cubeMedico F r ↔ F r ∧ ∀ s, minimalMissing F s →
      ∀ i j, s i = true → s j = true → r i = true → r j = true → i = j := by
  constructor
  · intro h
    refine ⟨h.1,?_⟩
    intro s hs i j si sj ri rj
    by_cases hij : i = j
    · exact hij
    exfalso
    let x : I → Bool := fun k => if k = i then false else s k
    let y : I → Bool := fun k => if k = j then false else s k
    have hx : F x := by
      apply hs.2 x
      · intro k hk
        by_cases e : k = i
        · simp [x,e] at hk
        · simpa [x,e] using hk
      · intro hle
        have e := hle i si
        simp [x] at e
    have hy : F y := by
      apply hs.2 y
      · intro k hk
        by_cases e : k = j
        · simp [y,e] at hk
        · simpa [y,e] using hk
      · intro hle
        have e := hle j sj
        simp [y] at e
    apply hs.1
    apply down s (coordMaj r x y) _ (h.2 x y hx hy)
    intro k hk
    by_cases e : k = i
    · subst k; simp [coordMaj, maj, x, y, ri, si, hij]
    · by_cases f : k = j
      · subst k; simp [coordMaj, maj, x, y, rj, sj, Ne.symm hij]
      · simp [coordMaj, maj, x, y, e, f, hk]
  · intro ⟨hr,hs⟩
    refine ⟨hr,?_⟩
    intro x y hx hy
    apply Classical.byContradiction
    intro hn
    obtain ⟨s,hle,hmin⟩ := minimal _ hn
    have hnx : ¬ bitLe s x := fun h => hmin.1 (down _ _ h hx)
    have hny : ¬ bitLe s y := fun h => hmin.1 (down _ _ h hy)
    obtain ⟨i,si,xi⟩ := missing_bit s x hnx
    obtain ⟨j,sj,yj⟩ := missing_bit s y hny
    have mi := hle i si
    have mj := hle j sj
    have ri : r i = true := by
      cases e : r i
      · simp [coordMaj, maj, xi, e] at mi
      · rfl
    have rj : r j = true := by
      cases e : r j
      · simp [coordMaj, maj, yj, e] at mj
      · rfl
    have eq := hs s hmin i j si sj ri rj
    subst j
    simp [coordMaj, maj, xi, yj] at mi

#print axioms bit_median_iff
#print axioms product_median_iff
#print axioms lift_median
#print axioms expansion_medico_iff
#print axioms projection_medico
#print axioms root_majority_closed
#print axioms punctured_medico_iff
#print axioms punctured_projection_full
#print axioms downset_medico_iff

end RootedExpansionDirector
