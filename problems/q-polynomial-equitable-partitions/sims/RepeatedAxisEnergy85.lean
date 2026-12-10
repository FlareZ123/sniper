import Std

set_option warningAsError true
namespace RepeatedAxisEnergy85

private theorem square_nonneg (x : Int) : 0 <= x*x := by
  simpa [Int.pow_succ] using Int.sq_nonneg x

-- The principal eigenvalue consumes k^2 of tr(A^2).
theorem principal_budget (n k : Int) :
    2*n*k-k*k <= n*n := by
  have hs := square_nonneg (n-k)
  grind

-- A weighted pair with weight ratio t has this exact square remainder.
theorem pair_energy (m t x y : Int) (hm : 0 <= m) :
    m*t*(x-y)*(x-y) <= (t+1)*(m*x*x+m*t*y*y) := by
  have hp := Int.mul_nonneg hm (square_nonneg (x+t*y))
  apply Int.le_of_sub_nonneg
  have he : (t+1)*(m*x*x+m*t*y*y)-m*t*(x-y)*(x-y)=m*((x+t*y)*(x+t*y)) := by grind
  rw [he]
  exact hp

-- Both disjoint shifts occur, so their energy contributions add.
theorem two_shifts (m w x y z u a : Int) (hm : 0 <= m)
    (h1 : y-x=a) (h2 : z-u=a) :
    2*m*w*a*a <= (w+1)*(m*x*x+m*w*y*y+m*z*z+m*w*u*u) := by
  have hA := pair_energy m w x y hm
  have hB := pair_energy m w z u hm
  have he1 : m*w*(x-y)*(x-y)=m*w*a*a := by
    have hx : x-y = -a := by omega
    rw [hx]; grind
  rw [he1] at hA
  rw [h2] at hB
  have hh := Int.add_le_add hA hB
  have he2 : m*w*a*a+m*w*a*a=2*m*w*a*a := by grind
  have he3 : (w+1)*(m*x*x+m*w*y*y)+(w+1)*(m*z*z+m*w*u*u)=(w+1)*(m*x*x+m*w*y*y+m*z*z+m*w*u*u) := by grind
  rw [he2,he3] at hh
  exact hh

-- In the mixed grade-two case both shifted odd grades have large weight.
theorem middle_shifts (m w x y a : Int) (hm : 0 <= m)
    (hw : 3 <= w) (hgap : y-x=a) :
    2*m*w*a*a <= (w+1)*(m*w*x*x+m*w*y*y) := by
  have hmw : 0 <= m*w := Int.mul_nonneg hm (by omega)
  have hs := Int.mul_nonneg hmw (square_nonneg (x+y))
  have hsq : 0 <= x*x+y*y := Int.add_nonneg (square_nonneg _) (square_nonneg _)
  have hp : 0 <= (m*w)*(x*x+y*y) := Int.mul_nonneg hmw hsq
  have hq : 0 <= (w-3)*((m*w)*(x*x+y*y)) := Int.mul_nonneg (by omega) hp
  apply Int.le_of_sub_nonneg
  have ha : a=y-x := hgap.symm
  rw [ha]
  have he : (w+1)*(m*w*x*x+m*w*y*y)-2*m*w*(y-x)*(y-x)=2*(m*w*((x+y)*(x+y)))+(w-3)*((m*w)*(x*x+y*y)) := by grind
  rw [he]
  omega

-- A scalar grade-two orbit and its shifted scalar grade-four orbit.
theorem scalar_shifts (m w x y a : Int) (hm : 0 <= m) (hgap : x-y=a) :
    2*m*w*a*a <= (w+1)*(2*m*x*x+2*m*w*y*y) := by
  have h := pair_energy (2*m) w x y (by omega)
  rw [hgap] at h
  exact h

-- The two components each supply one unit-primary witness.
theorem split_shifts (m z x y a : Int) (hm : 0 <= m) (hgap : x-y=a) :
    2*m*z*a*a <= (z+2)*(m*z*x*x+2*m*y*y) := by
  have hs := Int.mul_nonneg hm (square_nonneg (z*x+2*y))
  apply Int.le_of_sub_nonneg
  rw [← hgap]
  have he : (z+2)*(m*z*x*x+2*m*y*y)-2*m*z*(x-y)*(x-y)=m*((z*x+2*y)*(z*x+2*y)) := by grind
  rw [he]
  exact hs

-- All required ratio comparisons are monotone above the indicated bases.
def ratio (p q w c : Int) : Int := 2*(p-1)*(q-1)*w-p*q*(w+c)

