import Std

namespace BetaThreshold29

-- At a zero of a signed Laplace transform, its derivative has a fixed
-- sign if the measure has one sign change. This is the exact finite
-- rational version of the cancellation argument in the analytic proof.
structure Term where
  u : Rat
  density : Rat
  weight : Rat
  deriving Repr

def mass (x : Term) : Rat := x.density * x.weight

def moment (c : Rat) (x : Term) : Rat := -(x.u+c)*mass x

def shifted (u0 : Rat) (x : Term) : Rat := -(x.u-u0)*mass x

def sumQ (f : Term → Rat) : List Term → Rat
  | [] => 0
  | x :: xs => f x + sumQ f xs

-- Pointwise comparison for a positive-low, negative-high density.
theorem shifted_nonneg (u0 : Rat) (x : Term)
    (hw : 0 ≤ x.weight) (hs : 0 ≤ -(x.u-u0)*x.density) :
    0 ≤ shifted u0 x := by
  have h := Rat.mul_nonneg hs hw
  unfold shifted mass
  grind

theorem shifted_pos (u0 : Rat) (x : Term)
    (hw : 0 < x.weight) (hs : 0 < -(x.u-u0)*x.density) :
    0 < shifted u0 x := by
  have h := Rat.mul_pos hs hw
  unfold shifted mass
  grind

theorem sum_nonneg (f : Term → Rat) (xs : List Term)
    (h : ∀ x ∈ xs, 0 ≤ f x) : 0 ≤ sumQ f xs := by
  induction xs with
  | nil => simp [sumQ]
  | cons x xs ih =>
    have hx : 0 ≤ f x := h x (by simp)
    have ht : 0 ≤ sumQ f xs := ih (fun y hy => h y (by simp [hy]))
    simp [sumQ]
    grind

theorem sum_pos (f : Term → Rat) (xs : List Term)
    (h : ∀ x ∈ xs, 0 ≤ f x) (hex : ∃ x ∈ xs, 0 < f x) :
    0 < sumQ f xs := by
  induction xs with
  | nil => simp at hex
  | cons x xs ih =>
    have hx : 0 ≤ f x := h x (by simp)
    have ht := fun y hy => h y (List.mem_cons_of_mem x hy)
    obtain ⟨y,hy,hpos⟩ := hex
    simp only [List.mem_cons] at hy
    rcases hy with he | he
    · subst y
      have hs := sum_nonneg f xs ht
      simp [sumQ]
      grind
    · have hp := ih ht ⟨y,he,hpos⟩
      simp [sumQ]
      grind

theorem moment_shift (u0 c : Rat) (xs : List Term) :
    sumQ (moment c) xs = sumQ (shifted u0) xs - (u0+c)*sumQ mass xs := by
  induction xs with
  | nil => simp [sumQ] <;> grind
  | cons x xs ih =>
    simp only [sumQ,ih,moment,shifted,mass]
    grind

theorem signed_moment_positive (u0 c : Rat) (xs : List Term)
    (h : ∀ x ∈ xs, 0 ≤ x.weight ∧ 0 ≤ -(x.u-u0)*x.density)
    (hstrict : ∃ x ∈ xs, 0 < x.weight ∧ 0 < -(x.u-u0)*x.density)
    (hzero : sumQ mass xs = 0) : 0 < sumQ (moment c) xs := by
  have h1 : ∀ x ∈ xs, 0 ≤ shifted u0 x := fun x hx =>
    shifted_nonneg u0 x (h x hx).1 (h x hx).2
  obtain ⟨x,hx,hw,hs⟩ := hstrict
  have h2 := sum_pos (shifted u0) xs h1 ⟨x,hx,shifted_pos u0 x hw hs⟩
  have he := moment_shift u0 c xs
  grind

-- Jet-level implication of G''+w^2 G=K and its derivative.
theorem third_jet_nonzero (g0 g1 g2 g3 k0 k1 w : Rat)
    (h0 : k0 = g2+w*w*g0) (h1 : k1 = g3+w*w*g1)
    (hz0 : g0=0) (hz1 : g1=0) (hz2 : g2=0)
    (hk : k0=0 → k1 ≠ 0) : g3 ≠ 0 := by
  grind

