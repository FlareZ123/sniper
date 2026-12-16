import Std

/-! A finite graph-to-separator-label counting bridge for the separator-edge
proof of cycle-conformal braces. All vertices of the finite graph are listed
in `xs` (use a nodup enumeration in the graph application). The auxiliary
shore graph has a component identifier `cid` constant along its live edges.
An omitted private separator port may contribute a label via its unique
shore neighbor; the owner function accounts for it only once. -/
namespace BraceBoundary32

structure ShoreModel (V : Type) where
  adj : V → V → Bool
  shore : V → Bool
  sep : V → Bool
  retained : V → Bool
  privatePort : V → Bool
  deleted : V → Bool
  cid : V → Nat
  neighbor : V → V
  disjoint : ∀ v, shore v = true → sep v = false
  retainedSep : ∀ v, retained v = true → sep v = true
  privateSep : ∀ v, privatePort v = true → sep v = true
  boundarySep : ∀ u v, shore u = true → adj u v = true →
    shore v = true ∨ sep v = true
  edgeConst : ∀ u v, shore u = true → deleted u = false →
    deleted v = false → adj u v = true →
    (shore v = true ∨ retained v = true) → cid u = cid v
  privateUnique : ∀ u v, privatePort v = true → shore u = true →
    adj u v = true → neighbor v = u

variable {V : Type}

def counted (M : ShoreModel V) (v : V) : Bool :=
  M.retained v || M.privatePort v

def uncounted (M : ShoreModel V) (v : V) : Bool :=
  M.sep v && !counted M v

def part (M : ShoreModel V) (i : Nat) (v : V) : Bool :=
  M.shore v && !M.deleted v && (M.cid v == i)

def owner (M : ShoreModel V) (v : V) : Option Nat :=
  if M.retained v then
    if M.deleted v then none else some (M.cid v)
  else if M.privatePort v then
    if M.deleted (M.neighbor v) then none else some (M.cid (M.neighbor v))
  else none

def assigned (M : ShoreModel V) (i : Nat) (v : V) : Bool :=
  owner M v == some i

def boundary (M : ShoreModel V) (xs : List V) (i : Nat) (v : V) : Bool :=
  !part M i v && xs.any (fun u => part M i u && M.adj u v)

