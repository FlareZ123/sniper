import MinPlus76

/-! Exact conditioning of the *literal* nonnegative integer min-plus law,
    for arbitrary rational finite weighted laws. The test-function identity
    determines the whole conditional law, not just its zero or one atom.
    Separate scalar induction certifies the bounded-activity obstruction.
    The TV/ODE/weak-limit analysis is in the companion mathematical review. -/
namespace FiniteActivity68
open MinPlus76

def pos (x : Nat) : Rat := ind (0 < x)
def zer (x : Nat) : Rat := ind (x == 0)
def posAvg (mu : Law) (f : Nat → Rat) : Rat := avg mu (fun x => pos x * f x)
def mass (mu : Law) : Rat := avg mu pos
def posPair (mu : Law) (f : Nat → Nat → Rat) : Rat :=
  pairAvg mu mu (fun x y => pos x * pos y * f x y)

def condAvg (mu : Law) (f : Nat → Rat) : Rat := posAvg mu f / mass mu
def condPair (mu : Law) (f : Nat → Nat → Rat) : Rat := posPair mu f / (mass mu * mass mu)
def fullPositiveOutput (mu : Law) (p : Rat) (f : Nat → Rat) : Rat :=
  p * pairAvg mu mu (fun x y => pos (x+y) * f (x+y)) +
  (1-p) * pairAvg mu mu (fun x y => pos (min x y) * f (min x y))

theorem posPlusZero (x : Nat) : pos x + zer x = 1 := by
  cases x <;> simp [pos, zer, ind] <;> grind

theorem splitPositiveSum (x y : Nat) (f : Nat → Rat) :
    pos (x+y)*f (x+y) = pos x*pos y*f (x+y) +
      (pos x*f x)*zer y + zer x*(pos y*f y) := by
  cases x <;> cases y <;> simp [pos, zer, ind] <;> grind

theorem splitPositiveMin (x y : Nat) (f : Nat → Rat) :
    pos (min x y)*f (min x y) = pos x*pos y*f (min x y) := by
  cases x <;> cases y <;> simp [pos, zer, ind] <;> grind

theorem zeroMass (mu : Law) (h : total mu = 1) : avg mu zer = 1-mass mu := by
  have h1 := avg_add mu pos zer
  have h2 := avg_congr mu (fun x => pos x+zer x) (fun _ => 1) posPlusZero
  unfold mass
  unfold total at h
  grind

theorem positiveOutputDecomposition (mu : Law) (p : Rat) (f : Nat → Rat)
    (h : total mu = 1) :
    fullPositiveOutput mu p f =
      p*posPair mu (fun x y => f (x+y)) +
      (1-p)*posPair mu (fun x y => f (min x y)) +
      2*p*(1-mass mu)*posAvg mu f := by
  unfold fullPositiveOutput
  rw [pair_congr mu mu _ _ (fun x y => splitPositiveSum x y f)]
  rw [pair_add, pair_add, pair_product, pair_product]
  rw [pair_congr mu mu _ _ (fun x y => splitPositiveMin x y f)]
  rw [zeroMass mu h]
  unfold posPair posAvg
  grind

theorem posPairOne (mu : Law) : posPair mu (fun _ _ => 1) = mass mu * mass mu := by
  unfold posPair mass
  rw [pair_congr mu mu _ _ (fun x y => by grind : ∀ x y, pos x*pos y*1 = pos x*pos y)]
  exact pair_product mu mu pos pos

theorem posAvgOne (mu : Law) : posAvg mu (fun _ => 1) = mass mu := by
  unfold posAvg mass
  apply avg_congr
  intro x
  grind

theorem positiveOutputMass (mu : Law) (p : Rat) (h : total mu = 1) :
    fullPositiveOutput mu p (fun _ => 1) =
      mass mu - (1-2*p)*mass mu*(1-mass mu) := by
  rw [positiveOutputDecomposition mu p _ h, posPairOne, posAvgOne]
  grind

