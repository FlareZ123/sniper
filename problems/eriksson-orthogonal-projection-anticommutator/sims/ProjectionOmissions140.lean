import Lean

/-! Independent algebraic audit for arbitrary numbers of omitted factors.
The six entries are the coefficients of y^0,y^1,y^2 in
  product (f_i(x) + phi_i*y), and their x-derivatives at x=0.
Here f_i(0)=-phi_i, f_i'(0)=v_i. No analytic or spectral claims are encoded. -/
namespace ProjectionOmissions140

structure Jet where
  p : Rat
  q : Rat
  r : Rat
  dp : Rat
  dq : Rat
  dr : Rat
  deriving Repr

def step (a v : Rat) (s : Jet) : Jet :=
  ⟨-a*s.p, -a*s.q+a*s.p, -a*s.r+a*s.q,
    v*s.p-a*s.dp, v*s.q-a*s.dq+a*s.dp,
    v*s.r-a*s.dr+a*s.dq⟩

def jets : List (Rat × Rat) → Jet
  | [] => ⟨1,0,0,0,0,0⟩
  | (a,v)::xs => step a v (jets xs)

def inv (n : Rat) (s : Jet) : Prop :=
  s.q = -n*s.p ∧ 2*s.r = n*(n-1)*s.p ∧
  s.dq = -(n-1)*s.dp ∧ 2*s.dr = (n-1)*(n-2)*s.dp

theorem step_inv (n a v : Rat) (s : Jet) (h : inv n s) :
    inv (n+1) (step a v s) := by
  rcases h with ⟨hq,hr,hdq,hdr⟩
  unfold inv step
  dsimp
  constructor
  · grind
  constructor
  · grind
  constructor
  · grind
  · grind

theorem all_jets (xs : List (Rat × Rat)) : inv (xs.length : Rat) (jets xs) := by
  induction xs with
  | nil => simp [inv, jets]
  | cons av xs ih =>
    rcases av with ⟨a,v⟩
    simpa [jets, List.length_cons] using step_inv (xs.length : Rat) a v (jets xs) ih

theorem sharp_zero_threshold (n c : Rat) (s : Jet) (h : inv n s) :
    2*(s.q+c*s.r) = n*s.p*(c*(n-1)-2) := by
  rcases h with ⟨hq,hr,_,_⟩
  grind

theorem threshold_derivative (n c : Rat) (s : Jet) (h : inv n s)
    (hc : c*(n-1)=2) :
    2*(s.dq+c*s.dr) = -2*s.dp := by
  rcases h with ⟨_,_,hdq,hdr⟩
  grind

#print axioms step_inv
#print axioms all_jets
#print axioms sharp_zero_threshold
#print axioms threshold_derivative
end ProjectionOmissions140
