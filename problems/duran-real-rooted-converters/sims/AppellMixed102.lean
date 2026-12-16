import Std

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1500000
open Lean.Grind Std
namespace AppellMixed102

variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
attribute [local instance] Semiring.natCast

-- The scalar part of the bidiagonal Laguerre Rayleigh estimate.
-- Here u,v are the norms of the two vector summands, s,t the endpoint norms.
theorem endpoint_norm_difference (u v s t : R)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (hst : t ≤ s) (hvt : v ≤ t)
    (hgap : u^2-v^2=s^2-t^2) : s-t ≤ u-v := by
  have hus : u ≤ s := by
    by_cases h : s < u
    · have h1 := OrderedRing.mul_pos (show 0 < u-s by grind) (show 0 < u+s by grind)
      have h2 := OrderedRing.mul_nonneg (show 0 ≤ t-v by grind) (show 0 ≤ t+v by grind)
      grind
    · grind
  have huv : v ≤ u := by
    by_cases h : u < v
    · have h1 := OrderedRing.mul_pos (show 0 < v-u by grind) (show 0 < v+u by grind)
      have h2 := OrderedRing.mul_nonneg (show 0 ≤ s-t by grind) (show 0 ≤ s+t by grind)
      grind
    · grind
  by_cases h : u-v < s-t
  · have hpos : 0 < s+t := by grind
    have h1 := OrderedRing.mul_pos (show 0 < (s-t)-(u-v) by grind) hpos
    have h2 := OrderedRing.mul_nonneg (show 0 ≤ u-v by grind) (show 0 ≤ (s+t)-(u+v) by grind)
    grind
  · grind

-- Cauchy-Schwarz for the off-diagonal term, once squared norms are supplied.
theorem bidiagonal_rayleigh_gate (u v s t c Q : R)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hs : 0 ≤ s) (ht : 0 ≤ t)
    (hst : t ≤ s) (hvt : v ≤ t) (hgap : u^2-v^2=s^2-t^2)
    (hc : c^2 ≤ u^2*v^2) (hQ : Q=u^2+v^2+2*c) : (s-t)^2 ≤ Q := by
  have h := endpoint_norm_difference u v s t hu hv hs ht hst hvt hgap
  have huv : 0 ≤ u*v := OrderedRing.mul_nonneg hu hv
  have hc' : -(u*v) ≤ c := by
    by_cases hbad : c < -(u*v)
    · have h1 := OrderedRing.mul_pos (show 0 < -c-u*v by grind) (show 0 < -c+u*v by grind)
      grind
    · grind
  have h1 := OrderedRing.mul_nonneg (show 0 ≤ (u-v)-(s-t) by grind)
    (show 0 ≤ (u-v)+(s-t) by grind)
  grind

-- Exact finite layer-cake / Abel summation identity.
def layers : List (R × R) → R
  | [] => 0
  | (a,l)::xs => (a-(xs.headD (0,0)).1)*l+layers xs

def increments (prev : R) : List (R × R) → R
  | [] => 0
  | (a,l)::xs => a*(l-prev)+increments l xs

theorem layer_telescoping (xs : List (R × R)) (prev : R) :
    layers xs = increments prev xs+(xs.headD (0,0)).1*prev := by
  induction xs generalizing prev with
  | nil => simp [layers,increments]; grind
  | cons p xs ih =>
    rcases p with ⟨a,l⟩
    simp only [layers,increments,List.headD_cons]
    rw [ih l]
    grind

-- The difference of squared norm gaps is the coefficient weight times the
-- rationalizing denominator.  u²-v²=1 is the consecutive-index relation.
theorem consecutive_weight (u v t w : R)
    (h : u^2-v^2=1) (hw : w=(u-t)^2-(v-t)^2) :
    w*(u+v)=u+v-2*t := by grind

-- For u+v >= 2*s*t, the increment weight is at least 1-1/s.
theorem tail_weight_gate (u v t s w : R)
    (hden : 0 < u+v)
    (hcut : 2*s*t ≤ u+v) (hw : w*(u+v)=u+v-2*t) :
    s-1 ≤ s*w := by
  by_cases h : s*w < s-1
  · have hh := OrderedRing.mul_pos (show 0 < (s-1)-s*w by grind) hden
    have heq : (s-1-s*w)*(u+v)=2*s*t-(u+v) := by
      have hmul := congrArg (fun z : R => s*z) hw
      grind
    rw [heq] at hh
    grind
  · grind

-- Exact pairwise variance identity on every finite list.
def sumR : List R → R
  | [] => 0
  | x::xs => x+sumR xs

