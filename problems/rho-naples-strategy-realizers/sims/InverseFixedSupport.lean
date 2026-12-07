import Std

namespace NaplesInverse1

abbrev Holes := Nat → Prop

def erase (F : Holes) (x : Nat) : Holes := fun z => F z ∧ z ≠ x

def Forward (F : Holes) (a x : Nat) : Prop :=
  F x ∧ a ≤ x ∧ ∀ z, F z → a ≤ z → x ≤ z

def Backward (F : Holes) (a x : Nat) : Prop :=
  F x ∧ x ≤ a ∧ ∀ z, F z → z ≤ a → z ≤ x

def Full (F : Holes) (a x : Nat) : Prop :=
  Backward F a x ∨ (Forward F a x ∧ ∀ z, F z → a < z)

/-- The literal finite/ray search order, with the street encoded in F. -/
def Literal (F : Holes) (a r x : Nat) : Prop :=
  F x ∧ ((x ≤ a ∧ a ≤ x + r ∧
          ∀ z, F z → z ≤ a → a ≤ z+r → z ≤ x) ∨
        (a < x ∧ (∀ z, F z → z ≤ a → z+r < a) ∧
          ∀ z, F z → a < z → x ≤ z))

theorem literal_zero (F : Holes) (a x : Nat) : Literal F a 0 x ↔ Forward F a x := by
  constructor
  · intro h
    rcases h with ⟨hx, h|h⟩
    · rcases h with ⟨ha,hb,_⟩
      have : x = a := by omega
      subst x
      exact ⟨hx, Nat.le_refl _, fun z _ hz => hz⟩
    · rcases h with ⟨hax, hn, hm⟩
      refine ⟨hx, by omega, ?_⟩
      intro z hz hza
      have : a < z := by
        apply Classical.byContradiction
        intro hh
        have ht := hn z hz (by omega)
        omega
      exact hm z hz this
  · intro h
    rcases h with ⟨hx,hax,hm⟩
    refine ⟨hx, ?_⟩
    by_cases h : x = a
    · left
      subst x
      exact ⟨Nat.le_refl _, by omega, fun z _ hz _ => hz⟩
    · right
      refine ⟨by omega, ?_, ?_⟩
      · intro z hz hza
        apply Classical.byContradiction
        intro hh
        have ht := hm z hz (by omega)
        omega
      · intro z hz hza
        exact hm z hz (by omega)

/-- The max-budget reduction uses the simple nearest-predecessor distance
bound.  In a finite prefix with k-1 occupied spots this hypothesis follows
by counting the occupied consecutive spots strictly above the predecessor. -/
theorem literal_full (F : Holes) (a r x : Nat)
    (reach : ∀ y, Backward F a y → a ≤ y+r) :
    Literal F a r x ↔ Full F a x := by
  constructor
  · intro h
    rcases h with ⟨hx,h|h⟩
    · rcases h with ⟨hxa,hr,hm⟩
      left
      refine ⟨hx,hxa,?_⟩
      intro z hz hza
      by_cases hzx : z≤x
      · exact hzx
      · exact hm z hz hza (by omega)
    · rcases h with ⟨hax,hn,hm⟩
      -- It is enough here to know a nearest predecessor exists whenever
      -- any predecessor exists.  Obtain it by bounded maximization.
      have noPred : ∀ z, F z → a < z := by
        intro z hz
        apply Classical.byContradiction
        intro hza
        have ex : ∃ t, t ≤ a ∧ F t := ⟨z,by omega,hz⟩
        have max_ex : ∀ b : Nat, (∃ t, t ≤ b ∧ F t) →
            ∃ y, F y ∧ y≤b ∧ ∀ t, F t → t≤b → t≤y := by
          intro b
          induction b with
          | zero =>
            intro ⟨t,ht,htF⟩
            have : t=0 := by omega
            subst t
            exact ⟨0,htF,Nat.le_refl _,fun t _ h => h⟩
          | succ b ih =>
            intro ⟨t,ht,htF⟩
            classical
            by_cases hb : F (b+1)
            · exact ⟨b+1,hb,Nat.le_refl _,fun t _ h => h⟩
            · obtain ⟨y,hy,hyb,hymax⟩ := ih ⟨t,by
                apply Classical.byContradiction
                intro h
                have : t=b+1 := by omega
                subst t
                exact hb htF,htF⟩
              refine ⟨y,hy,by omega,?_⟩
              intro t htF ht
              apply hymax t htF
              apply Classical.byContradiction
              intro h
              have : t=b+1 := by omega
              subst t
              exact hb htF
        obtain ⟨y,hy,hyb,hymax⟩ := max_ex a ex
        have hreach := reach y ⟨hy,hyb,hymax⟩
        have hf := hn y hy hyb
        omega
      right
      exact ⟨⟨hx,by omega,fun z hz _ => hm z hz (noPred z hz)⟩,noPred⟩
  · intro h
    rcases h with h|⟨h,hn⟩
    · exact ⟨h.1,Or.inl ⟨h.2.1,reach x h,fun z hz hza _ => h.2.2 z hz hza⟩⟩
    · exact ⟨h.1,Or.inr ⟨hn x h.1,fun z hz hza => by have := hn z hz; omega,
          fun z hz hza => h.2.2 z hz (by omega)⟩⟩

