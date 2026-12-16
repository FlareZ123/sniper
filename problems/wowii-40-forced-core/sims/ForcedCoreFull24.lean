import Std

/- Standalone replay assembly; the next two namespaces are the verbatim
   bodies (single import omitted) of HallUnitEdges24.lean (Agent 24,
   blob ee11dc37d86399596b4e430d4b96292e5e791a35) and ForcedCore14.lean
   (Agent 14, blob 447645b75ff67093f5b481bde4ae5d352d25ddea).
   The final namespace discharges the HallComplete hypothesis. -/


namespace HallUnitEdges24
set_option maxHeartbeats 1500000
set_option linter.unusedSimpArgs false

def total (l : List α) (f : α → Nat) : Nat := (l.map f).sum
def sumN (n : Nat) (f : Fin n → Nat) : Nat := total (List.finRange n) f
def bit (b : Bool) : Nat := if b then 1 else 0
def card (p : Fin n → Bool) : Nat := sumN n (fun i => bit (p i))

theorem total_congr (l : List α) (f g : α → Nat)
    (h : ∀ i ∈ l, f i = g i) : total l f = total l g := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [total, List.map_cons, List.sum_cons]
    rw [h a (by simp)]
    exact congrArg (fun z => g a + z) (ih (fun i hi => h i (by simp [hi])))

theorem total_mono (l : List α) (f g : α → Nat)
    (h : ∀ i ∈ l, f i ≤ g i) : total l f ≤ total l g := by
  induction l with
  | nil => exact Nat.le_refl _
  | cons a l ih =>
    have ha := h a (by simp)
    have ht := ih (fun i hi => h i (by simp [hi]))
    simp only [total, List.map_cons, List.sum_cons] at *
    omega

theorem total_add (l : List α) (f g : α → Nat) :
    total l (fun i => f i + g i) = total l f + total l g := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [total, List.map_cons, List.sum_cons] at *; omega

theorem total_zero (l : List α) : total l (fun _ => 0) = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [total] at *; exact ih

theorem total_swap (l : List α) (m : List β) (f : α → β → Nat) :
    total l (fun a => total m (f a)) = total m (fun b => total l (fun a => f a b)) := by
  induction l with
  | nil =>
    change 0 = total m (fun _ => 0)
    rw [total_zero]
  | cons a l ih =>
    change total m (f a) + total l (fun x => total m (f x)) =
      total m (fun b => f a b + total l (fun x => f x b))
    rw [total_add, ih]

theorem sumN_congr (f g : Fin n → Nat) (h : ∀ i, f i = g i) :
    sumN n f = sumN n g := total_congr _ _ _ (fun i _ => h i)

theorem sumN_mono (f g : Fin n → Nat) (h : ∀ i, f i ≤ g i) :
    sumN n f ≤ sumN n g := total_mono _ _ _ (fun i _ => h i)

theorem sumN_add (f g : Fin n → Nat) :
    sumN n (fun i => f i + g i) = sumN n f + sumN n g := total_add _ _ _

theorem sumN_zero (n : Nat) : sumN n (fun _ => 0) = 0 := total_zero _

theorem sumN_swap (f : Fin n → Fin m → Nat) :
    sumN n (fun a => sumN m (f a)) = sumN m (fun b => sumN n (fun a => f a b)) :=
  total_swap _ _ _

theorem total_at_le (l : List α) (f : α → Nat) (a : α) (ha : a ∈ l) :
    f a ≤ total l f := by
  induction l with
  | nil => simp at ha
  | cons b l ih =>
    simp only [List.mem_cons] at ha
    simp only [total, List.map_cons, List.sum_cons]
    rcases ha with h | h
    · subst b; omega
    · have h' := ih h; simp only [total] at h'; omega

theorem sumN_at_le (f : Fin n → Nat) (i : Fin n) : f i ≤ sumN n f :=
  total_at_le _ _ _ (List.mem_finRange i)

theorem sumN_eq_point_of_le_eq (f g : Fin n → Nat) (hle : ∀ i, f i ≤ g i)
    (heq : sumN n f = sumN n g) (i : Fin n) : f i = g i := by
  have h : sumN n (fun j => g j - f j) + sumN n f = sumN n g := by
    rw [← sumN_add]
    apply sumN_congr
    intro j
    have hj := hle j
    omega
  have hi := sumN_at_le (fun j => g j - f j) i
  have hj := hle i
  omega

theorem bit_mono (x y : Bool) (h : x = true → y = true) : bit x ≤ bit y := by
  cases x <;> cases y <;> simp_all [bit]

theorem bit_eq_inj {x y : Bool} (h : bit x = bit y) : x = y := by
  cases x <;> cases y <;> simp_all [bit]

def singleton (s : Fin n) : Fin n → Bool := fun t => decide (t = s)
def erase (X : Fin n → Bool) (s : Fin n) : Fin n → Bool := fun t => X t && !singleton s t

theorem total_single (l : List (Fin n)) (s : Fin n) (k : Nat)
    (hn : l.Nodup) : total l (fun t => if t = s then k else 0) = if s ∈ l then k else 0 := by
  induction l with
  | nil => simp [total]
  | cons a l ih =>
    have hnd := List.nodup_cons.mp hn
    have ht := ih hnd.2
    by_cases h : a = s
    · subst a
      simp [total, hnd.1] at ht ⊢
      omega
    · have hs : s ≠ a := Ne.symm h
      simp [total, h, hs] at ht ⊢
      exact ht

theorem sumN_single (s : Fin n) (k : Nat) :
    sumN n (fun t => if t = s then k else 0) = k := by
  unfold sumN
  rw [total_single _ s k (List.nodup_finRange n)]
  simp

theorem sumN_erase (f : Fin n → Nat) (s : Fin n) :
    sumN n (fun t => if t = s then 0 else f t) + f s = sumN n f := by
  rw [← sumN_single s (f s), ← sumN_add]
  apply sumN_congr
  intro t
  by_cases h : t = s
  · subst t; simp
  · simp [h]

theorem min_submodular (c a b i u : Nat) (hia : i ≤ a) (hib : i ≤ b)
    (hau : a ≤ u) (hbu : b ≤ u) (hadd : a+b=i+u) :
    min c i + min c u ≤ min c a + min c b := by
  simp only [Nat.min_def]
  split <;> split <;> split <;> split <;> omega

-- A unit-edge bipartite b-matching; no bound on integer demands/capacities.
variable {a b : Nat}
 abbrev Matrix (a b : Nat) := Fin a → Fin b → Bool

def deg (E : Matrix a b) (X : Fin a → Bool) (h : Fin b) : Nat :=
  sumN a (fun s => bit (X s && E s h))

def row (E : Matrix a b) (s : Fin a) : Nat := sumN b (fun h => bit (E s h))

def mass (E : Matrix a b) : Nat := sumN a (row E)

def demand (d : Fin a → Nat) (X : Fin a → Bool) : Nat := sumN a (fun s => if X s then d s else 0)

def rank (E : Matrix a b) (c : Fin b → Nat) (X : Fin a → Bool) : Nat :=
  sumN b (fun h => min (c h) (deg E X h))

def Hall (E : Matrix a b) (d : Fin a → Nat) (c : Fin b → Nat) : Prop :=
  ∀ X, demand d X ≤ rank E c X

def Tight (E : Matrix a b) (d : Fin a → Nat) (c : Fin b → Nat) (X : Fin a → Bool) : Prop :=
  demand d X = rank E c X

def Feasible (E : Matrix a b) (d : Fin a → Nat) (c : Fin b → Nat) (J : Matrix a b) : Prop :=
  (∀ s h, J s h = true → E s h = true) ∧ (∀ s, row J s = d s) ∧
  (∀ h, deg J (fun _ => true) h ≤ c h)

def union (X Y : Fin a → Bool) := fun s => X s || Y s
def inter (X Y : Fin a → Bool) := fun s => X s && Y s

theorem deg_mono (E : Matrix a b) (X Y : Fin a → Bool) (h : Fin b)
    (hle : ∀ s, X s = true → Y s = true) : deg E X h ≤ deg E Y h := by
  apply sumN_mono
  intro s
  apply bit_mono
  intro hs
  exact Bool.and_eq_true_iff.mpr ⟨hle s (Bool.and_eq_true_iff.mp hs).1,(Bool.and_eq_true_iff.mp hs).2⟩

