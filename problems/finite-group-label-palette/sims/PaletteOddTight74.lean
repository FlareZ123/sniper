import Std
namespace PaletteOddTight74

-- The two dangerous branch types are disjoint. With an odd number of
-- pair incidences, either the near-half or high target has enough safe bits.
theorem safe_capacity (n d0 d1 : Int) (hn : n%2=1) (h3 : n>=3)
    (h0 : d0>=0) (h1 : d1>=0) (hs : d0+d1<=n) :
    d0 <= (n-1)/2 ∨ (d1 <= (n+3)/2 ∧ n>=3) := by omega

theorem reserve_after_fix (n d0 d1 : Int) (hn : n>=3)
    (h0 : d0>=0) (h1 : d1>=0) (hs : d0+d1<=n) :
    min d0 d1 < n := by omega

-- A negative virtual pair contributes one red incidence; a positive loop
-- contributes zero modulo two and its toggle shifts exactly the high bit.
theorem loop_toggle (s e : Int) (he : e=1 ∨ e= -1) :
    (s+2*e)%4=(s-2*e)%4 ∧ (s+2*e)%8 ≠ (s-2*e)%8 := by omega

theorem odd_pair_group (n m l r : Int) (hn : n%2=1)
    (hp : (n-m+l+r)%2=0) (hl : l=0) (hr : r=0) :
    m%2=1 ∧ (n-m)%2=0 := by omega

theorem single_active_group (e eps : Int) (he : e=1 ∨ e= -1)
    (hs : eps=1 ∨ eps= -1) :
    (-e+2*e=e) ∧ eps*(-e-2*e) = -3*(eps*e) := by
  rcases hs with h | h <;> subst eps <;> omega

-- Odd ambient weights W=2d+s, with middle-bit spin e and high bit a.
theorem rigid_weight (d D e a : Int) (hd : d%2=1) (hD : D%2=1) :
    (2*d+e+4*a)%8=(2*D+e)%8 ↔ ((d/2)+(a))%2=(D/2)%2 := by omega

theorem mixed_pair (d D e a : Int) (hd : d%2=1) (hD : D%2=1)
    (hm : (d/2)%2 ≠ (D/2)%2) :
    (2*d+e+4*a)%8 ≠ (2*D+e+4*a)%8 := by omega

theorem rigid_terminal_middle (d x r : Int) (hd : d%2=1)
    (h : r=(d-1)/2+x) : (r+d/2)%2=x%2 := by omega

theorem odd_boundary (k b : Int) (h : k%2=b%2) (hb : b=2) : k%2=0 := by omega

#print axioms safe_capacity
#print axioms reserve_after_fix
#print axioms loop_toggle
#print axioms odd_pair_group
#print axioms single_active_group
#print axioms rigid_weight
#print axioms mixed_pair
#print axioms rigid_terminal_middle
#print axioms odd_boundary
end PaletteOddTight74
