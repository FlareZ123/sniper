import Lean
namespace ActualSquareEnergy136

abbrev Grid := Int → Int → Int

def X (g : Grid) (i j : Int) := g (i+1) j + g (i-1) j - 2*g i j
def Y (g : Grid) (i j : Int) := g i (j+1) + g i (j-1) - 2*g i j
def C (g : Grid) (i j : Int) := g (i+1) j + g i (j+1) - g (i+1) (j+1) - g i j
def P (g : Grid) (i j : Int) := g (i-1) j + g i (j-1) - g (i-1) (j-1) - g i j

theorem east_west_sym (g : Grid) (i j : Int) :
    Y g i j - C g i j = Y g (i+1) j - P g (i+1) j := by
  have h : i+1-1=i := by omega
  simp [Y,C,P,h]
  omega

theorem north_south_sym (g : Grid) (i j : Int) :
    X g i j - C g i j = X g i (j+1) - P g i (j+1) := by
  have h : j+1-1=j := by omega
  simp [X,C,P,h]
  omega

theorem diagonal_sym (g : Grid) (i j : Int) : C g i j = P g (i+1) (j+1) := by
  have h : i+1-1=i := by omega
  have h' : j+1-1=j := by omega
  simp [C,P,h,h']
  omega

theorem caccioppoli_edge (u v s t : Int) :
    (v-u)*(t*t*v-s*s*u) = (t*v-s*u)^2-u*v*(t-s)^2 := by grind

theorem sq_nonneg (a : Int) : 0 ≤ a*a := by
  by_cases h : 0 ≤ a
  · exact Int.mul_nonneg h h
  · have hh := Int.mul_nonneg (show 0 ≤ -a by omega) (show 0 ≤ -a by omega)
    grind

theorem detour (u v z : Int) : (u-v)^2 ≤ 2*((u-z)^2+(z-v)^2) := by
  have h := sq_nonneg (u+v-2*z)
  grind

theorem adjacent_pair (x y c p M : Int) (hy : y ≤ M) (hc : c ≤ M)
    (hxc : c ≤ x) (hyp : p ≤ y) :
    2*x*y-c*c-p*p ≤ 2*M*((x-c)+(y-p)) := by
  have h1 := Int.mul_nonneg (show 0 ≤ M-y by omega) (show 0 ≤ x-c by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ M-c by omega) (show 0 ≤ y-p by omega)
  have h3 := sq_nonneg (c-p)
  grind

theorem weight_sum (x y c p : Int) (hc : c ≤ x) (hp : p ≤ y) :
    x+y ≤ 2*x+2*y-c-p := by omega

theorem diagonal_sum (x y c p : Int) :
    (2*y-c-p)*(2*x-c-p)+(c+p)*((2*y-c-p)+(2*x-c-p)) =
      2*(2*x*y-c*c-p*p)+(c-p)^2 := by grind

#print axioms east_west_sym
#print axioms north_south_sym
#print axioms diagonal_sym
#print axioms caccioppoli_edge
#print axioms detour
#print axioms adjacent_pair
#print axioms weight_sum
#print axioms diagonal_sum
end ActualSquareEnergy136
