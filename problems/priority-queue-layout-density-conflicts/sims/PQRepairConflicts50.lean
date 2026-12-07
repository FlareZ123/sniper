import Std

namespace PQRepairConflicts50

abbrev Lit := Nat × Bool
abbrev Formula := List (Lit × Lit)
abbrev Valuation := Nat → Bool

def ev (A : Valuation) (l : Lit) : Bool := A l.1 == l.2

def Sat (F : Formula) (A : Valuation) : Prop :=
  ∀ C ∈ F, ev A C.1 = true ∨ ev A C.2 = true

def maj (a b c : Bool) : Bool := (a && b) || (a && c) || (b && c)

def majVal (A B C : Valuation) : Valuation := fun x => maj (A x) (B x) (C x)

theorem eval_majority (A B C : Valuation) (l : Lit) :
    ev (majVal A B C) l = maj (ev A l) (ev B l) (ev C l) := by
  rcases l with ⟨x, b⟩
  cases b <;> cases hA : A x <;> cases hB : B x <;> cases hC : C x <;>
    simp [ev, majVal, maj, hA, hB, hC]

theorem clause_majority (a b c d e f : Bool)
    (h1 : a = true ∨ b = true) (h2 : c = true ∨ d = true)
    (h3 : e = true ∨ f = true) : maj a c e = true ∨ maj b d f = true := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    simp [maj] at *

theorem sat_majority (F : Formula) (A B C : Valuation)
    (hA : Sat F A) (hB : Sat F B) (hC : Sat F C) : Sat F (majVal A B C) := by
  intro D hD
  rw [eval_majority, eval_majority]
  exact clause_majority _ _ _ _ _ _ (hA D hD) (hB D hD) (hC D hD)

-- Full finite positive-unit extension theorem for arbitrary 2-CNF (units
-- represented by repeated literals). Pairwise compatibility, including a
-- variable paired with itself, is sufficient. No bound on the number of pins.
theorem extend_pins (F : Formula) (pins : List Nat)
    (base : ∃ A, Sat F A)
    (pairs : ∀ u ∈ pins, ∀ v ∈ pins, ∃ A, Sat F A ∧ A u = true ∧ A v = true) :
    ∃ A, Sat F A ∧ ∀ u ∈ pins, A u = true := by
  match pins with
  | [] =>
    obtain ⟨A,hA⟩ := base
    exact ⟨A,hA,by simp⟩
  | [x] =>
    obtain ⟨A,hA,hx,_⟩ := pairs x (by simp) x (by simp)
    exact ⟨A,hA,by intro u hu; simp at hu; subst u; exact hx⟩
  | [x,y] =>
    obtain ⟨A,hA,hx,hy⟩ := pairs x (by simp) y (by simp)
    refine ⟨A,hA,?_⟩
    intro u hu
    simp at hu
    rcases hu with rfl | rfl
    · exact hx
    · exact hy
  | x::y::z::rest =>
    have s1 : ∀ a ∈ y::z::rest, a ∈ x::y::z::rest :=
      fun a ha => List.mem_cons_of_mem x ha
    have s2 : ∀ a ∈ x::z::rest, a ∈ x::y::z::rest := by
      intro a ha
      rcases List.mem_cons.mp ha with he | he
      · exact List.mem_cons.mpr (Or.inl he)
      · exact List.mem_cons_of_mem x (List.mem_cons_of_mem y he)
    have s3 : ∀ a ∈ x::y::rest, a ∈ x::y::z::rest := by
      intro a ha
      rcases List.mem_cons.mp ha with he | he
      · exact List.mem_cons.mpr (Or.inl he)
      · rcases List.mem_cons.mp he with he | he
        · exact List.mem_cons_of_mem x (List.mem_cons.mpr (Or.inl he))
        · exact List.mem_cons_of_mem x (List.mem_cons_of_mem y (List.mem_cons_of_mem z he))
    obtain ⟨A,hA,pA⟩ := extend_pins F (y::z::rest) base (fun u hu v hv => pairs u (s1 u hu) v (s1 v hv))
    obtain ⟨B,hB,pB⟩ := extend_pins F (x::z::rest) base (fun u hu v hv => pairs u (s2 u hu) v (s2 v hv))
    obtain ⟨C,hC,pC⟩ := extend_pins F (x::y::rest) base (fun u hu v hv => pairs u (s3 u hu) v (s3 v hv))
    refine ⟨majVal A B C, sat_majority F A B C hA hB hC, ?_⟩
    intro u hu
    rcases List.mem_cons.mp hu with rfl | hu
    · have h1 := pB u (by simp)
      have h2 := pC u (by simp)
      simp [majVal, maj, h1, h2]
    · rcases List.mem_cons.mp hu with rfl | hu
      · have h1 := pA u (by simp)
        have h2 := pC u (by simp)
        simp [majVal, maj, h1, h2]
      · rcases List.mem_cons.mp hu with rfl | hu
        · have h1 := pA u (by simp)
          have h2 := pB u (by simp)
          simp [majVal, maj, h1, h2]
        · have h1 := pA u (List.mem_cons_of_mem y (List.mem_cons_of_mem z hu))
          have h2 := pB u (List.mem_cons_of_mem x (List.mem_cons_of_mem z hu))
          have h3 := pC u (List.mem_cons_of_mem x (List.mem_cons_of_mem y hu))
          simp [majVal, maj, h1, h2, h3]
