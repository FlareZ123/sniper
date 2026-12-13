import Std

/-! Exact finite-event path identities behind the leaf-symmetric UUA proxy.
An up event attaches to the nonleaf; a down attempt attaches to one of
its sibling leaves iff there is one. The state j is its leaf-neighbor count.
Continuous-time Poisson and branching arguments are not formalized here. -/
namespace UUAExtrema95

def increment (up : Bool) : Int := if up then 1 else -1

def net : List Bool → Int
  | [] => 0
  | e :: es => increment e + net es

def minPrefix : List Bool → Int
  | [] => 0
  | e :: es => min 0 (increment e + minPrefix es)

def reflected (j : Int) : List Bool → Int
  | [] => j
  | e :: es => reflected (max 0 (j + increment e)) es

def ups : List Bool → Nat
  | [] => 0
  | e :: es => (if e then 1 else 0) + ups es

def downs : List Bool → Nat
  | [] => 0
  | e :: es => (if e then 0 else 1) + downs es

theorem minPrefix_nonpos (es : List Bool) : minPrefix es ≤ 0 := by
  cases es <;> simp [minPrefix] <;> omega

theorem net_count (es : List Bool) : net es = (ups es : Int) - (downs es : Int) := by
  induction es with
  | nil => rfl
  | cons e es ih => cases e <;> simp [net, ups, downs, increment, ih] <;> omega

/-- Discrete Skorokhod reflection identity, including blocked down attempts. -/
theorem reflected_formula (es : List Bool) (j : Int) (hj : 0 ≤ j) :
    reflected j es = j + net es - min 0 (j + minPrefix es) := by
  induction es generalizing j with
  | nil => simp [reflected, net, minPrefix]; omega
  | cons e es ih =>
    have hp := minPrefix_nonpos es
    rw [reflected, ih (max 0 (j + increment e)) (by omega)]
    simp only [net, minPrefix]
    omega

/-- Reflection can only increase the terminal unrestricted net count. -/
theorem reflected_lower (es : List Bool) (j : Int) (hj : 0 ≤ j) :
    j + net es ≤ reflected j es := by
  rw [reflected_formula es j hj]
  omega

/-- The regulator is bounded by the largest negative unrestricted prefix. -/
theorem regulator_bound (es : List Bool) (j : Int) (hj : 0 ≤ j) :
    reflected j es - (j + net es) ≤ -minPrefix es := by
  rw [reflected_formula es j hj]
  have hp := minPrefix_nonpos es
  omega

/-- The leaf count never exceeds the initial count plus all up events. -/
theorem reflected_upper (es : List Bool) (j : Int) (hj : 0 ≤ j) :
    reflected j es ≤ j + (ups es : Int) := by
  induction es generalizing j with
  | nil => simp [reflected, ups]
  | cons e es ih =>
    rw [reflected]
    have h := ih (max 0 (j + increment e)) (by omega)
    cases e <;> simp [increment, ups] at h ⊢ <;> omega

/-- All signed weights are allowed in the following deterministic error
bound. A young individual with small initial degree/leaf-count and a
small regulator differs little from the unreflected weighted score. -/
theorem weighted_score_identity (es : List Bool) (d j a b : Int) (hj : 0 ≤ j) :
    a * (d + (ups es : Int)) + b * reflected j es =
      a*d + b*j + (a+b)*(ups es : Int) - b*(downs es : Int)
        - b * min 0 (j + minPrefix es) := by
  rw [reflected_formula es j hj, net_count]
  grind

#print axioms minPrefix_nonpos
#print axioms net_count
#print axioms reflected_formula
#print axioms reflected_lower
#print axioms regulator_bound
#print axioms reflected_upper
#print axioms weighted_score_identity
end UUAExtrema95
