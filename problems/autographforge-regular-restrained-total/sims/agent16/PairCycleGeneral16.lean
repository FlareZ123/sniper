import HubFamilyGeneral16
set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace PairCycleGeneral16
open HubModulesGeneral16 HubFamilyGeneral16 HubFamilyGeneral16.Vertex
variable {B : Type} [DecidableEq B] [BodySpec B]

abbrev I (n : Nat) := Fin (n+1)
abbrev C (n : Nat) := I n × Bool
abbrev M (n d : Nat) := I n × Fin d
abbrev V (n d : Nat) (B : Type) := Vertex (C n) (M n d) B

def next {n : Nat} (i : I n) : I n :=
  if h : i.val+1 < n+1 then ⟨i.val+1,h⟩ else 0

def prev {n : Nat} (i : I n) : I n :=
  if h : i.val>0 then ⟨i.val-1,by omega⟩ else ⟨n,by omega⟩

theorem next_prev {n : Nat} (i : I n) : next (prev i) = i := by
  by_cases hi : i.val>0
  · rw [prev, dite_eq_left hi, next, dite_eq_left (by change i.val-1+1<n+1; omega)]
    apply Fin.ext
    change i.val-1+1=i.val
    omega
  · rw [prev, dite_eq_right hi, next, dite_eq_right (by change ¬ n+1<n+1; omega)]
    apply Fin.ext
    change 0=i.val
    omega

theorem prev_next {n : Nat} (i : I n) : prev (next i) = i := by
  by_cases hi : i.val+1<n+1
  · rw [next, dite_eq_left hi, prev, dite_eq_left (by change i.val+1>0; omega)]
    apply Fin.ext
    change i.val+1-1=i.val
    omega
  · rw [next, dite_eq_right hi, prev, dite_eq_right (by change ¬ 0>0; omega)]
    apply Fin.ext
    change n=i.val
    omega

/-- One internal module and d-1 cross modules at each pair of centers. -/
def endpoint {n d : Nat} (m : M n d) (p : Bool) : C n :=
  if m.2.val = 0 then (m.1,p) else if p then (next m.1,false) else (m.1,true)

def centers (n : Nat) : List (C n) := (List.finRange (n+1)).flatMap (fun i => [(i,false),(i,true)])

def modules (n d : Nat) : List (M n d) :=
  (List.finRange (n+1)).flatMap (fun i => (List.finRange d).map (fun j => (i,j)))

theorem centers_complete (n : Nat) (c : C n) : c ∈ centers n := by
  rcases c with ⟨i,p⟩
  apply List.mem_flatMap.mpr
  refine ⟨i,List.mem_finRange i,?_⟩
  cases p <;> simp

theorem centers_nodup (n : Nat) : (centers n).Nodup := by
  apply List.pairwise_flatMap.mpr
  refine ⟨fun i _ => by simp, ?_⟩
  apply (List.nodup_finRange (n+1)).imp
  intro i k hne a ha b hb he
  simp at ha hb
  rcases ha with rfl | rfl <;> rcases hb with rfl | rfl <;> simp_all

theorem centers_length (n : Nat) : (centers n).length = 2*(n+1) := by
  unfold centers
  rw [List.length_flatMap]
  have hl : (List.finRange (n+1)).length = n+1 := List.length_finRange
  generalize List.finRange (n+1) = xs at *
  rw [← hl]
  clear hl
  induction xs with
  | nil => simp
  | cons i xs ih => simp at ih ⊢; omega

theorem modules_complete (n d : Nat) (m : M n d) : m ∈ modules n d := by
  exact List.mem_flatMap.mpr ⟨m.1,List.mem_finRange m.1,List.mem_map.mpr ⟨m.2,List.mem_finRange m.2,Prod.eta _⟩⟩

theorem modules_nodup (n d : Nat) : (modules n d).Nodup := by
  apply List.pairwise_flatMap.mpr
  refine ⟨fun i _ => map_nodup (fun j : Fin d => (i,j)) (by intro a b h; injection h) (List.nodup_finRange d), ?_⟩
  apply (List.nodup_finRange (n+1)).imp
  intro i k hne a ha b hb he
  obtain ⟨j,_,rfl⟩ := List.mem_map.mp ha
  obtain ⟨l,_,rfl⟩ := List.mem_map.mp hb
  exact hne (Prod.mk.inj he).1

theorem modules_length (n d : Nat) : (modules n d).length = d*(n+1) := by
  unfold modules
  rw [List.length_flatMap]
  have hl : (List.finRange (n+1)).length = n+1 := List.length_finRange
  generalize List.finRange (n+1) = xs at *
  rw [← hl]
  clear hl
  induction xs with
  | nil => simp
  | cons i xs ih => simp [Nat.mul_add] at ih ⊢; omega

