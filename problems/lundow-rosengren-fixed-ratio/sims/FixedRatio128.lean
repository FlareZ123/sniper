import Std

namespace FixedRatio128

/-- Finite rational weights, used for the exact algebraic part of the proof.
The real hyperbolic derivative and strict convexity of the likelihood ratio
are established separately by ordinary calculus. -/
def total {α : Type} (xs : List α) (f : α → Rat) : Rat :=
  match xs with
  | [] => 0
  | x::xs => f x + total xs f

theorem total_add {α : Type} (xs : List α) (f g : α → Rat) :
    total xs (fun x => f x + g x) = total xs f + total xs g := by
  induction xs with
  | nil => simp only [total]; grind
  | cons x xs ih => simp only [total, ih]; grind

theorem total_scale {α : Type} (xs : List α) (f : α → Rat) (c : Rat) :
    total xs (fun x => c * f x) = c * total xs f := by
  induction xs with
  | nil => simp only [total]; grind
  | cons x xs ih => simp only [total, ih]; grind

theorem total_nonneg {α : Type} (xs : List α) (f : α → Rat)
    (hf : ∀ x ∈ xs, 0 ≤ f x) : 0 ≤ total xs f := by
  induction xs with
  | nil => simp only [total]; grind
  | cons x xs ih =>
    have hx := hf x (by simp)
    have ht := ih (fun y hy => hf y (by simp [hy]))
    simp only [total]
    grind

theorem total_positive {α : Type} (xs : List α) (f : α → Rat)
    (hf : ∀ x ∈ xs, 0 ≤ f x) (hp : ∃ x ∈ xs, 0 < f x) : 0 < total xs f := by
  induction xs with
  | nil => simp at hp
  | cons x xs ih =>
    have hx := hf x (by simp)
    have ht := total_nonneg xs f (fun y hy => hf y (by simp [hy]))
    simp only [total]
    obtain ⟨y,hy,hypos⟩ := hp
    simp only [List.mem_cons] at hy
    rcases hy with he | hm
    · subst y; grind
    · have hp' := ih (fun z hz => hf z (by simp [hz])) ⟨y,hm,hypos⟩
      grind

/-- A signed mass with zero total and first moment is nonnegative on every
function whose residual from an affine chord has the same sign as the mass.
This is the finite convex-order transfer used in the mean-preserving theorem. -/
theorem affine_transfer {α : Type} (xs : List α) (w x f : α → Rat) (a b : Rat)
    (h0 : total xs w = 0) (h1 : total xs (fun z => w z * x z) = 0)
    (hs : ∀ z ∈ xs, 0 ≤ w z * (f z - (a + b * x z))) :
    0 ≤ total xs (fun z => w z * f z) := by
  have h := total_nonneg xs (fun z => w z * (f z - (a+b*x z))) hs
  have hfun : (fun z => w z * f z) =
      (fun z => w z * (f z - (a+b*x z)) + (a * w z + b * (w z*x z))) := by
    funext z; grind
  rw [hfun,total_add,total_add,total_scale,total_scale,h0,h1] 
  grind

theorem affine_transfer_strict {α : Type} (xs : List α) (w x f : α → Rat) (a b : Rat)
    (h0 : total xs w = 0) (h1 : total xs (fun z => w z * x z) = 0)
    (hs : ∀ z ∈ xs, 0 ≤ w z * (f z - (a + b * x z)))
    (hp : ∃ z ∈ xs, 0 < w z * (f z - (a + b * x z))) :
    0 < total xs (fun z => w z * f z) := by
  have h := total_positive xs (fun z => w z * (f z - (a+b*x z))) hs hp
  have hfun : (fun z => w z * f z) =
      (fun z => w z * (f z - (a+b*x z)) + (a * w z + b * (w z*x z))) := by
    funext z; grind
  rw [hfun,total_add,total_add,total_scale,total_scale,h0,h1]
  grind

