import Std

namespace ST27Short94

-- A closed family of exact g-guard placements. Each possible attack must have
-- a response leading to another member of the family.
def Closed (arc : Nat → Nat → Prop) (active : Nat → Prop) (g : Nat)
    (win : List Nat → Prop) : Prop :=
  ∀ C, win C → C.length = g ∧ C.Nodup ∧
    (∀ v ∈ C, active v) ∧
    (∀ a, active a → a ∉ C → ∃ v, v ∈ C ∧ arc v a ∧ win (a :: C.erase v))

-- Force a reverse-topological list while preserving a protected prefix.
theorem forceReverse {arc active g win} (hc : Closed arc active g win)
    (L P C : List Nat) (hw : win C) (hp : P ⊆ C)
    (hact : ∀ a ∈ L, active a)
    (hord : L.Pairwise (fun a b => ¬ arc a b))
    (hprot : ∀ p ∈ P, ∀ a ∈ L, ¬ arc p a) :
    ∃ D, win D ∧ P ⊆ D ∧ L ⊆ D := by
  induction L generalizing P C with
  | nil => exact ⟨C, hw, hp, by simp⟩
  | cons a L ih =>
    have hpa := List.pairwise_cons.mp hord
    have advance : ∃ C', win C' ∧ a ∈ C' ∧ P ⊆ C' := by
      by_cases ha : a ∈ C
      · exact ⟨C, hw, ha, hp⟩
      · obtain ⟨v,hv,he,hw'⟩ := (hc C hw).2.2.2 a (hact a (by simp)) ha
        refine ⟨a :: C.erase v, hw', by simp, ?_⟩
        intro p hpm
        have hn : p ≠ v := by
          intro eq
          subst v
          exact hprot p hpm a (by simp) he
        exact List.mem_cons.mpr (Or.inr ((List.mem_erase_of_ne hn).mpr (hp hpm)))
    obtain ⟨C', hw', ha', hp'⟩ := advance
    have hprefix : a :: P ⊆ C' := by
      intro p hm
      rcases List.mem_cons.mp hm with rfl | hm
      · exact ha'
      · exact hp' hm
    have hnewprot : ∀ p ∈ a :: P, ∀ b ∈ L, ¬ arc p b := by
      intro p hm b hb
      rcases List.mem_cons.mp hm with rfl | hm
      · exact hpa.1 b hb
      · exact hprot p hm b (by simp [hb])
    obtain ⟨D,hD,hpD,hLD⟩ := ih (a::P) C' hw' hprefix
      (fun b hb => hact b (by simp [hb])) hpa.2 hnewprot
    refine ⟨D,hD,?_,?_⟩
    · intro p hm
      exact hpD (by simp [hm])
    · intro p hm
      rcases List.mem_cons.mp hm with rfl | hm
      · exact hpD (by simp)
      · exact hLD hm

-- With g equal to the number of forced distinct vertices, the whole placement
-- is determined, not just a subset of it.
theorem exactMembership {L C : List Nat} (hn : L.Nodup)
    (hs : L ⊆ C) (hlen : L.length = C.length) :
    ∀ x, x ∈ C ↔ x ∈ L := by
  intro x
  constructor
  · intro hx
    by_cases h : x ∈ L
    · exact h
    exfalso
    have hnd : (x::L).Nodup := List.nodup_cons.mpr ⟨h,hn⟩
    have hsub : x::L ⊆ C := by
      intro y hy
      rcases List.mem_cons.mp hy with rfl | hy
      · exact hx
      · exact hs hy
    have hle := hnd.length_le_of_subset hsub
    simp at hle
    omega
  · exact fun h => hs h

-- Membership rather than ordering of a guard list determines the move.
theorem moveMembership {C D : List Nat} (hnC : C.Nodup) (hnD : D.Nodup)
    (hm : ∀ x, x ∈ C ↔ x ∈ D) (a v : Nat) :
    ∀ x, x ∈ a :: C.erase v ↔ x ∈ a :: D.erase v := by
  intro x
  simp only [List.mem_cons, hnC.mem_erase_iff, hnD.mem_erase_iff, hm x]

