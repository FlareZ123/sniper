import Packing111
import SlaterBurning16

namespace SlaterSource101

-- A second statement-fidelity bridge: adjacency degrees (not closed degrees)
-- on the literal finite vertex type, and the exact ceiling Slater value.
open Packing111

def degree {n : Nat} (adj : Fin n → Fin n → Prop) [DecidableRel adj]
    (u : Fin n) : Nat := ((List.finRange n).filter (fun v => decide (adj u v))).length

theorem filter_closed_count {V : Type} [DecidableEq V]
    (adj : V → V → Prop) [DecidableRel adj] (u : V) (hir : ¬ adj u u)
    (L : List V) (hnd : L.Nodup) :
    (closed L adj u).length = (L.filter (fun v => decide (adj u v))).length +
      (if u ∈ L then 1 else 0) := by
  induction L with
  | nil => simp [closed]
  | cons x L ih =>
    have ht := (List.nodup_cons.mp hnd).2
    have hx := (List.nodup_cons.mp hnd).1
    specialize ih ht
    by_cases h : u=x
    · subst x
      simp [closed,hir,hx] at ih ⊢
      omega
    · by_cases ha : adj u x
      · simp [closed,h,ha,List.mem_cons] at ih ⊢
        omega
      · simpa [closed,h,ha,List.mem_cons] using ih

theorem degree_closed {n : Nat} (adj : Fin n → Fin n → Prop) [DecidableRel adj]
    (hir : ∀ u, ¬ adj u u) (u : Fin n) :
    (closed (List.finRange n) adj u).length = degree adj u + 1 := by
  simpa [degree,List.mem_finRange] using
    filter_closed_count adj u (hir u) (List.finRange n) (List.nodup_finRange n)

def slaterRegular (n d : Nat) : Nat := (n+d)/(d+1)

theorem ceil_threshold (n d t : Nat) : n ≤ t*(d+1) ↔ slaterRegular n d ≤ t := by
  unfold slaterRegular
  have h := Nat.div_add_mod (n+d) (d+1)
  have hm := Nat.mod_lt (n+d) (show 0<d+1 by omega)
  constructor
  · intro hn
    by_cases ht : (n+d)/(d+1) ≤ t
    · exact ht
    · have hprod := Nat.mul_le_mul_right (d+1) (show t+1 ≤ (n+d)/(d+1) by omega)
      rw [Nat.add_mul,Nat.one_mul] at hprod
      rw [Nat.mul_comm ((n+d)/(d+1)) (d+1)] at hprod
      omega
  · intro ht
    have hp := Nat.mul_le_mul_left (d+1) ht
    rw [Nat.mul_comm (d+1) t] at hp
    omega

theorem regular_exact_threshold {n : Nat} (_hn : 0<n) (d : Nat)
    (adj : Fin n → Fin n → Prop) [DecidableRel adj]
    (hir : ∀ u, ¬ adj u u) (hreg : ∀ u, degree adj u = d) :
    SlaterExact (List.finRange n) adj (slaterRegular n d) := by
  have hc : ∀ u, (closed (List.finRange n) adj u).length = d+1 := by
    intro u; rw [degree_closed adj hir, hreg u]
  have hle : slaterRegular n d ≤ n := by
    apply (ceil_threshold n d n).mp
    have h := Nat.mul_le_mul_left n (show 1 ≤ d+1 by omega)
    simpa using h
  let P := (List.finRange n).take (slaterRegular n d)
  have hp : P.length = slaterRegular n d := by
    simp [P, Nat.min_eq_left hle]
  have hsum : (P.map (fun v => (closed (List.finRange n) adj v).length)).sum =
      (d+1)*slaterRegular n d := by rw [regular_sum _ _ hc, hp]
  constructor
  · refine ⟨P, (List.nodup_finRange n).sublist (List.take_sublist _ _), hp, ?_⟩
    rw [hsum,List.length_finRange,Nat.mul_comm]
    exact (ceil_threshold n d (slaterRegular n d)).mpr (Nat.le_refl _)
  · intro j hj hw
    obtain ⟨Q,_,hQ,hS⟩ := hw
    rw [regular_sum _ _ hc, hQ, List.length_finRange, Nat.mul_comm] at hS
    have := (ceil_threshold n d j).mp hS
    omega

