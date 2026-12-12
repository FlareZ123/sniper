import Std

namespace PeriodicEscape78

/-- The signed phase barriers use 2 |t| <= 1+t^2. The two polynomial
    remainders give strict phase drift when p >= 1 or p <= -1. -/
theorem phase_barrier_pos (t p : Rat) (hp : 1 <= p) :
    0 < (1+t*t)*p-t := by
  have hsq : 0 <= t*t := by
    by_cases ht : 0 <= t
    · exact Rat.mul_nonneg ht ht
    · have hneg : 0 <= -t := by grind
      have hh := Rat.mul_nonneg hneg hneg
      grind
  have hr : 0 <= (t-1)*(t-1) := by
    by_cases ht : 0 <= t-1
    · exact Rat.mul_nonneg ht ht
    · have hneg : 0 <= -(t-1) := by grind
      have hh := Rat.mul_nonneg hneg hneg
      grind
  have hp' : 0 <= p-1 := by grind
  have hfac : 0 <= 1+t*t := by grind
  have hm := Rat.mul_nonneg hfac hp'
  grind

theorem phase_barrier_neg (t p : Rat) (hp : p <= -1) :
    (1+t*t)*p-t < 0 := by
  have h : 1 <= -p := by grind
  have hh := phase_barrier_pos (-t) (-p) h
  grind

/-- Exact squared-gradient lower bound for H=x+A h(y-g(x)). -/
theorem gradient_square (t p : Rat) :
    1 <= (1+t*t)*((1-t*p)*(1-t*p)+p*p) := by
  let z := t*(1-t*p)-p
  have hz : 0 <= z*z := by
    by_cases h : 0 <= z
    · exact Rat.mul_nonneg h h
    · have hn : 0 <= -z := by grind
      have hh := Rat.mul_nonneg hn hn
      grind
  have he : (1+t*t)*((1-t*p)*(1-t*p)+p*p)-1 = z*z := by
    simp only [z]
    grind
  grind

/-- Full half-period intervals in an endpoint span d are counted by n;
    at most two partial endpoint intervals are discarded. -/
theorem oscillation_count (d n b ell : Rat) (hb : 0 <= b)
    (hgrid : 2*d <= n+2) (hcost : b*n <= ell) :
    b*(2*d-2) <= ell := by
  have h : 2*d-2 <= n := by grind
  have hh := Rat.mul_le_mul_of_nonneg_left h hb
  exact Rat.le_trans hh hcost

/-- Uniform displacement bound for a gradient-family arc. -/
theorem gradient_arc (G dx dy ell : Rat) (hG : 2 <= G)
    (hy : dy <= 2*G+2) (hcost : 4*(G-1)*(dx-1) <= ell) :
    4*(G-1)*(dx+dy-(2*G+3)) <= ell := by
  have hB : 0 <= 4*(G-1) := by grind
  have h : dx+dy-(2*G+3) <= dx-1 := by grind
  exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_left h hB) hcost

/-- Uniform displacement bound for a level-set-family arc.  The larger
    level oscillation coefficient can be weakened to the common one even
    when the displacement minus its endpoint error is negative. -/
theorem level_arc (G dx dy ell : Rat) (hG : 2 <= G)
    (hx : dx <= 1/2) (hell : 0 <= ell)
    (hcost : (4*G-1)*(dy-2*G-1) <= ell) :
    4*(G-1)*(dx+dy-(2*G+3)) <= ell := by
  have hB : 0 <= 4*(G-1) := by grind
  have h : dx+dy-(2*G+3) <= dy-2*G-1 := by grind
  have hfirst := Rat.mul_le_mul_of_nonneg_left h hB
  apply Rat.le_trans hfirst
  by_cases hd : 0 <= dy-2*G-1
  · have hc : 4*(G-1) <= 4*G-1 := by grind
    exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_right hc hd) hcost
  · have hn : dy-2*G-1 <= 0 := by grind
    have hh := Rat.mul_le_mul_of_nonneg_left hn hB
    grind

structure Arc where
  disp : Rat
  len : Rat

def totalDisp : List Arc -> Rat
  | [] => 0
  | a::xs => a.disp+totalDisp xs

def totalLen : List Arc -> Rat
  | [] => 0
  | a::xs => a.len+totalLen xs

def arcBounds (B e C : Rat) : List Arc -> Prop
  | [] => True
  | a::xs => B*(a.disp-e*C) <= a.len ∧ arcBounds B e C xs

/-- Summing the scaled endpoint-error estimates. -/
theorem sum_arc_bounds (B e C : Rat) (xs : List Arc)
    (h : arcBounds B e C xs) :
    B*(totalDisp xs-(xs.length : Rat)*e*C) <= totalLen xs := by
  induction xs with
  | nil => simp [totalDisp,totalLen]; grind
  | cons a xs ih =>
    simp only [arcBounds] at h
    have ht := ih h.2
    simp only [totalDisp,totalLen,List.length_cons]
    have he : ((xs.length+1 : Nat) : Rat) = (xs.length : Rat)+1 := by simp
    rw [he]
    have heq : B*(a.disp+totalDisp xs-((xs.length : Rat)+1)*e*C) =
        B*(a.disp-e*C)+B*(totalDisp xs-(xs.length : Rat)*e*C) := by grind
    rw [heq]
    grind

/-- The actual endpoint is distance one from the origin. No finite arc
    budget can beat the common macroscopic cost after spatial rescaling. -/
theorem escape_lower (B e C : Rat) (xs : List Arc) (m : Nat)
    (hB : 0 <= B) (he : 0 <= e) (hC : 0 <= C)
    (hm : xs.length <= m) (hdisp : 1 <= totalDisp xs)
    (h : arcBounds B e C xs) :
    B*(1-(m : Rat)*e*C) <= totalLen xs := by
  have hc : (xs.length : Rat) <= (m : Rat) := Rat.natCast_le_natCast.mpr hm
  have hec := Rat.mul_nonneg he hC
  have hb := Rat.mul_le_mul_of_nonneg_right hc hec
  have hbase : 1-(m : Rat)*e*C <= totalDisp xs-(xs.length : Rat)*e*C := by grind
  exact Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hbase hB) (sum_arc_bounds B e C xs h)

/-- A useful finite speed-ratio upper estimate, avoiding square roots.
    Here u=sqrt(1+(GD)^2) and D is the common waveform slope bound. -/
theorem ratio_poly_bound (D G u : Rat) (hD : 0 <= D) (hG : 0 <= G)
    (hu : 0 <= u) (hs : u*u = 1+(D*G)*(D*G)) :
    u+(D/4)*(1+(D*G)*(D*G)) <= D*D*D/4*G*G+D*G+D/4+1 := by
  have hdg := Rat.mul_nonneg hD hG
  have hsum : 0 <= D*G+1+u := by grind
  have hdiff : 0 <= D*G+1-u := by
    by_cases h : 0 <= D*G+1-u
    · exact h
    · have hn' : 0 < u-(D*G+1) := by grind
      have hp : 0 < D*G+1+u := by grind
      have hh := Rat.mul_pos hn' hp
      grind
  grind

#print axioms phase_barrier_pos
#print axioms phase_barrier_neg
#print axioms gradient_square
#print axioms oscillation_count
#print axioms gradient_arc
#print axioms level_arc
#print axioms sum_arc_bounds
#print axioms escape_lower
#print axioms ratio_poly_bound

end PeriodicEscape78
