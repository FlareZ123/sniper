import Std

namespace IntervalTree74

-- Graph vertices 0,...,d+L-1. The first d form the initial clique.
-- Vertex v starts at time v-d (truncated to 0 for initial vertices).
-- Endpoints are integers in 0,...,L-1. The adjacency is literal interval overlap.
def start (d v : Nat) : Nat := v-d

def adj (d : Nat) (finish : Nat → Nat) (u v : Nat) : Prop :=
  u ≠ v ∧ start d u ≤ finish v ∧ start d v ≤ finish u

instance (d : Nat) (finish : Nat → Nat) (u v : Nat) : Decidable (adj d finish u v) := by
  unfold adj
  infer_instance

def earlier (d : Nat) (finish : Nat → Nat) (v : Nat) : List Nat :=
  (List.range v).filter (fun u => decide (adj d finish u v))

def active (d : Nat) (finish : Nat → Nat) (t : Nat) : List Nat :=
  (List.range (d+t)).filter (fun u => decide (t ≤ finish u))

def degree (d L : Nat) (finish : Nat → Nat) (v : Nat) : Nat :=
  ((List.range (d+L)).filter (fun u => decide (adj d finish u v))).length

/-- Ordered d-tree semantics: undirected simple graph, and each earlier
    neighborhood is a clique of size min(d,v). Thus first d+1 vertices
    form K_(d+1), and each later vertex is attached to a d-clique. -/
def isDTree (d L : Nat) (finish : Nat → Nat) : Prop :=
  (∀ v, ¬ adj d finish v v) ∧
  (∀ u v, adj d finish u v ↔ adj d finish v u) ∧
  (∀ v, v < d+L → (earlier d finish v).length = min d v) ∧
  (∀ v u w, u ∈ earlier d finish v → w ∈ earlier d finish v →
       u ≠ w → adj d finish u w)

/-- The actual earlier-neighbor list is exactly the active set. -/
theorem earlier_active (d : Nat) (finish : Nat → Nat) (t : Nat)
    (hv : t ≤ finish (d+t)) :
    earlier d finish (d+t) = active d finish t := by
  unfold earlier active
  apply List.filter_congr
  intro u hu
  have hu' := List.mem_range.mp hu
  apply decide_eq_decide.mpr
  unfold adj start
  omega

/-- For initial vertices all earlier vertices are neighbors. -/
theorem initial_earlier (d : Nat) (finish : Nat → Nat) (v : Nat)
    (hv : v < d) : earlier d finish v = List.range v := by
  unfold earlier
  apply List.filter_eq_self.mpr
  intro u hu
  have hu' := List.mem_range.mp hu
  have h1 : u-d=0 := by omega
  have h2 : v-d=0 := by omega
  have h3 : u ≠ v := by omega
  simp [adj,start,h1,h2,h3]

/-- Every earlier neighborhood is a clique, because its intervals meet at
    the new vertex's start (including the first d vertices at time zero). -/
theorem earlier_clique (d : Nat) (finish : Nat → Nat) (v u w : Nat)
    (hu : u ∈ earlier d finish v) (hw : w ∈ earlier d finish v)
    (hne : u ≠ w) : adj d finish u w := by
  have hu' := List.mem_filter.mp hu
  have hw' := List.mem_filter.mp hw
  have h1 := List.mem_range.mp hu'.1
  have h2 := List.mem_range.mp hw'.1
  have h3 := of_decide_eq_true hu'.2
  have h4 := of_decide_eq_true hw'.2
  unfold adj start at h3 h4 ⊢
  exact ⟨hne, by omega, by omega⟩

/-- Full semantic graph bridge: active sets of size d yield an interval d-tree. -/
theorem schedule_dtree (d L : Nat) (finish : Nat → Nat)
    (hvalid : ∀ v, v < d+L → start d v ≤ finish v ∧ finish v < L)
    (hactive : ∀ t, t < L → (active d finish t).length=d) :
    isDTree d L finish := by
  refine ⟨?_,?_,?_,?_⟩
  · intro v h
    exact h.1 rfl
  · intro u v
    simp only [adj]
    constructor <;> intro h
    · exact ⟨Ne.symm h.1,h.2.2,h.2.1⟩
    · exact ⟨Ne.symm h.1,h.2.2,h.2.1⟩
  · intro v hv
    by_cases h : v < d
    · rw [initial_earlier d finish v h,List.length_range,Nat.min_eq_right (by omega)]
    · have hvt : v=d+(v-d) := by omega
      have ht : v-d<L := by omega
      have hfin : v-d≤finish (d+(v-d)) := by rw [← hvt]; exact (hvalid v hv).1
      rw [hvt,earlier_active d finish (v-d) hfin,hactive _ ht]
      omega
  · exact earlier_clique d finish

