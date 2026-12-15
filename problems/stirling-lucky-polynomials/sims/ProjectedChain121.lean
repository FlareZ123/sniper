import Std
namespace ProjectedChain121
theorem wholeGroupRemoved (L c s j v : Nat)
    (hc : c = 2*j) (hj : j <= s) (_hL : c <= L)
    (h : v <= L-2*s) :
    v <= (L-c)-2*(s-j) := by omega
theorem groupSurvives (m u v t : Nat)
    (hu : v+1 <= u) (ha : u <= m+1)
    (ht : 2*t <= m+1-u) : v <= m-2*t := by omega
theorem baseGroupSurvives (m v t : Nat)
    (hv : 1 <= v) (ha : v <= m+1)
    (ht : 2*t <= m+1-v) : v-1 <= m-2*t := by omega
theorem hiddenCopiesBound (n h e v : Nat)
    (hh : h+e <= n) (hv : v <= n-h-e+1) : e+v <= n-h+1 := by omega
def R1num (m : Nat) := 5*m*m+9*m+2
def R1den (m : Nat) := (m+1)*(m+4)
def R0num (m : Nat) := 2*m*(m+1)
def R0den (m : Nat) := R1num m
def gainOK (m g d : Nat) : Prop :=
  g*10*R1den m <= d*3*R1num m ∧
  g*10*R1den m <= d*7*R1num m ∧
  g*3*R0den m <= d*10*R0num m
instance (m g d : Nat) : Decidable (gainOK m g d) := by unfold gainOK; infer_instance
theorem seed16Gain : gainOK 16 1258 1000 := by decide
theorem seed18Gain : gainOK 18 1278 1000 := by decide
theorem seed20Gain : gainOK 20 1283 1000 := by decide
theorem seed22Gain : gainOK 22 1287 1000 := by decide
-- Coverage logic, assuming the analytic extension and finite certificates.
theorem coverage (P : Nat → Nat → Prop)
    (inherit : ∀ M S : Nat, (∀ s : Nat, S <= s → P M s) →
        ∀ s : Nat, S+1 <= s → P (M+2) s)
    (p16 : ∀ s : Nat, 5 <= s → P 16 s)
    (p18 : ∀ s : Nat, 3 <= s → s <= 5 → P 18 s)
    (p20 : ∀ s : Nat, 1 <= s → s <= 3 → P 20 s)
    (p22 : ∀ s : Nat, s <= 1 → P 22 s) : ∀ s : Nat, P 22 s := by
  have h18 : ∀ s : Nat, 3 <= s → P 18 s := by
    intro s hs
    by_cases h : s <= 5
    · exact p18 s hs h
    · exact inherit 16 5 p16 s (by omega)
  have h20 : ∀ s : Nat, 1 <= s → P 20 s := by
    intro s hs
    by_cases h : s <= 3
    · exact p20 s hs h
    · exact inherit 18 3 h18 s (by omega)
  intro s
  by_cases h : s <= 1
  · exact p22 s h
  · exact inherit 20 1 h20 s (by omega)
#print axioms wholeGroupRemoved
#print axioms groupSurvives
#print axioms baseGroupSurvives
#print axioms hiddenCopiesBound
#print axioms seed16Gain
#print axioms seed18Gain
#print axioms seed20Gain
#print axioms seed22Gain
#print axioms coverage
end ProjectedChain121