/-- The chord of x^2 through a,b has residual (x-a)(x-b).
The exact sign condition is the positive/negative/positive crossing pattern. -/
theorem quadratic_transfer {α : Type} (xs : List α) (w x : α → Rat) (a b : Rat)
    (h0 : total xs w = 0) (h1 : total xs (fun z => w z*x z) = 0)
    (hs : ∀ z ∈ xs, 0 ≤ w z * ((x z-a)*(x z-b)))
    (hp : ∃ z ∈ xs, 0 < w z * ((x z-a)*(x z-b))) :
    0 < total xs (fun z => w z * (x z*x z)) := by
  apply affine_transfer_strict xs w x (fun z => x z*x z) (-a*b) (a+b) h0 h1
  · intro z hz
    have he : x z*x z - (-a*b+(a+b)*x z) = (x z-a)*(x z-b) := by grind
    rw [he]; exact hs z hz
  · obtain ⟨z,hz,hp⟩ := hp
    refine ⟨z,hz,?_⟩
    have he : x z*x z - (-a*b+(a+b)*x z) = (x z-a)*(x z-b) := by grind
    rwa [he]

/-- Determinant of the three evaluation vectors (1,x,f); positive whenever
successive divided differences strictly increase. -/
def tri (x y z a b c : Rat) : Rat := (y-x)*(c-b) - (z-y)*(b-a)

theorem tri_positive (x y z a b c : Rat) (hx : x < y) (hy : y < z)
    (h : (b-a)/(y-x) < (c-b)/(z-y)) : 0 < tri x y z a b c := by
  have hxy : 0 < y-x := by grind
  have hyz : 0 < z-y := by grind
  have hm := Rat.mul_lt_mul_of_pos_right h hxy
  have hm2 := Rat.mul_lt_mul_of_pos_right hm hyz
  unfold tri
  -- clear the two positive denominators
  have hxy0 : y-x ≠ 0 := by grind
  have hyz0 : z-y ≠ 0 := by grind
  have hleft : (b-a)/(y-x)*(y-x)*(z-y) = (b-a)*(z-y) := by
    rw [Rat.div_def]
    grind
  have hright : (c-b)/(z-y)*(y-x)*(z-y) = (c-b)*(y-x) := by
    rw [Rat.div_def]
    grind
  rw [hleft,hright] at hm2
  grind

/-- Strictly convex quadratic, in exact finite difference form. -/
theorem tri_square (x y z : Rat) :
    tri x y z (x*x) (y*y) (z*z) = (y-x)*(z-y)*(z-x) := by
  unfold tri; grind

/-- Pointwise positivity of the quadratic residual from the sign bands. -/
theorem quadratic_band {α : Type} (xs : List α) (w x : α → Rat) (a b : Rat)
    (hab : a ≤ b) (h0 : total xs w = 0)
    (h1 : total xs (fun z => w z*x z) = 0)
    (hn : ∀ z ∈ xs, w z < 0 → a ≤ x z ∧ x z ≤ b)
    (hp : ∀ z ∈ xs, 0 < w z → x z < a ∨ b < x z)
    (hex : ∃ z ∈ xs, 0 < w z) :
    0 < total xs (fun z => w z * (x z*x z)) := by
  apply quadratic_transfer xs w x a b h0 h1
  · intro z hz
    by_cases hw : 0 < w z
    · rcases hp z hz hw with hl | hr
      · have hpa : x z-a < 0 := by grind
        have hpb : x z-b < 0 := by grind
        have hprod : 0 < (x z-a)*(x z-b) := by
          have h1 : 0 < -(x z-a) := by grind
          have h2 : 0 < -(x z-b) := by grind
          have hh := Rat.mul_pos h1 h2
          grind
        exact Rat.le_of_lt (Rat.mul_pos hw hprod)
      · have hpa : 0 < x z-a := by grind
        have hpb : 0 < x z-b := by grind
        exact Rat.le_of_lt (Rat.mul_pos hw (Rat.mul_pos hpa hpb))
    · by_cases hw' : w z < 0
      · obtain ⟨hl,hr⟩ := hn z hz hw'
        have hpa : 0 ≤ x z-a := by grind
        have hpb : x z-b ≤ 0 := by grind
        have hpb' : 0 ≤ -(x z-b) := by grind
        have hprod := Rat.mul_nonneg hpa hpb'
        have hneg : 0 ≤ -((x z-a)*(x z-b)) := by grind
        have hw'' : 0 ≤ -(w z) := by grind
        have hh := Rat.mul_nonneg hw'' hneg
        grind
      · have hw0 : w z = 0 := by grind
        rw [hw0]
        grind
  · obtain ⟨z,hz,hw⟩ := hex
    refine ⟨z,hz,?_⟩
    rcases hp z hz hw with hl | hr
    · have hpa : x z-a < 0 := by grind
      have hpb : x z-b < 0 := by grind
      have h1 : 0 < -(x z-a) := by grind
      have h2 : 0 < -(x z-b) := by grind
      have hh := Rat.mul_pos h1 h2
      have hprod : 0 < (x z-a)*(x z-b) := by grind
      exact Rat.mul_pos hw hprod
    · have hpa : 0 < x z-a := by grind
      have hpb : 0 < x z-b := by grind
      exact Rat.mul_pos hw (Rat.mul_pos hpa hpb)

