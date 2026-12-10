import Std
set_option warningAsError true

namespace OddUnitSlopes108

variable {R : Type} [Mul R]

/-- The good-step identity follows from a CRT-compatible two-unit
    decomposition, using only periodicity and consistency of pair products. -/
theorem goodStep (m : Nat) (U : Nat -> Prop) (T : Nat -> R)
    (hperiod : forall x y, x % m = y % m -> T x = T y)
    (hpair : forall a b, U a -> U b -> T (a+b) = T a * T b)
    (hassoc : forall a b c : R, (a*b)*c = a*(b*c))
    (hcomm : forall a b : R, a*b = b*a)
    (x u b c : Nat) (hu : U u) (hb : U b) (hc : U c)
    (hbu : U (b+u)) (hbc : (b+c) % m = x % m) :
    T (x+u) = T x * T u := by
  have heq : ((b+u)+c) % m = (x+u) % m := by
    rw [show (b+u)+c = (b+c)+u by omega]
    rw [Nat.add_mod (b+c) u m, Nat.add_mod x u m, hbc]
  calc
    T (x+u) = T ((b+u)+c) := (hperiod _ _ heq).symm
    _ = T (b+u) * T c := hpair _ _ hbu hc
    _ = (T b * T u) * T c := by rw [hpair _ _ hb hu]
    _ = (T b * T c) * T u := by rw [hassoc, hcomm (T u) (T c), <- hassoc]
    _ = T (b+c) * T u := by rw [hpair _ _ hb hc]
    _ = T x * T u := by rw [hperiod _ _ hbc]

/-- The sole obstruction in the odd-modulus CRT good-step argument occurs
    at 3. Doubling a unit and using two good steps repairs it. -/
theorem exceptionalThree (U : Nat -> Prop) (T : Nat -> R)
    (hpair : forall a b, U a -> U b -> T (a+b) = T a * T b)
    (hassoc : forall a b c : R, (a*b)*c = a*(b*c))
    (hcancel : forall a b c : R, a*c = b*c -> a=b)
    (hgood : forall x u, U u -> x % 3 ≠ u % 3 -> T (x+u) = T x * T u)
    (hdouble : forall u, U u -> U (u+u))
    (hthree : forall u, U u -> u % 3 ≠ 0)
    (x u : Nat) (hu : U u) : T (x+u) = T x * T u := by
  by_cases hx : x % 3 = u % 3
  · have h1 : x % 3 ≠ (u+u) % 3 := by
      have hn := hthree u hu
      omega
    have h2 : (x+u) % 3 ≠ u % 3 := by
      have hn := hthree u hu
      omega
    have hA := hgood x (u+u) (hdouble u hu) h1
    have hB := hgood (x+u) u hu h2
    rw [hpair u u hu hu, <- hassoc] at hA
    have heq : (x+u)+u = x+(u+u) := by omega
    rw [heq] at hB
    exact hcancel _ _ _ (hB.symm.trans hA)
  · exact hgood x u hu hx

/-- Once every residue is represented by two units, the good-step identity
    for every unit implies multiplicativity on the whole cyclic group. -/
theorem pairCoverCharacter (m : Nat) (U : Nat -> Prop) (T : Nat -> R)
    (hperiod : forall x y, x % m = y % m -> T x = T y)
    (hcover : forall y, Exists fun b => Exists fun c => U b /\ U c /\ (b+c) % m = y % m)
    (hstep : forall x u, U u -> T (x+u) = T x * T u)
    (hassoc : forall a b c : R, (a*b)*c = a*(b*c)) :
    forall x y, T (x+y) = T x * T y := by
  intro x y
  obtain ⟨b,c,hb,hc,hbc⟩ := hcover y
  have heq : (x+(b+c)) % m = (x+y) % m := by
    rw [Nat.add_mod x (b+c) m, Nat.add_mod x y m, hbc]
  calc
    T (x+y) = T (x+(b+c)) := (hperiod _ _ heq).symm
    _ = T ((x+b)+c) := by rw [Nat.add_assoc]
    _ = T (x+b) * T c := hstep _ _ hc
    _ = (T x * T b) * T c := by rw [hstep _ _ hb]
    _ = T x * (T b * T c) := hassoc _ _ _
    _ = T x * T (b+c) := by rw [hstep _ _ hc]
    _ = T x * T y := by rw [hperiod _ _ hbc]

/-- Arithmetic bound after the first full Fourier block propagates. -/
theorem cyclicOddBound (s k r d : Nat) (hk : k <= 2*s) (hr : r <= 2)
    (hd : d <= k+r) : d <= 2*s+2 := by omega

end OddUnitSlopes108

#print axioms OddUnitSlopes108.goodStep
#print axioms OddUnitSlopes108.exceptionalThree
#print axioms OddUnitSlopes108.pairCoverCharacter
#print axioms OddUnitSlopes108.cyclicOddBound
