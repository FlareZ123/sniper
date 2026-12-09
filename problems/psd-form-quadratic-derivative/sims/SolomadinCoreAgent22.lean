import Std

/-!
Exact coefficient-level certificate for the Solomadin derivative problem.

A homogeneous polynomial of degree n over a characteristic-zero field is
encoded by its symmetric divided-power jet J(w)=partial_w P(0). For each
multiindex alpha of size n, J(w)=alpha! times the corresponding coefficient.
Thus this representation is injective (and onto the symmetric jets supported
at length n). Here coefficients are Rat and coordinate indices are arbitrary.
The analytic positivity/separation/Gaussian existence proof is separate.
-/
namespace SolomadinAgent22

abbrev Jet (ι : Type) := List ι → Rat
abbrev Op (ι : Type) := List (Rat × List ι)

def Symmetric (J : Jet ι) : Prop :=
  ∀ ⦃u v : List ι⦄, u.Perm v → J u = J v

def Homogeneous (d : Nat) (J : Jet ι) : Prop :=
  ∀ w, w.length ≠ d → J w = 0

def Order (d : Nat) (O : Op ι) : Prop :=
  ∀ t ∈ O, t.2.length = d

def act (O : Op ι) (J : Jet ι) (w : List ι) : Rat :=
  (O.map (fun t => t.1 * J (t.2 ++ w))).sum

def addJ (J K : Jet ι) : Jet ι := fun w => J w + K w
def scaleJ (c : Rat) (J : Jet ι) : Jet ι := fun w => c * J w

theorem act_nil (J : Jet ι) (w : List ι) : act [] J w = 0 := rfl

theorem act_cons (t : Rat × List ι) (O : Op ι) (J : Jet ι) (w : List ι) :
    act (t :: O) J w = t.1 * J (t.2 ++ w) + act O J w := rfl

theorem act_add (O : Op ι) (J K : Jet ι) :
    act O (addJ J K) = addJ (act O J) (act O K) := by
  funext w
  induction O with
  | nil => simp [act, addJ, Rat.zero_add]
  | cons t O ih =>
      simp only [act_cons, addJ, ih]
      change _ = _
      grind [Rat.mul_add]

theorem act_scale (O : Op ι) (J : Jet ι) (c : Rat) :
    act O (scaleJ c J) = scaleJ c (act O J) := by
  funext w
  induction O with
  | nil => simp [act, scaleJ]
  | cons t O ih =>
      simp only [act_cons, scaleJ, ih]
      grind [Rat.mul_add]

theorem act_zero (O : Op ι) : act O (fun _ => 0) = fun _ => 0 := by
  funext w
  induction O with
  | nil => rfl
  | cons t O ih => simp [act_cons, ih, Rat.zero_add]

theorem act_symmetric (O : Op ι) {J : Jet ι} (h : Symmetric J) :
    Symmetric (act O J) := by
  intro u v huv
  unfold act
  congr 1
  apply List.map_congr_left
  intro t ht
  rw [h (List.Perm.append_left t.2 huv)]

theorem add_symmetric {J K : Jet ι} (hJ : Symmetric J) (hK : Symmetric K) :
    Symmetric (addJ J K) := by
  intro u v h
  simp [addJ, hJ h, hK h]

theorem scale_symmetric (c : Rat) {J : Jet ι} (hJ : Symmetric J) :
    Symmetric (scaleJ c J) := by
  intro u v h
  simp [scaleJ, hJ h]

theorem act_homogeneous (n k : Nat) {O : Op ι} {J : Jet ι}
    (hO : Order k O) (hJ : Homogeneous (k+n) J) :
    Homogeneous n (act O J) := by
  intro w hw
  induction O with
  | nil => rfl
  | cons t O ih =>
      have ht : t.2.length = k := hO t (by simp)
      have htail : Order k O := fun p hp => hO p (by simp [hp])
      have hlen : (t.2 ++ w).length ≠ k+n := by simp [ht, hw]
      rw [act_cons, hJ _ hlen, ih htail]
      simp [Rat.zero_add]

