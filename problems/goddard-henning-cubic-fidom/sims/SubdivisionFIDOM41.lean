import Std

namespace SubdivisionFIDOM41

variable {V F : Type} (vs : List V) (E : V → V → Bool)

-- A finite undirected graph is represented by a complete list of vertices and
-- an adjacency predicate.  Loops are excluded separately when needed.
def core (R : V → Bool) (v : V) : Bool := R v && vs.any (fun w => R w && E v w)

def NoIsolated (U : V → Bool) : Prop :=
    ∀ v, U v = true → ∃ w, U w = true ∧ E v w = true

theorem core_subset (R : V → Bool) (v : V) (h : core vs E R v = true) : R v = true := by
  exact (Bool.and_eq_true_iff.mp h).1

theorem core_no_isolated (complete : ∀ v, v ∈ vs)
    (sym : ∀ v w, E v w = E w v) (R : V → Bool) : NoIsolated E (core vs E R) := by
  intro v hv
  obtain ⟨hr,hn⟩ := Bool.and_eq_true_iff.mp hv
  obtain ⟨w,_,hw⟩ := List.any_eq_true.mp hn
  obtain ⟨hrw,hev⟩ := Bool.and_eq_true_iff.mp hw
  refine ⟨w, ?_, hev⟩
  apply Bool.and_eq_true_iff.mpr
  refine ⟨hrw, List.any_eq_true.mpr ⟨v,complete v,?_⟩⟩
  exact Bool.and_eq_true_iff.mpr ⟨hr, (sym v w) ▸ hev⟩

theorem core_edge_exact (complete : ∀ v, v ∈ vs)
    (sym : ∀ v w, E v w = E w v) (R : V → Bool) (u v : V) (edge : E u v = true) :
    (core vs E R u && core vs E R v) = (R u && R v) := by
  cases hu : R u <;> cases hv : R v
  · simp [core,hu,hv]
  · simp [core,hu,hv]
  · simp [core,hu,hv]
  · have h1 : core vs E R u = true := Bool.and_eq_true_iff.mpr
      ⟨hu,List.any_eq_true.mpr ⟨v,complete v,Bool.and_eq_true_iff.mpr ⟨hv,edge⟩⟩⟩
    have h2 : core vs E R v = true := Bool.and_eq_true_iff.mpr
      ⟨hv,List.any_eq_true.mpr ⟨u,complete u,Bool.and_eq_true_iff.mpr ⟨hu,(sym u v) ▸ edge⟩⟩⟩
    simp [h1,h2]

-- F is the edge-vertex type of the one-subdivision. Endpoints represent
-- incidence, not the original branch-to-branch edges.
variable (left right : F → V)

def Inc (v : V) (f : F) : Prop := v = left f ∨ v = right f

def IDS (A : V → Bool) (B : F → Bool) : Prop :=
    (∀ v f, A v = true → B f = true → ¬ Inc left right v f) ∧
    (∀ v, A v = false → ∃ f, B f = true ∧ Inc left right v f) ∧
    (∀ f, B f = false → ∃ v, A v = true ∧ Inc left right v f)

def ports (U : V → Bool) (f : F) : Bool := U (left f) && U (right f)

def Realizes : Prop := ∀ u v, E u v = true ↔ ∃ f : F,
    (u = left f ∧ v = right f) ∨ (u = right f ∧ v = left f)

theorem subdivision_ID_of_no_isolated (real : Realizes E left right)
    (U : V → Bool) (h : NoIsolated E U) :
    IDS left right (fun v => !U v) (ports left right U) := by
  refine ⟨?_,?_,?_⟩
  · intro v f ha hb hInc
    obtain ⟨hl,hr⟩ := Bool.and_eq_true_iff.mp hb
    rcases hInc with h|h <;> subst v <;> simp_all
  · intro v ha
    have hv : U v = true := by cases he : U v <;> simp_all
    obtain ⟨w,hw,he⟩ := h v hv
    obtain ⟨f,hf|hf⟩ := (real v w).mp he
    · exact ⟨f, Bool.and_eq_true_iff.mpr ⟨hf.1 ▸ hv,hf.2 ▸ hw⟩, Or.inl hf.1⟩
    · exact ⟨f, Bool.and_eq_true_iff.mpr ⟨hf.2 ▸ hw,hf.1 ▸ hv⟩, Or.inr hf.1⟩
  · intro f hb
    cases hl : U (left f)
    · exact ⟨left f,by simp [hl],Or.inl rfl⟩
    · cases hr : U (right f)
      · exact ⟨right f,by simp [hr],Or.inr rfl⟩
      · simp [ports,hl,hr] at hb

