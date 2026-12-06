import Std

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
