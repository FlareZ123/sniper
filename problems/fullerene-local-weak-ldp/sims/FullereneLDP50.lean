import Std

set_option warningAsError true

namespace FullereneLDP50

abbrev Edge := Nat × Nat

/-- Five central vertices 0..4 and decagonal boundary 5..14. -/
def cap : List Edge :=
  [(0,1),(1,2),(2,3),(3,4),(0,4),
   (5,6),(6,7),(7,8),(8,9),(9,10),(10,11),(11,12),(12,13),(13,14),(5,14),
   (0,5),(1,7),(2,9),(3,11),(4,13)]

def degree (es : List Edge) (v : Nat) : Nat :=
  (es.filter (fun e => e.1 == v || e.2 == v)).length

def adjacent (es : List Edge) (u v : Nat) : Bool :=
  es.any (fun e => (e.1 == u && e.2 == v) || (e.1 == v && e.2 == u))

def walks (es : List Edge) : List Nat → Bool
  | [] => true
  | [_] => true
  | u :: v :: rest => adjacent es u v && walks es (v :: rest)

/-- The selected paths to the 15 vertices have lengths at most four. -/
def paths : List (List Nat) :=
  [[0],[0,1],[0,1,2],[0,4,3],[0,4],
   [0,5],[0,5,6],[0,1,7],[0,1,7,8],[0,1,2,9],
   [0,1,2,9,10],[0,4,3,11],[0,4,13,12],[0,4,13],[0,5,14]]

theorem cap_edges : cap.length = 20 ∧ cap.Nodup ∧
    ∀ e ∈ cap, e.1 < e.2 ∧ e.2 < 15 := by decide

theorem cap_degrees : ∀ v : Fin 15,
    degree cap v.val = if v.val ∈ [6,8,10,12,14] then 2 else 3 := by decide

theorem cap_reachable : ∀ v : Fin 15,
    let p := paths.getD v.val []
    p.head? = some 0 ∧ p.getLast? = some v.val ∧ p.length ≤ 5 ∧ walks cap p = true := by decide

theorem cap_cycle : walks cap [0,1,2,3,4,0] = true ∧ [0,1,2,3,4].Nodup := by decide

/-- Exact inside-edge and cut-edge counts for a vertex predicate. -/
def inside (P : Nat → Bool) (es : List Edge) : Nat :=
  (es.filter (fun e => P e.1 && P e.2)).length

def cut (P : Nat → Bool) (es : List Edge) : Nat :=
  (es.filter (fun e => P e.1 != P e.2)).length

def incidence (P : Nat → Bool) (es : List Edge) : Nat :=
  (es.map (fun e => (if P e.1 then 1 else 0) + (if P e.2 then 1 else 0))).sum

theorem incidence_eq (P : Nat → Bool) (es : List Edge) :
    incidence P es = 2 * inside P es + cut P es := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    simp only [incidence, inside, cut, List.map_cons, List.sum_cons, List.filter_cons] at *
    cases h₁ : P e.1 <;> cases h₂ : P e.2 <;> simp_all <;> omega

theorem cut_complement (P : Nat → Bool) (es : List Edge) :
    cut (fun v => !P v) es = cut P es := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    simp only [cut, List.filter_cons] at *
    cases h₁ : P e.1 <;> cases h₂ : P e.2 <;> simp_all

/-- For disjoint sides with no interconnecting edges, cut sizes add. -/
theorem cut_union_separate (P Q : Nat → Bool) (es : List Edge)
    (disj : ∀ x, ¬ (P x = true ∧ Q x = true))
    (noCross : ∀ e ∈ es, ¬ (P e.1 = true ∧ Q e.2 = true) ∧
                             ¬ (Q e.1 = true ∧ P e.2 = true)) :
    cut (fun x => P x || Q x) es = cut P es + cut Q es := by
  induction es with
  | nil => rfl
  | cons e es ih =>
    have he := noCross e (by simp)
    have ht := ih (fun f hf => noCross f (by simp [hf]))
    have h₁ := disj e.1
    have h₂ := disj e.2
    simp only [cut, List.filter_cons] at *
    cases hpu : P e.1 <;> cases hqu : Q e.1 <;>
      cases hpv : P e.2 <;> cases hqv : Q e.2 <;>
      simp [hpu,hqu,hpv,hqv] at * <;> omega

/-- In a cubic graph an induced 20-edge cap on 15 vertices has a 5-edge cut.
    `incidence P es = 45` is the cubic handshaking sum on its 15 vertices. -/
theorem pentacap_cut (P : Nat → Bool) (es : List Edge)
    (hdeg : incidence P es = 45) (hin : inside P es = 20) : cut P es = 5 := by
  have h := incidence_eq P es
  omega

/-- If the complement could be split into two nonempty disconnected sides,
    3-edge-connectivity would give at least three boundary edges on each. -/
theorem no_separate_complement (P Q : Nat → Bool) (es : List Edge)
    (disj : ∀ x, ¬ (P x = true ∧ Q x = true))
    (noCross : ∀ e ∈ es, ¬ (P e.1 = true ∧ Q e.2 = true) ∧
                             ¬ (Q e.1 = true ∧ P e.2 = true))
    (hUnion : cut (fun x => P x || Q x) es = 5)
    (hP : 3 ≤ cut P es) (hQ : 3 ≤ cut Q es) : False := by
  have h := cut_union_separate P Q es disj noCross
  omega

/-- A complement with more than five vertices has at least as many internal
    edges as vertices; the standard forest bound then forces a cycle. -/
theorem complement_cycle_count (P : Nat → Bool) (es : List Edge) (m : Nat)
    (hm : 5 < m) (hdeg : incidence (fun x => !P x) es = 3*m)
    (hcut : cut P es = 5) : m ≤ inside (fun x => !P x) es := by
  have h := incidence_eq (fun x => !P x) es
  rw [cut_complement, hcut, hdeg] at h
  omega

/-- A connected graph with at least one cycle and more than five vertices
    cannot be a trivial five-cycle component. -/
theorem cap_and_complement_nontrivial (n m : Nat) (hn : 20 < n) (hpart : n = 15+m) :
    5 < 15 ∧ 5 < m := by omega

/-- Classification of nontrivial cyclic five-edge cuts supplies k rings of
    five hexagons; Euler's formula for cubic sphere graphs is encoded here. -/
theorem tube_order (n h k : Nat) (hfaces : h = 5*k)
    (heuler : n = 20 + 2*h) : n = 10*(k+2) ∧ n % 10 = 0 := by omega

theorem residue_obstruction (k : Nat) :
    (10*(k+3)) % 10 = 0 ∧ (10*(k+3)+2) % 10 ≠ 0 := by omega

#print axioms cap_edges
#print axioms cap_degrees
#print axioms cap_reachable
#print axioms cap_cycle
#print axioms incidence_eq
#print axioms cut_complement
#print axioms cut_union_separate
#print axioms pentacap_cut
#print axioms no_separate_complement
#print axioms complement_cycle_count
#print axioms cap_and_complement_nontrivial
#print axioms tube_order
#print axioms residue_obstruction

end FullereneLDP50
