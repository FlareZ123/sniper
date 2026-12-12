import HubFamily8

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace CycleHub8
open HubModules8 HubFamily8 HubFamily8.Vertex

abbrev C (n : Nat) := Fin (n+1)
abbrev M (n : Nat) := C n × Fin 4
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
  (centers n).flatMap (fun i => (List.finRange 4).map (fun j => (i,j)))

theorem centers_complete (n : Nat) (i : C n) : i ∈ centers n := List.mem_finRange i

theorem centers_nodup (n : Nat) : (centers n).Nodup := List.nodup_finRange (n+1)

theorem centers_length (n : Nat) : (centers n).length = n+1 := List.length_finRange

theorem modules_complete (n : Nat) (m : M n) : m ∈ modules n := by
  exact List.mem_flatMap.mpr ⟨m.1, centers_complete n m.1,
    List.mem_map.mpr ⟨m.2, List.mem_finRange m.2, Prod.eta _⟩⟩

theorem modules_nodup (n : Nat) : (modules n).Nodup := by
  apply List.pairwise_flatMap.mpr
  refine ⟨fun i _ => map_nodup (fun j : Fin 4 => (i,j)) (by intro a b h; injection h) (List.nodup_finRange 4), ?_⟩
  apply (centers_nodup n).imp
  intro i k hne a ha b hb he
  obtain ⟨j,_,rfl⟩ := List.mem_map.mp ha
  obtain ⟨l,_,rfl⟩ := List.mem_map.mp hb
  exact hne (Prod.mk.inj he).1

theorem modules_length (n : Nat) : (modules n).length = 4*(n+1) := by
  unfold modules
  rw [List.length_flatMap, ← centers_length n]
  generalize centers n = xs
  induction xs with
  | nil => simp
  | cons i xs ih => simp at ih ⊢; omega

/-- The selected centers, every third one, and one oriented cheap module
for each unselected center. -/
def centerChoice {n : Nat} (i : C n) : Bool := i.val%3 == 0

def choose {n : Nat} (m : M n) : Option Bool :=
  if m.2.val = 0 then
    if m.1.val%3 = 0 ∧ (next m.1).val%3 = 1 then some true
    else if m.1.val%3 = 2 ∧ (next m.1).val%3 = 0 then some false else none
  else none

theorem choice_opp (n : Nat) (m : M n) (p : Bool) (hm : choose m = some p) :
    centerChoice (endpoint m (!p)) = true := by
  unfold choose at hm
  split at hm
  · split at hm
    · rename_i hcond
      simp at hm
      subst p
      simp [endpoint, centerChoice, hcond.1]
    · split at hm
      · rename_i hcond
        simp at hm
        subst p
        simp [endpoint, centerChoice, hcond.2]
      · contradiction
  · contradiction

theorem chosen_incident (n : Nat) (i : C n) (hi : centerChoice i = false) :
    ∃ m p, (choose m).isSome = true ∧ endpoint m p = i := by
  have hz : i.val%3 ≠ 0 := by simpa [centerChoice] using hi
  by_cases h : i.val%3=1
  · have hip : i.val>0 := by omega
    have hp : (prev i).val%3=0 := by
      simp [prev,hip]
      omega
    exact ⟨(prev i,0),true,by simp [choose,hp,next_prev,h],next_prev i⟩
  · have h2 : i.val%3=2 := by omega
    have hn : (next i).val%3=0 := by
      unfold next
      split <;> simp
      omega
    exact ⟨(i,0),false,by simp [choose,h2,hn],rfl⟩

theorem unchosen_incident (n : Nat) (i : C n) (_ : centerChoice i = false) : ∃ m p, choose m = none ∧ endpoint m p = i := by
  exact ⟨(i,1),false,by simp [choose],rfl⟩

theorem incident (n : Nat) (i : C n) : ∃ m p, endpoint m p = i := ⟨(i,0),false,rfl⟩

theorem third_count (t : Nat) : (List.finRange t).countP (fun i => i.val%3==0) = (t+2)/3 := by
  induction t with
  | zero => decide
  | succ t ih =>
    rw [List.finRange_succ_last, List.countP_append, List.countP_map]
    simp only [Function.comp_def, Fin.val_castSucc, List.countP_cons, List.countP_nil, Fin.val_last, beq_iff_eq, Nat.zero_add]
    by_cases h : t%3=0 <;> simp [h] <;> omega

theorem chosen_count (n : Nat) : (centers n).countP centerChoice = (n+3)/3 := by
  exact third_count (n+1)

/-- The center neighbours (on the auxiliary cycle) of selected centers. -/
def selectedNeighborCenters (n : Nat) (S : V n → Bool) : List (C n) :=
  ((centers n).filter (fun c => S (center c))).flatMap (fun c => [prev c, next c])

