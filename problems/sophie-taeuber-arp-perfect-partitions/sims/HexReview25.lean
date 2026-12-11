import Std

namespace HexReview25

-- Source-independent Y-network range inequality. The two positive axial
-- coordinates are p=s-q and q; the third is -s.
theorem y_range_bound (n s q : Int) (hs : 2 <= s) (hsn : s < n)
    (hq : 1 <= q) (hqs : q < s) :
    12*n-5 <= 6*n*s-3*s*s+4*s*q-q*q := by
  have h1 : 0 <= (s-2)*(6*n-3*s-6+4) := by
    apply Int.mul_nonneg <;> omega
  have h2 : 0 <= (q-1)*(4*s-q-1) := by
    apply Int.mul_nonneg <;> omega
  grind

-- Nearest-square reduction independent of the original Lean certificate.
theorem nearest_error (n m : Int) (hn : 2 <= n) (hm : 0 <= m)
    (ha : m*m < 3*n*n) (hb : 3*n*n < (m+1)*(m+1)) :
    3*n*n-m*m <= m ∨ (m+1)*(m+1)-3*n*n <= m := by
  grind

theorem distant_square (n m x : Int) (hm : 1 <= m) (hx : 0 <= x)
    (ha : m*m < 3*n*n) (hb : 3*n*n < (m+1)*(m+1))
    (hfar : x < m ∨ m+1 < x) :
    2*m <= 3*n*n-x*x ∨ 2*m <= x*x-3*n*n := by
  rcases hfar with h | h
  · left
    have hh : 0 <= (m-1-x)*(m-1+x) := by
      apply Int.mul_nonneg <;> omega
    grind
  · right
    have hh : 0 <= (x-m-2)*(x+m+2) := by
      apply Int.mul_nonneg <;> omega
    grind

-- The exact signed-cap difference and bound on a noncentral 2+2 split.
theorem noncentral_split (n h : Int) (hn : 1 <= n) (hh : 1 <= h)
    (hhn : h <= n) : 2*n < 4*n*h-h*h := by
  have h1 : 0 <= (h-1)*(4*n-h-1) := by
    apply Int.mul_nonneg <;> omega
  grind

-- A right singleton in the residual truncated hexagon forces the stated
-- small divisor. No division in this certificate.
theorem right_divisor (n x e ej g : Int) (hp : 2*x*x-5*n*n=e)
    (hg : g=3*n-x) (h : g ∣ 5*n*n+ej) : g ∣ 13*ej+5*e := by
  obtain ⟨k,hk⟩ := h
  refine ⟨13*k-10*(3*n+x), ?_⟩
  grind

-- The d=n-w determinant identity for a left singleton followed by
-- either allowed nonparallel second cut. The hypotheses are exact
-- integer equalities encoding the two congruences proved geometrically.
theorem left_divisor (n x e ea eb d a b : Int)
    (hp : 2*x*x-5*n*n=e)
    (ha : 21*n*n-8*n*x-ea=d*a)
    (hb : 5*n*n+eb=d*b) :
    d ∣ 281*eb*eb+(210*ea+160*e)*eb+25*ea*ea := by
  refine ⟨25*a*(21*n*n+8*n*x-ea)-b*(281*(5*n*n+eb)-562*eb-210*ea-160*e), ?_⟩
  have hf : (21*n*n-8*n*x-ea)*(21*n*n+8*n*x-ea) =
      281*n*n*n*n-(42*ea+32*e)*n*n+ea*ea := by grind
  have hident : 25*(281*n*n*n*n-(42*ea+32*e)*n*n+ea*ea) -
      (5*n*n+eb)*(281*(5*n*n+eb)-562*eb-210*ea-160*e) =
      281*eb*eb+(210*ea+160*e)*eb+25*ea*ea := by grind
  have hf2 : d*(a*(21*n*n+8*n*x-ea)) =
      281*n*n*n*n-(42*ea+32*e)*n*n+ea*ea := by grind
  grind

theorem odd_plus_determinant :
    281*(-1:Int)*(-1)+(210*(-1)+160*3)*(-1)+25*(-1)*(-1)=36 := by decide

