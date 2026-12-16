import Std

namespace MultipartiteReconstruction75

-- A cluster graph's profile counts components of size at least k.
-- Deleting from a component of size a changes only coordinate a.
def drop (P : Nat → Int) (a : Nat) : Nat → Int :=
  fun k => P k - if k = a then 1 else 0

theorem drop_distinct {P : Nat → Int} {a b : Nat} (h : a ≠ b) : drop P a ≠ drop P b := by
  intro he
  have hh := congrFun he a
  simp [drop,h] at hh
  omega

-- If two different cluster graphs share a card, its type is unique.
theorem common_profile_unique {P Q : Nat → Int} {a b c d : Nat}
    (hne : P ≠ Q) (h1 : drop P a = drop Q b) (h2 : drop P c = drop Q d) :
    a = c ∧ b = d := by
  have hab : a ≠ b := by
    intro hab
    subst b
    apply hne
    funext k
    have hh := congrFun h1 k
    simp only [drop] at hh
    omega
  have hpa : P a = Q a + 1 := by
    have hh := congrFun h1 a
    simp [drop,hab] at hh
    omega
  have hac : a = c := by
    by_cases hn : a=c
    · exact hn
    · have hh := congrFun h2 a
      simp [drop,hn] at hh
      split at hh <;> omega
  have hpb : P b = Q b - 1 := by
    have hh := congrFun h1 b
    simp [drop,Ne.symm hab] at hh
    omega
  have hbd : b = d := by
    by_cases hn : b=d
    · exact hn
    · have hh := congrFun h2 b
      simp [drop,hn] at hh
      split at hh <;> omega
  exact ⟨hac,hbd⟩

-- If two different deletions of P produce prescribed profiles, then
-- the signed difference of their unit-coordinate decrements determines
-- their ordered deletion coordinates.
theorem signed_unit_unique {a b c d : Nat} (hab : a ≠ b) (_hcd : c ≠ d)
    (he : ∀ k : Nat, ((if k=a then 1 else 0) : Int) - (if k=b then 1 else 0) =
      (if k=c then 1 else 0) - (if k=d then 1 else 0)) : a=c ∧ b=d := by
  have ha := he a
  simp [hab] at ha
  have hac : a=c := by
    by_cases hn : a=c
    · exact hn
    · simp [hn] at ha
      split at ha <;> omega
  have hb := he b
  simp [Ne.symm hab] at hb
  have hbd : b=d := by
    by_cases hn : b=d
    · exact hn
    · simp [hn] at hb
      split at hb <;> omega
  exact ⟨hac,hbd⟩

-- The endpoint-deleted P3 contributes a K2, and the center-deleted
-- P3 contributes two K1's.  In cumulative coordinates the former minus
-- latter is -e_1+e_2.  Thus if both are cards of a cluster graph, the
-- center card came from deleting size 2, the endpoint card size 1.
theorem center_endpoint_sizes {P E C : Nat → Int} {a b : Nat}
    (hE : E = drop P a) (hC : C = drop P b)
    (h : ∀ k, E k - C k = (if k=2 then 1 else 0) - (if k=1 then 1 else 0)) :
    a=1 ∧ b=2 := by
  have hba : b≠a := by
    intro he
    subst b
    have hh := h 2
    rw [hE,hC] at hh
    simp at hh
  have he : ∀ k : Nat, ((if k=b then 1 else 0) : Int) - (if k=a then 1 else 0) =
      (if k=2 then 1 else 0) - (if k=1 then 1 else 0) := by
    intro k
    have hh := h k
    rw [hE,hC] at hh
    simp only [drop] at hh
    omega
  have hh := signed_unit_unique hba (by decide : (2 : Nat)≠1) he
  exact ⟨hh.2,hh.1⟩

def P3 {V : Type} (E : V → V → Prop) (a b c : V) : Prop :=
  a≠b ∧ b≠c ∧ a≠c ∧ E a b ∧ E b c ∧ ¬E a c

def contains3 {V : Type} (a b c x : V) : Prop := x=a ∨ x=b ∨ x=c

theorem p3_isolated {V : Type} {E : V → V → Prop} (symm : ∀ {u v}, E u v → E v u)
    {a b c : V} (hp : P3 E a b c)
    (all : ∀ x y z, P3 E x y z → contains3 x y z a ∧ contains3 x y z b ∧ contains3 x y z c)
    (x : V) (xa : x≠a) (xb : x≠b) (xc : x≠c) : ¬E x a ∧ ¬E x b ∧ ¬E x c := by
  classical
  rcases hp with ⟨ab,bc,ac,eab,ebc,eac⟩
  have na : ¬E x a := by
    intro ea
    by_cases eb : E x b
    · by_cases ec : E x c
      · have h := (all a x c ⟨Ne.symm xa,xc,ac,symm ea,ec,eac⟩).2.1
        rcases h with h | h | h
        · exact ab h.symm
        · exact xb h.symm
        · exact bc h
      · have h := (all x b c ⟨xb,bc,xc,eb,ebc,ec⟩).1
        rcases h with h | h | h
        · exact xa h.symm
        · exact ab h
        · exact ac h
    · have h := (all x a b ⟨xa,ab,xb,ea,eab,eb⟩).2.2
      rcases h with h | h | h
      · exact xc h.symm
      · exact ac h.symm
      · exact bc h.symm
  have nb : ¬E x b := by
    intro eb
    have h := (all x b a ⟨xb,Ne.symm ab,xa,eb,symm eab,na⟩).2.2
    rcases h with h | h | h
    · exact xc h.symm
    · exact bc h.symm
    · exact ac h.symm
  have nc : ¬E x c := by
    intro ec
    have h := (all x c b ⟨xc,Ne.symm bc,xb,ec,symm ebc,nb⟩).1
    rcases h with h | h | h
    · exact xa h.symm
    · exact ac h
    · exact ab h
  exact ⟨na,nb,nc⟩

#print axioms drop_distinct
#print axioms common_profile_unique
#print axioms signed_unit_unique
#print axioms center_endpoint_sizes
#print axioms p3_isolated
end MultipartiteReconstruction75
