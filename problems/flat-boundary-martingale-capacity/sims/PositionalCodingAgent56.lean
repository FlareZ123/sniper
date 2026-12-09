import Std
open Lean

/-! Algebraic and combinatorial core of the stationary positional coding lemma.
The measure/topology, generic direction, and martingale OT arguments are analytic. -/
namespace PositionalCodingAgent56

section Field
variable {F : Type} [Grind.Field F]

theorem transfer_conserves (a b t : F) :
    (a+t)+(b-t)=a+b := by grind

theorem transfer_moment (a b t y : F) :
    (a+t)*y+(b-t)*y=(a+b)*y := by grind

theorem transfer_derivative_nonzero (N M y : F) (hm : M ≠ 0)
    (hy : y ≠ N/M) : y*M-N ≠ 0 := by grind

theorem mobius_collision (a b c d t u : F) (ht : c+d*t ≠ 0)
    (hu : c+d*u ≠ 0) :
    (a+b*t)/(c+d*t) = (a+b*u)/(c+d*u) ↔
    (b*c-a*d)*(t-u)=0 := by grind

theorem mobius_injective (a b c d t u : F) (ht : c+d*t ≠ 0)
    (hu : c+d*u ≠ 0) (hdet : b*c-a*d ≠ 0) :
    (a+b*t)/(c+d*t) = (a+b*u)/(c+d*u) → t=u := by grind

theorem two_mobius_collision (a b c d e f g h t : F)
    (ht : c+d*t ≠ 0) (hu : g+h*t ≠ 0) :
    (a+b*t)/(c+d*t) = (e+f*t)/(g+h*t) ↔
    (a*g-e*c)+(a*h+b*g-e*d-f*c)*t+(b*h-f*d)*t*t=0 := by grind

theorem quadratic_three_roots (a b c x y z : F)
    (hxy : x ≠ y) (hxz : x ≠ z) (hyz : y ≠ z)
    (hx : a*x*x+b*x+c=0) (hy : a*y*y+b*y+c=0)
    (hz : a*z*z+b*z+c=0) : a=0 ∧ b=0 ∧ c=0 := by
  have p : (x-y)*(a*(x+y)+b)=0 := by grind
  have q : (x-z)*(a*(x+z)+b)=0 := by grind
  have p' : a*(x+y)+b=0 := by grind
  have q' : a*(x+z)+b=0 := by grind
  have r : a*(y-z)=0 := by grind
  have ha : a=0 := by grind
  grind

-- A weighted terminal tree, one scalar coordinate or arbitrary payoff at a time.
inductive WTree (F A : Type) where
  | leaf (w : F) (a : A)
  | fork (l r : WTree F A)

def mass {A : Type} : WTree F A → F
  | .leaf w _ => w
  | .fork l r => mass l + mass r

def moment {A : Type} (f : A → F) : WTree F A → F
  | .leaf w a => w*f a
  | .fork l r => moment f l + moment f r

def eval {A : Type} (f : A → F) : WTree F A → F
  | .leaf _ a => f a
  | .fork l r => mass l / (mass l + mass r) * eval f l +
                    mass r / (mass l + mass r) * eval f r

def good {A : Type} : WTree F A → Prop
  | .leaf w _ => w ≠ 0
  | .fork l r => mass l + mass r ≠ 0 ∧ good l ∧ good r

theorem good_mass {A : Type} (t : WTree F A) (h : good t) : mass t ≠ 0 := by
  cases t with
  | leaf w a => simpa [good, mass] using h
  | fork l r => exact h.1

theorem exact_terminal_expectation {A : Type} (f : A → F)
    (t : WTree F A) (h : good t) : eval f t = moment f t / mass t := by
  induction t with
  | leaf w a =>
    simp [good, eval, moment, mass] at h ⊢
    grind
  | fork l r ihl ihr =>
    have hl := good_mass l h.2.1
    have hr := good_mass r h.2.2
    have ht := h.1
    simp only [eval, moment, mass]
    rw [ihl h.2.1, ihr h.2.2]
    grind

end Field

section Depth
inductive SplitTree where
  | leaf (onFace : Bool)
  | fork (l r : SplitTree)

def height : SplitTree → Nat
  | .leaf _ => 0
  | .fork l r => 1 + max (height l) (height r)

def faceCount : SplitTree → Nat
  | .leaf true => 1
  | .leaf false => 0
  | .fork l r => faceCount l + faceCount r

def outsideCount : SplitTree → Nat
  | .leaf true => 0
  | .leaf false => 1
  | .fork l r => outsideCount l + outsideCount r

-- Each interior node must have a descendant outside the supporting facet.
def valid : SplitTree → Prop
  | .leaf _ => True
  | .fork l r => 0 < outsideCount l + outsideCount r ∧ valid l ∧ valid r

theorem facet_leaf_bound (r : Nat) (t : SplitTree) (hv : valid t)
    (hh : height t ≤ r+1) : faceCount t ≤ 2^r := by
  induction r generalizing t with
  | zero =>
    cases t with
    | leaf b => cases b <;> decide
    | fork l r =>
      cases l <;> cases r <;> simp [height, faceCount, outsideCount, valid] at hv hh ⊢
      all_goals try omega
      rename_i a b
      cases a <;> cases b <;> simp [faceCount, outsideCount] at hv ⊢
  | succ n ih =>
    cases t with
    | leaf b =>
      cases b <;> simp [faceCount]
      exact Nat.one_le_pow _ _ (by decide)
    | fork l r =>
      have hl : height l ≤ n+1 := by simp [height] at hh; omega
      have hr : height r ≤ n+1 := by simp [height] at hh; omega
      have bl := ih l hv.2.1 hl
      have br := ih r hv.2.2 hr
      simp only [faceCount, Nat.pow_succ]
      omega

-- Sharpness: one face leaf and one outside leaf at every bottom fork.
def sharpTree : Nat → SplitTree
  | 0 => .fork (.leaf true) (.leaf false)
  | r+1 => .fork (sharpTree r) (sharpTree r)

theorem sharp_height (r : Nat) : height (sharpTree r) = r+1 := by
  induction r with
  | zero => decide
  | succ n ih => simp [sharpTree, height, ih]; omega

theorem sharp_face (r : Nat) : faceCount (sharpTree r) = 2^r := by
  induction r with
  | zero => decide
  | succ n ih => simp [sharpTree, faceCount, ih, Nat.pow_succ]; omega

theorem sharp_outside (r : Nat) : outsideCount (sharpTree r) = 2^r := by
  induction r with
  | zero => decide
  | succ n ih => simp [sharpTree, outsideCount, ih, Nat.pow_succ]; omega

theorem sharp_valid (r : Nat) : valid (sharpTree r) := by
  induction r with
  | zero => simp [sharpTree, valid, outsideCount]
  | succ n ih =>
    have hp : 0 < 2^n := Nat.pow_pos (by decide)
    simp [sharpTree, valid, ih, sharp_outside]; omega

end Depth
end PositionalCodingAgent56

#print axioms PositionalCodingAgent56.mobius_injective
#print axioms PositionalCodingAgent56.two_mobius_collision
#print axioms PositionalCodingAgent56.quadratic_three_roots
#print axioms PositionalCodingAgent56.exact_terminal_expectation
#print axioms PositionalCodingAgent56.facet_leaf_bound
#print axioms PositionalCodingAgent56.sharp_valid
#print axioms PositionalCodingAgent56.sharp_height
#print axioms PositionalCodingAgent56.sharp_face