def choose {n d : Nat} (m : M n d) : Bool := m.2.val == 0

theorem chosen_incident (n d : Nat) (hd : 2≤d) (c : C n) : ∃ m p, choose (d:=d) m = true ∧ endpoint m p = c := by
  rcases c with ⟨i,p⟩
  exact ⟨(i,⟨0,by omega⟩),p,rfl,by simp [endpoint]⟩

theorem unchosen_incident (n d : Nat) (hd : 2≤d) (c : C n) : ∃ m p, choose (d:=d) m = false ∧ endpoint m p = c := by
  rcases c with ⟨i,p⟩
  cases p
  · exact ⟨(prev i,⟨1,by omega⟩),true,rfl,by simp [endpoint,next_prev]⟩
  · exact ⟨(i,⟨1,by omega⟩),false,rfl,by simp [endpoint]⟩

theorem incident (n d : Nat) (hd : 2≤d) (c : C n) : ∃ m : M n d, ∃ p, endpoint m p = c := by
  obtain ⟨m,p,_,h⟩ := chosen_incident n d hd c
  exact ⟨m,p,h⟩

theorem one_zero (d : Nat) (hd : 2≤d) : (List.finRange d).countP (fun j => j.val==0) = 1 := by
  cases d with
  | zero => omega
  | succ d =>
    rw [List.finRange_succ, List.countP_cons, List.countP_map]
    simp [Function.comp_def]

theorem chosen_count (n d : Nat) (hd : 2≤d) : (modules n d).countP choose = n+1 := by
  unfold modules
  rw [List.countP_flatMap]
  simp only [Function.comp_def, List.countP_map, choose, one_zero d hd]
  have hl : (List.finRange (n+1)).length = n+1 := List.length_finRange
  generalize List.finRange (n+1) = xs at *
  rw [← hl]
  clear hl
  induction xs with
  | nil => simp
  | cons i xs ih => simp [ih,Nat.add_comm]

def verts (n d : Nat) (B : Type) [DecidableEq B] [BodySpec B] : List (V n d B) := vertices (centers n) (modules n d)

theorem verts_nodup (n d : Nat) : (verts n d B).Nodup := vertices_nodup _ _ (centers_nodup n) (modules_nodup n d)

theorem verts_complete (n d : Nat) (v : V n d B) : v ∈ verts n d B := vertices_complete _ _ (centers_complete n) (modules_complete n d) v

theorem verts_order (n d : Nat) : (verts n d B).length = 2*(n+1)+(2*half B+2)*(d*(n+1)) := by
  rw [verts, vertices_length, centers_length, modules_length]

/-- The j-th incident hub is uniquely determined by the center and label j. -/
def incidentHub {n d : Nat} (c : C n) (j : Fin d) : V n d B :=
  if j.val=0 then hub (c.1,j) c.2
  else if c.2 then hub (c.1,j) false else hub (prev c.1,j) true

def hubLabel {n d : Nat} : V n d B → Option (Fin d)
  | hub m _ => some m.2
  | _ => none

theorem incidentHub_label {n d : Nat} (c : C n) (j : Fin d) : hubLabel (incidentHub (B:=B) c j) = some j := by
  rcases c with ⟨i,p⟩
  cases p <;> by_cases hj : j.val=0 <;> simp [incidentHub,hj,hubLabel]

theorem center_degree (n d : Nat) (c : C n) : Degree endpoint (center c : V n d B) d := by
  refine ⟨(List.finRange d).map (incidentHub c),?_,by simp,?_⟩
  · apply map_nodup
    · intro a b hab
      have hh := congrArg (hubLabel (B:=B)) hab
      simpa [incidentHub_label] using hh
    · exact List.nodup_finRange d
  · intro w
    cases w with
    | center z =>
      simp only [List.mem_map,Adj,iff_false]
      rintro ⟨j,_,hj⟩
      rcases c with ⟨i,p⟩
      cases p <;> by_cases h0 : j.val=0 <;> simp [incidentHub,h0] at hj
    | body m x =>
      simp only [List.mem_map,Adj,iff_false]
      rintro ⟨j,_,hj⟩
      rcases c with ⟨i,p⟩
      cases p <;> by_cases h0 : j.val=0 <;> simp [incidentHub,h0] at hj
    | hub m p =>
      rcases m with ⟨i,j⟩
      rcases c with ⟨k,q⟩
      constructor
      · intro hw
        obtain ⟨l,_,hl⟩ := List.mem_map.mp hw
        have he : l=j := by
          have hh := congrArg (hubLabel (B:=B)) hl
          rw [incidentHub_label] at hh
          exact Option.some.inj hh
        subst l
        change endpoint (i,j) p = (k,q)
        cases p <;> cases q <;> by_cases hj : j.val=0 <;> simp [incidentHub,hj] at hl <;> simp [endpoint,hj] <;> try contradiction
        all_goals first | exact hl.symm | exact hl | rw [← hl,next_prev] | rw [← hl,prev_next]
      · intro he
        refine List.mem_map.mpr ⟨j,List.mem_finRange j,?_⟩
        change endpoint (i,j) p = (k,q) at he
        cases p <;> cases q <;> by_cases hj : j.val=0 <;> simp [endpoint,hj] at he <;> simp [incidentHub,hj] <;> try contradiction
        all_goals first | exact he.symm | exact he | rw [← he,next_prev] | rw [← he,prev_next]

