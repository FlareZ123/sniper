import Std

/-! Finite monotone host assignments of the root components of an embedding.
    Pure assignment lemmas; the geometric/permutation interpretation and the
    safe-interval induction are supplied in the accompanying manuscript. -/
namespace SeparableHosts55

def Mono (h : Nat → Nat) (m : Nat) : Prop :=
  ∀ i j, i ≤ j → j < m → h i ≤ h j

def SubchunkClosed (ok : Nat → Nat → Nat → Prop) : Prop :=
  ∀ i a b a' b', a ≤ a' → a' ≤ b' → b' ≤ b → ok i a b → ok i a' b'

def FeasibleCuts (ok : Nat → Nat → Nat → Prop) (k m : Nat) (c : Nat → Nat) : Prop :=
  c 0 = 0 ∧ c k = m ∧ ∀ i, i < k → c i ≤ c (i+1) ∧ ok i (c i) (c (i+1))

-- Intersections of the feasible cut-coordinate lattices need no gluing assumption:
-- the new chunk is a subinterval of one of the original feasible chunks.
theorem cuts_min {ok : Nat → Nat → Nat → Prop} (hc : SubchunkClosed ok)
    {k m : Nat} {a b : Nat → Nat} (ha : FeasibleCuts ok k m a)
    (hb : FeasibleCuts ok k m b) : FeasibleCuts ok k m (fun i => min (a i) (b i)) := by
  refine ⟨by simp [ha.1,hb.1], by simp [ha.2.1,hb.2.1], ?_⟩
  intro i hi
  have ⟨haM,haO⟩ := ha.2.2 i hi
  have ⟨hbM,hbO⟩ := hb.2.2 i hi
  have hM : min (a i) (b i) ≤ min (a (i+1)) (b (i+1)) := by omega
  refine ⟨hM, ?_⟩
  change ok i (min (a i) (b i)) (min (a (i+1)) (b (i+1)))
  by_cases hab : a i ≤ b i
  · rw [Nat.min_eq_left hab]
    exact hc i (a i) (a (i+1)) (a i) _ (by omega) (by omega) (by omega) haO
  · have hba : b i ≤ a i := by omega
    rw [Nat.min_eq_right hba]
    exact hc i (b i) (b (i+1)) (b i) _ (by omega) (by omega) (by omega) hbO

theorem cuts_max {ok : Nat → Nat → Nat → Prop} (hc : SubchunkClosed ok)
    {k m : Nat} {a b : Nat → Nat} (ha : FeasibleCuts ok k m a)
    (hb : FeasibleCuts ok k m b) : FeasibleCuts ok k m (fun i => max (a i) (b i)) := by
  refine ⟨by simp [ha.1,hb.1], by simp [ha.2.1,hb.2.1], ?_⟩
  intro i hi
  have ⟨haM,haO⟩ := ha.2.2 i hi
  have ⟨hbM,hbO⟩ := hb.2.2 i hi
  have hM : max (a i) (b i) ≤ max (a (i+1)) (b (i+1)) := by omega
  refine ⟨hM, ?_⟩
  change ok i (max (a i) (b i)) (max (a (i+1)) (b (i+1)))
  by_cases hab : a (i+1) ≤ b (i+1)
  · rw [Nat.max_eq_right hab]
    exact hc i (b i) (b (i+1)) _ (b (i+1)) (by omega) (by omega) (by omega) hbO
  · have hba : b (i+1) ≤ a (i+1) := by omega
    rw [Nat.max_eq_left hba]
    exact hc i (a i) (a (i+1)) _ (a (i+1)) (by omega) (by omega) (by omega) haO

def Fiber (h : Nat → Nat) (m i : Nat) : Nat → Prop := fun j => j < m ∧ h j = i

def Subset (a b : Nat → Prop) : Prop := ∀ j, a j → b j

-- A feasible host family is closed under restricting its set of assigned components.
def Hereditary (ok : Nat → (Nat → Prop) → Prop) : Prop :=
  ∀ i a b, Subset a b → ok i b → ok i a

def Feasible (ok : Nat → (Nat → Prop) → Prop) (k m : Nat) (h : Nat → Nat) : Prop :=
  Mono h m ∧ (∀ j, j < m → h j < k) ∧ ∀ i, i < k → ok i (Fiber h m i)

