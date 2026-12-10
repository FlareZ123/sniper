import Std

namespace NBArcResolvent2

def sumOn {I : Type} (xs : List I) (f : I → Rat) : Rat := (xs.map f).sum

-- x, y are reciprocal endpoint degrees, c the edge conductance.
-- a is the arc value u -> v; b is its reverse.  gu, gv are potentials.
theorem pair_drop (x y c a b gu gv : Rat)
    (hc : c*(1-x-y)=1)
    (hu : x*a+(1-x)*b=gu)
    (hv : (1-y)*a+y*b=gv) :
    c*(gv-gu)=a-b := by grind

theorem pair_reconstruct (x y c gu gv : Rat)
    (hc : c*(1-x-y)=1) :
    let a := c*((1-x)*gv-y*gu)
    let b := c*((1-y)*gu-x*gv)
    x*a+(1-x)*b=gu ∧ (1-y)*a+y*b=gv := by
  dsimp
  constructor <;> grind

theorem outgoing_formula (x y c a b gu gv : Rat)
    (hc : c*(1-x-y)=1)
    (hu : x*a+(1-x)*b=gu)
    (hv : (1-y)*a+y*b=gv) :
    b=gv+(1-y)*c*(gu-gv) := by
  have h := pair_drop x y c a b gu gv hc hu hv
  grind

-- Summing the original arc row equations gives exact vertex divergence.
theorem row_sum {I : Type} (xs : List I) (a b : I → Rat) (k g : Rat)
    (h : ∀ i ∈ xs, (k-1)*a i+b i=k*g) :
    (k-1)*sumOn xs a+sumOn xs b=(xs.length : Rat)*k*g := by
  induction xs with
  | nil => simp [sumOn] <;> grind
  | cons i xs ih =>
    have hi := h i (by simp)
    have hh := ih (fun j hj => h j (by simp [hj]))
    simp only [sumOn,List.map_cons,List.sum_cons,List.length_cons,Rat.natCast_add] at *
    grind

theorem divergence_cleared (k s t g x : Rat)
    (h : (k-1)*t+s=k*k*g)
    (hg : k*g=s+(k-1)*x) :
    (k-1)*(t-s)=(k-1)*k*x := by grind

theorem divergence (k s t g x : Rat) (hk : k-1 ≠ 0)
    (h : (k-1)*t+s=k*k*g)
    (hg : k*g=s+(k-1)*x) : t-s=k*x := by
  have hh := divergence_cleared k s t g x h hg
  grind

-- The nonbacktracking word estimate: h perturbations, r ordinary factors,
-- at most h-1 nonempty INTERNAL runs (or h+1 with no endpoint maps).
theorem word_exponent (h r m : Nat) (hh : 1 ≤ h)
    (hm : m ≤ h-1) (hr : m ≤ r) :
    h+r+1 ≤ 2*h+(r-m) := by omega

theorem bare_word_exponent (h r m : Nat) (hm : m ≤ h+1) (hr : m ≤ r) :
    h+r-1 ≤ 2*h+(r-m) := by omega

-- If 2t<1, the exact finite geometric tail is bounded by the stated
-- majorant.  Define the polynomial recursively, then prove its telescoping.
def geom (a : Rat) : Nat → Rat
  | 0 => 0
  | n+1 => geom a n + a^n

theorem geom_identity (a : Rat) (n : Nat) :
    (1-a)*geom a n=1-a^n := by
  induction n with
  | zero => simp [geom] <;> grind
  | succ n ih =>
    simp only [geom, Rat.pow_succ]
    grind

theorem geom_nonneg (a : Rat) (ha : 0 ≤ a) (n : Nat) :
    0 ≤ geom a n := by
  induction n with
  | zero => simp [geom] <;> grind
  | succ n ih =>
    simp only [geom]
    exact Rat.add_nonneg ih (Rat.pow_nonneg ha)

theorem geom_bound_cleared (a : Rat) (ha : 0 ≤ a) (n : Nat) :
    (1-a)*geom a n ≤ 1 := by
  rw [geom_identity]
  have hp : 0 ≤ a^n := Rat.pow_nonneg ha
  grind

-- Scalar endpoint normalization removes the first-order degree term
-- in the dense random triangle expansion.
theorem endpoint_cancel (p n d s : Rat) (h : d=p*(n-1)) :
    d*p*s-p*p*(n-2)*s=p*p*s := by grind

-- Isolate the squared-error and attenuation algebra used in the gap interval.
theorem squared_perturbation (x a e : Rat) (hx : 0 ≤ x) (ha : 0 ≤ a)
    (he : 0 ≤ e) (h1 : x-a ≤ e) (h2 : a-x ≤ e) :
    x*x-a*a ≤ e*(2*a+e) ∧ a*a-x*x ≤ e*(2*a+e) := by
  have h3 : x ≤ a+e := by grind
  have h4 : 0 ≤ x+a := Rat.add_nonneg hx ha
  have h5 : 0 ≤ 2*a+e := by grind
  have hm1 := Rat.mul_le_mul_of_nonneg_right h1 h4
  have hm2 := Rat.mul_le_mul_of_nonneg_right h2 h4
  have hm3 := Rat.mul_le_mul_of_nonneg_left (by grind : x+a ≤ 2*a+e) he
  constructor <;> grind

#print axioms pair_drop
#print axioms pair_reconstruct
#print axioms outgoing_formula
#print axioms row_sum
#print axioms divergence_cleared
#print axioms divergence
#print axioms word_exponent
#print axioms bare_word_exponent
#print axioms geom_identity
#print axioms geom_nonneg
#print axioms geom_bound_cleared
#print axioms endpoint_cancel
#print axioms squared_perturbation
end NBArcResolvent2