termination_by pins.length

-- A two-unit contradiction is an incompatibility of one or both pins.
theorem forced_pair_alternative (u u' v v' : Prop)
    (c1 : u ∨ u') (c2 : v ∨ v') (bad : ¬ (u ∧ v)) : u' ∨ v' := by
  rcases c1 with hu | hu
  · rcases c2 with hv | hv
    · exact False.elim (bad ⟨hu,hv⟩)
    · exact Or.inr hv
  · exact Or.inl hu

-- Implication-graph local form of pair incompatibility.
theorem reach_conflict {V : Type} (R : V → V → Prop) (neg : V → V)
    (inv : ∀ x, neg (neg x) = x)
    (trans : ∀ x y z, R x y → R y z → R x z)
    (contra : ∀ x y, R x y → R (neg y) (neg x))
    {p q l : V} (hp : R p l) (hq : R q (neg l)) : R p (neg q) := by
  have h := contra q (neg l) hq
  rw [inv] at h
  exact trans p l (neg q) hp h

def Nbr {V : Type} (R : V → V → Prop) (B : V → Prop) (x : V) : Prop :=
  ∃ b, B b ∧ R b x

def Conflict {V : Type} (R : V → V → Prop) (A B : V → Prop) : Prop :=
  ∃ a b, A a ∧ B b ∧ R a b

-- If a small witness subbundle preserves the neighborhood, replacing the
-- other bundle by that witness preserves exactly the compatibility test.
theorem compressed_neighbor_test {V : Type} (R : V → V → Prop)
    (sym : ∀ x y, R x y → R y x) (A B B' : V → Prop)
    (same : ∀ x, Nbr R B x ↔ Nbr R B' x) :
    Conflict R A B ↔ Conflict R A B' := by
  constructor
  · rintro ⟨a,b,ha,hb,hr⟩
    obtain ⟨b',hb',hr'⟩ := (same a).mp ⟨b,hb,sym a b hr⟩
    exact ⟨a,b',ha,hb',sym b' a hr'⟩
  · rintro ⟨a,b',ha,hb',hr'⟩
    obtain ⟨b,hb,hr⟩ := (same a).mpr ⟨b',hb',sym a b' hr'⟩
    exact ⟨a,b,ha,hb,sym b a hr⟩

-- Representative-oracle recursion: once x is excluded from a candidate's
-- neighborhood, avoiding Q minus x is equivalent to avoiding Q.
theorem query_remove {V : Type} (S Q : V → Prop) (x : V) (hx : ¬ S x) :
    (∀ y, Q y → ¬ S y) ↔ (∀ y, Q y → y ≠ x → ¬ S y) := by
  constructor
  · intro h y hy _; exact h y hy
  · intro h y hy
    by_cases he : y = x
    · subst y; exact hx
    · exact h y hy he

-- Outside a vertex cover, a maximal independent set is uniquely determined
-- by its intersection with the cover.
theorem outside_cover_completion {V : Type} (R : V → V → Prop)
    (C M : V → Prop) (cover : ∀ a b, R a b → C a ∨ C b)
    (indep : ∀ a b, M a → M b → ¬ R a b)
    (maximal : ∀ a, ¬ M a → ∃ b, M b ∧ R a b)
    (v : V) (hv : ¬ C v) : M v ↔ ¬ ∃ b, C b ∧ M b ∧ R v b := by
  constructor
  · intro hm h
    obtain ⟨b,_,hb,hr⟩ := h
    exact indep v b hm hb hr
  · intro h
    by_cases hm : M v
    · exact hm
    · obtain ⟨b,hb,hr⟩ := maximal v hm
      rcases cover v b hr with hc | hc
      · exact False.elim (hv hc)
      · exact False.elim (h ⟨b,hc,hb,hr⟩)

-- The degree-three core of a bridgeless noncycle component has at most
-- 3(r-1) edges, where m-n+1=r. Suppressed degree-two paths share columns.
theorem core_edge_bound (m n r : Nat) (hr : 1 ≤ r)
    (rank : m+1 = n+r) (degree : 3*n ≤ 2*m) : m ≤ 3*(r-1) := by omega

#print axioms eval_majority
#print axioms clause_majority
#print axioms sat_majority
#print axioms extend_pins
#print axioms forced_pair_alternative
#print axioms reach_conflict
#print axioms compressed_neighbor_test
#print axioms query_remove
#print axioms outside_cover_completion
#print axioms core_edge_bound

end PQRepairConflicts50