-- The actual conditioning denominator is positivity at the new layer.
def nextMass (r p : Rat) : Rat := r - (1-2*p)*r*(1-r)
def activity (r p : Rat) : Rat := r*r / nextMass r p

theorem nextMassDecomp (r p : Rat) : nextMass r p = r*r + 2*p*r*(1-r) := by
  unfold nextMass
  grind

theorem nextMassPositive (r p : Rat) (hr : 0 < r) (hr1 : r <= 1) (hp : 0 <= p) :
    0 < nextMass r p := by
  rw [nextMassDecomp]
  have h1 : 0 < r*r := Rat.mul_pos hr hr
  have h2 : 0 <= 2*p*r*(1-r) := by
    apply Rat.mul_nonneg
    · apply Rat.mul_nonneg
      · exact Rat.mul_nonneg (by grind) hp
      · grind
    · grind
  grind

theorem conditionalOutputLaw (mu : Law) (p : Rat) (f : Nat → Rat)
    (h : total mu = 1) (hr : 0 < mass mu) (hr1 : mass mu <= 1) (hp : 0 <= p) :
    fullPositiveOutput mu p f / fullPositiveOutput mu p (fun _ => 1) =
    (1-activity (mass mu) p)*condAvg mu f +
      activity (mass mu) p * (p*condPair mu (fun x y => f (x+y)) +
        (1-p)*condPair mu (fun x y => f (min x y))) := by
  rw [positiveOutputDecomposition mu p f h, positiveOutputMass mu p h]
  have hnext := nextMassPositive (mass mu) p hr hr1 hp
  have hrr : 0 < mass mu * mass mu := Rat.mul_pos hr hr
  change (p * posPair mu (fun x y => f (x+y)) +
      (1-p)*posPair mu (fun x y => f (min x y)) + 2*p*(1-mass mu)*posAvg mu f) /
      nextMass (mass mu) p = _
  unfold activity condAvg condPair
  have hx := nextMassDecomp (mass mu) p
  have hri := Rat.mul_inv_cancel (mass mu) (by grind)
  have hni := Rat.mul_inv_cancel (nextMass (mass mu) p) (by grind)
  have hrri := Rat.mul_inv_cancel (mass mu*mass mu) (by grind)
  have hu : 1-(mass mu*mass mu)/nextMass (mass mu) p =
      (2*p*mass mu*(1-mass mu))/nextMass (mass mu) p := by
    simp only [Rat.div_def]
    grind
  rw [hu]
  simp only [Rat.div_def]
  grind

-- With a fair binary operation, conditioning preserves the mass exactly,
-- and the binary activity is exactly the original positive mass.
theorem criticalNextMass (r : Rat) : nextMass r (1/2) = r := by
  unfold nextMass; grind

theorem criticalActivity (r : Rat) (hr : 0 < r) : activity r (1/2) = r := by
  unfold activity
  rw [criticalNextMass]
  grind

theorem activityBounds (r p : Rat) (hr : 0 < r) (hr1 : r <= 1) (hp : 0 <= p) :
    0 <= activity r p ∧ activity r p <= 1 := by
  have hn := nextMassPositive r p hr hr1 hp
  have hsq := Rat.mul_pos hr hr
  have hrest := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by grind : (0 : Rat) <= 2) hp) (by grind : 0 <= r)) (by grind : 0 <= 1-r)
  have h := nextMassDecomp r p
  unfold activity
  have hni : 0 < (nextMass r p)⁻¹ := Rat.inv_pos.mpr hn
  have hp0 : 0 <= r*r*(nextMass r p)⁻¹ := Rat.mul_nonneg (by grind) (by grind)
  have hle : r*r <= nextMass r p := by grind
  have hle2 := Rat.mul_le_mul_of_nonneg_right hle (by grind : 0 <= (nextMass r p)⁻¹)
  have hcancel := Rat.mul_inv_cancel (nextMass r p) (by grind)
  grind