/-- A sum of pointwise differences dominates its summands; abstract finite
normalization bridge for the original adjacent-ratio theorem. -/
theorem total_mono_strict {α : Type} (xs : List α) (f g : α → Rat)
    (h : ∀ z ∈ xs, f z ≤ g z) (hp : ∃ z ∈ xs, f z < g z) :
    total xs f < total xs g := by
  have hp' : ∃ z ∈ xs, 0 < g z-f z := by
    obtain ⟨z,hz,hh⟩ := hp
    exact ⟨z,hz,by grind⟩
  have hpos := total_positive xs (fun z => g z-f z) (fun z hz => by have := h z hz; grind) hp'
  have he : g = (fun z => f z+(g z-f z)) := by funext z; grind
  have he' : total xs g = total xs f + total xs (fun z => g z-f z) := by
    calc
      total xs g = total xs (fun z => f z+(g z-f z)) := congrArg (total xs) he
      _ = _ := total_add xs f (fun z => g z-f z)
  grind

/-- Adjacent slope inequalities telescope on arbitrary finite intervals. -/
theorem lower_secant (x g : Nat → Rat) (m : Rat) (i len : Nat)
    (h : ∀ t, i ≤ t → t < i+len → m*(x (t+1)-x t) ≤ g (t+1)-g t) :
    m*(x (i+len)-x i) ≤ g (i+len)-g i := by
  induction len with
  | zero => simp only [Nat.add_zero]; grind
  | succ len ih =>
    have hp := ih (fun t ht hl => h t ht (by omega))
    have hq := h (i+len) (by omega) (by omega)
    simp only [Nat.add_succ]
    grind

theorem upper_secant (x g : Nat → Rat) (m : Rat) (i len : Nat)
    (h : ∀ t, i ≤ t → t < i+len → g (t+1)-g t ≤ m*(x (t+1)-x t)) :
    g (i+len)-g i ≤ m*(x (i+len)-x i) := by
  induction len with
  | zero => simp only [Nat.add_zero]; grind
  | succ len ih =>
    have hp := ih (fun t ht hl => h t ht (by omega))
    have hq := h (i+len) (by omega) (by omega)
    simp only [Nat.add_succ]
    grind

/-- A positive gap between all slopes to the left and right of a pivot gives
strict convexity on every spanning triple, not only consecutive triples. -/
theorem spanning_tri (x g : Nat → Rat) (i j k : Nat) (a b : Rat)
    (hij : i < j) (hjk : j < k) (hx : x i < x j) (hy : x j < x k)
    (hab : a < b)
    (hl : ∀ t, i ≤ t → t < j → g (t+1)-g t ≤ a*(x (t+1)-x t))
    (hr : ∀ t, j ≤ t → t < k → b*(x (t+1)-x t) ≤ g (t+1)-g t) :
    0 < tri (x i) (x j) (x k) (g i) (g j) (g k) := by
  have h1 := upper_secant x g a i (j-i) (fun t ht hl' => hl t ht (by omega))
  have h2 := lower_secant x g b j (k-j) (fun t ht hl' => hr t ht (by omega))
  have hj : i+(j-i)=j := by omega
  have hk : j+(k-j)=k := by omega
  rw [hj] at h1; rw [hk] at h2
  have dx : 0 < x j-x i := by grind
  have dy : 0 < x k-x j := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_left h1 (Rat.le_of_lt dy)
  have h4 := Rat.mul_le_mul_of_nonneg_left h2 (Rat.le_of_lt dx)
  have h5 := Rat.mul_lt_mul_of_pos_right hab (Rat.mul_pos dx dy)
  unfold tri
  grind

#print axioms affine_transfer
#print axioms affine_transfer_strict
#print axioms quadratic_transfer
#print axioms tri_positive
#print axioms tri_square
#print axioms quadratic_band
#print axioms total_mono_strict
#print axioms spanning_tri
end FixedRatio128
