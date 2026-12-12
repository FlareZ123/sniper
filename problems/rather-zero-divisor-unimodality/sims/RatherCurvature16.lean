import Std
open Lean.Grind Std
attribute [local instance] Lean.Grind.Semiring.natCast Lean.Grind.Ring.intCast

namespace RatherCurvature16

section Ring
variable {A : Type} [CommRing A]

-- Binomial second difference after clearing the two adjacent denominators.
theorem row_second_difference (m j a b c : A)
    (hl : (m-j+1)*a=j*b) (hr : (j+1)*c=(m-j)*b) :
    (j+1)*(m-j+1)*(a+c-2*b)=((m-2*j)^2-m-2)*b := by
  have h1 := congrArg (fun z => (j+1)*z) hl
  have h2 := congrArg (fun z => (m-j+1)*z) hr
  grind

-- A second useful identity: the pairwise cross term for two unshifted
-- binomial rows depends only on the squared difference of residual degrees.
theorem pair_row_curvature (k a b : A) :
    2*(k+1)*a*b-k*((b-1)*b+(a-1)*a) =
      2*a*b+k*(a+b-(a-b)^2) := by grind

-- The exact prime-power clique-perturbation arithmetic, h=3.
theorem prime_power_three (N C : A) :
    3*N*(N-1)-2*(N+C)*(N-2) = N*(N-2*C)+N+4*C := by grind

-- If W is at least half the residual vertex count N, the number
-- of pairs forced by the W free vertices satisfies the needed bound.
theorem pair_floor_identity (N W : A) :
    4*(W*(W-1)+2*W*(N-W))-(3*N^2-4*N) =
      (2*W-N)*(3*N-2*W)+4*(N-W) := by grind

end Ring

section Ordered
variable {A : Type} [CommRing A] [LE A] [LT A] [LawfulOrderLT A]
    [IsLinearOrder A] [OrderedRing A]

theorem row_curvature_nonpos (m j a b c : A)
    (hj : 0 < j+1) (hm : 0 < m-j+1) (hb : 0 ≤ b)
    (hl : (m-j+1)*a=j*b) (hr : (j+1)*c=(m-j)*b)
    (h : (m-2*j)^2 ≤ m+2) : a+c-2*b ≤ 0 := by
  have hid := row_second_difference m j a b c hl hr
  have hd := OrderedRing.mul_pos hj hm
  have hn := OrderedRing.mul_nonneg (show 0 ≤ m+2-(m-2*j)^2 by grind) hb
  by_cases hp : 0 < a+c-2*b
  · have hy := OrderedRing.mul_pos hd hp
    grind
  · grind

theorem top_row_curvature (m j a b c D H : A)
    (hj : 0 < j+1) (hm : 0 < m-j+1) (hb : 0 ≤ b)
    (_hD : 0 ≤ D+2) (hmD : m ≤ D)
    (hl : (m-j+1)*a=j*b) (hr : (j+1)*c=(m-j)*b)
    (h : (m-2*j)^2-m-2 ≤ -H) (hH : 0 ≤ H) :
    (D+2)^2*(a+c-2*b) ≤ -4*H*b := by
  have hid := row_second_difference m j a b c hl hr
  have hneg := row_curvature_nonpos m j a b c hj hm hb hl hr (by grind)
  have hs : 0 ≤ (m-2*j)^2 := OrderedRing.sq_nonneg
  have h1 : 0 ≤ (D+2)^2-(m+2)^2 := by
    have hp := OrderedRing.mul_nonneg (show 0 ≤ D-m by grind)
      (show 0 ≤ D+m+4 by grind)
    grind
  have h2 : 0 ≤ (D+2)^2-4*(j+1)*(m-j+1) := by grind
  have h3 := OrderedRing.mul_nonneg h2 (show 0 ≤ -(a+c-2*b) by grind)
  have h4 := OrderedRing.mul_nonneg (show 0 ≤ -H-((m-2*j)^2-m-2) by grind) hb
  grind