theorem deg_modular (E : Matrix a b) (X Y : Fin a → Bool) (h : Fin b) :
    deg E (union X Y) h + deg E (inter X Y) h = deg E X h + deg E Y h := by
  unfold deg
  rw [← sumN_add, ← sumN_add]
  apply sumN_congr
  intro s
  cases hx : X s <;> cases hy : Y s <;> cases he : E s h <;> simp [union, inter, hx, hy, he, bit]

theorem demand_modular (d : Fin a → Nat) (X Y : Fin a → Bool) :
    demand d (union X Y) + demand d (inter X Y) = demand d X + demand d Y := by
  unfold demand
  rw [← sumN_add, ← sumN_add]
  apply sumN_congr
  intro s
  cases hx : X s <;> cases hy : Y s <;> simp [union, inter, hx, hy]

theorem rank_submodular (E : Matrix a b) (c : Fin b → Nat) (X Y : Fin a → Bool) :
    rank E c (union X Y) + rank E c (inter X Y) ≤ rank E c X + rank E c Y := by
  unfold rank
  rw [← sumN_add, ← sumN_add]
  apply sumN_mono
  intro h
  have hia := deg_mono E (inter X Y) X h (fun s hs => (Bool.and_eq_true_iff.mp hs).1)
  have hib := deg_mono E (inter X Y) Y h (fun s hs => (Bool.and_eq_true_iff.mp hs).2)
  have hau := deg_mono E X (union X Y) h (fun s hs => by simp [union, hs])
  have hbu := deg_mono E Y (union X Y) h (fun s hs => by simp [union, hs])
  have hmod := deg_modular E X Y h
  have hh := min_submodular (c h) (deg E X h) (deg E Y h) (deg E (inter X Y) h) (deg E (union X Y) h) hia hib hau hbu (by omega)
  omega

theorem tight_inter (E : Matrix a b) (d : Fin a → Nat) (c : Fin b → Nat) (H : Hall E d c)
    (X Y : Fin a → Bool) (hx : Tight E d c X) (hy : Tight E d c Y) : Tight E d c (inter X Y) := by
  have hmod := demand_modular d X Y
  have hsub := rank_submodular E c X Y
  have hu := H (union X Y)
  have hi := H (inter X Y)
  unfold Tight at *
  omega


theorem exists_min_nat (P : Nat → Prop) (h : ∃ n, P n) :
    ∃ n, P n ∧ ∀ m, P m → n ≤ m := by
  obtain ⟨n, hn⟩ := h
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hsmall : ∃ m, m < n ∧ P m
    · obtain ⟨m, hm, hPm⟩ := hsmall
      exact ih m hm hPm
    · refine ⟨n, hn, ?_⟩
      intro m hm
      apply Nat.le_of_not_gt
      intro hlt
      exact hsmall ⟨m,hlt,hm⟩

theorem card_mono (X Y : Fin n → Bool) (hle : ∀ s, X s = true → Y s = true) :
    card X ≤ card Y := by
  apply sumN_mono
  intro s
  exact bit_mono _ _ (hle s)

theorem card_eq_point_of_subset (X Y : Fin n → Bool) (hle : ∀ s, X s = true → Y s = true)
    (heq : card X = card Y) (s : Fin n) : X s = Y s := by
  apply bit_eq_inj
  apply sumN_eq_point_of_le_eq _ _ (fun t => bit_mono _ _ (hle t)) heq

theorem deg_erase (E : Matrix a b) (X : Fin a → Bool) (s : Fin a) (h : Fin b) :
    deg E (erase X s) h + bit (X s && E s h) = deg E X h := by
  unfold deg
  have he : sumN a (fun t => bit (erase X s t && E t h)) =
      sumN a (fun t => if t = s then 0 else bit (X t && E t h)) := by
    apply sumN_congr
    intro t
    by_cases ht : t = s
    · subst t; simp [erase, singleton, bit]
    · simp [erase, singleton, ht]
  rw [he]
  exact sumN_erase _ s

theorem demand_erase (d : Fin a → Nat) (X : Fin a → Bool) (s : Fin a) (hs : X s = true) :
    demand d (erase X s) + d s = demand d X := by
  unfold demand
  have he : sumN a (fun t => if erase X s t then d t else 0) =
      sumN a (fun t => if t = s then 0 else if X t then d t else 0) := by
    apply sumN_congr
    intro t
    by_cases ht : t = s
    · subst t; simp [erase, singleton]
    · simp [erase, singleton, ht]
  rw [he]
  have he' := sumN_erase (fun t => if X t then d t else 0) s
  simpa [hs] using he'

def without (E : Matrix a b) (s : Fin a) (h : Fin b) : Matrix a b :=
  fun t k => E t k && !(decide (t = s) && decide (k = h))

theorem without_subset (E : Matrix a b) (s : Fin a) (h : Fin b) :
    ∀ t k, without E s h t k = true → E t k = true := by
  intro t k ht
  exact (Bool.and_eq_true_iff.mp ht).1

theorem without_deg_same (E : Matrix a b) (X : Fin a → Bool) (s : Fin a) (h : Fin b) :
    deg (without E s h) X h = deg E (erase X s) h := by
  apply sumN_congr
  intro t
  by_cases ht : t = s
  · subst t; simp [without, erase, singleton]
  · simp [without, erase, singleton, ht]

theorem without_deg_other (E : Matrix a b) (X : Fin a → Bool) (s : Fin a) (h k : Fin b) (hk : k ≠ h) :
    deg (without E s h) X k = deg E X k := by
  apply sumN_congr
  intro t
  simp [without, hk]

theorem min_step (c x y : Nat) (w : Bool) (he : y + bit w = x) :
    min c y + bit (w && decide (x ≤ c)) = min c x := by
  cases hw : w <;> simp [hw, bit] at he ⊢
  · omega
  · simp only [Nat.min_def]
    split <;> split <;> split <;> omega

theorem rank_erase (E : Matrix a b) (c : Fin b → Nat) (X : Fin a → Bool) (s : Fin a) :
    rank E c (erase X s) + sumN b (fun h => bit (X s && E s h && decide (deg E X h ≤ c h))) = rank E c X := by
  unfold rank
  rw [← sumN_add]
  apply sumN_congr
  intro h
  exact min_step (c h) (deg E X h) (deg E (erase X s) h) (X s && E s h) (deg_erase E X s h)

theorem without_rank (E : Matrix a b) (c : Fin b → Nat) (X : Fin a → Bool) (s : Fin a) (h : Fin b) :
    rank (without E s h) c X + bit (X s && E s h && decide (deg E X h ≤ c h)) = rank E c X := by
  unfold rank
  rw [← sumN_single h (bit (X s && E s h && decide (deg E X h ≤ c h))), ← sumN_add]
  apply sumN_congr
  intro k
  by_cases hk : k = h
  · subst k
    simp only [if_pos rfl, without_deg_same]
    exact min_step (c h) (deg E X h) (deg E (erase X s) h) (X s && E s h) (deg_erase E X s h)
  · simp [hk, without_deg_other E X s h k hk]

theorem mass_cols (E : Matrix a b) : mass E = sumN b (fun h => deg E (fun _ => true) h) := by
  unfold mass row deg
  rw [sumN_swap]
  apply sumN_congr
  intro h
  simp

theorem without_mass (E : Matrix a b) (s : Fin a) (h : Fin b) (he : E s h = true) :
    mass (without E s h) + 1 = mass E := by
  rw [mass_cols, mass_cols, ← sumN_single h 1, ← sumN_add]
  apply sumN_congr
  intro k
  by_cases hk : k = h
  · subst k
    simp only [if_pos rfl, without_deg_same]
    have h' := deg_erase E (fun _ => true) s h
    simpa [he, bit] using h'
  · simp [hk, without_deg_other E (fun _ => true) s h k hk]

