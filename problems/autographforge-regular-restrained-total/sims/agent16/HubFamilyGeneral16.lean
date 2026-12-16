import HubModulesGeneral16

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace HubFamilyGeneral16
open HubModulesGeneral16
open HubModulesGeneral16.BodySpec (parity_degree body_degree triple_dominates triple_meets_halves body_nonisolate_after_triple triple_filter_count body_has_neighbor)

/-- Actual vertices of a paired-hub-module graph, with distinct sorts. -/
inductive Vertex (C M B : Type) where
  | center : C → Vertex C M B
  | hub : M → Bool → Vertex C M B
  | body : M → B → Vertex C M B
  deriving DecidableEq

open Vertex
variable {C M B : Type} [DecidableEq B] [BodySpec B]

/-- Each hub belongs to the special vertex given by endpoint; its other
neighbors are its mate and the matching parity half of its own body. -/
def Adj (endpoint : M → Bool → C) : Vertex C M B → Vertex C M B → Prop
  | center c, hub m p => endpoint m p = c
  | hub m p, center c => endpoint m p = c
  | hub m p, hub n q => m = n ∧ p ≠ q
  | hub m p, body n x => m = n ∧ parity x = p
  | body n x, hub m p => m = n ∧ parity x = p
  | body m x, body n y => m = n ∧ bodyAdj x y = true
  | _, _ => False

abbrev Selection (C M B : Type) := Vertex C M B → Bool

def Dominates (e : M → Bool → C) (S : Selection C M B) : Prop :=
  ∀ v, S v = true ∨ ∃ w, S w = true ∧ Adj e v w

def Total (e : M → Bool → C) (S : Selection C M B) : Prop :=
  ∀ v, ∃ w, S w = true ∧ Adj e v w

def Restrained (e : M → Bool → C) (S : Selection C M B) : Prop :=
  ∀ v, S v = false → (∃ w, S w = true ∧ Adj e v w) ∧ (∃ w, S w = false ∧ Adj e v w)

theorem total_dom {e : M → Bool → C} {S : Selection C M B} (h : Total e S) : Dominates e S :=
  fun v => Or.inr (h v)

theorem restrained_dom {e : M → Bool → C} {S : Selection C M B} (h : Restrained e S) : Dominates e S := by
  intro v
  cases hv : S v
  · exact Or.inr (h v hv).1
  · exact Or.inl rfl

theorem body_symm : ∀ x y : B, bodyAdj x y = bodyAdj y x := by
  intro x y
  unfold bodyAdj complement H
  rw [BodySpec.H_symmetric x y]
  by_cases h : x = y
  · subst y; rfl
  · simp [h, Ne.symm h]

theorem body_irrefl : ∀ x : B, bodyAdj x x = false := by intro x; simp [bodyAdj,complement]

theorem adj_symm (e : M → Bool → C) : ∀ v w : Vertex C M B, Adj e v w → Adj e w v := by
  intro v w h
  cases v <;> cases w <;> simp [Adj] at h ⊢
  · exact h
  · exact h
  · exact ⟨h.1.symm, Ne.symm h.2⟩
  · exact h
  · exact h
  · exact ⟨h.1.symm, by rw [body_symm]; exact h.2⟩

theorem adj_irrefl (e : M → Bool → C) : ∀ v : Vertex C M B, ¬ Adj e v v := by
  intro v
  cases v <;> simp [Adj, body_irrefl]

def selectedBody (S : Selection C M B) (m : M) : List B :=
  (bodyVerts B).filter (fun x => S (body m x))

def moduleVertices (m : M) : List (Vertex C M B) :=
  hub m false :: hub m true :: (bodyVerts B).map (body m)

def vertices (cs : List C) (ms : List M) : List (Vertex C M B) :=
  cs.map center ++ ms.flatMap moduleVertices

def card (cs : List C) (ms : List M) (S : Selection C M B) : Nat :=
  (vertices cs ms).countP S

def cost (S : Selection C M B) (m : M) : Nat :=
  boolCount (S (hub m false)) + boolCount (S (hub m true)) + (selectedBody S m).length

def isAffected (S : Selection C M B) (m : M) : Bool :=
  affected (S (hub m false)) (S (hub m true))