theorem selected_neighbor_count (n : Nat) (S : V n → Bool) :
    (selectedNeighborCenters n S).length = 2 * (centers n).countP (fun c => S (center c)) := by
  unfold selectedNeighborCenters
  rw [List.length_flatMap, List.countP_eq_length_filter]
  generalize (centers n).filter (fun c => S (center c)) = xs
  induction xs with
  | nil => simp
  | cons x xs ih => simp at ih ⊢; omega

/-- Every unselected center is incident to an expensive module or is
adjacent on the auxiliary cycle to a selected center. -/
theorem center_cover (n : Nat) (S : V n → Bool) (h : Restrained endpoint S) :
    (centers n).filter (fun c => !S (center c)) ⊆
      expensiveEndpoints endpoint S (modules n) ++ selectedNeighborCenters n S := by
  intro c hc
  have hc' : S (center c) = false := by simpa using (List.mem_filter.mp hc).2
  obtain ⟨w,hw,ha⟩ := (h (center c) hc').2
  cases w with
  | center d => exact False.elim ha
  | body m x => exact False.elim ha
  | hub m p =>
    have he : endpoint m p = c := ha
    by_cases hex : expensive S m = true
    · apply List.mem_append_left
      apply List.mem_flatMap.mpr
      refine ⟨m,List.mem_filter.mpr ⟨modules_complete n m,hex⟩,?_⟩
      cases p <;> simp [← he]
    · have hcheap : cost S m ≤ 2 := by simp [expensive] at hex; omega
      have hm : isAffected S m = true := by cases p <;> simp_all [isAffected,affected]
      obtain ⟨q,hq⟩ := cheap_module_center endpoint S h m hm hcheap
      have hne : p ≠ q := by
        intro hh; subst q; rw [he,hc'] at hq; contradiction
      apply List.mem_append_right
      apply List.mem_flatMap.mpr
      refine ⟨endpoint m q,List.mem_filter.mpr ⟨centers_complete n _,hq⟩,?_⟩
      cases p <;> cases q <;> simp [endpoint] at he ⊢ <;> try contradiction
      · exact Or.inl (by rw [prev_next,he])
      · exact Or.inr (by rw [he])

theorem restrained_lower (n : Nat) (S : V n → Bool) (h : Restrained endpoint S) :
    2*(modules n).length + ((centers n).length+2)/3 ≤ card (centers n) (modules n) S := by
  have hsub := center_cover n S h
  have hn : ((centers n).filter (fun c => !S (center c))).Nodup := List.Nodup.sublist List.filter_sublist (centers_nodup n)
  have hcover := List.Nodup.length_le_of_subset hn hsub
  rw [List.length_append, endpoint_count, selected_neighbor_count] at hcover
  have hpart := centers_partition (centers n) S
  have hcost := sum_cost_lower endpoint S (restrained_dom h) (modules n)
  rw [card_formula]
  omega

def verts (n : Nat) : List (V n) := vertices (centers n) (modules n)

theorem verts_nodup (n : Nat) : (verts n).Nodup :=
  vertices_nodup _ _ (centers_nodup n) (modules_nodup n)

theorem verts_complete (n : Nat) (v : V n) : v ∈ verts n :=
  vertices_complete _ _ (centers_complete n) (modules_complete n) v

theorem verts_order (n : Nat) : (verts n).length = 57*(n+1) := by
  rw [verts, vertices_length, centers_length, modules_length]
  omega

def centerNeighbours {n : Nat} (i : C n) : List (V n) :=
  (List.finRange 4).map (fun j => hub (i,j) false) ++
  (List.finRange 4).map (fun j => hub (prev i,j) true)

theorem center_degree (n : Nat) (i : C n) : Degree endpoint (center i : V n) 8 := by
  refine ⟨centerNeighbours i, ?_, ?_, ?_⟩
  · rw [centerNeighbours, List.nodup_append]
    refine ⟨map_nodup _ (by intro a b h; injection h with h'; exact (Prod.mk.inj h').2) (List.nodup_finRange 4),
      map_nodup _ (by intro a b h; injection h with h'; exact (Prod.mk.inj h').2) (List.nodup_finRange 4), ?_⟩
    intro a ha b hb he
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp ha
    obtain ⟨k,_,rfl⟩ := List.mem_map.mp hb
    have hh := congrArg (fun v : V n => match v with | hub _ p => p | _ => false) he
    contradiction
  · simp [centerNeighbours]
  · intro w
    cases w with
    | center c => simp [centerNeighbours, Adj]
    | body m x => simp [centerNeighbours, Adj]
    | hub m p =>
      rcases m with ⟨a,j⟩
      cases p
      · simp [centerNeighbours, Adj, endpoint]; exact eq_comm
      · simp [centerNeighbours, Adj, endpoint]
        constructor
        · intro h; rw [← h, next_prev]
        · intro h; rw [← h, prev_next]

