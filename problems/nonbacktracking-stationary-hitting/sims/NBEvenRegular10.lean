import Std

namespace NBEvenRegular10

-- Kassel--Kenyon--Wu's forest identity gives the squared-port sum.
theorem forest_port (p q w f j : Rat)
    (hw : w=p+q) (hf : f=p*q+(p-q)*(p-q))
    (hj : j=p*p+q*q) : 3*j=w*w+2*f := by grind

-- The degree-regular two-star leverage floor and Foster sum combine
-- with this pointwise inequality.
theorem leverage_chord (ell w : Rat) (h1 : ell<=w) (h2 : w<=1) :
    w*w <= (1+ell)*w-ell := by
  have h := Rat.mul_nonneg (by grind : 0<=w-ell) (by grind : 0<=1-w)
  grind

theorem leverage_total (d n m ell W Z : Rat)
    (hd : 1<=d) (hm : 2*m=n*d) (hell : (d+1)*ell=2)
    (hW : W=n-1) (hZ : Z<=(1+ell)*W-ell*m) :
    (d+1)*Z <= 3*n-d-3 := by
  have h := Rat.mul_le_mul_of_nonneg_left hZ (by grind : 0<=d+1)
  have he : (d+1)*(1+ell)=d+3 := by grind
  have hr : (d+1)*((1+ell)*W-ell*m)=(d+3)*W-2*m := by
    calc
      _ = ((d+1)*(1+ell))*W-((d+1)*ell)*m := by grind
      _ = _ := by rw [he,hell]
  rw [hr] at h
  grind

-- If a set of size s<=d has minimum degree d in the full simple
-- graph, its boundary has at least d edges.
theorem small_set_cut (d s : Rat) (hs : 1<=s) (hd : s<=d) :
    d<=s*(d+1-s) := by
  have h := Rat.mul_nonneg (by grind : 0<=s-1) (by grind : 0<=d-s)
  grind

-- Delete all T-edges with fundamental cut at most K. There are c
-- quotient vertices, t small and l large. Boundary charging implies
-- d*t<=2*K*(c-1), while n>=(d+1)*l.
theorem low_cut_count (d K c t l n : Rat)
    (hd : 3<=d) (hK : 0<=K) (hC : c=t+l)
    (hports : d*t<=2*K*(c-1)) (hn : (d+1)*l<=n) :
    (d-2*K)*(d+1)*c<=d*n := by
  have hEq : d*c = d*t+d*l := by rw [hC]; grind
  have hEq2 : 2*K*(c-1) = 2*K*c-2*K := by grind
  rw [hEq2] at hports
  have h1 : (d-2*K)*c <= d*l := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 (by grind : 0<=d+1)
  have h3 := Rat.mul_le_mul_of_nonneg_left hn (by grind : 0<=d)
  have h4 : (d-2*K)*(d+1)*c = ((d-2*K)*c)*(d+1) := by grind
  have h5 : d*l*(d+1) = d*((d+1)*l) := by grind
  rw [h4]
  rw [h5] at h2
  exact Rat.le_trans h2 h3

-- At cut threshold d/3, small quotient vertices have degree >=3,
-- other vertices degree >=1 (unless the quotient is trivial).
theorem medium_cut_count (d c t l n : Rat)
    (hd : 3<=d) (hC : c=t+l)
    (hdeg : 3*t+l<=2*(c-1)) (hn : (d+1)*l<=n) :
    (d+1)*c<=2*n := by
  have h1 : c<=2*l := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_left h1 (by grind : 0<=d+1)
  grind

-- A small side t of a regular cut has exact boundary dt-2e.
theorem small_side_cut (d t e k : Rat) (he : 0<=e)
    (hmax : 2*e<=t*(t-1)) (hk : k=d*t-2*e) :
    t*(d+1-t)<=k ∧ k<=d*t := by grind

-- On an even regular graph a cut is positive and even; if not of
-- size 2 it has size >=4. Low-cut contribution bound by counts.
theorem even_low_cut_sum (a2 aRest W2 WRest : Rat)
    (h2 : 2*W2<=a2) (hRest : 4*WRest<=aRest) :
    4*(W2+WRest)<= (a2+aRest)+a2 := by grind

-- Combining the normalized leverage and two-forest budgets.
theorem parity_limit (L F R Z : Rat)
    (hL : L<=3) (hF : F<=1) (hR : 0<=R)
    (hZ : Z=L/3+2*F/3-1-R) : Z<=2/3 := by grind

theorem parity_deficit (L F R Z : Rat)
    (hZ : Z=L/3+2*F/3-1-R) :
    (2/3 : Rat)-Z=(3-L)/3+2*(1-F)/3+R := by grind

-- Positive perturbation of target resistances: if the port norm
-- difference is at most eps times the original centered norm,
-- the cross product loses at most eps fraction of the square.
theorem perturbation_loss (A B X eps : Rat)
    (_hA : 0<=A) (hX : X<=eps*A)
    (hB : B=A-X) : (1-eps)*A<=B := by grind

#print axioms forest_port
#print axioms leverage_chord
#print axioms leverage_total
#print axioms small_set_cut
#print axioms low_cut_count
#print axioms medium_cut_count
#print axioms small_side_cut
#print axioms even_low_cut_sum
#print axioms parity_limit
#print axioms parity_deficit
#print axioms perturbation_loss
end NBEvenRegular10
