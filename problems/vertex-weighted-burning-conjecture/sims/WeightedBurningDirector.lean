import Std

/-! Exact finite certificate for the uniformly weighted 20-vertex counterexample
to Abdoli Masinan et al., arXiv:2612.02839v1, Conjecture 3.3.
All rounds are one-based; slot i has source time i.val+1.
An arbitrary vertex in each slot relaxes the inactive-source condition,
so nonexistence of such a cover excludes every legal burning schedule.
-/
namespace WeightedBurningDirector

abbrev V := Fin 20

-- Vertices 5*j are the four core path vertices. The arms are
-- 5*j--5*j+1--5*j+2 and 5*j--5*j+3--5*j+4.
def edge (a b : V) : Bool :=
  let x := a.val
  let y := b.val
  let u := min x y
  let v := max x y
  ((u % 5 == 0) && (v == u+5 || v == u+1 || v == u+3)) ||
  (((u % 5 == 1) || (u % 5 == 3)) && (v == u+1))

inductive Walk : Nat → V → V → Prop where
  | nil (x : V) : Walk 0 x x
  | cons {d : Nat} {x y z : V} :
      edge x y = true → Walk d y z → Walk (d+1) x z

def Cover (B : Nat) (s : Fin B → V) : Prop :=
  ∀ v : V, ∃ i : Fin B, ∃ d : Nat,
    Walk d (s i) v ∧ i.val + 1 + 5*d ≤ B

theorem edge_symm : ∀ a b : V, edge a b = edge b a := by decide
theorem edge_irrefl : ∀ a : V, edge a a = false := by decide

theorem walk_append {d e : Nat} {a b c : V}
    (p : Walk d a b) (q : Walk e b c) : Walk (e+d) a c := by
  induction p with
  | nil x => simpa using q
  | cons h p ih => simpa [Nat.add_assoc] using Walk.cons h (ih q)

theorem walk_reverse {d : Nat} {a b : V}
    (p : Walk d a b) : Walk d b a := by
  induction p with
  | nil x => exact Walk.nil x
  | @cons d x y z h p ih =>
    have h' : edge y x = true := (edge_symm y x).trans h
    have q : Walk 1 y x := Walk.cons h' (Walk.nil x)
    simpa [Nat.add_comm] using walk_append ih q

def parent (v : V) : V :=
  ⟨if v.val % 5 == 0 then v.val-5
   else if v.val % 5 == 1 || v.val % 5 == 3 then v.val - v.val % 5
   else v.val-1, by
    split <;> try omega
    split <;> omega⟩

theorem parent_lt : ∀ v : V, v ≠ 0 → (parent v).val < v.val := by decide
theorem parent_edge : ∀ v : V, v ≠ 0 → edge v (parent v) = true := by decide

theorem to_root (v : V) : ∃ d, Walk d v 0 := by
  if h : v = 0 then
    subst v
    exact ⟨0, Walk.nil 0⟩
  else
    obtain ⟨d,p⟩ := to_root (parent v)
    exact ⟨d+1, Walk.cons (parent_edge v h) p⟩
termination_by v.val
decreasing_by exact parent_lt v h

theorem connected (x y : V) : ∃ d, Walk d x y := by
  obtain ⟨d,p⟩ := to_root x
  obtain ⟨e,q⟩ := to_root y
  exact ⟨e+d, walk_append p (walk_reverse q)⟩

def U : List V := [1,2,3,4,6,7,8,9,11,12,13,14,16,17,18,19]

def ball0 (c : V) : List V := U.filter (fun v => v == c)
def ball1 (c : V) : List V := U.filter (fun v => v == c || edge c v)

theorem U_nodup : U.Nodup := by decide
theorem U_length : U.length = 16 := by decide
theorem ball0_capacity : ∀ c : V, (ball0 c).length ≤ 1 := by decide
theorem ball1_capacity : ∀ c : V, (ball1 c).length ≤ 2 := by decide

