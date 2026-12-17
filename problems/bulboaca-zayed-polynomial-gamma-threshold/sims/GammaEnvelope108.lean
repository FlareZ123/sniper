import Std

/-! Independent algebraic core for the Bulboaca--Zayed polynomial-Gamma
problem. All scalar statements are over Rat; the manuscript supplies their
ordered-field interpretations and the real special-function analysis. -/
namespace GammaEnvelope108

abbrev Terms := List (Rat × Rat)
def mass (ts : Terms) : Rat := (ts.map Prod.fst).sum
def first (ts : Terms) : Rat := (ts.map (fun p => p.1*p.2)).sum
def second (ts : Terms) : Rat := (ts.map (fun p => p.1*p.2*p.2)).sum

theorem interior_term (m w k : Rat) (hw : 0 ≤ w) (hk : 1 ≤ k)
    (hkm : k ≤ m-1) :
    w ≤ w*k ∧ w*k*k ≤ m*(w*k)-(m-1)*w := by
  have ha := Rat.mul_nonneg hw (show 0 ≤ k-1 by grind)
  have hb := Rat.mul_nonneg (show 0 ≤ k-1 by grind)
      (show 0 ≤ m-1-k by grind)
  have hc := Rat.mul_nonneg hw hb
  constructor <;> grind

theorem interior_moments (m : Rat) (ts : Terms)
    (ht : ∀ p ∈ ts, 0 ≤ p.1 ∧ 1 ≤ p.2 ∧ p.2 ≤ m-1) :
    mass ts ≤ first ts ∧ second ts ≤ m*first ts-(m-1)*mass ts := by
  induction ts with
  | nil => simp [mass, first, second] <;> grind
  | cons p ts ih =>
    have hp := ht p (by simp)
    have h1 := interior_term m p.1 p.2 hp.1 hp.2.1 hp.2.2
    have h2 := ih (fun q hq => ht q (by simp [hq]))
    simp only [mass, first, second, List.map_cons, List.sum_cons] at *
    constructor <;> grind

def curvature (mu nu : Rat) : Rat := nu-mu*mu-mu
def parabola (m x : Rat) : Rat := x*(m-1-x)
def penalized (m b d x : Rat) : Rat := parabola m x-d*(b-x)

-- Here l is the combined probability at the forced constant and leading
-- monomials, and b is their conditional mean m*s^m/(1+s^m).
theorem moment_bridge (m b l : Rat) (ts : Terms)
    (hmass : mass ts = 1-l)
    (ht : ∀ p ∈ ts, 0 ≤ p.1 ∧ 1 ≤ p.2 ∧ p.2 ≤ m-1) :
    let mu := l*b+first ts
    let nu := l*m*b+second ts
    1+l*(b-1) ≤ mu ∧
      nu ≤ m*mu-(m-1)*(1-l) := by
  have h := interior_moments m ts ht
  dsimp
  constructor
  · grind
  · have he : m*(l*b+first ts)-(m-1)*(1-l) =
          l*m*b+(m*first ts-(m-1)*mass ts) := by
      rw [hmass]
      grind
    rw [he]
    grind

theorem penalty_bound (m b d l mu nu : Rat)
    (hd : 0 ≤ d) (heq : d*(b-1)=m-1)
    (hmu : 1+l*(b-1) ≤ mu)
    (hnu : nu ≤ m*mu-(m-1)*(1-l)) :
    curvature mu nu ≤ penalized m b d mu := by
  have h := Rat.mul_nonneg hd (show 0 ≤ mu-(1+l*(b-1)) by grind)
  have he : (m-1)*(1-l)-d*(b-mu) = d*(mu-(1+l*(b-1))) := by grind
  have hp : d*(b-mu) ≤ (m-1)*(1-l) := by grind
  unfold curvature penalized parabola
  grind

theorem bare_bound (m l mu nu : Rat) (hm : 1 ≤ m) (hl : l ≤ 1)
    (hnu : nu ≤ m*mu-(m-1)*(1-l)) :
    curvature mu nu ≤ parabola m mu := by
  have h := Rat.mul_nonneg (show 0 ≤ m-1 by grind) (show 0 ≤ 1-l by grind)
  unfold curvature parabola
  grind

theorem parabola_right (m b mu : Rat) (hb : m-1 ≤ 2*b)
    (hmu : b ≤ mu) : parabola m mu ≤ parabola m b := by
  have h := Rat.mul_nonneg (show 0 ≤ mu-b by grind)
    (show 0 ≤ mu+b-(m-1) by grind)
  unfold parabola
  grind

theorem penalized_left (m b d h mu : Rat)
    (hh : 2*h=m-1+d) (hbh : b ≤ h) (hmub : mu ≤ b) :
    penalized m b d mu ≤ parabola m b := by
  have h1 := Rat.mul_nonneg (show 0 ≤ b-mu by grind)
    (show 0 ≤ 2*h-b-mu by grind)
  have he : parabola m b - penalized m b d mu =
      (b-mu)*(2*h-b-mu) := by
    simp only [parabola, penalized]
    grind
  grind

