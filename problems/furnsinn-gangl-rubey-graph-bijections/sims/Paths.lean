import Std
namespace Agent70
universe u
variable {α : Type u}

/-- A list of states reached after the initial state by a partial function. -/
inductive Trace (next : α → Option α) : α → List α → Prop where
  | nil (x : α) : Trace next x []
  | cons {x y : α} {ys : List α} :
      next x = some y → Trace next y ys → Trace next x (y::ys)

inductive Reach (next : α → Option α) : α → α → Prop where
  | refl (x : α) : Reach next x x
  | cons {x y z : α} : next x = some y → Reach next y z → Reach next x z

theorem reach_append {next : α → Option α} {x y z : α}
    (hxy : Reach next x y) (hyz : Reach next y z) : Reach next x z := by
  induction hxy with
  | refl _ => exact hyz
  | cons h _ ih => exact Reach.cons h (ih hyz)

def PartialInjective (next : α → Option α) : Prop :=
  ∀ ⦃x y z⦄, next x = some z → next y = some z → x = y

theorem trace_predecessor {next : α → Option α} {x z : α} {ys : List α}
    (h : Trace next x ys) (hz : z ∈ ys) :
    ∃ w, w ∈ x::ys ∧ next w = some z := by
  induction h with
  | nil _ => simp at hz
  | @cons a b bs hab hbs ih =>
    simp only [List.mem_cons] at hz
    rcases hz with heq | hm
    · subst z
      exact ⟨a, by simp, hab⟩
    · obtain ⟨w, hw, hn⟩ := ih hm
      exact ⟨w, List.mem_cons_of_mem _ hw, hn⟩

/-- A path starting at a state with no incoming edge from its own states has
    no repetitions, if the partial transition is injective. -/
theorem trace_nodup {next : α → Option α} (inj : PartialInjective next)
    {x : α} {ys : List α} (h : Trace next x ys)
    (nohit : ∀ w ∈ x::ys, next w ≠ some x) : (x::ys).Nodup := by
  induction h with
  | nil _ => simp
  | @cons a b bs hab hbs ih =>
    have hnot : a ∉ b::bs := by
      intro hm
      obtain ⟨w,hw,hn⟩ := trace_predecessor (Trace.cons hab hbs) hm
      exact nohit w hw hn
    have nohit' : ∀ w ∈ b::bs, next w ≠ some b := by
      intro w hw hn
      have heq : w = a := inj hn hab
      exact hnot (heq ▸ hw)
    exact List.nodup_cons.mpr ⟨hnot, ih nohit'⟩

/-- If every reachable state has an outgoing edge, build paths of any length. -/
theorem arbitrary_trace {next : α → Option α} (n : Nat) (x : α)
    (always : ∀ y, Reach next x y → ∃ z, next y = some z) :
    ∃ ys, Trace next x ys ∧ ys.length = n := by
  induction n generalizing x with
  | zero => exact ⟨[],Trace.nil x,rfl⟩
  | succ n ih =>
    obtain ⟨y,hxy⟩ := always x (Reach.refl x)
    obtain ⟨ys,hys,hlen⟩ := ih y (fun z hz => always z (Reach.cons hxy hz))
    exact ⟨y::ys,Trace.cons hxy hys, by simp [hlen]⟩

/-- A partial injection on a finite state set, started at a state without
    predecessors, must reach an undefined transition. -/
theorem finite_partial_injection_stops (next : α → Option α)
    (inj : PartialInjective next) (univ : List α) (all : ∀ x, x ∈ univ)
    (x : α) (source : ∀ y, next y ≠ some x) :
    ∃ y, Reach next x y ∧ next y = none := by
  classical
  by_cases stopped : ∃ y, Reach next x y ∧ next y = none
  · exact stopped
  · have always : ∀ y, Reach next x y → ∃ z, next y = some z := by
      intro y hy
      cases h : next y with
      | none => exact False.elim (stopped ⟨y,hy,h⟩)
      | some z => exact ⟨z,rfl⟩
    obtain ⟨ys,htrace,hlen⟩ := arbitrary_trace univ.length x always
    have hn := trace_nodup inj htrace (fun w _ => source w)
    have hle : (x::ys).length ≤ univ.length := hn.length_le_of_subset (fun w _ => all w)
    simp only [List.length_cons, hlen] at hle
    omega