def Mix (a b : Nat → Nat) (c : Nat) : Nat → Nat := fun j => if j < c then a j else b j

-- In a right-moving mixed assignment, a fiber which has a left-prefix entry
-- is contained in the original fiber. A fiber without one is contained in
-- the destination fiber. This handles all intermediate transfers.
theorem mix_fiber {a b : Nat → Nat} {m c i : Nat} (ha : Mono a m)
    (hle : ∀ j, j < m → a j ≤ b j) :
    Subset (Fiber (Mix a b c) m i) (Fiber a m i) ∨
    Subset (Fiber (Mix a b c) m i) (Fiber b m i) := by
  classical
  by_cases hex : ∃ j, j < m ∧ j < c ∧ a j = i
  · left
    obtain ⟨j,hjm,hjc,hji⟩ := hex
    intro t ht
    obtain ⟨htm,hti⟩ := ht
    refine ⟨htm,?_⟩
    by_cases htc : t < c
    · simpa [Mix,htc] using hti
    · have hbt : b t = i := by simpa [Mix,htc] using hti
      have ham := ha j t (by omega) htm
      have htab := hle t htm
      omega
  · right
    intro t ht
    obtain ⟨htm,hti⟩ := ht
    refine ⟨htm,?_⟩
    by_cases htc : t < c
    · have hat : a t = i := by simpa [Mix,htc] using hti
      exact False.elim (hex ⟨t,htm,htc,hat⟩)
    · simpa [Mix,htc] using hti

theorem mix_feasible {ok : Nat → (Nat → Prop) → Prop} (hc : Hereditary ok)
    {k m c : Nat} {a b : Nat → Nat} (ha : Feasible ok k m a) (hb : Feasible ok k m b)
    (hle : ∀ j, j < m → a j ≤ b j) : Feasible ok k m (Mix a b c) := by
  refine ⟨?_,?_,?_⟩
  · intro i j hij hjm
    by_cases hic : i < c <;> by_cases hjc : j < c
    · simpa [Mix,hic,hjc] using ha.1 i j hij hjm
    · have h1 := ha.1 i j hij hjm
      have h2 := hle j hjm
      simp only [Mix,ite_eq_left hic,ite_eq_right hjc]
      omega
    · omega
    · simpa [Mix,hic,hjc] using hb.1 i j hij hjm
  · intro j hj
    by_cases hjc : j < c
    · simpa [Mix,hjc] using ha.2.1 j hj
    · simpa [Mix,hjc] using hb.2.1 j hj
  · intro i hi
    rcases mix_fiber (c:=c) (i:=i) ha.1 hle with h | h
    · exact hc i _ _ h (ha.2.2 i hi)
    · exact hc i _ _ h (hb.2.2 i hi)

-- Pointwise max is feasible, with a fiber contained in one original fiber.
theorem max_fiber {a b : Nat → Nat} {m i : Nat} (ha : Mono a m) (hb : Mono b m) :
    Subset (Fiber (fun j => max (a j) (b j)) m i) (Fiber a m i) ∨
    Subset (Fiber (fun j => max (a j) (b j)) m i) (Fiber b m i) := by
  classical
  by_cases hx : ∃ j, j < m ∧ max (a j) (b j) = i ∧ a j < i
  · right
    obtain ⟨j,hjm,hj,haj⟩ := hx
    have hbj : b j = i := by omega
    intro t ht
    obtain ⟨htm,ht⟩ := ht
    change max (a t) (b t) = i at ht
    refine ⟨htm,?_⟩
    by_cases hlt : j ≤ t
    · have hbt := hb j t hlt htm
      omega
    · have hat := ha t j (by omega) hjm
      omega
  · left
    intro t ht
    obtain ⟨htm,ht⟩ := ht
    change max (a t) (b t) = i at ht
    refine ⟨htm,?_⟩
    have he : ¬ a t < i := fun h => hx ⟨t,htm,ht,h⟩
    omega