/-- Count a contiguous integer range below an inclusive threshold. -/
theorem range'_count_le (s n m : Nat) :
    ((List.range' s n).filter (fun u => decide (u ≤ m))).length =
    min n (m+1-s) := by
  induction n generalizing s with
  | zero => simp
  | succ n ih =>
    rw [List.range'_succ]
    simp only [List.filter_cons]
    by_cases h : s ≤ m
    · simp [h,ih]
      omega
    · simp [h,ih]
      omega

/-- Split the actual finite vertex range at the current vertex. -/
theorem range_split (N v : Nat) (hv : v<N) :
    List.range N = List.range v ++ [v] ++ List.range' (v+1) (N-v-1) := by
  rw [← List.range_succ]
  simp only [List.range_eq_range']
  have he : v+1+(N-v-1)=N := by omega
  have hr := @List.range'_append 0 (v+1) (N-v-1) 1
  simp only [Nat.one_mul,Nat.zero_add,he] at hr
  exact hr.symm

/-- Every actual later neighbor is determined by the endpoint of v's interval. -/
theorem later_filter (d L : Nat) (finish : Nat → Nat) (v : Nat)
    (hdv : d ≤ v)
    (hvalid : ∀ u, u < d+L → start d u ≤ finish u ∧ finish u < L)
    (hv : v < d+L) :
    (List.range' (v+1) (d+L-v-1)).filter (fun u => decide (adj d finish u v)) =
    (List.range' (v+1) (d+L-v-1)).filter (fun u => decide (u≤d+finish v)) := by
  apply List.filter_congr
  intro u hu
  have ⟨i,hi,hu'⟩ := List.mem_range'.mp hu
  simp only [Nat.one_mul] at hu'
  have h1 : v<u := by omega
  have h2 : u<d+L := by omega
  have h3 : start d v ≤ finish u := by
    have h := (hvalid u h2).1
    unfold start at h ⊢
    omega
  apply decide_eq_decide.mpr
  unfold adj start at h3 ⊢
  omega

/-- The full degree of a new vertex is d plus its truncated lifetime.
    This counts actual adjacent vertices, not merely a supplied degree table. -/
theorem new_degree (d L : Nat) (finish : Nat → Nat) (v : Nat)
    (hdv : d ≤ v) (hv : v<d+L)
    (hvalid : ∀ u, u < d+L → start d u ≤ finish u ∧ finish u < L)
    (hactive : ∀ t, t < L → (active d finish t).length=d) :
    degree d L finish v = d + (finish v - start d v) := by
  unfold degree
  rw [range_split (d+L) v hv]
  simp only [List.filter_append,List.length_append]
  have hself : ¬ adj d finish v v := fun h=>h.1 rfl
  simp only [List.filter_cons,List.filter_nil,decide_eq_false hself, Bool.false_eq_true,
    ↓reduceIte,List.length_nil,Nat.add_zero]
  rw [later_filter d L finish v hdv hvalid hv,range'_count_le]
  have he : ((List.range v).filter (fun u => decide (adj d finish u v))).length=d := by
    have h := (schedule_dtree d L finish hvalid hactive).2.2.1 v hv
    simpa [earlier,Nat.min_eq_left hdv] using h
  rw [he]
  have hfin := hvalid v hv
  unfold start at hfin ⊢
  omega

/-- If two paired lists differ in at most e slots then every predicate
    count differs in absolute value by at most e; simultaneous windows follow. -/
def discrepancies (xs : List (Nat × Nat)) : Nat :=
  (xs.filter (fun p => decide (p.1 ≠ p.2))).length

theorem all_set_counts (xs : List (Nat × Nat)) (P : Nat → Bool) :
    ((xs.map Prod.snd).filter P).length ≤ ((xs.map Prod.fst).filter P).length + discrepancies xs ∧
    ((xs.map Prod.fst).filter P).length ≤ ((xs.map Prod.snd).filter P).length + discrepancies xs := by
  induction xs with
  | nil => simp [discrepancies]
  | cons p xs ih =>
    rcases p with ⟨x,y⟩
    by_cases h : x=y
    · subst y
      cases hp : P x <;> simp [discrepancies,hp] at ih ⊢ <;> omega
    · cases hx : P x <;> cases hy : P y <;>
        simp [discrepancies,h,hx,hy] at ih ⊢ <;> omega

#print axioms earlier_active
#print axioms initial_earlier
#print axioms earlier_clique
#print axioms schedule_dtree
#print axioms range'_count_le
#print axioms range_split
#print axioms later_filter
#print axioms new_degree
#print axioms all_set_counts

end IntervalTree74
