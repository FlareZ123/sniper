import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 8000000

namespace Wowii302Agent20
abbrev V := Fin 18

def Q : List V := [1,6,7,11,12,16,17]
def P : List V := [2,4,5,9,10,14,15]
def D : List V := [1,4,6,8,9,13,14]

def extraEdges : List (V × V) :=
  [(0,3),(0,8),(0,13),(1,3),(1,8),(1,13),(1,2),
   (3,4),(4,5),(4,6),(5,7),
   (8,9),(9,10),(9,11),(10,12),
   (13,14),(14,15),(14,16),(15,17)]

def adj (u v : V) : Bool :=
  (u != v) && ((Q.contains u && Q.contains v) ||
    extraEdges.contains (u,v) || extraEdges.contains (v,u))

def neighbors (u : V) : List V := (List.finRange 18).filter (adj u)

def TDS (S : List V) : Prop := ∀ v : V, ∃ d ∈ S, adj v d = true

def Clique (C : List V) : Prop := C.Nodup ∧ ∀ u ∈ C, ∀ v ∈ C, u ≠ v → adj u v = true

def AntiClique (v : V) (C : List V) : Prop :=
  Clique C ∧ ∀ q ∈ C, q ≠ v ∧ adj v q = false

-- A general counting proof, with no computational enumeration of candidate sets.
theorem packingLower {α : Type} [BEq α] [LawfulBEq α]
    (a : α → α → Bool) (p d : List α)
    (hp : p.Pairwise (fun x y => ∀ z, a x z = true → a y z = false))
    (hc : ∀ x ∈ p, ∃ z ∈ d, a x z = true) : p.length ≤ d.length := by
  induction p generalizing d with
  | nil => simp
  | cons x p ih =>
    have hp' := List.pairwise_cons.mp hp
    obtain ⟨z,hz,hxz⟩ := hc x (by simp)
    have hc' : ∀ y ∈ p, ∃ t ∈ d.erase z, a y t = true := by
      intro y hy
      obtain ⟨t,ht,hyt⟩ := hc y (by simp [hy])
      have hn : t ≠ z := by
        intro h
        subst t
        have hf := hp'.1 y hy z hxz
        rw [hyt] at hf
        contradiction
      exact ⟨t,(List.mem_erase_of_ne hn).2 ht,hyt⟩
    have h := ih (d.erase z) hp'.2 hc'
    rw [List.length_erase_of_mem hz] at h
    have hpos := List.length_pos_of_mem hz
    simp only [List.length_cons]
    omega

-- Explicit finite verification of disjoint open neighborhoods.
theorem packingCert : P.Pairwise (fun x y => ∀ z, adj x z = true → adj y z = false) := by
  decide

theorem totalDomLower (S : List V) (hS : TDS S) : 7 ≤ S.length := by
  have h := packingLower adj P S packingCert (fun v _ => hS v)
  exact h

theorem totalDomUpper : TDS D ∧ D.length = 7 := by
  unfold TDS
  decide

theorem symmetric : ∀ u v : V, adj u v = adj v u := by decide
theorem loopless : ∀ v : V, adj v v = false := by decide

theorem cliqueCert : Clique Q := by
  unfold Clique
  decide

theorem rootAntiClique : AntiClique 0 Q := by
  refine ⟨cliqueCert, ?_⟩
  change ∀ q : V, q ∈ Q → q ≠ (0 : V) ∧ adj 0 q = false
  decide

theorem degreeCert : ∀ v : V, v ∉ Q → (neighbors v).length ≤ 3 := by decide

theorem dominatesExceptRoot : ∀ v : V, v ≠ 0 → ∃ q ∈ Q, adj v q = true := by decide

theorem bigCliqueSubset (C : List V) (hc : Clique C) (hlarge : 7 ≤ C.length) : C ⊆ Q := by
  intro x hx
  by_cases hn : x ∈ Q
  · exact hn
  exfalso
  have hsmall := degreeCert x hn
  have hsub : C.erase x ⊆ neighbors x := by
    intro y hy
    have hye := (List.Nodup.mem_erase_iff hc.1).1 hy
    exact List.mem_filter.mpr ⟨List.mem_finRange y, hc.2 x hx y hye.2 (Ne.symm hye.1)⟩
  have h := (hc.1.erase x).length_le_of_subset hsub
  rw [List.length_erase_of_mem hx] at h
  omega

theorem lambdaUpper (v : V) (C : List V) (h : AntiClique v C) : C.length ≤ 7 := by
  by_cases hh : 7 ≤ C.length
  · have hs := bigCliqueSubset C h.1 hh
    exact h.1.1.length_le_of_subset hs
  · omega

