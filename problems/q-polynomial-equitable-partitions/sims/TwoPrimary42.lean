import Std

set_option warningAsError true

namespace TwoPrimary42

inductive Label5 where
  | theta | eta | xi | zeta | omega
  deriving DecidableEq, Repr

def coord (z w : Bool × Bool) : Label5 -> Bool × Bool
  | .theta => (false,false)
  | .eta => (true,true)
  | .xi => (false,false)
  | .zeta => z
  | .omega => w

def crossed (x : Bool × Bool) : Prop := x.1 ≠ x.2

def admissible (x y : Bool × Bool) : Prop := x.1 ≠ y.1 ∧ x.2 ≠ y.2

def low : Label5 -> Bool
  | .theta | .eta | .xi => true
  | _ => false

theorem crossed_partner (x y : Bool × Bool) (hc : crossed x) (h : admissible x y) :
    crossed y := by
  rcases x with ⟨a,b⟩
  rcases y with ⟨c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [crossed,admissible]

theorem crossed_labels (z w : Bool × Bool) (l m : Label5)
    (hc : crossed (coord z w l)) (h : admissible (coord z w l) (coord z w m)) :
    (l = .zeta ∧ m = .omega) ∨ (l = .omega ∧ m = .zeta) := by
  have hm := crossed_partner _ _ hc h
  cases l <;> cases m <;> simp_all [coord,crossed,admissible]

theorem crossed_witness_both (z w : Bool × Bool) (l m : Label5)
    (hc : crossed (coord z w l)) (h : admissible (coord z w l) (coord z w m)) :
    crossed z ∧ crossed w := by
  have hm := crossed_partner _ _ hc h
  rcases crossed_labels z w l m hc h with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact ⟨hc,hm⟩
  · exact ⟨hm,hc⟩

theorem low_pair_propagation (z w : Bool × Bool) (l m : Label5)
    (hl : low l = true) (hm : low m = true)
    (hp : (coord z w l).1 ≠ (coord z w m).1) :
    admissible (coord z w l) (coord z w m) := by
  cases l <;> cases m <;> simp_all [coord,low,admissible]

theorem crossed_high_excludes_mixed_pair (z w : Bool × Bool) (l m : Label5)
    (hz : crossed z) (hw : crossed w)
    (hl : low l = true) (h : admissible (coord z w l) (coord z w m)) :
    low m = true := by
  rcases z with ⟨a,b⟩
  rcases w with ⟨c,d⟩
  cases l <;> cases m <;> cases a <;> cases b <;> cases c <;> cases d <;>
    simp_all [coord,low,crossed,admissible]

inductive Label4 where
  | theta | eta | xi | zeta
  deriving DecidableEq, Repr

def coarsens {A B : Type} (f : Label4 -> A) (g : Label4 -> B) : Prop :=
  ∀ a b, g a = g b -> f a = f b

theorem triple_partitions_comparable {A B : Type} (f : Label4 -> A) (g : Label4 -> B)
    (hf1 : f .theta = f .eta) (hf2 : f .eta = f .xi)
    (hg1 : g .theta = g .eta) (hg2 : g .eta = g .xi) :
    coarsens f g ∨ coarsens g f := by
  classical
  by_cases hf : f .theta = f .zeta
  · left
    intro a b _
    cases a <;> cases b <;> (try simp only [←hf2, ←hf1]) <;> first | rfl | exact hf | exact hf.symm
  · by_cases hg : g .theta = g .zeta
    · right
      intro a b _
      cases a <;> cases b <;> (try simp only [←hg2, ←hg1]) <;> first | rfl | exact hg | exact hg.symm
    · left
      intro a b hab
      cases a <;> cases b <;> (try simp only [←hf2, ←hf1, ←hg2, ←hg1] at hab ⊢) <;>
        first | rfl | exact False.elim (hg hab) | exact False.elim (hg hab.symm)

#print axioms crossed_partner
#print axioms crossed_labels
#print axioms crossed_witness_both
#print axioms low_pair_propagation
#print axioms crossed_high_excludes_mixed_pair
#print axioms triple_partitions_comparable

end TwoPrimary42
