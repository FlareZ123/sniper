import Std

namespace NaplesSparse1

/-- The number of virtual preferences weakly below j, with multiplicity. -/
def countLE : List Nat → Nat → Nat
  | [], _ => 0
  | a :: v, j => (if a ≤ j then 1 else 0) + countLE v j

def deficit (v : List Nat) (j : Nat) : Int := (j : Int) - (countLE v j : Int)

def shifted (D : Nat → Int) (a : Nat) (j : Nat) : Int :=
  D j - if a ≤ j then 1 else 0

def Record (D : Nat → Int) (j : Nat) : Prop :=
  0 < j ∧ ∀ h, h < j → D h < D j

def Erase (H : Nat → Prop) (z : Nat) : Nat → Prop := fun j => H j ∧ j ≠ z

def Fwd (H : Nat → Prop) (a z : Nat) : Prop :=
  H z ∧ a ≤ z ∧ ∀ q, H q → a ≤ q → z ≤ q

def cutoff (a r : Nat) : Nat := max 1 (a-r)

/-- Literal left-first parking, followed by ordinary forward parking if no
    free site is available in the permitted backward interval. -/
def Choice (H : Nat → Prop) (a r z : Nat) : Prop :=
  (H z ∧ cutoff a r ≤ z ∧ z ≤ a ∧ ∀ q, H q → q ≤ a → q ≤ z) ∨
  ((∀ q, H q → q ≤ a → q < cutoff a r) ∧ Fwd H a z)

/-- Earliest index attaining the maximum of the deficit on [0,a]. -/
def FirstMax (D : Nat → Int) (a p : Nat) : Prop :=
  p ≤ a ∧ (∀ j, j ≤ a → D j ≤ D p) ∧ ∀ j, j < p → D j < D p

def Effective (v : List Nat) (a r w : Nat) : Prop :=
  ∃ p, FirstMax (deficit v) a p ∧ w = if cutoff a r ≤ p then p else a

theorem countLE_le_length (v : List Nat) (j : Nat) : countLE v j ≤ v.length := by
  induction v with
  | nil => simp [countLE]
  | cons a v ih => simp only [countLE, List.length_cons]; split <;> omega

theorem countLE_mono (v : List Nat) {i j : Nat} (h : i ≤ j) : countLE v i ≤ countLE v j := by
  induction v with
  | nil => simp [countLE]
  | cons a v ih =>
    simp only [countLE]
    split <;> split <;> omega

theorem countLE_full (v : List Nat) (j : Nat) (h : ∀ a ∈ v, a ≤ j) : countLE v j = v.length := by
  induction v with
  | nil => simp [countLE]
  | cons a v ih =>
    have ha := h a (by simp)
    have hv : ∀ b ∈ v, b ≤ j := fun b hb => h b (by simp [hb])
    simp [countLE, ha, ih hv, Nat.add_comm]

theorem countLE_zero (v : List Nat) (h : ∀ a ∈ v, 0 < a) : countLE v 0 = 0 := by
  induction v with
  | nil => simp [countLE]
  | cons a v ih =>
    have ha := h a (by simp)
    have hv : ∀ b ∈ v, 0 < b := fun b hb => h b (by simp [hb])
    simp [countLE, show ¬ a ≤ 0 by omega, ih hv]

theorem deficit_step (v : List Nat) (j : Nat) : deficit v (j+1) ≤ deficit v j + 1 := by
  have hm := countLE_mono v (show j ≤ j+1 by omega)
  unfold deficit
  omega

theorem deficit_cons (v : List Nat) (a : Nat) : deficit (a :: v) = shifted (deficit v) a := by
  funext j
  simp only [deficit, shifted, countLE]
  split <;> simp_all <;> omega

theorem deficit_empty (j : Nat) : deficit [] j = (j : Int) := by simp [deficit, countLE]

theorem record_empty : Record (deficit []) = fun j => 0 < j := by
  funext j; apply propext
  constructor
  · intro h; exact h.1
  · intro h; refine ⟨h, ?_⟩; intro i hi; simp [deficit_empty]; exact hi

theorem firstMax_exists (D : Nat → Int) (a : Nat) : ∃ p, FirstMax D a p := by
  induction a with
  | zero =>
    refine ⟨0, by simp [FirstMax]⟩
  | succ a ih =>
    obtain ⟨p,hp,hmax,hfirst⟩ := ih
    by_cases h : D (a+1) ≤ D p
    · refine ⟨p, by omega, ?_, hfirst⟩
      intro j hj
      by_cases hj' : j ≤ a
      · exact hmax j hj'
      · have : j = a+1 := by omega
        simpa [this] using h
    · refine ⟨a+1, by omega, ?_, ?_⟩
      · intro j hj
        by_cases hj' : j ≤ a
        · have := hmax j hj'; omega
        · have : j = a+1 := by omega
          simp [this]
      · intro j hj
        have := hmax j (by omega); omega

theorem firstMax_unique {D : Nat → Int} {a p q : Nat}
    (hp : FirstMax D a p) (hq : FirstMax D a q) : p = q := by
  by_cases hn : p = q
  · exact hn
  · rcases Nat.lt_or_gt_of_ne hn with h | h
    · have := hp.2.1 q hq.1
      have := hq.2.2 p h
      omega
    · have := hq.2.1 p hp.1
      have := hp.2.2 q h
      omega

theorem firstMax_record {D : Nat → Int} {a p : Nat}
    (hp : FirstMax D a p) (h : 0 < p) : Record D p := ⟨h,hp.2.2⟩