theorem even_negative_determinant (eb : Int) (h : eb=-2 ∨ eb=0 ∨ eb=2) :
    281*eb*eb+(210*2+160*(-2))*eb+25*2*2=1024 ∨
    281*eb*eb+(210*2+160*(-2))*eb+25*2*2=100 ∨
    281*eb*eb+(210*2+160*(-2))*eb+25*2*2=1424 := by
  rcases h with h | h | h <;> subst eb <;> decide

theorem square_mod3 (x : Int) : x*x%3=0 ∨ x*x%3=1 := by
  rw [Int.mul_emod]
  have h : x%3=0 ∨ x%3=1 ∨ x%3=2 := by omega
  rcases h with h | h | h <;> rw [h] <;> decide

theorem even_negative_Y_impossible (m x t u : Int)
    (hp : x*x-10*m*m= -1)
    (hy : 2*(6*m-x)*u+t*t=16*m*m+1) : False := by
  have hx := square_mod3 x
  have hm := square_mod3 m
  have ht := square_mod3 t
  have hpp := congrArg (fun z : Int => z%3) hp
  rw [Int.sub_emod, Int.mul_emod] at hpp
  have hms : (10*m*m)%3 = (m*m)%3 := by
    have he : 10*m*m=10*(m*m) := by grind
    rw [he, Int.mul_emod]; simp
  have hpp' : (x*x%3-m*m%3)%3=2 := by
    have he : (x*x-10*m*m)%3=2 := by omega
    rw [Int.sub_emod,hms] at he
    exact he
  have hxm : x*x%3=0 ∧ m*m%3=1 := by omega
  have hxx : x%3=0 := by
    have h : x%3=0 ∨ x%3=1 ∨ x%3=2 := by omega
    have hs := Int.mul_emod x x 3
    rcases h with h | h | h <;> rw [h] at hs <;> omega
  have hfac : (2*(6*m-x)*u)%3=0 := by
    rw [Int.mul_emod, Int.mul_emod 2 (6*m-x),Int.sub_emod,Int.mul_emod 6 m,hxx]
    simp
  have h16 : (16*m*m)%3=1 := by
    have he : 16*m*m=16*(m*m) := by grind
    rw [he,Int.mul_emod,hxm.2]; decide
  have hh := congrArg (fun z : Int => z%3) hy
  rw [Int.add_emod, hfac, Int.add_emod (16*m*m) 1, h16] at hh
  omega

-- The Y equations, once the signs have been localized geometrically,
-- imply the single cubic necessary condition. Odd negative Pell uses f=1.
theorem y_cubic (n x t k : Int)
    (hprod : 4*t*k=3*n*n+1)
    (harea : 2*(3*n-x)*(k+n-t)+t*t=4*n*n+1) :
    2*t*t*t-4*(3*n-x)*t*t+(4*(3*n-x)*n-8*n*n-2)*t+
      (3*n-x)*(3*n*n+1)=0 := by grind

-- Any such Y at odd n has gamma=3n-x not divisible by four.
theorem odd_Y_gamma (n t g u : Int) (hn : n%2=1) (ht : t%2=1)
    (hy : 2*g*u+t*t=4*n*n+1) : g%4≠0 := by
  intro hg
  obtain ⟨a,ha⟩ : ∃ a : Int, n=2*a+1 := ⟨n/2, by omega⟩
  obtain ⟨b,hb⟩ : ∃ b : Int, t=2*b+1 := ⟨t/2, by omega⟩
  obtain ⟨c,hc⟩ : ∃ c : Int, g=4*c := ⟨g/4, by omega⟩
  have he : 8*(c*u+(b*(b+1))/2-2*a*(a+1))=4 := by
    have hpar : (b*(b+1))%2=0 := by
      rw [Int.mul_emod,Int.add_emod b 1]
      have h : b%2=0 ∨ b%2=1 := by omega
      rcases h with h|h <;> rw [h] <;> decide
    have hmul : b*(b+1)=2*((b*(b+1))/2) := by omega
    rw [ha,hb,hc] at hy
    have he2 : 8*(c*u)+4*(b*(b+1))-16*(a*(a+1))=4 := by grind
    rw [hmul] at he2
    omega
  omega