-- A single differential monomial commutes with any finite operator.
theorem shift_comm (O : Op ι) {J : Jet ι} (hJ : Symmetric J)
    (u w : List ι) :
    act O J (u ++ w) = act O (fun z => J (u ++ z)) w := by
  induction O with
  | nil => rfl
  | cons t O ih =>
      rw [act_cons, act_cons, ih]
      have hp : (t.2 ++ (u ++ w)).Perm (u ++ (t.2 ++ w)) :=
        List.perm_append_comm_assoc t.2 u w
      rw [hJ hp]

-- The exact constant-coefficient commutation lemma (arbitrary orders).
theorem act_comm (O P : Op ι) {J : Jet ι} (hJ : Symmetric J) :
    act O (act P J) = act P (act O J) := by
  funext w
  induction O with
  | nil =>
      have h : act ([] : Op ι) J = fun _ => 0 := rfl
      rw [h, act_zero]
      rfl
  | cons t O ih =>
      rw [act_cons, shift_comm P hJ t.2 w, ih]
      have hs : act (t :: O) J = addJ (scaleJ t.1 (fun z => J (t.2 ++ z))) (act O J) := by
        funext z; rfl
      rw [hs, act_add, act_scale]
      rfl

-- If C is order two, annihilation by C is equivalent to zero pairing
-- against EVERY degree-d differential operator. No sampling restriction.
theorem apolar_annihilator_iff (d : Nat) (C : Op ι) (J : Jet ι)
    (hC : Order 2 C) (hJ : Homogeneous (2+d) J) (hs : Symmetric J) :
    (∀ O : Op ι, Order d O → act C (act O J) [] = 0) ↔
    act C J = fun _ => 0 := by
  constructor
  · intro h
    funext w
    by_cases hw : w.length = d
    · have hO : Order d [(1,w)] := by
        intro t ht
        have he : t = (1,w) := by simpa using ht
        simpa [he] using hw
      have hh := h [(1,w)] hO
      rw [act_comm C [(1,w)] hs] at hh
      simpa [act, List.append_nil, Rat.add_zero] using hh
    · exact act_homogeneous d 2 hC hJ w hw
  · intro h O hO
    rw [act_comm C O hs, h, act_zero]

-- Divided-power Cauchy recurrence, using an arbitrary coefficient space
-- with a negation and a chosen z-Laplacian. The recurrence itself gives the
-- even and odd coefficients uniquely (ordinary coefficients divide by i!).
def cauchy [Neg α] (L : α → α) (P Q : α) : Nat → α
  | 0 => P
  | 1 => Q
  | n+2 => - L (cauchy L P Q n)

def iter (f : α → α) : Nat → α → α
  | 0, x => x
  | n+1, x => f (iter f n x)

theorem cauchy_even [Neg α] (L : α → α) (P Q : α) (n : Nat) :
    cauchy L P Q (2*n) = iter (fun x => -L x) n P := by
  induction n with
  | zero => rfl
  | succ n ih =>
      have he : 2*(n+1) = 2*n+2 := by omega
      rw [he, cauchy, iter, ih]

theorem cauchy_odd [Neg α] (L : α → α) (P Q : α) (n : Nat) :
    cauchy L P Q (2*n+1) = iter (fun x => -L x) n Q := by
  induction n with
  | zero => rfl
  | succ n ih =>
      have he : 2*(n+1)+1 = (2*n+1)+2 := by omega
      rw [he, cauchy, iter, ih]

theorem cauchy_unique [Neg α] (L : α → α) (P Q : α) (f : Nat → α)
    (h0 : f 0 = P) (h1 : f 1 = Q)
    (h : ∀ n, f (n+2) = -L (f n)) :
    f = cauchy L P Q := by
  funext n
  induction n using Nat.strongRecOn with
  | ind n ih =>
      match n with
      | 0 => exact h0
      | 1 => exact h1
      | n+2 => rw [h, cauchy, ih n (by omega)]

-- A dual-number expansion (constant and first coefficient) of (A+tB)^k.
def step (A B : Op ι) (p : Jet ι × Jet ι) : Jet ι × Jet ι :=
  (act A p.1, addJ (act A p.2) (act B p.1))

def powerJet (A : Op ι) (k : Nat) (J : Jet ι) : Jet ι := iter (act A) k J

def powerDual (A B : Op ι) (k : Nat) (J : Jet ι) : Jet ι × Jet ι :=
  iter (step A B) k (J, fun _ => 0)