theorem penalized_peak (m b d h mu : Rat)
    (hh : 2*h=m-1+d) :
    penalized m b d mu ≤ penalized m b d h := by
  have h1 : 0 ≤ (mu-h)*(mu-h) := by
    rcases (Rat.le_total : mu ≤ h ∨ h ≤ mu) with hl | hr
    · have h2 := Rat.mul_nonneg (show 0 ≤ h-mu by grind)
        (show 0 ≤ h-mu by grind)
      grind
    · exact Rat.mul_nonneg (by grind) (by grind)
  have he : penalized m b d h - penalized m b d mu =
      (mu-h)*(mu-h) := by
    unfold penalized parabola
    grind
  grind

theorem peak_value (m b d h : Rat)
    (hh : 2*h=m-1+d) (hdb : d*b=2*h) :
    penalized m b d h = h*(h-2) := by
  unfold penalized parabola
  grind

theorem curvature_small (m b d h l mu nu : Rat)
    (hm : 1 ≤ m) (hl : l ≤ 1) (hd : 0 ≤ d)
    (heq : d*(b-1)=m-1) (hh : 2*h=m-1+d)
    (hb : m-1 ≤ 2*b) (hbh : b ≤ h)
    (hmu : 1+l*(b-1) ≤ mu)
    (hnu : nu ≤ m*mu-(m-1)*(1-l)) :
    curvature mu nu ≤ parabola m b := by
  rcases (Rat.le_total : mu ≤ b ∨ b ≤ mu) with hlm | hrm
  · have h1 := penalty_bound m b d l mu nu hd heq hmu hnu
    have h2 := penalized_left m b d h mu hh hbh hlm
    grind
  · have h1 := bare_bound m l mu nu hm hl hnu
    have h2 := parabola_right m b mu hb hrm
    grind

theorem curvature_large (m b d h l mu nu : Rat)
    (hd : 0 ≤ d) (heq : d*(b-1)=m-1) (hh : 2*h=m-1+d)
    (hmu : 1+l*(b-1) ≤ mu)
    (hnu : nu ≤ m*mu-(m-1)*(1-l)) :
    curvature mu nu ≤ h*(h-2) := by
  have h1 := penalty_bound m b d l mu nu hd heq hmu hnu
  have h2 := penalized_peak m b d h mu hh
  have h3 := peak_value m b d h hh (by grind)
  grind

-- The two regimes are exactly b <= (m+1)/2 and b >= (m+1)/2.
theorem regime (m b d h : Rat) (hb : 1 < b)
    (_hd : 0 < d) (heq : d*(b-1)=m-1) (hh : 2*h=m-1+d) :
    (b ≤ h ↔ 2*b ≤ m+1) := by
  have he : 2*(h-b)*(b-1)=b*(m+1-2*b) := by grind
  constructor
  · intro hbh
    by_cases hsmall : 2*b ≤ m+1
    · exact hsmall
    · have hn := Rat.mul_nonneg (show 0 ≤ 2*(h-b) by grind)
          (show 0 ≤ b-1 by grind)
      rw [he] at hn
      have hp := Rat.mul_pos (show 0 < b by grind)
          (show 0 < 2*b-(m+1) by grind)
      have hsum : b*(m+1-2*b)+b*(2*b-(m+1))=0 := by grind
      grind
  · intro hsmall
    by_cases hbh : b ≤ h
    · exact hbh
    · have hn := Rat.mul_nonneg (show 0 ≤ b by grind)
          (show 0 ≤ m+1-2*b by grind)
      rw [← he] at hn
      have hp := Rat.mul_pos (show 0 < 2*(b-h) by grind)
          (show 0 < b-1 by grind)
      have hsum : 2*(h-b)*(b-1)+2*(b-h)*(b-1)=0 := by grind
      grind

-- The maximizer in the large-b regime is an actual mixture with degree 1.
theorem attain_base (m b : Rat) :
    curvature b (m*b) = parabola m b := by
  unfold curvature parabola
  grind

theorem attain_linear (m b d h l : Rat)
    (heq : d*(b-1)=m-1) (hh : 2*h=m-1+d)
    (hl : 1+l*(b-1)=h) :
    curvature (l*b+(1-l)) (l*m*b+(1-l)) = h*(h-2) := by
  unfold curvature
  grind

-- Degree two at s=1: b=1 forces mean exactly one and curvature <= 0.
theorem degree_two_boundary (l mu nu : Rat)
    (hmu : mu=1) (hnu : nu ≤ 2*mu-(1-l)) (hl : l ≤ 1) :
    curvature mu nu ≤ 0 := by
  subst mu
  unfold curvature
  grind

#print axioms interior_term
#print axioms interior_moments
#print axioms moment_bridge
#print axioms penalty_bound
#print axioms bare_bound
#print axioms parabola_right
#print axioms penalized_left
#print axioms penalized_peak
#print axioms peak_value
#print axioms curvature_small
#print axioms curvature_large
#print axioms regime
#print axioms attain_base
#print axioms attain_linear
#print axioms degree_two_boundary
end GammaEnvelope108