-- The Pell step preserves the norm and mod-three classes.
theorem pell_step (x n e : Int) (h : 2*x*x-5*n*n=e) :
    2*(19*x+30*n)*(19*x+30*n)-5*(12*x+19*n)*(12*x+19*n)=e := by grind

theorem pell_step_mod3 (x n : Int) :
    (19*x+30*n)%3=x%3 ∧ (12*x+19*n)%3=n%3 := by
  constructor <;> omega

theorem pell_step_gamma_mod4 (x n : Int) :
    (3*(12*x+19*n)-(19*x+30*n))%4 = (x-n)%4 := by omega

-- Inverse multiplication by the fundamental Pell unit. For all three
-- residual norms, every positive solution with n>=15 descends strictly.
theorem pell_descent (x n e : Int) (hn : 15≤n) (hx : 0≤x)
    (he : -3≤e ∧ e≤3) (hp : 2*x*x-5*n*n=e) :
    0<19*x-30*n ∧ 0<19*n-12*x ∧ 19*n-12*x<n ∧
    2*(19*x-30*n)*(19*x-30*n)-5*(19*n-12*x)*(19*n-12*x)=e := by
  have hn2 : 225≤n*n := by
    have H := Int.mul_nonneg (show 0≤n-15 by omega) (show 0≤n+15 by omega)
    grind
  have h1 : 0<19*x-30*n := by
    by_cases h : 0<19*x-30*n
    · exact h
    · have H := Int.mul_nonneg (show 0≤30*n-19*x by omega) (show 0≤30*n+19*x by omega)
      grind
  have h2 : 0<19*n-12*x := by
    by_cases h : 0<19*n-12*x
    · exact h
    · have H := Int.mul_nonneg (show 0≤12*x-19*n by omega) (show 0≤12*x+19*n by omega)
      grind
  have h3 : 19*n-12*x<n := by
    by_cases h : 19*n-12*x<n
    · exact h
    · have H := Int.mul_nonneg (show 0≤3*n-2*x by omega) (show 0≤3*n+2*x by omega)
      grind
  exact ⟨h1,h2,h3,by grind⟩

-- The residual cubic is strictly decreasing at consecutive integers in
-- [n/2,n]. Thus an adjacent strict sign bracket is an exact rejection.
def cubic (n g t : Int) : Int :=
    2*t*t*t-4*g*t*t+(4*g*n-8*n*n-2)*t+g*(3*n*n+1)

theorem cubic_decreasing_step (n g t : Int) (hn : 1≤n) (hg : 0≤g)
    (ht : n≤2*t) (htn : t<n) : cubic n g (t+1)<cubic n g t := by
  have h1 := Int.mul_nonneg (show 0≤n-1-t by omega) (show 0≤n+t by omega)
  have h2 := Int.mul_nonneg hg (show 0≤2*t+1-n by omega)
  have h3 := Int.mul_pos (show 0<n by omega) (show 0<n+3 by omega)
  have he : cubic n g t-cubic n g (t+1)=
      2*(n*(n+3))+6*((n-1-t)*(n+t))+4*(g*(2*t+1-n)) := by
    unfold cubic
    grind
  omega

end HexReview25

#print axioms HexReview25.y_range_bound
#print axioms HexReview25.nearest_error
#print axioms HexReview25.distant_square
#print axioms HexReview25.noncentral_split
#print axioms HexReview25.right_divisor
#print axioms HexReview25.left_divisor
#print axioms HexReview25.odd_plus_determinant
#print axioms HexReview25.even_negative_determinant
#print axioms HexReview25.square_mod3
#print axioms HexReview25.even_negative_Y_impossible
#print axioms HexReview25.y_cubic
#print axioms HexReview25.odd_Y_gamma
#print axioms HexReview25.pell_step
#print axioms HexReview25.pell_step_mod3
#print axioms HexReview25.pell_step_gamma_mod4
#print axioms HexReview25.pell_descent
#print axioms HexReview25.cubic_decreasing_step