/-- The actual external neighborhood is covered by deleted vertices,
unrepresented separator ports, and the uniquely assigned labels. -/
theorem boundaryCovered (M : ShoreModel V) (xs : List V) (i : Nat) (v : V)
    (h : boundary M xs i v = true) :
    M.deleted v = true ∨ uncounted M v = true ∨ assigned M i v = true := by
  simp only [boundary, Bool.and_eq_true, List.any_eq_true] at h
  obtain ⟨outside, u, _, hu⟩ := h
  simp only [part, Bool.and_eq_true, beq_iff_eq] at hu
  obtain ⟨⟨⟨shu, hd⟩, cu⟩, adj⟩ := hu
  have delu : M.deleted u = false := by cases h : M.deleted u <;> simp_all
  by_cases dv : M.deleted v = true
  · exact Or.inl dv
  have dv' : M.deleted v = false := Bool.eq_false_iff.mpr dv
  have hv := M.boundarySep u v shu adj
  rcases hv with shv | sv
  · have cv := M.edgeConst u v shu delu dv' adj (Or.inl shv)
    have hp : part M i v = true := by simp [part, shv, dv', ← cv, cu]
    rw [hp] at outside
    contradiction
  · right
    by_cases rv : M.retained v = true
    · right
      have cv := M.edgeConst u v shu delu dv' adj (Or.inr rv)
      simp [assigned, owner, rv, dv', ← cv, cu]
    · have rv' : M.retained v = false := Bool.eq_false_iff.mpr rv
      by_cases pv : M.privatePort v = true
      · right
        have hn := M.privateUnique u v pv shu adj
        simp [assigned, owner, rv', pv, hn, delu, cu]
      · left
        have pv' : M.privatePort v = false := Bool.eq_false_iff.mpr pv
        simp [uncounted, counted, sv, rv', pv']

theorem countedSep (M : ShoreModel V) (v : V) (h : counted M v = true) :
    M.sep v = true := by
  simp only [counted, Bool.or_eq_true] at h
  exact h.elim (M.retainedSep v) (M.privateSep v)

theorem assignedCounted (M : ShoreModel V) (i : Nat) (v : V)
    (h : assigned M i v = true) : counted M v = true := by
  by_cases hr : M.retained v = true
  · simp [counted, hr]
  have hr' : M.retained v = false := Bool.eq_false_iff.mpr hr
  by_cases hp : M.privatePort v = true
  · simp [counted, hp]
  have hp' : M.privatePort v = false := Bool.eq_false_iff.mpr hp
  simp [assigned, owner, hr', hp'] at h

theorem assignedDisjoint (M : ShoreModel V) (i j : Nat) (v : V)
    (hi : assigned M i v = true) (hj : assigned M j v = true) : i = j := by
  simp only [assigned, beq_iff_eq] at hi hj
  exact Option.some.inj (hi.symm.trans hj)

/-- A union bound for three Boolean predicates on an arbitrary finite list. -/
theorem countCover3 (xs : List V) (p a b c : V → Bool)
    (h : ∀ v ∈ xs, p v = true → a v = true ∨ b v = true ∨ c v = true) :
    xs.countP p ≤ xs.countP a + xs.countP b + xs.countP c := by
  induction xs with
  | nil => simp
  | cons v xs ih =>
    have hhead := h v List.mem_cons_self
    have htail := ih (fun w hw => h w (List.mem_cons_of_mem _ hw))
    simp only [List.countP_cons]
    cases hp : p v <;> cases ha : a v <;> cases hb : b v <;> cases hc : c v <;>
      simp_all <;> omega

/-- Counted and uncounted labels partition the separator. -/
theorem sepPartition (M : ShoreModel V) (xs : List V) :
    xs.countP M.sep = xs.countP (counted M) + xs.countP (uncounted M) := by
  induction xs with
  | nil => simp
  | cons v xs ih =>
    have hs := countedSep M v
    simp only [List.countP_cons]
    cases h1 : M.sep v <;> cases h2 : counted M v <;>
      simp_all [uncounted] <;> omega

/-- If the original external neighborhood is at least k+eps, at least
L+eps-z of the counted labels belong to this component. -/
theorem componentLabels (M : ShoreModel V) (xs : List V) (i eps : Nat)
    (expand : xs.countP M.sep + eps ≤ xs.countP (boundary M xs i)) :
    xs.countP (counted M) + eps ≤ xs.countP M.deleted + xs.countP (assigned M i) := by
  have hb := countCover3 xs (boundary M xs i) M.deleted (uncounted M) (assigned M i)
    (fun v _ hv => boundaryCovered M xs i v hv)
  have hs := sepPartition M xs
  omega

theorem countDisjoint (xs : List V) (a b : V → Bool)
    (h : ∀ v ∈ xs, a v = true → b v = false) :
    xs.countP (fun v => a v || b v) = xs.countP a + xs.countP b := by
  induction xs with
  | nil => simp
  | cons v xs ih =>
    have hhead := h v List.mem_cons_self
    have htail := ih (fun w hw => h w (List.mem_cons_of_mem _ hw))
    simp only [List.countP_cons]
    cases ha : a v <;> cases hb : b v <;> simp_all <;> omega

/-- Sum of counts for a list of distinct owners, plus labels forbidden to
all of them, does not exceed the number of counted labels. -/
theorem ownerBudget (xs : List V) (M : ShoreModel V) (ids : List Nat)
    (nd : ids.Nodup) (forbidden : V → Bool)
    (forbidCounted : ∀ v ∈ xs, forbidden v = true → counted M v = true)
    (forbidOwner : ∀ v ∈ xs, forbidden v = true → ∀ i ∈ ids, assigned M i v = false) :
    (ids.map (fun i => xs.countP (assigned M i))).sum + xs.countP forbidden ≤ xs.countP (counted M) := by
  induction ids generalizing forbidden with
  | nil =>
    simp only [List.map_nil, List.sum_nil, Nat.zero_add]
    exact List.countP_mono_left forbidCounted
  | cons i ids ih =>
    simp only [List.nodup_cons] at nd
    let forbidden' := fun v => forbidden v || assigned M i v
    have hnew : ∀ v ∈ xs, forbidden' v = true → counted M v = true := by
      intro v hv h
      simp only [forbidden', Bool.or_eq_true] at h
      exact h.elim (forbidCounted v hv) (assignedCounted M i v)
    have havoid : ∀ v ∈ xs, forbidden' v = true → ∀ j ∈ ids, assigned M j v = false := by
      intro v hv h j hj
      simp only [forbidden', Bool.or_eq_true] at h
      rcases h with hf | hi
      · exact forbidOwner v hv hf j (List.mem_cons_of_mem i hj)
      · apply Bool.eq_false_iff.mpr
        intro hjv
        have eq := assignedDisjoint M i j v hi hjv
        exact nd.1 (eq ▸ hj)
    have hdis : ∀ v ∈ xs, forbidden v = true → assigned M i v = false :=
      fun v hv hf => forbidOwner v hv hf i List.mem_cons_self
    have hadd : xs.countP forbidden' = xs.countP forbidden + xs.countP (assigned M i) :=
      countDisjoint xs forbidden (assigned M i) hdis
    have hrec := ih nd.2 forbidden' hnew havoid
    simp only [List.map_cons, List.sum_cons]
    omega

/-- If every represented component needs D labels, b such components
consume at least b*D labels. -/
theorem sumLower (ids : List Nat) (f : Nat → Nat) (D : Nat)
    (h : ∀ i ∈ ids, D ≤ f i) : ids.length * D ≤ (ids.map f).sum := by
  induction ids with
  | nil => simp
  | cons i ids ih =>
    have hh := h i List.mem_cons_self
    have ht := ih (fun j hj => h j (List.mem_cons_of_mem _ hj))
    simp only [List.length_cons, List.map_cons, List.sum_cons, Nat.add_mul, Nat.one_mul]
    omega

/-- Graph-level upper bound for the number of shore-bearing components
meeting surviving terminals. Here `ids` enumerates exactly those components,
and `forbidden` can be the unassigned surviving nonbearing terminal ports.
Only the original neighborhood expansion hypothesis is supplied. -/
theorem bearingBound (M : ShoreModel V) (xs : List V) (ids : List Nat)
    (nd : ids.Nodup) (eps : Nat) (forbidden : V → Bool)
    (expand : ∀ i ∈ ids, xs.countP M.sep + eps ≤ xs.countP (boundary M xs i))
    (forbidCounted : ∀ v ∈ xs, forbidden v = true → counted M v = true)
    (forbidOwner : ∀ v ∈ xs, forbidden v = true → ∀ i ∈ ids, assigned M i v = false) :
    ids.length * (xs.countP (counted M) + eps - xs.countP M.deleted) + xs.countP forbidden
      ≤ xs.countP (counted M) := by
  have hb := ownerBudget xs M ids nd forbidden forbidCounted forbidOwner
  have hs := sumLower ids (fun i => xs.countP (assigned M i))
    (xs.countP (counted M) + eps - xs.countP M.deleted) (by
      intro i hi
      have hc := componentLabels M xs i eps (expand i hi)
      omega)
  omega

/-- Division form used by the executable relative-cyclability bound. -/
theorem bearingFloor (M : ShoreModel V) (xs : List V) (ids : List Nat)
    (nd : ids.Nodup) (eps : Nat) (forbidden : V → Bool)
    (expand : ∀ i ∈ ids, xs.countP M.sep + eps ≤ xs.countP (boundary M xs i))
    (forbidCounted : ∀ v ∈ xs, forbidden v = true → counted M v = true)
    (forbidOwner : ∀ v ∈ xs, forbidden v = true → ∀ i ∈ ids, assigned M i v = false)
    (pos : 0 < xs.countP (counted M) + eps - xs.countP M.deleted) :
    ids.length ≤ (xs.countP (counted M) - xs.countP forbidden) /
      (xs.countP (counted M) + eps - xs.countP M.deleted) := by
  have h := bearingBound M xs ids nd eps forbidden expand forbidCounted forbidOwner
  apply (Nat.le_div_iff_mul_le pos).mpr
  omega

/-- Surviving retained terminals whose component identifiers are not among
    the bearing component identifiers are exactly the relevant forbidden labels. -/
def nonbearing (M : ShoreModel V) (ids : List Nat) (terminal : V → Bool) (v : V) : Bool :=
  terminal v && M.retained v && !M.deleted v && !(ids.contains (M.cid v))

theorem nonbearingCounted (M : ShoreModel V) (ids : List Nat) (terminal : V → Bool)
    (v : V) (h : nonbearing M ids terminal v = true) : counted M v = true := by
  simp only [nonbearing, Bool.and_eq_true] at h
  simp [counted, h.1.1.2]

theorem nonbearingUnassigned (M : ShoreModel V) (ids : List Nat) (terminal : V → Bool)
    (v : V) (h : nonbearing M ids terminal v = true) (i : Nat) (hi : i ∈ ids) :
    assigned M i v = false := by
  simp only [nonbearing, Bool.and_eq_true] at h
  obtain ⟨⟨⟨_, hr⟩, hd⟩, hn⟩ := h
  have hd' : M.deleted v = false := by cases hh : M.deleted v <;> simp_all
  have hnot : M.cid v ∉ ids := by simpa using hn
  have hneq : M.cid v ≠ i := fun e => hnot (e ▸ hi)
  simp [assigned, owner, hr, hd', hneq]

/-- The actual bound with a terminal predicate, rather than a pre-assumed
    set of forbidden labels. Components are those of the auxiliary graph,
    including any added designated edge, so that edge's joined endpoints
    use a common identifier. -/
theorem terminalBearingFloor (M : ShoreModel V) (xs : List V) (ids : List Nat)
    (nd : ids.Nodup) (eps : Nat) (terminal : V → Bool)
    (expand : ∀ i ∈ ids, xs.countP M.sep + eps ≤ xs.countP (boundary M xs i))
    (pos : 0 < xs.countP (counted M) + eps - xs.countP M.deleted) :
    ids.length ≤ (xs.countP (counted M) - xs.countP (nonbearing M ids terminal)) /
      (xs.countP (counted M) + eps - xs.countP M.deleted) :=
  bearingFloor M xs ids nd eps (nonbearing M ids terminal) expand
    (fun v _ hv => nonbearingCounted M ids terminal v hv)
    (fun v _ hv i hi => nonbearingUnassigned M ids terminal v hv i hi) pos

#print axioms boundaryCovered
#print axioms componentLabels
#print axioms ownerBudget
#print axioms bearingBound
#print axioms bearingFloor
#print axioms terminalBearingFloor
end BraceBoundary32
