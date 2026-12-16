import HubFamily6

set_option warningAsError true
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace CycleHub6
open HubModules6 HubFamily6 HubFamily6.Vertex

abbrev C (n : Nat) := Fin (n+1)
abbrev M (n : Nat) := C n × Fin 3
abbrev V (n : Nat) := Vertex (C n) (M n)

def next {n : Nat} (i : C n) : C n :=
  if h : i.val+1 < n+1 then ⟨i.val+1,h⟩ else 0

def prev {n : Nat} (i : C n) : C n :=
  if h : i.val>0 then ⟨i.val-1,by omega⟩ else ⟨n,by omega⟩

theorem next_prev {n : Nat} (i : C n) : next (prev i) = i := by
  by_cases hi : i.val>0
  · rw [prev, dite_eq_left hi, next, dite_eq_left (by change i.val-1+1<n+1; omega)]
    apply Fin.ext
    change i.val-1+1=i.val
    omega
  · rw [prev, dite_eq_right hi, next, dite_eq_right (by change ¬ n+1<n+1; omega)]
    apply Fin.ext
    change 0=i.val
    omega

theorem prev_next {n : Nat} (i : C n) : prev (next i) = i := by
  by_cases hi : i.val+1<n+1
  · rw [next, dite_eq_left hi, prev, dite_eq_left (by change i.val+1>0; omega)]
    apply Fin.ext
    change i.val+1-1=i.val
    omega
  · rw [next, dite_eq_right hi, prev, dite_eq_right (by change ¬ 0>0; omega)]
    apply Fin.ext
    change n=i.val
    omega

def endpoint {n : Nat} (m : M n) (p : Bool) : C n := if p then next m.1 else m.1

def centers (n : Nat) : List (C n) := List.finRange (n+1)

def modules (n : Nat) : List (M n) :=
  (centers n).flatMap (fun i => (List.finRange 3).map (fun j => (i,j)))

theorem centers_complete (n : Nat) (i : C n) : i ∈ centers n := List.mem_finRange i

theorem centers_nodup (n : Nat) : (centers n).Nodup := List.nodup_finRange (n+1)

theorem centers_length (n : Nat) : (centers n).length = n+1 := List.length_finRange

theorem modules_complete (n : Nat) (m : M n) : m ∈ modules n := by
  exact List.mem_flatMap.mpr ⟨m.1, centers_complete n m.1,
    List.mem_map.mpr ⟨m.2, List.mem_finRange m.2, Prod.eta _⟩⟩

theorem modules_nodup (n : Nat) : (modules n).Nodup := by
  apply List.pairwise_flatMap.mpr
  refine ⟨fun i _ => map_nodup (fun j : Fin 3 => (i,j)) (by intro a b h; injection h) (List.nodup_finRange 3), ?_⟩
  apply (centers_nodup n).imp
  intro i k hne a ha b hb he
  obtain ⟨j,_,rfl⟩ := List.mem_map.mp ha
  obtain ⟨l,_,rfl⟩ := List.mem_map.mp hb
  exact hne (Prod.mk.inj he).1

theorem modules_length (n : Nat) : (modules n).length = 3*(n+1) := by
  unfold modules
  rw [List.length_flatMap, ← centers_length n]
  generalize centers n = xs
  induction xs with
  | nil => simp
  | cons i xs ih => simp at ih ⊢; omega

/-- Select the j=0 module at each even cycle position. -/
def choose {n : Nat} (m : M n) : Bool := m.1.val%2 == 0 && m.2.val == 0

theorem chosen_incident (n : Nat) (i : C n) : ∃ m p, choose m = true ∧ endpoint m p = i := by
  by_cases he : i.val%2=0
  · exact ⟨(i,0),false, by simp [choose,he], rfl⟩
  · have hi : i.val>0 := by omega
    refine ⟨(prev i,0),true, ?_, next_prev i⟩
    simp [choose,prev,hi]
    omega

theorem unchosen_incident (n : Nat) (i : C n) : ∃ m p, choose m = false ∧ endpoint m p = i := by
  exact ⟨(i,1),false,by simp [choose], rfl⟩

