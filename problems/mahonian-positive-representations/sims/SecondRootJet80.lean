import Std

/-- Value and first two Euler derivatives at q = -1. -/
structure Jet2 where
  value : Int
  first : Int
  second : Int
  deriving Repr, DecidableEq

/-- Product rule for D = q d/dq, through order two. -/
def jetMul (a b : Jet2) : Jet2 :=
  ⟨a.value * b.value,
   a.first * b.value + a.value * b.first,
   a.second * b.value + 2 * a.first * b.first + a.value * b.second⟩

/-- The second-order jet of [n]_q at q = -1. -/
def qIntegerJet2 (n : Nat) : Jet2 :=
  ⟨(Finset.range n).sum (fun j => (-1 : Int) ^ j),
   (Finset.range n).sum (fun j => (j : Int) * (-1 : Int) ^ j),
   (Finset.range n).sum (fun j => (j : Int) ^ 2 * (-1 : Int) ^ j)⟩

theorem qIntegerJet2_two_value : (qIntegerJet2 2).value = 0 := by
  decide

theorem qIntegerJet2_four_value : (qIntegerJet2 4).value = 0 := by
  decide

theorem qIntegerJet2_six_value : (qIntegerJet2 6).value = 0 := by
  decide

/-- Three zero-valued factors force the product's first two Euler jets to
vanish, including the second component used by the Mahonian obstruction. -/
theorem jetMul_three_zero_values (a b c : Jet2)
    (ha : a.value = 0) (hb : b.value = 0) (hc : c.value = 0) :
    (jetMul (jetMul a b) c).second = 0 := by
  simp [jetMul, ha, hb, hc]

/-- The q-factorial contains [2]_q, [4]_q and [6]_q. The remaining factors
are represented by an arbitrary jet. -/
def qFactorialJet2 (rest : Jet2) : Jet2 :=
  jetMul (jetMul (jetMul (qIntegerJet2 2) (qIntegerJet2 4))
    (qIntegerJet2 6)) rest

theorem qFactorialJet2_second_zero (rest : Jet2) :
    (qFactorialJet2 rest).second = 0 := by
  simp [qFactorialJet2, jetMul, qIntegerJet2_two_value,
    qIntegerJet2_four_value, qIntegerJet2_six_value]