-- Restoring an erased hole: an existing choice either stays the same or
-- is replaced by the one restored hole.  These are literal choice rules.
theorem forward_restore {F : Holes} {a x y : Nat}
    (hx : F x) (h : Forward (erase F x) a y) :
    Forward F a x ∨ Forward F a y := by
  rcases h with ⟨⟨hy,hne⟩,hay,hm⟩
  by_cases hh : a≤x ∧ x≤y
  · left
    refine ⟨hx,hh.1,?_⟩
    intro z hz haz
    by_cases he : z=x
    · omega
    · have := hm z ⟨hz,he⟩ haz
      omega
  · right
    refine ⟨hy,hay,?_⟩
    intro z hz haz
    by_cases he : z=x
    · subst z
      omega
    · exact hm z ⟨hz,he⟩ haz

theorem full_restore {F : Holes} {a x y : Nat}
    (hx : F x) (h : Full (erase F x) a y) :
    Full F a x ∨ Full F a y := by
  rcases h with ⟨⟨hy,hne⟩,hya,hm⟩ | ⟨⟨⟨hy,hne⟩,hay,hm⟩,hn⟩
  · by_cases hh : x≤a ∧ y≤x
    · left; left
      refine ⟨hx,hh.1,?_⟩
      intro z hz hza
      by_cases he : z=x
      · omega
      · have := hm z ⟨hz,he⟩ hza
        omega
    · right; left
      refine ⟨hy,hya,?_⟩
      intro z hz hza
      by_cases he : z=x
      · subst z
        omega
      · exact hm z ⟨hz,he⟩ hza
  · by_cases hxa : x≤a
    · left; left
      refine ⟨hx,hxa,?_⟩
      intro z hz hza
      by_cases he : z=x
      · omega
      · have := hn z ⟨hz,he⟩
        omega
    · have nF : ∀ z, F z → a<z := by
        intro z hz
        by_cases he : z=x
        · omega
        · exact hn z ⟨hz,he⟩
      by_cases hxy : x≤y
      · left; right
        refine ⟨⟨hx,by omega,?_⟩,nF⟩
        intro z hz haz
        by_cases he : z=x
        · omega
        · have := hm z ⟨hz,he⟩ haz
          omega
      · right; right
        refine ⟨⟨hy,hay,?_⟩,nF⟩
        intro z hz haz
        by_cases he : z=x
        · omega
        · exact hm z ⟨hz,he⟩ haz

theorem forward_restrict {F : Holes} {a x y : Nat}
    (h : Forward F a x) (hne : x≠y) : Forward (erase F y) a x :=
  ⟨⟨h.1,hne⟩,h.2.1,fun z hz ha => h.2.2 z hz.1 ha⟩

