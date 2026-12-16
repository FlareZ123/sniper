import Std

namespace BellChen117

def point (n : Int) : Int × Int := (n*n, n*n+n)
def OnCurve (x y : Int) : Prop := 0 ≤ x ∧ 0 ≤ y ∧ (y-x)*(y-x)=x

theorem param_nonneg (n : Int) : 0 ≤ n*n ∧ 0 ≤ n*n+n := by
  constructor
  · by_cases h : 0 ≤ n
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  · have e : n*n+n = n*(n+1) := by grind
    rw [e]
    by_cases h : 0 ≤ n
    · exact Int.mul_nonneg h (by omega)
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem exact_points (x y : Int) : OnCurve x y ↔ ∃ n : Int, point n = (x,y) := by
  constructor
  · rintro ⟨_,_,h⟩
    refine ⟨y-x, ?_⟩
    simp [point,h]
    omega
  · rintro ⟨n,h⟩
    have ex : n*n=x := congrArg Prod.fst h
    have ey : n*n+n=y := congrArg Prod.snd h
    have hn := param_nonneg n
    unfold OnCurve
    refine ⟨by omega,by omega,?_⟩
    have e : y-x=n := by omega
    rw [e,ex]

theorem injective_point (n m : Int) (h : point n = point m) : n=m := by
  have ex : n*n=m*m := congrArg Prod.fst h
  have ey : n*n+n=m*m+m := congrArg Prod.snd h
  omega

theorem isolate (B n m a b c d : Int)
    (_hB : 0 ≤ B) (hn : 2*B+1 ≤ n)
    (ha : 0 ≤ a ∧ a ≤ B) (hb : 0 ≤ b ∧ b ≤ B)
    (hc : 0 ≤ c ∧ c ≤ B) (hd : 0 ≤ d ∧ d ≤ B)
    (hx : n*n+a=m*m+c) (hy : n*n+n+b=m*m+m+d) : n=m ∧ a=c ∧ b=d := by
  have hm : 1 ≤ m := by omega
  have hsum : B+1 ≤ n+m := by omega
  have hfact : (n-m)*(n+m) = n*n-m*m := by grind
  have hfact' : (m-n)*(m+n) = m*m-n*n := by grind
  have eq : n=m := by
    rcases Int.lt_trichotomy n m with h | h | h
    · have hpos : 1 ≤ m-n := by omega
      have hmul := Int.mul_le_mul_of_nonneg_right hpos (show 0 ≤ m+n by omega)
      simp at hmul
      omega
    · exact h
    · have hpos : 1 ≤ n-m := by omega
      have hmul := Int.mul_le_mul_of_nonneg_right hpos (show 0 ≤ n+m by omega)
      simp at hmul
      omega
  subst m
  exact ⟨rfl,by omega,by omega⟩

structure Term (α : Type) where
  a : Int
  b : Int
  coeff : α

def Bounded {α : Type} (B : Int) (t : Term α) : Prop :=
  0 ≤ t.a ∧ t.a ≤ B ∧ 0 ≤ t.b ∧ t.b ≤ B

theorem commonBound {α : Type} (ts : List (Term α))
    (hn : ∀ t ∈ ts, 0 ≤ t.a ∧ 0 ≤ t.b) :
    ∃ B : Int, 0 ≤ B ∧ ∀ t ∈ ts, Bounded B t := by
  induction ts with
  | nil => exact ⟨0,by omega,by simp⟩
  | cons t ts ih =>
    have ht := hn t (by simp)
    obtain ⟨B,hB,hBs⟩ := ih (fun u hu => hn u (by simp [hu]))
    refine ⟨max B (max t.a t.b),by omega,?_⟩
    intro u hu
    rcases List.mem_cons.mp hu with rfl | hu
    · unfold Bounded
      omega
    · have h := hBs u hu
      unfold Bounded at h ⊢
      omega

noncomputable def convolution {α : Type} [Add α] [Zero α]
    (ts : List (Term α)) (u v : Int) : α := by
  classical
  exact (ts.map (fun t => if OnCurve (u-t.a) (v-t.b) then t.coeff else 0)).sum

def polyCoeff {α : Type} [Add α] [Zero α]
    (ts : List (Term α)) (u v : Int) : α :=
  (ts.map (fun t => if t.a=u ∧ t.b=v then t.coeff else 0)).sum

theorem conv_zero {α : Type} [Add α] [Zero α] (zadd : ∀ a : α, 0+a=a)
    (ts : List (Term α)) (u v : Int)
    (h : ∀ t ∈ ts, ¬ OnCurve (u-t.a) (v-t.b)) : convolution ts u v = 0 := by
  classical
  induction ts with
  | nil => simp [convolution]
  | cons t ts ih =>
    have ht := h t (by simp)
    have hts := ih (fun t' ht' => h t' (by simp [ht']))
    simp [convolution] at hts
    simp [convolution,ht,zadd,hts]

