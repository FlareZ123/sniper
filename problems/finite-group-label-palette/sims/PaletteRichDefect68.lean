import Std

def bx (x y : Fin 2) : Fin 2 := ⟨(x.val+y.val)%2, by omega⟩
def phys (c f B a : Fin 2) : Nat := (bx c f).val + 2*(bx B a).val
def alpha (c B k : Fin 2) := bx (bx c B) k
def negSign (c f : Fin 2) : Int := if bx c f = 0 then 1 else -1

theorem common_high_pattern : ∀ (c f B k : Fin 2),
    phys c f B (alpha c B k) / 2 = (bx c k).val := by decide

theorem transfer_sign : ∀ (c d f g : Fin 2),
    f ≠ g → negSign c f * negSign d g = (if c=d then -1 else 1) := by decide

theorem three_pairs_surject (k r : Nat) (hk : k>=3) (hr : r<4) :
    ∃ t : Nat, t<=k ∧ t%4=r := by
  exact ⟨r, by omega, by omega⟩

theorem aggregate_mod4 (deg m target z K : Int)
    (he : (deg+target)%2=0) (hk : K%2=0)
    (hz : z%8=(target-K)%8) :
    ((deg-2*m+z)/2)%4 = ((deg+target)/2-m-K/2)%4 := by omega

theorem odd_component_pin (r : Fin 8) (h : r.val%2=1) :
    ∃ z : Fin 8, (z.val=1 ∨ z.val=7) ∧
      (z.val=r.val ∨ z.val=(r.val+4)%8) := by decide +revert

#print axioms common_high_pattern
#print axioms transfer_sign
#print axioms three_pairs_surject
#print axioms aggregate_mod4
#print axioms odd_component_pin