theorem full_restrict {F : Holes} {a x y : Nat}
    (h : Full F a x) (hne : x≠y) : Full (erase F y) a x := by
  rcases h with h|⟨h,hn⟩
  · exact Or.inl ⟨⟨h.1,hne⟩,h.2.1,fun z hz hza => h.2.2 z hz.1 hza⟩
  · exact Or.inr ⟨forward_restrict h hne,fun z hz => hn z hz.1⟩

theorem forward_same_eligible {F : Holes} {a b x z : Nat}
    (ha : Forward F a x) (hb : Forward F b x) (hz : erase F x z) :
    a≤z ↔ b≤z := by
  constructor
  · intro hza
    have := ha.2.2 z hz.1 hza
    have := hb.2.1
    omega
  · intro hzb
    have := hb.2.2 z hz.1 hzb
    have := ha.2.1
    omega

theorem forward_same_next {F : Holes} {a b x y : Nat}
    (ha : Forward F a x) (hb : Forward F b x)
    (hy : Forward (erase F x) b y) : Forward (erase F x) a y := by
  refine ⟨hy.1,(forward_same_eligible ha hb hy.1).2 hy.2.1,?_⟩
  intro z hz hza
  exact hy.2.2 z hz ((forward_same_eligible ha hb hz).1 hza)

/-- If two full-budget choices coincide, the remaining predecessor domains
are identical.  This handles the fallback-to-minimum case as well. -/
theorem full_same_pred_ordered {F : Holes} {a b x z : Nat}
    (_hab : a≤b) (ha : Full F a x) (hb : Full F b x)
    (hz : erase F x z) (hzb : z≤b) : z≤a := by
  apply Classical.byContradiction
  intro hza
  rcases hb with hb|⟨_,hn⟩
  · have hzx := hb.2.2 z hz.1 hzb
    have hne := hz.2
    rcases ha with ha|⟨ha,hn⟩
    · have := ha.2.1
      omega
    · have := ha.2.2 z hz.1 (by omega)
      omega
  · have := hn z hz.1
    omega

theorem full_same_pred {F : Holes} {a b x z : Nat}
    (ha : Full F a x) (hb : Full F b x) (hz : erase F x z) :
    z≤a ↔ z≤b := by
  rcases Nat.le_total a b with hab|hba
  · exact ⟨fun h => Nat.le_trans h hab,fun h => full_same_pred_ordered hab ha hb hz h⟩
  · exact ⟨fun h => full_same_pred_ordered hba hb ha hz h,fun h => Nat.le_trans h hba⟩

theorem full_same_next {F : Holes} {a b x y : Nat}
    (ha : Full F a x) (hb : Full F b x)
    (hy : Full (erase F x) b y) : Full (erase F x) a y := by
  rcases hy with hy|⟨hy,hn⟩
  · left
    refine ⟨hy.1,(full_same_pred ha hb hy.1).2 hy.2.1,?_⟩
    intro z hz hza
    exact hy.2.2 z hz ((full_same_pred ha hb hz).1 hza)
  · right
    have hn' : ∀ z, erase F x z → a<z := by
      intro z hz
      have h := hn z hz
      apply Classical.byContradiction
      intro hh
      have := (full_same_pred ha hb hz).1 (by omega)
      omega
    refine ⟨⟨hy.1,by have := hn' y hy.1; omega,?_⟩,hn'⟩
    intro z hz _
    exact hy.2.2 z hz (by have := hn z hz; omega)

def validChoice (C : Holes → Nat → Nat → Prop) : Prop :=
  (∀ F a x, C F a x → F x) ∧
  (∀ F a x y, F x → C (erase F x) a y → C F a x ∨ C F a y) ∧
  (∀ F a x y, C F a x → x≠y → C (erase F y) a x) ∧
  (∀ F a b x y, C F a x → C F b x → C (erase F x) b y → C (erase F x) a y)