-- If deleting an allowed unit edge destroys Hall, a tight set containing its
-- label exposes that edge (the degree into its target is not above capacity).
theorem essential_exposure (E : Matrix a b) (d : Fin a → Nat) (c : Fin b → Nat)
    (H : Hall E d c) (s : Fin a) (h : Fin b)
    (hess : ¬ Hall (without E s h) d c) :
    ∃ X, Tight E d c X ∧ X s = true ∧ deg E X h ≤ c h := by
  classical
  have hex : ∃ X, rank (without E s h) c X < demand d X := by
    apply Classical.byContradiction
    intro hn
    apply hess
    intro X
    apply Nat.le_of_not_gt
    intro hh
    exact hn ⟨X,hh⟩
  obtain ⟨X,hX⟩ := hex
  have hr := H X
  have hd := without_rank E c X s h
  let w := X s && E s h && decide (deg E X h ≤ c h)
  change rank (without E s h) c X + bit w = rank E c X at hd
  have hw : w = true := by
    cases hW : w
    · simp [hW, bit] at hd
      omega
    · rfl
  have h1 : bit w = 1 := by simp [hw, bit]
  have ht : Tight E d c X := by unfold Tight; omega
  have hx : X s = true := (Bool.and_eq_true_iff.mp (Bool.and_eq_true_iff.mp hw).1).1
  have hdeg : deg E X h ≤ c h := of_decide_eq_true (Bool.and_eq_true_iff.mp hw).2
  exact ⟨X,ht,hx,hdeg⟩

