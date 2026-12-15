import Lean

namespace VolumeRigidity36

-- Exact polynomial inequalities used in the volume-rigidity manuscript.
theorem strict_low_endpoint (a j P C r : Int)
    (hj : 0 < j) (hja : j < a) (hP : j+1 <= P)
    (hr : 0 < r) (hC : r <= C) :
    a*C < P*(a*r+(C-r)*(a-j)) := by
  have ha : 0 < a := by omega
  have hnon : 0 <= a-j-1 := by omega
  have he : (j+1)*(a*r+(C-r)*(a-j))-a*C =
      j*((C-r)*(a-j-1)+a*r) := by grind
  have hh : 0 < j*((C-r)*(a-j-1)+a*r) :=
    Int.mul_pos hj (Int.add_pos_of_nonneg_of_pos
      (Int.mul_nonneg (by omega) hnon) (Int.mul_pos ha hr))
  have hf : 0 <= a*r+(C-r)*(a-j) := Int.add_nonneg
    (Int.mul_nonneg (by omega) (by omega)) (Int.mul_nonneg (by omega) (by omega))
  have hm := Int.mul_le_mul_of_nonneg_right hP hf
  omega

theorem reduced_low_endpoint (a j P C r : Int)
    (hj : 1 <= j) (hja : j < a) (hP : j+1 <= P)
    (hr : 0 <= r) (hC : 2*r <= C) :
    a*C <= P*(a*r+(C-2*r)*(a-j)) := by
  have hnon : 0 <= a-j-1 := by omega
  have he : (j+1)*(a*r+(C-2*r)*(a-j))-a*C =
      (C-2*r)*j*(a-j-1)+r*a*(j-1) := by grind
  have h1 := Int.mul_nonneg (Int.mul_nonneg (show 0 <= C-2*r by omega)
    (show 0 <= j by omega)) hnon
  have h2 := Int.mul_nonneg (Int.mul_nonneg hr (show 0 <= a by omega))
    (show 0 <= j-1 by omega)
  have hf : 0 <= a*r+(C-2*r)*(a-j) := Int.add_nonneg
    (Int.mul_nonneg (by omega) hr) (Int.mul_nonneg (by omega) (by omega))
  have hm := Int.mul_le_mul_of_nonneg_right hP hf
  omega

-- The graph proof supplies the strict edge-chord premise.
theorem strict_interior_chord (P q u b g0 g1 C W : Int)
    (hP : 0 < P) (_hq : 1 <= q) (hu : 0 < u) (huP : u < P)
    (hb : b < (q+1)*u) (hg : g1 <= g0) (hg1 : 0 < g1)
    (h0 : C <= q*P*g0) (h1 : C <= (q+1)*P*g1)
    (hw : (q*P+u)*g0+(g1-g0)*b <= W) : C < W := by
  have hpu : 0 < P-u := by omega
  have he : (q*P+u)*g0+(g1-g0)*b -
      (q*(P-u)*g0+(q+1)*u*g1) = (g0-g1)*((q+1)*u-b) := by grind
  have hdiff := Int.mul_nonneg (show 0 <= g0-g1 by omega)
    (show 0 <= (q+1)*u-b by omega)
  have hm0 := Int.mul_le_mul_of_nonneg_left h0 (Int.le_of_lt hpu)
  have hm1 := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hu)
  have hmix : P*(q*(P-u)*g0+(q+1)*u*g1) =
      (P-u)*(q*P*g0)+u*((q+1)*P*g1) := by grind
  have hC : (P-u)*C+u*C=P*C := by grind
  have hm : P*C <= P*(q*(P-u)*g0+(q+1)*u*g1) := by omega
  have hmid : C <= q*(P-u)*g0+(q+1)*u*g1 := by
    apply Classical.byContradiction
    intro hn
    have hh := Int.mul_lt_mul_of_pos_left
      (show q*(P-u)*g0+(q+1)*u*g1 < C by omega) hP
    omega
  by_cases hs : g1 < g0
  · have hh := Int.mul_pos (show 0 < g0-g1 by omega)
      (show 0 < (q+1)*u-b by omega)
    omega
  · have heq : g0=g1 := by omega
    have hpos := Int.mul_pos hP hg1
    have hgap : (q+1)*P*g1-q*P*g0=P*g1 := by rw [heq]; grind
    have hstrict : C < (q+1)*P*g1 := by omega
    have hh := Int.mul_lt_mul_of_pos_left hstrict hu
    have hp : P*C < P*(q*(P-u)*g0+(q+1)*u*g1) := by omega
    have hlt : C < q*(P-u)*g0+(q+1)*u*g1 := by
      apply Classical.byContradiction
      intro hn
      have hx := Int.mul_le_mul_of_nonneg_left
        (show q*(P-u)*g0+(q+1)*u*g1 <= C by omega) (Int.le_of_lt hP)
      omega
    omega

theorem quantitative_loss (C R N delta X L G : Int)
    (hg : G = X-L) (hbound : C*X <= R*N+(C-delta)*L) :
    delta*L <= R*N-C*G := by
  have he : C*X-(C-delta)*L=C*G+delta*L := by rw [hg]; grind
  omega

theorem zero_loss_from_slack (delta L slack : Int)
    (hd : 0 < delta) (hl : 0 <= L) (hb : delta*L <= slack)
    (hs : slack < delta) : L = 0 := by
  apply Classical.byContradiction
  intro hn
  have hm := Int.mul_le_mul_of_nonneg_left (show 1 <= L by omega) (Int.le_of_lt hd)
  rw [Int.mul_one] at hm
  omega

#print axioms strict_low_endpoint
#print axioms reduced_low_endpoint
#print axioms strict_interior_chord
#print axioms quantitative_loss
#print axioms zero_loss_from_slack

end VolumeRigidity36