theorem max_feasible {ok : Nat → (Nat → Prop) → Prop} (hc : Hereditary ok)
    {k m : Nat} {a b : Nat → Nat} (ha : Feasible ok k m a) (hb : Feasible ok k m b) :
    Feasible ok k m (fun j => max (a j) (b j)) := by
  refine ⟨?_,?_,?_⟩
  · intro i j hij hjm
    have h1 := ha.1 i j hij hjm
    have h2 := hb.1 i j hij hjm
    change max (a i) (b i) ≤ max (a j) (b j)
    omega
  · intro j hj
    have h1 := ha.2.1 j hj
    have h2 := hb.2.1 j hj
    change max (a j) (b j) < k
    omega
  · intro i hi
    rcases max_fiber (i:=i) ha.1 hb.1 with h | h
    · exact hc i _ _ h (ha.2.2 i hi)
    · exact hc i _ _ h (hb.2.2 i hi)

-- No opposing transfers can cross the same cut. This is the key reason all
-- departures from each host precede all arrivals in the two-phase schedule.
theorem no_opposing_crossing {a b : Nat → Nat} {m i j c : Nat}
    (ha : Mono a m) (hb : Mono b m) (hi : i < m) (hj : j < m)
    (hai : a i < c) (hbi : c ≤ b i) (haj : c ≤ a j) (hbj : b j < c) : False := by
  by_cases hij : i ≤ j
  · have hm := hb i j hij hj
    omega
  · have hm := ha j i (by omega) hi
    omega

-- Phase 0: right movers in descending component order.
-- Phase 1: left movers in ascending component order.
def Before (a b : Nat → Nat) (i j : Nat) : Prop :=
  (a i < b i ∧ a j < b j ∧ j < i) ∨
  (a i < b i ∧ b j < a j) ∨
  (b i < a i ∧ b j < a j ∧ i < j)

-- Each departure at host h precedes every arrival there. No assumption on
-- the lengths of the components is needed for the scheduling result.
theorem departure_before_arrival {a b : Nat → Nat} {m i j h : Nat}
    (ha : Mono a m) (hb : Mono b m) (hi : i < m) (hj : j < m)
    (hs : a i = h) (hd : b i ≠ h) (ht : b j = h) (ho : a j ≠ h) : Before a b i j := by
  unfold Before
  by_cases hdir : a i < b i <;> by_cases har : a j < b j
  · left
    refine ⟨hdir,har,?_⟩
    by_cases hn : j < i
    · exact hn
    · have hh := ha i j (by omega) hj
      omega
  · right; left
    exact ⟨hdir,by omega⟩
  · exfalso
    exact no_opposing_crossing (c:=h) ha hb hj hi (by omega : a j < h) (by omega : h ≤ b j) (by omega : h ≤ a i) (by omega : b i < h)
  · right; right
    refine ⟨by omega,by omega,?_⟩
    by_cases hn : i < j
    · exact hn
    · have hh := ha j i (by omega) hi
      omega

-- Descending left-to-right phase, then ascending right-to-left phase:
-- all intermediate assignments are feasible (reversing a right-moving
-- mixed assignment gives the second phase).
theorem two_phase {ok : Nat → (Nat → Prop) → Prop} (hc : Hereditary ok)
    {k m : Nat} {a b : Nat → Nat} (ha : Feasible ok k m a) (hb : Feasible ok k m b) :
    (∀ c, Feasible ok k m (Mix a (fun j => max (a j) (b j)) c)) ∧
    (∀ c, Feasible ok k m (Mix b (fun j => max (a j) (b j)) c)) := by
  have hm := max_feasible hc ha hb
  exact ⟨fun _ => mix_feasible hc ha hm (by intros; omega),
         fun _ => mix_feasible hc hb hm (by intros; omega)⟩

-- If a large component has a uniquely forced host, any changed component
-- has size at most two. The proof of host rigidity in separable permutations
-- is a direct duplicated-block subinterval construction in the manuscript.
theorem moved_small {a b size : Nat → Nat} {m j : Nat}
    (rigid : ∀ i, i < m → 3 ≤ size i → a i = b i)
    (hj : j < m) (hm : a j ≠ b j) : size j ≤ 2 := by
  by_cases h : size j ≤ 2
  · exact h
  · exact False.elim (hm (rigid j hj (by omega)))

