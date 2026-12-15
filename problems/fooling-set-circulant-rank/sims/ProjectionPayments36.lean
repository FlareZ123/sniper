import Lean

namespace ProjectionPayments36

-- A mixed connected component contains K_(p-1,q-1), with surplus >=2.
-- At most two pure-axis components can cost one edge apiece.
theorem mixed_graph_surplus (e v mixed pure : Int)
    (hm : 1 <= mixed) (hp : 0 <= pure) (hp2 : pure <= 2)
    (h : e-v >= 2*mixed-pure) : v <= e := by omega

theorem top_single_axis (D H B C c alpha M p U N : Int)
    (hC : H+c=C) (ha : alpha=H-1-B) (hn : 0 <= alpha)
    (hM : p-1 <= M)
    (hpay : (p-2)*alpha >= c)
    (hexp : D <= U+B*(M-1))
    (hrank : N >= U+(H-1)*M) : N >= D+C-1 := by
  have hnon : 0 <= alpha*(M-p+1) := Int.mul_nonneg hn (by omega)
  have he : B*(M-1)+(H-1)+alpha*(M-1)=(H-1)*M := by grind
  have he2 : alpha*(M-p+1)=alpha*(M-1)-(p-2)*alpha := by grind
  omega

theorem top_cross (D H A B C alpha beta u v eps p q U N : Int)
    (ha : alpha=H-1-B) (hb : beta=H-1-A)
    (hn : 0 <= alpha) (hm : 0 <= beta) (hH : 1 <= H)
    (hu : p-1 <= u) (hv : q-1 <= v) (he : 0 <= eps)
    (hpay : (p-1)*alpha+(q-1)*beta >= C-1)
    (hexp : D <= U+B*u+A*v)
    (hrank : N >= U+(H-1)*(u+v+eps)) : N >= D+C-1 := by
  have h1 := Int.mul_nonneg hn (show 0 <= u-p+1 by omega)
  have h2 := Int.mul_nonneg hm (show 0 <= v-q+1 by omega)
  have h3 := Int.mul_nonneg (show 0 <= H-1 by omega) he
  have h4 : B*u+A*v+alpha*u+beta*v+(H-1)*eps=(H-1)*(u+v+eps) := by grind
  have h5 : alpha*(u-p+1)=alpha*u-(p-1)*alpha := by grind
  have h6 : beta*(v-q+1)=beta*v-(q-1)*beta := by grind
  omega

theorem top_mixed (D H B C c alpha M U N : Int)
    (hC : H+c=C) (hc : 1 <= c) (h3 : 3*c <= C)
    (ha : alpha=H-1-B) (hn : 0 <= alpha) (hM : 2 <= M)
    (hexp : D <= U+B*(M-2))
    (hrank : N >= U+(H-1)*M) : N >= D+C-1 := by
  have h1 := Int.mul_nonneg hn (show 0 <= M-2 by omega)
  have h2 : B*(M-2)+2*B+alpha*M=(H-1)*M := by grind
  have h3' : alpha*(M-2)=alpha*M-2*alpha := by grind
  omega

-- An odd repeated level with one nontrivial orbit pays for the lost means.
theorem odd_mean_payment (r L w : Int)
    (hr : 3 <= r) (hL : 1 <= L) (hw : 2 <= w) :
    w*((r-1)*L-1) >= r*L-1 := by
  have h1 := Int.mul_nonneg (show 0 <= r-2 by omega) (show 0 <= L-1 by omega)
  have h2 := Int.mul_nonneg (show 0 <= r-1 by omega) (show 0 <= L-1 by omega)
  have h3 : 0 <= (r-1)*L-1 := by grind
  have h4 := Int.mul_nonneg (show 0 <= w-2 by omega) h3
  grind

-- Cross-rank bound if neither axis has any pure-only conductor.
theorem cross_weighted (A B C r u v N : Int)
    (hA : 1 <= A) (hAB : A <= B) (hv : r-1 <= v)
    (huv : C+1 <= u+v)
    (hN : N >= u*(A-1)+v*(B-1)+1) :
    N >= C*(A-1)+B+(r-2)*(B-A) := by
  have h1 := Int.mul_nonneg (show 0 <= A-1 by omega) (show 0 <= u+v-C-1 by omega)
  have h2 := Int.mul_nonneg (show 0 <= B-A by omega) (show 0 <= v-r+1 by omega)
  grind

theorem cross_largest (A B C r N : Int)
    (hA : 3 <= A) (hAB : A+2 <= B) (hBC : B+2 <= C)
    (hr : 3 <= r)
    (hN : N >= C*(A-1)+B+(r-2)*(B-A)) :
    N >= A*B+C-1 := by
  have h1 := Int.mul_nonneg (show 0 <= A-2 by omega) (show 0 <= C-B-2 by omega)
  have h2 := Int.mul_nonneg (show 0 <= r-3 by omega) (show 0 <= B-A by omega)
  grind

end ProjectionPayments36
#print axioms ProjectionPayments36.mixed_graph_surplus
#print axioms ProjectionPayments36.top_single_axis
#print axioms ProjectionPayments36.top_cross
#print axioms ProjectionPayments36.top_mixed
#print axioms ProjectionPayments36.odd_mean_payment
#print axioms ProjectionPayments36.cross_weighted
#print axioms ProjectionPayments36.cross_largest
