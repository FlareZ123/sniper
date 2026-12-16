import HubModules6

set_option warningAsError true
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace HubFamily6
open HubModules6

/-- Actual vertices of a paired-hub-module graph, with distinct sorts. -/
inductive Vertex (C M : Type) where
  | center : C → Vertex C M
  | hub : M → P → Vertex C M
  | body : M → B → Vertex C M
  deriving DecidableEq

open Vertex
variable {C M : Type}

/-- Each hub belongs to the special vertex given by endpoint; its other
neighbors are its mate and the matching group half of its own body. -/
def Adj (endpoint : M → Bool → C) : Vertex C M → Vertex C M → Prop
  | center c, hub m p => ∃ q, side p = some q ∧ endpoint m q = c
  | hub m p, center c => ∃ q, side p = some q ∧ endpoint m q = c
  | hub m p, hub n q => m = n ∧ mate p = q
  | hub m p, body n x => m = n ∧ group x = p
  | body n x, hub m p => m = n ∧ group x = p
  | body m x, body n y => m = n ∧ bodyAdj x y = true
  | _, _ => False

abbrev Selection (C M : Type) := Vertex C M → Bool

def Dominates (e : M → Bool → C) (S : Selection C M) : Prop :=
  ∀ v, S v = true ∨ ∃ w, S w = true ∧ Adj e v w

def Total (e : M → Bool → C) (S : Selection C M) : Prop :=
  ∀ v, ∃ w, S w = true ∧ Adj e v w

def Restrained (e : M → Bool → C) (S : Selection C M) : Prop :=
  ∀ v, S v = false → (∃ w, S w = true ∧ Adj e v w) ∧ (∃ w, S w = false ∧ Adj e v w)

theorem total_dom {e : M → Bool → C} {S : Selection C M} (h : Total e S) : Dominates e S :=
  fun v => Or.inr (h v)

theorem restrained_dom {e : M → Bool → C} {S : Selection C M} (h : Restrained e S) : Dominates e S := by
  intro v
  cases hv : S v
  · exact Or.inr (h v hv).1
  · exact Or.inl rfl

theorem adj_symm (e : M → Bool → C) : ∀ v w, Adj e v w → Adj e w v := by
  intro v w h
  cases v <;> cases w <;> simp [Adj] at h ⊢
  · exact h
  · exact h
  · exact ⟨h.1.symm, by rw [← h.2,mate_inv]⟩
  · exact h
  · exact h
  · exact ⟨h.1.symm, by rw [body_symm]; exact h.2⟩

theorem adj_irrefl (e : M → Bool → C) : ∀ v, ¬ Adj e v v := by
  intro v
  cases v <;> simp [Adj, body_irrefl,mate_ne]

def selectedBody (S : Selection C M) (m : M) : List B :=
  (List.finRange 18).filter (fun x => S (body m x))

def moduleVertices (m : M) : List (Vertex C M) :=
  (List.finRange 4).map (hub m) ++ (List.finRange 18).map (body m)

def vertices (cs : List C) (ms : List M) : List (Vertex C M) :=
  cs.map center ++ ms.flatMap moduleVertices

def card (cs : List C) (ms : List M) (S : Selection C M) : Nat :=
  (vertices cs ms).countP S

def cost (S : Selection C M) (m : M) : Nat :=
  hubCount (fun p=>S (hub m p)) + (selectedBody S m).length

def isAffected (S : Selection C M) (m : M) : Bool :=
  affected (fun p=>S (hub m p))

theorem module_cost_literal (e : M → Bool → C) (S : Selection C M) (h : Dominates e S) (m : M) :
    4 + boolCount (isAffected S m) ≤ cost S m := by
  apply module_cost
  intro x hx
  have hm : S (hub m (group x)) = false := hx
  rcases h (body m x) with hs | ⟨w, hw, hadj⟩
  · exact ⟨x, List.mem_filter.mpr ⟨List.mem_finRange x, hs⟩, Or.inl rfl⟩
  · cases w with
    | center c => exact False.elim hadj
    | hub n p =>
      rcases hadj with ⟨en, ep⟩
      subst n
      subst p
      rw [hm] at hw
      contradiction
    | body n y =>
      rcases hadj with ⟨en, ey⟩
      subst n
      exact ⟨y, List.mem_filter.mpr ⟨List.mem_finRange y, hw⟩, Or.inr ey⟩

