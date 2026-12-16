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

/-- The second-order jet of the monomial q^m at q = -1. -/
def monomialJet2 (m : Nat) : Jet2 :=
  let s : Int := (-1) ^ m
  ⟨s, (m : Int) * s, (m : Int) ^ 2 * s⟩

/-- The score polynomial's second-order Euler jet, represented by its
multiset of nonnegative integer exponents. -/
def scoreJet2 (scores : List Nat) : Jet2 :=
  scores.foldl
    (fun acc m =>
      let t := monomialJet2 m
      ⟨acc.value + t.value, acc.first + t.first, acc.second + t.second⟩)
    ⟨0, 0, 0⟩

def signedSecondMoment (scores : List Nat) : Int :=
  scores.foldl
    (fun acc m => acc + (m : Int) ^ 2 * (-1 : Int) ^ m) 0

theorem scoreJet2_second (scores : List Nat) :
    (scoreJet2 scores).second = signedSecondMoment scores := by
  induction scores with
  | nil => rfl
  | cons m ms ih =>
      simp [scoreJet2, signedSecondMoment, monomialJet2, ih]

/-- The second-order jet of [n]_q at q = -1, computed as a finite list sum. -/
def qIntegerJet2 (n : Nat) : Jet2 :=
  (List.range n).foldl
    (fun acc j =>
      let s : Int := (-1) ^ j
      ⟨acc.value + s,
       acc.first + (j : Int) * s,
       acc.second + (j : Int) ^ 2 * s⟩)
    ⟨0, 0, 0⟩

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
are represented by an arbitrary jet, after reordering the commutative
q-factorial factors. -/
def qFactorialJet2 (rest : Jet2) : Jet2 :=
  jetMul (jetMul (jetMul (qIntegerJet2 2) (qIntegerJet2 4))
    (qIntegerJet2 6)) rest

theorem qFactorialJet2_second_zero (rest : Jet2) :
    (qFactorialJet2 rest).second = 0 := by
  simp [qFactorialJet2, jetMul, qIntegerJet2_two_value,
    qIntegerJet2_four_value, qIntegerJet2_six_value]

/-- Any score multiset whose Euler jet agrees with the q-factorial's jet
must have zero signed second moment. -/
theorem mahonian_second_moment (scores : List Nat) (rest : Jet2)
    (h : scoreJet2 scores = qFactorialJet2 rest) :
    signedSecondMoment scores = 0 := by
  have h2 := congrArg Jet2.second h
  rw [scoreJet2_second] at h2
  rw [qFactorialJet2_second_zero] at h2
  exact h2
