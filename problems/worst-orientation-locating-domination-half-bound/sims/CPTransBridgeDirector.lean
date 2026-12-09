import Std

namespace CPTrans

def arc (r : Nat) (e : BitVec ((2*r)*(2*r))) (u v : Nat) : Bool :=
  if u/2 = v/2 then false
  else if u < v then e.getLsbD (u*(2*r)+v)
  else !(e.getLsbD (v*(2*r)+u))

def selected (mask i : Nat) : Nat := 2*i + (if mask / 2^i % 2 = 1 then 1 else 0)
def omitted (mask i : Nat) : Nat := 2*i + (if mask / 2^i % 2 = 1 then 0 else 1)

def loc (r : Nat) (e : BitVec ((2*r)*(2*r))) (mask : Nat) : Bool :=
  (List.range r).all fun i => (List.range r).all fun j =>
    if i < j then (List.range r).any fun k =>
      arc r e (selected mask k) (omitted mask i) != arc r e (selected mask k) (omitted mask j)
    else true

def existsLoc (r : Nat) (e : BitVec ((2*r)*(2*r))) : Bool :=
  (List.range (2^r)).any (loc r e)

theorem selected_pair (m i : Nat) : selected m i / 2 = i := by
  unfold selected; split <;> omega

theorem omitted_pair (m i : Nat) : omitted m i / 2 = i := by
  unfold omitted; split <;> omega

theorem mates_distinct (m i : Nat) : selected m i ≠ omitted m i := by
  unfold selected omitted; split <;> simp_all <;> omega

theorem arc_mates (r : Nat) (e : BitVec ((2*r)*(2*r))) (m i : Nat) :
    arc r e (selected m i) (omitted m i) = false := by
  simp [arc, selected_pair, omitted_pair]

theorem arc_opposite (r : Nat) (e : BitVec ((2*r)*(2*r))) (u v : Nat)
    (h : u/2 ≠ v/2) : arc r e u v = !(arc r e v u) := by
  have hn : u ≠ v := by intro he; subst v; exact h rfl
  by_cases hu : u < v
  · have hv : ¬ v < u := by omega
    simp [arc, h, Ne.symm h, hu, hv]
  · have hv : v < u := by omega
    simp [arc, h, Ne.symm h, hu, hv]

theorem locating_iff (r : Nat) (e : BitVec ((2*r)*(2*r))) (m : Nat) :
    loc r e m = true ↔ ∀ i j, i < r → j < r → i < j →
      ∃ k, k < r ∧ arc r e (selected m k) (omitted m i) ≠
        arc r e (selected m k) (omitted m j) := by
  simp [loc, List.all_eq_true, List.any_eq_true]
  constructor
  · intro h i j hi hj hij; exact (h i hi j hj).resolve_left (by omega)
  · intro h i hi j hj; by_cases hij : i < j
    · exact Or.inr (h i j hi hj hij)
    · exact Or.inl (by omega)

theorem atMostOneZero (r : Nat) (e : BitVec ((2*r)*(2*r))) (m i j : Nat)
    (h : loc r e m = true) (hi : i < r) (hj : j < r)
    (zi : ∀ k, k < r → arc r e (selected m k) (omitted m i) = false)
    (zj : ∀ k, k < r → arc r e (selected m k) (omitted m j) = false) : i = j := by
  have hl := (locating_iff r e m).mp h
  by_cases hij : i < j
  · obtain ⟨k, hk, hne⟩ := hl i j hi hj hij
    exact False.elim (hne ((zi k hk).trans (zj k hk).symm))
  · by_cases hji : j < i
    · obtain ⟨k, hk, hne⟩ := hl j i hj hi hji
      exact False.elim (hne ((zj k hk).trans (zi k hk).symm))
    · omega

theorem repair_dominates (r : Nat) (e : BitVec ((2*r)*(2*r))) (m z i : Nat)
    (h : loc r e m = true) (hz : z < r) (hi : i < r) (hne : i ≠ z)
    (zz : ∀ k, k < r → arc r e (selected m k) (omitted m z) = false) :
    ∃ k, k < r ∧ arc r e (selected m k) (omitted m i) = true := by
  classical
  by_cases hn : ∃ k, k < r ∧ arc r e (selected m k) (omitted m i) = true
  · exact hn
  exfalso
  have zi : ∀ k, k < r → arc r e (selected m k) (omitted m i) = false := by
    intro k hk; cases hval : arc r e (selected m k) (omitted m i)
    · rfl
    · exact False.elim (hn ⟨k, hk, hval⟩)
  exact hne (atMostOneZero r e m i z h hi hz zi zz)

#print axioms selected_pair
#print axioms omitted_pair
#print axioms mates_distinct
#print axioms arc_mates
#print axioms arc_opposite
#print axioms locating_iff
#print axioms atMostOneZero
#print axioms repair_dominates
end CPTrans