theorem powerJet_symmetric (A : Op ι) (k : Nat) {J : Jet ι} (hJ : Symmetric J) :
    Symmetric (powerJet A k J) := by
  induction k with
  | zero => exact hJ
  | succ k ih => exact act_symmetric A ih

theorem powerDual_fst (A B : Op ι) (k : Nat) (J : Jet ι) :
    (powerDual A B k J).1 = powerJet A k J := by
  induction k with
  | zero => rfl
  | succ k ih =>
      change act A (powerDual A B k J).1 = act A (powerJet A k J)
      rw [ih]

theorem powerDual_derivative (A B : Op ι) (k : Nat) (J : Jet ι)
    (hs : Symmetric J) :
    (powerDual A B (k+1) J).2 =
      scaleJ (Rat.ofInt (Int.ofNat (k+1))) (act B (powerJet A k J)) := by
  induction k with
  | zero =>
      funext w
      change addJ (act A (fun _ => 0)) (act B J) w = 1 * act B J w
      rw [act_zero]
      simp [addJ, Rat.zero_add]
  | succ k ih =>
      change addJ (act A (powerDual A B (k+1) J).2)
        (act B (powerDual A B (k+1) J).1) = _
      rw [ih, powerDual_fst, act_scale]
      have hcomm := act_comm A B (powerJet_symmetric A k hs)
      rw [hcomm]
      change addJ (scaleJ (Rat.ofInt (Int.ofNat (k+1)))
        (act B (powerJet A (k+1) J))) (act B (powerJet A (k+1) J)) = _
      funext w
      simp only [addJ, scaleJ]
      have hc : Rat.ofInt (Int.ofNat (k+1+1)) = Rat.ofInt (Int.ofNat (k+1)) + 1 := by
        change (((Int.ofNat (k+1+1)) : Int) : Rat) = (((Int.ofNat (k+1)) : Int) : Rat) + 1
        have hcast : Int.ofNat (k+1+1) = Int.ofNat (k+1) + 1 := rfl
        rw [hcast, Rat.intCast_add]
        rfl
      rw [hc]
      grind


-- Concrete quartic P=(x^2-3xy+y^2)^2, encoded by fourth derivatives.
def quarticJet (w : List Bool) : Rat :=
  if w.length = 4 then
    match w.count true with
    | 0 => 24
    | 1 => -36
    | 2 => 44
    | 3 => -36
    | 4 => 24
    | _ => 0
  else 0

def matrixOp (a h b : Rat) : Op Bool :=
  [(a,[false,false]),(h,[false,true]),(h,[true,false]),(b,[true,true])]

def quadValue (J : Jet Bool) (x y : Rat) : Rat :=
  J [false,false] * x^2 / 2 + J [false,true] * x*y + J [true,true] * y^2 / 2

theorem quartic_formula (a h b x y : Rat) :
    quadValue (act (matrixOp a h b) quarticJet) x y =
      (12*a+22*b-36*h)*x^2 + (-36*a-36*b+88*h)*x*y + (22*a+12*b-36*h)*y^2 := by
  unfold quadValue matrixOp
  simp only [act_cons, act_nil]
  -- The twelve entries below are constant values of the symmetric jet.
  change ((a*24+(h*(-36)+(h*(-36)+(b*44+0)))) : Rat)*x^2/2 +
    (a*(-36)+(h*44+(h*44+(b*(-36)+0))))*x*y +
    (a*44+(h*(-36)+(h*(-36)+(b*24+0))))*y^2/2 = _
  grind

theorem diagonal_obstruction (a b : Rat) (ha : 0 < a) (hb : 0 < b) :
    quadValue (act (matrixOp a 0 b) quarticJet) 1 1 < 0 := by
  rw [quartic_formula]
  grind

-- A non-diagonal integer positive-definite covariance succeeds.
theorem nondiagonal_formula (x y : Rat) :
    quadValue (act (matrixOp 2 1 2) quarticJet) x y =
      2*(x+y)^2 + 30*(x-y)^2 := by
  rw [quartic_formula]
  grind

theorem rat_square_nonneg (x : Rat) : 0 ≤ x^2 := by
  rcases (Rat.le_total : (0 : Rat) ≤ x ∨ x ≤ 0) with hx|hx
  · exact Rat.pow_nonneg hx
  · have hh : 0 ≤ -x := by grind
    have hp : 0 ≤ (-x)^2 := Rat.pow_nonneg hh
    have he : (-x)^2 = x^2 := by grind
    rwa [he] at hp

