import Std

namespace ExcursionOrbit51

/-- Carry after scanning a slot of multiplicity c. -/
def carry (u c : Nat) : Nat := u+c-1
def occupied (u c : Nat) : Nat := if 0 < u+c then 1 else 0

def carryOut : Nat → List Nat → Nat
  | u, [] => u
  | u, c::cs => carryOut (carry u c) cs

def occCount : Nat → List Nat → Nat
  | _, [] => 0
  | u, c::cs => occupied u c + occCount (carry u c) cs

theorem oneSlotConservation (u c : Nat) :
    u+c = occupied u c + carry u c := by
  unfold occupied carry
  split <;> omega

theorem scanConservation (u : Nat) (cs : List Nat) :
    u+cs.sum = occCount u cs + carryOut u cs := by
  induction cs generalizing u with
  | nil => simp [occCount,carryOut]
  | cons c cs ih =>
    simp only [List.sum_cons, occCount, carryOut]
    have h := ih (carry u c)
    have h' := oneSlotConservation u c
    omega

theorem primitivePair :
    occupied 0 2 = 1 ∧ occupied (carry 0 2) 0 = 1 ∧
      carry (carry 0 2) 0 = 0 := by decide

/-- Exact stopped-urn bound: g+2(q-1) is the maximal numerator
    before q selected gaps; the denominator uses q-1 previous hits. -/
theorem stoppedUrnBound (m k ell a q g : Nat)
    (ha : 1 ≤ a) (hq : 1 ≤ q) (hl : ell+a ≤ k)
    (hg : g+ell+a = k+1)
    (hqlo : ell+a ≤ 2*q) (hqhi : 2*q ≤ ell+a+1)
    (hm : 6*k+1 ≤ 2*m) :
    5*(g+2*(q-1)) ≤ 2*(m-ell)+1+2*(q-1) := by omega

theorem prefixParameters (n m k : Nat)
    (hm : 2*n ≤ 5*m) (hk : 8*(k+1) ≤ n) :
    6*k+1 ≤ 2*m := by omega

/-- The state 'pending' is carry one born from a red upward step at zero.
    Only an immediately following downward step pays the mark weight. -/
inductive State where
  | ord : Nat → State
  | pending : State
  deriving DecidableEq

def step (p r a e : Rat) (f : State → Rat) : State → Rat
  | .ord 0 => a*f (.ord 0)+(p-r)*f (.ord 1)+r*f .pending
  | .ord (c+1) => a*f (.ord c)+p*f (.ord (c+2))
  | .pending => e*a*f (.ord 0)+p*f (.ord 2)

def it (p r a e : Rat) : Nat → (State → Rat) → State → Rat
  | 0, f => f
  | n+1, f => step p r a e (it p r a e n f)

theorem stepMono (p r a e : Rat) (hp : 0 ≤ p) (hr : 0 ≤ r)
    (hra : r ≤ p) (ha : 0 ≤ a) (he : 0 ≤ e)
    (f g : State → Rat) (h : ∀ s, f s ≤ g s) (s : State) :
    step p r a e f s ≤ step p r a e g s := by
  cases s with
  | pending =>
    simp only [step]
    have h1 := Rat.mul_le_mul_of_nonneg_left (h (.ord 0)) (Rat.mul_nonneg he ha)
    have h2 := Rat.mul_le_mul_of_nonneg_left (h (.ord 2)) hp
    grind
  | ord c =>
    cases c with
    | zero =>
      simp only [step]
      have hn : 0 ≤ p-r := by grind
      have h1 := Rat.mul_le_mul_of_nonneg_left (h (.ord 0)) ha
      have h2 := Rat.mul_le_mul_of_nonneg_left (h (.ord 1)) hn
      have h3 := Rat.mul_le_mul_of_nonneg_left (h .pending) hr
      grind
    | succ c =>
      simp only [step]
      have h1 := Rat.mul_le_mul_of_nonneg_left (h (.ord c)) ha
      have h2 := Rat.mul_le_mul_of_nonneg_left (h (.ord (c+2))) hp
      grind

theorem stepScale (p r a e t : Rat) (f : State → Rat) (s : State) :
    step p r a e (fun x => t*f x) s = t*step p r a e f s := by
  cases s with
  | pending => simp only [step]; grind
  | ord c => cases c <;> simp only [step] <;> grind

theorem itMono (p r a e : Rat) (hp : 0 ≤ p) (hr : 0 ≤ r)
    (hra : r ≤ p) (ha : 0 ≤ a) (he : 0 ≤ e)
    (f g : State → Rat) (h : ∀ s, f s ≤ g s) (n : Nat) (s : State) :
    it p r a e n f s ≤ it p r a e n g s := by
  induction n generalizing s with
  | zero => exact h s
  | succ n ih =>
    simp only [it]
    exact stepMono p r a e hp hr hra ha he _ _ ih s

theorem itScale (p r a e t : Rat) (f : State → Rat) (n : Nat) (s : State) :
    it p r a e n (fun x => t*f x) s = t*it p r a e n f s := by
  induction n generalizing s with
  | zero => rfl
  | succ n ih =>
    simp only [it]
    have hf : it p r a e n (fun x => t*f x) = fun x => t*it p r a e n f x :=
      funext ih
    rw [hf,stepScale]