theorem prime_power_pair_floor (N W : A) (hW : 0 ≤ W) (hNW : W ≤ N)
    (hHalf : N ≤ 2*W) :
    3*N^2-4*N ≤ 4*(W*(W-1)+2*W*(N-W)) := by
  have h := pair_floor_identity N W
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ 2*W-N by grind)
    (show 0 ≤ 3*N-2*W by grind)
  grind

theorem prime_power_large_clique (N C I : A)
    (hN : 0 ≤ N) (hC : 0 ≤ C) (hNC : 8*C ≤ N)
    (hI : 3*N^2-4*N ≤ 8*I) : (N+C)*(N-2) ≤ 3*I := by
  have hp := OrderedRing.mul_nonneg (show 0 ≤ N-8*C by grind) hN
  grind

-- Normalized cross terms for nearby unshifted rows are nonnegative
-- whenever the residual-degree spread squared is at most their sum.
theorem pair_curvature_nonneg (k a b : A)
    (hk : 0 ≤ k) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (h : (a-b)^2 ≤ a+b) :
    0 ≤ 2*(k+1)*a*b-k*((b-1)*b+(a-1)*a) := by
  rw [pair_row_curvature]
  have h1 := OrderedRing.mul_nonneg ha hb
  have h2 := OrderedRing.mul_nonneg hk (show 0 ≤ a+b-(a-b)^2 by grind)
  grind
end Ordered

-- Explicit scalar bounds in the few-prime arguments and finite reduction.
theorem middle_decay_bound : (6:Nat)*6^6 < 3*7^6 ∧ 7*6^7 < 3*7^7 := by decide

theorem coarse_mu (D : Nat) (h : 5 ≤ D) : (D+2)^2 ≤ 2*D^2 := by
  have h1 := Nat.mul_le_mul_right D h
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
  grind

theorem exponent_case_I (T X : Nat) (hT : 8 ≤ T) (hX : X ≤ T) :
    let B := (T+X+1)/2+1
    let J := (5*X+8*(T-2)+9)/10+X+4
    let L := (5*J+3)/4
    8*B ≤ 9*T ∧ max (3*B) L+2 ≤ 4*T := by
  dsimp
  omega

theorem exponent_case_II (T X : Nat) (hT : 8 ≤ T) (hX : T < X) :
    let B := (T+X+1)/2+1
    let J := (5*X+8*(T-2)+9)/10+X+4
    let L := (5*J+3)/4
    B ≤ X+1 ∧ max (3*B) L+2 ≤ 4*X := by
  dsimp
  omega

theorem exponent_case_II_product (T X B : Nat) (hTX : T < X) (hB : B ≤ X+1) :
    T*B ≤ X^2 := by
  cases X with
  | zero => omega
  | succ x =>
    have h := Nat.mul_le_mul (show T ≤ x by omega) hB
    simp only [Nat.pow_succ,Nat.pow_zero,Nat.one_mul] at *
    grind

theorem small_branch_bounds : (50:Nat)*2<1001 ∧ 54*2<1001 ∧ 10*2<429 ∧
    2*2<429 ∧ 3*2<28 ∧ 2<14 := by decide

theorem ratio_prime_cap (p : Nat) (hp : 48 ≤ p) :
    9*p^2*4^4 ≤ p^4 ∧ 128*p*4^4 ≤ p^4 := by
  have h1 := Nat.mul_le_mul hp hp
  have h2 := Nat.mul_le_mul h1 hp
  have h3 := Nat.mul_le_mul_right (p*p) h1
  have h4 := Nat.mul_le_mul_right p h2
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul] at *
  grind

#print axioms row_second_difference
#print axioms pair_row_curvature
#print axioms prime_power_three
#print axioms pair_floor_identity
#print axioms row_curvature_nonpos
#print axioms top_row_curvature
#print axioms prime_power_pair_floor
#print axioms prime_power_large_clique
#print axioms pair_curvature_nonneg
#print axioms middle_decay_bound
#print axioms coarse_mu
#print axioms exponent_case_I
#print axioms exponent_case_II
#print axioms exponent_case_II_product
#print axioms small_branch_bounds
#print axioms ratio_prime_cap

