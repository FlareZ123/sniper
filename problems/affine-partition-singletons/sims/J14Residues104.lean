import Std
namespace J14Residues104

-- All variables count actual directions or unordered collisions.
theorem constant_profiles (a k : Nat) (ha : 1 <= a) (hk : 1 <= k)
    (h : k + 17*a <= 7*a+14) : a = 1 ∧ k <= 4 := by omega

theorem six_rich_rows (mass : Nat) (h : 6*17 <= mass+15+7)
    (hm : mass <= 17*4+2) : False := by omega

theorem degree9_slice (cost c C : Nat) (h : 11*15 <= cost)
    (hc : cost <= 136+17*c) (hC : c <= C+1) : 1 <= C := by omega

theorem residue_one_clean (n a b c : Nat) (h : n+a+b=18)
    (hb : b<=2) (hc : 8*a+36*b=136+17*c) : c=0 := by omega

theorem residue_one_collapsed (n a b c : Nat) (h : n+a+b=17)
    (hn : n<=1) (hb : b<=2) (hc : 8*a+36*b=17*c) (_hcap : c<=8) :
    n=0 ∧ a=17 ∧ b=0 ∧ c=8 := by
  have B : b=0 ∨ b=1 ∨ b=2 := by omega
  rcases B with rfl|rfl|rfl <;> omega

theorem residue_two_three_B (n a c k : Nat) (h : n+a+3+c=18)
    (hc : c<=1) (hk : 8<=k ∧ k<=9) (he : 8*a+36*3+21*c=136+17*k) : False := by omega

theorem residue_two_missing (n a b c k : Nat) (h : n+a+b+c=18)
    (hb : b<=2) (hc : c<=1) (hn : n<=2*c) (_hk : k<=9)
    (he : 8*a+36*b+21*c=136+17*k) : False := by
  have B : b=0 ∨ b=1 ∨ b=2 := by omega
  have C : c=0 ∨ c=1 := by omega
  rcases B with rfl|rfl|rfl <;> rcases C with rfl|rfl <;> omega

theorem residue_two_clean (n a b k : Nat) (h : n+a+b=18)
    (hb : b<=2) (he : 8*a+36*b=136+17*k) : k=0 := by omega

theorem residue_two_collapsed (n a b c k : Nat) (h : n+a+b+c=17)
    (hn : n<=2) (hb : b<=3) (hc : c<=1) (hk : k<=9)
    (he : 8*a+36*b+21*c=17*k) : n=0 ∧ a=17 ∧ b=0 ∧ c=0 ∧ k=8 := by
  have B : b=0 ∨ b=1 ∨ b=2 ∨ b=3 := by omega
  have C : c=0 ∨ c=1 := by omega
  rcases B with rfl|rfl|rfl|rfl <;> rcases C with rfl|rfl <;> omega

theorem coincident_present (a b : Nat) (h : 8*a+36*b=153) : False := by omega

theorem coincident_absent (c cost : Nat) (hn : 17<=2*c) (hc : 21*c<=cost)
    (h : cost=187) : False := by omega

theorem three_vertex_weights (x y z : Nat) (hx : x<=4) (hy : y<=4) (hz : z<=4)
    (hpos : 1<=x ∧ 1<=y ∧ 1<=z) (hs : x+y+z>=8)
    (hc : x*(x-1)+y*(y-1)+z*(z-1)<=14) :
    (x=2 ∧ y=3 ∧ z=3) ∨ (x=3 ∧ y=2 ∧ z=3) ∨ (x=3 ∧ y=3 ∧ z=2) := by
  have X : x=1 ∨ x=2 ∨ x=3 ∨ x=4 := by omega
  have Y : y=1 ∨ y=2 ∨ y=3 ∨ y=4 := by omega
  have Z : z=1 ∨ z=2 ∨ z=3 ∨ z=4 := by omega
  rcases X with rfl|rfl|rfl|rfl <;> rcases Y with rfl|rfl|rfl|rfl <;>
    rcases Z with rfl|rfl|rfl|rfl <;> omega

#print axioms constant_profiles
#print axioms six_rich_rows
#print axioms degree9_slice
#print axioms residue_one_clean
#print axioms residue_one_collapsed
#print axioms residue_two_three_B
#print axioms residue_two_missing
#print axioms residue_two_clean
#print axioms residue_two_collapsed
#print axioms coincident_present
#print axioms coincident_absent
#print axioms three_vertex_weights
end J14Residues104
