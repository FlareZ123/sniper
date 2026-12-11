import Std

/- Independent finite certificate for Caro--Patkos--Tuza--Vizer Problem 42.
   Vertices are 0,...,7; a set is represented by its 8-bit natural mask.
   No native_decide, external solver, or imported project theorem. -/
namespace Exclusive42Agent33

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def vs := List.range 8
def bit (v : Nat) : Nat := 2 ^ v
def edge (u v : Nat) : Nat := bit u ||| bit v
def triple (u v w : Nat) : Nat := edge u v ||| bit w
def edges : List Nat := vs.flatMap fun u => (vs.filter (u < ·)).map (edge u)
def triples : List Nat := vs.flatMap fun u => (vs.filter (u < ·)).flatMap fun v =>
  (vs.filter (v < ·)).map (triple u v)
def subset (e t : Nat) : Bool := e &&& t == e
def disjoint (e t : Nat) : Bool := e &&& t == 0
def bad (e g t : Nat) : Bool := subset e t && disjoint g t

def badList (e g : Nat) : List Nat := triples.filter (bad e g)
def forced (A : List Nat) (e : Nat) : List Nat :=
  triples.filter fun t => subset e t && ((A.filter (fun a => subset a t)).length == 1)
def options (A : List Nat) (e : Nat) : List Nat :=
  A.filter fun g => disjoint e g && (forced A e).all (bad e g)

def separate (xs ys : List Nat) : Bool := xs.all fun t => !ys.contains t

def search (A : List Nat) : List Nat → List Nat → Bool
  | [], _ => true
  | e :: es, used => (options A e).any fun g =>
      separate (badList e g) used && search A es (badList e g ++ used)

/-- The semantics of an actual map, expressed on the literal triples. -/
def Closed (A : List Nat) (f : Nat → Nat) : Prop :=
  ∀ e ∈ A, f e ∈ A ∧ disjoint e (f e) = true

def Saturated (A : List Nat) (f : Nat → Nat) : Prop :=
  ∀ t ∈ triples, ∃ e ∈ A, bad e (f e) t = true

def Avoids (A : List Nat) (f : Nat → Nat) : Prop :=
  ∀ t ∈ triples, ∀ e ∈ A, ∀ a ∈ A, e ≠ a →
    bad e (f e) t = true → bad a (f a) t = false

-- A list of length one cannot contain two different elements.
private theorem singleton_unique {xs : List Nat} (h : xs.length = 1)
    {a b : Nat} (ha : a ∈ xs) (hb : b ∈ xs) : a = b := by
  cases xs with
  | nil => simp at h
  | cons x xs =>
    cases xs with
    | nil => simp at ha hb; exact ha.trans hb.symm
    | cons y ys => simp at h

private theorem option_complete {A : List Nat} {f : Nat → Nat}
    (hc : Closed A f) (hs : Saturated A f) {e : Nat} (he : e ∈ A) :
    f e ∈ options A e := by
  obtain ⟨hg, hd⟩ := hc e he
  simp only [options, List.mem_filter, Bool.and_eq_true, hg, hd, true_and]
  apply List.all_eq_true.mpr
  intro t ht
  simp only [forced, List.mem_filter, Bool.and_eq_true, beq_iff_eq] at ht
  obtain ⟨a, ha, hab⟩ := hs t ht.1
  have haSub : subset a t = true := by
    simpa [bad] using (Bool.and_eq_true_iff.mp hab).1
  have haFilt : a ∈ A.filter (fun a => subset a t) := List.mem_filter.mpr ⟨ha, haSub⟩
  have heFilt : e ∈ A.filter (fun a => subset a t) := List.mem_filter.mpr ⟨he, ht.2.1⟩
  have eq := singleton_unique ht.2.2 haFilt heFilt
  simpa [eq] using hab