theorem minimal_tight_subset (E : Matrix a b) (d : Fin a → Nat) (c : Fin b → Nat)
    (H : Hall E d c) (s : Fin a) (hex : ∃ X, Tight E d c X ∧ X s = true) :
    ∃ X, Tight E d c X ∧ X s = true ∧
       ∀ Y, Tight E d c Y → Y s = true → ∀ t, X t = true → Y t = true := by
  let P := fun k : Nat => ∃ X : Fin a → Bool, Tight E d c X ∧ X s = true ∧ card X = k
  have hp : ∃ k, P k := by
    obtain ⟨X,hx,hs⟩ := hex
    exact ⟨card X,X,hx,hs,rfl⟩
  obtain ⟨k,⟨X,hx,hs,hk⟩,hmin⟩ := exists_min_nat P hp
  refine ⟨X,hx,hs,?_⟩
  intro Y hy hys t ht
  have hi := tight_inter E d c H X Y hx hy
  have his : inter X Y s = true := by simp [inter, hs, hys]
  have hle := hmin (card (inter X Y)) ⟨inter X Y,hi,his,rfl⟩
  have hsub : ∀ v, inter X Y v = true → X v = true := fun v hv => (Bool.and_eq_true_iff.mp hv).1
  have hle' := card_mono (inter X Y) X hsub
  have heq : card (inter X Y) = card X := by omega
  have hp' := card_eq_point_of_subset (inter X Y) X hsub heq t
  have ht' : inter X Y t = true := hp'.trans ht
  exact (Bool.and_eq_true_iff.mp ht').2

-- A Hall-feasible edge-minimal matrix contains at most the prescribed row
-- demand at each label: one common tight set exposes every edge in that row.
theorem essential_row_le (E : Matrix a b) (d : Fin a → Nat) (c : Fin b → Nat)
    (H : Hall E d c) (ess : ∀ s h, E s h = true → ¬ Hall (without E s h) d c)
    (s : Fin a) : row E s ≤ d s := by
  classical
  by_cases has : ∃ h, E s h = true
  · obtain ⟨h,hh⟩ := has
    obtain ⟨Y,hy,hys,_⟩ := essential_exposure E d c H s h (ess s h hh)
    obtain ⟨X,hx,hxs,hmin⟩ := minimal_tight_subset E d c H s ⟨Y,hy,hys⟩
    have exp : ∀ k, E s k = true → deg E X k ≤ c k := by
      intro k hk
      obtain ⟨Z,hz,hzs,he⟩ := essential_exposure E d c H s k (ess s k hk)
      exact Nat.le_trans (deg_mono E X Z k (hmin Z hz hzs)) he
    have hsum : sumN b (fun k => bit (X s && E s k && decide (deg E X k ≤ c k))) = row E s := by
      unfold row
      apply sumN_congr
      intro k
      cases hk : E s k
      · simp [hk, hxs]
      · simp [hk, hxs, exp k hk]
    have hr := rank_erase E c X s
    rw [hsum] at hr
    have hd := demand_erase d X s hxs
    have hH := H (erase X s)
    unfold Tight at hx
    omega
  · have hz : row E s = 0 := by
      unfold row
      rw [← sumN_zero b]
      apply sumN_congr
      intro h
      have hh : E s h = false := Bool.eq_false_iff.mpr (fun he => has ⟨h,he⟩)
      simp [hh, bit]
    omega

theorem demand_single (d : Fin a → Nat) (s : Fin a) : demand d (singleton s) = d s := by
  unfold demand
  have he : sumN a (fun t => if singleton s t then d t else 0) =
      sumN a (fun t => if t = s then d s else 0) := by
    apply sumN_congr
    intro t
    by_cases ht : t = s
    · subst t; simp [singleton]
    · simp [singleton, ht]
  rw [he, sumN_single]

theorem deg_single (E : Matrix a b) (s : Fin a) (h : Fin b) :
    deg E (singleton s) h = bit (E s h) := by
  unfold deg
  have he : sumN a (fun t => bit (singleton s t && E t h)) =
      sumN a (fun t => if t = s then bit (E s h) else 0) := by
    apply sumN_congr
    intro t
    by_cases ht : t = s
    · subst t; simp [singleton]
    · simp [singleton, ht, bit]
  rw [he, sumN_single]

theorem hall_row_ge (E : Matrix a b) (d : Fin a → Nat) (c : Fin b → Nat)
    (H : Hall E d c) (s : Fin a) : d s ≤ row E s := by
  have hh := H (singleton s)
  rw [demand_single] at hh
  apply Nat.le_trans hh
  unfold rank row
  apply sumN_mono
  intro h
  rw [deg_single]
  exact Nat.min_le_right _ _

theorem exact_rows_columns (E : Matrix a b) (d : Fin a → Nat) (c : Fin b → Nat)
    (H : Hall E d c) (hrow : ∀ s, row E s = d s) :
    ∀ h, deg E (fun _ => true) h ≤ c h := by
  have hh := H (fun _ => true)
  have hd : demand d (fun _ => true) = mass E := by
    unfold demand mass
    apply sumN_congr
    intro s
    simp [hrow s]
  rw [hd, mass_cols] at hh
  unfold rank at hh
  have hle : ∀ h, min (c h) (deg E (fun _ => true) h) ≤ deg E (fun _ => true) h :=
    fun _ => Nat.min_le_right _ _
  have hsum : sumN b (fun h => min (c h) (deg E (fun _ => true) h)) ≤
      sumN b (fun h => deg E (fun _ => true) h) := sumN_mono _ _ hle
  change sumN b (fun h => deg E (fun _ => true) h) ≤
    sumN b (fun h => min (c h) (deg E (fun _ => true) h)) at hh
  have heq : sumN b (fun h => min (c h) (deg E (fun _ => true) h)) =
      sumN b (fun h => deg E (fun _ => true) h) := by omega
  intro h
  have hi := sumN_eq_point_of_le_eq _ _ hle heq h
  have hc := Nat.min_le_left (c h) (deg E (fun _ => true) h)
  omega

-- General Hall sufficiency: no imported max-flow theorem and no Hall axiom.
-- The witness is an edge-minimal Hall-feasible submatrix of the input.
theorem hall_sufficient (E : Matrix a b) (d : Fin a → Nat) (c : Fin b → Nat)
    (H : Hall E d c) : ∃ J, Feasible E d c J := by
  let P := fun k : Nat => ∃ J : Matrix a b,
    (∀ s h, J s h = true → E s h = true) ∧ Hall J d c ∧ mass J = k
  have hp : ∃ k, P k := ⟨mass E,E,(fun _ _ h => h),H,rfl⟩
  obtain ⟨k,⟨J,hsub,hH,hk⟩,hmin⟩ := exists_min_nat P hp
  have ess : ∀ s h, J s h = true → ¬ Hall (without J s h) d c := by
    intro s h hj hH'
    have hsub' : ∀ t l, without J s h t l = true → E t l = true :=
      fun t l he => hsub t l (without_subset J s h t l he)
    have hm := hmin (mass (without J s h)) ⟨without J s h,hsub',hH',rfl⟩
    have hd := without_mass J s h hj
    omega
  have hrow : ∀ s, row J s = d s := by
    intro s
    exact Nat.le_antisymm (essential_row_le J d c hH ess s) (hall_row_ge J d c hH s)
  exact ⟨J,hsub,hrow,exact_rows_columns J d c hH hrow⟩

#print axioms rank_submodular
#print axioms essential_exposure
#print axioms essential_row_le
#print axioms hall_sufficient

end HallUnitEdges24


namespace ForcedCore14
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 1000000

-- Finite sums over literal vertex sets; no Mathlib or external axioms.
def total (l : List α) (f : α → Nat) : Nat := (l.map f).sum

def sumN (n : Nat) (f : Fin n → Nat) : Nat := total (List.finRange n) f

def bit (b : Bool) : Nat := if b then 1 else 0

def card (p : Fin n → Bool) : Nat := sumN n (fun i => bit (p i))

theorem total_congr (l : List α) (f g : α → Nat)
    (h : ∀ i ∈ l, f i = g i) : total l f = total l g := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [total, List.map_cons, List.sum_cons]
    rw [h a (by simp)]
    exact congrArg (fun z => g a + z) (ih (fun i hi => h i (by simp [hi])))

theorem total_mono (l : List α) (f g : α → Nat)
    (h : ∀ i ∈ l, f i ≤ g i) : total l f ≤ total l g := by
  induction l with
  | nil => exact Nat.le_refl _
  | cons a l ih =>
    have ha := h a (by simp)
    have ht := ih (fun i hi => h i (by simp [hi]))
    simp only [total, List.map_cons, List.sum_cons] at *
    omega

theorem total_add (l : List α) (f g : α → Nat) :
    total l (fun i => f i + g i) = total l f + total l g := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [total, List.map_cons, List.sum_cons] at *; omega

theorem total_zero (l : List α) : total l (fun _ => 0) = 0 := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [total] at *; exact ih

theorem total_at_le (l : List α) (f : α → Nat) (a : α) (ha : a ∈ l) :
    f a ≤ total l f := by
  induction l with
  | nil => simp at ha
  | cons b l ih =>
    simp only [List.mem_cons] at ha
    simp only [total, List.map_cons, List.sum_cons]
    rcases ha with h | h
    · subst b; omega
    · have h' := ih h; simp only [total] at h'; omega

theorem sumN_congr (f g : Fin n → Nat) (h : ∀ i, f i = g i) :
    sumN n f = sumN n g := total_congr _ _ _ (fun i _ => h i)

theorem sumN_mono (f g : Fin n → Nat) (h : ∀ i, f i ≤ g i) :
    sumN n f ≤ sumN n g := total_mono _ _ _ (fun i _ => h i)

theorem sumN_add (f g : Fin n → Nat) :
    sumN n (fun i => f i + g i) = sumN n f + sumN n g := total_add _ _ _

theorem sumN_zero (n : Nat) : sumN n (fun _ => 0) = 0 := total_zero _

theorem sumN_at_le (f : Fin n → Nat) (i : Fin n) : f i ≤ sumN n f :=
  total_at_le _ _ _ (by simp)

theorem sumN_twice (f : Fin n → Nat) : sumN n (fun i => 2 * f i) = 2 * sumN n f := by
  have h := sumN_add f f
  simpa only [Nat.two_mul] using h

theorem total_swap (l : List α) (m : List β) (f : α → β → Nat) :
    total l (fun a => total m (f a)) = total m (fun b => total l (fun a => f a b)) := by
  induction l with
  | nil =>
    change 0 = total m (fun _ => 0)
    rw [total_zero]
  | cons a l ih =>
    change total m (f a) + total l (fun x => total m (f x)) =
      total m (fun b => f a b + total l (fun x => f x b))
    rw [total_add, ih]

theorem sumN_swap (f : Fin n → Fin m → Nat) :
    sumN n (fun a => sumN m (f a)) = sumN m (fun b => sumN n (fun a => f a b)) :=
  total_swap _ _ _

theorem bit_le (b : Bool) : bit b ≤ 1 := by cases b <;> decide

theorem bit_true {b : Bool} (h : b = true) : bit b = 1 := by simp [h, bit]

theorem bit_false {b : Bool} (h : b = false) : bit b = 0 := by simp [h, bit]

theorem card_mono (p q : Fin n → Bool) (h : ∀ i, p i = true → q i = true) :
    card p ≤ card q := by
  apply sumN_mono
  intro i
  cases hp : p i
  · simp [bit, hp]
  · simp [bit, hp, h i hp]

theorem card_union_disjoint (p q : Fin n → Bool)
    (h : ∀ i, p i = true → q i = false) :
    card (fun i => p i || q i) = card p + card q := by
  unfold card
  rw [← sumN_add]
  apply sumN_congr
  intro i
  by_cases hp : p i = true
  · have hq := h i hp
    simp [hp, hq, bit]
  · have hf := Bool.eq_false_iff.mpr hp
    simp [hf, bit]

-- A one-side incidence lane: S has a vertices, H has b vertices.
structure Lane (a b : Nat) where
  adj : Fin a → Fin b → Bool
  capOne : Fin b → Bool
  one : ∀ h k, capOne h = true → capOne k = true → h = k

def cap (G : Lane a b) (h : Fin b) : Nat := if G.capOne h then 1 else 2

def deg (G : Lane a b) (X : Fin a → Bool) (h : Fin b) : Nat :=
  sumN a (fun s => bit (X s && G.adj s h))

def outdeg (G : Lane a b) (Y : Fin b → Bool) (s : Fin a) : Nat :=
  sumN b (fun h => bit (G.adj s h && !Y h))

def D (G : Lane a b) (X : Fin a → Bool) (h : Fin b) : Bool := decide (2 ≤ deg G X h)

def L (G : Lane a b) (X : Fin a → Bool) (h : Fin b) : Bool := decide (deg G X h = 1)

def eps (G : Lane a b) (X : Fin a → Bool) : Nat := card (fun h => D G X h && G.capOne h)

def priv (G : Lane a b) (X : Fin a → Bool) (s : Fin a) : Nat :=
  sumN b (fun h => bit (G.adj s h && L G X h))

def B (G : Lane a b) (X : Fin a → Bool) (s : Fin a) : Bool := X s && decide (2 ≤ priv G X s)

def R (G : Lane a b) (X : Fin a → Bool) (s : Fin a) : Bool := X s && !B G X s

def rank (G : Lane a b) (X : Fin a → Bool) : Nat := sumN b (fun h => min (cap G h) (deg G X h))

-- This is exactly the necessary deletion condition from minimum FVS:
-- deleting Y together with S\U leaves each vertex of U with at most
-- one remaining neighbor.  U is independent in the original graph.
def Deletion (G : Lane a b) : Prop :=
  ∀ (U : Fin a → Bool) (Y : Fin b → Bool),
    (∀ s, U s = true → outdeg G Y s ≤ 1) → card U ≤ card Y

theorem cap_bounds (G : Lane a b) (h : Fin b) : 1 ≤ cap G h ∧ cap G h ≤ 2 := by
  cases hh : G.capOne h <;> simp [cap, hh]

theorem eps_le_one (G : Lane a b) (X : Fin a → Bool) : eps G X ≤ 1 := by
  classical
  -- A sum of indicators of an at-most-singleton is at most one.
  unfold eps card sumN
  generalize hl : List.finRange b = l
  have hn : l.Nodup := hl ▸ List.nodup_finRange b
  clear hl
  induction l with
  | nil => simp [total]
  | cons h l ih =>
    have hnod := List.nodup_cons.mp hn
    by_cases he : (D G X h && G.capOne h) = true
    · have hz : total l (fun i => bit (D G X i && G.capOne i)) = 0 := by
        rw [← total_zero l]
        apply total_congr
        intro i hi
        cases ht : D G X i && G.capOne i
        · simp [bit, ht]
        · have e := G.one h i (Bool.and_eq_true_iff.mp he).2 (Bool.and_eq_true_iff.mp ht).2
          subst i; exact False.elim (hnod.1 hi)
      change bit (D G X h && G.capOne h) + total l (fun i => bit (D G X i && G.capOne i)) ≤ 1
      rw [bit_true he, hz]
      omega
    · have hh : (D G X h && G.capOne h) = false := Bool.eq_false_iff.mpr he
      have ht := ih hnod.2
      change bit (D G X h && G.capOne h) + total l (fun i => bit (D G X i && G.capOne i)) ≤ 1
      rw [bit_false hh, Nat.zero_add]
      exact ht

theorem rank_identity (G : Lane a b) (X : Fin a → Bool) :
    rank G X + eps G X = 2 * card (D G X) + card (L G X) := by
  unfold rank eps card
  rw [← sumN_add, ← sumN_twice, ← sumN_add]
  apply sumN_congr
  intro h
  unfold cap D L bit
  by_cases h2 : 2 ≤ deg G X h
  · have h1 : deg G X h ≠ 1 := by omega
    cases hc : G.capOne h <;> simp [hc, h2, h1, Nat.min_eq_left (by omega : 2 ≤ deg G X h), Nat.min_eq_left (by omega : 1 ≤ deg G X h)]
  · by_cases h1 : deg G X h = 1
    · cases hc : G.capOne h <;> simp [hc, h2, h1]
    · have h0 : deg G X h = 0 := by omega
      cases hc : G.capOne h <;> simp [hc, h0]

theorem private_sum (G : Lane a b) (X : Fin a → Bool) :
    sumN a (fun s => if X s then priv G X s else 0) = card (L G X) := by
  unfold priv card
  have h1 : sumN a (fun s => if X s then sumN b (fun h => bit (G.adj s h && L G X h)) else 0) =
      sumN a (fun s => sumN b (fun h => bit (X s && G.adj s h && L G X h))) := by
    apply sumN_congr
    intro s
    cases hs : X s
    · simp [hs, bit, sumN_zero]
    · simp [hs]
  rw [h1, sumN_swap]
  apply sumN_congr
  intro h
  cases hh : L G X h
  · simp [hh, bit, sumN_zero]
  · have hd : deg G X h = 1 := by simpa [L] using hh
    simpa [hh, bit, deg] using hd

theorem outdeg_D (G : Lane a b) (X : Fin a → Bool) (s : Fin a) (hs : X s = true) :
    outdeg G (D G X) s = priv G X s := by
  unfold outdeg priv
  apply sumN_congr
  intro h
  cases ha : G.adj s h
  · simp [ha, bit]
  · have hpos : 1 ≤ deg G X h := by
      have z := sumN_at_le (fun t => bit (X t && G.adj t h)) s
      simpa [hs, ha, bit, deg] using z
    simp only [ha, Bool.true_and, D, L]
    have eq : (!decide (2 ≤ deg G X h)) = decide (deg G X h = 1) := by
      by_cases h2 : 2 ≤ deg G X h
      · have hne : deg G X h ≠ 1 := by omega
        simp [h2, hne]
      · have h1 : deg G X h = 1 := by omega
        simp [h1]
    rw [eq]


theorem total_single [DecidableEq α] (l : List α) (a : α) (v : Nat)
    (hn : l.Nodup) : total l (fun i => if i = a then v else 0) = if a ∈ l then v else 0 := by
  induction l with
  | nil => simp [total]
  | cons h t ih =>
    have ht := List.nodup_cons.mp hn
    change (if h = a then v else 0) + total t (fun i => if i = a then v else 0) = _
    rw [ih ht.2]
    by_cases hh : h = a
    · subst h
      simp [ht.1]
    · have h' : a ≠ h := Ne.symm hh
      simp [hh, h']

theorem sumN_single (i : Fin n) (v : Nat) : sumN n (fun j => if j = i then v else 0) = v := by
  unfold sumN
  rw [total_single _ _ _ (List.nodup_finRange n)]
  simp

theorem card_single (i : Fin n) : card (fun j => decide (j = i)) = 1 := by
  unfold card
  rw [← sumN_single i 1]
  apply sumN_congr
  intro j
  by_cases h : j = i <;> simp [h, bit]

def remove (p : Fin n → Bool) (i : Fin n) (j : Fin n) : Bool := p j && decide (j ≠ i)

theorem card_remove (p : Fin n → Bool) (i : Fin n) (hi : p i = true) :
    card (remove p i) + 1 = card p := by
  rw [← card_single i, ← card_union_disjoint]
  · apply sumN_congr
    intro j
    by_cases h : j = i
    · subst j; simp [remove, hi]
    · simp [remove, h]
  · intro j hj
    have h := (Bool.and_eq_true_iff.mp hj).2
    exact Bool.eq_false_iff.mpr (fun z => (of_decide_eq_true h) (of_decide_eq_true z))

theorem R_spec (G : Lane a b) (X : Fin a → Bool) (s : Fin a) :
    R G X s = true ↔ X s = true ∧ priv G X s ≤ 1 := by
  unfold R B
  cases h : X s <;> simp [h]
  omega

theorem card_split (G : Lane a b) (X : Fin a → Bool) :
    card (B G X) + card (R G X) = card X := by
  rw [← card_union_disjoint]
  · apply sumN_congr
    intro s
    unfold R B
    cases hs : X s <;> simp [hs]
  · intro s hs
    simp [R, hs]

def residualPrivate (G : Lane a b) (X : Fin a → Bool) : Nat :=
  sumN a (fun s => if R G X s then priv G X s else 0)

theorem private_budget (G : Lane a b) (X : Fin a → Bool) :
    2 * card (B G X) + residualPrivate G X ≤ card (L G X) := by
  rw [← private_sum G X]
  unfold residualPrivate card
  rw [← sumN_twice, ← sumN_add]
  apply sumN_mono
  intro s
  unfold R B bit
  by_cases hs : X s = true
  · by_cases hp : 2 ≤ priv G X s
    · simp [hs, hp]
    · simp [hs, hp]
  · have hf := Bool.eq_false_iff.mpr hs
    simp [hf]

theorem outdeg_restore (G : Lane a b) (X : Fin a → Bool) (s : Fin a) (h : Fin b)
    (hs : X s = true) (hh : D G X h = true) :
    outdeg G (remove (D G X) h) s = priv G X s + bit (G.adj s h) := by
  rw [← outdeg_D G X s hs, ← sumN_single h (bit (G.adj s h))]
  unfold outdeg
  rw [← sumN_add]
  apply sumN_congr
  intro k
  by_cases hk : k = h
  · subst k
    simp [remove, hh, bit]
  · simp [remove, hk]

theorem deletion_bound (G : Lane a b) (X : Fin a → Bool) (hd : Deletion G) :
    card (R G X) ≤ card (D G X) := by
  apply hd (R G X) (D G X)
  intro s hs
  have h := (R_spec G X s).mp hs
  rw [outdeg_D G X s h.1]
  exact h.2

theorem residual_at_le (G : Lane a b) (X : Fin a → Bool) (s : Fin a)
    (hs : R G X s = true) : priv G X s ≤ residualPrivate G X := by
  have h := sumN_at_le (fun t => if R G X t then priv G X t else 0) s
  simpa [hs, residualPrivate] using h

theorem rank_lower (G : Lane a b) (X : Fin a → Bool) (hd : Deletion G) :
    2 * card X ≤ rank G X := by
  have he := eps_le_one G X
  have hr := rank_identity G X
  have hsplit := card_split G X
  have hb := private_budget G X
  have hd0 := deletion_bound G X hd
  apply Classical.byContradiction
  intro hneg
  have hEq : card (R G X) = card (D G X) := by omega
  have hZero : residualPrivate G X = 0 := by omega
  have hEps : eps G X = 1 := by omega
  have hDpos : 1 ≤ card (D G X) := by
    have hmon := card_mono (fun h => D G X h && G.capOne h) (D G X)
      (fun i hi => (Bool.and_eq_true_iff.mp hi).1)
    change eps G X ≤ card (D G X) at hmon
    omega
  have hExists : ∃ h, D G X h = true := by
    apply Classical.byContradiction
    intro h
    have hz : card (D G X) = 0 := by
      unfold card
      rw [← sumN_zero b]
      apply sumN_congr
      intro i
      have hf : D G X i = false := Bool.eq_false_iff.mpr (fun hi => h ⟨i,hi⟩)
      simp [hf, bit]
    omega
  obtain ⟨h,hh⟩ := hExists
  have hres := hd (R G X) (remove (D G X) h) (by
    intro s hs
    have hx := (R_spec G X s).mp hs
    have hp := residual_at_le G X s hs
    rw [outdeg_restore G X s h hx.1 hh]
    have hbit := bit_le (G.adj s h)
    omega)
  have hcard := card_remove (D G X) h hh
  omega

-- A tight set with any shared target has precisely one private residual
-- neighbor and its owner sees every shared target.  All quantifiers are
-- unbounded finite-set quantifiers, not a bounded computational check.
theorem tight_structure (G : Lane a b) (X : Fin a → Bool) (hd : Deletion G)
    (ht : rank G X = 2 * card X) (h0 : ∃ h, D G X h = true) :
    ∃ s, R G X s = true ∧ priv G X s = 1 ∧
      (∀ t, R G X t = true → priv G X t = 1 → t = s) ∧
      (∀ h, D G X h = true → G.adj s h = true) := by
  have he := eps_le_one G X
  have hr := rank_identity G X
  have hsplit := card_split G X
  have hb := private_budget G X
  have hd0 := deletion_bound G X hd
  have hEq : card (R G X) = card (D G X) := by omega
  have hBudget : residualPrivate G X ≤ 1 := by omega
  have hReach : ∀ h, D G X h = true → ∃ s, R G X s = true ∧ priv G X s = 1 ∧ G.adj s h = true := by
    intro h hh
    apply Classical.byContradiction
    intro hn
    have hres := hd (R G X) (remove (D G X) h) (by
      intro s hs
      have hx := (R_spec G X s).mp hs
      rw [outdeg_restore G X s h hx.1 hh]
      by_cases ha : G.adj s h = true
      · have hp : priv G X s ≠ 1 := fun hp => hn ⟨s,hs,hp,ha⟩
        rw [bit_true ha]
        omega
      · rw [bit_false (Bool.eq_false_iff.mpr ha)]
        omega)
    have hcard := card_remove (D G X) h hh
    omega
  obtain ⟨h,hh⟩ := h0
  obtain ⟨s,hs,hp,_⟩ := hReach h hh
  have hUnique : ∀ t, R G X t = true → priv G X t = 1 → t = s := by
    intro t ht' hpt
    apply Classical.byContradiction
    intro hne
    have hsum : sumN a (fun i => (if i = s then 1 else 0) + (if i = t then 1 else 0)) ≤ residualPrivate G X := by
      unfold residualPrivate
      apply sumN_mono
      intro i
      by_cases hi : i = s
      · subst i; simp [hs, hp, Ne.symm hne]
      · by_cases hj : i = t
        · subst i; simp [ht', hpt, hne]
        · simp [hi, hj]
    rw [sumN_add, sumN_single, sumN_single] at hsum
    omega
  refine ⟨s, hs, hp, hUnique, ?_⟩
  intro h hh
  obtain ⟨t,ht',hpt,ha⟩ := hReach h hh
  rw [hUnique t ht' hpt] at ha
  exact ha


theorem total_eq_of_le_eq (l : List α) (f g : α → Nat)
    (hle : ∀ i ∈ l, f i ≤ g i) (hs : total l f = total l g) :
    ∀ i ∈ l, f i = g i := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have h1 := hle a (by simp)
    have h2 := total_mono t f g (fun i hi => hle i (by simp [hi]))
    change f a + total t f = g a + total t g at hs
    have he : f a = g a := by omega
    have ht : total t f = total t g := by omega
    intro i hi
    rcases List.mem_cons.mp hi with rfl | hi
    · exact he
    · exact ih (fun i hi => hle i (by simp [hi])) ht i hi

theorem sumN_eq_of_le_eq (f g : Fin n → Nat) (hle : ∀ i, f i ≤ g i)
    (hs : sumN n f = sumN n g) : ∀ i, f i = g i :=
  fun i => total_eq_of_le_eq _ _ _ (fun j _ => hle j) hs i (List.mem_finRange i)

theorem exists_pos (f : Fin n → Nat) (h : 0 < sumN n f) : ∃ i, 0 < f i := by
  apply Classical.byContradiction
  intro hn
  have hz : sumN n f = 0 := by
    rw [← sumN_zero n]
    apply sumN_congr
    intro i
    have hh : ¬ 0 < f i := fun hi => hn ⟨i,hi⟩
    omega
  omega

theorem bit_mono (x y : Bool) (h : x = true → y = true) : bit x ≤ bit y := by
  cases hx : x
  · simp [bit]
  · simp [bit, h hx]

def selDeg (J : Fin a → Fin b → Bool) (X : Fin a → Bool) (h : Fin b) : Nat :=
  sumN a (fun s => bit (X s && J s h))

def rowDeg (J : Fin a → Fin b → Bool) (s : Fin a) : Nat := sumN b (fun h => bit (J s h))

def Feasible (G : Lane a b) (J : Fin a → Fin b → Bool) : Prop :=
  (∀ s h, J s h = true → G.adj s h = true) ∧
  (∀ s, rowDeg J s = 2) ∧
  (∀ h, selDeg J (fun _ => true) h ≤ cap G h)

def Forced (G : Lane a b) (s : Fin a) (h : Fin b) : Prop :=
  ∀ J, Feasible G J → J s h = true

def Tight (G : Lane a b) (X : Fin a → Bool) : Prop := rank G X = 2 * card X

theorem selDeg_mono (J : Fin a → Fin b → Bool) (X Y : Fin a → Bool) (h : Fin b)
    (hxy : ∀ s, X s = true → Y s = true) : selDeg J X h ≤ selDeg J Y h := by
  apply sumN_mono
  intro s
  apply bit_mono
  intro hs
  have hh := Bool.and_eq_true_iff.mp hs
  exact Bool.and_eq_true_iff.mpr ⟨hxy s hh.1, hh.2⟩

theorem selDeg_le_deg (G : Lane a b) (J : Fin a → Fin b → Bool) (hj : Feasible G J)
    (X : Fin a → Bool) (h : Fin b) : selDeg J X h ≤ deg G X h := by
  apply sumN_mono
  intro s
  apply bit_mono
  intro hs
  have hh := Bool.and_eq_true_iff.mp hs
  exact Bool.and_eq_true_iff.mpr ⟨hh.1, hj.1 s h hh.2⟩

theorem selDeg_le_cap (G : Lane a b) (J : Fin a → Fin b → Bool) (hj : Feasible G J)
    (X : Fin a → Bool) (h : Fin b) : selDeg J X h ≤ cap G h :=
  Nat.le_trans (selDeg_mono J X (fun _ => true) h (fun _ _ => rfl)) (hj.2.2 h)

theorem selected_total (G : Lane a b) (J : Fin a → Fin b → Bool) (hj : Feasible G J)
    (X : Fin a → Bool) : sumN b (fun h => selDeg J X h) = 2 * card X := by
  unfold selDeg card
  rw [← sumN_swap, ← sumN_twice]
  apply sumN_congr
  intro s
  cases hs : X s
  · simp [hs, bit, sumN_zero]
  · simpa [hs, bit, rowDeg] using hj.2.1 s

theorem saturation (G : Lane a b) (J : Fin a → Fin b → Bool) (hj : Feasible G J)
    (X : Fin a → Bool) (ht : Tight G X) (h : Fin b) :
    selDeg J X h = min (cap G h) (deg G X h) := by
  have hle : ∀ h, selDeg J X h ≤ min (cap G h) (deg G X h) := fun h =>
    Nat.le_min.mpr ⟨selDeg_le_cap G J hj X h, selDeg_le_deg G J hj X h⟩
  have he : sumN b (fun h => selDeg J X h) = sumN b (fun h => min (cap G h) (deg G X h)) := by
    rw [selected_total G J hj X]
    exact ht.symm
  exact sumN_eq_of_le_eq _ _ hle he h

theorem all_selected (G : Lane a b) (J : Fin a → Fin b → Bool) (hj : Feasible G J)
    (X : Fin a → Bool) (h : Fin b) (he : selDeg J X h = deg G X h)
    (s : Fin a) (hs : X s = true) (ha : G.adj s h = true) : J s h = true := by
  have hle : ∀ t, bit (X t && J t h) ≤ bit (X t && G.adj t h) := by
    intro t
    apply bit_mono
    intro ht
    have hh := Bool.and_eq_true_iff.mp ht
    exact Bool.and_eq_true_iff.mpr ⟨hh.1, hj.1 t h hh.2⟩
  have eq := sumN_eq_of_le_eq _ _ hle he s
  cases hJ : J s h <;> simp [hs, ha, bit, hJ] at eq ⊢

theorem exposed_selected (G : Lane a b) (J : Fin a → Fin b → Bool) (hj : Feasible G J)
    (X : Fin a → Bool) (ht : Tight G X) (h : Fin b) (hd : deg G X h ≤ cap G h)
    (s : Fin a) (hs : X s = true) (ha : G.adj s h = true) : J s h = true := by
  apply all_selected G J hj X h _ s hs ha
  rw [saturation G J hj X ht h, Nat.min_eq_right hd]

theorem missing_fills (G : Lane a b) (J : Fin a → Fin b → Bool) (hj : Feasible G J)
    (X : Fin a → Bool) (ht : Tight G X) (h : Fin b)
    (s : Fin a) (hs : X s = true) (ha : G.adj s h = true) (hn : J s h = false) :
    selDeg J X h = cap G h := by
  have hgt : cap G h < deg G X h := by
    apply Classical.byContradiction
    intro hneg
    have hd : deg G X h ≤ cap G h := by omega
    have hc := exposed_selected G J hj X ht h hd s hs ha
    simp [hc] at hn
  rw [saturation G J hj X ht h, Nat.min_eq_left (Nat.le_of_lt hgt)]

-- A finite family of tight carriers has a tight union.  Direct saturation
-- proof: a missing edge in the union belongs to one carrier which fills
-- its target; otherwise all edges of the union at the target are selected.
def Union (P : Fin a → Bool) (C : Fin a → Fin a → Bool) (s : Fin a) : Bool :=
  (List.finRange a).any (fun p => P p && C p s)

theorem union_spec (P : Fin a → Bool) (C : Fin a → Fin a → Bool) (s : Fin a) :
    Union P C s = true ↔ ∃ p, P p = true ∧ C p s = true := by
  simp [Union, List.any_eq_true]

theorem union_tight (G : Lane a b) (J : Fin a → Fin b → Bool) (hj : Feasible G J)
    (P : Fin a → Bool) (C : Fin a → Fin a → Bool)
    (hC : ∀ p, P p = true → Tight G (C p)) : Tight G (Union P C) := by
  let X := Union P C
  have hloc : ∀ h, selDeg J X h = min (cap G h) (deg G X h) := by
    intro h
    by_cases hm : ∃ s, X s = true ∧ G.adj s h = true ∧ J s h = false
    · obtain ⟨s,hs,ha,hn⟩ := hm
      obtain ⟨p,hp,hps⟩ := (union_spec P C s).mp hs
      have he := missing_fills G J hj (C p) (hC p hp) h s hps ha hn
      have hmon := selDeg_mono J (C p) X h (fun t ht => (union_spec P C t).mpr ⟨p,hp,ht⟩)
      have hc := selDeg_le_cap G J hj X h
      have hd := selDeg_le_deg G J hj X h
      have he' : selDeg J X h = cap G h := by omega
      rw [he', Nat.min_eq_left (by omega)]
    · have he : selDeg J X h = deg G X h := by
        apply sumN_congr
        intro s
        by_cases hs : X s = true
        · by_cases ha : G.adj s h = true
          · have hJ : J s h = true := by
              cases hjs : J s h
              · exact False.elim (hm ⟨s,hs,ha,hjs⟩)
              · rfl
            simp [hs, ha, hJ]
          · have hJ : J s h = false := Bool.eq_false_iff.mpr (fun z => ha (hj.1 s h z))
            simp [hs, Bool.eq_false_iff.mpr ha, hJ]
        · simp [Bool.eq_false_iff.mpr hs]
      have hc := selDeg_le_cap G J hj X h
      rw [he, Nat.min_eq_right (by omega)]
  have hsum := sumN_congr (fun h => selDeg J X h) (fun h => min (cap G h) (deg G X h)) hloc
  rw [selected_total G J hj X] at hsum
  exact hsum.symm

theorem private_edge_exists (G : Lane a b) (X : Fin a → Bool) (s : Fin a)
    (hp : priv G X s = 1) : ∃ h, G.adj s h = true ∧ L G X h = true := by
  have hpos : 0 < sumN b (fun h => bit (G.adj s h && L G X h)) := by
    change 0 < priv G X s
    omega
  obtain ⟨h,hh⟩ := exists_pos _ hpos
  have htrue : (G.adj s h && L G X h) = true := by
    cases ht : (G.adj s h && L G X h)
    · simp [ht, bit] at hh
    · rfl
  exact ⟨h,(Bool.and_eq_true_iff.mp htrue).1,(Bool.and_eq_true_iff.mp htrue).2⟩


-- Integral max-flow/min-cut on the unit-incidence demand-two network.
-- This is an explicit theorem hypothesis, not a declared axiom.  The
-- accompanying mathematical review supplies the standard cut proof.
def HallComplete (a b : Nat) : Prop :=
  ∀ G : Lane a b, (∀ X : Fin a → Bool, 2 * card X ≤ rank G X) →
    ∃ J : Fin a → Fin b → Bool, Feasible G J

def without (G : Lane a b) (s : Fin a) (h : Fin b) : Lane a b where
  adj t k := G.adj t k && !(decide (t = s) && decide (k = h))
  capOne := G.capOne
  one := G.one

theorem without_deg_other (G : Lane a b) (X : Fin a → Bool) (s : Fin a) (h k : Fin b)
    (hk : k ≠ h) : deg (without G s h) X k = deg G X k := by
  unfold deg
  apply sumN_congr
  intro t
  simp [without, hk]

theorem without_deg (G : Lane a b) (X : Fin a → Bool) (s : Fin a) (h : Fin b) :
    deg G X h = deg (without G s h) X h + bit (X s && G.adj s h) := by
  rw [← sumN_single s (bit (X s && G.adj s h))]
  unfold deg
  rw [← sumN_add]
  apply sumN_congr
  intro t
  by_cases ht : t = s
  · subst t; simp [without, bit]
  · simp [without, ht]

theorem without_rank (G : Lane a b) (X : Fin a → Bool) (s : Fin a) (h : Fin b) :
    rank G X = rank (without G s h) X +
      bit (X s && G.adj s h && decide (deg G X h ≤ cap G h)) := by
  rw [← sumN_single h (bit (X s && G.adj s h && decide (deg G X h ≤ cap G h)))]
  unfold rank
  rw [← sumN_add]
  apply sumN_congr
  intro k
  by_cases hk : k = h
  · subst k
    have he := without_deg G X s h
    have hc : cap (without G s h) h = cap G h := rfl
    rw [if_pos rfl, hc]
    cases hp : (X s && G.adj s h)
    · have hbit := bit_false hp
      have hd : deg G X h = deg (without G s h) X h := by omega
      simp [hp, bit, hd]
    · have hbit := bit_true hp
      by_cases hle : deg G X h ≤ cap G h
      · have hd : deg (without G s h) X h ≤ cap G h := by omega
        rw [Nat.min_eq_right hle, Nat.min_eq_right hd]
        simp [hp, hle, bit]
        omega
      · have hg : cap G h ≤ deg G X h := by omega
        have hd : cap G h ≤ deg (without G s h) X h := by omega
        rw [Nat.min_eq_left hg, Nat.min_eq_left hd]
        simp [hp, hle, bit]
  · have hc : cap (without G s h) k = cap G k := rfl
    simp [hc, hk, without_deg_other G X s h k hk]

theorem without_feasible (G : Lane a b) (s : Fin a) (h : Fin b)
    (J : Fin a → Fin b → Bool) (hj : Feasible (without G s h) J) : Feasible G J := by
  refine ⟨?_,hj.2.1,hj.2.2⟩
  intro t k htk
  have ha := hj.1 t k htk
  exact (Bool.and_eq_true_iff.mp ha).1

theorem forced_exposes (G : Lane a b) (hall : HallComplete a b) (hd : Deletion G)
    (s : Fin a) (h : Fin b) (hf : Forced G s h) :
    ∃ X : Fin a → Bool, Tight G X ∧ X s = true ∧ deg G X h ≤ cap G h := by
  apply Classical.byContradiction
  intro hn
  have hRank : ∀ X : Fin a → Bool, 2 * card X ≤ rank (without G s h) X := by
    intro X
    have hr := rank_lower G X hd
    have he := without_rank G X s h
    by_cases hB : (X s && G.adj s h && decide (deg G X h ≤ cap G h)) = true
    · have h1 := bit_true hB
      by_cases hh : rank G X = 2 * card X
      · have hspec := Bool.and_eq_true_iff.mp hB
        exact False.elim (hn ⟨X,hh,(Bool.and_eq_true_iff.mp hspec.1).1,of_decide_eq_true hspec.2⟩)
      · omega
    · have h0 := bit_false (Bool.eq_false_iff.mpr hB)
      omega
  obtain ⟨J,hJ⟩ := hall (without G s h) hRank
  have hs := hf J (without_feasible G s h J hJ)
  have he := hJ.1 s h hs
  simp [without] at he

-- A forced simple cycle gives such a closed saturated block: every
-- selected edge of each cycle label ends on a cycle target, each target
-- has two selected incidences from cycle labels, and each label has a
-- forced cycle edge.  Connectivity of the block is not needed.
def ClosedBlock (G : Lane a b) (J : Fin a → Fin b → Bool)
    (P : Fin a → Bool) (Q : Fin b → Bool) : Prop :=
  (∃ h, Q h = true) ∧
  (∀ p h, P p = true → J p h = true → Q h = true) ∧
  (∀ h, Q h = true → selDeg J P h = 2) ∧
  (∀ p, P p = true → ∃ h, Q h = true ∧ Forced G p h)

theorem no_closed_block_of_exposures (G : Lane a b) (hd : Deletion G)
    (J : Fin a → Fin b → Bool) (hj : Feasible G J)
    (P : Fin a → Bool) (Q : Fin b → Bool) (hb : ClosedBlock G J P Q)
    (expose : ∀ p h, Forced G p h →
      ∃ X : Fin a → Bool, Tight G X ∧ X p = true ∧ deg G X h ≤ cap G h) : False := by
  classical
  have hc : ∀ p, ∃ h : Fin b, ∃ C : Fin a → Bool,
      P p = true → Q h = true ∧ Forced G p h ∧ Tight G C ∧ C p = true ∧ deg G C h ≤ cap G h := by
    intro p
    by_cases hp : P p = true
    · obtain ⟨h,hq,hf⟩ := hb.2.2.2 p hp
      obtain ⟨C,ht,hCp,hdeg⟩ := expose p h hf
      exact ⟨h,C,fun _ => ⟨hq,hf,ht,hCp,hdeg⟩⟩
    · obtain ⟨h,_⟩ := hb.1
      exact ⟨h,fun _ => false,fun hp' => False.elim (hp hp')⟩
  let q : Fin a → Fin b := fun p => Classical.choose (hc p)
  let C : Fin a → Fin a → Bool := fun p => Classical.choose (Classical.choose_spec (hc p))
  have hC : ∀ p, P p = true → Q (q p) = true ∧ Forced G p (q p) ∧
      Tight G (C p) ∧ C p p = true ∧ deg G (C p) (q p) ≤ cap G (q p) := by
    intro p hp
    exact Classical.choose_spec (Classical.choose_spec (hc p)) hp
  let X := Union P C
  have hT : Tight G X := union_tight G J hj P C (fun p hp => (hC p hp).2.2.1)
  have hPX : ∀ p, P p = true → X p = true := fun p hp =>
    (union_spec P C p).mpr ⟨p,hp,(hC p hp).2.2.2.1⟩
  have hD : ∀ h, Q h = true → D G X h = true := by
    intro h hq
    have h1 := selDeg_mono J P X h hPX
    have h2 := selDeg_le_deg G J hj X h
    have h3 := hb.2.2.1 h hq
    apply decide_eq_true
    omega
  have hDexists : ∃ h, D G X h = true := by
    obtain ⟨h,hq⟩ := hb.1
    exact ⟨h,hD h hq⟩
  obtain ⟨s,hs,hpriv,_,hsD⟩ := tight_structure G X hd hT hDexists
  have hsX := ((R_spec G X s).mp hs).1
  have hsP : P s = false := by
    apply Bool.eq_false_iff.mpr
    intro hsp
    obtain ⟨h,ha,hl⟩ := private_edge_exists G X s hpriv
    have hdeg : deg G X h = 1 := of_decide_eq_true hl
    have hcap := (cap_bounds G h).1
    have hsel := exposed_selected G J hj X hT h (by omega) s hsX ha
    have hq := hb.2.1 s h hsp hsel
    have hge : 2 ≤ deg G X h := of_decide_eq_true (hD h hq)
    omega
  obtain ⟨p,hp,hps⟩ := (union_spec P C s).mp hsX
  have hcp := hC p hp
  let h := q p
  have hq : Q h = true := hcp.1
  have ha : G.adj s h = true := hsD h (hD h hq)
  have hjsh : J s h = true := exposed_selected G J hj (C p) hcp.2.2.1 h hcp.2.2.2.2 s hps ha
  -- A Q target has two selected neighbors in P.  An outside selected
  -- neighbor would contradict its capacity, at most two.
  have hsel := hb.2.2.1 h hq
  have hcap := hj.2.2 h
  have hcap2 := (cap_bounds G h).2
  have hmon := selDeg_mono J P (fun _ => true) h (fun _ _ => rfl)
  have he : selDeg J P h = selDeg J (fun _ => true) h := by omega
  have hle : ∀ t, bit (P t && J t h) ≤ bit (true && J t h) := by
    intro t; apply bit_mono; intro ht; exact Bool.and_eq_true_iff.mpr ⟨rfl,(Bool.and_eq_true_iff.mp ht).2⟩
  have hh := sumN_eq_of_le_eq _ _ hle he s
  simp [hsP, hjsh, bit] at hh

theorem no_forced_closed_block (G : Lane a b) (hall : HallComplete a b) (hd : Deletion G) :
    (∃ J, Feasible G J) ∧
    ∀ J, Feasible G J → ∀ P Q, ¬ ClosedBlock G J P Q := by
  refine ⟨hall G (fun X => rank_lower G X hd), ?_⟩
  intro J hj P Q hb
  exact no_closed_block_of_exposures G hd J hj P Q hb (fun p h hf => forced_exposes G hall hd p h hf)

#print axioms rank_lower
#print axioms tight_structure
#print axioms saturation
#print axioms union_tight
#print axioms forced_exposes
#print axioms no_closed_block_of_exposures
#print axioms no_forced_closed_block

end ForcedCore14

namespace ForcedCoreFull24

theorem demand_two {a : Nat} (X : Fin a → Bool) :
    HallUnitEdges24.demand (fun _ => 2) X = 2 * ForcedCore14.card X := by
  change HallUnitEdges24.sumN a (fun s => if X s then 2 else 0) =
    2 * HallUnitEdges24.sumN a (fun s => HallUnitEdges24.bit (X s))
  have h : HallUnitEdges24.sumN a (fun s => if X s then 2 else 0) =
      HallUnitEdges24.sumN a (fun s => HallUnitEdges24.bit (X s) + HallUnitEdges24.bit (X s)) := by
    apply HallUnitEdges24.sumN_congr
    intro s
    cases hs : X s <;> simp [hs, HallUnitEdges24.bit]
  rw [h, HallUnitEdges24.sumN_add]
  omega

theorem hallComplete (a b : Nat) : ForcedCore14.HallComplete a b := by
  intro G hr
  have H : HallUnitEdges24.Hall G.adj (fun _ => 2) (ForcedCore14.cap G) := by
    intro X
    change HallUnitEdges24.demand (fun _ => 2) X ≤ ForcedCore14.rank G X
    rw [demand_two]
    exact hr X
  obtain ⟨J,hJ⟩ := HallUnitEdges24.hall_sufficient G.adj (fun _ => 2) (ForcedCore14.cap G) H
  exact ⟨J,hJ⟩

-- Arbitrary finite lane, hereditary deletion hypothesis only.
theorem no_closed_block {a b : Nat} (G : ForcedCore14.Lane a b) (hd : ForcedCore14.Deletion G) :
    (∃ J, ForcedCore14.Feasible G J) ∧
    ∀ J, ForcedCore14.Feasible G J → ∀ P Q, ¬ ForcedCore14.ClosedBlock G J P Q :=
  ForcedCore14.no_forced_closed_block G (hallComplete a b) hd

#print axioms hallComplete
#print axioms no_closed_block

end ForcedCoreFull24