theorem module_cost_literal (e : M → Bool → C) (S : Selection C M B) (h : Dominates e S) (m : M) :
    2 + boolCount (isAffected S m) ≤ cost S m := by
  apply module_cost
  intro x hx
  have hm : S (hub m (parity x)) = false := by
    cases hpar : parity x <;> simpa [hpar] using hx
  rcases h (body m x) with hs | ⟨w, hw, hadj⟩
  · exact ⟨x, List.mem_filter.mpr ⟨BodySpec.verts_complete x, hs⟩, Or.inl rfl⟩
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
      exact ⟨y, List.mem_filter.mpr ⟨BodySpec.verts_complete y, hw⟩, Or.inr ey⟩

theorem module_card (S : Selection C M B) (m : M) :
    (moduleVertices m).countP S = cost S m := by
  simp [moduleVertices, cost, List.countP_cons, List.countP_map, selectedBody,
    boolCount, ← List.countP_eq_length_filter, Function.comp_def]
  omega

theorem card_formula (cs : List C) (ms : List M) (S : Selection C M B) :
    card cs ms S = cs.countP (fun c => S (center c)) + (ms.map (cost S)).sum := by
  rw [card, vertices, List.countP_append, List.countP_map, List.countP_flatMap]
  simp only [Function.comp_def, module_card]

theorem sum_cost_lower (e : M → Bool → C) (S : Selection C M B) (h : Dominates e S) (ms : List M) :
    2 * ms.length + ms.countP (isAffected S) ≤ (ms.map (cost S)).sum := by
  induction ms with
  | nil => simp
  | cons m ms ih =>
    have hm := module_cost_literal e S h m
    simp only [List.length_cons, List.countP_cons, List.map_cons, List.sum_cons]
    unfold boolCount at hm
    omega

theorem dom_lower (e : M → Bool → C) (cs : List C) (ms : List M) (S : Selection C M B)
    (h : Dominates e S) : 2 * ms.length ≤ card cs ms S := by
  have hm := sum_cost_lower e S h ms
  rw [card_formula]
  omega

def affectedEndpoints (e : M → Bool → C) (S : Selection C M B) (ms : List M) : List C :=
  (ms.filter (isAffected S)).flatMap (fun m => [e m false,e m true])

theorem endpoint_count (e : M → Bool → C) (S : Selection C M B) (ms : List M) :
    (affectedEndpoints e S ms).length = 2 * ms.countP (isAffected S) := by
  unfold affectedEndpoints
  rw [List.length_flatMap, List.countP_eq_length_filter]
  generalize ms.filter (isAffected S) = xs
  induction xs with
  | nil => simp
  | cons x xs ih => simp at ih ⊢; omega

theorem center_cover (e : M → Bool → C) (cs : List C) (ms : List M) (S : Selection C M B)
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
    have hm : isAffected S m = true := by
      cases p <;> simp_all [isAffected, affected]
    apply List.mem_flatMap.mpr
    refine ⟨m, List.mem_filter.mpr ⟨hms m, hm⟩, ?_⟩
    change e m p = c at ha
    cases p <;> simp [← ha]

theorem centers_partition (cs : List C) (S : Selection C M B) :
    cs.length = cs.countP (fun c => S (center c)) + (cs.filter (fun c => !S (center c))).length := by
  induction cs with
  | nil => simp
  | cons c cs ih =>
    cases h : S (center c) <;> simp [h, ih] <;> omega

theorem restrained_lower (e : M → Bool → C) (cs : List C) (ms : List M) (S : Selection C M B)
    (h : Restrained e S) (hcs : cs.Nodup) (hms : ∀ m : M, m ∈ ms) :
    2 * ms.length + (cs.length + 1)/2 ≤ card cs ms S := by
  have hsub := center_cover e cs ms S h hms
  have hn : (cs.filter (fun c => !S (center c))).Nodup := List.Nodup.sublist List.filter_sublist hcs
  have hcover := List.Nodup.length_le_of_subset hn hsub
  rw [endpoint_count] at hcover
  have hpart := centers_partition cs S
  have hcost := sum_cost_lower e S (restrained_dom h) ms
  rw [card_formula]
  omega

/-- All hubs form a total dominating set. -/
def allHubs : Selection C M B
  | hub _ _ => true
  | _ => false

theorem all_hubs_total (e : M → Bool → C) (incident : ∀ c : C, ∃ m p, e m p = c) : Total e (allHubs : Selection C M B) := by
  intro v
  cases v with
  | center c => obtain ⟨m,p,h⟩ := incident c; exact ⟨hub m p, rfl, h⟩
  | hub m p => exact ⟨hub m (!p), rfl, rfl, by cases p <;> decide⟩
  | body m x => exact ⟨hub m (parity x), rfl, rfl, rfl⟩

