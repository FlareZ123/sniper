import Std

namespace SaturatedQuotientAgent85

/-- Component i belongs to dyadic block number i / 2^slot. -/
def block (i slot : Nat) : Nat := i / 2^slot

theorem block_trans (i s t : Nat) (hst : s <= t) :
    block (block i s) (t-s) = block i t := by
  unfold block
  rw [Nat.div_div_eq_div_mul, <- Nat.pow_add, Nat.add_sub_of_le hst]

inductive Vertex where
  | old (component loc : Nat)
  | clone (slot blockNumber : Nat)
  deriving DecidableEq, Repr

def aligned (i : Nat) : Vertex -> Prop
  | .old j _ => j = i
  | .clone s b => b = block i s

/-- Actual forward hierarchy incidence, without the additional color/edge test. -/
def forward : Vertex -> Vertex -> Prop
  | .old j _, .clone t b => b = block j t
  | .clone s a, .clone t b => s < t /\ b = block a (t-s)
  | _, _ => False

theorem forward_aligned {i : Nat} {u v : Vertex}
    (hu : aligned i u) (h : forward u v) : aligned i v := by
  cases u <;> cases v <;> simp [aligned, forward] at *
  · subst_vars; rfl
  · rename_i s a t b
    rcases h with ⟨hst, rfl⟩
    rw [hu, block_trans i s t (by omega)]

/-- No injectivity of source prototypes is assumed. Every outside vertex merely
    needs one earlier incident source vertex whose host images satisfy `forward`. -/
theorem all_aligned {A : Type} (rank : A -> Nat) (image : A -> Vertex) (i : Nat)
    (hseed : forall x, rank x = 0 -> aligned i (image x))
    (hstep : forall x, rank x > 0 ->
       exists y, rank y < rank x /\ forward (image y) (image x)) :
    forall x, aligned i (image x) := by
  have h : forall k, forall x, rank x = k -> aligned i (image x) := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro x hx
      by_cases hz : k = 0
      · exact hseed x (hx.trans hz)
      · obtain ⟨y, hy, he⟩ := hstep x (by omega)
        exact forward_aligned (ih (rank y) (by omega) y rfl) he
  intro x
  exact h (rank x) x rfl

/-- A seed edge cannot join different components. -/
def seedEdge : Vertex -> Vertex -> Prop
  | .old i _, .old j _ => i = j
  | _, _ => False

theorem seedEdge_aligned {i : Nat} {u v : Vertex}
    (hu : aligned i u) (h : seedEdge u v) : aligned i v := by
  cases u <;> cases v <;> simp [aligned, seedEdge] at *
  omega

inductive SeedReach (start : Vertex) : Vertex -> Prop where
  | refl : SeedReach start start
  | step {u v : Vertex} : SeedReach start u -> seedEdge u v -> SeedReach start v

theorem seedReach_aligned {i : Nat} {u v : Vertex}
    (hu : aligned i u) (hr : SeedReach u v) : aligned i v := by
  induction hr with
  | refl => exact hu
  | step _ he ih => exact seedEdge_aligned ih he

/-- Actual canonical clone list for a fiber's distinct slot indices. -/
def canonical (i : Nat) (slots : List Nat) : List Vertex :=
  slots.map (fun s => .clone s (block i s))

theorem clone_in_canonical {i s b : Nat} {slots : List Nat}
    (hs : s ∈ slots) (ha : aligned i (.clone s b)) :
    Vertex.clone s b ∈ canonical i slots := by
  change b = block i s at ha
  subst b
  exact List.mem_map.mpr ⟨s, hs, rfl⟩

/-- Each occupied fiber is bounded by its number of available slots. -/
theorem fiber_capacity (i : Nat) (slots : List Nat) (xs : List Vertex)
    (hn : xs.Nodup)
    (h : forall x, x ∈ xs -> exists s b, x = .clone s b /\ s ∈ slots /\ aligned i x) :
    xs.length <= slots.length := by
  have hsub : xs ⊆ canonical i slots := by
    intro x hx
    obtain ⟨s,b,rfl,hs,ha⟩ := h x hx
    exact clone_in_canonical hs ha
  have hc := hn.length_le_of_subset hsub
  simpa [canonical] using hc

