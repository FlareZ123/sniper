import Std

namespace SeparatorTransfer43

/-- Mixed two-run increment cancels all constants and one-run terms. -/
theorem mixed (h k a b c d : Int) :
    (a+b*h+c*k+d*h*k)-(a+b*h)-(a+c*k)+a=d*h*k := by grind

/-- Distance between the two incremented runs before/after swapping equal
separator-count factors, with a middle buffer of r copies. -/
theorem separation_offsets (N r i j : Int) :
    ((2*r+1)*N+j)-(r*N+i)=(r+1)*N+(j-i) ∧
    ((2*r+1)*N+i)-(r*N+j)=(r+1)*N-(j-i) := by grind

/-- Same reflected polynomial identity at two offsets yields a nonzero
translation identity. Polynomial identity from infinitely many evaluations is
used in the manuscript before applying this algebraic lemma. -/
theorem two_reflections (f g : Int → Int) (a p : Int)
    (h₁ : ∀ x, f (x+a)=g (x-a))
    (h₂ : ∀ x, f (x+a+p)=g (x-a-p)) :
    (∀ y, f (y+2*p)=f y) ∧ (∀ y, g (y+2*p)=g y) := by
  have hg (y : Int) : g (y+2*p)=g y := by
    have h := h₁ (y+2*p+a)
    have h' := h₂ (y+a+p)
    have e₁ : y+2*p+a+a=y+a+p+a+p := by omega
    have e₂ : y+2*p+a-a=y+2*p := by omega
    have e₃ : y+a+p-a-p=y := by omega
    rw [e₁,e₂] at h
    rw [e₃] at h'
    exact h.symm.trans h'
  refine ⟨?_,hg⟩
  intro y
  have h := h₁ (y+2*p-a)
  have h' := h₁ (y-a)
  have e₁ : y+2*p-a+a=y+2*p := by omega
  have e₂ : y-a+a=y := by omega
  have e₃ : y+2*p-a-a=(y-a-a)+2*p := by omega
  rw [e₁,e₃] at h
  rw [e₂] at h'
  exact h.trans ((hg (y-a-a)).trans h'.symm)

/-- Iterated first forward difference. -/
def delta (f : Nat → Int) (n : Nat) : Int := f (n+1)-f n

def iterDelta : Nat → (Nat → Int) → Nat → Int
  | 0,f => f
  | k+1,f => iterDelta k (delta f)

 theorem delta_periodic (f : Nat → Int) (p : Nat)
    (h : ∀ n, f (n+p)=f n) : ∀ n, delta f (n+p)=delta f n := by
  intro n
  have h' : n+p+1=n+1+p := by omega
  simp [delta,h',h]

 theorem constant_delta_affine (f : Nat → Int) (c : Int)
    (h : ∀ n, delta f n=c) (n : Nat) : f n=f 0+(n:Int)*c := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hn := h n
    unfold delta at hn
    grind

/-- A periodic finite-difference polynomial is constant. -/
theorem periodic_finite_difference_constant (k : Nat) (f : Nat → Int) (p : Nat)
    (hp : 0<p) (hper : ∀ n, f (n+p)=f n)
    (hzero : ∀ n, iterDelta k f n=0) : ∀ n, f n=f 0 := by
  induction k generalizing f with
  | zero =>
    intro n
    exact (hzero n).trans (hzero 0).symm
  | succ k ih =>
    have hd : ∀ n, delta f n=delta f 0 :=
      ih (delta f) (delta_periodic f p hper) hzero
    have ha := constant_delta_affine f (delta f 0) hd
    have hfp := hper 0
    simp at hfp
    have hmul : (p:Int)*delta f 0=0 := by
      have hh := ha p
      rw [hfp] at hh
      omega
    have hpc : (p:Int) ≠ 0 := by omega
    have hz : delta f 0=0 := (Int.mul_eq_zero.mp hmul).resolve_left hpc
    intro n
    rw [ha n,hz]
    simp

/-- A zero consecutive-window linear recurrence has an all-zero tail. The
operator is kept abstract; only the zero-preserving property is needed. -/
theorem zero_tail_of_window (d : Nat) (f : Nat → Int) (R : (Nat → Int) → Int)
    (hR : ∀ a, (∀ j, j<d → a j=0) → R a=0)
    (hrec : ∀ n, f (n+d)=R (fun j => f (n+j)))
    (hstart : ∀ j, j<d → f j=0) : ∀ n, f n=0 := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn : n<d
    · exact hstart n hn
    · have hnd : n-d+d=n := by omega
      rw [← hnd,hrec]
      apply hR
      intro j hj
      apply ih
      omega

/-- Degree-two positive moment cone: only the local moment contributes the
excess of a same-bundle cross coefficient over a distinct-bundle coefficient. -/
theorem cross_cone (near far loc glob : Int)
    (h₁ : near=loc+glob) (h₂ : far=glob) (hn : 0≤loc) : far≤near := by omega

/-- Diagonal version with the factor two from a squared global sum. -/
theorem square_cone (diag far loc glob : Int)
    (h₁ : diag=loc+glob) (h₂ : far=2*glob) (hn : 0≤loc) : far≤2*diag := by omega

/-- Exact signed decomposition: baseline plus its transient correction. -/
theorem signed_decomposition (H G x y : Int) : G*x*y+(H-G)*x*y=H*x*y := by grind

/-- Vary two equal-slope bundles at a fixed total; local quadratic curvature
survives while every affine term cancels. -/
theorem fixed_sum_curvature (a b c t h : Int) :
    (a*(t+2*h)^2+b*(t+2*h)+c + (a*t^2+b*t+c))
    -2*(2*(a*(t+h)^2+b*(t+h)+c))
    +(a*t^2+b*t+c+(a*(t+2*h)^2+b*(t+2*h)+c)) =4*a*h*h := by grind

theorem positive_curvature (a h : Int) (ha : 0<a) (hh : 0<h) : 0<4*a*h*h := by
  exact Int.mul_pos (Int.mul_pos (Int.mul_pos (by decide) ha) hh) hh

#print axioms mixed
#print axioms separation_offsets
#print axioms two_reflections
#print axioms delta_periodic
#print axioms constant_delta_affine
#print axioms periodic_finite_difference_constant
#print axioms zero_tail_of_window
#print axioms cross_cone
#print axioms square_cone
#print axioms signed_decomposition
#print axioms fixed_sum_curvature
#print axioms positive_curvature

end SeparatorTransfer43
