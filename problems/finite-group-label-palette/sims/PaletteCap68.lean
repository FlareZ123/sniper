import Std

def bx (x y : Fin 2) : Fin 2 := ⟨(x.val + y.val) % 2, by omega⟩
def capI (D t : Fin 2) : Nat := 2*D.val+t.val
def capO (D t : Fin 2) : Nat := 2*(1-D.val)+1-t.val
def physicalResidue (c0 f B a : Fin 2) : Nat := (bx c0 f).val + 2*(bx B a).val

theorem cap_center_safe : ∀ (c0 B a D : Fin 2),
    let t := bx c0 (bx D (bx B a))
    physicalResidue c0 1 B a ≠ capI D t ∧
    physicalResidue c0 1 B a ≠ capO D t := by decide

theorem cap_gauge_agrees : ∀ (c0 t : Fin 2), bx (bx c0 t) c0 = t := by decide

theorem cap_spin_reversal : ∀ (D B a : Fin 2),
  2 * (bx D (bx B (bx a 1))).val + 2 * (bx D (bx B a)).val = 2 := by decide

theorem exceptional_cut (d tau : Nat) (hd : 32 ≤ d) (ht : 3*tau ≤ d)
    (bad : (d : Int) - 2*tau - 15 ≤ -4) : d = 33 ∧ tau = 11 := by omega

theorem odd_cut_crossing (a b c d : Nat) (h1 : a+b=3) (h2 : a+c=3)
    (h3 : b+c=3) : False := by omega

theorem incompatible_laminar_partitions (rA rB x y : Nat)
    (hA : 4 ≤ 3*rA) (hB : 4 ≤ 3*rB)
    (hx : x+4=3*rB) (hy : y+4=3*rA)
    (hu : 4+x+y=3*rA) : False := by omega

#print axioms cap_center_safe
#print axioms cap_gauge_agrees
#print axioms cap_spin_reversal
#print axioms exceptional_cut
#print axioms odd_cut_crossing
#print axioms incompatible_laminar_partitions