/-- Saturation gives every canonical slot, not just the cardinality bound. -/
theorem fiber_full (i : Nat) (slots : List Nat) (xs : List Vertex)
    (hn : xs.Nodup) (heq : xs.length = slots.length)
    (h : forall x, x ∈ xs -> exists s b, x = .clone s b /\ s ∈ slots /\ aligned i x) :
    forall s, s ∈ slots -> Vertex.clone s (block i s) ∈ xs := by
  intro s hs
  apply Classical.byContradiction
  intro hnot
  let y := Vertex.clone s (block i s)
  have hy : y ∈ canonical i slots := clone_in_canonical hs rfl
  have hsub : xs ⊆ (canonical i slots).erase y := by
    intro x hx
    have hne : x ≠ y := by
      intro he; subst x; exact hnot hx
    apply List.mem_erase_of_ne hne |>.mpr
    obtain ⟨t,b,rfl,ht,ha⟩ := h x hx
    exact clone_in_canonical ht ha
  have hc := hn.length_le_of_subset hsub
  rw [List.length_erase_of_mem hy] at hc
  simp [canonical] at hc
  have hpos : 0 < slots.length := List.length_pos_of_mem hs
  omega

/-- Sum of profile counts over any finite list of types. -/
def total (types : List Nat) (a : Nat -> Nat) : Nat := (types.map a).sum

theorem total_le {types : List Nat} {a c : Nat -> Nat}
    (h : forall t, t ∈ types -> a t <= c t) : total types a <= total types c := by
  induction types with
  | nil => simp [total]
  | cons t ts ih =>
    have ht := h t (by simp)
    have hr := ih (fun u hu => h u (by simp [hu]))
    simp [total] at *
    omega

theorem total_saturation {types : List Nat} {a c : Nat -> Nat}
    (h : forall t, t ∈ types -> a t <= c t)
    (he : total types a = total types c) : forall t, t ∈ types -> a t = c t := by
  induction types with
  | nil => simp
  | cons t ts ih =>
    have ht := h t (by simp)
    have hs : forall u, u ∈ ts -> a u <= c u := fun u hu => h u (by simp [hu])
    have hr := total_le hs
    have he' : total ts a = total ts c := by
      simp only [total, List.map_cons, List.sum_cons] at he
      unfold total at hr ⊢
      omega
    have ht' : a t = c t := by
      simp only [total, List.map_cons, List.sum_cons] at he
      unfold total at he'
      omega
    intro u hu
    simp at hu
    rcases hu with rfl | hu
    · exact ht'
    · exact ih hs he' u hu

/-- The selected maximum seed size plus the outside capacities account for all
    pattern vertices. Thus a projected copy must attain every capacity. -/
theorem seed_outside_saturation {types : List Nat} {a c : Nat -> Nat}
    {seedActual seedMax : Nat}
    (hs : seedActual <= seedMax)
    (hcap : forall t, t ∈ types -> a t <= c t)
    (hsum : seedActual + total types a = seedMax + total types c) :
    seedActual = seedMax /\ forall t, t ∈ types -> a t = c t := by
  have hle := total_le hcap
  have hseed : seedActual = seedMax := by omega
  have hout : total types a = total types c := by omega
  exact ⟨hseed, total_saturation hcap hout⟩

/-- An injective transversal image cannot replace one value of a surjective
    transversal image by a different value while fixing all other positions. -/
theorem replacement_rigid {P : Type} {f g : P -> P} (p : P)
    (hsurj : forall y, exists x, f x = y)
    (hinj : forall x y, g x = g y -> x = y)
    (hfix : forall q, q ≠ p -> g q = f q) : g p = f p := by
  obtain ⟨q,hq⟩ := hsurj (g p)
  by_cases h : q = p
  · subst q; exact hq.symm
  · have hg : g q = g p := (hfix q h).trans hq
    exact False.elim (h (hinj q p hg))

/-- Independent blow-up rigidity: if every transversal projects injectively and
    one transversal projects surjectively, every source fiber has constant image.
    For a finite core, restrictions to transversal copies are automorphisms,
    so both assumptions follow from the definition of core. -/
theorem blowup_projection_rigid {P : Type} {V : P -> Type}
    (base : forall p, V p) (phi : forall p, V p -> P)
    (hsurj : forall y, exists p, phi p (base p) = y)
    (htrans : forall s : (forall p, V p),
      forall p q, phi p (s p) = phi q (s q) -> p = q) :
    forall p x, phi p x = phi p (base p) := by
  classical
  intro p x
  let s : forall q, V q := fun q => if h : q = p then h.symm ▸ x else base q
  have hsp : s p = x := by simp [s]
  have hfix : forall q, q ≠ p -> phi q (s q) = phi q (base q) := by
    intro q hq
    simp [s, hq]
  have h := replacement_rigid p hsurj (htrans s) hfix
  simpa [hsp] using h

#print axioms block_trans
#print axioms forward_aligned
#print axioms all_aligned
#print axioms seedReach_aligned
#print axioms fiber_capacity
#print axioms fiber_full
#print axioms seed_outside_saturation
#print axioms blowup_projection_rigid

end SaturatedQuotientAgent85