theorem uniqueLambdaMax (v : V) (C : List V) (h : AntiClique v C)
    (hh : 7 ≤ C.length) : v = 0 := by
  by_cases hn : v = 0
  · exact hn
  exfalso
  obtain ⟨q,hq,hvq⟩ := dominatesExceptRoot v hn
  have hs := bigCliqueSubset C h.1 hh
  have hqC : q ∈ C := by
    by_cases hnq : q ∈ C
    · exact hnq
    exfalso
    have hsub : C ⊆ Q.erase q := by
      intro y hy
      have hyne : y ≠ q := by intro e; subst y; contradiction
      exact (List.mem_erase_of_ne hyne).2 (hs hy)
    have hl := h.1.1.length_le_of_subset hsub
    rw [List.length_erase_of_mem hq] at hl
    have hlen : Q.length = 7 := by decide
    omega
  have hfalse := (h.2 q hqC).2
  rw [hvq] at hfalse
  contradiction

-- BFS layer certificate and abstract walk-length proof.
def layer (v : V) : Nat :=
  if v = 0 then 0 else if v ∈ ([3,8,13] : List V) then 1
  else if v ∈ ([1,4,9,14] : List V) then 2 else 3

inductive WalkLen : V → V → Nat → Prop where
  | nil (u : V) : WalkLen u u 0
  | step {u v w : V} {n : Nat} : adj u v = true → WalkLen v w n → WalkLen u w (n+1)

theorem layerZero : ∀ v : V, layer v = 0 ↔ v = 0 := by decide

theorem layerEdge : ∀ u v : V, adj u v = true → layer v ≤ layer u + 1 := by decide

theorem layerPred : ∀ v : V, layer v > 0 → ∃ u : V, adj u v = true ∧ layer v = layer u + 1 := by decide

theorem walkBound {u v : V} {n : Nat} (h : WalkLen u v n) : layer v ≤ layer u + n := by
  induction h with
  | nil => omega
  | @step u v w n ha hw ih =>
    have h := layerEdge u v ha
    omega

theorem walkAppend {u v w : V} {n : Nat} (h : WalkLen u v n) (ha : adj v w = true) : WalkLen u w (n+1) := by
  induction h with
  | nil u => exact WalkLen.step ha (WalkLen.nil w)
  | @step u t v n h1 h2 ih =>
    have h3 := WalkLen.step h1 (ih ha)
    exact h3

theorem rootWalk (v : V) : WalkLen 0 v (layer v) := by
  have helper : ∀ n : Nat, ∀ v : V, layer v = n → WalkLen 0 v n := by
    intro n
    induction n with
    | zero =>
      intro v hv
      have he := (layerZero v).1 hv
      subst v
      exact WalkLen.nil 0
    | succ n ih =>
      intro v hv
      have hp : layer v > 0 := by omega
      obtain ⟨u,ha,hu⟩ := layerPred v hp
      have hu' : layer u = n := by omega
      exact walkAppend (ih u hu') ha
  exact helper (layer v) v rfl

theorem exactRootDistances (v : V) : WalkLen 0 v (layer v) ∧
    ∀ n, WalkLen 0 v n → layer v ≤ n := by
  refine ⟨rootWalk v, ?_⟩
  intro n hn
  have hb := walkBound hn
  have hz : layer (0 : V) = 0 := by decide
  omega

theorem evenCount : ((List.finRange 18).filter (fun v => layer v % 2 == 0)).length = 5 := by decide

-- Summary: every TDS needs >= 7, some TDS has 7, maximal complement local
-- independence is 7 and attained at the unique vertex 0, whose even-distance
-- count is 5. Thus 7 > 5+1, independent of the minimum over other roots.
theorem counterexample :
  (∀ S : List V, TDS S → 7 ≤ S.length) ∧
  (∃ S : List V, TDS S ∧ S.length = 7) ∧
  (∃ C : List V, AntiClique 0 C ∧ C.length = 7) ∧
  (∀ v C, AntiClique v C → C.length ≤ 7) ∧
  (∀ v C, AntiClique v C → 7 ≤ C.length → v = 0) ∧
  (∀ v, WalkLen 0 v (layer v) ∧ ∀ n, WalkLen 0 v n → layer v ≤ n) ∧
  ((List.finRange 18).filter (fun v => layer v % 2 == 0)).length = 5 := by
  exact ⟨totalDomLower,⟨D,totalDomUpper⟩,⟨Q,rootAntiClique,by decide⟩,
    lambdaUpper,uniqueLambdaMax,exactRootDistances,evenCount⟩

#print axioms counterexample
end Wowii302Agent20