theorem all_hubs_card (cs : List C) (ms : List M) : card cs ms (allHubs : Selection C M B) = 2*ms.length := by
  rw [card_formula]
  simp only [allHubs, List.countP_false, Function.const_apply]
  have hm : ∀ m : M, cost (allHubs : Selection C M B) m = 2 := by
    intro m; simp [cost, allHubs, boolCount, selectedBody]
  induction ms with
  | nil => simp
  | cons m ms ih => simp [hm] at *; omega

/-- Replace both hubs of every chosen module by the body triple. -/
def restrainedWitness (choose : M → Bool) : Selection C M B
  | center _ => false
  | hub m _ => !choose m
  | body m x => choose m && (triple B).contains x


theorem triple_not_member_iff (x : B) : (triple B).contains x = false ↔ x ∉ triple B := by
  simp

theorem restrained_witness (e : M → Bool → C) (choose : M → Bool)
    (chosen : ∀ c : C, ∃ m p, choose m = true ∧ e m p = c)
    (unchosen : ∀ c : C, ∃ m p, choose m = false ∧ e m p = c) :
    Restrained e (restrainedWitness choose : Selection C M B) := by
  intro v hv
  cases v with
  | center c =>
    obtain ⟨m,p,hm,he⟩ := chosen c
    obtain ⟨n,q,hn,hf⟩ := unchosen c
    exact ⟨⟨hub n q, by simp [restrainedWitness,hn], hf⟩, ⟨hub m p, by simp [restrainedWitness,hm], he⟩⟩
  | hub m p =>
    have hm : choose m = true := by simpa [restrainedWitness] using hv
    obtain ⟨y,hy,hp⟩ := triple_meets_halves (B:=B) p
    refine ⟨⟨body m y, by simp [restrainedWitness, hm, hy], rfl, hp⟩, ?_⟩
    exact ⟨hub m (!p), by simp [restrainedWitness, hm], rfl, by cases p <;> decide⟩
  | body m x =>
    cases hm : choose m
    · obtain ⟨y,hy⟩ := body_has_neighbor x
      exact ⟨⟨hub m (parity x), by simp [restrainedWitness,hm], rfl,rfl⟩,
        ⟨body m y, by simp [restrainedWitness,hm],rfl,hy⟩⟩
    · have hx : x ∉ triple B := by simpa [restrainedWitness, hm] using hv
      obtain ⟨y,hy,hd⟩ := triple_dominates x
      have hadj : bodyAdj x y = true := hd.resolve_left (by intro h; exact hx (h ▸ hy))
      obtain ⟨z,hz,haz⟩ := body_nonisolate_after_triple x hx
      exact ⟨⟨body m y, by simp [restrainedWitness,hm,hy],rfl,hadj⟩,
        ⟨body m z, by simp [restrainedWitness,hm,hz],rfl,haz⟩⟩


theorem witness_module_cost (choose : M → Bool) (m : M) :
    cost (restrainedWitness choose : Selection C M B) m = 2 + boolCount (choose m) := by
  cases hm : choose m
  · simp [cost, boolCount, restrainedWitness, hm, selectedBody]
  · simp [cost, boolCount, restrainedWitness, hm, selectedBody, triple_filter_count]

theorem witness_card (cs : List C) (ms : List M) (choose : M → Bool) :
    card cs ms (restrainedWitness choose : Selection C M B) = 2*ms.length + ms.countP choose := by
  rw [card_formula]
  simp only [restrainedWitness, List.countP_false, Function.const_apply, Nat.zero_add]
  induction ms with
  | nil => simp
  | cons m ms ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, List.countP_cons, witness_module_cost]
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

theorem module_vertices_nodup (m : M) : (moduleVertices m : List (Vertex C M B)).Nodup := by
  simp only [moduleVertices, List.nodup_cons, List.mem_cons, List.mem_map]
  refine ⟨?_, ?_, ?_⟩
  · simp
  · simp
  · apply map_nodup (body m) _ (BodySpec.verts_nodup (B:=B))
    intro x y he
    injection he

def modLabel : Vertex C M B → Option M
  | center _ => none
  | hub m _ => some m
  | body m _ => some m

theorem member_module_label (m : M) (v : Vertex C M B) (h : v ∈ moduleVertices m) : modLabel v = some m := by
  simp only [moduleVertices, List.mem_cons, List.mem_map] at h
  rcases h with h | h | ⟨x,hx,h⟩
  · subst v; rfl
  · subst v; rfl
  · subst v; rfl

