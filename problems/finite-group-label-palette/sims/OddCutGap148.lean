import Std
namespace OddCutGap148

def bit (b : Bool) : Nat := if b then 1 else 0

theorem degree_two_proper_middle (x y z : Bool)
    (h : (1+bit x+bit y)%4 != (1+bit x+bit z)%4) :
    (1+bit x+bit y)%2 != (1+bit x+bit z)%2 := by
  cases x <;> cases y <;> cases z <;> simp_all [bit]

theorem complete_bipartite_interior_cut (r a b : Nat)
    (ha : 1 <= a) (har : a < r) (hb : b <= r) :
    r <= a*(r-b)+b*(r-a) := by
  have h1 : r-b <= a*(r-b) := by
    simpa using Nat.mul_le_mul_right (r-b) ha
  have h2 : b <= b*(r-a) := by
    have h : 1 <= r-a := by omega
    simpa using Nat.mul_le_mul_left b h
  omega

theorem even_tail_flip (f g : Bool) (h : f = g) : (bit f+bit g)%2=0 := by
  subst g; cases f <;> decide

theorem witness_root (k : Nat) (z : Bool)
    (h : (k + bit z)%2=1) :
    (k+1+2*bit z+2*k)%4 = (k+3)%4 := by omega

#print axioms degree_two_proper_middle
#print axioms complete_bipartite_interior_cut
#print axioms even_tail_flip
#print axioms witness_root
end OddCutGap148