-- This final theorem uses the actual adjacency-degree definition and the exact
-- least-degree-sum threshold, not an arbitrary supplied upper witness.
theorem regular_touch250 {n : Nat} (hn : 2≤n) (d : Nat)
    (adj : Fin n → Fin n → Prop) [DecidableRel adj]
    (hs : ∀ u v, adj u v → adj v u) (hir : ∀ u, ¬ adj u u)
    (hr : ∀ u, degree adj u = d) :
    SlaterExact (List.finRange n) adj (slaterRegular n d) ∧
      SlaterExact111.BurnsIn adj (slaterRegular n d+1) := by
  have hex := regular_exact_threshold (by omega : 0<n) d adj hir hr
  refine ⟨hex, ?_⟩
  exact regular_slater_burning (List.finRange n) (fun v => List.mem_finRange v)
    (List.nodup_finRange n) ⟨0,by omega⟩ adj hs (d+1) _ (by omega)
    (fun u => by rw [degree_closed adj hir,hr u]) hex.1

-- Connectedness of the exact 43-vertex author witness, which was analytic in
-- A16's original Lean artifact. Explicit decreasing parent tree + walk proofs.
open SlaterBurning16 PowerBurning16

def parent (u : BookV 21 10) : BookV 21 10 :=
  if u.val < 25 then 0 else ⟨23+2*((u.val-23)/2-1),by have := u.isLt; omega⟩

theorem parent_ok : ∀ u : BookV 21 10, u ≠ 0 →
    (parent u).val < u.val ∧ bookAdj (parent u) u := by decide

theorem root_paths (u : BookV 21 10) : ∃ t, PowerBurning16.Reach bookAdj t 0 u := by
  let P := fun i : Nat => ∀ v : BookV 21 10, v.val=i → ∃ t, PowerBurning16.Reach bookAdj t 0 v
  have h : ∀ i, P i := by
    intro i
    induction i using Nat.strongRecOn with
    | ind i ih =>
      intro v hv
      by_cases he : v=0
      · subst v; exact ⟨0,.refl _⟩
      · obtain ⟨hl,ha⟩ := parent_ok v he
        obtain ⟨t,ht⟩ := ih (parent v).val (by omega) (parent v) rfl
        exact ⟨t+1,.step ht ha⟩
  exact h u.val u rfl

theorem reach_append {V : Type} {adj : V → V → Prop} {a b c : V} {s t : Nat}
    (h1 : PowerBurning16.Reach adj s a b) (h2 : PowerBurning16.Reach adj t b c) :
    PowerBurning16.Reach adj (s+t) a c := by
  induction h2 with
  | refl _ => simpa using h1
  | step h ha ih => simpa [Nat.add_assoc] using PowerBurning16.Reach.step (ih h1) ha
  | wait h ih => simpa [Nat.add_assoc] using PowerBurning16.Reach.wait (ih h1)

theorem reach_reverse {V : Type} {adj : V → V → Prop} (hs : ∀ u v, adj u v → adj v u)
    {a b : V} {t : Nat} (h : PowerBurning16.Reach adj t a b) :
    PowerBurning16.Reach adj t b a := by
  induction h with
  | refl _ => exact .refl _
  | @step t u v w h ha ih =>
    have hw : PowerBurning16.Reach adj 1 w v := .step (.refl w) (hs _ _ ha)
    simpa [Nat.add_comm] using reach_append hw ih
  | wait h ih => exact .wait ih

theorem connected43 : ∀ u v : BookV 21 10,
    ∃ t, PowerBurning16.Reach bookAdj t u v := by
  intro u v
  obtain ⟨s,hs⟩ := root_paths u
  obtain ⟨t,ht⟩ := root_paths v
  exact ⟨s+t,reach_append (reach_reverse book_symm hs) ht⟩

-- All original touch-2860 hypotheses and a direct negation of its conclusion.
theorem touch2860_witness :
    (∃ u v : BookV 21 10, u ≠ v) ∧
    (∀ u v : BookV 21 10, bookAdj u v → bookAdj v u) ∧
    (∀ u : BookV 21 10, ¬ bookAdj u u) ∧
    (∀ u v : BookV 21 10, ∃ t, PowerBurning16.Reach bookAdj t u v) ∧
    slaterTwo (@bookAdj 21 10) ∧
    (∀ k ≤ 3, ¬ PowerBurning16.BurnsIn (@bookAdj 21 10) k) :=
  ⟨⟨0,1,by decide⟩,book_symm,book_irrefl,connected43,book_refutation⟩

#print axioms filter_closed_count
#print axioms degree_closed
#print axioms ceil_threshold
#print axioms regular_exact_threshold
#print axioms regular_touch250
#print axioms parent_ok
#print axioms root_paths
#print axioms reach_append
#print axioms reach_reverse
#print axioms connected43
#print axioms touch2860_witness
end SlaterSource101