/-- Deterministic partial paths have at most one reachable terminal state. -/
theorem unique_stop {next : α → Option α} {x y z : α}
    (hy : Reach next x y) (hz : Reach next x z)
    (ny : next y = none) (nz : next z = none) : y = z := by
  induction hy with
  | refl x =>
    cases hz with
    | refl _ => rfl
    | cons h _ => rw [ny] at h; contradiction
  | @cons x a y hxa hay ih =>
    cases hz with
    | refl _ => rw [nz] at hxa; contradiction
    | @cons _ b _ hxb hbz =>
      have hab : a=b := Option.some.inj (hxa.symm.trans hxb)
      subst b
      exact ih hbz ny

/-- A matching is a symmetric partial pairing. -/
def SymmetricMatching (m : Bool → α → Option α) : Prop :=
  ∀ ⦃color x y⦄, m color x = some y → m color y = some x

def alternate (m : Bool → α → Option α) (s : α × Bool) : Option (α × Bool) :=
  (m s.2 s.1).map (fun y => (y,!s.2))

def flip (s : α × Bool) : α × Bool := (s.1,!s.2)

@[simp] theorem flip_flip (s : α × Bool) : flip (flip s) = s := by
  cases s with
  | mk x b => cases b <;> rfl

theorem alternate_reverse {m : Bool → α → Option α} (symm : SymmetricMatching m)
    {s t : α × Bool} (h : alternate m s = some t) :
    alternate m (flip t) = some (flip s) := by
  rcases s with ⟨x,b⟩
  cases hb : m b x with
  | none => simp [alternate,hb] at h
  | some y =>
    have ht : t = (y,!b) := by simpa [alternate,hb] using h.symm
    subst t
    have hy := symm hb
    simp [alternate,flip,hy]

theorem alternate_injective {m : Bool → α → Option α} (symm : SymmetricMatching m) :
    PartialInjective (alternate m) := by
  intro x y z hx hy
  have h1 := alternate_reverse symm hx
  have h2 := alternate_reverse symm hy
  have h : flip x = flip y := Option.some.inj (h1.symm.trans h2)
  have := congrArg flip h
  simpa using this

theorem alternate_no_predecessor {m : Bool → α → Option α}
    (symm : SymmetricMatching m) (x : α) (b : Bool) (h : m (!b) x = none) :
    ∀ s, alternate m s ≠ some (x,b) := by
  intro s hs
  have hr := alternate_reverse symm hs
  simp [alternate,flip,h] at hr

theorem alternate_reach_reverse {m : Bool → α → Option α}
    (symm : SymmetricMatching m) {s t : α × Bool}
    (h : Reach (alternate m) s t) : Reach (alternate m) (flip t) (flip s) := by
  induction h with
  | refl _ => exact Reach.refl _
  | cons e _ ih => exact reach_append ih (Reach.cons (alternate_reverse symm e) (Reach.refl _))

def OppositeSign (m : Bool → α → Option α) (sign : α → Bool) : Prop :=
  ∀ ⦃b x y⦄, m b x = some y → sign y = !sign x

def stateParity (sign : α → Bool) (s : α × Bool) : Bool := sign s.1 ^^ s.2

theorem alternate_parity {m : Bool → α → Option α} {sign : α → Bool}
    (opp : OppositeSign m sign) {s t : α × Bool}
    (h : alternate m s = some t) : stateParity sign s = stateParity sign t := by
  rcases s with ⟨x,b⟩
  cases hb : m b x with
  | none => simp [alternate,hb] at h
  | some y =>
    have ht : t = (y,!b) := by simpa [alternate,hb] using h.symm
    subst t
    have hy := opp hb
    simp only [stateParity,hy]
    cases b <;> cases sign x <;> rfl

theorem reach_parity {m : Bool → α → Option α} {sign : α → Bool}
    (opp : OppositeSign m sign) {s t : α × Bool}
    (h : Reach (alternate m) s t) : stateParity sign s = stateParity sign t := by
  induction h with
  | refl _ => rfl
  | cons e _ ih => exact (alternate_parity opp e).trans ih

/-- The actual two-colored alternating algorithm from a missing opposite
    color reaches exactly one terminal state.  Its reverse is a reachable path,
    and parity along it is conserved.  All finite cardinalities are allowed. -/