def slots10 : List (Fin 10) := [0,1,2,3,4,5,6,7,8,9]
def bucket (s : Fin 10 → V) (i : Fin 10) : List V :=
  if i.val < 5 then ball1 (s i) else ball0 (s i)

theorem all_slots (i : Fin 10) : i ∈ slots10 := by
  have h : ∀ j : Fin 10, j ∈ slots10 := by decide
  exact h i

theorem first_capacity (s : Fin 10 → V) (i : Fin 10) (hi : i.val < 5) :
    (bucket s i).length ≤ 2 := by
  simpa [bucket, hi] using ball1_capacity (s i)

theorem last_capacity (s : Fin 10 → V) (i : Fin 10) (hi : 5 ≤ i.val) :
    (bucket s i).length ≤ 1 := by
  have h : ¬ i.val < 5 := by omega
  simpa [bucket, h] using ball0_capacity (s i)

theorem total_capacity (s : Fin 10 → V) :
    (slots10.flatMap (bucket s)).length ≤ 15 := by
  have h0 := first_capacity s 0 (by decide)
  have h1 := first_capacity s 1 (by decide)
  have h2 := first_capacity s 2 (by decide)
  have h3 := first_capacity s 3 (by decide)
  have h4 := first_capacity s 4 (by decide)
  have h5 := last_capacity s 5 (by decide)
  have h6 := last_capacity s 6 (by decide)
  have h7 := last_capacity s 7 (by decide)
  have h8 := last_capacity s 8 (by decide)
  have h9 := last_capacity s 9 (by decide)
  simp only [slots10, List.flatMap_cons, List.flatMap_nil, List.length_append, List.length_nil]
  omega

theorem walk_zero {a b : V} (p : Walk 0 a b) : a = b := by
  cases p
  rfl

theorem walk_one {a b : V} (p : Walk 1 a b) : edge a b = true := by
  cases p with
  | cons h q =>
    have eq := walk_zero q
    subst_vars
    exact h

theorem no_cover10 (s : Fin 10 → V) : ¬ Cover 10 s := by
  intro h
  have sub : U ⊆ slots10.flatMap (bucket s) := by
    intro v hv
    obtain ⟨i,d,p,ht⟩ := h v
    apply List.mem_flatMap.mpr
    refine ⟨i, all_slots i, ?_⟩
    by_cases hi : i.val < 5
    · have hd : d ≤ 1 := by omega
      simp only [bucket, ite_eq_left hi, ball1, List.mem_filter]
      refine ⟨hv, ?_⟩
      rcases (show d = 0 ∨ d = 1 by omega) with h0 | h1
      · subst d
        have eq := walk_zero p
        simp [eq]
      · subst d
        simp [walk_one p]
    · have hd : d = 0 := by omega
      subst d
      have eq := walk_zero p
      simp [bucket, hi, ball0, eq, hv]
  have hlen := U_nodup.length_le_of_subset sub
  have hcap := total_capacity s
  rw [U_length] at hlen
  omega

theorem no_cover_le10 (B : Nat) (hB : B ≤ 10) :
    ¬ ∃ s : Fin B → V, Cover B s := by
  rintro ⟨s,h⟩
  let t : Fin 10 → V := fun i =>
    if h : i.val < B then s ⟨i.val,h⟩ else 0
  apply no_cover10 t
  intro v
  obtain ⟨i,d,p,ht⟩ := h v
  let j : Fin 10 := ⟨i.val, by omega⟩
  refine ⟨j,d,?_,?_⟩
  · have eq : t j = s i := by
      simp [t,j,i.isLt]
    rw [eq]
    exact p
  · dsimp [j]
    omega

-- One explicit budget-11 cover, allowing dummy sources in unused slots.
def centers11 (i : Fin 11) : V :=
  [5,16,18,0,0,0,2,4,12,14,0][i.val]!

