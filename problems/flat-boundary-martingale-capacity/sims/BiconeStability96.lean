import Lean
import Std

namespace BiconeStability96

def pos (x : Rat) : Rat := max x 0

def phi (b x : Rat) : Rat := pos (x+b) + pos (x-b)

theorem pos_cases (x : Rat) : pos x = if 0 <= x then x else 0 := by
  simp [pos, Rat.max_def]
  split <;> grind

-- The strict tilt penalty is localized to the left pushforward interval.
theorem outside_strip (b x : Rat) (hb : 0 <= b) (hx : b <= x) :
    phi b x = 2*x := by
  have h1 : 0 <= x+b := by grind
  have h2 : 0 <= x-b := by grind
  simp [phi,pos_cases,h1,h2] <;> grind

theorem central_strip (b x : Rat) (hb : 0 <= b) (hx1 : -b <= x) (hx2 : x <= b) :
    phi b x - 2*pos x = b - max x (-x) := by
  simp only [phi,pos_cases,Rat.max_def]
  split <;> split <;> split <;> split <;> grind

-- Cross multiplication of the exact loss of a two-side weighted average.
theorem tilt_loss_identity (hL hR L R T : Rat) :
    (hL*L+hR*R)*(L+R+T) - (hL*(L+T)+hR*R)*(L+R)
      = (hR-hL)*R*T := by grind

theorem tilt_loss_positive (hL hR L R T : Rat)
    (hH : hL < hR) (hRpos : 0 < R) (hT : 0 < T) :
    (hL*(L+T)+hR*R)*(L+R) < (hL*L+hR*R)*(L+R+T) := by
  have h1 : 0 < (hR-hL)*R := Rat.mul_pos (by grind) hRpos
  have h2 : 0 < ((hR-hL)*R)*T := Rat.mul_pos h1 hT
  have h3 := tilt_loss_identity hL hR L R T
  grind

-- Jensen integration on a radial segment: the average at mean radius m/(m+1)
-- is at most the secant, so the center-to-end deficit is bounded.
theorem radial_secant (m a b c : Rat)
    (h : (m+1)*a <= c + m*b) :
    b-c <= (m+1)*(b-a) := by grind

-- Exact signed deficit gives a mass bound on a strict-slack sector.
theorem sector_mass (L g cap low F lowF highF : Rat)
    (hcap : cap <= L-g) (hlow : 0 <= lowF)
    (hF : F = lowF+highF) (h : low <= cap*lowF+L*highF) :
    g*lowF <= L*F-low := by
  have h1 : 0 <= (L-g-cap)*lowF := Rat.mul_nonneg (by grind) hlow
  rw [hF]
  grind

-- For a supporting plane whose axial affine part is within e of the optimal
-- hinge, the positive transverse wedge below the cut has a uniform height.
theorem wedge_height (c d x e : Rat) (hxe : c*x <= d/4) (hed : e <= d/4) :
    d-c*x-e >= d/2 := by grind

-- Converting a pointwise lower envelope and a known signed mass difference
-- into an L1 bound is exactly this identity for positive/negative parts.
theorem abs_decomp (x : Rat) : pos x + pos (-x) = x + 2*pos (-x) := by
  simp only [pos_cases]
  split <;> split <;> grind

theorem pos_lipschitz (x y e : Rat) (he : 0 <= e) (h : x >= y-e) :
    pos x >= pos y-e := by
  simp only [pos_cases]
  split <;> split <;> grind

-- Two-point convexity defect and a weighted midpoint lower estimate.
theorem midpoint_lower (q0 qh qf : Rat) (h : 2*qh <= q0+qf) :
    2*qh-qf <= q0 := by grind

-- A weighted Young inequality is sufficient for the finite-mixture
-- square-root step; this is its exact polynomial form.
theorem weighted_young (w d t : Rat) (hw : 0 <= w) :
    2*w*d*t <= w*d*d+w*t*t := by
  have hh : 0 <= (d-t)*(d-t) := by
    by_cases h : 0 <= d-t
    · exact Rat.mul_nonneg h h
    · have h' : 0 <= t-d := by grind
      have hh' := Rat.mul_nonneg h' h'
      grind
  have hhh := Rat.mul_nonneg hw hh
  grind

-- Finite mixture: arbitrary list length, literal normalization, no bound.
def weightSum : List (Rat × Rat) → Rat
  | [] => 0
  | (w,_) :: xs => w + weightSum xs

def firstMoment : List (Rat × Rat) → Rat
  | [] => 0
  | (w,z) :: xs => w*z + firstMoment xs

def secondMoment : List (Rat × Rat) → Rat
  | [] => 0
  | (w,z) :: xs => w*z*z + secondMoment xs

theorem mixture_young (xs : List (Rat × Rat))
    (hw : ∀ x ∈ xs, 0 <= x.1) (t : Rat) :
    2*t*firstMoment xs <= secondMoment xs + t*t*weightSum xs := by
  induction xs with
  | nil => simp [firstMoment,secondMoment,weightSum] <;> grind
  | cons x xs ih =>
    obtain ⟨w,z⟩ := x
    have hw0 : 0 <= w := hw (w,z) (by simp)
    have hwt : ∀ x ∈ xs, 0 <= x.1 := by
      intro x hx
      exact hw x (by simp [hx])
    have h1 := weighted_young w z t hw0
    have h2 := ih hwt
    simp only [firstMoment,secondMoment,weightSum]
    grind

theorem finite_mixture_cs (xs : List (Rat × Rat))
    (hw : ∀ x ∈ xs, 0 <= x.1) (hn : weightSum xs = 1) :
    firstMoment xs ^ 2 <= secondMoment xs := by
  have h := mixture_young xs hw (firstMoment xs)
  rw [hn] at h
  grind

#print axioms outside_strip
#print axioms central_strip
#print axioms tilt_loss_identity
#print axioms tilt_loss_positive
#print axioms radial_secant
#print axioms sector_mass
#print axioms wedge_height
#print axioms abs_decomp
#print axioms pos_lipschitz
#print axioms midpoint_lower
#print axioms weighted_young
#print axioms mixture_young
#print axioms finite_mixture_cs

end BiconeStability96
