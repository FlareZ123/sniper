import Std

abbrev Signature := Fin 64

def has (s : Signature) (i : Nat) : Bool := s.val.testBit i
-- A,B,C,D,E,F have indices 0,...,5.
def valid (s : Signature) : Bool :=
  (has s 0 || has s 1 || has s 2) && !(has s 3 && !(has s 1 || has s 2 || has s 4 || has s 5))
def rigidEven (s : Signature) : Bool := s.val == 1
def rigidOdd (s : Signature) : Bool := !(has s 0 || has s 2 || has s 3)
def flexible (s : Signature) : Bool := !(rigidEven s || rigidOdd s)
def forcedMono (s : Signature) : Bool := !(has s 0 || has s 1 || has s 4)
def dDependent (s : Signature) : Bool := flexible s && !(has s 0 || has s 2)

def allowed (s : Signature) (G H : Fin 3 → Bool) (i j k : Fin 3) : Bool :=
  (has s 0 && G j && G k) ||
  (has s 1 && G i) ||
  (has s 2 && ((G j && H j) || (G k && H k))) ||
  (has s 3 && H j && H k) ||
  (has s 4 && G i && (G j || G k)) ||
  (has s 5 && G i && (H j || H k))

def Ggood (i : Fin 3) : Bool := i != 2
def Hideal (h : Bool) (i : Fin 3) : Bool := i != 2 || h
def Hone (h1 h2 : Bool) (i : Fin 3) : Bool := if i == 0 then true else if i == 1 then h1 else h2

theorem ideal_flexible : ∀ (s : Signature) (h : Bool),
  valid s = true → flexible s = true →
  allowed s Ggood (Hideal h) 0 1 2 = true ∧
  allowed s Ggood (Hideal h) 1 0 2 = true ∧
  allowed s Ggood (Hideal h) 2 0 1 = true := by decide
theorem one_good_flexible : ∀ (s : Signature) (h1 h2 : Bool),
  valid s = true → flexible s = true → dDependent s = false →
  allowed s Ggood (Hone h1 h2) 1 0 2 = true ∧
  allowed s Ggood (Hone h1 h2) 2 0 1 = true := by decide
theorem dDependent_odd : ∀ (s : Signature) (h1 h2 : Bool),
  valid s = true → dDependent s = true →
  forcedMono s = false ∧
  allowed s Ggood (Hone h1 h2) 0 1 2 = true ∧
  allowed s Ggood (Hone h1 h2) 1 0 2 = true := by decide
theorem forced_mono_flexible : ∀ s : Signature,
  valid s = true → forcedMono s = true → flexible s = true ∧ has s 2 = true := by decide
theorem rigid_odd_exact : ∀ (s : Signature) (h1 h2 : Bool),
  valid s = true → rigidOdd s = true →
  has s 1 = true ∧ allowed s Ggood (Hone h1 h2) 2 0 1 = false ∧
  allowed s Ggood (Hone h1 h2) 0 1 2 = true ∧ allowed s Ggood (Hone h1 h2) 1 0 2 = true := by decide

#print axioms ideal_flexible
#print axioms one_good_flexible
#print axioms dDependent_odd
#print axioms forced_mono_flexible
#print axioms rigid_odd_exact