theorem incident (n : Nat) (i : C n) : ∃ m p, endpoint m p = i := ⟨(i,0),false,rfl⟩

theorem one_zero : (List.finRange 3).countP (fun j => j.val==0) = 1 := by decide

theorem even_count (t : Nat) : (List.finRange t).countP (fun i => i.val%2==0) = (t+1)/2 := by
  induction t with
  | zero => decide
  | succ t ih =>
    rw [List.finRange_succ_last, List.countP_append, List.countP_map]
    simp only [Function.comp_def, Fin.val_castSucc, List.countP_cons, List.countP_nil, Fin.val_last, beq_iff_eq, Nat.zero_add]
    by_cases h : t%2=0 <;> simp [h] <;> omega

theorem chosen_count (n : Nat) : (modules n).countP choose = (n+2)/2 := by
  unfold modules
  rw [List.countP_flatMap]
  simp only [Function.comp_def, List.countP_map]
  have h : ∀ i : C n, (List.finRange 3).countP (fun j => choose (i,j)) = boolCount (i.val%2==0) := by
    intro i
    by_cases hi : i.val%2=0
    · simp [choose,hi,boolCount,one_zero]
    · simp [choose,hi,boolCount]
  simp only [h]
  rw [← even_count (n+1)]
  unfold centers
  generalize List.finRange (n+1) = xs
  induction xs with
  | nil => simp
  | cons i xs ih =>
    rw [List.map_cons, List.sum_cons, List.countP_cons, ih]
    simp [boolCount]
    omega

def verts (n : Nat) : List (V n) := vertices (centers n) (modules n)

theorem verts_nodup (n : Nat) : (verts n).Nodup :=
  vertices_nodup _ _ (centers_nodup n) (modules_nodup n)

theorem verts_complete (n : Nat) (v : V n) : v ∈ verts n :=
  vertices_complete _ _ (centers_complete n) (modules_complete n) v

theorem verts_order (n : Nat) : (verts n).length = 67*(n+1) := by
  rw [verts, vertices_length, centers_length, modules_length]
  omega

def centerNeighbours {n : Nat} (i : C n) : List (V n) :=
  (List.finRange 3).map (fun j => hub (i,j) 0) ++
  (List.finRange 3).map (fun j => hub (prev i,j) 1)

theorem center_degree (n : Nat) (i : C n) : Degree endpoint (center i : V n) 6 := by
  refine ⟨centerNeighbours i,?_,by simp [centerNeighbours],?_⟩
  · rw [centerNeighbours,List.nodup_append]
    refine ⟨map_nodup _ (by intro a b h; injection h with h'; exact (Prod.mk.inj h').2) (List.nodup_finRange 3),
      map_nodup _ (by intro a b h; injection h with h'; exact (Prod.mk.inj h').2) (List.nodup_finRange 3),?_⟩
    intro a ha b hb he
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp ha
    obtain ⟨k,_,rfl⟩ := List.mem_map.mp hb
    have hp : (0:P)=1 := by injection he
    contradiction
  · intro w
    cases w with
    | center c => simp [centerNeighbours,Adj]
    | body m x => simp [centerNeighbours,Adj]
    | hub m p =>
      have hp : p=0 ∨ p=1 ∨ p=2 ∨ p=3 := (by decide : ∀ p : P, p=0 ∨ p=1 ∨ p=2 ∨ p=3) p
      rcases hp with rfl|rfl|rfl|rfl
      · simp [centerNeighbours,Adj,side,endpoint]
        constructor
        · rintro ⟨j,rfl⟩; rfl
        · intro h; exact ⟨m.2, Prod.ext h.symm rfl⟩
      · simp [centerNeighbours,Adj,side,endpoint]
        constructor
        · rintro ⟨j,rfl⟩; exact next_prev i
        · intro h; exact ⟨m.2,Prod.ext (by rw [← h,prev_next]) rfl⟩
      · simp [centerNeighbours,Adj,side]
      · simp [centerNeighbours,Adj,side]

theorem regular (n : Nat) : ∀ v : V n, Degree endpoint v 6 := by
  intro v
  cases v with
  | center i => exact center_degree n i
  | hub m p => exact hub_degree endpoint m p
  | body m x => exact body_degree_literal endpoint m x