theorem poly_zero {α : Type} [Add α] [Zero α] (zadd : ∀ a : α, 0+a=a)
    (ts : List (Term α)) (u v : Int)
    (h : ∀ t ∈ ts, t.a < u) : polyCoeff ts u v = 0 := by
  induction ts with
  | nil => simp [polyCoeff]
  | cons t ts ih =>
    have ht : t.a ≠ u := by have := h t (by simp); omega
    have hts := ih (fun t' ht' => h t' (by simp [ht']))
    simp [polyCoeff] at hts
    simp [polyCoeff,ht,zadd,hts]

/-- No nonzero polynomial times the literal indicator series is a polynomial.
    The chosen nonzero monomial is the head of its distinct-support list;
    arbitrary field coefficients are covered by the abstract additive laws.
    All exponents are ordinary nonnegative polynomial exponents. -/
theorem noPolynomialRelation {α : Type} [Add α] [Zero α]
    (zadd : ∀ a : α, 0+a=a) (addz : ∀ a : α, a+0=a)
    (t : Term α) (qs ps : List (Term α)) (ht : t.coeff ≠ 0)
    (huniq : ∀ s ∈ qs, s.a ≠ t.a ∨ s.b ≠ t.b)
    (hq : ∀ s ∈ t::qs, 0 ≤ s.a ∧ 0 ≤ s.b)
    (hp : ∀ s ∈ ps, 0 ≤ s.a ∧ 0 ≤ s.b) :
    ¬ (∀ u v : Int, 0 ≤ u → 0 ≤ v → convolution (t::qs) u v = polyCoeff ps u v) := by
  classical
  obtain ⟨B,hB,hBounds⟩ := commonBound ((t::qs)++ps) (by
    intro s hs
    rcases List.mem_append.mp hs with h | h
    · exact hq s h
    · exact hp s h)
  let n : Int := 2*B+1
  let u : Int := n*n+t.a
  let v : Int := n*n+n+t.b
  have htB := hBounds t (by simp)
  have hn := param_nonneg n
  have hu : 0 ≤ u := by unfold u Bounded at *; omega
  have hv : 0 ≤ v := by unfold v Bounded at *; omega
  have hcurve : OnCurve (u-t.a) (v-t.b) := by
    apply (exact_points _ _).mpr
    exact ⟨n,by simp [point,u,v]⟩
  have htail : ∀ s ∈ qs, ¬ OnCurve (u-s.a) (v-s.b) := by
    intro s hs hsC
    obtain ⟨m,hm⟩ := (exact_points _ _).mp hsC
    have hx : m*m=u-s.a := congrArg Prod.fst hm
    have hy : m*m+m=v-s.b := congrArg Prod.snd hm
    have hsB := hBounds s (by simp [hs])
    have him := isolate B n m t.a t.b s.a s.b hB (by simp [n])
      ⟨htB.1,htB.2.1⟩ ⟨htB.2.2.1,htB.2.2.2⟩
      ⟨hsB.1,hsB.2.1⟩ ⟨hsB.2.2.1,hsB.2.2.2⟩
      (by unfold u at hx; omega) (by unfold v at hy; omega)
    rcases huniq s hs with h | h
    · exact h him.2.1.symm
    · exact h him.2.2.symm
  have hz := conv_zero zadd qs u v htail
  have hprod : convolution (t::qs) u v = t.coeff := by
    simp [convolution] at hz
    simp [convolution,hcurve,hz,addz]
  have hlarge : B < u := by
    have hnn : n ≤ n*n := by
      have := Int.mul_le_mul_of_nonneg_right (show 1 ≤ n by unfold n; omega) (show 0 ≤ n by unfold n; omega)
      simp at this
      exact this
    unfold u n at *
    unfold Bounded at htB
    omega
  have hp0 := poly_zero zadd ps u v (fun s hs => by
    have hsB := hBounds s (by simp [hs])
    unfold Bounded at hsB
    omega)
  intro h
  apply ht
  rw [← hprod,h u v hu hv,hp0]

/-- On each literal support point, the two Euler multipliers equal n^2 and n^2+n;
    the difference Euler operator has eigenvalue n. -/
theorem heat_eigenvalues (n : Int) :
    (point n).2-(point n).1=n ∧
    ((point n).2-(point n).1)*((point n).2-(point n).1)=(point n).1 ∧
    ((point n).2-(point n).1)*((point n).2-(point n).1)+((point n).2-(point n).1)=(point n).2 := by
  have e : n*n+n-n*n=n := by omega
  simp [point,e]

/-- Polynomial elimination of the elliptic scalar, independent of dividing
    by a possibly zero function. -/
theorem eliminate (h h1 h2 h3 h4 c : Int)
    (eq1 : h3 + 12*h*h1 = 12*c*h1)
    (eq2 : h4 + 12*h1*h1 + 12*h*h2 = 12*c*h2) :
    h4*h1-h3*h2+12*h1*h1*h1=0 := by grind

#print axioms param_nonneg
#print axioms exact_points
#print axioms injective_point
#print axioms isolate
#print axioms commonBound
#print axioms conv_zero
#print axioms poly_zero
#print axioms noPolynomialRelation
#print axioms heat_eigenvalues
#print axioms eliminate

end BellChen117