theorem firstMax_last_record {D : Nat → Int} {a p : Nat}
    (hp : FirstMax D a p) : ∀ q, Record D q → q ≤ a → q ≤ p := by
  intro q hq hqa
  by_cases hn : q ≤ p
  · exact hn
  · have := hq.2 p (by omega)
    have := hp.2.1 q hqa
    omega

/-- Existence of the least member of any nonempty predicate on Nat. -/
theorem least_exists (P : Nat → Prop) (h : ∃ n, P n) :
    ∃ n, P n ∧ ∀ m, P m → n ≤ m := by
  obtain ⟨n,hn⟩ := h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hmin : ∀ m, P m → n ≤ m
    · exact ⟨n,hn,hmin⟩
    · obtain ⟨m,hm⟩ := Classical.not_forall.mp hmin
      have hpm : P m := Classical.byContradiction (fun h => hm (fun h' => False.elim (h h')))
      have hlt : m < n := by
        have : ¬ n ≤ m := fun h => hm (fun _ => h)
        omega
      exact ih m hlt hpm

theorem forward_exists (v : List Nat) (a : Nat) : ∃ p, Fwd (Record (deficit v)) a p := by
  let k := a + v.length + 1
  obtain ⟨p,hp⟩ := firstMax_exists (deficit v) k
  have hbound := countLE_le_length v k
  have hmax := hp.2.1 k (Nat.le_refl k)
  have hpos : a < p := by
    unfold deficit at hmax
    dsimp [k] at hmax hbound
    omega
  obtain ⟨q,hq,hmin⟩ := least_exists (fun j => Record (deficit v) j ∧ a ≤ j)
    ⟨p, firstMax_record hp (by omega), by omega⟩
  exact ⟨q,hq.1,hq.2,fun j hj haj => hmin j ⟨hj,haj⟩⟩

/-- Before the first record at or after a, every value is bounded by an
    earlier value strictly before a. -/
theorem before_forward_bound {D : Nat → Int} {a p : Nat} (ha : 0 < a)
    (hp : Fwd (Record D) a p) (j : Nat) (hjp : j < p) :
    ∃ h, h < a ∧ D j ≤ D h := by
  induction j using Nat.strongRecOn with
  | ind j ih =>
    by_cases hja : j < a
    · exact ⟨j,hja,Int.le_refl _⟩
    · have hnot : ¬ Record D j := by
        intro hr
        have := hp.2.2 j hr (by omega)
        omega
      have hh : ∃ h, h < j ∧ D j ≤ D h := by
        have hn : ¬ ∀ h, h < j → D h < D j := fun hh => hnot ⟨by omega,hh⟩
        obtain ⟨h,hh⟩ := Classical.not_forall.mp hn
        have hlt : h < j := Classical.byContradiction (fun hn => hh (fun h' => False.elim (hn h')))
        have hle : D j ≤ D h := by
          have : ¬ D h < D j := fun h' => hh (fun _ => h')
          omega
        exact ⟨h,hlt,hle⟩
      obtain ⟨h,hlt,hle⟩ := hh
      obtain ⟨t,hta,hdt⟩ := ih h hlt (by omega)
      exact ⟨t,hta,by omega⟩

/-- Exact one-insertion abelian law for free sites: subtracting one from
    every deficit value at or after a deletes precisely the first record
    at or after a, provided upward increments are at most one. -/