section ShiftedRows
variable {A : Type} [CommRing A]

-- X_i=k+1-r_i, Y_i=D-z_i-k+1, adjacent entries p_i,q_i,r_i.
-- No divisions: the exact cross-curvature numerator for two shifted rows.
theorem shifted_pair_identity (x y u v p q r a b c : A)
    (hp : y*p=(x-1)*q) (hr : x*r=(y-1)*q)
    (ha : v*a=(u-1)*b) (hc : u*c=(v-1)*b) :
    x*y*u*v*(2*q*b-p*c-a*r) =
      (-(x*v-u*y)^2+x*v*(x+v-1)+u*y*(u+y-1))*q*b := by
  have h1 := congrArg (fun z => z*(u*c)) hp
  have h2 := congrArg (fun z => (x-1)*q*z) hc
  have h3 := congrArg (fun z => z*(x*r)) ha
  have h4 := congrArg (fun z => (u-1)*b*z) hr
  have h5 := congrArg (fun z => x*v*z) h1
  have h6 := congrArg (fun z => x*v*z) h2
  have h7 := congrArg (fun z => u*y*z) h3
  have h8 := congrArg (fun z => u*y*z) h4
  grind

structure Triple (A : Type) where
  prev : A
  mid : A
  next : A

def prevSum (l : List (Triple A)) := (l.map Triple.prev).sum
def midSum (l : List (Triple A)) := (l.map Triple.mid).sum
def nextSum (l : List (Triple A)) := (l.map Triple.next).sum

end ShiftedRows

section ShiftedOrder
variable {A : Type} [CommRing A] [LE A] [LT A] [LawfulOrderLT A]
    [IsLinearOrder A] [OrderedRing A]

theorem shifted_pair_gate (x y u v p q r a b c : A)
    (hx : 0 < x) (hy : 0 < y) (hu : 0 < u) (hv : 0 < v)
    (hq : 0 ≤ q) (hb : 0 ≤ b)
    (hp : y*p=(x-1)*q) (hr : x*r=(y-1)*q)
    (ha : v*a=(u-1)*b) (hc : u*c=(v-1)*b)
    (h : (x*v-u*y)^2 ≤ x*v*(x+v-1)+u*y*(u+y-1)) :
    p*c+a*r ≤ 2*q*b := by
  have hid := shifted_pair_identity x y u v p q r a b c hp hr ha hc
  have hp0 := OrderedRing.mul_pos (OrderedRing.mul_pos (OrderedRing.mul_pos hx hy) hu) hv
  have hn := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg
    (show 0 ≤ -(x*v-u*y)^2+x*v*(x+v-1)+u*y*(u+y-1) by grind) hq) hb
  by_cases hn' : 0 < p*c+a*r-2*q*b
  · have hh := OrderedRing.mul_pos hp0 hn'
    grind
  · grind

theorem cross_sum (r : Triple A) (l : List (Triple A))
    (h : ∀ s ∈ l, r.prev*s.next+s.prev*r.next ≤ 2*r.mid*s.mid) :
    r.prev*nextSum l+prevSum l*r.next ≤ 2*r.mid*midSum l := by
  induction l with
  | nil => simp [nextSum,prevSum,midSum]; grind
  | cons s l ih =>
    have h1 := h s (by simp)
    have h2 := ih (fun z hz => h z (by simp [hz]))
    simp only [nextSum,prevSum,midSum,List.map_cons,List.sum_cons] at h2 ⊢
    grind