#print axioms cuts_min
#print axioms cuts_max
#print axioms mix_feasible
#print axioms max_feasible
#print axioms no_opposing_crossing
#print axioms departure_before_arrival
#print axioms two_phase
#print axioms moved_small
end SeparableHosts55

/-! Literal hybrid validity for any pattern and text. Constraints are pairwise:
    relative position and relative value comparison. The following abstraction
    works for every finite pair-constraint system with two valid endpoints. -/
namespace Hybrid55
variable {ι : Type}
def Valid (ok : ι → ι → Bool → Bool → Prop) (s : ι → Bool) : Prop :=
  ∀ i j, ok i j (s i) (s j)

def Forces (ok : ι → ι → Bool → Bool → Prop) (i j : ι) : Prop :=
  ¬ ok i j true false ∨ ¬ ok j i false true

def Closed (ok : ι → ι → Bool → Bool → Prop) (s : ι → Bool) : Prop :=
  ∀ i j, Forces ok i j → s i = true → s j = true

theorem valid_iff_closed {ok : ι → ι → Bool → Bool → Prop}
    (h0 : Valid ok (fun _ => false)) (h1 : Valid ok (fun _ => true))
    (s : ι → Bool) : Valid ok s ↔ Closed ok s := by
  constructor
  · intro hv i j hf hi
    cases hj : s j
    · rcases hf with h | h
      · have hv' := hv i j
        rw [hi,hj] at hv'
        exact False.elim (h hv')
      · have hv' := hv j i
        rw [hi,hj] at hv'
        exact False.elim (h hv')
    · rfl
  · intro hc i j
    cases hi : s i <;> cases hj : s j
    · exact h0 i j
    · classical
      by_cases h : ok i j false true
      · exact h
      · have hh := hc j i (Or.inr h) hj
        rw [hi] at hh
        contradiction
    · classical
      by_cases h : ok i j true false
      · exact h
      · have hh := hc i j (Or.inl h) hi
        rw [hj] at hh
        contradiction
    · exact h1 i j

inductive Reach (ok : ι → ι → Bool → Bool → Prop) : ι → ι → Prop
  | refl (i : ι) : Reach ok i i
  | step {i j k : ι} : Forces ok i j → Reach ok j k → Reach ok i k

theorem reach_true {ok : ι → ι → Bool → Bool → Prop} {s : ι → Bool}
    (h : Closed ok s) {i j : ι} (r : Reach ok i j) (hi : s i = true) : s j = true := by
  induction r with
  | refl _ => exact hi
  | step hF _ ih => exact ih (h _ _ hF hi)

-- Coordinates in a strongly connected component cannot be separated by any
-- valid hybrid choice, so every switch path must switch all of them together.
theorem mutual_reach_equal {ok : ι → ι → Bool → Bool → Prop} {s : ι → Bool}
    (h : Closed ok s) {i j : ι} (r : Reach ok i j) (r' : Reach ok j i) : s i = s j := by
  cases hi : s i <;> cases hj : s j
  · rfl
  · have hh := reach_true h r' hj
    rw [hi] at hh
    contradiction
  · have hh := reach_true h r hi
    rw [hj] at hh
    contradiction
  · rfl

-- A union of two implication-closed switch sets remains closed; likewise
-- intersection. Thus feasible hybrids form a distributive sublattice of the
-- Boolean lattice (and, after SCC contraction, the order ideals of a poset).
theorem closed_or {ok : ι → ι → Bool → Bool → Prop} {a b : ι → Bool}
    (ha : Closed ok a) (hb : Closed ok b) : Closed ok (fun i => a i || b i) := by
  intro i j hf hi
  cases h : a i
  · have hb' : b i = true := by simpa [h] using hi
    simp [hb i j hf hb']
  · simp [ha i j hf h]

theorem closed_and {ok : ι → ι → Bool → Bool → Prop} {a b : ι → Bool}
    (ha : Closed ok a) (hb : Closed ok b) : Closed ok (fun i => a i && b i) := by
  intro i j hf hi
  cases h : a i
  · simp [h] at hi
  · have hb' : b i = true := by simpa [h] using hi
    simp [ha i j hf h,hb i j hf hb']

#print axioms valid_iff_closed
#print axioms mutual_reach_equal
#print axioms closed_or
#print axioms closed_and
end Hybrid55
