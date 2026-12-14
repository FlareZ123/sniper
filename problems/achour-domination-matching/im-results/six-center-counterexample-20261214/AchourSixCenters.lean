import Std

/-
24-vertex counterexample to Achour's degree--independent-domination bound.
The generic list-certificate and domination machinery is adapted from
Agent 24's Achour24.lean (blob d602d9e0106b5c47d8f56931f088a879716c8263).
The graph, three-block certificate, and matching witness are new here.
No external libraries or unproved axioms are required.
-/
namespace AchourSixCenters
abbrev Edge := Nat × Nat

def touch (a b : Edge) : Bool :=
  a.1 == b.1 || a.1 == b.2 || a.2 == b.1 || a.2 == b.2

theorem touchSymm (a b : Edge) : touch a b = touch b a := by
  simp [touch, BEq.comm, Bool.or_comm, Bool.or_left_comm]

def selected (E : List Edge) (s : Edge → Bool) := E.filter s

def matching (E : List Edge) (s : Edge → Bool) : Prop :=
  ∀ a b, a ∈ E → b ∈ E → s a = true → s b = true → a ≠ b → touch a b = false

def maximal (E : List Edge) (s : Edge → Bool) : Prop :=
  matching E s ∧ ∀ t : Edge → Bool, matching E t →
    (∀ a, a ∈ E → s a = true → t a = true) →
    ∀ a, a ∈ E → t a = true → s a = true

def covers (E : List Edge) (s : Edge → Bool) : Prop :=
  ∀ a, a ∈ E → ∃ b, b ∈ E ∧ s b = true ∧ touch a b = true

