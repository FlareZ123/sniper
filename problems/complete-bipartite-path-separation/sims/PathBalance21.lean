import Std
namespace PathBalance21

-- The exact change in the signed-degree squared potential under a swap.
theorem swap_delta (x y g : Int) :
    (x-g)*(x-g)+(y+g)*(y+g)-(x*x+y*y) = 2*g*(g-(x-y)) := by
  simp only [Int.sub_eq_add_neg, Int.add_mul, Int.mul_add, Int.mul_neg, Int.neg_mul,
    Int.mul_assoc]
  rw [Int.mul_comm x g, Int.mul_comm y g]
  omega

theorem direct_decrease (x y g : Int) (hg : g=1 ∨ g=2) (hd : x-y ≥ 3) :
    (x-g)*(x-g)+(y+g)*(y+g) < x*x+y*y := by
  have h := swap_delta x y g
  rcases hg with h1 | h2
  · subst g
    simp at h
    omega
  · subst g
    omega

theorem high_low_unit_decrease (x y : Int) (hd : x-y=2) :
    (x-1)*(x-1)+(y+1)*(y+1) = x*x+y*y-2 := by
  have h := swap_delta x y 1
  omega

theorem equal_potential_swap (x y g : Int) (hd : x-y=g) :
    x-g=y ∧ y+g=x ∧ (x-g)*(x-g)+(y+g)*(y+g)=x*x+y*y := by
  have h1 : x-g=y := by omega
  have h2 : y+g=x := by omega
  rw [h1,h2]
  exact ⟨rfl,rfl,by omega⟩

-- If the high-low swap of size 2 is potential-preserving, a formerly
-- adverse boundary pair of size -1 now strictly reduces the potential.
theorem two_swap_decrease (x y : Int) (hd : x-y=2) :
    ((x-2)+1)*((x-2)+1)+((y+2)-1)*((y+2)-1) = x*x+y*y-2 := by
  have h := high_low_unit_decrease x y hd
  have h1 : x-2+1=x-1 := by omega
  have h2 : y+2-1=y+1 := by omega
  rw [h1,h2,h]

-- Both possible bad-minimum signed layers have a large extreme set
-- and a small middle set; counts are not bounded experimentally.
theorem bad_minimum_zero_two (j k h z m : Nat)
    (hk : k=2*j-1 ∨ k=2*j) (hj : j≥2) (hh : h≥1)
    (hs : h+z+m=k) (hd : 2*h+m=j) : m≤j-2 ∧ h+z≥j+1 := by omega

theorem bad_minimum_minus_one_one (j k h z m : Nat)
    (hk : k=2*j-1 ∨ k=2*j) (hj : j≥2) (hz : z≥1)
    (hs : h+z+m=k) (hd : h=j+z) : m≤j-2 ∧ h+z≥j+2 := by omega

-- At saturation the total degree is even in every coordinate.
theorem saturated_balance (a b t : Nat) (he : a+b=2*t)
    (h1 : a≤b+1) (h2 : b≤a+1) : a=b := by omega

theorem saturated_independent_bound (a b t : Nat) (he : a+b=2*t)
    (h : b≤a+1) : b≤a := by omega

-- Complement-pair construction: each coordinate has ceil(n/2) words,
-- each part at most ceil(s/2), and s<=floor(n/2).
theorem balanced_part_path (n s part total : Nat) (hs : 2*s≤n)
    (hp : part≤(s+1)/2) (ht : total=(n+1)/2) : 2*part≤total+1 := by omega

-- Inductive step of the no-adjacent-equal multiset arrangement:
-- if a label exceeds ceil((n-2)/2), it has full old capacity.
theorem maximal_label_threshold (n s : Nat) (hn : 2≤n)
    (h : s≤(n+1)/2) (hb : (n-1)/2<s) : s=(n+1)/2 := by omega

theorem at_most_two_maximal (n a b c : Nat) (hn : 2≤n)
    (ha : (n+1)/2≤a) (hb : (n+1)/2≤b) (hc : (n+1)/2≤c)
    (hs : a+b+c≤n) : False := by omega

theorem removing_chosen_pair (n s : Nat) (hn : 2≤n) (hs : 1≤s)
    (h : s≤(n+1)/2) : s-1≤(n-1)/2 := by omega

-- Adjacent-layer signed-weight crossing, no unproved continuity assumption.
theorem crossing_zero_or_one (d g : Int) (hd : d<0) (hg : g=1 ∨ g=2)
    (hc : 0≤d+g) : d+g=0 ∨ d+g=1 := by omega

#print axioms swap_delta
#print axioms direct_decrease
#print axioms high_low_unit_decrease
#print axioms equal_potential_swap
#print axioms two_swap_decrease
#print axioms bad_minimum_zero_two
#print axioms bad_minimum_minus_one_one
#print axioms saturated_balance
#print axioms saturated_independent_bound
#print axioms balanced_part_path
#print axioms maximal_label_threshold
#print axioms at_most_two_maximal
#print axioms removing_chosen_pair
#print axioms crossing_zero_or_one
end PathBalance21
