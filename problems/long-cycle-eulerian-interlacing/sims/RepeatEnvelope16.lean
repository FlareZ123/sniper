import Std

/-! A kernel-checked soundness theorem for the max-coefficient recurrence used
by RepeatBounds16.py, and a literal count of the exceptional type (3,3).
Analytic Eulerian root comparison and the full finite bridge are not asserted
as Lean theorems. -/
namespace RepeatEnvelope16

abbrev Coeffs := List (Nat × Int)

def coeffDot (cs : Coeffs) (a : Nat → Int) (d : Nat) : Int :=
  match cs with
  | [] => 0
  | (r,c) :: rest => (if r ≤ d then c * a (d-r) else 0) + coeffDot rest a d

def boundDot (cs : Coeffs) (b : Nat → Nat) (d : Nat) : Nat :=
  match cs with
  | [] => 0
  | (r,c) :: rest => (if r ≤ d then c.natAbs * b (d-r) else 0) + boundDot rest b d

-- Triangle inequality for each convolution; b bounds a coefficientwise.
theorem coeffDot_bound (cs : Coeffs) (a : Nat → Int) (b : Nat → Nat)
    (h : ∀ i, (a i).natAbs ≤ b i) (d : Nat) :
    (coeffDot cs a d).natAbs ≤ boundDot cs b d := by
  induction cs with
  | nil => simp [coeffDot, boundDot]
  | cons rc rest ih =>
    obtain ⟨r,c⟩ := rc
    by_cases hr : r ≤ d
    · simp only [coeffDot, boundDot, ite_eq_left hr]
      calc
        (c * a (d-r) + coeffDot rest a d).natAbs ≤
            (c * a (d-r)).natAbs + (coeffDot rest a d).natAbs := Int.natAbs_add_le _ _
        _ = c.natAbs * (a (d-r)).natAbs + (coeffDot rest a d).natAbs := by rw [Int.natAbs_mul]
        _ ≤ c.natAbs * b (d-r) + boundDot rest b d :=
          Nat.add_le_add (Nat.mul_le_mul (Nat.le_refl _) (h _)) ih
    · simpa [coeffDot, boundDot, hr] using ih

structure Group where
  len : Nat
  one : Coeffs
  two : Coeffs

inductive Pick where
  | skip | once | twice

def pickCost (g : Group) : Pick → Nat
  | .skip => 0
  | .once => g.len
  | .twice => 2*g.len

def chosenCost : List (Group × Pick) → Nat
  | [] => 0
  | (g,p) :: rest => pickCost g p + chosenCost rest

def chosenCoeff : List (Group × Pick) → Nat → Int
  | [], d => if d=0 then 1 else 0
  | (_g,.skip) :: rest, d => chosenCoeff rest d
  | (g,.once) :: rest, d => coeffDot g.one (chosenCoeff rest) d
  | (g,.twice) :: rest, d => coeffDot g.two (chosenCoeff rest) d

def envelope : List Group → Nat → Nat → Nat
  | [], _, d => if d=0 then 1 else 0
  | g :: gs, cap, d =>
    max (envelope gs cap d)
      (max (if g.len ≤ cap then boundDot g.one (envelope gs (cap-g.len)) d else 0)
        (if 2*g.len ≤ cap then boundDot g.two (envelope gs (cap-2*g.len)) d else 0))

-- All coefficientwise maxima are safe even though the optimizing tail
-- choice need not be the same at different losses.
theorem envelope_sound (xs : List (Group × Pick)) (cap d : Nat)
    (h : chosenCost xs ≤ cap) :
    (chosenCoeff xs d).natAbs ≤ envelope (xs.map Prod.fst) cap d := by
  induction xs generalizing cap d with
  | nil => by_cases hd : d=0 <;> simp [chosenCoeff, envelope, hd]
  | cons gp rest ih =>
    obtain ⟨g,p⟩ := gp
    cases p with
    | skip =>
      have hrest : chosenCost rest ≤ cap := by simpa [chosenCost, pickCost] using h
      simp only [chosenCoeff, List.map_cons, envelope]
      exact Nat.le_trans (ih cap d hrest) (Nat.le_max_left _ _)
    | once =>
      have hcost : g.len + chosenCost rest ≤ cap := by simpa [chosenCost, pickCost] using h
      have hg : g.len ≤ cap := by omega
      have hrest : chosenCost rest ≤ cap-g.len := by omega
      simp only [chosenCoeff, List.map_cons, envelope, ite_eq_left hg]
      exact Nat.le_trans (coeffDot_bound g.one _ _ (fun i => ih (cap-g.len) i hrest) d)
        (Nat.le_trans (Nat.le_max_left _ _) (Nat.le_max_right _ _))
    | twice =>
      have hcost : 2*g.len + chosenCost rest ≤ cap := by simpa [chosenCost, pickCost] using h
      have hg : 2*g.len ≤ cap := by omega
      have hrest : chosenCost rest ≤ cap-2*g.len := by omega
      simp only [chosenCoeff, List.map_cons, envelope, ite_eq_left hg]
      exact Nat.le_trans (coeffDot_bound g.two _ _ (fun i => ih (cap-2*g.len) i hrest) d)
        (Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_right _ _))