theorem subEigenIterate (p r a e lam : Rat) (hp : 0 ≤ p) (hr : 0 ≤ r)
    (hra : r ≤ p) (ha : 0 ≤ a) (he : 0 ≤ e) (hl : 0 ≤ lam)
    (f : State → Rat) (hf : ∀ s, step p r a e f s ≤ lam*f s)
    (n : Nat) (s : State) : it p r a e n f s ≤ lam^n*f s := by
  induction n generalizing s with
  | zero => simp [it]
  | succ n ih =>
    simp only [it]
    have h1 := stepMono p r a e hp hr hra ha he _ _ ih s
    have h2 := Rat.mul_le_mul_of_nonneg_left (hf s) (Rat.pow_nonneg (n:=n) hl)
    rw [stepScale] at h1
    rw [Rat.pow_succ]
    grind

theorem weightedBound (p r a e lam C : Rat) (hp : 0 ≤ p) (hr : 0 ≤ r)
    (hra : r ≤ p) (ha : 0 ≤ a) (he : 0 ≤ e) (hl : 0 ≤ lam)
    (hc : 0 ≤ C) (f : State → Rat)
    (hf : ∀ s, step p r a e f s ≤ lam*f s)
    (hmin : ∀ s, 1 ≤ C*f s) (n : Nat) (s : State) :
    it p r a e n (fun _ => 1) s ≤ C*lam^n*f s := by
  have h1 := itMono p r a e hp hr hra ha he _ _ hmin n s
  rw [itScale] at h1
  have h2 := Rat.mul_le_mul_of_nonneg_left (subEigenIterate p r a e lam hp hr hra ha he hl f hf n s) hc
  grind

/-- Algebraic zero row. w is 1/u and linv is 1/lam.
    The hypothesis 1-w ≤ delta is precisely gamma ≤ 1. -/
theorem zeroRow (p r a e u w v lam linv delta : Rat)
    (ha : 0 ≤ a) (hd : delta = (1-e)*r) (hd0 : 0 ≤ delta)
    (hv : v = u-(1-e)*a*linv) (hl : lam = p*u+a*w)
    (hli : lam*linv = 1) (hli0 : 0 ≤ linv) (hl1 : lam ≤ 1)
    (hw : 1-w ≤ delta) :
    a+(p-r)*u+r*v ≤ lam := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hl1 hli0
  have h2 : (1 : Rat) ≤ linv := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_left h2 hd0
  have h4 : 1-w ≤ delta*linv := by grind
  have h5 := Rat.mul_le_mul_of_nonneg_left h4 ha
  have h6 : a+(p-r)*u+r*v = a+p*u-a*(delta*linv) := by grind
  have h7 : a*(1-w) = a-a*w := by grind
  grind

def weight (u v : Rat) : State → Rat
  | .ord c => u^c
  | .pending => v

theorem positiveRow (p r a e u w v lam : Rat) (huw : u*w=1)
    (hl : lam=p*u+a*w) (c : Nat) :
    step p r a e (weight u v) (.ord (c+1)) = lam*weight u v (.ord (c+1)) := by
  simp only [step,weight,Rat.pow_succ]
  grind

theorem pendingRow (p r a e u v lam : Rat) (hv : lam*v=p*u*u+e*a) :
    step p r a e (weight u v) .pending = lam*weight u v .pending := by
  simp only [step,weight,Rat.pow_succ,Rat.pow_zero,Rat.mul_one]
  grind

theorem explicitSubEigen (p r a e u w v lam linv delta : Rat)
    (ha : 0 ≤ a) (hd : delta = (1-e)*r) (hd0 : 0 ≤ delta)
    (hv : v = u-(1-e)*a*linv) (hl : lam = p*u+a*w)
    (hli : lam*linv = 1) (hli0 : 0 ≤ linv) (hl1 : lam ≤ 1)
    (hw : 1-w ≤ delta) (huw : u*w=1) :
    ∀ s, step p r a e (weight u v) s ≤ lam*weight u v s := by
  intro s
  cases s with
  | pending =>
    have h : lam*v=p*u*u+e*a := by grind
    rw [pendingRow p r a e u v lam h]
    exact Rat.le_refl
  | ord c =>
    cases c with
    | zero =>
      simp only [step,weight,Rat.pow_zero,Rat.pow_one,Rat.mul_one]
      exact zeroRow p r a e u w v lam linv delta ha hd hd0 hv hl hli hli0 hl1 hw
    | succ c =>
      rw [positiveRow p r a e u w v lam huw hl c]
      exact Rat.le_refl

#print axioms scanConservation
#print axioms primitivePair
#print axioms stoppedUrnBound
#print axioms prefixParameters
#print axioms stepMono
#print axioms stepScale
#print axioms itMono
#print axioms itScale
#print axioms subEigenIterate
#print axioms weightedBound
#print axioms zeroRow
#print axioms positiveRow
#print axioms pendingRow
#print axioms explicitSubEigen
end ExcursionOrbit51