def cover11_test (v : V) : Prop :=
  ∃ i : Fin 11,
    (i.val+1 ≤ 11 ∧ centers11 i = v) ∨
    (i.val+6 ≤ 11 ∧ edge (centers11 i) v = true) ∨
    (i.val+11 ≤ 11 ∧ ∃ m : V,
       edge (centers11 i) m = true ∧ edge m v = true)

theorem all_cover11_test : ∀ v : V, cover11_test v := by
  unfold cover11_test
  decide

theorem cover11 : Cover 11 centers11 := by
  intro v
  obtain ⟨i, h⟩ := all_cover11_test v
  rcases h with ⟨ht,eq⟩ | ⟨ht,he⟩ | ⟨ht,m,h1,h2⟩
  · exact ⟨i,0,eq ▸ Walk.nil (centers11 i),by omega⟩
  · exact ⟨i,1,Walk.cons he (Walk.nil v),by omega⟩
  · exact ⟨i,2,Walk.cons h1 (Walk.cons h2 (Walk.nil v)),by omega⟩

-- The graph is simple, undirected, connected, and has exactly 20 vertices;
-- 10²=20*5 so the ceiling and floor of the conjectured square root agree.
theorem exact_counterexample :
    (∀ x y : V, edge x y = edge y x) ∧
    (∀ x : V, edge x x = false) ∧
    (∀ x y : V, ∃ d, Walk d x y) ∧
    (10*10 = 20*5) ∧
    (∀ B : Nat, B ≤ 10 → ¬ ∃ s : Fin B → V, Cover B s) ∧
    (∃ s : Fin 11 → V, Cover 11 s) :=
  ⟨edge_symm,edge_irrefl,connected,by decide,no_cover_le10,⟨centers11,cover11⟩⟩

#print axioms exact_counterexample


-- Optional sources: one source per round or none. Persistence is explicit.
-- Allowing a transmission from a vertex at any later active time is harmless
-- for deadline reachability: every such derivation traces to a timed walk.
inductive Active {B : Nat} (s : Fin B → Option V) : Nat → V → Prop where
  | ignite (i : Fin B) (v : V) :
      s i = some v → Active s (i.val+1) v
  | transmit {t : Nat} {v u : V} :
      Active s t v → edge v u = true → Active s (t+5) u
  | wait {t : Nat} {v : V} : Active s t v → Active s (t+1) v

theorem activation_trace {B t : Nat} {s : Fin B → Option V} {v : V}
    (a : Active s t v) :
    ∃ i : Fin B, ∃ d : Nat, ∃ c : V,
      s i = some c ∧ Walk d c v ∧ i.val+1+5*d ≤ t := by
  induction a with
  | ignite i v h =>
    exact ⟨i,0,v,h,Walk.nil v,by omega⟩
  | @transmit t v u a h ih =>
    obtain ⟨i,d,c,hs,p,ht⟩ := ih
    have q : Walk 1 v u := Walk.cons h (Walk.nil u)
    exact ⟨i,1+d,c,hs,walk_append p q,by omega⟩
  | wait a ih =>
    obtain ⟨i,d,c,hs,p,ht⟩ := ih
    exact ⟨i,d,c,hs,p,by omega⟩

theorem activate_walk {B d : Nat} {s : Fin B → Option V} {a b : V}
    (p : Walk d a b) {t : Nat} (h : Active s t a) :
    Active s (t+5*d) b := by
  induction p generalizing t with
  | nil x => simpa using h
  | @cons d x y z he q ih =>
    have h' := ih (Active.transmit h he)
    have eq : t+5+5*d = t+5*(d+1) := by omega
    rw [eq] at h'
    exact h'

theorem active_later {B t u : Nat} {s : Fin B → Option V} {v : V}
    (a : Active s t v) (h : t ≤ u) : Active s u v := by
  have hh : ∀ k : Nat, Active s (t+k) v := by
    intro k
    induction k with
    | zero => simpa using a
    | succ k ih => simpa [Nat.add_assoc] using Active.wait ih
  have eq : t+(u-t) = u := by omega
  rw [← eq]
  exact hh (u-t)

