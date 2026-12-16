import Std

def R (D t a b : Fin 2) : Fin 4 := ⟨(2*D.val+3+t.val+a.val+b.val)%4, by omega⟩
def opp (t : Fin 2) : Fin 2 := ⟨1-t.val, by omega⟩
def mid (r : Fin 4) : Fin 2 := ⟨r.val%2, by omega⟩
def I (D t : Fin 2) : Fin 4 := ⟨2*D.val+t.val, by omega⟩
def O (D t : Fin 2) : Fin 4 := ⟨2*(1-D.val)+1-t.val, by omega⟩
def hits (D t : Fin 2) (r : Fin 4) : Prop := r=I D t ∨ r=O D t
instance (D t : Fin 2) (r : Fin 4) : Decidable (hits D t r) := inferInstanceAs (Decidable (_ ∨ _))

def safe (kind bit : Fin 2) (r : Fin 4) : Prop := if kind=1 then bit≠mid r else bit=mid r
instance (kind bit : Fin 2) (r : Fin 4) : Decidable (safe kind bit r) := inferInstanceAs (Decidable (if kind=1 then bit≠mid r else bit=mid r))

theorem opposite_middles : ∀ D t a b : Fin 2,
    mid (R D t a b) ≠ mid (R D t a (opp b)) := by decide

theorem two_through : ∀ D t g1 g2 h1 h2 : Fin 2,
    ∃ a b : Fin 2,
      (safe g1 a (R D t a b) ∨ safe g2 a (R D t a (opp b))) ∧
      (safe h1 b (R D t a b) ∨ safe h2 (opp b) (R D t a (opp b))) := by decide

theorem direct_cap_through : ∀ D Dp t h1 h2 : Fin 2,
    (Dp≠D ∨ h1≠1 ∨ h2≠1) →
    ∃ a b : Fin 2,
      (¬hits Dp a (R D t a b) ∨ ¬hits Dp a (R D t a (opp b))) ∧
      (safe h1 b (R D t a b) ∨ safe h2 (opp b) (R D t a (opp b))) := by decide

theorem direct_cap_anti_outer : ∀ D Dp t b : Fin 2,
    R D t (opp t) b = I D b ∧ R D t (opp t) (opp b) = I D (opp b) ∧
    (¬hits Dp (opp t) (R D t (opp t) b) ∨
     ¬hits Dp (opp t) (R D t (opp t) (opp b))) := by decide

theorem inner_equal_avoid : ∀ (D b : Fin 2) (X Y : Fin 4),
    ∃ t a : Fin 2, R D t a b ≠ X ∧ R D t a b ≠ Y := by decide

#print axioms opposite_middles
#print axioms two_through
#print axioms direct_cap_through
#print axioms direct_cap_anti_outer
#print axioms inner_equal_avoid