theorem record_shift {D : Nat → Int} {a p : Nat} (ha : 0 < a)
    (hstep : ∀ j, D (j+1) ≤ D j + 1) (hp : Fwd (Record D) a p) :
    Record (shifted D a) = Erase (Record D) p := by
  funext j; apply propext
  have hpa := hp.2.1
  by_cases hja : j < a
  · have hne : j ≠ p := by omega
    have heq : ∀ h, h ≤ j → shifted D a h = D h := by
      intro h hh; unfold shifted; simp [show ¬ a ≤ h by omega]
    constructor
    · intro hr; refine ⟨⟨hr.1, ?_⟩,hne⟩
      intro h hh; have := hr.2 h hh; rwa [heq h (by omega),heq j (by omega)] at this
    · intro hr; refine ⟨hr.1.1,?_⟩
      intro h hh; rw [heq h (by omega), heq j (by omega)]; exact hr.1.2 h hh
  · have hja' : a ≤ j := by omega
    by_cases hjp : j < p
    · obtain ⟨h,hha,hbound⟩ := before_forward_bound ha hp j hjp
      have hnot : ¬ Record (shifted D a) j := by
        intro hr
        have hh := hr.2 h (by omega)
        unfold shifted at hh
        simp [show ¬ a ≤ h by omega,hja'] at hh
        omega
      have hnot' : ¬ Erase (Record D) p j := by
        intro hr; have := hp.2.2 j hr.1 hja'; omega
      exact iff_of_false hnot hnot'
    · by_cases he : j = p
      · subst j
        have hpp : 0 < p := by omega
        obtain ⟨h,hha,hbound⟩ := before_forward_bound ha hp (p-1) (by omega)
        have hs := hstep (p-1)
        have he : p-1+1 = p := by omega
        rw [he] at hs
        have hnot : ¬ Record (shifted D a) p := by
          intro hr
          have hh := hr.2 h (by omega)
          unfold shifted at hh
          simp [show ¬ a ≤ h by omega,hpa] at hh
          omega
        have hnot' : ¬ Erase (Record D) p p := by simp [Erase]
        exact iff_of_false hnot hnot'
      · have hpj : p < j := by omega
        constructor
        · intro hr; refine ⟨⟨hr.1,?_⟩,he⟩
          intro h hh
          have hlt := hr.2 h hh
          unfold shifted at hlt
          simp [hja'] at hlt
          split at hlt <;> omega
        · intro hr; refine ⟨hr.1.1,?_⟩
          intro h hh
          have hlt := hr.1.2 h hh
          unfold shifted
          simp [hja']
          split
          · omega
          · have hhp : h < p := by omega
            have h₁ := hp.1.2 h hhp
            have h₂ := hr.1.2 p hpj
            omega

theorem record_cons {v : List Nat} {a p : Nat} (ha : 0 < a)
    (hp : Fwd (Record (deficit v)) a p) :
    Record (deficit (a :: v)) = Erase (Record (deficit v)) p := by
  rw [deficit_cons]
  exact record_shift ha (deficit_step v) hp

theorem cutoff_le {a r : Nat} (ha : 0 < a) : cutoff a r ≤ a := by unfold cutoff; omega

theorem effective_exists (v : List Nat) (a r : Nat) : ∃ w, Effective v a r w := by
  obtain ⟨p,hp⟩ := firstMax_exists (deficit v) a
  exact ⟨if cutoff a r ≤ p then p else a, p,hp,rfl⟩

theorem effective_unique {v : List Nat} {a r w w' : Nat}
    (h : Effective v a r w) (h' : Effective v a r w') : w = w' := by
  obtain ⟨p,hp,hw⟩ := h
  obtain ⟨q,hq,hw'⟩ := h'
  rw [firstMax_unique hp hq] at hw
  rw [hw,hw']

theorem effective_bounds {v : List Nat} {a r w : Nat} (ha : 0 < a)
    (h : Effective v a r w) : 0 < w ∧ w ≤ a := by
  obtain ⟨p,hp,hw⟩ := h
  have hp' := hp.1
  rw [hw]
  split
  · have : 0 < cutoff a r := by unfold cutoff; omega
    omega
  · omega

theorem effective_zero {v : List Nat} {a w : Nat} (ha : 0 < a)
    (h : Effective v a 0 w) : w = a := by
  have hb : cutoff a 0 = a := by unfold cutoff; omega
  obtain ⟨p,hp,hw⟩ := h
  have := hp.1
  rw [hb] at hw
  split at hw <;> omega

/-- Literal parking with a backward budget equals one forward insertion at
    the effective preference computed from a first-maximum deficit query. -/
theorem choice_effective {v : List Nat} {a r w z : Nat} (ha : 0 < a)
    (hw : Effective v a r w) :
    Choice (Record (deficit v)) a r z ↔ Fwd (Record (deficit v)) w z := by
  obtain ⟨p,hp,hw⟩ := hw
  have hb := cutoff_le (r := r) ha
  have hpos : 0 < cutoff a r := by unfold cutoff; omega
  have hlast := firstMax_last_record hp
  have hpa := hp.1
  by_cases he : cutoff a r ≤ p
  · have hpr := firstMax_record hp (by omega)
    have hwp : w = p := by simpa [he] using hw
    rw [hwp]
    constructor
    · intro hc
      rcases hc with ⟨hz,hb',hza,hm⟩ | ⟨hn,hf⟩
      · have hzp := hm p hpr hpa
        have hpz := hlast z hz hza
        have : z = p := by omega
        subst z
        exact ⟨hpr,Nat.le_refl _,fun _ _ h => h⟩
      · have := hn p hpr hpa; omega
    · intro hf
      have hzp := hf.2.2 p hpr (Nat.le_refl _)
      have : z = p := by have := hf.2.1; omega
      subst z
      exact Or.inl ⟨hpr,he,hpa,hlast⟩
  · have hwa : w = a := by simpa [he] using hw
    rw [hwa]
    have hn : ∀ q, Record (deficit v) q → q ≤ a → q < cutoff a r := by
      intro q hq hqa
      have := hlast q hq hqa
      omega
    constructor
    · intro hc
      rcases hc with ⟨hz,hb',hza,_⟩ | ⟨_,hf⟩
      · have := hn z hz hza; omega
      · exact hf
    · intro hf; exact Or.inr ⟨hn,hf⟩

/-- Car list contains preference and backward budget. The definition of
    Run is the literal rule, with no virtual-preference reference. -/
inductive Run : (Nat → Prop) → List (Nat × Nat) → List Nat → Prop where
  | nil (H : Nat → Prop) : Run H [] []
  | cons {H : Nat → Prop} {a r z : Nat} {cs : List (Nat × Nat)} {zs : List Nat} :
      Choice H a r z → Run (Erase H z) cs zs → Run H ((a,r)::cs) (z::zs)

/-- The static deficit-correction plan; it queries only preference counts,
    never the actual occupied/free set or the forward parking outcome. -/
inductive Plan : List Nat → List (Nat × Nat) → List Nat → Prop where
  | nil (v : List Nat) : Plan v [] v
  | cons {v : List Nat} {a r w : Nat} {cs : List (Nat × Nat)} {out : List Nat} :
      Effective v a r w → Plan (w::v) cs out → Plan v ((a,r)::cs) out

def InStreet (n : Nat) (H : Nat → Prop) : Nat → Prop := fun j => H j ∧ j ≤ n

def ValidCars (n : Nat) (cs : List (Nat × Nat)) : Prop :=
  ∀ c ∈ cs, 0 < c.1 ∧ c.1 ≤ n

def ValidPrefs (n : Nat) (v : List Nat) : Prop := ∀ a ∈ v, 0 < a ∧ a ≤ n

def Success (n : Nat) (cs : List (Nat × Nat)) : Prop :=
  ∃ zs, Run (fun j => 0 < j ∧ j ≤ n) cs zs

theorem choice_mem {H : Nat → Prop} {a r z : Nat} (h : Choice H a r z) : H z := by
  rcases h with ⟨hz,_,_,_⟩ | ⟨_,hz,_,_⟩ <;> exact hz

theorem choice_unique {H : Nat → Prop} {a r z q : Nat} (h : Choice H a r z)
    (h' : Choice H a r q) : z = q := by
  rcases h with ⟨hz,hb,hza,hm⟩ | ⟨hn,hz,haz,hm⟩ <;>
    rcases h' with ⟨hq,hb',hqa,hm'⟩ | ⟨hn',hq,haq,hm'⟩
  · have := hm q hq hqa; have := hm' z hz hza; omega
  · have := hn' z hz hza; omega
  · have := hn q hq hqa; omega
  · have := hm q hq haq; have := hm' z hz haz; omega

theorem run_unique {H : Nat → Prop} {cs : List (Nat × Nat)} {zs ws : List Nat}
    (h : Run H cs zs) (h' : Run H cs ws) : zs = ws := by
  induction h generalizing ws with
  | nil H => cases h'; rfl
  | cons hc hr ih =>
    cases h' with
    | cons hc' hr' =>
      have he := choice_unique hc hc'
      subst he
      rw [ih hr']

theorem plan_exists (v : List Nat) (cs : List (Nat × Nat)) : ∃ out, Plan v cs out := by
  induction cs generalizing v with
  | nil => exact ⟨v,.nil v⟩
  | cons c cs ih =>
    obtain ⟨a,r⟩ := c
    obtain ⟨w,hw⟩ := effective_exists v a r
    obtain ⟨out,hout⟩ := ih (w::v)
    exact ⟨out,.cons hw hout⟩

theorem plan_unique {v : List Nat} {cs : List (Nat × Nat)} {out out' : List Nat}
    (h : Plan v cs out) (h' : Plan v cs out') : out = out' := by
  induction h generalizing out' with
  | nil v => cases h'; rfl
  | cons he hp ih =>
    cases h' with
    | cons he' hp' =>
      have hw := effective_unique he he'
      subst hw
      exact ih hp'

theorem plan_length {v : List Nat} {cs : List (Nat × Nat)} {out : List Nat}
    (h : Plan v cs out) : out.length = v.length + cs.length := by
  induction h with
  | nil => simp
  | cons he hp ih => simp only [List.length_cons] at *; omega

theorem plan_valid {n : Nat} {v : List Nat} {cs : List (Nat × Nat)} {out : List Nat}
    (h : Plan v cs out) (hv : ValidPrefs n v) (hc : ValidCars n cs) : ValidPrefs n out := by
  induction h with
  | nil => exact hv
  | @cons v a r w cs out he hp ih =>
    have ha := hc (a,r) (by simp)
    have hw := effective_bounds ha.1 he
    apply ih
    · intro b hb
      simp only [List.mem_cons] at hb
      rcases hb with rfl | hb
      · exact ⟨hw.1,by omega⟩
      · exact hv b hb
    · intro c hm; exact hc c (by simp [hm])

/-- The exact final free set of a literal run is the strict-record set of
    the plan's final preference deficit, with all removed spots tracked. -/
theorem plan_run {n : Nat} {v : List Nat} {cs : List (Nat × Nat)} {out : List Nat}
    (h : Plan v cs out) (hc : ValidCars n cs) :
    ∃ zs, Run (Record (deficit v)) cs zs ∧
      ∀ j, Record (deficit out) j ↔ Record (deficit v) j ∧ j ∉ zs := by
  induction h with
  | nil v => exact ⟨[],.nil _,by intro j; simp⟩
  | @cons v a r w cs out he hp ih =>
    have ha := hc (a,r) (by simp)
    have hw := effective_bounds ha.1 he
    obtain ⟨z,hz⟩ := forward_exists v w
    have hchoice := (choice_effective ha.1 he).mpr hz
    obtain ⟨zs,hr,hrec⟩ := ih (fun c hm => hc c (by simp [hm]))
    have heq := record_cons hw.1 hz
    rw [heq] at hr hrec
    refine ⟨z::zs,.cons hchoice hr,?_⟩
    intro j
    rw [hrec]
    simp [Erase, and_assoc]

/-- Restricting to the finite street does not change a successful choice
    inside the street, in either direction. -/
theorem choice_restrict_iff {n a r z : Nat} {H : Nat → Prop}
    (ha : a ≤ n) : Choice (InStreet n H) a r z ↔ Choice H a r z ∧ z ≤ n := by
  constructor
  · intro h
    rcases h with ⟨⟨hz,hzn⟩,hb,hza,hm⟩ | ⟨hn,⟨hz,hzn⟩,haz,hm⟩
    · refine ⟨Or.inl ⟨hz,hb,hza,?_⟩,hzn⟩
      intro q hq hqa; exact hm q ⟨hq,by omega⟩ hqa
    · refine ⟨Or.inr ⟨?_,hz,haz,?_⟩,hzn⟩
      · intro q hq hqa; exact hn q ⟨hq,by omega⟩ hqa
      · intro q hq haq
        by_cases hqn : q ≤ n
        · exact hm q ⟨hq,hqn⟩ haq
        · omega
  · rintro ⟨h,hzn⟩
    rcases h with ⟨hz,hb,hza,hm⟩ | ⟨hn,hz,haz,hm⟩
    · exact Or.inl ⟨⟨hz,hzn⟩,hb,hza,fun q hq hqa => hm q hq.1 hqa⟩
    · exact Or.inr ⟨fun q hq hqa => hn q hq.1 hqa,⟨hz,hzn⟩,haz,fun q hq haq => hm q hq.1 haq⟩

theorem erase_restrict (n : Nat) (H : Nat → Prop) (z : Nat) :
    Erase (InStreet n H) z = InStreet n (Erase H z) := by
  funext j; apply propext; simp [Erase,InStreet]; grind

theorem run_restrict_iff {n : Nat} {H : Nat → Prop} {cs : List (Nat × Nat)} {zs : List Nat}
    (hc : ValidCars n cs) :
    Run (InStreet n H) cs zs ↔ Run H cs zs ∧ ∀ z ∈ zs, z ≤ n := by
  induction cs generalizing H zs with
  | nil =>
    constructor
    · intro hr; cases hr; exact ⟨.nil _,by simp⟩
    · intro hr; cases hr.1; exact .nil _
  | cons c cs ih =>
    obtain ⟨a,r⟩ := c
    have ha := hc (a,r) (by simp)
    have htail : ValidCars n cs := fun c hm => hc c (by simp [hm])
    constructor
    · intro hr
      cases hr with
      | @cons _ _ _ z _ zs hstep hrest =>
        obtain ⟨hz,hzn⟩ := (choice_restrict_iff ha.2).mp hstep
        rw [erase_restrict] at hrest
        obtain ⟨hrest',hall⟩ := (ih htail).mp hrest
        refine ⟨.cons hz hrest',?_⟩
        intro q hq; simp only [List.mem_cons] at hq; rcases hq with rfl | hq
        · exact hzn
        · exact hall q hq
    · rintro ⟨hr,hall⟩
      cases hr with
      | @cons _ _ _ z _ zs hstep hrest =>
        have hzn := hall z (by simp)
        have hz := (choice_restrict_iff ha.2).mpr ⟨hstep,hzn⟩
        have hrest' := (ih htail).mpr ⟨hrest,fun q hq => hall q (by simp [hq])⟩
        rw [← erase_restrict] at hrest'
        exact .cons hz hrest'

/-- Final capacity inequalities are exactly equivalent to there being no
    removed site beyond n, as witnessed by the record at n+1 and all later
    records. The proof does not rely on counting finite sets. -/
theorem final_record_iff {n : Nat} {v : List Nat} (hv : ValidPrefs n v)
    (hlen : v.length = n) :
    Record (deficit v) (n+1) ↔ ∀ j, j ≤ n → j ≤ countLE v j := by
  have hfull := countLE_full v (n+1) (fun a ha => by have := (hv a ha).2; omega)
  have he : deficit v (n+1) = 1 := by unfold deficit; omega
  constructor
  · intro hr j hj
    have h := hr.2 j (by omega)
    rw [he] at h; unfold deficit at h; omega
  · intro h; refine ⟨by omega,?_⟩
    intro j hj
    have := h j (by omega)
    rw [he]; unfold deficit; omega

theorem all_later_records {n : Nat} {v : List Nat} (hv : ValidPrefs n v)
    (hlen : v.length = n) (h : ∀ j, j ≤ n → j ≤ countLE v j) :
    ∀ q, n < q → Record (deficit v) q := by
  intro q hq
  have hfull := countLE_full v q (fun a ha => by have := (hv a ha).2; omega)
  refine ⟨by omega,?_⟩
  intro j hj
  by_cases hjn : j ≤ n
  · have := h j hjn; unfold deficit; omega
  · have hfullj := countLE_full v j (fun a ha => by have := (hv a ha).2; omega)
    unfold deficit; omega

/-- End-to-end theorem for any length and any allowed backward budgets.
    `Plan [] cs v` is the uniquely determined correction word obtained
    by first maxima of prefix preference deficits. `Success` is literal
    finite-street parking. No simulation or occupancy assumption is built
    into the plan or the capacity inequality. -/
theorem success_iff_corrected_prefix_counts {n : Nat} {cs : List (Nat × Nat)} {v : List Nat}
    (hc : ValidCars n cs) (hn : cs.length = n) (hp : Plan [] cs v) :
    Success n cs ↔ ∀ j, j ≤ n → j ≤ countLE v j := by
  have hv := plan_valid hp (by simp [ValidPrefs]) hc
  have hlen := plan_length hp
  simp at hlen
  have hlen' : v.length = n := by omega
  obtain ⟨zs,hr,hrec⟩ := plan_run hp hc
  rw [record_empty] at hr hrec
  constructor
  · rintro ⟨ws,hw⟩
    change Run (InStreet n (fun j => 0 < j)) cs ws at hw
    obtain ⟨hw',hbound⟩ := (run_restrict_iff hc).mp hw
    have heq := run_unique hw' hr
    have hnot : n+1 ∉ zs := by
      intro hm
      have := hbound (n+1) (by rwa [heq]); omega
    have hrecord := (hrec (n+1)).mpr ⟨by omega,hnot⟩
    exact (final_record_iff hv hlen').mp hrecord
  · intro h
    have hall : ∀ z ∈ zs, z ≤ n := by
      intro z hz
      by_cases hn' : z ≤ n
      · exact hn'
      · have hrecord := all_later_records hv hlen' h z (by omega)
        have hnot := ((hrec z).mp hrecord).2
        exact False.elim (hnot hz)
    refine ⟨zs,?_⟩
    change Run (InStreet n (fun j => 0 < j)) cs zs
    exact (run_restrict_iff hc).mpr ⟨hr,hall⟩

/-- The static plan always exists and is unique; the above equivalence
    therefore gives a deterministic preference-only decision criterion. -/
theorem success_iff_exists_plan {n : Nat} {cs : List (Nat × Nat)}
    (hc : ValidCars n cs) (hn : cs.length = n) :
    Success n cs ↔ ∃ v, Plan [] cs v ∧ ∀ j, j ≤ n → j ≤ countLE v j := by
  constructor
  · intro hs
    obtain ⟨v,hv⟩ := plan_exists [] cs
    exact ⟨v,hv,(success_iff_corrected_prefix_counts hc hn hv).mp hs⟩
  · rintro ⟨v,hv,h⟩
    exact (success_iff_corrected_prefix_counts hc hn hv).mpr h

/-- Executable earliest-maximum query, with no simulation of occupied spots. -/
def firstMaxIdx (D : Nat → Int) : Nat → Nat
  | 0 => 0
  | a+1 =>
    let p := firstMaxIdx D a
    if D p < D (a+1) then a+1 else p

theorem firstMaxIdx_correct (D : Nat → Int) (a : Nat) : FirstMax D a (firstMaxIdx D a) := by
  induction a with
  | zero => simp [firstMaxIdx,FirstMax]
  | succ a ih =>
    let q := firstMaxIdx D a
    have hq : FirstMax D a q := ih
    change FirstMax D (a+1) (if D q < D (a+1) then a+1 else q)
    split
    · rename_i h
      refine ⟨Nat.le_refl _,?_,?_⟩
      · intro j hj
        by_cases hja : j ≤ a
        · have := hq.2.1 j hja; omega
        · have : j = a+1 := by omega
          simp [this]
      · intro j hj; have := hq.2.1 j (by omega); omega
    · rename_i h
      refine ⟨by have := hq.1; omega,?_,hq.2.2⟩
      intro j hj
      by_cases hja : j ≤ a
      · exact hq.2.1 j hja
      · have : j = a+1 := by omega
        rw [this]; omega

def effectiveFn (v : List Nat) (a r : Nat) : Nat :=
  let p := firstMaxIdx (deficit v) a
  if cutoff a r ≤ p then p else a

theorem effectiveFn_correct (v : List Nat) (a r : Nat) : Effective v a r (effectiveFn v a r) :=
  ⟨_,firstMaxIdx_correct _ _,rfl⟩

/-- The chronological list of effective preferences. -/
inductive Corrections : List Nat → List (Nat × Nat) → List Nat → Prop where
  | nil (v : List Nat) : Corrections v [] []
  | cons {v : List Nat} {a r w : Nat} {cs : List (Nat × Nat)} {ws : List Nat} :
      Effective v a r w → Corrections (w::v) cs ws → Corrections v ((a,r)::cs) (w::ws)

def correctionWord (v : List Nat) : List (Nat × Nat) → List Nat
  | [] => []
  | (a,r)::cs =>
    let w := effectiveFn v a r
    w :: correctionWord (w::v) cs

theorem correctionWord_correct (v : List Nat) (cs : List (Nat × Nat)) :
    Corrections v cs (correctionWord v cs) := by
  induction cs generalizing v with
  | nil => exact .nil v
  | cons c cs ih =>
    obtain ⟨a,r⟩ := c
    exact .cons (effectiveFn_correct v a r) (ih _)

theorem countLE_append (u v : List Nat) (j : Nat) :
    countLE (u++v) j = countLE u j + countLE v j := by
  induction u with
  | nil => simp [countLE]
  | cons a u ih => simp [countLE,ih,Nat.add_assoc]

theorem countLE_reverse (v : List Nat) (j : Nat) : countLE v.reverse j = countLE v j := by
  induction v with
  | nil => simp [countLE]
  | cons a v ih => simp [List.reverse_cons,countLE_append,countLE,ih,Nat.add_comm]

theorem deficit_reverse (v : List Nat) : deficit v.reverse = deficit v := by
  funext j; simp [deficit,countLE_reverse]

theorem corrections_plan {v : List Nat} {cs : List (Nat × Nat)} {ws : List Nat}
    (h : Corrections v cs ws) : Plan v cs (ws.reverse ++ v) := by
  induction h with
  | nil v => simpa using Plan.nil v
  | @cons v a r w cs ws he hp ih =>
    rw [List.reverse_cons,List.append_assoc]
    exact Plan.cons he ih

def rawLE (cs : List (Nat × Nat)) (j : Nat) : Nat := countLE (cs.map Prod.fst) j

/-- Number of corrected intervals [w,a) covering boundary j. -/
def coverage : List (Nat × Nat) → List Nat → Nat → Nat
  | (a,_)::cs,w::ws,j => (if w ≤ j ∧ j < a then 1 else 0) + coverage cs ws j
  | _,_,_ => 0

def positiveCount : List (Nat × Nat) → Nat
  | [] => 0
  | (_,r)::cs => (if 0 < r then 1 else 0) + positiveCount cs

theorem effective_count_shift {v : List Nat} {a r w j : Nat} (ha : 0 < a)
    (he : Effective v a r w) :
    (if w ≤ j then 1 else 0 : Nat) = (if a ≤ j then 1 else 0) + (if w ≤ j ∧ j < a then 1 else 0) := by
  have hw := (effective_bounds ha he).2
  split <;> split <;> split <;> omega

theorem corrections_count {n : Nat} {v : List Nat} {cs : List (Nat × Nat)} {ws : List Nat}
    (h : Corrections v cs ws) (hc : ValidCars n cs) (j : Nat) :
    countLE ws j = rawLE cs j + coverage cs ws j := by
  induction h with
  | nil v => simp [countLE,rawLE,coverage]
  | @cons v a r w cs ws he hp ih =>
    have ha := hc (a,r) (by simp)
    have htail : ValidCars n cs := fun c hm => hc c (by simp [hm])
    have ht := ih htail
    have hshift := effective_count_shift (j := j) ha.1 he
    simp only [countLE,rawLE,List.map_cons,coverage] at ht ⊢
    dsimp only at *
    omega

theorem coverage_bound {n : Nat} {v : List Nat} {cs : List (Nat × Nat)} {ws : List Nat}
    (h : Corrections v cs ws) (hc : ValidCars n cs) (j : Nat) : coverage cs ws j ≤ positiveCount cs := by
  induction h with
  | nil v => simp [coverage,positiveCount]
  | @cons v a r w cs ws he hp ih =>
    have ha := hc (a,r) (by simp)
    have ht := ih (fun c hm => hc c (by simp [hm]))
    simp only [coverage,positiveCount]
    by_cases hr : 0 < r
    · simp [hr]; split <;> omega
    · have hr' : r=0 := by omega
      subst r
      have hw := effective_zero ha.1 he
      subst w
      have hf : ¬ (a ≤ j ∧ j < a) := by omega
      simp [hf]; exact ht

/-- Explicit original-prefix deficit coverage criterion. Only the cars
    with positive backward allowance can change an effective preference. -/
theorem success_iff_coverage {n : Nat} {cs : List (Nat × Nat)} {ws : List Nat}
    (hc : ValidCars n cs) (hn : cs.length = n) (h : Corrections [] cs ws) :
    Success n cs ↔ ∀ j, j ≤ n → j ≤ rawLE cs j + coverage cs ws j := by
  have hp := corrections_plan h
  have he := success_iff_corrected_prefix_counts hc hn hp
  simp [countLE_reverse] at he
  constructor
  · intro hs j hj
    have := he.mp hs j hj
    rw [corrections_count h hc j] at this
    exact this
  · intro hs
    apply he.mpr
    intro j hj
    rw [corrections_count h hc j]
    exact hs j hj

/-- Entire theorem as an executable computation on the preference word. -/
theorem success_iff_computed_coverage {n : Nat} {cs : List (Nat × Nat)}
    (hc : ValidCars n cs) (hn : cs.length = n) :
    Success n cs ↔ ∀ j, j ≤ n → j ≤ rawLE cs j + coverage cs (correctionWord [] cs) j :=
  success_iff_coverage hc hn (correctionWord_correct [] cs)

/-- A necessary obstruction depending only on the number of nonzero budgets. -/
theorem success_positive_bound {n : Nat} {cs : List (Nat × Nat)}
    (hc : ValidCars n cs) (hn : cs.length = n) (hs : Success n cs) :
    ∀ j, j ≤ n → j ≤ rawLE cs j + positiveCount cs := by
  intro j hj
  have h := (success_iff_computed_coverage hc hn).mp hs j hj
  have hb := coverage_bound (correctionWord_correct [] cs) hc j
  omega

/-- A block of ordinary forward cars contributes only its original
    multiset, in reverse order in the accumulator. -/
def zeros (ps : List Nat) : List (Nat × Nat) := ps.map fun a => (a,0)

theorem zeros_plan (v ps : List Nat) (hp : ∀ a ∈ ps, 0 < a) : Plan v (zeros ps) (ps.reverse ++ v) := by
  induction ps generalizing v with
  | nil => exact .nil v
  | cons a ps ih =>
    have ha := hp a (by simp)
    have he := effectiveFn_correct v a 0
    rw [effective_zero ha he] at he
    have ht := ih (a::v) (fun b hb => hp b (by simp [hb]))
    simp only [zeros,List.map_cons,List.reverse_cons,List.append_assoc,List.singleton_append]
    exact .cons he ht

theorem plan_append {v mid out : List Nat} {cs ds : List (Nat × Nat)}
    (h : Plan v cs mid) (h' : Plan mid ds out) : Plan v (cs++ds) out := by
  induction h with
  | nil => exact h'
  | cons he hp ih => exact .cons he (ih h')

theorem valid_zeros {n : Nat} {ps : List Nat} (h : ValidPrefs n ps) : ValidCars n (zeros ps) := by
  intro c hc
  simp [zeros] at hc
  obtain ⟨a,ha,he⟩ := hc
  subst c
  exact h a ha

theorem valid_append {n : Nat} {cs ds : List (Nat × Nat)} (h : ValidCars n cs) (h' : ValidCars n ds) :
    ValidCars n (cs++ds) := by
  intro c hc
  simp only [List.mem_append] at hc
  rcases hc with hc | hc
  · exact h c hc
  · exact h' c hc

/-- One special car: two original histogram blocks and one earliest
    maximum determine the correction; no forward parking is simulated. -/
theorem one_special_iff {n a r p : Nat} {xs ys : List Nat}
    (hx : ValidPrefs n xs) (hy : ValidPrefs n ys) (ha : 0 < a ∧ a ≤ n)
    (hn : xs.length + 1 + ys.length = n) (hp : FirstMax (deficit xs) a p) :
    let w := if cutoff a r ≤ p then p else a
    Success n (zeros xs ++ [(a,r)] ++ zeros ys) ↔
      ∀ j, j ≤ n → j ≤ countLE (xs ++ a::ys) j + (if w ≤ j ∧ j < a then 1 else 0) := by
  let w := if cutoff a r ≤ p then p else a
  change Success n (zeros xs ++ [(a,r)] ++ zeros ys) ↔ _
  have he : Effective xs.reverse a r w := by
    refine ⟨p,?_,rfl⟩; rw [deficit_reverse]; exact hp
  have hwp := (effective_bounds ha.1 he).1
  have hfirst := zeros_plan [] xs (fun x hx' => (hx x hx').1)
  simp at hfirst
  have hmid : Plan xs.reverse [(a,r)] (w::xs.reverse) := .cons he (.nil _)
  have hlast := zeros_plan (w::xs.reverse) ys (fun y hy' => (hy y hy').1)
  have hplan := plan_append (plan_append hfirst hmid) hlast
  have hc : ValidCars n (zeros xs ++ [(a,r)] ++ zeros ys) :=
    valid_append (valid_append (valid_zeros hx) (by intro c hc; simp at hc; subst c; exact ha)) (valid_zeros hy)
  have hlen : (zeros xs ++ [(a,r)] ++ zeros ys).length = n := by simp [zeros]; omega
  have hshift := success_iff_corrected_prefix_counts hc hlen hplan
  rw [hshift]
  constructor <;> intro h j hj <;> specialize h j hj
  · simp only [countLE_append,countLE_reverse,countLE] at h ⊢
    have hstep := effective_count_shift (j := j) ha.1 he
    dsimp only [w] at hstep h ⊢
    omega
  · simp only [countLE_append,countLE_reverse,countLE] at h ⊢
    have hstep := effective_count_shift (j := j) ha.1 he
    dsimp only [w] at hstep h ⊢
    omega

/-- Two special cars: the second maximum uses the first corrected prefix.
    The three ordinary blocks can be arbitrarily permuted internally. -/
theorem two_special_iff {n a r b s p q : Nat} {xs ys zs : List Nat}
    (hx : ValidPrefs n xs) (hy : ValidPrefs n ys) (hz : ValidPrefs n zs)
    (ha : 0 < a ∧ a ≤ n) (hb : 0 < b ∧ b ≤ n)
    (hn : xs.length + 1 + ys.length + 1 + zs.length = n)
    (hp : FirstMax (deficit xs) a p)
    (hq : FirstMax (deficit (ys.reverse ++ (if cutoff a r ≤ p then p else a)::xs.reverse)) b q) :
    let w := if cutoff a r ≤ p then p else a
    let v := if cutoff b s ≤ q then q else b
    Success n (zeros xs ++ [(a,r)] ++ zeros ys ++ [(b,s)] ++ zeros zs) ↔
      ∀ j, j ≤ n → j ≤ countLE (xs ++ a::ys ++ b::zs) j +
        (if w ≤ j ∧ j < a then 1 else 0) + (if v ≤ j ∧ j < b then 1 else 0) := by
  let w := if cutoff a r ≤ p then p else a
  let v := if cutoff b s ≤ q then q else b
  change Success n (zeros xs ++ [(a,r)] ++ zeros ys ++ [(b,s)] ++ zeros zs) ↔ _
  have he : Effective xs.reverse a r w := by
    refine ⟨p,?_,rfl⟩; rw [deficit_reverse]; exact hp
  have he' : Effective (ys.reverse ++ w::xs.reverse) b s v := ⟨q,hq,rfl⟩
  have hfirst := zeros_plan [] xs (fun x hx' => (hx x hx').1)
  simp at hfirst
  have hmid : Plan xs.reverse [(a,r)] (w::xs.reverse) := .cons he (.nil _)
  have hblock := zeros_plan (w::xs.reverse) ys (fun y hy' => (hy y hy').1)
  have hmid' : Plan (ys.reverse ++ w::xs.reverse) [(b,s)] (v::(ys.reverse ++ w::xs.reverse)) := .cons he' (.nil _)
  have hlast := zeros_plan (v::(ys.reverse ++ w::xs.reverse)) zs (fun z hz' => (hz z hz').1)
  have hplan := plan_append (plan_append (plan_append (plan_append hfirst hmid) hblock) hmid') hlast
  have hca : ValidCars n [(a,r)] := by intro c hc; simp at hc; subst c; exact ha
  have hcb : ValidCars n [(b,s)] := by intro c hc; simp at hc; subst c; exact hb
  have hc : ValidCars n (zeros xs ++ [(a,r)] ++ zeros ys ++ [(b,s)] ++ zeros zs) :=
    valid_append (valid_append (valid_append (valid_append (valid_zeros hx) hca) (valid_zeros hy)) hcb) (valid_zeros hz)
  have hlen : (zeros xs ++ [(a,r)] ++ zeros ys ++ [(b,s)] ++ zeros zs).length = n := by simp [zeros]; omega
  have hshift := success_iff_corrected_prefix_counts hc hlen hplan
  rw [hshift]
  constructor <;> intro h j hj <;> specialize h j hj
  · simp only [countLE_append,countLE_reverse,countLE] at h ⊢
    have hstep := effective_count_shift (j := j) ha.1 he
    have hstep' := effective_count_shift (j := j) hb.1 he'
    dsimp only [w,v] at hstep hstep' h ⊢
    omega
  · simp only [countLE_append,countLE_reverse,countLE] at h ⊢
    have hstep := effective_count_shift (j := j) ha.1 he
    have hstep' := effective_count_shift (j := j) hb.1 he'
    dsimp only [w,v] at hstep hstep' h ⊢
    omega

#print axioms record_shift
#print axioms record_cons
#print axioms choice_effective
#print axioms firstMax_exists
#print axioms forward_exists
#print axioms effective_zero
#print axioms plan_exists
#print axioms plan_unique
#print axioms plan_run
#print axioms run_restrict_iff
#print axioms final_record_iff
#print axioms success_iff_corrected_prefix_counts
#print axioms success_iff_exists_plan
#print axioms firstMaxIdx_correct
#print axioms correctionWord_correct
#print axioms corrections_count
#print axioms coverage_bound
#print axioms success_iff_coverage
#print axioms success_iff_computed_coverage
#print axioms success_positive_bound
#print axioms one_special_iff
#print axioms two_special_iff

end NaplesSparse1