-- A second literal enumeration independent of the alphabet transform.
def insertAll (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | y :: ys => (x :: y :: ys) :: (insertAll x ys).map (fun zs => y :: zs)
def perms : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (perms n).flatMap (insertAll n)
def iter (p : List Nat) (i : Nat) : Nat → Nat
  | 0 => i
  | j+1 => p.getD (iter p i j) p.length
-- For a permutation of six labels, every point has cycle length three.
def type33 (p : List Nat) : Bool :=
  (List.range p.length).all (fun i => (iter p i 3 == i) && (iter p i 1 != i))
def descents (p : List Nat) : Nat :=
  (List.zipWith (fun a b => decide (a > b)) p p.tail).countP id
def row33 : List Nat :=
  let good := (perms 6).filter type33
  (List.range 6).map (fun d => good.countP (fun p => descents p == d))
set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem literal_33 : row33 = [0,3,15,21,1,0] := by decide +kernel
-- The cubic is t^3+21t^2+15t+3; its discriminant is negative.
theorem discriminant_33 : (21 : Int)^2 * 15^2 - 4*15^3 - 4*21^3*3 - 27*3^2 + 18*21*15*3 = -8640 := by decide +kernel

-- Exact scalar checks of the all-large-size central bounds.
theorem central_pole_ratio : (31/10 : Rat)^2*70 > (3/2)*(4*69+10) ∧ (31/10 : Rat)^2>6 := by decide +kernel
theorem short_large : (3*(41/20)/(2/5) : Rat)^2 < 257 ∧
    (2*((41/20)/(2/5))^3 : Rat)^2*257^3 < (7/100)^2*(257*256*255)^2 ∧
    (4/3 : Rat)*2*(7/100)<1/5 := by decide +kernel
theorem tail_large : ((11/4)*(41/20)/(3/5) : Rat)^2 < (3/5)^2*257 ∧
    (130*(41/20)^3/(8*(31/10)) : Rat)^2*257^3*(3/5)^256 < (1/100)^2 ∧
    (3/5 : Rat)*(258/257)^3<1 := by decide +kernel

-- Rational exterior margin checker: truncated exp series and log upper bound.
def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def expNegUpper (x : Rat) : Rat :=
  1 / ((List.range 21).map (fun k => x^k / (fac k : Rat))).sum

def logUpper (a : Nat) : Rat :=
  let t : Rat := 1 / (2*(a : Rat)-1)
  2*((List.range 8).map (fun (k : Nat) => t^(2*k+1) / (2*(k : Rat)+1))).sum +
    2*t^17/(17*(1-t*t))

def lowerInc (q : Nat) : Rat :=
  ([23/100,33/100,65/100,78/100,85/100,89/100,82/100] : List Rat).getD (q-1) (82/100)
def upperInc (q : Nat) : Rat :=
  ([252/100,275/100,187/100,150/100,132/100,123/100,120/100] : List Rat).getD (q-1) (118/100)
def adverseTail (r : Rat) : Rat := (r*(1+r*r)+r*r*(4-2*r*r))/(1-r*r)^2

def orientedMargin (a : Nat) (pExp rExp : Rat) : Rat :=
  let p := expNegUpper pExp
  let r := expNegUpper rExp
  let s0 := 1-2*r*r/(1-r*r)
  let other := if a=1 then 0 else 2*p/s0
  let amin := if a=1 then lowerInc 1 else min (lowerInc (a-1)) (lowerInc a)
  let twomax := if a=1 then upperInc 1 else upperInc (a-1)+upperInc a
  amin-twomax*other-(275/100)*adverseTail r

def modeTable : List (Nat × Nat) := [(1,69),(2,69),(3,69),(4,69),(5,81),(6,121),(7,169),(8,225),(9,289),(10,361)]
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem mode_thresholds : modeTable.all (fun (a,m) => decide (m ≤ 69 ∨ ((m-1 : Nat) : Rat)*logUpper a^2 < 4)) = true := by decide +kernel
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem exterior_margins : modeTable.all (fun (a,m) => decide (orientedMargin a ((m : Rat)/(a : Rat)^2) ((m : Rat)/((a : Rat)+1)^2) > 1/10)) = true := by decide +kernel
set_option maxHeartbeats 0 in
theorem exterior_large_mode : orientedMargin 11 (400/121) (400/144) > 1/10 := by decide +kernel

#print axioms coeffDot_bound
#print axioms envelope_sound
#print axioms literal_33
#print axioms discriminant_33
#print axioms central_pole_ratio
#print axioms short_large
#print axioms tail_large
#print axioms mode_thresholds
#print axioms exterior_margins
#print axioms exterior_large_mode
end RepeatEnvelope16