theorem module_card (S : Selection C M) (m : M) :
    (moduleVertices m).countP S = cost S m := by
  rw [moduleVertices,List.countP_append,List.countP_map,List.countP_map]
  simp [cost,hubCount,selectedBody,← List.countP_eq_length_filter,Function.comp_def]

theorem card_formula (cs : List C) (ms : List M) (S : Selection C M) :
    card cs ms S = cs.countP (fun c => S (center c)) + (ms.map (cost S)).sum := by
  rw [card, vertices, List.countP_append, List.countP_map, List.countP_flatMap]
  simp only [Function.comp_def, module_card]

theorem sum_cost_lower (e : M → Bool → C) (S : Selection C M) (h : Dominates e S) (ms : List M) :
    4 * ms.length + ms.countP (isAffected S) ≤ (ms.map (cost S)).sum := by
  induction ms with
  | nil => simp
  | cons m ms ih =>
    have hm := module_cost_literal e S h m
    simp only [List.length_cons, List.countP_cons, List.map_cons, List.sum_cons]
    unfold boolCount at hm
    omega

theorem dom_lower (e : M → Bool → C) (cs : List C) (ms : List M) (S : Selection C M)
    (h : Dominates e S) : 4 * ms.length ≤ card cs ms S := by
  have hm := sum_cost_lower e S h ms
  rw [card_formula]
  omega

def affectedEndpoints (e : M → Bool → C) (S : Selection C M) (ms : List M) : List C :=
  (ms.filter (isAffected S)).flatMap (fun m => [e m false,e m true])

theorem endpoint_count (e : M → Bool → C) (S : Selection C M) (ms : List M) :
    (affectedEndpoints e S ms).length = 2 * ms.countP (isAffected S) := by
  unfold affectedEndpoints
  rw [List.length_flatMap, List.countP_eq_length_filter]
  generalize ms.filter (isAffected S) = xs
  induction xs with
  | nil => simp
  | cons x xs ih => simp at ih ⊢; omega

