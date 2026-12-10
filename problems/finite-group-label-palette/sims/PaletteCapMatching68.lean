import Std

def bx (x y : Fin 2) : Fin 2 := ⟨(x.val+y.val)%2, by omega⟩
def phys (c f B a : Fin 2) : Nat := (bx c f).val + 2*(bx B a).val
def I (D t : Fin 2) : Nat := 2*D.val+t.val
def O (D t : Fin 2) : Nat := 2*(1-D.val)+1-t.val

theorem genuine_pair_safe : ∀ (c B a : Fin 2),
    phys c 1 B a ≠ phys (bx c 1) 0 (bx B 1) a := by decide

theorem cap_pair_safe : ∀ (c B C a D t : Fin 2),
    let X := phys c 1 B a
    let Y := phys c 0 C (bx (bx a B) C)
    ¬ (X=I D t ∧ Y=O D t) ∧ ¬ (X=O D t ∧ Y=I D t) := by decide

theorem zero_sum_high (x y : Int) (a b : Fin 2)
    (hx : x % 8 = (1+4*(a.val : Int)) % 8)
    (hy : y % 8 = (-1+4*(b.val : Int)) % 8)
    (hs : (x+y) % 8 = 0) : a = b := by
  have ha := a.isLt
  have hb := b.isLt
  apply Fin.ext
  omega

theorem signed_difference_high (x y : Int) (a b : Fin 2) (D : Fin 2)
    (hx : x % 8 = (1+4*(a.val : Int)) % 8)
    (hy : y % 8 = (-1+4*(b.val : Int)) % 8)
    (hs : x-y = 2-4*(D.val : Int)) : bx a b = D := by
  have ha := a.isLt
  have hb := b.isLt
  have hd := D.isLt
  apply Fin.ext
  simp [bx]
  omega

theorem genuine_cluster_parity (m n k : Int) :
    ((m+1)+n-k) % 2 = (m+n+1-k) % 2 := by omega

theorem cap_cluster_parity (m n k : Int) :
    ((m+1)+n+(2*n+1-k)) % 2 = (m+n+1-k+1) % 2 := by omega

theorem deficit_rounding (eta : Int) (h_even : eta % 2 = 0)
    (h_bound : 2*eta >= -3) : eta >= 0 := by omega

theorem family_sink_capacity (k : Int) (hk : k >= 3) : k <= 3*(k-2) := by omega

#print axioms genuine_pair_safe
#print axioms cap_pair_safe
#print axioms zero_sum_high
#print axioms signed_difference_high
#print axioms genuine_cluster_parity
#print axioms cap_cluster_parity
#print axioms deficit_rounding
#print axioms family_sink_capacity

theorem four_sum_high (x y : Int) (a b : Fin 2)
    (hx : x % 8 = (1+4*(a.val : Int)) % 8)
    (hy : y % 8 = (-1+4*(b.val : Int)) % 8)
    (hs : (x+y) % 8 = 4) : a ≠ b := by
  intro h
  have ha := a.isLt
  subst b
  omega

theorem virtual_xor_avoid : ∀ (a b c d : Fin 2),
    bx a b ≠ bx c d → a ≠ c ∨ b ≠ d := by decide

theorem cap_virtual_phase (x y z q : Int) (a b D : Fin 2)
    (hx : x % 8 = (1+4*(a.val : Int)) % 8)
    (hy : y % 8 = (-1+4*(b.val : Int)) % 8)
    (hxy : x-y = z-2*q)
    (hz : z % 8 = (2+4*(D.val : Int)+2*q) % 8) : bx a b = D := by
  have ha := a.isLt
  have hb := b.isLt
  have hd := D.isLt
  apply Fin.ext
  simp [bx]
  omega

theorem cap_virtual_cluster_parity (m n k q z : Int)
    (hz : z % 4 = (2+2*q) % 4) :
    ((m+1)+n-q+(2*n+1-k-q)) % 2 = (m+n+1-k-q+z/2) % 2 := by omega

#print axioms four_sum_high
#print axioms virtual_xor_avoid
#print axioms cap_virtual_phase
#print axioms cap_virtual_cluster_parity
