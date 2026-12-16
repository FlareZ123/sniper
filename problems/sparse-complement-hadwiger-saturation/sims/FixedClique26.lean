import Std

namespace FixedClique26

theorem sq_succ (n : Nat) : (n+1)^2 = n^2 + 2*n + 1 := by
  simp [Nat.pow_succ, Nat.add_mul, Nat.mul_add]
  omega

theorem transfer_decreases (n m : Nat) (h : m + 2 <= n) :
    (n - 1)^2 + (m+1)^2 < n^2 + m^2 := by
  have hn : n - 1 + 1 = n := by omega
  have h1 := sq_succ (n-1)
  rw [hn] at h1
  rw [sq_succ m]
  omega

theorem private_size (n m : Nat) (minimal : n^2 + m^2 <= (n-1)^2 + (m+1)^2) : n <= m+1 := by
  by_cases h : n <= m+1
  · exact h
  · have h' : m+2 <= n := by omega
    have := transfer_decreases n m h'
    omega

-- A forest with at least two leaves and at most three distinct private
-- neighbors has a leaf with exactly one private neighbor. Here x,y
-- are the sizes of two of the nonempty disjoint private families.
theorem singleton_family (x y : Nat) (hx : 0 < x) (hy : 0 < y) (h : x+y <= 3) :
    x=1 ∨ y=1 := by omega

-- Count all g leaf charges, including one singleton private family
-- which must charge an entire branch of size at least n-1.
theorem two_boundary_bound (a b n g e q : Nat)
    (hn : n = a+g+e) (hg : 2 <= g) (hq : n <= q+1)
    (hcharge : e+q+2*(g-1) <= b-1) (hb : 1 <= b) :
    n <= (a+b)/2 := by omega

theorem near_diagonal (a b n : Nat) (hn : n<=a+1 ∨ n<=(a+b)/2) (hab : a+2<=b) : n<=(a+b)/2 := by omega

theorem boundary_saturation (a b c : Nat)
    (ha : 1<=a) (h : b<=a+1) (hc : a<=c) (hcap : c<=b-1) : b=a+1 ∧ c=a := by omega

theorem two_x_neighbors (a r : Nat) (hr : r<=a)
    (hcap : 2+(a-r)<=a) : 2<=r := by omega

-- Sum-of-squares improvement when the saturated C-branch splits into
-- two nonempty portions of sizes p and q. All algebra is over Nat.
theorem square_sum (p q : Nat) : (p+q)^2 = p^2+q^2+2*(p*q) := by
  simp [Nat.pow_succ, Nat.mul_add, Nat.mul_comm]
  omega

theorem boundary_split (a p q : Nat) (hp : 1<=p) (hq : 1<=q) (h : p+q=a) :
    a^2 + 1 + (p+1)^2 + (q+1)^2 < (a+1)^2 + a^2 + 1 + 1 := by
  have h1 := square_sum p q
  rw [h] at h1
  have h2 : 1 <= p*q := by
    exact Nat.mul_pos hp hq
  rw [sq_succ p, sq_succ q, sq_succ a]
  omega

theorem split_caps (a p q : Nat) (hp : 1<=p) (hq : 1<=q) (h : p+q=a) :
    p+1<=a ∧ q+1<=a := by omega

theorem cycle_cap (a b : Nat) : 3*((a+b+3)/3) >= a+b+1 := by omega

theorem edge_subdivision_cap (a b : Nat) (h : 2<=a+b) :
    ((a+b-1)+1)/2 = (a+b)/2 := by omega

#print axioms transfer_decreases
#print axioms private_size
#print axioms singleton_family
#print axioms two_boundary_bound
#print axioms near_diagonal
#print axioms boundary_saturation
#print axioms two_x_neighbors
#print axioms boundary_split
#print axioms split_caps
#print axioms cycle_cap
#print axioms edge_subdivision_cap

end FixedClique26