private theorem sep_true {xs ys : List Nat}
    (h : ∀ t ∈ xs, t ∉ ys) : separate xs ys = true := by
  simp only [separate, List.all_eq_true, Bool.not_eq_true', List.contains_eq_mem]
  intro t ht
  exact decide_eq_false (h t ht)

/-- Every closed avoiding saturated map produces a successful branch.
    'used' is any previous set of bad triples; the premise records that no
    remaining row meets it.  The proof is by structural induction, not a
    finite enumeration of functions. -/
private theorem search_complete {A : List Nat} {f : Nat → Nat}
    (hc : Closed A f) (hs : Saturated A f) (ha : Avoids A f)
    (es used : List Nat) (hn : es.Nodup) (hsub : ∀ e ∈ es, e ∈ A)
    (hused : ∀ e ∈ es, ∀ t ∈ badList e (f e), t ∉ used) :
    search A es used = true := by
  induction es generalizing used with
  | nil => rfl
  | cons e es ih =>
    have he : e ∈ A := hsub e (by simp)
    have hg : f e ∈ options A e := option_complete hc hs he
    rw [search, List.any_eq_true]
    refine ⟨f e, hg, Bool.and_eq_true_iff.mpr ⟨?_, ?_⟩⟩
    · exact sep_true (hused e (by simp))
    · have htail := List.nodup_cons.mp hn
      apply ih (badList e (f e) ++ used) htail.2
      · intro a haMem; exact hsub a (by simp [haMem])
      · intro a haMem t ht htUsed
        rcases List.mem_append.mp htUsed with hbad | hprev
        · have hab := (List.mem_filter.mp ht).2
          have heb := (List.mem_filter.mp hbad).2
          have hneq : e ≠ a := fun h => htail.1 (h ▸ haMem)
          have contra := ha t (List.mem_filter.mp ht).1 e he a (hsub a (by simp [haMem])) hneq heb
          rw [hab] at contra
          contradiction
        · exact hused a (by simp [haMem]) t ht hprev

-- Literal normal forms: 5+3, matching cross edges, incident cross edges.
def clique (l : List Nat) : List Nat := l.flatMap fun u =>
  (l.filter (u < ·)).map (edge u)
def shape1 := clique [0,1,2,3,4] ++ clique [5,6,7] ++ [edge 0 5]
def shape2 := clique [0,1,2,3] ++ clique [4,5,6,7] ++ [edge 0 4,edge 1 5]
def shape3 := clique [0,1,2,3] ++ clique [4,5,6,7] ++ [edge 0 4,edge 0 5]
-- Fixed search orders (numeric vertex masks), checked to be distinct
-- members of the host.  Correctness is independent of the order.
def order1 : List Nat := [96,160,192,3,5,9,17,6,10,18,12,20,24,33]
def order2 : List Nat := [5,9,6,10,12,80,144,96,160,192,3,48,17,34]
def order3 : List Nat := [6,10,12,48,192,3,5,9,80,144,96,160,17,33]

def shapeReject (A : List Nat) : Prop :=
  ∀ f : Nat → Nat, Closed A f → Saturated A f → Avoids A f → False

private theorem reject_of_check (A es : List Nat) (hn : es.Nodup)
    (hsub : ∀ e ∈ es, e ∈ A) (hf : search A es [] = false) : shapeReject A := by
  intro f hc hs ha
  have hh := search_complete hc hs ha es [] hn hsub (by simp)
  rw [hf] at hh
  contradiction

-- Membership and distinctness of the sorted source lists are checked directly.
private theorem sorted_sub (A es : List Nat) (h : es.all (fun e => A.contains e) = true) :
    ∀ e ∈ es, e ∈ A := by
  intro e he
  have hh := List.all_eq_true.mp h e he
  simpa using hh

theorem shape1_rejected : shapeReject shape1 :=
  reject_of_check shape1 order1 (by decide) (sorted_sub shape1 order1 (by decide)) (by decide)
theorem shape2_rejected : shapeReject shape2 :=
  reject_of_check shape2 order2 (by decide) (sorted_sub shape2 order2 (by decide)) (by decide)
theorem shape3_rejected : shapeReject shape3 :=
  reject_of_check shape3 order3 (by decide) (sorted_sub shape3 order3 (by decide)) (by decide)

-- Independent total-map witness.  An unlisted source is sent to itself.
def witnessPairs : List (Nat × Nat) :=
  [(edge 0 1,edge 2 3),(edge 0 2,edge 1 3),(edge 0 3,edge 2 7),
   (edge 1 2,edge 3 5),(edge 1 3,edge 0 2),(edge 2 3,edge 5 7),
   (edge 2 5,edge 0 7),(edge 3 7,edge 1 4),(edge 4 5,edge 2 7),
   (edge 4 6,edge 5 7),(edge 4 7,edge 5 6),(edge 5 6,edge 2 4),
   (edge 5 7,edge 3 6),(edge 6 7,edge 3 5)]
def wf (e : Nat) : Nat := ((witnessPairs.find? (fun p => p.1 == e)).map Prod.snd).getD e

theorem literal_edges_triples : edges.length = 28 ∧ triples.length = 56 ∧ edges.Nodup ∧ triples.Nodup := by decide
theorem witness_total : edges.all (fun e => edges.contains (wf e)) = true := by decide
theorem witness_active : (edges.filter (fun e => disjoint e (wf e))).length = 14 := by decide
theorem witness_saturates : triples.all (fun t => (edges.filter (fun e => bad e (wf e) t)).length == 1) = true := by decide

-- Literal 12-edge closed lower witness in the frozen manuscript.
def sPairs : List (Nat × Nat) :=
  [(edge 0 1,edge 2 3),(edge 0 2,edge 3 6),(edge 0 3,edge 1 4),
   (edge 0 4,edge 1 2),(edge 1 2,edge 0 4),(edge 1 3,edge 2 6),
   (edge 1 4,edge 0 3),(edge 2 3,edge 0 1),(edge 2 6,edge 1 3),
   (edge 3 6,edge 0 2),(edge 5 6,edge 2 3),(edge 5 7,edge 2 6)]
def sHost : List Nat := sPairs.map Prod.fst
def sf (e : Nat) : Nat := ((sPairs.find? (fun p => p.1 == e)).map Prod.snd).getD e

theorem closed_witness : sHost.length = 12 ∧ sHost.Nodup ∧
    sHost.all (fun e => edges.contains e && sHost.contains (sf e) && disjoint e (sf e)) = true ∧
    triples.all (fun t => (sHost.filter (fun e => bad e (sf e) t)).length ≤ 1) = true := by decide
#print axioms closed_witness

-- All 28 x 28 source/image choices are checked with the literal sets.
def Active (A : List Nat) (f : Nat → Nat) : Prop :=
  ∀ e ∈ A, e ∈ edges ∧ f e ∈ edges ∧ disjoint e (f e) = true

def rowFourCheck : Bool := edges.all fun e => edges.all fun g =>
  !disjoint e g || ((badList e g).length == 4)

theorem row_four (e g : Nat) (he : e ∈ edges) (hg : g ∈ edges)
    (hd : disjoint e g = true) : (badList e g).length = 4 := by
  have h : rowFourCheck = true := by decide
  have hh := List.all_eq_true.mp (show rowFourCheck = true from h) e he
  have hhh := List.all_eq_true.mp hh g hg
  simpa [hd] using hhh

def marks (A : List Nat) (f : Nat → Nat) : List Nat :=
  A.flatMap fun e => badList e (f e)

private theorem marks_sub {A : List Nat} {f : Nat → Nat} : marks A f ⊆ triples := by
  intro t ht
  obtain ⟨e, _, he⟩ := List.mem_flatMap.mp ht
  exact (List.mem_filter.mp he).1

private theorem marks_length {A : List Nat} {f : Nat → Nat} (h : Active A f) :
    (marks A f).length = 4 * A.length := by
  induction A with
  | nil => rfl
  | cons e es ih =>
    have he := h e (by simp)
    have hh := row_four e (f e) he.1 he.2.1 he.2.2
    have hs : Active es f := fun a ha => h a (by simp [ha])
    simp only [marks, List.flatMap_cons, List.length_append, List.length_cons]
    rw [hh, show (es.flatMap fun e => badList e (f e)).length = 4 * es.length from ih hs]
    omega

private theorem marks_nodup {A : List Nat} {f : Nat → Nat} (hn : A.Nodup)
    (h : Avoids A f) : (marks A f).Nodup := by
  induction A with
  | nil => simp [marks]
  | cons e es ih =>
    have hn' := List.nodup_cons.mp hn
    have htail : Avoids es f := by
      intro t ht a ha b hb hab badA
      exact h t ht a (by simp [ha]) b (by simp [hb]) hab badA
    rw [marks, List.flatMap_cons, List.nodup_append]
    refine ⟨List.Nodup.sublist (List.filter_sublist) literal_edges_triples.2.2.2, ih hn'.2 htail, ?_⟩
    intro t ht u hu eq
    subst u
    obtain ⟨a, ha, hab⟩ := List.mem_flatMap.mp hu
    have hneq : e ≠ a := fun eq => hn'.1 (eq ▸ ha)
    have hh := h t (List.mem_filter.mp ht).1 e (by simp) a (by simp [ha]) hneq (List.mem_filter.mp ht).2
    rw [(List.mem_filter.mp hab).2] at hh
    contradiction

/-- Universal upper bound for the literal model, without a closed-image assumption. -/
theorem active_upper {A : List Nat} {f : Nat → Nat}
    (hn : A.Nodup) (hactive : Active A f) (havoid : Avoids A f) : A.length ≤ 14 := by
  have h := (marks_nodup hn havoid).length_le_of_subset marks_sub
  rw [marks_length hactive, literal_edges_triples.2.1] at h
  omega

/-- Equality in the upper bound implies every literal triple has a mark. -/
theorem equality_saturated {A : List Nat} {f : Nat → Nat}
    (hn : A.Nodup) (hactive : Active A f) (havoid : Avoids A f)
    (heq : A.length = 14) : Saturated A f := by
  intro t ht
  apply Classical.byContradiction
  intro hnone
  have hnot : t ∉ marks A f := by
    intro hm
    obtain ⟨e, he, hb⟩ := List.mem_flatMap.mp hm
    exact hnone ⟨e, he, (List.mem_filter.mp hb).2⟩
  have sub : marks A f ⊆ triples.filter (· != t) := by
    intro u hu
    refine List.mem_filter.mpr ⟨marks_sub hu, ?_⟩
    simp only [bne_iff_ne]
    exact fun eq => hnot (eq ▸ hu)
  have hl := (marks_nodup hn havoid).length_le_of_subset sub
  have hlen : (triples.filter (· != t)).length = 55 := by
    rw [← literal_edges_triples.2.2.2.erase_eq_filter t, List.length_erase]
    simp [ht, literal_edges_triples.2.1]
  rw [marks_length hactive, heq, hlen] at hl
  omega

-- The named shapes reject every actual avoiding closed map, without asking
-- for saturation as an extra hypothesis.  Normalization of arbitrary hosts
-- to these three shapes is the short graph-theoretic proof in the review.
private theorem normalized_reject {A : List Nat} {f : Nat → Nat}
    (hn : A.Nodup) (hsub : A ⊆ edges) (hlen : A.length = 14)
    (hr : shapeReject A) (hc : Closed A f) (ha : Avoids A f) : False := by
  have hactive : Active A f := fun e he => ⟨hsub he, hsub (hc e he).1, (hc e he).2⟩
  exact hr f hc (equality_saturated hn hactive ha hlen) ha

private theorem host_sub (A : List Nat) (h : A.all (fun e => edges.contains e) = true) : A ⊆ edges := by
  intro e he
  exact List.contains_iff_mem.mp (List.all_eq_true.mp h e he)

theorem no_closed_shape1 (f : Nat → Nat) : Closed shape1 f → Avoids shape1 f → False :=
  normalized_reject (by decide) (host_sub shape1 (by decide)) (by decide) shape1_rejected
theorem no_closed_shape2 (f : Nat → Nat) : Closed shape2 f → Avoids shape2 f → False :=
  normalized_reject (by decide) (host_sub shape2 (by decide)) (by decide) shape2_rejected
theorem no_closed_shape3 (f : Nat → Nat) : Closed shape3 f → Avoids shape3 f → False :=
  normalized_reject (by decide) (host_sub shape3 (by decide)) (by decide) shape3_rejected

#print axioms row_four
#print axioms active_upper
#print axioms equality_saturated
#print axioms no_closed_shape1
#print axioms no_closed_shape2
#print axioms no_closed_shape3
#print axioms shape1_rejected
#print axioms shape2_rejected
#print axioms shape3_rejected
#print axioms literal_edges_triples
#print axioms witness_total
#print axioms witness_active
#print axioms witness_saturates
end Exclusive42Agent33