/-- Reachability by a finite sequence of actual edges. -/
inductive Reach {n : Nat} : V n → V n → Prop where
  | refl (v : V n) : Reach v v
  | step {v w z : V n} : Adj endpoint v w → Reach w z → Reach v z

theorem reach_edge {n : Nat} {v w : V n} (h : Adj endpoint v w) : Reach v w :=
  Reach.step h (Reach.refl w)

theorem reach_trans {n : Nat} {v w z : V n} (h : Reach v w) (g : Reach w z) : Reach v z := by
  induction h with
  | refl => exact g
  | step he _ ih => exact Reach.step he (ih g)

theorem reach_symm {n : Nat} {v w : V n} (h : Reach v w) : Reach w v := by
  induction h with
  | refl v => exact Reach.refl v
  | step he _ ih => exact reach_trans ih (reach_edge (adj_symm endpoint _ _ he))

theorem center_step {n : Nat} (i : C n) : Reach (center i : V n) (center (next i)) := by
  let m : M n := (i,0)
  refine Reach.step (w:=hub m 0) ⟨false,rfl,rfl⟩ ?_
  refine Reach.step (w:=hub m 1) ⟨rfl,rfl⟩ ?_
  exact reach_edge ⟨true,rfl,rfl⟩

theorem center_zero {n : Nat} (i : C n) : Reach (center 0 : V n) (center i) := by
  have h : ∀ k (hk : k<n+1), Reach (center 0 : V n) (center ⟨k,hk⟩) := by
    intro k
    induction k with
    | zero => intro hk; exact Reach.refl _
    | succ k ih =>
      intro hk
      have hk' : k<n+1 := by omega
      have hnext : next (⟨k,hk'⟩ : C n) = ⟨k+1,hk⟩ := by simp [next, hk]
      have hs := center_step (⟨k,hk'⟩ : C n)
      rw [hnext] at hs
      exact reach_trans (ih hk') hs
  exact h i.val i.isLt

theorem hub2_from0 {n : Nat} (m : M n) : Reach (hub m 0 : V n) (hub m 2) := by
  refine Reach.step (w:=body m 1) ⟨rfl,rfl⟩ ?_
  refine Reach.step (w:=body m 8) ⟨rfl,rfl⟩ ?_
  exact reach_edge ⟨rfl,rfl⟩

theorem hub_zero {n : Nat} (m : M n) (p : P) : Reach (center 0 : V n) (hub m p) := by
  have h0 : Reach (center 0 : V n) (hub m 0) := reach_trans (center_zero m.1) (reach_edge ⟨false,rfl,rfl⟩)
  have h2 := reach_trans h0 (hub2_from0 m)
  have hp : p=0 ∨ p=1 ∨ p=2 ∨ p=3 := (by decide : ∀ p : P, p=0 ∨ p=1 ∨ p=2 ∨ p=3) p
  rcases hp with rfl|rfl|rfl|rfl
  · exact h0
  · exact reach_trans h0 (reach_edge ⟨rfl,rfl⟩)
  · exact h2
  · exact reach_trans h2 (reach_edge ⟨rfl,rfl⟩)

theorem vertex_zero {n : Nat} (v : V n) : Reach (center 0 : V n) v := by
  cases v with
  | center i => exact center_zero i
  | hub m p => exact hub_zero m p
  | body m x => exact reach_trans (hub_zero m (group x)) (reach_edge ⟨rfl,rfl⟩)

theorem connected (n : Nat) : ∀ v w : V n, Reach v w :=
  fun v w => reach_trans (reach_symm (vertex_zero v)) (vertex_zero w)

def selectedCount {n : Nat} (S : V n → Bool) : Nat := card (centers n) (modules n) S

theorem minimum_domination (n : Nat) :
    (∃ S : V n → Bool, Dominates endpoint S ∧ selectedCount S = 12*(n+1)) ∧
    (∀ S : V n → Bool, Dominates endpoint S → 12*(n+1) ≤ selectedCount S) := by
  refine ⟨⟨allHubs, total_dom (all_hubs_total endpoint (incident n)), ?_⟩, ?_⟩
  · rw [selectedCount, all_hubs_card, modules_length]; omega
  · intro S h
    have hl := dom_lower endpoint (centers n) (modules n) S h
    rw [modules_length] at hl
    unfold selectedCount
    omega

theorem minimum_total_domination (n : Nat) :
    (∃ S : V n → Bool, Total endpoint S ∧ selectedCount S = 12*(n+1)) ∧
    (∀ S : V n → Bool, Total endpoint S → 12*(n+1) ≤ selectedCount S) := by
  refine ⟨⟨allHubs, all_hubs_total endpoint (incident n), ?_⟩, ?_⟩
  · rw [selectedCount, all_hubs_card, modules_length]; omega
  · intro S h
    exact (minimum_domination n).2 S (total_dom h)

theorem minimum_restrained_domination (n : Nat) :
    (∃ S : V n → Bool, Restrained endpoint S ∧ selectedCount S = 12*(n+1)+(n+2)/2) ∧
    (∀ S : V n → Bool, Restrained endpoint S → 12*(n+1)+(n+2)/2 ≤ selectedCount S) := by
  refine ⟨⟨restrainedWitness choose, restrained_witness endpoint choose (chosen_incident n) (unchosen_incident n), ?_⟩, ?_⟩
  · rw [selectedCount, witness_card, modules_length, chosen_count]; omega
  · intro S h
    have hl := restrained_lower endpoint (centers n) (modules n) S h (centers_nodup n) (modules_complete n)
    rw [centers_length, modules_length] at hl
    unfold selectedCount
    omega

/-- Full literal connected, simple, 6-regular graph counterexample for each
positive t=n+1, with exact ordinary, total and restrained minima. -/
theorem family_exact (n : Nat) :
    (verts n).Nodup ∧ (∀ v : V n, v ∈ verts n) ∧ (verts n).length = 67*(n+1) ∧
    (∀ v w : V n, Adj endpoint v w → Adj endpoint w v) ∧
    (∀ v : V n, ¬ Adj endpoint v v) ∧ (∀ v : V n, Degree endpoint v 6) ∧
    (∀ v w : V n, Reach v w) ∧
    (∃ S : V n → Bool, Dominates endpoint S ∧ selectedCount S = 12*(n+1)) ∧
    (∀ S : V n → Bool, Dominates endpoint S → 12*(n+1) ≤ selectedCount S) ∧
    (∃ S : V n → Bool, Total endpoint S ∧ selectedCount S = 12*(n+1)) ∧
    (∀ S : V n → Bool, Total endpoint S → 12*(n+1) ≤ selectedCount S) ∧
    (∃ S : V n → Bool, Restrained endpoint S ∧ selectedCount S = 12*(n+1)+(n+2)/2) ∧
    (∀ S : V n → Bool, Restrained endpoint S → 12*(n+1)+(n+2)/2 ≤ selectedCount S) :=
  ⟨verts_nodup n, verts_complete n, verts_order n, adj_symm endpoint, adj_irrefl endpoint, regular n,
    connected n, (minimum_domination n).1, (minimum_domination n).2,
    (minimum_total_domination n).1, (minimum_total_domination n).2,
    (minimum_restrained_domination n).1, (minimum_restrained_domination n).2⟩

/-- A direct strict counterexample to the original comparison: one total
set is strictly smaller than every restrained set on this exact graph. -/
theorem strict_gap (n : Nat) :
    ∃ T : V n → Bool, Total endpoint T ∧
      ∀ R : V n → Bool, Restrained endpoint R → selectedCount T < selectedCount R := by
  obtain ⟨T,ht,he⟩ := (minimum_total_domination n).1
  refine ⟨T,ht,?_⟩
  intro R hr
  have h := (minimum_restrained_domination n).2 R hr
  omega

#print axioms strict_gap
#print axioms chosen_count
#print axioms verts_order
#print axioms regular
#print axioms connected
#print axioms minimum_domination
#print axioms minimum_total_domination
#print axioms minimum_restrained_domination
#print axioms family_exact
end CycleHub6
