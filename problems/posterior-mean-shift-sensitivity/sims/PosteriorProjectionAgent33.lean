import Std

namespace PosteriorProjectionAgent33

-- A finite rational weighted probability space, with two real-valued
-- random variables represented by rational coordinates.
structure PairSample where
  p : Rat
  x : Rat
  y : Rat

def good (l : List PairSample) : Prop := ∀ a ∈ l, 0 ≤ a.p

def sumBy (f : α → Rat) : List α → Rat
  | [] => 0
  | a::as => f a + sumBy f as

def xx (l : List PairSample) : Rat := sumBy (fun a => a.p*a.x*a.x) l
def yy (l : List PairSample) : Rat := sumBy (fun a => a.p*a.y*a.y) l
def xy (l : List PairSample) : Rat := sumBy (fun a => a.p*a.x*a.y) l

def cross (x y : Rat) (l : List PairSample) : Rat :=
  sumBy (fun a => a.p*(x*a.y-y*a.x)*(x*a.y-y*a.x)) l

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have h' : 0 ≤ -x := by grind
    have hmul := Rat.mul_nonneg h' h'
    grind

theorem cross_nonneg (x y : Rat) (l : List PairSample) (h : good l) : 0 ≤ cross x y l := by
  induction l with
  | nil => simp [cross,sumBy]
  | cons a l ih =>
    have hp : 0 ≤ a.p := h a (by simp)
    have ht : good l := fun b hb => h b (by simp [hb])
    have hc := Rat.mul_nonneg hp (sq_nonneg (x*a.y-y*a.x))
    have hi := ih ht
    simp only [cross,sumBy] at *
    grind

theorem cross_eq (x y : Rat) (l : List PairSample) :
    cross x y l = x*x*yy l + y*y*xx l - 2*x*y*xy l := by
  induction l with
  | nil => simp [cross,xx,yy,xy,sumBy] <;> grind
  | cons a l ih =>
    simp only [cross,xx,yy,xy,sumBy] at *
    grind

theorem weighted_cauchy (l : List PairSample) (h : good l) :
    xy l * xy l ≤ xx l * yy l := by
  induction l with
  | nil => simp [xx,yy,xy,sumBy]
  | cons a l ih =>
    have hp : 0 ≤ a.p := h a (by simp)
    have ht : good l := fun b hb => h b (by simp [hb])
    have hi := ih ht
    have hc := Rat.mul_nonneg hp (cross_nonneg a.x a.y l ht)
    rw [cross_eq] at hc
    simp only [xx,yy,xy,sumBy] at *
    grind

-- u is the sample-mean noise, e the posterior estimation error, v the
-- centered likelihood ratio. Orthogonality expresses conditional projection.
structure Sample where
  p : Rat
  u : Rat
  e : Rat
  v : Rat

def valid (l : List Sample) : Prop := ∀ a ∈ l, 0 ≤ a.p

def uu (l : List Sample) := sumBy (fun a => a.p*a.u*a.u) l
def ee (l : List Sample) := sumBy (fun a => a.p*a.e*a.e) l
def ue (l : List Sample) := sumBy (fun a => a.p*a.u*a.e) l
def vv (l : List Sample) := sumBy (fun a => a.p*a.v*a.v) l
def uv (l : List Sample) := sumBy (fun a => a.p*a.u*a.v) l
def ev (l : List Sample) := sumBy (fun a => a.p*a.e*a.v) l

def reflect (l : List Sample) : List PairSample := l.map fun a => ⟨a.p,2*a.e-a.u,a.v⟩

theorem reflect_good (l : List Sample) (h : valid l) : good (reflect l) := by
  induction l with
  | nil => simp [good,reflect]
  | cons a l ih =>
    have hp : 0 ≤ a.p := h a (by simp)
    have ht : valid l := fun b hb => h b (by simp [hb])
    intro b hb
    simp only [reflect,List.map_cons,List.mem_cons] at hb
    rcases hb with rfl | hb
    · exact hp
    · exact ih ht b hb

theorem reflect_xx (l : List Sample) : xx (reflect l) = uu l + 4*(ee l-ue l) := by
  induction l with
  | nil => simp [reflect,xx,uu,ee,ue,sumBy] <;> grind
  | cons a l ih =>
    simp only [reflect,List.map_cons,xx,uu,ee,ue,sumBy] at *
    grind

theorem reflect_yy (l : List Sample) : yy (reflect l) = vv l := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [reflect,List.map_cons,yy,vv,sumBy] at *
    grind

theorem reflect_xy (l : List Sample) : xy (reflect l) = 2*ev l-uv l := by
  induction l with
  | nil => simp [reflect,xy,ev,uv,sumBy] <;> grind
  | cons a l ih =>
    simp only [reflect,List.map_cons,xy,ev,uv,sumBy] at *
    grind

-- Exact squared, centered bound: (2 E[e v] - E[u v])² ≤ E[u²] E[v²].
-- This is stronger than uncentered Cauchy when the covariance is known.
theorem projection_interval (l : List Sample) (h : valid l) (orth : ue l = ee l) :
    (2*ev l-uv l)*(2*ev l-uv l) ≤ uu l * vv l := by
  have hc := weighted_cauchy (reflect l) (reflect_good l h)
  rw [reflect_xx,reflect_yy,reflect_xy,orth] at hc
  grind

#print axioms weighted_cauchy
#print axioms projection_interval

end PosteriorProjectionAgent33