def sumSq : List R → R
  | [] => 0
  | x::xs => x^2+sumSq xs

def differences (a : R) : List R → R
  | [] => 0
  | x::xs => (a-x)^2+differences a xs

def pairSq : List R → R
  | [] => 0
  | x::xs => differences x xs+pairSq xs

theorem differences_expand (a : R) (xs : List R) :
    differences a xs=(xs.length:R)*a^2-2*a*sumR xs+sumSq xs := by
  induction xs with
  | nil => simp [differences,sumR,sumSq,Semiring.natCast_zero]; grind
  | cons x xs ih => simp only [differences,sumR,sumSq,List.length_cons,Semiring.natCast_succ,ih]; grind

theorem pair_variance (xs : List R) :
    pairSq xs=(xs.length:R)*sumSq xs-(sumR xs)^2 := by
  induction xs with
  | nil => simp [pairSq,sumR,sumSq,Semiring.natCast_zero]; grind
  | cons x xs ih => simp only [pairSq,sumR,sumSq,List.length_cons,Semiring.natCast_succ,ih,differences_expand]; grind

-- Literal paired-list order and arbitrary downward-closed threshold counts.
inductive PairLE : List R → List R → Prop
  | nil : PairLE [] []
  | cons {x y : R} {xs ys : List R} : x ≤ y → PairLE xs ys → PairLE (x::xs) (y::ys)

theorem paired_cut_count (p : R → Bool)
    (hp : ∀ a b, a ≤ b → p b = true → p a = true)
    {xs ys : List R} (h : PairLE xs ys) : ys.countP p ≤ xs.countP p := by
  induction h with
  | nil => simp
  | @cons x y xs ys hxy hrest ih =>
    rw [List.countP_cons,List.countP_cons]
    by_cases hpy : p y = true
    · have hpx := hp x y hxy hpy
      simp [hpy,hpx,ih]
    · simp [hpy]; omega

-- A right-shifting interlacer x_i ≤ y_i ≤ x_{i+1} yields a CDF loss of at most one.
-- The initial segment of the y list is written explicitly as init ++ [last].
theorem right_interlacing_cdf (p : R → Bool)
    (hp : ∀ a b, a ≤ b → p b = true → p a = true)
    (x0 ylast : R) (tail init : List R)
    (h1 : PairLE (x0::tail) (init++[ylast]))
    (h2 : PairLE init tail) :
    (init++[ylast]).countP p ≤ (x0::tail).countP p ∧
      (x0::tail).countP p ≤ (init++[ylast]).countP p+1 := by
  constructor
  · exact paired_cut_count p hp h1
  · have hh := paired_cut_count p hp h2
    rw [List.countP_cons,List.countP_append,List.countP_singleton]
    split <;> split <;> omega

-- A factor with consistently one-sided interlacing changes interval count by
-- at most one, not two: CDF errors at both endpoints lie in the same unit interval.
theorem one_sided_interval (l r l' r' : Int)
    (hl : 0 ≤ l'-l ∧ l'-l ≤ 1) (hr : 0 ≤ r'-r ∧ r'-r ≤ 1) :
    -1 ≤ (r'-l')-(r-l) ∧ (r'-l')-(r-l) ≤ 1 := by omega

theorem reverse_interval (l r l' r' : Int)
    (hl : -1 ≤ l'-l ∧ l'-l ≤ 0) (hr : -1 ≤ r'-r ∧ r'-r ≤ 0) :
    -1 ≤ (r'-l')-(r-l) ∧ (r'-l')-(r-l) ≤ 1 := by omega

-- All-length exact integer sum for the pair-distance lower bound.
def sqSum : Nat → Nat
  | 0 => 0
  | n+1 => sqSum n+(n+1)^2

def pairWeight : Nat → Nat
  | 0 => 0
  | n+1 => pairWeight n+sqSum n

theorem sqSum_closed (n : Nat) : 6*sqSum n=n*(n+1)*(2*n+1) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sqSum]; grind

theorem pairWeight_closed (n : Nat) : 12*pairWeight n+n^2=n^4 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have h := sqSum_closed n
    simp only [pairWeight]
    grind

#print axioms endpoint_norm_difference
#print axioms bidiagonal_rayleigh_gate
#print axioms layer_telescoping
#print axioms consecutive_weight
#print axioms tail_weight_gate
#print axioms pair_variance
#print axioms right_interlacing_cdf
#print axioms one_sided_interval
#print axioms reverse_interval
#print axioms sqSum_closed
#print axioms pairWeight_closed
end AppellMixed102
