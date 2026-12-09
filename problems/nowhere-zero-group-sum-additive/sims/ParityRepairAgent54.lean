import Std

namespace ParityRepairAgent54
variable {V A : Type} [DecidableEq V]
abbrev Edge (V : Type) := V × V

def proper (G : List (Edge V)) (c : V → A) : Prop := ∀ e ∈ G, c e.1 ≠ c e.2

def recolor (c : V → A) (v : V) (a : A) : V → A := fun w => if w = v then a else c w

def parity (p : A → Bool) (c : V → A) : List V → Bool
  | [] => false
  | v :: U => xor (p (c v)) (parity p c U)

theorem recolor_proper (G : List (Edge V)) (U : List V) (c : V → A)
    (hc : proper G c) (hend : ∀ e ∈ G, e.1 ∈ U ∧ e.2 ∈ U)
    (v : V) (a : A) (unused : ∀ w ∈ U, c w ≠ a) : proper G (recolor c v a) := by
  intro e he
  have h := hc e he
  have hends := hend e he
  by_cases h1 : e.1 = v <;> by_cases h2 : e.2 = v
  · exfalso
    exact h (congrArg c (h1.trans h2.symm))
  · simpa [recolor,h1,h2] using Ne.symm (unused e.2 hends.2)
  · simpa [recolor,h1,h2] using unused e.1 hends.1
  · simpa [recolor,h1,h2] using h

theorem parity_recolor_outside (p : A → Bool) (c : V → A) (v : V) (a : A)
    (U : List V) (h : v ∉ U) : parity p (recolor c v a) U = parity p c U := by
  induction U with
  | nil => rfl
  | cons w U ih =>
    have hne : w ≠ v := by
      intro eq
      apply h
      simp [eq]
    have ht : v ∉ U := by
      intro hm
      apply h
      simp [hm]
    simp [parity,recolor,hne,ih ht]

theorem parity_xor_replace (a b z : Bool) :
    xor b z = xor (xor a z) (xor a b) := by
  cases a <;> cases b <;> cases z <;> decide

theorem xor_assoc' (a b c : Bool) : xor a (xor b c) = xor (xor a b) c := by
  cases a <;> cases b <;> cases c <;> decide

theorem parity_recolor (p : A → Bool) (c : V → A) (v : V) (a : A)
    (U : List V) (hn : U.Nodup) (hm : v ∈ U) :
    parity p (recolor c v a) U = xor (parity p c U) (xor (p (c v)) (p a)) := by
  induction U with
  | nil => simp at hm
  | cons w U ih =>
    have hnd := List.nodup_cons.mp hn
    by_cases hwv : w = v
    · subst w
      rw [parity,parity_recolor_outside p c v a U hnd.1,parity]
      simp only [recolor]
      exact parity_xor_replace _ _ _
    · have htail : v ∈ U := by
        rcases List.mem_cons.mp hm with he | he
        · exact False.elim (hwv he.symm)
        · exact he
      rw [parity,ih hnd.2 htail,parity]
      simp only [recolor,if_neg hwv]
      exact xor_assoc' _ _ _

-- A proper weight assignment using both parity cosets, and one unused
-- palette value, can realize either required total parity by changing at most one vertex.
theorem parity_repair (G : List (Edge V)) (U : List V) (hn : U.Nodup)
    (hend : ∀ e ∈ G, e.1 ∈ U ∧ e.2 ∈ U)
    (p : A → Bool) (c : V → A) (hc : proper G c) (S : A → Prop)
    (allowed : ∀ v ∈ U, S (c v)) (a : A) (ha : S a)
    (unused : ∀ v ∈ U, c v ≠ a)
    (hOpp : ∃ v ∈ U, p (c v) ≠ p a) (target : Bool) :
    ∃ d : V → A, proper G d ∧ (∀ v ∈ U, S (d v)) ∧ parity p d U = target := by
  by_cases h : parity p c U = target
  · exact ⟨c,hc,allowed,h⟩
  · obtain ⟨v,hv,hopp⟩ := hOpp
    refine ⟨recolor c v a,recolor_proper G U c hc hend v a unused,?_,?_⟩
    · intro w hw
      by_cases hwv : w = v
      · simp [recolor,hwv,ha]
      · simpa [recolor,hwv] using allowed w hw
    · rw [parity_recolor p c v a U hn hv]
      have hx : xor (p (c v)) (p a) = true := by
        cases h1 : p (c v) <;> cases h2 : p a <;> simp_all
      rw [hx]
      cases h1 : parity p c U <;> cases target <;> simp_all

#print axioms recolor_proper
#print axioms parity_recolor
#print axioms parity_repair
end ParityRepairAgent54