-- Literal atom at 1 in the conditional binary law. Positivity on both
-- children is enforced in posPair; zero-valued original leaves are allowed.
def one (x : Nat) : Rat := ind (x == 1)

theorem posOne (x : Nat) : pos x * one x = one x := by
  cases x with
  | zero => simp [pos, one, ind] <;> grind
  | succ x => cases x <;> simp [pos, one, ind] <;> grind

theorem bothPositiveSumOne (x y : Nat) : pos x*pos y*one (x+y) = 0 := by
  cases x <;> cases y <;> simp [pos, one, ind] <;> grind

theorem bothPositiveMinOne (x y : Nat) :
    pos x*pos y*one (min x y) = one x*pos y + pos x*one y - one x*one y := by
  cases x with
  | zero => cases y with
    | zero => simp [pos, one, ind] <;> grind
    | succ y => cases y <;> simp [pos, one, ind] <;> grind
  | succ x => cases y with
    | zero => cases x <;> simp [pos, one, ind] <;> grind
    | succ y => cases x <;> cases y <;> simp [pos, one, ind] <;> grind

theorem posPairSumOne (mu : Law) : posPair mu (fun x y => one (x+y)) = 0 := by
  unfold posPair
  rw [pair_congr mu mu _ _ bothPositiveSumOne]
  have h := pair_product mu mu (fun _ => 0) (fun _ => 1)
  have h1 := pair_congr mu mu (fun _ _ => 0) (fun _ _ => (0 : Rat)*1) (fun _ _ => by grind)
  rw [h1,h]
  rw [avg_const]
  grind

theorem posPairMinOne (mu : Law) :
    posPair mu (fun x y => one (min x y)) = 2*mass mu*posAvg mu one - posAvg mu one*posAvg mu one := by
  unfold posPair
  rw [pair_congr mu mu _ _ bothPositiveMinOne, pair_sub, pair_add,
    pair_product, pair_product, pair_product]
  unfold posAvg mass
  rw [avg_congr mu _ _ posOne]
  grind

theorem conditionalLazyAtom (mu : Law) (R : Rat) (hr : 0 < mass mu) :
    (1-R)*condAvg mu one + R*(1/2*condPair mu (fun x y => one (x+y)) +
      1/2*condPair mu (fun x y => one (min x y))) =
      condAvg mu one - R*(condAvg mu one)*(condAvg mu one)/2 := by
  unfold condPair condAvg
  rw [posPairSumOne,posPairMinOne]
  have hri := Rat.mul_inv_cancel (mass mu) (by grind)
  have hrri := Rat.mul_inv_cancel (mass mu*mass mu) (by grind)
  have hrinv := Rat.inv_mul_rev (mass mu) (mass mu)
  simp only [Rat.div_def]
  rw [hrinv]
  grind

theorem conditionalCriticalAtom (mu : Law) (h : total mu = 1)
    (hr : 0 < mass mu) (hr1 : mass mu <= 1) :
    fullPositiveOutput mu (1/2) one / fullPositiveOutput mu (1/2) (fun _ => 1) =
      condAvg mu one - mass mu*(condAvg mu one)*(condAvg mu one)/2 := by
  rw [conditionalOutputLaw mu (1/2) one h hr hr1 (by grind)]
  rw [criticalActivity (mass mu) hr]
  have hc : (1:Rat)-1/2=1/2 := by grind
  rw [hc]
  exact conditionalLazyAtom mu (mass mu) hr

-- At criticality a unit positive leaf has mass at one obeying the exact
-- scalar recursion. This algebraic bound excludes a continuous Beta limit
-- on bounded activity, including arbitrary deterministic lazy schedules.
def atomStep (m R : Rat) : Rat := m-R*m*m/2