theorem subdivision_ports_forced (A : V → Bool) (B : F → Bool)
    (h : IDS left right A B) (f : F) : B f = ports left right (fun v => !A v) f := by
  cases hb : B f
  · obtain ⟨v,hv,hi⟩ := h.2.2 f hb
    rcases hi with he|he <;> subst v <;> simp [ports,hv]
  · have h1 : A (left f) = false := by
      cases hl : A (left f)
      · rfl
      · exact False.elim (h.1 (left f) f hl hb (Or.inl rfl))
    have h2 : A (right f) = false := by
      cases hr : A (right f)
      · rfl
      · exact False.elim (h.1 (right f) f hr hb (Or.inr rfl))
    simp [ports,h1,h2]

theorem subdivision_no_isolated_of_ID (real : Realizes E left right)
    (A : V → Bool) (B : F → Bool) (h : IDS left right A B) :
    NoIsolated E (fun v => !A v) := by
  intro v hv
  have ha : A v = false := by cases he : A v <;> simp_all
  obtain ⟨f,hbf,hinc⟩ := h.2.1 v ha
  have hp := subdivision_ports_forced left right A B h f
  rw [hbf] at hp
  obtain ⟨hl,hr⟩ := Bool.and_eq_true_iff.mp hp.symm
  rcases hinc with hinc|hinc
  · exact ⟨right f,hr,(real v (right f)).mpr ⟨f,Or.inl ⟨hinc,rfl⟩⟩⟩
  · exact ⟨left f,hl,(real v (left f)).mpr ⟨f,Or.inr ⟨hinc,rfl⟩⟩⟩

theorem random_core_ID (complete : ∀ v, v ∈ vs)
    (sym : ∀ v w, E v w = E w v) (real : Realizes E left right) (R : V → Bool) :
    IDS left right (fun v => !core vs E R v) (ports left right (core vs E R)) :=
  subdivision_ID_of_no_isolated E left right real _ (core_no_isolated vs E complete sym R)

theorem random_core_port_exact (complete : ∀ v, v ∈ vs)
    (sym : ∀ v w, E v w = E w v) (real : Realizes E left right) (R : V → Bool) (f : F) :
    ports left right (core vs E R) f = (R (left f) && R (right f)) :=
  core_edge_exact vs E complete sym R _ _ ((real _ _).mpr ⟨f,Or.inl ⟨rfl,rfl⟩⟩)

-- Integer cross-multiplication of the exact rational probabilities.
-- At p=13/20 and minimum degree 2, the branch numerator is
-- 20^3 - 13*(20^2-7^2) = 3437; port numerator is 13^2*20.
theorem d2_exact_bound : 20^3 - 13*(20^2-7^2) = 3437 ∧
    13^2*20 ≤ 3437 ∧ 2*3437 < 20^3 := by decide

-- At p=79/125 and minimum degree 3, branch and port numerators
-- have common denominator 125^4. This yields a strict >5/2.
theorem d3_exact_bound : 125^4 - 79*(125^3-46^3) = 97533294 ∧
    79^2*125^2 ≤ 97533294 ∧ 5*97533294 < 2*125^4 := by decide

-- The C6 exception in the even-cycle factor construction: two rotation
-- orbits of masks for U, weighted 2 and 3 out of 5.
def c6mask (r v : Nat) (long : Bool) : Bool :=
  if long then (v+r)%3 != 2 else (v+r)%6 < 3

def c6marginal (v : Nat) : Nat :=
  ((List.range 6).filter (fun r => c6mask r v false)).length*2 +
  ((List.range 6).filter (fun r => c6mask r v true)).length*3

def c6joint (u v : Nat) : Nat :=
  ((List.range 6).filter (fun r => c6mask r u false && c6mask r v false)).length*2 +
  ((List.range 6).filter (fun r => c6mask r u true && c6mask r v true)).length*3

theorem c6_table : (List.range 6).all (fun v => c6marginal v == 18) = true ∧
    (List.range 6).all (fun u => (List.range 6).all (fun v =>
      if u%2 != v%2 then c6joint u v ≤ 12 else true)) = true ∧
    (List.range 6).all (fun r => (List.range 6).all (fun v =>
      (if c6mask r v false then c6mask r ((v+1)%6) false || c6mask r ((v+5)%6) false else true) &&
      (if c6mask r v true then c6mask r ((v+1)%6) true || c6mask r ((v+5)%6) true else true))) = true := by decide

#print axioms core_subset
#print axioms core_no_isolated
#print axioms core_edge_exact
#print axioms subdivision_ID_of_no_isolated
#print axioms subdivision_ports_forced
#print axioms subdivision_no_isolated_of_ID
#print axioms random_core_ID
#print axioms random_core_port_exact
#print axioms d2_exact_bound
#print axioms d3_exact_bound
#print axioms c6_table
end SubdivisionFIDOM41