theorem alternating_endpoint (m : Bool → α → Option α) (sign : α → Bool)
    (symm : SymmetricMatching m) (opp : OppositeSign m sign)
    (univ : List (α × Bool)) (all : ∀ s, s ∈ univ)
    (x : α) (b : Bool) (start : m (!b) x = none) :
    ∃ t, Reach (alternate m) (x,b) t ∧ alternate m t = none ∧
      (∀ u, Reach (alternate m) (x,b) u → alternate m u = none → u = t) ∧
      Reach (alternate m) (flip t) (flip (x,b)) ∧
      stateParity sign (x,b) = stateParity sign t := by
  obtain ⟨t,ht,hn⟩ := finite_partial_injection_stops (alternate m)
    (alternate_injective symm) univ all (x,b) (alternate_no_predecessor symm x b start)
  exact ⟨t,ht,hn,fun u hu hnu => unique_stop hu ht hnu hn,
    alternate_reach_reverse symm ht,reach_parity opp ht⟩

/-- Undefined alternating transition is precisely an absent pairing. -/
theorem alternate_none_iff (m : Bool → α → Option α) (x : α) (b : Bool) :
    alternate m (x,b) = none ↔ m b x = none := by
  cases h : m b x <;> simp [alternate,h]

/-- Opposite-color boundaries of the same sign: each initial boundary has a
    unique endpoint in the other boundary, with the reverse path. -/
theorem same_sign_boundary (m : Bool → α → Option α) (sign : α → Bool)
    (symm : SymmetricMatching m) (opp : OppositeSign m sign)
    (univ : List (α × Bool)) (all : ∀ s, s ∈ univ)
    (positive : ∀ b x, m b x = none → sign x = true)
    (x : α) (b : Bool) (start : m (!b) x = none) :
    ∃ y, m b y = none ∧ Reach (alternate m) (x,b) (y,b) ∧
      (∀ z, m b z = none → Reach (alternate m) (x,b) (z,b) → z = y) ∧
      Reach (alternate m) (y,!b) (x,!b) := by
  obtain ⟨⟨y,c⟩,hr,hn,hu,hrev,hp⟩ := alternating_endpoint m sign symm opp univ all x b start
  have hy : m c y = none := (alternate_none_iff m y c).mp hn
  have sx := positive (!b) x start
  have sy := positive c y hy
  have hc : c = b := by
    simp only [stateParity,sx,sy] at hp
    cases b <;> cases c <;> simp_all
  subst c
  refine ⟨y,hy,hr,?_,hrev⟩
  intro z hz hreach
  have h := hu (z,b) hreach ((alternate_none_iff m z b).mpr hz)
  exact congrArg Prod.fst h

/-- Same-color boundaries split by sign: when the other pairing is total,
    each boundary of either sign has a unique opposite-sign boundary endpoint,
    with the reverse path. -/
theorem opposite_sign_boundary (m : Bool → α → Option α) (sign : α → Bool)
    (symm : SymmetricMatching m) (opp : OppositeSign m sign)
    (univ : List (α × Bool)) (all : ∀ s, s ∈ univ)
    (b : Bool) (total : ∀ x, ∃ y, m b x = some y)
    (x : α) (start : m (!b) x = none) :
    ∃ y, m (!b) y = none ∧ sign y = !sign x ∧
      Reach (alternate m) (x,b) (y,!b) ∧
      (∀ z, m (!b) z = none → Reach (alternate m) (x,b) (z,!b) → z = y) ∧
      Reach (alternate m) (y,b) (x,!b) := by
  obtain ⟨⟨y,c⟩,hr,hn,hu,hrev,hp⟩ := alternating_endpoint m sign symm opp univ all x b start
  have hy : m c y = none := (alternate_none_iff m y c).mp hn
  have hc : c ≠ b := by
    intro eq
    subst c
    obtain ⟨z,hz⟩ := total y
    rw [hz] at hy
    contradiction
  have hcb : c = !b := by cases b <;> cases c <;> simp_all
  subst c
  have hs : sign y = !sign x := by
    simp only [stateParity] at hp
    cases b <;> cases hx : sign x <;> cases hy1 : sign y <;> simp_all
  refine ⟨y,hy,hs,hr,?_,?_⟩
  · intro z hz hreach
    have h := hu (z,!b) hreach ((alternate_none_iff m z (!b)).mpr hz)
    exact congrArg Prod.fst h
  · simpa [flip] using hrev


#print axioms finite_partial_injection_stops
#print axioms unique_stop
#print axioms alternate_reverse
#print axioms alternate_parity
#print axioms alternating_endpoint
#print axioms same_sign_boundary
#print axioms opposite_sign_boundary
end Agent70