theorem no_activation_le10 (B : Nat) (hB : B ≤ 10) :
    ¬ ∃ s : Fin B → Option V, ∀ v : V, Active s B v := by
  rintro ⟨s,h⟩
  apply no_cover_le10 B hB
  refine ⟨fun i => (s i).getD 0, ?_⟩
  intro v
  obtain ⟨i,d,c,hs,p,ht⟩ := activation_trace (h v)
  exact ⟨i,d,by simpa [hs] using p,ht⟩

def sources11 (i : Fin 11) : Option V :=
  [some 5,some 16,some 18,none,none,none,some 2,some 4,
   some 12,some 14,none][i.val]!

def sourceCoverTest (v : V) : Prop :=
  ∃ i : Fin 11, ∃ c : V, sources11 i = some c ∧
    ((i.val+1 ≤ 11 ∧ c = v) ∨
     (i.val+6 ≤ 11 ∧ edge c v = true) ∨
     (i.val+11 ≤ 11 ∧ ∃ m : V,
        edge c m = true ∧ edge m v = true))

theorem all_sourceCoverTest : ∀ v : V, sourceCoverTest v := by
  unfold sourceCoverTest
  decide

theorem all_active11 (v : V) : Active sources11 11 v := by
  obtain ⟨i,c,hs,h⟩ := all_sourceCoverTest v
  have a := Active.ignite i c hs
  rcases h with ⟨ht,eq⟩ | ⟨ht,he⟩ | ⟨ht,m,h1,h2⟩
  · subst v
    exact active_later a ht
  · exact active_later (Active.transmit a he) (by omega)
  · exact active_later (Active.transmit (Active.transmit a h1) h2) (by omega)

-- No proposed direct source is reachable from a strictly earlier source
-- even by the round in which it is proposed. This is stronger than
-- requiring it to have been inactive before that round.
def Legal (s : Fin 11 → Option V) : Prop :=
  ∀ (i j : Fin 11) (c c' : V) (d : Nat),
    j.val < i.val → s i = some c → s j = some c' →
    Walk d c' c → ¬ j.val+1+5*d ≤ i.val+1

theorem source_index : ∀ (i : Fin 11) (c : V),
    sources11 i = some c → i.val ≤ 9 := by decide

theorem zero_one_nonredundancy :
    ∀ (i j : Fin 11) (c c' : V),
      j.val < i.val → sources11 i = some c → sources11 j = some c' →
      (c' ≠ c ∧ (j.val+6 ≤ i.val+1 → edge c' c = false)) := by
  decide

theorem sources_legal : Legal sources11 := by
  intro i j c c' d hij hi hj p ht
  have ib := source_index i c hi
  have jd := j.isLt
  have hd : d ≤ 1 := by omega
  obtain ⟨hne,he⟩ := zero_one_nonredundancy i j c c' hij hi hj
  rcases (show d = 0 ∨ d = 1 by omega) with hz | ho
  · subst d
    exact hne (walk_zero p)
  · subst d
    have hh := he (by omega)
    rw [walk_one p] at hh
    contradiction

theorem exact_source_counterexample :
    (∀ x y : V, edge x y = edge y x) ∧
    (∀ x : V, edge x x = false) ∧
    (∀ x y : V, ∃ d, Walk d x y) ∧
    (10*10 = 20*5) ∧
    (∀ B : Nat, B ≤ 10 →
       ¬ ∃ s : Fin B → Option V, ∀ v : V, Active s B v) ∧
    (∃ s : Fin 11 → Option V, Legal s ∧ ∀ v : V, Active s 11 v) :=
  ⟨edge_symm,edge_irrefl,connected,by decide,no_activation_le10,
   ⟨sources11,sources_legal,all_active11⟩⟩

#print axioms exact_source_counterexample

end WeightedBurningDirector
