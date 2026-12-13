import Std

namespace GirthSeven79

-- A local minimum at depth three sends a certified blocking message.
def localMin (x p a b : Rat) : Prop := x < p ∧ x < a ∧ x < b
-- An earlier vertex sends exactly when neither of the two lower branches blocks it.
def gate (x p : Rat) (l r : Prop) : Prop := x < p ∧ ¬ l ∧ ¬ r

theorem gate_antitone (x p : Rat) (a b A B : Prop)
    (ha : a → A) (hb : b → B) : gate x p A B → gate x p a b := by
  intro h; exact ⟨h.1, fun h' => h.2.1 (ha h'), fun h' => h.2.2 (hb h')⟩

-- Root-branch failure (the neighbor does not send before the root).
def failure (t s x y : Rat) (a b c d : Prop) : Prop :=
  ¬ gate s t (gate x s a b) (gate y s c d)

theorem failure_antitone (t s x y : Rat) (a b c d A B C D : Prop)
    (ha : a → A) (hb : b → B) (hc : c → C) (hd : d → D) :
    failure t s x y A B C D → failure t s x y a b c d := by
  intro hf hg
  apply hf
  exact gate_antitone s t (gate x s A B) (gate y s C D)
    (gate x s a b) (gate y s c d)
    (gate_antitone x s a b A B ha hb) (gate_antitone y s c d C D hc hd) hg

-- Raising a depth-three vertex priority weakens its minimum certificate;
-- raising either external threshold strengthens that certificate.
theorem local_min_own (x X p a b : Rat) (h : x ≤ X) :
    localMin X p a b → localMin x p a b := by
  unfold localMin
  grind

theorem local_min_external (x p a A b B : Rat) (ha : a ≤ A) (hb : b ≤ B) :
    localMin x p a b → localMin x p A B := by
  unfold localMin
  grind

-- Pointwise symmetrized opposite-monotonicity comparison. Integrating over
-- two independent copies of one priority gives the decoupling inequality.
theorem opposite_swap (fa fb ga gb : Rat) (hf : fa ≤ fb) (hg : gb ≤ ga) :
    fa*ga+fb*gb ≤ fa*gb+fb*ga := by
  have h : 0 ≤ (fb-fa)*(ga-gb) := Rat.mul_nonneg (by grind) (by grind)
  grind

-- AM-GM in a division-free form for three nonnegative branch probabilities.
theorem cube_mean (a b c : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) :
    3*a*b*c ≤ a^3+b^3+c^3 := by
  have h1 : 0 ≤ (a-b)*(a-b) := by
    rcases (Rat.le_total : a ≤ b ∨ b ≤ a) with h | h
    · have h' : 0 ≤ (b-a)*(b-a) := Rat.mul_nonneg (by grind) (by grind)
      grind
    · exact Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 ≤ (b-c)*(b-c) := by
    rcases (Rat.le_total : b ≤ c ∨ c ≤ b) with h | h
    · have h' : 0 ≤ (c-b)*(c-b) := Rat.mul_nonneg (by grind) (by grind)
      grind
    · exact Rat.mul_nonneg (by grind) (by grind)
  have h3 : 0 ≤ (c-a)*(c-a) := by
    rcases (Rat.le_total : c ≤ a ∨ a ≤ c) with h | h
    · have h' : 0 ≤ (a-c)*(a-c) := Rat.mul_nonneg (by grind) (by grind)
      grind
    · exact Rat.mul_nonneg (by grind) (by grind)
  have h4 : 0 ≤ (a+b+c)*((a-b)*(a-b)+(b-c)*(b-c)+(c-a)*(c-a)) :=
    Rat.mul_nonneg (by grind) (by grind)
  grind

-- Convex secant inequality on the entire admissible interval, not sampled.
theorem cubic_secant (m z M : Rat) (hm : 0 ≤ m) (hlo : m ≤ z) (hhi : z ≤ M) :
    z^3 ≤ m^3+(M^2+M*m+m^2)*(z-m) := by
  have h1 : 0 ≤ (M-z)*(z-m) := Rat.mul_nonneg (by grind) (by grind)
  have h2 : 0 ≤ (M-z)*(z-m)*(M+z+m) := Rat.mul_nonneg h1 (by grind)
  grind

abbrev Poly := List Rat

def add : Poly → Poly → Poly
  | [], b => b
  | a, [] => a
  | a::as, b::bs => (a+b)::add as bs

def scale (s : Rat) (p : Poly) : Poly := p.map (fun x => s*x)

def mul : Poly → Poly → Poly
  | [], _ => []
  | a::as, b => add (scale a b) (0::mul as b)

def integrateCoeffs : Nat → Poly → Poly
  | _, [] => []
  | n, a::as => (a / ((n+1 : Nat) : Rat)) :: integrateCoeffs (n+1) as

def integ (p : Poly) : Poly := 0::integrateCoeffs 0 p

def qnext (p : Poly) : Poly := add [1] (scale (-1) (integ (mul p p)))

def q0 : Poly := [1,-1]
def q1 : Poly := qnext q0
def q2 : Poly := qnext q1
def q3 : Poly := qnext q2

def secantPoly : Poly :=
  add (mul (mul q2 q2) q2)
    (mul (add (add (mul q1 q1) (mul q1 q2)) (mul q2 q2)) (add q3 (scale (-1) q2)))

def bound : Rat := (integ secantPoly).foldl (· + ·) 0

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem exact_bound : bound = 1883840760971567 / 4918073395435200 := by decide +kernel

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem below_five_thirteenths : bound < 5/13 := by decide +kernel

theorem five_thirteenths_lt_two_fifths : (5:Rat)/13 < 2/5 := by decide +kernel

#print axioms gate_antitone
#print axioms failure_antitone
#print axioms local_min_own
#print axioms local_min_external
#print axioms opposite_swap
#print axioms cube_mean
#print axioms cubic_secant
#print axioms exact_bound
#print axioms below_five_thirteenths
#print axioms five_thirteenths_lt_two_fifths

end GirthSeven79