-- All symmetric pairwise cross inequalities imply log-concavity of
-- the sum; arbitrary nonnegative row weights can be absorbed in triples.
theorem cross_mixture (l : List (Triple A))
    (h : ∀ r ∈ l, ∀ s ∈ l, r.prev*s.next+s.prev*r.next ≤ 2*r.mid*s.mid) :
    prevSum l*nextSum l ≤ (midSum l)^2 := by
  induction l with
  | nil => simp [prevSum,nextSum,midSum]; grind
  | cons r l ih =>
    have hh := h r (by simp) r (by simp)
    have h1 : r.prev*r.next ≤ r.mid^2 := by grind
    have h2 := ih (fun a ha b hb => h a (by simp [ha]) b (by simp [hb]))
    have h3 := cross_sum r l (fun s hs => h r (by simp) s (by simp [hs]))
    simp only [prevSum,nextSum,midSum,List.map_cons,List.sum_cons] at h2 h3 ⊢
    grind

-- Early coefficient gate after the elementary edge-extension count.
-- A,B,C,D are i_(k-2),i_(k-1),i_k,i_(k+1).
theorem early_lc_gate (N E k a b c d : A)
    (hN : 0 < N) (hE : 0 ≤ E) (hk : 0 < k)
    (hb : 0 ≤ b) (hc : 0 ≤ c)
    (h1 : N*a ≤ 2*(k-1)*b)
    (h2 : (N-k+1)*b-2*E*a ≤ k*c)
    (h3 : (k+1)*d ≤ (N-k)*c)
    (h4 : 4*E*(k^2-1) ≤ N*(N+1)) : b*d ≤ c^2 := by
  have hN0 : 0 ≤ N := by grind
  have ha := OrderedRing.mul_nonneg (show 0 ≤ 2*E by grind)
    (show 0 ≤ 2*(k-1)*b-N*a by grind)
  have he := OrderedRing.mul_nonneg hN0 (show 0 ≤ k*c-((N-k+1)*b-2*E*a) by grind)
  have hl : (N*(N-k+1)-4*E*(k-1))*b ≤ N*k*c := by grind
  have hk1 : 0 ≤ k+1 := by grind
  have hm := OrderedRing.mul_nonneg hk1
    (show 0 ≤ N*k*c-(N*(N-k+1)-4*E*(k-1))*b by grind)
  have hg := OrderedRing.mul_nonneg hb (show 0 ≤ N*(N+1)-4*E*(k^2-1) by grind)
  have hcomp : N*k*(N-k)*b ≤ N*k*(k+1)*c := by grind
  have hNk := OrderedRing.mul_pos hN hk
  have hratio : (N-k)*b ≤ (k+1)*c := by
    by_cases hbad : 0 < (N-k)*b-(k+1)*c
    · have hbad2 := OrderedRing.mul_pos hNk hbad
      grind
    · grind
  have hu := OrderedRing.mul_nonneg hb (show 0 ≤ (N-k)*c-(k+1)*d by grind)
  have hv := OrderedRing.mul_nonneg hc (show 0 ≤ (k+1)*c-(N-k)*b by grind)
  have hf : (k+1)*(b*d) ≤ (k+1)*c^2 := by grind
  by_cases hbad : 0 < b*d-c^2
  · have hh := OrderedRing.mul_pos (show 0 < k+1 by grind) hbad
    grind
  · grind

-- Tail robustness: a uniformly small relative error does not consume
-- the exact binomial log-concavity margin at distance t from the top.
theorem tail_error_margin (t e : A) (ht : 0 ≤ t) (he : 0 ≤ e)
    (h : 8*(t+1)*e ≤ 1) : t*(1+e)^2 < (t+1)*(1-e)^2 := by
  have h1 := OrderedRing.mul_nonneg ht he
  have h2 : 0 ≤ e^2 := OrderedRing.sq_nonneg
  grind

end ShiftedOrder

#print axioms shifted_pair_identity
#print axioms shifted_pair_gate
#print axioms cross_sum
#print axioms cross_mixture
#print axioms early_lc_gate
#print axioms tail_error_margin
end RatherCurvature16
