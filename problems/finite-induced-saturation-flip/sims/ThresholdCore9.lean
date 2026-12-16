import Std

namespace ThresholdCore9

-- A Boolean quadratic form q_A(x)=sum_{i<j} A_ij x_i x_j.
def q (n : Nat) (adj : Fin n → Fin n → Bool) (x : Fin n → Bool) : Bool :=
  (List.finRange n).foldl (fun s i =>
    (List.finRange n).foldl (fun t j =>
      xor t (decide (i.val < j.val) && adj i j && x i && x j)) s) false

def mul (n : Nat) (adj : Fin n → Fin n → Bool) (x : Fin n → Bool) (i : Fin n) : Bool :=
  (List.finRange n).foldl (fun s j => xor s (adj i j && x j)) false

def parity (n : Nat) (x : Fin n → Bool) : Bool :=
  (List.finRange n).foldl (fun s i => xor s (x i)) false

def inRad (n : Nat) (adj : Fin n → Fin n → Bool) (x : Fin n → Bool) : Bool :=
  (List.finRange n).all (fun i => !(mul n adj x i))

def p4 (i j : Fin 4) : Bool := decide (i.val+1=j.val ∨ j.val+1=i.val)
def p3iso (i j : Fin 4) : Bool := p4 i j && !(decide (i.val=0) || decide (j.val=0))
def c4 (i j : Fin 4) : Bool := p4 i j || decide ((i.val=0 ∧ j.val=3) ∨ (i.val=3 ∧ j.val=0))

def addUniversal (n : Nat) (adj : Fin n → Fin n → Bool) (i j : Fin (n+1)) : Bool :=
  if hi : i.val<n then
    if hj : j.val<n then adj ⟨i.val,hi⟩ ⟨j.val,hj⟩ else true
  else if j.val<n then true else false

-- Enumerate every vector; theorem states exactly the kernel sizes and parities.
def vec (n : Nat) (m : Nat) (i : Fin n) : Bool := m.testBit i.val

def kernelMasks (n : Nat) (adj : Fin n → Fin n → Bool) : List Nat :=
  (List.range (2^n)).filter (fun m => inRad n adj (vec n m))

theorem coreKernels :
  kernelMasks 4 p4 = [0] ∧
  kernelMasks 4 p3iso = [0,1,10,11] ∧
  kernelMasks 4 c4 = [0,5,10,15] := by decide

theorem augmentedKernels :
  kernelMasks 5 (addUniversal 4 p4) = [0,22] ∧
  kernelMasks 5 (addUniversal 4 p3iso) = [0,10] ∧
  (kernelMasks 5 (addUniversal 4 c4)).length = 8 := by decide

theorem specialRadical :
  q 5 (addUniversal 4 p4) (vec 5 22) = true ∧
  parity 5 (vec 5 22) = true ∧
  q 5 (addUniversal 4 p3iso) (vec 5 10) = false := by decide

-- State invariant: e says the all-ones linear functional is nonzero on
-- the alternating radical. Graph-level proof of the rank update is analytic.
structure State where
  rank : Nat
  oddRad : Bool
  deriving DecidableEq, Repr

def step (s : State) (bit : Bool) : State :=
  if bit then
    if s.oddRad then ⟨s.rank+2,false⟩ else ⟨s.rank,true⟩
  else ⟨s.rank,true⟩

def run (s : State) (w : List Bool) : State := w.foldl step s

def bump (s : State) : State := ⟨s.rank+2,s.oddRad⟩

theorem bumpStep (s : State) (bit : Bool) : step (bump s) bit = bump (step s bit) := by
  cases s with
  | mk r e => cases bit <;> cases e <;> simp [step,bump] <;> omega

theorem bumpRun (s : State) (w : List Bool) : run (bump s) w = bump (run s w) := by
  induction w generalizing s with
  | nil => rfl
  | cons h t ih => simpa [run,List.foldl_cons,bumpStep] using ih (step s h)

theorem leadingZeroGap (w : List Bool) :
  run ⟨4,false⟩ (false::w) = bump (run ⟨2,true⟩ (false::w)) ∧
  run ⟨4,false⟩ (false::w) = bump (run ⟨2,false⟩ (false::w)) := by
  constructor <;> simpa [run,step,bump] using bumpRun ⟨2,true⟩ w

-- Even universal prefix before the first zero increases each of the
-- three core ranks by exactly 2*k, independently of initial parity.
theorem twoUniversal (s : State) :
  run s [true,true] = bump s := by
  cases s with
  | mk r e => cases e <;> simp [run,step,bump]

theorem evenUniversal (s : State) (k : Nat) :
  run s (List.replicate (2*k) true) = ⟨s.rank+2*k,s.oddRad⟩ := by
  induction k generalizing s with
  | zero => simp [run]
  | succ k ih =>
      rw [show 2 * (k + 1) = Nat.succ (Nat.succ (2*k)) by omega]
      simp only [List.replicate_succ]
      change run (run s [true,true]) (List.replicate (2*k) true) = _
      rw [twoUniversal,ih]
      cases s <;> simp [bump] <;> omega

end ThresholdCore9
#print axioms ThresholdCore9.coreKernels
#print axioms ThresholdCore9.augmentedKernels
#print axioms ThresholdCore9.specialRadical
#print axioms ThresholdCore9.bumpRun
#print axioms ThresholdCore9.leadingZeroGap
#print axioms ThresholdCore9.evenUniversal
