import Std

namespace JacobiSchur120

/-- The coefficient of the power-sum commutator [T,D] cancels
    2D+D2, where T=sum k*p_(k+2)*partial_k, D=sum k*partial_k,
    and D2=sum k^2*partial_k. -/
theorem commutator_coefficient (k : Int) :
    2*k+k*k-k*(k+2)=0 := by grind

/-- Scalar form of the first-row rank-one cancellation in the proof.
    dc1,dc2 are the first two components of D(F^{-1} C0). -/
theorem rank_one_cancellation (p c1 csum w1 w2 dc1 dc2 : Rat)
    (hrow : p*w1+w2=0)
    (h1 : dc1=1+w1*(1-csum))
    (h2 : dc2=1-c1+w2*(1-csum)) :
    dc2+p*dc1+c1=p+1 := by
  calc
    _ = p+1+(p*w1+w2)*(1-csum) := by rw [h1,h2]; grind
    _ = p+1 := by rw [hrow]; grind

/-- The final algebra of the universal Schur recurrence.
    s is the staircase determinant, a the last-row replacement;
    sa and sd denote D(a),D(s).  B=s*c2 and C=s*c1.
    T=(2n+1)*a-B-p*C-n*q*s; dt is its D derivative.
    The rank-one cancellation implies the bilinear identity. -/
theorem universal_bilinear (n p q s a sd sa c1 c2 dc1 dc2 t dt : Rat)
    (ht : t=(2*n+1)*a-s*c2-p*s*c1-n*q*s)
    (hdt : dt=(2*n+1)*sa-sd*c2-s*dc2-s*c1-p*sd*c1-p*s*dc1-2*n*s-n*q*sd)
    (hc : dc2+p*dc1+c1=p+1) :
    (p+2*n+1)*s*s+s*dt-t*sd=(2*n+1)*(s*sa-a*sd) := by
  rw [ht,hdt]
  calc
    _ = (2*n+1)*(s*sa-a*sd)+s*s*(p+1-(dc2+p*dc1+c1)) := by grind
    _ = _ := by rw [hc]; grind

/-- The base case n=1, after multiplying by the hook product 3. -/
theorem base_identity (p q : Rat) :
    (p+1)^3-(q+1)=(p+3)*p*p+3*p-q := by grind

/-- Homogeneity reduction used to transform the normalized Toda identity.
    e=d*s-w, ee=d^2*s-2*d*w+ww, ue=d*u-uw, ve=d*v-vw.
    x2,y2 are X^2,Y^2. The RHS contains the homogeneous T,W bracket. -/
theorem homogeneous_toda (m d p s u v w uu vv uv uw vw ww x2 y2 e ee ue ve : Rat)
    (h_e : e=u+v) (h_ee : ee=uu+vv+2*uv)
    (h_ue : ue=uu+uv) (h_ve : ve=vv+uv)
    (h1 : e=d*s-w) (h2 : ee=d*d*s-2*d*w+ww)
    (h3 : ue=d*u-uw) (h4 : ve=d*v-vw) :
    (m*p+8*d)*s*s-2*s*e
      -(x2-1)*(s*uu-u*u)-(y2-1)*(s*vv-v*v)
      -(x2+y2-2)*(s*uv-u*v)
    = (m*p+6*d)*s*s+2*s*w
      +s*(x2*uw+y2*vw+ww)-(x2*u+y2*v+w)*w := by
  have hA : (s*uu-u*u)+(s*uv-u*v)=s*ue-u*e := by grind
  have hB : (s*vv-v*v)+(s*uv-u*v)=s*ve-v*e := by grind
  have hC : (s*uu-u*u)+(s*vv-v*v)+2*(s*uv-u*v)=s*ee-e*e := by grind
  calc
    _ = (m*p+8*d)*s*s-2*s*e-x2*(s*ue-u*e)-y2*(s*ve-v*e)+(s*ee-e*e) := by grind
    _ = _ := by rw [h1,h2,h3,h4]; grind

/-- For a Young-diagram box with 1 <= row <= len, col >= 1,
    all translation weights dim + content are nonnegative if dim >= len-1. -/
theorem translation_weight_nonneg (dim : Rat) (len row col : Nat)
    (hd : (len : Rat)-1 <= dim) (hr : row <= len) (hc : 1 <= col) :
    0 <= dim+(col : Rat)-(row : Rat) := by
  have hr' : (row : Rat) <= (len : Rat) := by exact_mod_cast hr
  have hc' : (1 : Rat) <= (col : Rat) := by exact_mod_cast hc
  grind

/-- At the sharp negative threshold A >= 2(m-1), the translated
    virtual dimension A-m is at least (m-1)-1. -/
theorem sharp_negative_dimension (m : Nat) (A : Rat) (hm : 2 <= m)
    (hA : 2*((m : Rat)-1) <= A) :
    ((m-1 : Nat) : Rat)-1 <= A-(m : Rat) := by
  have hn : m-1+1=m := by omega
  have hn' : ((m-1 : Nat) : Rat)+1=(m : Rat) := by exact_mod_cast hn
  grind

/-- Hook-content numerator is strictly positive above the dimension bound. -/
theorem hook_factor_pos (A : Rat) (len row col : Nat)
    (hA : (len : Rat)-1 < A) (hr : row <= len) (hc : 1 <= col) :
    0 < A+(col : Rat)-(row : Rat) := by
  have hr' : (row : Rat) <= (len : Rat) := by exact_mod_cast hr
  have hc' : (1 : Rat) <= (col : Rat) := by exact_mod_cast hc
  grind

/-- General finite product nonnegativity; a removal chain in the
    translation expansion has factors covered by translation_weight_nonneg. -/
theorem product_nonneg (xs : List Rat) (h : forall x, x ∈ xs -> 0 <= x) :
    0 <= xs.foldl (·*·) 1 := by
  have aux : forall (ys : List Rat) (a : Rat), 0 <= a ->
      (forall y, y ∈ ys -> 0 <= y) -> 0 <= ys.foldl (·*·) a := by
    intro ys
    induction ys with
    | nil => intro a ha _; simpa using ha
    | cons y ys ih =>
      intro a ha hys
      simp only [List.foldl_cons]
      apply ih
      · exact Rat.mul_nonneg ha (hys y (by simp))
      · intro z hz; exact hys z (by simp [hz])
  exact aux xs 1 (by decide) h

#print axioms commutator_coefficient
#print axioms rank_one_cancellation
#print axioms universal_bilinear
#print axioms base_identity
#print axioms homogeneous_toda
#print axioms translation_weight_nonneg
#print axioms sharp_negative_dimension
#print axioms hook_factor_pos
#print axioms product_nonneg
end JacobiSchur120
