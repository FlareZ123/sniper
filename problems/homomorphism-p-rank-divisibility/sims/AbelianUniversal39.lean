
import Std

/- The additive algebra behind synchronized wreath modules.  This uses
   explicit operations rather than importing a separate algebra library. -/
namespace AbelianUniversal39

structure AddOps (A : Type) where
  zero : A
  add : A → A → A
  zero_add : ∀ a, add zero a = a
  add_zero : ∀ a, add a zero = a

def coordSum {I A : Type} (o : AddOps A) (f : I → A) : List I → A
  | [] => o.zero
  | i :: is => o.add (f i) (coordSum o f is)

theorem sum_all_zero {I A : Type} (o : AddOps A) (f : I → A)
    (l : List I) (h : ∀ i ∈ l, f i = o.zero) :
    coordSum o f l = o.zero := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    have hi := h i (by simp)
    have hl := ih (fun j hj => h j (by simp [hj]))
    simp [coordSum, hi, hl, o.zero_add]

def SingleSupport {I A : Type} (z : A) (f : I → A) : Prop :=
  ∀ i j, f i ≠ z → f j ≠ z → i = j

theorem single_support_sum {I A : Type} (o : AddOps A)
    (f : I → A) (l : List I) (hn : l.Nodup) (hs : SingleSupport o.zero f)
    (i : I) (hi : i ∈ l) (hni : f i ≠ o.zero) :
    coordSum o f l = f i := by
  classical
  induction l with
  | nil => simp at hi
  | cons j l ih =>
    have hn' := List.nodup_cons.mp hn
    rcases List.mem_cons.mp hi with rfl | hi'
    · have htail : ∀ k ∈ l, f k = o.zero := by
        intro k hk
        by_cases hnk : f k = o.zero
        · exact hnk
        · have hji := hs i k hni hnk
          subst k
          exact False.elim (hn'.1 hk)
      simp [coordSum, sum_all_zero o f l htail, o.add_zero]
    · have hj : f j = o.zero := by
        by_cases hnj : f j = o.zero
        · exact hnj
        · have hji := hs j i hnj hni
          subst j
          exact False.elim (hn'.1 hi')
      simp [coordSum, hj, ih hn'.2 hi', o.zero_add]

theorem single_support_sum_zero {I A : Type} (o : AddOps A)
    (f : I → A) (l : List I) (hn : l.Nodup) (hs : SingleSupport o.zero f)
    (hc : ∀ i, i ∈ l) (hz : coordSum o f l = o.zero) :
    ∀ i, f i = o.zero := by
  intro i
  classical
  by_cases h : f i = o.zero
  · exact h
  · exact False.elim (h ((single_support_sum o f l hn hs i (hc i) h).symm.trans hz))

theorem synchronized_zero {J A : Type} {I : J → Type} (o : AddOps A)
    (f : (j : J) → I j → A) (l : (j : J) → List (I j)) (hn : ∀ j, (l j).Nodup)
    (hc : ∀ j i, i ∈ l j) (hs : ∀ j, SingleSupport o.zero (f j))
    (sync : ∀ j k, coordSum o (f j) (l j) = coordSum o (f k) (l k))
    (j0 : J) (hz : ∀ i, f j0 i = o.zero) :
    ∀ j i, f j i = o.zero := by
  intro j
  apply single_support_sum_zero o (f j) (l j) (hn j) (hs j) (hc j)
  exact (sync j j0).trans (sum_all_zero o (f j0) (l j0) (fun i _ => hz i))

def spike {I A : Type} [DecidableEq I] (z a : A) (i : I) (j : I) : A :=
  if j = i then a else z

theorem spike_single {I A : Type} [DecidableEq I] (z a : A) (i : I) :
    SingleSupport z (spike z a i) := by
  intro j k hj hk
  have hji : j = i := by
    by_cases h : j = i
    · exact h
    · exact False.elim (hj (by simp [spike, h]))
  have hki : k = i := by
    by_cases h : k = i
    · exact h
    · exact False.elim (hk (by simp [spike, h]))
  exact hji.trans hki.symm

theorem spike_at {I A : Type} [DecidableEq I] (z a : A) (i : I) :
    spike z a i i = a := by simp [spike]

theorem spike_sum {I A : Type} [DecidableEq I] (o : AddOps A)
    (a : A) (ha : a ≠ o.zero) (l : List I) (hn : l.Nodup)
    (i : I) (hi : i ∈ l) :
    coordSum o (spike o.zero a i) l = a := by
  have h := single_support_sum o (spike o.zero a i) l hn
    (spike_single o.zero a i) i hi (by simpa [spike] using ha)
  simpa [spike] using h

theorem spike_injective {I A : Type} [DecidableEq I] (z a : A) (ha : a ≠ z) :
    Function.Injective (spike z a : I → I → A) := by
  intro i j h
  have hv := congrFun h i
  by_cases hn : i = j
  · exact hn
  · simp [spike, hn] at hv
    exact False.elim (ha hv)

theorem spike_complete {I A : Type} [DecidableEq I] (o : AddOps A)
    (f : I → A) (l : List I) (hn : l.Nodup) (hc : ∀ i, i ∈ l)
    (hs : SingleSupport o.zero f) (a : A) (ha : a ≠ o.zero)
    (h : coordSum o f l = a) :
    ∃ i, f = spike o.zero a i := by
  classical
  have he : ∃ i, f i ≠ o.zero := by
    by_cases hnz : ∃ i, f i ≠ o.zero
    · exact hnz
    · have hz : ∀ i ∈ l, f i = o.zero := by
        intro i _
        by_cases hi : f i = o.zero
        · exact hi
        · exact False.elim (hnz ⟨i, hi⟩)
      exact False.elim (ha (h.symm.trans (sum_all_zero o f l hz)))
  obtain ⟨i, hi⟩ := he
  have hfi : f i = a :=
    (single_support_sum o f l hn hs i (hc i) hi).symm.trans h
  refine ⟨i, ?_⟩
  funext j
  by_cases hji : j = i
  · subst j
    simp [spike, hfi]
  · have hj : f j = o.zero := by
      by_cases hj : f j = o.zero
      · exact hj
      · exact False.elim (hji (hs j i hj hi))
    simp [spike, hji, hj]

/- A direct bijection: nonzero synchronized sum with one occupied
   position in each module is independently specified by those positions. -/
def SpikeFamily {J A : Type} {I : J → Type} [∀ j, DecidableEq (I j)]
    (z a : A) (choose : (j : J) → I j) : (j : J) → I j → A :=
  fun j => spike z a (choose j)

theorem spike_family_injective {J A : Type} {I : J → Type} [∀ j, DecidableEq (I j)]
    (z a : A) (ha : a ≠ z) :
    Function.Injective (SpikeFamily z a : ((j : J) → I j) → (j : J) → I j → A) := by
  intro x y h
  funext j
  apply spike_injective z a ha
  exact congrFun h j

theorem spike_family_surjective {J A : Type} {I : J → Type} [∀ j, DecidableEq (I j)] (o : AddOps A)
    (f : (j : J) → I j → A) (l : (j : J) → List (I j))
    (hn : ∀ j, (l j).Nodup) (hc : ∀ j i, i ∈ l j)
    (hs : ∀ j, SingleSupport o.zero (f j))
    (a : A) (ha : a ≠ o.zero)
    (h : ∀ j, coordSum o (f j) (l j) = a) :
    ∃ choose, f = SpikeFamily o.zero a choose := by
  classical
  have he : ∀ j, ∃ i, f j = spike o.zero a i :=
    fun j => spike_complete o (f j) (l j) (hn j) (hc j) (hs j) a ha (h j)
  refine ⟨fun j => Classical.choose (he j), ?_⟩
  funext j
  exact Classical.choose_spec (he j)


/- Whole-homomorphism variant of the spike lemma.  UniformSupport is
   established for the image of the q-Sylow subgroup by the group
   product lemma in WreathGroupBridge39. -/
def UniformSupport {N I A : Type} (z : A) (g : N → I → A) : Prop :=
  ∀ n m i j, g n i ≠ z → g m j ≠ z → i = j

theorem uniform_support_single {N I A : Type} {z : A} {g : N → I → A}
    (hu : UniformSupport z g) (n : N) : SingleSupport z (g n) :=
  fun i j hi hj => hu n n i j hi hj

theorem spike_map_complete {N I A : Type} [DecidableEq I] (o : AddOps A)
    (f : N → A) (g : N → I → A)
    (l : List I) (hn : l.Nodup) (hc : ∀ i, i ∈ l)
    (hu : UniformSupport o.zero g)
    (hs : ∀ n, coordSum o (g n) l = f n)
    (n0 : N) (h0 : f n0 ≠ o.zero) :
    ∃ i, ∀ n, g n = spike o.zero (f n) i := by
  classical
  obtain ⟨i, hi⟩ := spike_complete o (g n0) l hn hc
    (uniform_support_single hu n0) (f n0) h0 (hs n0)
  have hgi : g n0 i ≠ o.zero := by
    rw [hi]
    simpa [spike] using h0
  refine ⟨i, ?_⟩
  intro n
  have hoff : ∀ j, j ≠ i → g n j = o.zero := by
    intro j hji
    by_cases hj : g n j = o.zero
    · exact hj
    · exact False.elim (hji (hu n n0 j i hj hgi))
  have hval : g n i = f n := by
    by_cases h : g n i = o.zero
    · have hzero : ∀ j ∈ l, g n j = o.zero := by
        intro j _
        by_cases hji : j = i
        · subst j
          exact h
        · exact hoff j hji
      exact h.trans ((sum_all_zero o (g n) l hzero).symm.trans (hs n))
    · exact (single_support_sum o (g n) l hn
        (uniform_support_single hu n) i (hc i) h).symm.trans (hs n)
  funext j
  by_cases hj : j = i
  · subst j
    simp [spike, hval]
  · simp [spike, hj, hoff j hj]

theorem spike_map_injective {N I A : Type} [DecidableEq I] (z : A)
    (f : N → A) (n0 : N) (h0 : f n0 ≠ z) :
    Function.Injective (fun i : I => fun n : N => spike z (f n) i) := by
  intro i j h
  exact spike_injective z (f n0) h0 (congrFun h n0)

theorem spike_maps_synchronized {N J A : Type} {I : J → Type}
    [∀ j, DecidableEq (I j)] (o : AddOps A)
    (f : N → A) (g : (j : J) → N → I j → A)
    (l : (j : J) → List (I j)) (hn : ∀ j, (l j).Nodup)
    (hc : ∀ j i, i ∈ l j) (hu : ∀ j, UniformSupport o.zero (g j))
    (hs : ∀ j n, coordSum o (g j n) (l j) = f n)
    (n0 : N) (h0 : f n0 ≠ o.zero) :
    ∃ choose : (j : J) → I j, ∀ j n, g j n = spike o.zero (f n) (choose j) := by
  classical
  have he : ∀ j, ∃ i, ∀ n, g j n = spike o.zero (f n) i :=
    fun j => spike_map_complete o f (g j) (l j) (hn j) (hc j)
      (hu j) (hs j) n0 h0
  refine ⟨fun j => Classical.choose (he j), ?_⟩
  intro j
  exact Classical.choose_spec (he j)

theorem spike_maps_choice_unique {N J A : Type} {I : J → Type}
    [∀ j, DecidableEq (I j)] (z : A) (f : N → A) (n0 : N)
    (h0 : f n0 ≠ z) (c d : (j : J) → I j)
    (h : ∀ j n, spike z (f n) (c j) = spike z (f n) (d j)) :
    c = d := by
  funext j
  exact spike_injective z (f n0) h0 (h j n0)

/- An arbitrary residue list for cyclic hom-count cumulative ranks
   can be lifted to a weakly descending natural rank list. -/
def liftRanks (o : Nat) : List Nat → List Nat
  | [] => []
  | r :: rs => (r + o * rs.length) :: liftRanks o rs

theorem liftRanks_mod (o : Nat) (rs : List Nat) :
    (liftRanks o rs).map (fun d => d % o) = rs.map (fun d => d % o) := by
  induction rs with
  | nil => rfl
  | cons r rs ih =>
    simp [liftRanks, ih, Nat.add_mod]

theorem liftRanks_length (o : Nat) (rs : List Nat) :
    (liftRanks o rs).length = rs.length := by
  induction rs with
  | nil => rfl
  | cons r rs ih => simp [liftRanks, ih]

theorem liftRanks_head_bound (o : Nat) (rs : List Nat)
    (hr : ∀ r ∈ rs, r < o) :
    ∀ x ∈ liftRanks o rs, x < o * rs.length := by
  induction rs with
  | nil => simp [liftRanks]
  | cons r rs ih =>
    intro x hx
    have hr0 := hr r (by simp)
    have htail : ∀ a ∈ rs, a < o := fun a ha => hr a (by simp [ha])
    simp only [liftRanks, List.mem_cons] at hx
    simp only [List.length_cons, Nat.mul_succ]
    rcases hx with rfl | hx
    · omega
    · have h := ih htail x hx
      omega

theorem liftRanks_descending (o : Nat) (rs : List Nat)
    (hr : ∀ r ∈ rs, r < o) :
    (liftRanks o rs).Pairwise (fun a b => b ≤ a) := by
  induction rs with
  | nil => simp [liftRanks]
  | cons r rs ih =>
    have htail : ∀ a ∈ rs, a < o := fun a ha => hr a (by simp [ha])
    simp only [liftRanks, List.pairwise_cons]
    refine ⟨?_, ih htail⟩
    intro x hx
    have h := liftRanks_head_bound o rs htail x hx
    omega

#print axioms single_support_sum
#print axioms synchronized_zero
#print axioms spike_sum
#print axioms spike_injective
#print axioms spike_complete
#print axioms spike_family_injective
#print axioms spike_family_surjective

#print axioms spike_map_complete
#print axioms spike_map_injective
#print axioms spike_maps_synchronized
#print axioms spike_maps_choice_unique
#print axioms liftRanks_mod
#print axioms liftRanks_length
#print axioms liftRanks_head_bound
#print axioms liftRanks_descending

end AbelianUniversal39