-- A finite attack certificate, with a universal branch for every legal reply.
inductive Losing (arc : Nat → Nat → Prop) (active : Nat → Prop) : List Nat → Prop where
  | step {C : List Nat} (a : Nat) : C.Nodup → active a → a ∉ C →
      (∀ v, v ∈ C → arc v a → Losing arc active (a :: C.erase v)) → Losing arc active C

theorem losing_excludes {arc active g win} (hc : Closed arc active g win)
    {D : List Nat} (hl : Losing arc active D) :
    ∀ C, (∀ x, x ∈ C ↔ x ∈ D) → ¬ win C := by
  induction hl with
  | step a hnd ha hnot _ ih =>
    intro C hm hw
    obtain ⟨v,hv,he,hw'⟩ := (hc C hw).2.2.2 a ha (fun h => hnot ((hm a).mp h))
    exact ih v ((hm v).mp hv) he (a :: C.erase v)
      (moveMembership (hc C hw).2.1 hnd hm a v) hw'

theorem forced_losing {arc active g win} (hc : Closed arc active g win)
    (L : List Nat) (hn : L.Nodup) (hlen : L.length = g)
    (hact : ∀ a ∈ L, active a) (hord : L.Pairwise (fun a b => ¬ arc a b))
    (hl : Losing arc active L) : ∀ C, ¬ win C := by
  intro C hw
  obtain ⟨D,hd,_,hsub⟩ := forceReverse hc L [] C hw (by simp) hact hord (by simp)
  exact losing_excludes hc hl D (exactMembership hn hsub (hlen.trans (hc D hd).1.symm)) hd

-- Base-3 coordinates encode F_3[t]/(t^3-t-1). The difference table is
-- exactly the set of quadratic residues given in the accompanying manuscript.
def add (a b : Nat) : Nat :=
  (a%3+b%3)%3 + 3*((a/3%3+b/3%3)%3) + 9*((a/9%3+b/9%3)%3)
def neg (a : Nat) : Nat := (3-a%3)%3 + 3*((3-a/3%3)%3) + 9*((3-a/9%3)%3)
def diff (a b : Nat) : Nat := add a (neg b)
def squares : List Nat := [1,3,4,5,9,11,12,13,15,16,20,22,25]
def edge (i j : Nat) : Prop := diff j i ∈ squares
instance (i j : Nat) : Decidable (edge i j) := by unfold edge; infer_instance

def start : List Nat := [9,1,11,15,0]
def support : List Nat := [0,1,2,6,7,9,11,15,23]

-- These are small, kernel-normalized literal adjacency statements.
theorem start_order : start.Pairwise (fun a b => ¬ edge a b) := by decide
theorem start_nodup : start.Nodup := by decide

theorem baseLosing (active : Nat → Prop) (hs : ∀ x ∈ support, active x) :
    Losing edge active start := by
  have h2 := hs 2 (by decide)
  have h6 := hs 6 (by decide)
  have h7 := hs 7 (by decide)
  have h23 := hs 23 (by decide)
  apply Losing.step 2 (by decide) h2 (by decide)
  intro v hv he
  simp [start] at hv
  rcases hv with rfl | rfl | rfl | rfl | rfl
  · -- Move 9 to 2: attack 7, with no possible defender.
    apply Losing.step 7 (by decide) h7 (by decide)
    intro v hv he
    simp [start] at hv
    rcases hv with rfl | rfl | rfl | rfl | rfl <;> contradiction
  · -- Move 1 to 2: attack 6, forcing 11 to move, then attack 23.
    apply Losing.step 6 (by decide) h6 (by decide)
    intro v hv he
    simp [start] at hv
    rcases hv with rfl | rfl | rfl | rfl | rfl
    · contradiction
    · contradiction
    · apply Losing.step 23 (by decide) h23 (by decide)
      intro v hv he
      simp [start] at hv
      rcases hv with rfl | rfl | rfl | rfl | rfl <;> contradiction
    · contradiction
    · contradiction
  · contradiction
  · contradiction
  · contradiction

theorem base_no_winning {active win} (hc : Closed edge active 5 win)
    (hs : ∀ x ∈ support, active x) : ∀ C, ¬ win C := by
  apply forced_losing hc start start_nodup (by decide) _ start_order (baseLosing active hs)
  intro a ha
  apply hs a
  simp [start] at ha
  rcases ha with rfl | rfl | rfl | rfl | rfl <;> decide