theorem forward_valid : validChoice Forward := by
  exact ⟨fun _ _ _ h => h.1,fun _ _ _ _ => forward_restore,
    fun _ _ _ _ => forward_restrict,fun _ _ _ _ _ => forward_same_next⟩

theorem full_valid : validChoice Full := by
  refine ⟨?_,fun _ _ _ _ => full_restore,fun _ _ _ _ => full_restrict,
    fun _ _ _ _ _ => full_same_next⟩
  intro F a x h
  rcases h with h|⟨h,_⟩ <;> exact h.1

theorem erase_comm (F : Holes) (x y : Nat) : erase (erase F x) y = erase (erase F y) x := by
  funext z
  apply propext
  constructor
  · rintro ⟨⟨h,hx⟩,hy⟩
    exact ⟨⟨h,hy⟩,hx⟩
  · rintro ⟨⟨h,hy⟩,hx⟩
    exact ⟨⟨h,hx⟩,hy⟩

inductive Run (C : Holes → Nat → Nat → Prop) : List Nat → Holes → Holes → Prop
  | nil (F) : Run C [] F F
  | cons {a w F G x} : C F a x → Run C w (erase F x) G → Run C (a::w) F G

theorem run_swap {C : Holes → Nat → Nat → Prop} (hc : validChoice C)
    {a b w F G} (h : Run C (a::b::w) F G) : Run C (b::a::w) F G := by
  rcases hc with ⟨hf,hr,hrest,hsame⟩
  cases h with
  | cons ha htail =>
    rename_i x
    cases htail with
    | cons hb htail =>
      rename_i y
      have hx := hf F a x ha
      have hy := hf (erase F x) b y hb
      rcases hr F b x y hx hb with hbx|hby
      · exact Run.cons hbx (Run.cons (hsame F a b x y ha hbx hb) htail)
      · have hay := hrest F a x y ha (fun h => hy.2 h.symm)
        rw [erase_comm F x y] at htail
        exact Run.cons hby (Run.cons hay htail)

theorem run_perm {C : Holes → Nat → Nat → Prop} (hc : validChoice C)
    {u v : List Nat} (p : u.Perm v) : ∀ F G, Run C u F G ↔ Run C v F G := by
  induction p with
  | nil => simp
  | cons a p ih =>
    intro F G
    constructor <;> intro h
    · cases h with
      | cons h1 h2 => exact Run.cons h1 ((ih _ _).1 h2)
    · cases h with
      | cons h1 h2 => exact Run.cons h1 ((ih _ _).2 h2)
  | swap a b w =>
    intro F G
    exact ⟨run_swap hc,run_swap hc⟩
  | trans p1 p2 ih1 ih2 =>
    intro F G
    exact (ih1 F G).trans (ih2 F G)

/-- All unmarked zero-budget blocks are abelian, including failure. -/
theorem forward_block_perm {u v : List Nat} (p : u.Perm v) (F G : Holes) :
    Run Forward u F G ↔ Run Forward v F G := run_perm forward_valid p F G

/-- All unmarked maximum-budget blocks are abelian. -/
theorem full_block_perm {u v : List Nat} (p : u.Perm v) (F G : Holes) :
    Run Full u F G ↔ Run Full v F G := run_perm full_valid p F G


/-- The actual finite street: positive spots at most n, not yet occupied. -/
def Street (n : Nat) (occ : List Nat) : Holes :=
  fun z => 0 < z ∧ z ≤ n ∧ z ∉ occ

theorem street_erase (n : Nat) (occ : List Nat) (x : Nat) :
    erase (Street n occ) x = Street n (x :: occ) := by
  funext z
  apply propext
  simp only [erase,Street,List.mem_cons,not_or]
  constructor
  · rintro ⟨⟨hp,hn,ho⟩,hx⟩
    exact ⟨hp,hn,hx,ho⟩
  · rintro ⟨hp,hn,hx,ho⟩
    exact ⟨⟨hp,hn,ho⟩,hx⟩