theorem ratio_monotone (p q w c p0 q0 w0 : Int)
    (hp : p0 <= p) (hq : q0 <= q) (hw : w0 <= w)
    (hp0 : 3 <= p0) (hq0 : 5 <= q0) (hw0 : 6 <= w0)
    (hc : c <= 2) : ratio p0 q0 w0 c <= ratio p q w c := by
  have hP : 0 <= (q-2)*w-c*q := by
    have h1 := Int.mul_nonneg (show 0 <= q-2 by omega) (show 0 <= w-6 by omega)
    have h2 := Int.mul_nonneg (show 0 <= 2-c by omega) (show 0 <= q by omega)
    grind
  have hQ : 0 <= (p0-2)*w-c*p0 := by
    have h1 := Int.mul_nonneg (show 0 <= p0-2 by omega) (show 0 <= w-6 by omega)
    have h2 := Int.mul_nonneg (show 0 <= 2-c by omega) (show 0 <= p0 by omega)
    grind
  have hW : 0 <= (p0-2)*(q0-2)-2 := by
    have h1 := Int.mul_nonneg (show 0 <= p0-3 by omega) (show 0 <= q0-2 by omega)
    grind
  have h1 := Int.mul_nonneg (show 0 <= p-p0 by omega) hP
  have h2 := Int.mul_nonneg (show 0 <= q-q0 by omega) hQ
  have h3 := Int.mul_nonneg (show 0 <= w-w0 by omega) hW
  unfold ratio
  grind

-- Same-component bounds: choose two distinct primes in another component.
theorem same_ratio (p q w : Int)
    (h : (3 <= p ∧ 5 <= q ∧ 16 <= w) ∨
         (3 <= p ∧ 7 <= q ∧ 10 <= w) ∨
         (5 <= p ∧ 7 <= q ∧ 6 <= w)) :
    0 < ratio p q w 1 := by
  rcases h with h | h | h
  · have hh := ratio_monotone p q w 1 3 5 16 h.1 h.2.1 h.2.2 (by decide) (by decide) (by decide) (by decide)
    have hb : 0 < ratio 3 5 16 1 := by decide
    omega
  · have hh := ratio_monotone p q w 1 3 7 10 h.1 h.2.1 h.2.2 (by decide) (by decide) (by decide) (by decide)
    have hb : 0 < ratio 3 7 10 1 := by decide
    omega
  · have hh := ratio_monotone p q w 1 5 7 6 h.1 h.2.1 h.2.2 (by decide) (by decide) (by decide) (by decide)
    have hb : 0 < ratio 5 7 6 1 := by decide
    omega

-- Different-component bounds: the two other prime factors contribute Z.
theorem split_ratio (p q z : Int)
    (h : (3 <= p ∧ 5 <= q ∧ 60 <= z) ∨
         (3 <= p ∧ 7 <= q ∧ 24 <= z) ∨
         (5 <= p ∧ 7 <= q ∧ 8 <= z)) :
    0 < ratio p q z 2 := by
  rcases h with h | h | h
  · have hh := ratio_monotone p q z 2 3 5 60 h.1 h.2.1 h.2.2 (by decide) (by decide) (by decide) (by decide)
    have hb : 0 < ratio 3 5 60 2 := by decide
    omega
  · have hh := ratio_monotone p q z 2 3 7 24 h.1 h.2.1 h.2.2 (by decide) (by decide) (by decide) (by decide)
    have hb : 0 < ratio 3 7 24 2 := by decide
    omega
  · have hh := ratio_monotone p q z 2 5 7 8 h.1 h.2.1 h.2.2 (by decide) (by decide) (by decide) (by decide)
    have hb : 0 < ratio 5 7 8 2 := by decide
    omega

-- Nonzero divisibility yields the squared lower bound on the gap.
theorem divisor_budget (n b g a : Int) (hn : n=b*g) (hd : g ∣ a)
    (ha : a ≠ 0) : n*n <= b*b*a*a := by
  obtain ⟨q,hq⟩ := hd
  have hqn : q ≠ 0 := by intro hh; simp [hh] at hq; omega
  have hqs : 1 <= q*q := by
    rcases Int.lt_or_gt_of_ne hqn with h | h
    · have hp := Int.mul_nonneg (show 0 <= -q-1 by omega) (show 0 <= -q+1 by omega)
      grind
    · have hp := Int.mul_nonneg (show 0 <= q-1 by omega) (show 0 <= q+1 by omega)
      grind
  have hs : 0 <= n*n := square_nonneg _
  have hp := Int.mul_le_mul_of_nonneg_left hqs hs
  have he : b*b*a*a=(n*n)*(q*q) := by rw [hn,hq]; grind
  rw [he]
  simpa using hp

-- The final contradiction is independent of graph or Fourier facts.
theorem budget_contradiction (den num pq a n E : Int)
    (hd : 0 < den) (ha : a ≠ 0)
    (henergy : num*a*a <= den*E)
    (hratio : den*pq < num) (hgap : n*n <= pq*a*a)
    (hbudget : E <= n*n) : False := by
  have hs : 0 < a*a := by
    rcases Int.lt_or_gt_of_ne ha with h | h
    · exact Int.mul_pos_of_neg_of_neg h h
    · exact Int.mul_pos h h
  have h1 := Int.mul_lt_mul_of_pos_right hratio hs
  have h2 := Int.mul_le_mul_of_nonneg_left hgap (show 0 <= den by omega)
  have h3 := Int.mul_le_mul_of_nonneg_left hbudget (show 0 <= den by omega)
  grind

#print axioms principal_budget
#print axioms pair_energy
#print axioms two_shifts
#print axioms middle_shifts
#print axioms scalar_shifts
#print axioms split_shifts
#print axioms ratio_monotone
#print axioms same_ratio
#print axioms split_ratio
#print axioms divisor_budget
#print axioms budget_contradiction
end RepeatedAxisEnergy85