theorem regular (n : Nat) : ∀ v : V n (half B+2) B, Degree endpoint v (half B+2) := by
  intro v
  cases v with
  | center c => exact center_degree _ _ c
  | hub m p => exact hub_degree endpoint m p
  | body m x => exact body_degree_literal endpoint m x

inductive Reach {n d : Nat} : V n d B → V n d B → Prop where
  | refl (v : V n d B) : Reach v v
  | step {v w z : V n d B} : Adj endpoint v w → Reach w z → Reach v z

theorem reach_edge {n d : Nat} {v w : V n d B} (h : Adj endpoint v w) : Reach v w := Reach.step h (Reach.refl w)

theorem reach_trans {n d : Nat} {v w z : V n d B} (h : Reach v w) (g : Reach w z) : Reach v z := by
  induction h with
  | refl => exact g
  | step he _ ih => exact Reach.step he (ih g)

theorem reach_symm {n d : Nat} {v w : V n d B} (h : Reach v w) : Reach w v := by
  induction h with
  | refl v => exact Reach.refl v
  | step he _ ih => exact reach_trans ih (reach_edge (adj_symm endpoint _ _ he))

theorem internal_step {n d : Nat} (hd : 2≤d) (i : I n) : Reach (center (i,false) : V n d B) (center (i,true)) := by
  let j : Fin d := ⟨0,by omega⟩
  refine Reach.step (w:=hub (i,j) false) (show endpoint (i,j) false = (i,false) from rfl) ?_
  refine Reach.step (w:=hub (i,j) true) (show Adj endpoint (hub (i,j) false : V n d B) (hub (i,j) true) from ⟨rfl,by decide⟩) ?_
  exact reach_edge (show endpoint (i,j) true = (i,true) from rfl)

theorem cross_step {n d : Nat} (hd : 2≤d) (i : I n) : Reach (center (i,true) : V n d B) (center (next i,false)) := by
  let j : Fin d := ⟨1,by omega⟩
  refine Reach.step (w:=hub (i,j) false) (show endpoint (i,j) false = (i,true) from rfl) ?_
  refine Reach.step (w:=hub (i,j) true) (show Adj endpoint (hub (i,j) false : V n d B) (hub (i,j) true) from ⟨rfl,by decide⟩) ?_
  exact reach_edge (show endpoint (i,j) true = (next i,false) from rfl)