theorem regular (n : Nat) : ∀ v : V n, Degree endpoint v 8 := by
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

theorem center_step {n : Nat} (i : C n) : Reach (center i : V n) (center (next i)) :=
  Reach.step (show Adj endpoint (center i) (hub (i,0) false) from rfl) <|
  Reach.step (show Adj endpoint (hub (i,0) false) (hub (i,0) true) from ⟨rfl,by decide⟩) <|
  reach_edge (show Adj endpoint (hub (i,0) true) (center (next i)) from rfl)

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

theorem vertex_zero {n : Nat} (v : V n) : Reach (center 0 : V n) v := by
  cases v with
  | center i => exact center_zero i
  | hub m p => exact reach_trans (center_zero (endpoint m p)) (reach_edge rfl)
  | body m x =>
    exact reach_trans (center_zero (endpoint m (parity x))) <|
      Reach.step (show Adj endpoint (center (endpoint m (parity x))) (hub m (parity x)) from rfl) <|
      reach_edge (show Adj endpoint (hub m (parity x)) (body m x) from ⟨rfl,rfl⟩)

theorem connected (n : Nat) : ∀ v w : V n, Reach v w :=
  fun v w => reach_trans (reach_symm (vertex_zero v)) (vertex_zero w)

def selectedCount {n : Nat} (S : V n → Bool) : Nat := card (centers n) (modules n) S

theorem minimum_domination (n : Nat) :
    (∃ S : V n → Bool, Dominates endpoint S ∧ selectedCount S = 8*(n+1)) ∧
    (∀ S : V n → Bool, Dominates endpoint S → 8*(n+1) ≤ selectedCount S) := by
  refine ⟨⟨allHubs, total_dom (all_hubs_total endpoint (incident n)), ?_⟩, ?_⟩
  · rw [selectedCount, all_hubs_card, modules_length]; omega
  · intro S h
    have hl := dom_lower endpoint (centers n) (modules n) S h
    rw [modules_length] at hl
    unfold selectedCount
    omega

theorem minimum_total_domination (n : Nat) :
    (∃ S : V n → Bool, Total endpoint S ∧ selectedCount S = 8*(n+1)) ∧
    (∀ S : V n → Bool, Total endpoint S → 8*(n+1) ≤ selectedCount S) := by
  refine ⟨⟨allHubs, all_hubs_total endpoint (incident n), ?_⟩, ?_⟩
  · rw [selectedCount, all_hubs_card, modules_length]; omega
  · intro S h
    exact (minimum_domination n).2 S (total_dom h)

theorem minimum_restrained_domination (n : Nat) :
    (∃ S : V n → Bool, Restrained endpoint S ∧ selectedCount S = 8*(n+1)+(n+3)/3) ∧
    (∀ S : V n → Bool, Restrained endpoint S → 8*(n+1)+(n+3)/3 ≤ selectedCount S) := by
  refine ⟨⟨restrainedWitness centerChoice choose, restrained_witness endpoint centerChoice choose (chosen_incident n) (unchosen_incident n) (choice_opp n), ?_⟩, ?_⟩
  · rw [selectedCount, witness_card, modules_length, chosen_count]; omega
  · intro S h
    have hl := restrained_lower n S h
    rw [centers_length, modules_length] at hl
    unfold selectedCount
    omega

/-- Full literal connected, simple, 8-regular graph counterexample for each
positive t=n+1, with exact ordinary, total and restrained minima. -/
theorem family_exact (n : Nat) :
    (verts n).Nodup ∧ (∀ v : V n, v ∈ verts n) ∧ (verts n).length = 57*(n+1) ∧
    (∀ v w : V n, Adj endpoint v w → Adj endpoint w v) ∧
    (∀ v : V n, ¬ Adj endpoint v v) ∧ (∀ v : V n, Degree endpoint v 8) ∧
    (∀ v w : V n, Reach v w) ∧
    (∃ S : V n → Bool, Dominates endpoint S ∧ selectedCount S = 8*(n+1)) ∧
    (∀ S : V n → Bool, Dominates endpoint S → 8*(n+1) ≤ selectedCount S) ∧
    (∃ S : V n → Bool, Total endpoint S ∧ selectedCount S = 8*(n+1)) ∧
    (∀ S : V n → Bool, Total endpoint S → 8*(n+1) ≤ selectedCount S) ∧
    (∃ S : V n → Bool, Restrained endpoint S ∧ selectedCount S = 8*(n+1)+(n+3)/3) ∧
    (∀ S : V n → Bool, Restrained endpoint S → 8*(n+1)+(n+3)/3 ≤ selectedCount S) :=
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
end CycleHub8