-- The strict radial derivative gives the slope inequality on each fold.
theorem fold_slope (a b fa fb slope : Rat)
    (_ha : 0 < a) (hb : 0 < fb)
    (hf : fa+slope*fb=0) (hr : a*fa+b*fb<0) : b<a*slope := by
  have he : (b-a*slope)*fb=a*fa+b*fb := by grind
  by_cases h : b<a*slope
  · exact h
  · have hn : 0 ≤ b-a*slope := by grind
    have hp := Rat.mul_nonneg hn (Rat.le_of_lt hb)
    grind

-- Rational arithmetic for the uniform a=7/5, beta in [8/5,161/100]
-- analytic tail bound. These are exact checks, not numerical guesses.
theorem tail_constant : (4:Rat)/25*(7/22)*(25/36)=7/198 := by grind

theorem tail_margin : (110:Rat)/7/640+(2/3)/140<7/198 := by grind

theorem t_to_x : 11^7 < (30:Nat)^5 := by decide

theorem exp3_lower :
    (1:Rat)+3+9/2+27/6+81/24+243/120+729/720+2187/5040+6561/40320>20 := by grind

theorem exp2_lower : (1:Rat)+2+4/2+8/6+16/24=7 := by grind

theorem cosine_lower :
    (1:Rat)-(44/49)^2/2+(44/49)^4/24-(44/49)^6/720>3/5 := by grind

-- The exact bracket width and the refined derivative-test abscissae.
theorem beta_bracket_width :
    (1601730640568491077768:Rat)/10^21-1601730640568491077767/10^21=1/10^21 := by grind

theorem x_bracket_width :
    (95351585955193:Rat)/10^13-95351585955191/10^13=2/10^13 := by grind

-- Exact scaled evaluation of a polynomial in increasing-power order.
-- For degree n, evalScaled returns den^n times P(num/den).
def evalScaled (c : List Int) (num den : Nat) : Int :=
  (c.reverse.foldl (fun (v,p) a => (v*num+a*p,p*den)) ((0:Int),(1:Int))).1

def derivative (c : List Int) : List Int :=
  (c.drop 1).zipWith (fun a i => a*Int.ofNat (i+1)) (List.range (c.length-1))

-- Independent homogeneous Horner transform, not the Python binomial formula.
-- Degree n: returns coefficients of p^n * P((l+w*y)/p).
def shiftPoly (c : List Int) (l w p : Nat) : List Int :=
  (c.reverse.foldl (fun (v,pow) a =>
    let vnew := (v.map (fun x : Int => x*Int.ofNat l) ++ [0]).zipWith (· + ·) (0 :: v.map (fun x : Int => x*Int.ofNat w))
    let vnew := match vnew with
      | [] => [a*pow]
      | x :: xs => (x+a*pow)::xs
    (vnew,pow*p)) (([] : List Int),(1:Int))).1

def fac (n : Nat) : Nat := (List.range n).foldl (fun a i => a*(i+1)) 1

-- n! times the Bernstein controls of the transformed polynomial.
-- j-th control uses (j)_k * (n-k)! (no rational divisions).
def bernControls (c : List Int) : List Int :=
  let n := c.length-1
  let fs := (List.range (n+1)).map (fun k => fac (n-k))
  (List.range (n+1)).map (fun j =>
    (((c.take (j+1)).zip fs).foldl (fun (v,fall,next) (a,f) =>
       (v+a*Int.ofNat (fall*f),fall*next,next-1)) ((0:Int),(1:Nat),j)).1)

def bernPositive (c : List Int) (l r p : Nat) : Bool :=
  (bernControls (shiftPoly c l (r-l) p)).all (fun a => decide (a>0))

#print axioms signed_moment_positive
#print axioms third_jet_nonzero
#print axioms fold_slope
#print axioms tail_constant
#print axioms tail_margin
#print axioms t_to_x
#print axioms exp3_lower
#print axioms exp2_lower
#print axioms cosine_lower
#print axioms beta_bracket_width
#print axioms x_bracket_width

end BetaThreshold29