theorem atomStepPositive (m R : Rat) (hm : 0 < m) (hm1 : m <= 1)
    (hR : 0 <= R) (hR1 : R <= 1) : 0 < atomStep m R ∧ atomStep m R <= m := by
  have hm0 : 0 <= m := by grind
  have hmul := Rat.mul_nonneg hR hm0
  have hmul1 := Rat.mul_le_mul_of_nonneg_right hR1 hm0
  have hfactor : 1/2 <= 1-R*m/2 := by grind
  have hpos := Rat.mul_pos hm (by grind : 0 < 1-R*m/2)
  have hdecr := Rat.mul_nonneg hmul hm0
  unfold atomStep
  grind

theorem atomReciprocalIncrement (m R : Rat) (hm : 0 < m) (hm1 : m <= 1)
    (hR : 0 <= R) (hR1 : R <= 1) :
    1 / atomStep m R <= 1/m + R := by
  have hstep := (atomStepPositive m R hm hm1 hR hR1).1
  have hRm := Rat.mul_le_mul_of_nonneg_right hR1 (by grind : 0 <= m)
  have hf : 0 <= 1-R*m := by grind
  have hnum := Rat.mul_nonneg (Rat.mul_nonneg (Rat.mul_nonneg hR (by grind : 0 <= m)) (by grind : 0 <= m)) hf
  have hclear : m <= (1+R*m)*atomStep m R := by
    unfold atomStep
    grind
  have hc := Rat.mul_le_mul_of_nonneg_right hclear (show 0 <= m⁻¹ by grind [Rat.inv_pos])
  have hmi := Rat.mul_inv_cancel m (by grind)
  have hci : 1 <= (m⁻¹+R)*atomStep m R := by grind
  have hsi := Rat.mul_inv_cancel (atomStep m R) (by grind)
  apply Rat.le_of_mul_le_mul_right (c := atomStep m R) _ hstep
  grind

def atomIter (rs : List Rat) (m : Rat) : Rat := rs.foldl atomStep m

theorem atomIterBounds (rs : List Rat) (m : Rat) (hm : 0 < m) (hm1 : m <= 1)
    (h : ∀ R ∈ rs, 0 <= R ∧ R <= 1) :
    0 < atomIter rs m ∧ atomIter rs m <= 1 ∧
      1 / atomIter rs m <= 1/m + rs.sum := by
  induction rs generalizing m with
  | nil => simp [atomIter, hm, hm1] <;> grind
  | cons R rs ih =>
    have hR := h R (by simp)
    have ht : ∀ s ∈ rs, 0 <= s ∧ s <= 1 := fun s hs => h s (by simp [hs])
    have hs := atomStepPositive m R hm hm1 hR.1 hR.2
    have hb := ih (atomStep m R) hs.1 (by grind) ht
    have hi := atomReciprocalIncrement m R hm hm1 hR.1 hR.2
    simp only [atomIter, List.foldl_cons, List.sum_cons] at hb ⊢
    grind

theorem boundedActivityAtom (rs : List Rat) (h : ∀ R ∈ rs, 0 <= R ∧ R <= 1) :
    1 <= (1+rs.sum)*atomIter rs 1 := by
  have hb := atomIterBounds rs 1 (by grind) (by grind) h
  have hc := Rat.mul_le_mul_of_nonneg_right hb.2.2 (by grind : 0 <= atomIter rs 1)
  have hcancel := Rat.div_mul_cancel (a := 1) (b := atomIter rs 1) (by grind)
  grind

#print axioms positiveOutputDecomposition
#print axioms positiveOutputMass
#print axioms conditionalOutputLaw
#print axioms criticalActivity
#print axioms activityBounds
#print axioms conditionalLazyAtom
#print axioms conditionalCriticalAtom
#print axioms atomReciprocalIncrement
#print axioms atomIterBounds
#print axioms boundedActivityAtom
end FiniteActivity68