/-- With k-1 earlier cars, a nearest predecessor is at distance at most
k-1, without assuming that occupied positions are a consecutive interval. -/
theorem predecessor_distance (n : Nat) (occ : List Nat) (a x : Nat)
    (ha : a ≤ n) (h : Backward (Street n occ) a x) :
    a ≤ x + occ.length := by
  have sub : List.range' (x+1) (a-x) ⊆ occ := by
    intro z hz
    obtain ⟨i,hi,hz⟩ := List.mem_range'.1 hz
    have hx := h.1.1
    have hxa := h.2.1
    have hxz : x < z := by omega
    have hza : z ≤ a := by omega
    by_cases hn : z ∈ occ
    · exact hn
    · have hfree : Street n occ z := ⟨by omega,by omega,hn⟩
      have := h.2.2 z hfree hza
      omega
  have hb := (List.nodup_range' (s:=x+1) (n:=a-x) 1).length_le_of_subset sub
  rw [List.length_range'] at hb
  omega

theorem literal_max_finite (n : Nat) (occ : List Nat) (a x : Nat)
    (ha : a ≤ n) :
    Literal (Street n occ) a occ.length x ↔ Full (Street n occ) a x :=
  literal_full _ _ _ _ (fun y hy => predecessor_distance n occ a y ha hy)

theorem bounded_max (F : Holes) (a : Nat) (ex : ∃ t, t≤a ∧ F t) :
    ∃ x, Backward F a x := by
  induction a with
  | zero =>
    obtain ⟨t,ht,hF⟩ := ex
    have : t=0 := by omega
    subst t
    exact ⟨0,hF,Nat.le_refl _,fun t _ h => h⟩
  | succ a ih =>
    classical
    by_cases ha : F (a+1)
    · exact ⟨a+1,ha,Nat.le_refl _,fun t _ h => h⟩
    · obtain ⟨t,ht,hF⟩ := ex
      have ht' : t≤a := by
        by_cases h : t=a+1
        · subst t; exact False.elim (ha hF)
        · omega
      obtain ⟨x,hx,hxa,hm⟩ := ih ⟨t,ht',hF⟩
      refine ⟨x,hx,by omega,?_⟩
      intro t htF ht
      apply hm t htF
      by_cases h : t=a+1
      · subst t; exact False.elim (ha htF)
      · omega

theorem min_exists (F : Holes) (ex : ∃ t, F t) :
    ∃ x, F x ∧ ∀ z, F z → x≤z := by
  obtain ⟨b,hb⟩ := ex
  have aux : ∀ b : Nat, (∃ t, t≤b ∧ F t) →
      ∃ x, F x ∧ x≤b ∧ ∀ z, F z → x≤z := by
    intro b
    induction b with
    | zero =>
      intro ⟨t,ht,hF⟩
      have : t=0 := by omega
      subst t
      exact ⟨0,hF,Nat.le_refl _,fun z _ => Nat.zero_le _⟩
    | succ b ih =>
      classical
      intro ex
      by_cases h : ∃ t, t≤b ∧ F t
      · obtain ⟨x,hx,hxb,hm⟩ := ih h
        exact ⟨x,hx,by omega,hm⟩
      · obtain ⟨t,ht,htF⟩ := ex
        have ht' : t=b+1 := by
          by_cases htb : t≤b
          · exact False.elim (h ⟨t,htb,htF⟩)
          · omega
        subst t
        refine ⟨b+1,htF,Nat.le_refl _,?_⟩
        intro z hz
        by_cases hzb : z≤b
        · exact False.elim (h ⟨z,hzb,hz⟩)
        · omega
  obtain ⟨x,hx,_,hm⟩ := aux b ⟨b,Nat.le_refl _,hb⟩
  exact ⟨x,hx,hm⟩

/-- A literal choice exists exactly when some free spot can be reached by
forward or allowable backward search. -/
theorem literal_exists_iff (F : Holes) (a r : Nat) :
    (∃ x, Literal F a r x) ↔ ∃ z, F z ∧ a≤z+r := by
  constructor
  · rintro ⟨x,hx,h|h⟩
    · exact ⟨x,hx,h.2.1⟩
    · exact ⟨x,hx,by have := h.1; omega⟩
  · intro ⟨z,hz,hzr⟩
    classical
    by_cases hp : ∃ t, t≤a ∧ (F t ∧ a≤t+r)
    · obtain ⟨x,hx,hxa,hm⟩ := bounded_max (fun t => F t ∧ a≤t+r) a hp
      exact ⟨x,hx.1,Or.inl ⟨hxa,hx.2,fun t ht hta htr => hm t ⟨ht,htr⟩ hta⟩⟩
    · have hza : a<z := by
        by_cases h : z≤a
        · exact False.elim (hp ⟨z,h,hz,hzr⟩)
        · omega
      obtain ⟨x,hx,hm⟩ := min_exists (fun t => F t ∧ a<t) ⟨z,hz,hza⟩
      refine ⟨x,hx.1,Or.inr ⟨hx.2,?_,fun t ht hta => hm t ⟨ht,hta⟩⟩⟩
      intro t ht hta
      by_cases htr : a≤t+r
      · exact False.elim (hp ⟨t,hta,ht,htr⟩)
      · omega

theorem street_nonempty (n : Nat) (occ : List Nat) (h : occ.length < n) :
    ∃ x, Street n occ x := by
  classical
  apply Classical.byContradiction
  intro hn
  have sub : List.range' 1 n ⊆ occ := by
    intro x hx
    obtain ⟨i,hi,hx⟩ := List.mem_range'.1 hx
    by_cases ho : x ∈ occ
    · exact ho
    · exact False.elim (hn ⟨x,by omega,by omega,ho⟩)
  have hb := (List.nodup_range' (s:=1) (n:=n) 1).length_le_of_subset sub
  rw [List.length_range'] at hb
  omega

theorem full_exists (F : Holes) (a : Nat) (ex : ∃ x, F x) : ∃ x, Full F a x := by
  classical
  by_cases hp : ∃ x, x≤a ∧ F x
  · obtain ⟨x,hx⟩ := bounded_max F a hp
    exact ⟨x,Or.inl hx⟩
  · have hn : ∀ z, F z → a<z := by
      intro z hz
      by_cases h : z≤a
      · exact False.elim (hp ⟨z,h,hz⟩)
      · omega
    obtain ⟨x,hx,hm⟩ := min_exists F ex
    exact ⟨x,Or.inr ⟨⟨hx,by have := hn x hx; omega,fun z hz _ => hm z hz⟩,hn⟩⟩

theorem literal_max_exists (n : Nat) (occ : List Nat) (a : Nat)
    (ha : a≤n) (h : occ.length<n) : ∃ x, Literal (Street n occ) a occ.length x := by
  obtain ⟨x,hx⟩ := full_exists _ a (street_nonempty n occ h)
  exact ⟨x,(literal_max_finite n occ a x ha).2 hx⟩

inductive LiteralRun (n : Nat) : List (Nat × Nat) → List Nat → List Nat → Prop
  | nil (occ) : LiteralRun n [] occ occ
  | cons {a r w occ out x} : Literal (Street n occ) a r x →
      LiteralRun n w (x::occ) out → LiteralRun n ((a,r)::w) occ out

def maxSpecs (offset : Nat) : List Nat → List (Nat × Nat)
  | [] => []
  | a::w => (a,offset)::maxSpecs (offset+1) w

/-- A maximum-budget suffix can never turn a surviving finite prefix into
failure, as long as the remaining number of cars fits on the street. -/
theorem maximum_suffix (n : Nat) (w occ : List Nat)
    (fit : occ.length+w.length≤n) (legal : ∀ a, a∈w → a≤n) :
    ∃ out, LiteralRun n (maxSpecs occ.length w) occ out := by
  induction w generalizing occ with
  | nil => exact ⟨occ,LiteralRun.nil _⟩
  | cons a w ih =>
    have hl : occ.length<n := by simp at fit; omega
    obtain ⟨x,hx⟩ := literal_max_exists n occ a (legal a (by simp)) hl
    have fit' : (x::occ).length+w.length≤n := by simp at fit ⊢; omega
    obtain ⟨out,hout⟩ := ih (x::occ) fit' (fun a ha => legal a (by simp [ha]))
    exact ⟨out,LiteralRun.cons hx (by simpa [maxSpecs] using hout)⟩

/-- The complete set of forward scan equations is functional; the
right-to-left pending recurrence remains functional when guessed in the
opposite direction.  These are the exact natural-number transitions used
by the counting DP, including the zero-demand case. -/
def step (pending arrivals : Nat) (free : Bool) : Nat × Bool :=
  if free && pending+arrivals>0 then (pending+arrivals-1,false)
  else (pending+arrivals,free)

def scan (rows : List (Nat × Bool)) (pending : Nat) : Nat × List Bool :=
  match rows with
  | [] => (pending,[])
  | (a,f)::xs =>
      let (next,g) := step pending a f
      let (last,gs) := scan xs next
      (last,g::gs)

inductive ReverseTrace : List (Nat × Bool) → Nat → Nat → List Bool → Prop
  | nil (b) : ReverseTrace [] b b []
  | cons {a f xs left right mid g gs} : step mid a f = (left,g) →
      ReverseTrace xs mid right gs → ReverseTrace ((a,f)::xs) left right (g::gs)

theorem reverse_trace_exact (rows : List (Nat × Bool)) (left right : Nat) (out : List Bool) :
    ReverseTrace rows left right out ↔ scan rows.reverse right = (left,out.reverse) := by
  induction rows generalizing left right out with
  | nil =>
    constructor
    · intro h; cases h; rfl
    · intro h
      simp [scan] at h
      rcases h with ⟨h1,h2⟩
      subst left
      cases out with
      | nil => exact ReverseTrace.nil _
      | cons a t => simp at h2
  | cons row rows ih =>
    rcases row with ⟨a,f⟩
    have app : ∀ (u v : List (Nat × Bool)) (b : Nat),
        scan (u++v) b =
          ((scan v (scan u b).1).1, (scan u b).2 ++ (scan v (scan u b).1).2) := by
      intro u
      induction u with
      | nil => intro v b; simp [scan]
      | cons row u ih =>
        intro v b
        rcases row with ⟨a,f⟩
        simp [scan,ih,List.cons_append]
    constructor
    · intro h
      cases h with
      | cons h1 h2 =>
        rw [List.reverse_cons,app,(ih _ _ _).1 h2]
        simp [scan,h1]
    · intro h
      rw [List.reverse_cons,app] at h
      cases e : scan rows.reverse right with
      | mk mid gs =>
        cases s : step mid a f with
        | mk l g =>
          simp [e,scan,s] at h
          rcases h with ⟨hl,ho⟩
          subst left
          have hout : out = g::gs.reverse := by
            have := congrArg List.reverse ho
            simpa using this.symm
          subst out
          exact ReverseTrace.cons s ((ih _ _ _).2 (by simp [e]))

theorem reverse_trace_unique {rows : List (Nat × Bool)} {right l1 l2 : Nat}
    {o1 o2 : List Bool} (h1 : ReverseTrace rows l1 right o1)
    (h2 : ReverseTrace rows l2 right o2) : l1=l2 ∧ o1=o2 := by
  have e1 := (reverse_trace_exact _ _ _ _).1 h1
  have e2 := (reverse_trace_exact _ _ _ _).1 h2
  rw [e1] at e2
  have h := Prod.mk.inj e2
  refine ⟨h.1,?_⟩
  have := congrArg List.reverse h.2
  simpa using this

#print axioms predecessor_distance
#print axioms literal_max_finite
#print axioms literal_exists_iff
#print axioms maximum_suffix
#print axioms reverse_trace_exact
#print axioms reverse_trace_unique

#print axioms literal_zero
#print axioms literal_full
#print axioms forward_same_next
#print axioms full_same_next
#print axioms forward_block_perm
#print axioms full_block_perm

end NaplesInverse1