#print axioms forceReverse
#print axioms exactMembership
#print axioms moveMembership
#print axioms losing_excludes
#print axioms forced_losing
#print axioms start_order
#print axioms baseLosing
#print axioms base_no_winning
-- Check all 27 translates by exact reduction of local adjacency and membership.
def tr (t : Nat) (x : Nat) := add t x
def tstart (t : Nat) := start.map (tr t)
def tsupport (t : Nat) := support.map (tr t)
def defs (C : List Nat) (a : Nat) := C.filter (fun v => decide (edge v a))
def move (C : List Nat) (a v : Nat) := a :: C.erase v

def localCert (t : Nat) : Prop :=
  let C := tstart t
  let C9 := move C (tr t 2) (tr t 9)
  let C1 := move C (tr t 2) (tr t 1)
  let C11 := move C1 (tr t 6) (tr t 11)
  C.Nodup ∧ C.length = 5 ∧ C.Pairwise (fun a b => ¬ edge a b) ∧
  tr t 2 ∉ C ∧ defs C (tr t 2) = [tr t 9, tr t 1] ∧
  C9.Nodup ∧ tr t 7 ∉ C9 ∧ defs C9 (tr t 7) = [] ∧
  C1.Nodup ∧ tr t 6 ∉ C1 ∧ defs C1 (tr t 6) = [tr t 11] ∧
  C11.Nodup ∧ tr t 23 ∉ C11 ∧ defs C11 (tr t 23) = []

instance (t : Nat) : Decidable (localCert t) := by unfold localCert; infer_instance

theorem allLocalCert : ∀ t : Fin 27, localCert t.val := by decide

theorem in_defs {C : List Nat} {a v : Nat} (hv : v ∈ C) (he : edge v a) : v ∈ defs C a := by
  simp [defs, hv, he]

theorem translated_no_winning (t : Fin 27) {active win} (hc : Closed edge active 5 win)
    (hs : ∀ x ∈ tsupport t.val, active x) : ∀ C, ¬ win C := by
  have h := allLocalCert t
  dsimp only [localCert] at h
  obtain ⟨hn,hlen,hord,h2,hd2,hn9,h7,hd7,hn1,h6,hd6,hn11,h23,hd23⟩ := h
  have act (x : Nat) (hx : x ∈ support) : active (tr t.val x) :=
    hs _ (List.mem_map_of_mem hx)
  refine forced_losing hc (tstart t.val) hn hlen ?_ hord ?_
  · intro a ha
    obtain ⟨b,hb,rfl⟩ := List.mem_map.mp ha
    apply act b
    simp [start] at hb
    rcases hb with rfl | rfl | rfl | rfl | rfl <;> decide
  · apply Losing.step (tr t.val 2) hn (act 2 (by decide)) h2
    intro v hv he
    have hv' := in_defs hv he
    rw [hd2] at hv'
    simp at hv'
    rcases hv' with rfl | rfl
    · apply Losing.step (tr t.val 7) hn9 (act 7 (by decide)) h7
      intro v hv he
      have hx := in_defs hv he
      change v ∈ defs (move (tstart t.val) (tr t.val 2) (tr t.val 9)) (tr t.val 7) at hx
      rw [hd7] at hx
      contradiction
    · apply Losing.step (tr t.val 6) hn1 (act 6 (by decide)) h6
      intro v hv he
      have hx := in_defs hv he
      change v ∈ defs (move (tstart t.val) (tr t.val 2) (tr t.val 1)) (tr t.val 6) at hx
      rw [hd6] at hx
      simp at hx
      subst v
      apply Losing.step (tr t.val 23) hn11 (act 23 (by decide)) h23
      intro v hv he
      have hx := in_defs hv he
      change v ∈ defs (move (move (tstart t.val) (tr t.val 2) (tr t.val 1)) (tr t.val 6) (tr t.val 11)) (tr t.val 23) at hx
      rw [hd23] at hx
      contradiction

#print axioms allLocalCert
#print axioms translated_no_winning

end ST27Short94
