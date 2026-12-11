import Std

/- Arithmetic core for generic matching-pattern nullity with any number of directions. -/
namespace ThreePointAny33

def bound2 (q d e : Int) : Int :=
  max 0 (max (4*q) (max (2*(q+d)) (max (2*(q+e)) (max (q+d+e) (3*q+d+e)))))

def pairCost (t r s : Int) : Int :=
  if t <= 0 then 0
  else if r+s <= t then 4*t-2*(r+s)
  else 2*t-min r (min s (min t (r+s-t)))

theorem pair_cost (q t r s : Int) (hr : 0 <= r) (hs : 0 <= s)
    (ht : 2*t = q+r+s) : 2*pairCost t r s = bound2 q r s := by
  unfold pairCost bound2
  split
  · omega
  · split <;> omega

theorem bound_symm (q d e : Int) : bound2 q d e = bound2 q e d := by
  unfold bound2
  omega

theorem artifact_one (q s : Int) (hs : 0 <= s) (hodd : (q+s)%2 = 1) :
    bound2 q 1 s = bound2 q 0 s := by
  unfold bound2
  omega

theorem artifact_two (q : Int) (heven : q%2 = 0) (hnz : q ≠ 0) :
    bound2 q 1 1 = bound2 q 0 0 := by
  unfold bound2
  omega

theorem artifact_exception : bound2 0 1 1 = 2 ∧ bound2 0 0 0 = 0 := by decide

/-- The arithmetic pairing construction achieves the nullity lower bound, except for
    the two odd balanced parity classes at q=0.  These use a 3-dimensional six-label block. -/
theorem artifact_elimination (q r s d e : Int) (hr : 0 <= r) (hs : 0 <= s)
    (hd : r = d ∨ (r = 1 ∧ d = 0))
    (he : s = e ∨ (s = 1 ∧ e = 0))
    (hpar : (q+r+s)%2 = 0)
    (hnot : ¬ (q=0 ∧ r=1 ∧ s=1 ∧ d=0 ∧ e=0)) :
    bound2 q r s = bound2 q d e := by
  rcases hd with h | ⟨h1,h2⟩
  · subst d
    rcases he with h | ⟨h1,h2⟩
    · subst e; rfl
    · subst s; subst e
      rw [bound_symm q r 1, bound_symm q r 0]
      apply artifact_one q r hr
      omega
  · subst r; subst d
    rcases he with h | ⟨h1,h2⟩
    · subst e
      exact artifact_one q s hs (by omega)
    · subst s; subst e
      exact artifact_two q (by omega) (by intro h; exact hnot ⟨h,rfl,rfl,rfl,rfl⟩)

/-- The two-plane sum bound and intersection-line bound are only needed when both
    parity classes have strictly positive dominance. -/
theorem no_intersection_needed (q d e : Int) (hd : 0 <= d) (he : 0 <= e)
    (hz : d=0 ∨ e=0) :
    bound2 q d e = max 0 (max (4*q) (max (2*(q+d)) (2*(q+e)))) := by
  unfold bound2
  omega

/-- Maximum possible pairing bound within the two-dimensional permutation plane. -/
def planeCost (t r : Int) : Int := if t <= 0 then 0 else 2*t-min r t

theorem plane_cost (k m p r d : Int) (hk : 0 <= k) (hm : 0 <= m)
    (hr : 0 <= r) (hp : 0 <= p) (h : m = 2*p+r)
    (hd : r = d ∨ (r=1 ∧ d=0)) :
    planeCost (k-p) r = max 0 (max (2*k-m) (k-(m-d)/2)) := by
  rcases hd with h1 | ⟨h1,h2⟩
  · subst d
    unfold planeCost
    split <;> omega
  · subst r; subst d
    unfold planeCost
    split <;> omega

/-- The arithmetic criterion for a nontrivial centered collision when q>0. -/
theorem ambiguity_criterion (q d e : Int) (hq : 0 < q) (hd : 0 <= d) (he : 0 <= e) :
    bound2 q d e > 2*(q+max d e) ↔ d-e < q ∧ e-d < q := by
  unfold bound2
  omega

/-- At one below threshold, positive dominance values have the parity of their
    own class, so their difference cannot be zero. -/
theorem one_below (d e E O : Int) (hd : 0 <= d) (he : 0 <= e)
    (hpar : (E+O)%2=1) (hD : 0<d → d%2=E%2) (hE : 0<e → e%2=O%2)
    (hamb : d-e < 1 ∧ e-d < 1) : d=0 ∧ e=0 := by
  have h : d=e := by omega
  by_cases z : d=0
  · omega
  · have h1 := hD (by omega)
    have h2 := hE (by omega)
    omega

/-- Six-label block in split coordinates (two opposite rulings of planes).
    E1/E2/E3 columns (a,b,0,0),(0,0,c,d),(e,f,e,f).
    O1 at (1,1,1), O2 at (1,1,2), O3 at (1,2,1).
    Over any characteristic-zero field these six relations force zero. -/
theorem split_six (a b c d e f : Rat)
    (h1 : b+f=0) (h2 : d+f=0) (h3 : a+2*e=0) (h4 : c+2*e=0)
    (h5 : a+e=b+f) (h6 : 2*c+e=2*d+f) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 ∧ e=0 ∧ f=0 := by
  grind

#print axioms pair_cost
#print axioms artifact_elimination
#print axioms no_intersection_needed
#print axioms plane_cost
#print axioms ambiguity_criterion
#print axioms one_below
#print axioms split_six
end ThreePointAny33