theorem rat_square_pos (x : Rat) (h : x ≠ 0) : 0 < x^2 := by
  have hn := rat_square_nonneg x
  have hne : x^2 ≠ 0 := by grind
  exact Rat.lt_of_le_of_ne hn (Ne.symm hne)

theorem nondiagonal_pd (x y : Rat) (h : x ≠ 0 ∨ y ≠ 0) :
    0 < quadValue (act (matrixOp 2 1 2) quarticJet) x y := by
  rw [nondiagonal_formula]
  have h1 := rat_square_nonneg (x+y)
  have h2 := rat_square_nonneg (x-y)
  by_cases he : x+y = 0
  · have hn : x-y ≠ 0 := by grind
    have hp := rat_square_pos (x-y) hn
    grind
  · have hp := rat_square_pos (x+y) he
    grind

-- P=x^4 y^4. A pure order-six directional derivative is always either zero
-- or indefinite. This is stronger than merely a determinant counterexample
-- at a chosen point: the formal theorem quantifies over all rational a,b.
def productJet (w : List Bool) : Rat :=
  if w.length = 8 ∧ w.count true = 4 then 576 else 0

def direction (a b : Rat) : Op Bool := [(a,[false]),(b,[true])]

set_option maxHeartbeats 2000000 in
theorem pure_direction_formula (a b x y : Rat) :
    quadValue (powerJet (direction a b) 6 productJet) x y =
      4320*a^2*b^4*x^2 + 11520*a^3*b^3*x*y + 4320*a^4*b^2*y^2 := by
  simp only [quadValue, powerJet, iter, direction, act_cons, act_nil]
  simp only [productJet, List.length_cons, List.length_nil, List.nil_append,
    List.cons_append, List.count_cons]
  -- Decidable conditions all involve concrete Bool lists.
  simp
  grind

theorem pure_direction_zero_left (b x y : Rat) :
    quadValue (powerJet (direction 0 b) 6 productJet) x y = 0 := by
  rw [pure_direction_formula]
  grind

theorem pure_direction_zero_right (a x y : Rat) :
    quadValue (powerJet (direction a 0) 6 productJet) x y = 0 := by
  rw [pure_direction_formula]
  grind

theorem pure_direction_both_signs (a b : Rat) (ha : a ≠ 0) (hb : b ≠ 0) :
    quadValue (powerJet (direction a b) 6 productJet) a b > 0 ∧
    quadValue (powerJet (direction a b) 6 productJet) a (-b) < 0 := by
  have hA := rat_square_pos a ha
  have hB := rat_square_pos b hb
  have hprod : 0 < a^4*b^4 := by
    have ha4 : 0 < (a^2)^2 := Rat.pow_pos hA
    have hb4 : 0 < (b^2)^2 := Rat.pow_pos hB
    have heA : (a^2)^2 = a^4 := by grind
    have heB : (b^2)^2 = b^4 := by grind
    rw [heA] at ha4
    rw [heB] at hb4
    exact Rat.mul_pos ha4 hb4
  rw [pure_direction_formula, pure_direction_formula]
  have hp : 4320*a^2*b^4*a^2 + 11520*a^3*b^3*a*b + 4320*a^4*b^2*b^2 =
      20160*(a^4*b^4) := by grind
  have hn : 4320*a^2*b^4*a^2 + 11520*a^3*b^3*a*(-b) + 4320*a^4*b^2*(-b)^2 =
      -2880*(a^4*b^4) := by grind
  rw [hp, hn]
  grind

end SolomadinAgent22

#print axioms SolomadinAgent22.apolar_annihilator_iff
#print axioms SolomadinAgent22.cauchy_even
#print axioms SolomadinAgent22.cauchy_odd
#print axioms SolomadinAgent22.cauchy_unique
#print axioms SolomadinAgent22.powerDual_derivative

#print axioms SolomadinAgent22.quartic_formula
#print axioms SolomadinAgent22.diagonal_obstruction
#print axioms SolomadinAgent22.nondiagonal_pd
#print axioms SolomadinAgent22.pure_direction_formula
#print axioms SolomadinAgent22.pure_direction_zero_left
#print axioms SolomadinAgent22.pure_direction_zero_right
#print axioms SolomadinAgent22.pure_direction_both_signs
