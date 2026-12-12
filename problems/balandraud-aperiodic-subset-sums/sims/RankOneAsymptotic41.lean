import Std

/- Integer arithmetic in the asymptotic rank-one BGGH reduction.
The group-theoretic and asymptotic hypotheses are established in the manuscript;
this file does not purport to formalize the external addition theorems. -/
namespace RankOneAsymptotic41

 theorem smallLift (m l d : Int) (hl : 2 <= l) (hlm : l <= m)
    (hd : 0 <= d) (h : 4*(d+1) <= l) :
    m*m+2*m+5 < 4*l+(m-d)*(m-d)+2*l*(m-d) := by
  have p := Int.mul_nonneg (show 0 <= m by omega) (show 0 <= l-4*(d+1) by omega)
  have q := Int.mul_nonneg (show 0 <= l by omega) (show 0 <= l-4*d by omega)
  have r := Int.mul_nonneg (show 0 <= l by omega) (show 0 <= m-l by omega)
  have s := Int.mul_nonneg hd hd
  have ep : m*(l-4*(d+1)) = m*l-4*m*d-4*m := by grind
  have eq : l*(l-4*d) = l*l-4*l*d := by grind
  have er : l*(m-l) = m*l-l*l := by grind
  rw [ep] at p
  rw [eq] at q
  rw [er] at r
  have ml := Int.mul_nonneg (show 0 <= m by omega) (show 0 <= l by omega)
  have ei : 4*l+(m-d)*(m-d)+2*l*(m-d)-(m*m+2*m+5) =
      2*m*l-2*m*d-2*m+d*d-2*l*d+4*l-5 := by grind
  grind

 theorem largeLift (m q a d : Int) (hm : 512 <= m) (hq : 2 <= q)
    (h2q : 2*q <= m+4) (ha : 0 <= a) (_hd : 0 <= d) (h8d : 8*d <= m)
    (ho : q*(a+1)*(a+1) < (m+2)*(m+2)) : q < m-a-d+1 := by
  apply Int.lt_of_not_ge
  intro hn
  have hbad : m-a-d+1 <= q := by omega
  by_cases hsmall : 8*q <= m
  · have h1 : 3*m <= 4*(a+1) := by omega
    have h2 := Int.mul_nonneg (show 0 <= 4*(a+1)-3*m by omega)
      (show 0 <= 4*(a+1)+3*m by omega)
    have h3 := Int.mul_nonneg (show 0 <= q-2 by omega) (Int.mul_nonneg (show 0 <= a+1 by omega) (show 0 <= a+1 by omega))
    have h4 := Int.mul_nonneg (show 0 <= m-40 by omega) (show 0 <= m by omega)
    grind
  · have h1 : 65 <= q := by omega
    have h2 : m+2 <= 8*(a+1) := by omega
    have h3 := Int.mul_nonneg (show 0 <= 8*(a+1)-(m+2) by omega)
      (show 0 <= 8*(a+1)+(m+2) by omega)
    have h4 := Int.mul_nonneg (show 0 <= q-64 by omega) (Int.mul_nonneg (show 0 <= a+1 by omega) (show 0 <= a+1 by omega))
    grind

 theorem smallKernelGap (H h k a : Int) (hH : 2 <= H) (_hh : 2 <= h)
    (hhH : h <= H) (hk : 2 <= k) (ha : 4*H*H <= a)
    (hcap : a <= k*(h-1)+1) : 2*H*(k*h-h) >= (2*H+1)*a := by
  have p := Int.mul_nonneg (show 0 <= k by omega) (show 0 <= H-h by omega)
  have r := Int.mul_nonneg (show 0 <= H by omega) (show 0 <= k*(h-1)+1-a by omega)
  have q := Int.mul_nonneg (show 0 <= H by omega) (show 0 <= H-h by omega)
  have t := Int.mul_nonneg (show 0 <= H-2 by omega) (show 0 <= H+1 by omega)
  have w := Int.mul_nonneg (show 0 <= H by omega) (show 0 <= k-2 by omega)
  grind

 theorem boundaryGain (D s beta g alpha : Int) (hD : 1 <= D) (hs : 576*D <= s)
    (hb : s*s <= 4*beta) (hg : 0 <= g) (hg2 : g <= 3*s)
    (hstep : (8*D+1)*s <= 4*D*g) (_ha : 0 <= alpha)
    (hboundary : g*beta <= alpha*(2*beta+4*g)) :
    (16*D+1)*s <= 16*D*alpha := by
  have hb0 : 0 <= beta := by have := Int.mul_nonneg (show 0 <= s by omega) (show 0 <= s by omega); omega
  have hh : g <= 2*alpha+72 := by
    apply Int.le_of_not_gt
    intro hneg
    have h1 := Int.mul_nonneg (show 0 <= g-2*alpha-73 by omega) hb0
    have h2 := Int.mul_nonneg (show 0 <= g-2*alpha by omega) hg
    have h3 := Int.mul_nonneg (show 0 <= 3*s-g by omega) (show 0 <= 3*s+g by omega)
    have h4 : 0 < beta := by
      have := Int.mul_nonneg (show 0 <= s-1 by omega) (show 0 <= s+1 by omega)
      grind
    grind
  have p := Int.mul_nonneg (show 0 <= D by omega) (show 0 <= 2*alpha+72-g by omega)
  grind

 theorem wordGrowth (D s j k t e : Int) (hD : 1 <= D) (hs : 0 <= s)
    (hj : 0 <= j) (hk : 0 <= k) (hk3 : j <= 3*k)
    (ht : 2*s+1 <= D*(t+1)) (he : 2*D*e <= s) : j*e <= k*(t+2) := by
  have p := Int.mul_le_mul_of_nonneg_left ht hk
  have q := Int.mul_le_mul_of_nonneg_left he hj
  have r := Int.mul_le_mul_of_nonneg_right hk3 hs
  have e1 : k*(2*s+1) = 2*(k*s)+k := by grind
  have e2 : k*(D*(t+1)) = D*(k*(t+2))-D*k := by grind
  have e3 : j*(2*D*e) = 2*(D*(j*e)) := by grind
  have e4 : 3*k*s = 3*(k*s) := by grind
  have dk := Int.mul_nonneg (show 0 <= D by omega) hk
  rw [e1,e2] at p
  rw [e3] at q
  rw [e4] at r
  have aux (x y z w v kk : Int) (hp : 2*x+kk <= w-v)
      (hq : 2*y <= z) (hr : z <= 3*x) (hv : 0 <= v) (hkk : 0 <= kk) (hx : 0 <= x) : y <= w := by omega
  have hh := aux (k*s) (D*(j*e)) (j*s) (D*(k*(t+2))) (D*k) k p q r dk hk (Int.mul_nonneg hk hs)
  exact Int.le_of_mul_le_mul_left hh (by omega)

 theorem descent (f : Nat -> Int) (r k : Nat) (C : Int)
    (h : forall i : Nat, r <= i -> i < r+k ->
       C*f i+(C+1)*((i:Int)+1) <= C*f (i+1)) :
    2*C*f r+(C+1)*(((r+k:Nat):Int)*((r+k:Nat):Int)+((r+k:Nat):Int)
       -(r:Int)*(r:Int)-(r:Int)) <= 2*C*f (r+k) := by
  induction k with
  | zero => simp; grind
  | succ k ih =>
    have ih' := ih (fun i hi hi' => h i hi (by omega))
    have hn := h (r+k) (by omega) (by omega)
    simp only [Nat.add_assoc, Int.natCast_add, Int.cast_ofNat_Int] at *
    grind

#print axioms smallLift
#print axioms largeLift
#print axioms smallKernelGap
#print axioms boundaryGain
#print axioms wordGrowth
#print axioms descent
end RankOneAsymptotic41
