import ExchangeOneRepeatCore

open ExchangeOneRepeat
namespace ExchangeTwoRepeat

/-- A proof DAG node. Child indices must be strictly smaller. -/
structure Node where
  forced : List Row
  outcome : Nat
  moves : List Nat
  children : List Nat

def supported (nodes : Array Node) (i : Nat) (f : List Row) (r : Row) (j : Nat) : Bool :=
  j < i && (match nodes[j]? with
    | none => false
    | some n => n.forced.all (fun a => a == r || f.contains a))

def checkNode (s : State) (opts : List Outcome) (known : List Row)
    (nodes : Array Node) (i : Nat) (n : Node) : Bool :=
  match opts[n.outcome]? with
  | none => false
  | some (.hard fs) => n.moves.isEmpty && fs.all (fun r => n.forced.contains r)
  | some (.fix t budget) =>
    match run s (n.moves.map decode) with
    | none => false
    | some (u,rs) => n.moves.length <= budget && goal t u &&
      !(rs.any (fun r => n.forced.contains r)) &&
      (candidates known n.forced rs).all (fun r =>
        n.children.any (supported nodes i n.forced r))

structure DagProfile where
  rows : State
  opts : List Outcome
  known : List Row
  initial : List Row
  nodes : Array Node
  root : Nat

def check (p : DagProfile) : Bool :=
  (List.range p.nodes.size).all (fun i =>
    match p.nodes[i]? with
    | none => false
    | some n => checkNode p.rows p.opts p.known p.nodes i n) &&
  (match p.nodes[p.root]? with
   | none => false
   | some n => n.forced.all (fun r => p.initial.contains r))

theorem supported_sound (M : Packing) (nodes : Array Node) (i : Nat)
    (f : List Row) (r : Row) (j : Nat)
    (hf : ∀ a ∈ f, M.bad a = true) (hr : M.bad r = true)
    (hc : supported nodes i f r j = true) :
    j < i ∧ ∃ n, nodes[j]? = some n ∧ ∀ a ∈ n.forced, M.bad a = true := by
  unfold supported at hc
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
  refine ⟨hc.1, ?_⟩
  cases h : nodes[j]? with
  | none => simp [h] at hc
  | some n =>
    refine ⟨n, rfl, ?_⟩
    have ha : n.forced.all (fun a => a == r || f.contains a) = true := by simpa [h] using hc.2
    intro a hm
    have hb := List.all_eq_true.mp ha a hm
    simp only [Bool.or_eq_true, beq_iff_eq, List.contains_iff_mem] at hb
    rcases hb with h' | h'
    · rwa [h']
    · exact hf a h'

theorem node_sound (M : Packing) (p : DagProfile)
    (hk : ∀ r ∈ p.known, M.bad r = false)
    (hc : ∀ (i : Nat) (n : Node), p.nodes[i]? = some n →
      checkNode p.rows p.opts p.known p.nodes i n = true) :
    ∀ (i : Nat) (n : Node), p.nodes[i]? = some n → (∀ r ∈ n.forced, M.bad r = true) →
      ∃ o ∈ p.opts, Holds M p.rows o := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro n hn hf
    have h := hc i n hn
    unfold checkNode at h
    cases ho : p.opts[n.outcome]? with
    | none => simp [ho] at h
    | some o =>
      have hom : o ∈ p.opts := List.mem_of_getElem? ho
      cases o with
      | hard fs =>
        simp only [ho, Bool.and_eq_true] at h
        refine ⟨.hard fs, hom, ?_⟩
        intro r hr
        exact hf r (by simpa using List.all_eq_true.mp h.2 r hr)
      | fix t budget =>
        simp only [ho] at h
        cases hrun : run p.rows (n.moves.map decode) with
        | none => simp [hrun] at h
        | some z =>
          obtain ⟨u,rs⟩ := z
          simp only [hrun, Bool.and_eq_true, decide_eq_true_eq] at h
          obtain ⟨⟨⟨hlen,hgoal⟩,havoid⟩,hchildren⟩ := h
          by_cases hbad : ∃ r ∈ rs, M.bad r = true
          · obtain ⟨r,hr,hbr⟩ := hbad
            have hnk : r ∉ p.known := by
              intro hr'
              have := hk r hr'
              simp [hbr] at this
            have hav : ∀ q ∈ rs, q ∉ n.forced := by simpa using havoid
            have hnf : r ∉ n.forced := hav r hr
            have hcomp : n.forced.all (compatible r) = true := by
              apply List.all_eq_true.mpr
              intro a ha
              apply M.law r a hbr (hf a ha)
              intro he
              subst a
              exact hnf ha
            have hcan : r ∈ candidates p.known n.forced rs := by
              simp [candidates,hr,hnk,hnf,hcomp]
            obtain ⟨j,hj,hs⟩ := List.any_eq_true.mp (List.all_eq_true.mp hchildren r hcan)
            obtain ⟨hlt,m,hm,hfm⟩ := supported_sound M p.nodes i n.forced r j hf hbr hs
            exact ih j hlt m hm hfm
          · refine ⟨.fix t budget,hom,n.moves.map decode,u,rs,hrun,by simpa using hlen,hgoal,?_⟩
            intro r hr
            cases hb : M.bad r with
            | false => rfl
            | true => exact False.elim (hbad ⟨r,hr,hb⟩)

theorem profile_sound (M : Packing) (p : DagProfile) (h : check p = true)
    (hk : ∀ r ∈ p.known, M.bad r = false)
    (hf : ∀ r ∈ p.initial, M.bad r = true) : ∃ o ∈ p.opts, Holds M p.rows o := by
  unfold check at h
  simp only [Bool.and_eq_true] at h
  have hc : ∀ (i : Nat) (n : Node), p.nodes[i]? = some n →
      checkNode p.rows p.opts p.known p.nodes i n = true := by
    intro i n hn
    have hi : i < p.nodes.size := by
      by_cases hi : i < p.nodes.size
      · exact hi
      · have hge := Nat.le_of_not_lt hi
        simp [Array.getElem?_eq_none_iff.mpr hge] at hn
    have hh := List.all_eq_true.mp h.1 i (List.mem_range.mpr hi)
    simpa [hn] using hh
  cases hr : p.nodes[p.root]? with
  | none => simp [hr] at h
  | some n =>
    have ha : n.forced.all (fun r => p.initial.contains r) = true := by simpa [hr] using h.2
    apply node_sound M p hk hc p.root n hr
    intro r hm
    exact hf r (by simpa using List.all_eq_true.mp ha r hm)

/-- Construct an explicit profile from lists of actual label numbers and bitmask DAG nodes. -/
def profile (xs : List (List Nat)) (opts : List Outcome) (ks fs : List (List Nat))
    (nodes : Array Node) (root : Nat) : DagProfile :=
  ⟨xs.map mask, opts, ks.map mask, fs.map mask, nodes, root⟩

#print axioms profile_sound
end ExchangeTwoRepeat
