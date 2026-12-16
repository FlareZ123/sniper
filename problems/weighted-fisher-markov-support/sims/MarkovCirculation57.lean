import Std

namespace MarkovCirculation57

/-- Edge identifiers permit distinct parallel edges with the same endpoints. -/
abbrev Edge := Nat × Nat × Nat

def indicator (u v : Nat) : Int := if u = v then 1 else 0

def charge (e : Edge) (v : Nat) : Int := indicator e.2.1 v - indicator e.2.2 v

def net (es : List Edge) (v : Nat) : Int := (es.map (fun e => charge e v)).sum

/-- A directed walk, with explicit start, edge list, and end. -/
inductive Walk : Nat → List Edge → Nat → Prop where
  | nil (u) : Walk u [] u
  | cons (e : Edge) (es : List Edge) (v : Nat) :
      Walk e.2.2 es v → Walk e.2.1 (e :: es) v

/-- Incidence charges telescope, even for a walk with parallel edges. -/
theorem walk_net (u v : Nat) (es : List Edge) (h : Walk u es v) (k : Nat) :
    net es k = indicator u k - indicator v k := by
  induction h with
  | nil => simp [net]
  | cons e es v h ih =>
    simp [net, charge, List.sum_cons] at ih ⊢
    omega

/-- Every closed walk is a circulation. -/
theorem closed_net (u : Nat) (es : List Edge) (h : Walk u es u) (k : Nat) :
    net es k = 0 := by
  rw [walk_net u u es h k]
  omega

/-- Concatenation adds incidence charges. -/
theorem net_append (as bs : List Edge) (k : Nat) :
    net (as ++ bs) k = net as k + net bs k := by
  simp [net, List.map_append, List.sum_append]

/-- A finite collection of closed walks defines a balanced multiset. -/
theorem finite_circulation (ws : List (List Edge))
    (h : forall (es : List Edge), es ∈ ws → Exists (fun u => Walk u es u)) (k : Nat) :
    net ws.flatten k = 0 := by
  induction ws with
  | nil => simp [net]
  | cons es ws ih =>
    obtain ⟨u, hu⟩ := h es (by simp)
    have hrest : forall (es' : List Edge), es' ∈ ws → Exists (fun u => Walk u es' u) := by
      intro es' he
      exact h es' (by simp [he])
    have h0 := closed_net u es hu k
    have hr := ih hrest
    rw [List.flatten_cons, net_append, h0, hr]
    decide

/-- A listed edge belonging to at least one of the walks has positive multiplicity. -/
theorem positive_multiplicity (ws : List (List Edge)) (e : Edge)
    (h : Exists (fun es => es ∈ ws ∧ e ∈ es)) : 0 < ws.flatten.count e := by
  obtain ⟨es, hes, he⟩ := h
  have hm : e ∈ ws.flatten := List.mem_flatten.mpr ⟨es, hes, he⟩
  exact List.count_pos_iff.mpr hm

/-- Weighted incidence net obtained by grouping occurrences by edge identifier. -/
def weightedNet (base occ : List Edge) (k : Nat) : Int :=
    (base.map (fun e => (occ.count e : Int) * charge e k)).sum

/-- Inserting one occurrence adds its charge exactly once in a distinct edge list. -/
theorem weighted_cons (base occ : List Edge) (e : Edge) (k : Nat)
    (hnd : base.Nodup) :
    weightedNet base (e :: occ) k = weightedNet base occ k +
      (if e ∈ base then charge e k else 0) := by
  induction base with
  | nil => simp [weightedNet]
  | cons a as ih =>
    have hna := (List.nodup_cons.mp hnd).1
    have htail := (List.nodup_cons.mp hnd).2
    have hr := ih htail
    by_cases h : a = e
    · subst a
      simp [weightedNet, List.count_cons_self, hna, Int.add_mul] at hr ⊢
      omega
    · have h' : e ≠ a := Ne.symm h
      simp [weightedNet, List.count_cons, h'] at hr ⊢
      omega

/-- Grouping occurrences does not change the net when each is in the distinct base. -/
theorem net_group (base occ : List Edge) (k : Nat) (hnd : base.Nodup)
    (hs : forall (e : Edge), e ∈ occ → e ∈ base) :
    weightedNet base occ k = net occ k := by
  induction occ with
  | nil =>
    induction base with
    | nil => simp [weightedNet, net]
    | cons a as ih =>
      simp [weightedNet, net, List.count_nil] at ih ⊢
      exact ih (List.nodup_cons.mp hnd).2
  | cons e es ih =>
    have he := hs e (by simp)
    have hrest : forall (a : Edge), a ∈ es → a ∈ base := by
      intro a ha
      exact hs a (by simp [ha])
    rw [weighted_cons base es e k hnd, if_pos he, ih hrest]
    simp [net, List.sum_cons]
    omega

/-- Positive integral circulation multiplicities of any finite edge set covered by closed walks. -/
theorem positive_integral_circulation (base : List Edge) (ws : List (List Edge))
    (hnd : base.Nodup)
    (hclosed : forall (es : List Edge), es ∈ ws → Exists (fun u => Walk u es u))
    (hsub : forall (e : Edge), e ∈ ws.flatten → e ∈ base)
    (hcover : forall (e : Edge), e ∈ base → Exists (fun es => es ∈ ws ∧ e ∈ es)) :
    (forall (e : Edge), e ∈ base → 0 < ws.flatten.count e) ∧
      (forall k, weightedNet base ws.flatten k = 0) := by
  constructor
  · intro e he
    exact positive_multiplicity ws e (hcover e he)
  · intro k
    rw [net_group base ws.flatten k hnd hsub]
    exact finite_circulation ws hclosed k

/-- Elementary coefficient normalization on a split. -/
theorem replicate_coeff (m a : Rat) (hm : m ≠ 0) :
    m * (a / m) = a := by
  grind

#print axioms walk_net
#print axioms closed_net
#print axioms finite_circulation
#print axioms positive_multiplicity
#print axioms positive_integral_circulation
#print axioms replicate_coeff

end MarkovCirculation57