theorem center_cover (e : M → Bool → C) (cs : List C) (ms : List M) (S : Selection C M)
    (h : Restrained e S) (hms : ∀ m : M, m ∈ ms) :
    cs.filter (fun c => !S (center c)) ⊆ affectedEndpoints e S ms := by
  intro c hc
  have hf := (List.mem_filter.mp hc).2
  have hc' : S (center c) = false := by simpa using hf
  obtain ⟨w, hw, ha⟩ := (h (center c) hc').2
  cases w with
  | center d => exact False.elim ha
  | body m x => exact False.elim ha
  | hub m p =>
    have hm : isAffected S m = true := List.any_eq_true.mpr ⟨p,List.mem_finRange p,by simp [hw]⟩
    apply List.mem_flatMap.mpr
    refine ⟨m,List.mem_filter.mpr ⟨hms m,hm⟩,?_⟩
    obtain ⟨q,_,he⟩ := ha
    cases q <;> simp [← he]

theorem centers_partition (cs : List C) (S : Selection C M) :
    cs.length = cs.countP (fun c => S (center c)) + (cs.filter (fun c => !S (center c))).length := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    cases h : S (center c) <;> simp [h, ih] <;> omega

theorem restrained_lower (e : M → Bool → C) (cs : List C) (ms : List M) (S : Selection C M)
    (h : Restrained e S) (hcs : cs.Nodup) (hms : ∀ m : M, m ∈ ms) :
    4 * ms.length + (cs.length + 1)/2 ≤ card cs ms S := by
  have hsub := center_cover e cs ms S h hms
  have hn : (cs.filter (fun c => !S (center c))).Nodup := List.Nodup.sublist List.filter_sublist hcs
  have hcover := List.Nodup.length_le_of_subset hn hsub
  rw [endpoint_count] at hcover
  have hpart := centers_partition cs S
  have hcost := sum_cost_lower e S (restrained_dom h) ms
  rw [card_formula]
  omega

/-- All four hubs form a total dominating set. -/
def allHubs : Selection C M
  | hub _ _ => true
  | _ => false

def sideHub (q : Bool) : P := if q then 1 else 0
theorem sideHub_side (q : Bool) : side (sideHub q)=some q := by cases q <;> decide
theorem sideHub_low (q : Bool) : (sideHub q).val<2 := by cases q <;> decide

theorem all_hubs_total (e : M → Bool → C) (incident : ∀ c : C, ∃ m q, e m q = c) : Total e allHubs := by
  intro v
  cases v with
  | center c => obtain ⟨m,q,h⟩ := incident c; exact ⟨hub m (sideHub q),rfl,⟨q,sideHub_side q,h⟩⟩
  | hub m p => exact ⟨hub m (mate p),rfl,rfl,rfl⟩
  | body m x => exact ⟨hub m (group x),rfl,rfl,rfl⟩

theorem hubCount_all : hubCount (fun _=>true)=4 := by decide

theorem all_hubs_card (cs : List C) (ms : List M) : card cs ms (allHubs : Selection C M) = 4*ms.length := by
  rw [card_formula]
  simp only [allHubs,List.countP_false,Function.const_apply]
  have hm : ∀ m : M, cost (allHubs : Selection C M) m = 4 := by
    intro m; simp [cost,allHubs,hubCount_all,selectedBody]
  induction ms with
  | nil => simp
  | cons m ms ih => simp [hm] at *; omega

/-- In a chosen module omit just the first two hubs and insert the triple. -/
def restrainedWitness (choose : M → Bool) : Selection C M
  | center _ => false
  | hub m p => !choose m || decide (2≤p.val)
  | body m x => choose m && triple.contains x

theorem mate_low : ∀ p : P, p.val<2 → (mate p).val<2 := by decide

theorem restrained_witness (e : M → Bool → C) (choose : M → Bool)
    (chosen : ∀ c : C, ∃ m q, choose m=true ∧ e m q=c)
    (unchosen : ∀ c : C, ∃ m q, choose m=false ∧ e m q=c) :
    Restrained e (restrainedWitness choose) := by
  intro v hv
  cases v with
  | center c =>
    obtain ⟨m,q,hm,he⟩ := chosen c
    obtain ⟨n,r,hn,hf⟩ := unchosen c
    exact ⟨⟨hub n (sideHub r),by simp [restrainedWitness,hn],⟨r,sideHub_side r,hf⟩⟩,
      ⟨hub m (sideHub q),by simp [restrainedWitness,hm,Nat.not_le_of_lt (sideHub_low q)],⟨q,sideHub_side q,he⟩⟩⟩
  | hub m p =>
    have hp : choose m=true ∧ p.val<2 := by simpa [restrainedWitness,Nat.not_le] using hv
    obtain ⟨y,hy,hg⟩ := triple_meets p hp.2
    exact ⟨⟨body m y,by simp [restrainedWitness,hp.1,hy],rfl,hg⟩,
      ⟨hub m (mate p),by simp [restrainedWitness,hp.1,Nat.not_le_of_lt (mate_low p hp.2)],rfl,rfl⟩⟩
  | body m x =>
    cases hm : choose m
    · obtain ⟨y,hy⟩ := body_has_neighbor x
      exact ⟨⟨hub m (group x),by simp [restrainedWitness,hm],rfl,rfl⟩,
        ⟨body m y,by simp [restrainedWitness,hm],rfl,hy⟩⟩
    · have hx : x∉triple := by simpa [restrainedWitness,hm] using hv
      obtain ⟨z,hz,haz⟩ := triple_nonisolate x hx
      refine ⟨?_,⟨body m z,by simp [restrainedWitness,hm,hz],rfl,haz⟩⟩
      by_cases hg : (group x).val<2
      · obtain ⟨y,hy,hd⟩ := triple_cover x hg
        have ha : bodyAdj x y=true := hd.resolve_left (by intro h; exact hx (h ▸ hy))
        exact ⟨body m y,by simp [restrainedWitness,hm,hy],rfl,ha⟩
      · exact ⟨hub m (group x),by simp [restrainedWitness,hm,Nat.le_of_not_gt hg],rfl,rfl⟩

theorem hubCount_high : hubCount (fun p=>decide (2≤p.val))=2 := by decide

theorem witness_module_cost (choose : M → Bool) (m : M) :
    cost (restrainedWitness choose : Selection C M) m = 4 + boolCount (choose m) := by
  cases hm : choose m
  · simp [cost,boolCount,restrainedWitness,hm,selectedBody,hubCount_all]
  · simp [cost,boolCount,restrainedWitness,hm,selectedBody,hubCount_high]
    decide

theorem witness_card (cs : List C) (ms : List M) (choose : M → Bool) :
    card cs ms (restrainedWitness choose) = 4*ms.length + ms.countP choose := by
  rw [card_formula]
  simp only [restrainedWitness,List.countP_false,Function.const_apply,Nat.zero_add]
  induction ms with
  | nil => simp
  | cons m ms ih =>
    simp only [List.map_cons,List.sum_cons,List.length_cons,List.countP_cons,witness_module_cost]
    unfold boolCount
    omega

#print axioms adj_symm
#print axioms adj_irrefl
#print axioms module_cost_literal
#print axioms dom_lower
#print axioms restrained_lower
#print axioms all_hubs_total
#print axioms all_hubs_card
#print axioms restrained_witness
#print axioms witness_card

/-- An injective image of a nodup list is nodup. -/
theorem map_nodup {A B' : Type} (f : A → B') (hf : Function.Injective f)
    {xs : List A} (hx : xs.Nodup) : (xs.map f).Nodup := by
  apply List.pairwise_map.mpr
  exact hx.imp (fun hne he => hne (hf he))

theorem module_vertices_nodup (m : M) : (moduleVertices m : List (Vertex C M)).Nodup := by
  rw [moduleVertices,List.nodup_append]
  refine ⟨map_nodup (hub m) (by intro a b h; injection h) (List.nodup_finRange 4),
    map_nodup (body m) (by intro a b h; injection h) (List.nodup_finRange 18),?_⟩
  intro a ha b hb he
  obtain ⟨p,_,rfl⟩ := List.mem_map.mp ha
  obtain ⟨x,_,rfl⟩ := List.mem_map.mp hb
  contradiction

def modLabel : Vertex C M → Option M
  | center _ => none
  | hub m _ => some m
  | body m _ => some m

theorem member_module_label (m : M) (v : Vertex C M) (h : v∈moduleVertices m) : modLabel v=some m := by
  simp only [moduleVertices,List.mem_append,List.mem_map] at h
  rcases h with ⟨p,_,rfl⟩|⟨x,_,rfl⟩ <;> rfl

theorem vertices_nodup (cs : List C) (ms : List M) (hc : cs.Nodup) (hm : ms.Nodup) :
    (vertices cs ms).Nodup := by
  rw [vertices, List.nodup_append]
  refine ⟨map_nodup center (by intro a b h; injection h) hc, ?_, ?_⟩
  · apply List.pairwise_flatMap.mpr
    refine ⟨fun m _ => module_vertices_nodup m, ?_⟩
    apply hm.imp
    intro m n hne x hx y hy he
    have hl := member_module_label m x hx
    have hr := member_module_label n y hy
    rw [he, hr] at hl
    exact hne (Option.some.inj hl).symm
  · intro a ha b hb he
    obtain ⟨c,_,rfl⟩ := List.mem_map.mp ha
    obtain ⟨m,_,hb⟩ := List.mem_flatMap.mp hb
    subst b
    have h := member_module_label m (center c) hb
    contradiction

theorem vertices_complete (cs : List C) (ms : List M) (hc : ∀ c : C, c ∈ cs) (hm : ∀ m : M, m ∈ ms) :
    ∀ v : Vertex C M, v ∈ vertices cs ms := by
  intro v
  cases v with
  | center c => exact List.mem_append_left _ (List.mem_map.mpr ⟨c,hc c,rfl⟩)
  | hub m p =>
    apply List.mem_append_right _
    apply List.mem_flatMap.mpr
    refine ⟨m,hm m,?_⟩
    simp [moduleVertices]
  | body m x =>
    apply List.mem_append_right _
    exact List.mem_flatMap.mpr ⟨m,hm m,by simp [moduleVertices]⟩

theorem vertices_length (cs : List C) (ms : List M) : (vertices cs ms).length = cs.length + 22*ms.length := by
  simp only [vertices, List.length_append, List.length_map, List.length_flatMap]
  congr 1
  induction ms with
  | nil => simp
  | cons m ms ih => simp [moduleVertices] at ih ⊢; omega

/-- A list certificate for degree: an exact duplicate-free enumeration of
all open neighbours, with its cardinality. -/
def Degree (e : M → Bool → C) (v : Vertex C M) (d : Nat) : Prop :=
  ∃ ns : List (Vertex C M), ns.Nodup ∧ ns.length = d ∧ ∀ w, w ∈ ns ↔ Adj e v w

def centerNeighbours (e : M → Bool → C) (m : M) (p : P) : List (Vertex C M) :=
  match side p with
  | none => []
  | some q => [center (e m q)]

def hubNeighbours (e : M → Bool → C) (m : M) (p : P) : List (Vertex C M) :=
  centerNeighbours e m p ++ [hub m (mate p)] ++
    ((List.finRange 18).filter (fun x=>group x==p)).map (body m)

def bodyNeighbours (m : M) (x : B) : List (Vertex C M) :=
  hub m (group x) :: ((List.finRange 18).filter (bodyAdj x)).map (body m)

theorem side_size : ∀ p : P, (side p).isSome.toNat + (if p.val<2 then 4 else 5) = 5 := by decide

theorem hub_degree (e : M → Bool → C) (m : M) (p : P) : Degree e (hub m p) 6 := by
  refine ⟨hubNeighbours e m p,?_,?_,?_⟩
  · unfold hubNeighbours
    have hb : (((List.finRange 18).filter (fun x=>group x==p)).map (body m) : List (Vertex C M)).Nodup :=
      map_nodup (body m) (by intro x y h; injection h) (List.Nodup.sublist List.filter_sublist (List.nodup_finRange 18))
    cases hs:side p <;> simp [centerNeighbours,hs,List.nodup_append,hb]
  · have hp : p=0 ∨ p=1 ∨ p=2 ∨ p=3 := (by decide : ∀ p : P, p=0 ∨ p=1 ∨ p=2 ∨ p=3) p
    rcases hp with rfl|rfl|rfl|rfl <;> simp only [hubNeighbours,centerNeighbours,List.length_append,List.length_cons,List.length_nil,List.length_map,group_degree] <;> rfl
  · intro w
    cases w with
    | center c =>
      cases hs:side p <;> simp [hubNeighbours,centerNeighbours,hs,Adj] <;> grind
    | hub n q =>
      cases hs:side p <;> simp [hubNeighbours,centerNeighbours,hs,Adj] <;> grind
    | body n x =>
      cases hs:side p <;> simp [hubNeighbours,centerNeighbours,hs,Adj,and_comm]

theorem body_degree_literal (e : M → Bool → C) (m : M) (x : B) : Degree e (body m x) 6 := by
  refine ⟨bodyNeighbours m x,?_,?_,?_⟩
  · simp only [bodyNeighbours,List.nodup_cons,List.mem_map]
    refine ⟨by simp,?_⟩
    apply map_nodup (body m) (by intro a b h; injection h)
    exact List.Nodup.sublist List.filter_sublist (List.nodup_finRange 18)
  · simp only [bodyNeighbours,List.length_cons,List.length_map,body_degree]
  · intro w
    cases w with
    | center c => simp [bodyNeighbours,Adj]
    | hub n p => simp [bodyNeighbours,Adj]; intro _; exact eq_comm
    | body n y => simp [bodyNeighbours,Adj,and_comm]

#print axioms vertices_nodup
#print axioms vertices_complete
#print axioms vertices_length
#print axioms hub_degree
#print axioms body_degree_literal
end HubFamily6