theorem center_zero {n d : Nat} (hd : 2≤d) (c : C n) : Reach (center (0,false) : V n d B) (center c) := by
  have h : ∀ k (hk : k<n+1), Reach (center (0,false) : V n d B) (center (⟨k,hk⟩,false)) := by
    intro k
    induction k with
    | zero => intro hk; exact Reach.refl _
    | succ k ih =>
      intro hk
      have hk' : k<n+1 := by omega
      have hnext : next (⟨k,hk'⟩ : I n) = ⟨k+1,hk⟩ := by simp [next,hk]
      have hs := reach_trans (internal_step (B:=B) hd (⟨k,hk'⟩ : I n)) (cross_step (B:=B) hd ⟨k,hk'⟩)
      rw [hnext] at hs
      exact reach_trans (ih hk') hs
  rcases c with ⟨i,p⟩
  cases p
  · exact h i.val i.isLt
  · exact reach_trans (h i.val i.isLt) (internal_step hd i)

theorem vertex_zero {n d : Nat} (hd : 2≤d) (v : V n d B) : Reach (center (0,false) : V n d B) v := by
  cases v with
  | center c => exact center_zero hd c
  | hub m p => exact reach_trans (center_zero hd (endpoint m p)) (reach_edge rfl)
  | body m x =>
    exact reach_trans (center_zero hd (endpoint m (parity x))) <|
      Reach.step (show Adj endpoint (center (endpoint m (parity x)) : V n d B) (hub m (parity x)) from rfl) <|
      reach_edge (show Adj endpoint (hub m (parity x) : V n d B) (body m x) from ⟨rfl,rfl⟩)

theorem connected (n d : Nat) (hd : 2≤d) : ∀ v w : V n d B, Reach v w := fun v w => reach_trans (reach_symm (vertex_zero hd v)) (vertex_zero hd w)

def selectedCount {n d : Nat} (S : V n d B → Bool) : Nat := card (centers n) (modules n d) S

theorem minimum_domination (n d : Nat) (hd : 2≤d) :
    (∃ S : V n d B → Bool, Dominates endpoint S ∧ selectedCount S = 2*(d*(n+1))) ∧
    (∀ S : V n d B → Bool, Dominates endpoint S → 2*(d*(n+1)) ≤ selectedCount S) := by
  refine ⟨⟨allHubs,total_dom (all_hubs_total endpoint (incident n d hd)),?_⟩,?_⟩
  · rw [selectedCount,all_hubs_card,modules_length]
  · intro S h
    have hl := dom_lower endpoint (centers n) (modules n d) S h
    rw [modules_length] at hl
    exact hl

theorem minimum_total_domination (n d : Nat) (hd : 2≤d) :
    (∃ S : V n d B → Bool, Total endpoint S ∧ selectedCount S = 2*(d*(n+1))) ∧
    (∀ S : V n d B → Bool, Total endpoint S → 2*(d*(n+1)) ≤ selectedCount S) := by
  refine ⟨⟨allHubs,all_hubs_total endpoint (incident n d hd),?_⟩,?_⟩
  · rw [selectedCount,all_hubs_card,modules_length]
  · intro S h
    exact (minimum_domination n d hd).2 S (total_dom h)

theorem minimum_restrained_domination (n d : Nat) (hd : 2≤d) :
    (∃ S : V n d B → Bool, Restrained endpoint S ∧ selectedCount S = 2*(d*(n+1))+(n+1)) ∧
    (∀ S : V n d B → Bool, Restrained endpoint S → 2*(d*(n+1))+(n+1) ≤ selectedCount S) := by
  refine ⟨⟨restrainedWitness choose,restrained_witness endpoint choose (chosen_incident n d hd) (unchosen_incident n d hd),?_⟩,?_⟩
  · rw [selectedCount,witness_card,modules_length,chosen_count n d hd]
  · intro S h
    have hl := restrained_lower endpoint (centers n) (modules n d) S h (centers_nodup n) (modules_complete n d)
    rw [centers_length,modules_length] at hl
    unfold selectedCount
    omega

/-- All graph predicates are literal. The body is a parameter satisfying the
explicit finite BodySpec requirements; there are no assumed global bounds. -/
theorem family_exact (n : Nat) :
    let d := half B+2
    (verts n d B).Nodup ∧ (∀ v : V n d B, v ∈ verts n d B) ∧
    (verts n d B).length = 2*(n+1)+(2*half B+2)*(d*(n+1)) ∧
    (∀ v w : V n d B, Adj endpoint v w → Adj endpoint w v) ∧
    (∀ v : V n d B, ¬ Adj endpoint v v) ∧ (∀ v : V n d B, Degree endpoint v d) ∧
    (∀ v w : V n d B, Reach v w) ∧
    (∃ S : V n d B → Bool, Dominates endpoint S ∧ selectedCount S = 2*(d*(n+1))) ∧
    (∀ S : V n d B → Bool, Dominates endpoint S → 2*(d*(n+1)) ≤ selectedCount S) ∧
    (∃ S : V n d B → Bool, Total endpoint S ∧ selectedCount S = 2*(d*(n+1))) ∧
    (∀ S : V n d B → Bool, Total endpoint S → 2*(d*(n+1)) ≤ selectedCount S) ∧
    (∃ S : V n d B → Bool, Restrained endpoint S ∧ selectedCount S = 2*(d*(n+1))+(n+1)) ∧
    (∀ S : V n d B → Bool, Restrained endpoint S → 2*(d*(n+1))+(n+1) ≤ selectedCount S) := by
  dsimp
  let d := half B+2
  have hd : 2≤d := by dsimp [d]; omega
  exact ⟨verts_nodup n d,verts_complete n d,verts_order n d,adj_symm endpoint,adj_irrefl endpoint,regular n,
    connected n d hd,(minimum_domination n d hd).1,(minimum_domination n d hd).2,
    (minimum_total_domination n d hd).1,(minimum_total_domination n d hd).2,
    (minimum_restrained_domination n d hd).1,(minimum_restrained_domination n d hd).2⟩

#print axioms family_exact
#print axioms minimum_restrained_domination
#print axioms regular
#print axioms connected
end PairCycleGeneral16