theorem maximal_iff (E : List Edge) (s : Edge → Bool) :
    maximal E s ↔ matching E s ∧ covers E s := by
  constructor
  · rintro ⟨hm,hmax⟩
    refine ⟨hm, ?_⟩
    intro a ha
    classical
    by_cases h : ∃ b, b ∈ E ∧ s b = true ∧ touch a b = true
    · exact h
    · exfalso
      have hna : s a = false := by
        cases hs : s a with
        | false => rfl
        | true => exact False.elim (h ⟨a,ha,hs,by simp [touch]⟩)
      let t : Edge → Bool := fun b => s b || b == a
      have ht : matching E t := by
        intro b c hb hc htb htc hbc
        have hb' : s b = true ∨ b = a := by simpa [t] using htb
        have hc' : s c = true ∨ c = a := by simpa [t] using htc
        rcases hb' with hs | he
        · rcases hc' with hs' | he'
          · exact hm b c hb hc hs hs' hbc
          · subst c
            rw [touchSymm]
            cases hh : touch a b with
            | false => rfl
            | true => exact False.elim (h ⟨b,hb,hs,hh⟩)
        · subst b
          rcases hc' with hs' | he'
          · cases hh : touch a c with
            | false => rfl
            | true => exact False.elim (h ⟨c,hc,hs',hh⟩)
          · subst c
            exact False.elim (hbc rfl)
      have he : ∀ b, b ∈ E → s b = true → t b = true := by
        intro b _ hb; simp [t,hb]
      have ha' : t a = true := by simp [t]
      have hx := hmax t ht he a ha ha'
      rw [hna] at hx
      contradiction
  · rintro ⟨hm,hcov⟩
    refine ⟨hm,?_⟩
    intro t ht hin a ha hta
    obtain ⟨b,hb,hsb,hb'⟩ := hcov a ha
    by_cases h : a = b
    · simpa [h] using hsb
    · have hfalse := ht a b ha hb hta (hin b hb hsb) h
      rw [hfalse] at hb'
      contradiction

def enumerate {α : Type} : List α → Nat → List (List α)
  | [], _ => [[]]
  | _, 0 => [[]]
  | a::xs, k+1 => (enumerate xs (k+1)) ++ (enumerate xs k).map (List.cons a)

theorem filter_in_enumerate {α : Type} (s : α → Bool) (E : List α) (k : Nat)
    (h : (E.filter s).length ≤ k) : E.filter s ∈ enumerate E k := by
  induction E generalizing k with
  | nil => simp [enumerate]
  | cons a E ih =>
    cases k with
    | zero =>
      have hn : (List.filter s (a :: E)) = [] := List.length_eq_zero_iff.mp (by omega)
      rw [hn]; simp [enumerate]
    | succ k =>
      cases hs : s a with
      | false =>
        simp [hs] at h ⊢
        exact List.mem_append_left _ (ih _ h)
      | true =>
        simp [hs] at h ⊢
        apply List.mem_append_right
        apply List.mem_map.mpr
        exact ⟨E.filter s,ih k (by omega),rfl⟩

def listCovers (O S : List Edge) : Bool := O.all (fun a => S.any (touch a))

theorem selected_covers (O E : List Edge) (s : Edge → Bool)
    (h : ∀ a, a ∈ O → ∃ b, b ∈ E ∧ s b = true ∧ touch a b = true) :
    listCovers O (selected E s) = true := by
  apply List.all_eq_true.mpr
  intro a ha
  obtain ⟨b,hb,hs,ht⟩ := h a ha
  exact List.any_eq_true.mpr ⟨b,List.mem_filter.mpr ⟨hb,hs⟩,ht⟩

theorem charge (O E : List Edge) (s : Edge → Bool) (k : Nat)
    (cert : (enumerate E k).all (fun S => !listCovers O S) = true)
    (h : ∀ a, a ∈ O → ∃ b, b ∈ E ∧ s b = true ∧ touch a b = true) :
    k+1 ≤ (selected E s).length := by
  by_cases hn : k+1 ≤ (selected E s).length
  · exact hn
  · have hk : (selected E s).length ≤ k := by omega
    have he := filter_in_enumerate s E k hk
    have hf := List.all_eq_true.mp cert _ he
    have hc := selected_covers O E s h
    change listCovers O (E.filter s) = true at hc
    simp [hc] at hf

-- The nine-vertex core Q is K_{3,3} minus one edge;
-- join its two nonadjacent special vertices by the
-- four-edge path 10--2--3--4--11. Its attachment is 3--9.
def Q : List Edge := [(2,3),(3,4),(5,6),(6,7),(7,8),(8,5),
  (2,10),(5,10),(7,10),(4,11),(6,11),(8,11)]
def shift (d : Nat) (E : List Edge) : List Edge := E.map (fun e => (e.1+d,e.2+d))
def Q0 : List Edge := Q ++ [(3,9)]
def Q1 : List Edge := shift 12 Q0
-- Two triangles with two matching cross edges on their free ports.
def C : List Edge := [(0,1),(0,9),(1,9),(12,13),(12,21),(13,21),(0,12),(1,13)]
def Cobs : List Edge := [(0,1),(12,13),(0,12),(1,13)]
def G : List Edge := Q0 ++ Q1 ++ C

-- The stronger edge-domination lower bound uses only 765 local subsets.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem q0cert : (enumerate Q0 3).all (fun S => !listCovers Q S) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem q1cert : (enumerate Q1 3).all (fun S => !listCovers (shift 12 Q) S) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem ccert : (enumerate C 1).all (fun S => !listCovers Cobs S) = true := by decide

def isolatedObligations (O E : List Edge) : Bool := O.all (fun a =>
  G.all (fun b => !touch a b || E.contains b))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem isolate0 : isolatedObligations Q Q0 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem isolate1 : isolatedObligations (shift 12 Q) Q1 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem isolateC : isolatedObligations Cobs C = true := by decide

def included (O : List Edge) : Bool := O.all G.contains
theorem inc0 : included Q = true := by decide
theorem inc1 : included (shift 12 Q) = true := by decide
theorem incC : included Cobs = true := by decide

theorem localOfGlobal (O E : List Edge) (s : Edge → Bool)
    (hc : covers G s) (hi : included O = true)
    (hiso : isolatedObligations O E = true) :
    ∀ a, a ∈ O → ∃ b, b ∈ E ∧ s b = true ∧ touch a b = true := by
  intro a ha
  have hg : a ∈ G := List.contains_iff_mem.mp (List.all_eq_true.mp hi a ha)
  obtain ⟨b,hb,hs,ht⟩ := hc a hg
  have hx := List.all_eq_true.mp (List.all_eq_true.mp hiso a ha) b hb
  simp [ht] at hx
  exact ⟨b,hx,hs,ht⟩

theorem lower (s : Edge → Bool) (h : covers G s) : 10 ≤ (selected G s).length := by
  have h0 := charge Q Q0 s 3 q0cert (localOfGlobal Q Q0 s h inc0 isolate0)
  have h1 := charge (shift 12 Q) Q1 s 3 q1cert (localOfGlobal (shift 12 Q) Q1 s h inc1 isolate1)
  have h2 := charge Cobs C s 1 ccert (localOfGlobal Cobs C s h incC isolateC)
  simp [selected,G,List.filter_append,List.length_append] at h0 h1 h2 ⊢
  omega

def MW : List Edge := [(3,9),(5,10),(6,11),(7,8)]
def M : List Edge := MW ++ shift 12 MW ++ [(0,12),(1,13)]
def ms (a : Edge) : Bool := M.contains a

def matchCheck (E : List Edge) (s : Edge → Bool) : Bool :=
  E.all (fun a => E.all (fun b => !(s a && s b && a != b) || !touch a b))
theorem matchCheckSound (E : List Edge) (s : Edge → Bool) (h : matchCheck E s = true) : matching E s := by
  intro a b ha hb hsa hsb hne
  have hx := List.all_eq_true.mp (List.all_eq_true.mp h a ha) b hb
  simpa [hsa,hsb,hne] using hx

def coverCheck (E : List Edge) (s : Edge → Bool) : Bool := listCovers E (E.filter s)
theorem coverCheckSound (E : List Edge) (s : Edge → Bool) (h : coverCheck E s = true) : covers E s := by
  intro a ha
  obtain ⟨b,hb,ht⟩ := List.any_eq_true.mp (List.all_eq_true.mp h a ha)
  obtain ⟨hbe,hbs⟩ := List.mem_filter.mp hb
  exact ⟨b,hbe,hbs,ht⟩
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem maxWitness : maximal G ms ∧ (selected G ms).length = 10 := by
  refine ⟨(maximal_iff G ms).2 ⟨matchCheckSound G ms (by decide),coverCheckSound G ms (by decide)⟩,by decide⟩

def adj (E : List Edge) (a b : Nat) : Bool := E.any (fun e =>
  (e.1 == a && e.2 == b) || (e.1 == b && e.2 == a))
theorem adjSymm (E : List Edge) (a b : Nat) : adj E a b = adj E b a := by
  simp [adj, Bool.or_comm]
def closed (E : List Edge) (a b : Nat) : Bool := a == b || adj E a b

def verts : List Nat := List.range 24
def deg (v : Nat) : Nat := (verts.filter (adj G v)).length
def centerSet : List Nat := [9,10,11,21,22,23]
def cs (v : Nat) : Bool := centerSet.contains v

def vertexDom (s : Nat → Bool) : Prop :=
  ∀ a, a ∈ verts → ∃ b, b ∈ verts ∧ s b = true ∧ closed G a b = true

def vertexIndependent (s : Nat → Bool) : Prop :=
  ∀ a b, a ∈ verts → b ∈ verts → s a = true → s b = true → adj G a b = false

def vertexCount (s : Nat → Bool) := (verts.filter s).length

def groups : List (List Nat) := [[0,1,3,9],[2,5,7,10],[4,6,8,11],
  [12,13,15,21],[14,17,19,22],[16,18,20,23]]

def groupOK (vs : List Nat) : Bool := match vs.getLast? with
  | none => false
  | some c => verts.contains c && verts.all (fun v => !closed G c v || vs.contains v)
theorem groupCert : groups.all groupOK = true := by decide

theorem groupHit (s : Nat → Bool) (h : vertexDom s) (vs : List Nat)
    (hok : groupOK vs = true) : 1 ≤ (vs.filter s).length := by
  unfold groupOK at hok
  cases hc : vs.getLast? with
  | none => simp [hc] at hok
  | some c =>
    rw [hc] at hok
    obtain ⟨hvc,hall⟩ := Bool.and_eq_true_iff.mp hok
    obtain ⟨b,hb,hs,hcb⟩ := h c (List.contains_iff_mem.mp hvc)
    have hin := List.all_eq_true.mp hall b hb
    simp [hcb] at hin
    have hm : b ∈ vs.filter s := List.mem_filter.mpr ⟨hin,hs⟩
    exact List.length_pos_of_mem hm

theorem groupedLower (s : Nat → Bool) (h : vertexDom s) (gs : List (List Nat))
    (hg : gs.all groupOK = true) : gs.length ≤ (gs.flatten.filter s).length := by
  induction gs with
  | nil => simp
  | cons vs gs ih =>
    have hp := Bool.and_eq_true_iff.mp hg
    have h1 := groupHit s h vs hp.1
    have h2 := ih hp.2
    simp only [List.flatten_cons,List.filter_append,List.length_append,List.length_cons]
    omega

theorem groupsPermutation : groups.flatten.Perm verts := by decide

theorem vertexLower (s : Nat → Bool) (h : vertexDom s) : 6 ≤ vertexCount s := by
  have hh := groupedLower s h groups groupCert
  have hp := (groupsPermutation.filter s).length_eq
  change 6 ≤ (groups.flatten.filter s).length at hh
  unfold vertexCount
  omega

def domCheck (s : Nat → Bool) : Bool := verts.all (fun a =>
  verts.any (fun b => s b && closed G a b))
def indCheck (s : Nat → Bool) : Bool := verts.all (fun a => verts.all (fun b =>
  !(s a && s b) || !adj G a b))
theorem centerDom : vertexDom cs := by
  have h : domCheck cs = true := by decide
  intro a ha
  obtain ⟨b,hb,hh⟩ := List.any_eq_true.mp (List.all_eq_true.mp h a ha)
  exact ⟨b,hb,(Bool.and_eq_true_iff.mp hh).1,(Bool.and_eq_true_iff.mp hh).2⟩
theorem centerInd : vertexIndependent cs := by
  have h : indCheck cs = true := by decide
  intro a b ha hb hsa hsb
  have hx := List.all_eq_true.mp (List.all_eq_true.mp h a ha) b hb
  simpa [hsa,hsb] using hx

theorem graphSimple : (G.map (fun e => (min e.1 e.2,max e.1 e.2))).Nodup ∧
    G.all (fun e => e.1 < 24 && e.2 < 24 && e.1 != e.2) = true := by decide

theorem graphSizes : verts.length = 24 ∧ G.length = 34 ∧ vertexCount cs = 6 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem degreeCert : verts.all (fun v => 2 ≤ deg v && deg v ≤ 3) = true ∧ deg 9 = 3 ∧ deg 2 = 2 := by decide

def reached (vs : List Nat) : List Nat := verts.filter (fun v =>
  vs.any (fun u => closed G u v))
def levels : Nat → List Nat
  | 0 => [9]
  | n+1 => reached (levels n)
inductive Walk : Nat → Nat → Prop where
  | refl (u : Nat) : Walk u u
  | step {u v w : Nat} : Walk u v → adj G v w = true → Walk u w

theorem walk_trans {u v w : Nat} (h : Walk u v) (k : Walk v w) : Walk u w := by
  induction k with
  | refl => exact h
  | step _ he ih => exact Walk.step ih he

theorem walk_reverse {u v : Nat} (h : Walk u v) : Walk v u := by
  induction h with
  | refl => exact Walk.refl _
  | @step v w _ he ih =>
    exact walk_trans (Walk.step (Walk.refl w) (by rwa [adjSymm G w v])) ih

theorem levelsReach (n : Nat) : ∀ v, v ∈ levels n → Walk 9 v := by
  induction n with
  | zero =>
    intro v hv
    have h : v = 9 := by simpa [levels] using hv
    rw [h]; exact Walk.refl _
  | succ n ih =>
    intro v hv
    change v ∈ reached (levels n) at hv
    obtain ⟨_,hh⟩ := List.mem_filter.mp hv
    obtain ⟨u,hu,hc⟩ := List.any_eq_true.mp hh
    have hr := ih u hu
    have he : u = v ∨ adj G u v = true := by simpa [closed] using hc
    rcases he with rfl | ha
    · exact hr
    · exact Walk.step hr ha
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem connectedCert : verts.all (levels 12).contains = true := by decide

theorem rootedConnected : ∀ v, v ∈ verts → Walk 9 v := by
  intro v hv
  exact levelsReach 12 v (List.contains_iff_mem.mp (List.all_eq_true.mp connectedCert v hv))

theorem connected : ∀ u v, u ∈ verts → v ∈ verts → Walk u v := by
  intro u v hu hv
  exact walk_trans (walk_reverse (rootedConnected u hu)) (rootedConnected v hv)

-- Fully quantified graph-level theorem: exact minima and all graph hypotheses.
theorem fullCounterexample :
    (G.map (fun e => (min e.1 e.2,max e.1 e.2))).Nodup ∧
    G.all (fun e => e.1 < 24 && e.2 < 24 && e.1 != e.2) = true ∧
    verts.length = 24 ∧ G.length = 34 ∧
    (∀ u v, u ∈ verts → v ∈ verts → Walk u v) ∧
    (∀ v, v ∈ verts → 2 ≤ deg v ∧ deg v ≤ 3) ∧ deg 9 = 3 ∧ deg 2 = 2 ∧
    (∀ s, maximal G s → 10 ≤ (selected G s).length) ∧
    (maximal G ms ∧ (selected G ms).length = 10) ∧
    (∀ s, vertexDom s → 6 ≤ vertexCount s) ∧
    (vertexDom cs ∧ vertexIndependent cs ∧ vertexCount cs = 6) ∧
    ((3*6+1)/2 < 10) := by
  refine ⟨graphSimple.1,graphSimple.2,graphSizes.1,graphSizes.2.1,connected,?_,
    degreeCert.2.1,degreeCert.2.2,fun s h => lower s ((maximal_iff G s).mp h).2,
    maxWitness,vertexLower,⟨centerDom,centerInd,graphSizes.2.2⟩,by decide⟩
  intro v hv
  have h := List.all_eq_true.mp degreeCert.1 v hv
  simpa using h

#print axioms maximal_iff
#print axioms q0cert
#print axioms q1cert
#print axioms ccert
#print axioms lower
#print axioms maxWitness
#print axioms graphSimple
#print axioms graphSizes
#print axioms degreeCert
#print axioms connected
#print axioms vertexLower
#print axioms fullCounterexample
end AchourSixCenters