theorem vertices_nodup (cs : List C) (ms : List M) (hc : cs.Nodup) (hm : ms.Nodup) :
    (vertices cs ms : List (Vertex C M B)).Nodup := by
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
    ∀ v : Vertex C M B, v ∈ vertices cs ms := by
  intro v
  cases v with
  | center c => exact List.mem_append_left _ (List.mem_map.mpr ⟨c,hc c,rfl⟩)
  | hub m p =>
    apply List.mem_append_right _
    apply List.mem_flatMap.mpr
    refine ⟨m,hm m,?_⟩
    cases p <;> simp [moduleVertices]
  | body m x =>
    apply List.mem_append_right _
    exact List.mem_flatMap.mpr ⟨m,hm m,by simp [moduleVertices,BodySpec.verts_complete]⟩

theorem vertices_length (cs : List C) (ms : List M) : (vertices cs ms : List (Vertex C M B)).length = cs.length + (2*half B+2)*ms.length := by
  simp only [vertices, List.length_append, List.length_map, List.length_flatMap]
  congr 1
  induction ms with
  | nil => simp
  | cons m ms ih => simp [moduleVertices,BodySpec.verts_length,half,Nat.mul_add] at ih ⊢; omega

/-- A list certificate for degree: an exact duplicate-free enumeration of
all open neighbours, with its cardinality. -/
def Degree (e : M → Bool → C) (v : Vertex C M B) (d : Nat) : Prop :=
  ∃ ns : List (Vertex C M B), ns.Nodup ∧ ns.length = d ∧ ∀ w, w ∈ ns ↔ Adj e v w

def hubNeighbours (e : M → Bool → C) (m : M) (p : Bool) : List (Vertex C M B) :=
  center (e m p) :: hub m (!p) ::
    ((bodyVerts B).filter (fun x => parity x == p)).map (body m)

def bodyNeighbours (m : M) (x : B) : List (Vertex C M B) :=
  hub m (parity x) :: ((bodyVerts B).filter (bodyAdj x)).map (body m)

theorem hub_degree (e : M → Bool → C) (m : M) (p : Bool) : Degree e (hub m p : Vertex C M B) (half B+2) := by
  refine ⟨hubNeighbours e m p, ?_, ?_, ?_⟩
  · simp only [hubNeighbours, List.nodup_cons, List.mem_cons, List.mem_map]
    refine ⟨by simp, by simp, ?_⟩
    apply map_nodup (body m) (by intro x y h; injection h)
    exact List.Nodup.sublist List.filter_sublist (BodySpec.verts_nodup (B:=B))
  · simp only [hubNeighbours, List.length_cons, List.length_map, parity_degree]
  · intro w
    cases w with
    | center c => simp [hubNeighbours, Adj]; exact eq_comm
    | hub n q => cases p <;> cases q <;> simp [hubNeighbours, Adj] <;> exact eq_comm
    | body n x =>
      simp [hubNeighbours, Adj, and_comm, BodySpec.verts_complete]
      constructor
      · rintro ⟨a,⟨he,rfl⟩,hp⟩; exact ⟨he,hp⟩
      · rintro ⟨he,hp⟩; exact ⟨x,⟨he,rfl⟩,hp⟩

theorem body_degree_literal (e : M → Bool → C) (m : M) (x : B) : Degree e (body m x) (half B+2) := by
  refine ⟨bodyNeighbours m x, ?_, ?_, ?_⟩
  · simp only [bodyNeighbours, List.nodup_cons, List.mem_map]
    refine ⟨by simp, ?_⟩
    apply map_nodup (body m) (by intro a b h; injection h)
    exact List.Nodup.sublist List.filter_sublist (BodySpec.verts_nodup (B:=B))
  · simp only [bodyNeighbours, List.length_cons, List.length_map, body_degree]
  · intro w
    cases w with
    | center c => simp [bodyNeighbours, Adj]
    | hub n p => simp [bodyNeighbours, Adj]; intro _; exact eq_comm
    | body n y =>
      simp [bodyNeighbours, Adj, and_comm, BodySpec.verts_complete]
      constructor
      · rintro ⟨a,⟨he,rfl⟩,hp⟩; exact ⟨he,hp⟩
      · rintro ⟨he,hp⟩; exact ⟨y,⟨he,rfl⟩,hp⟩

#print axioms vertices_nodup
#print axioms vertices_complete
#print axioms vertices_length
#print axioms hub_degree
#print axioms body_degree_literal
end HubFamilyGeneral16
