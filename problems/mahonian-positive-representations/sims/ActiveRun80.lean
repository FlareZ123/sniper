import Std

namespace ActiveRun80

-- The exact increasing-rank cost alphabet: length category 1/2, plus one
-- future closing event, plus the size lower bound of a frozen successor.
-- An extant successor has two comparison bits. An absent successor may
-- occur only on the last active run.
theorem alphabetNumerator :
    2 * 5^2 * 11^3 + 4 * 5^3 * 11^2 +
      4 * 5^4 * 11 + 2 * 5^5 = 160800 := by decide

theorem alphabetContraction : (160800 : Nat) < 11^5 := by decide

theorem absentNumerator : (5 : Nat)^2 * 11 + 5^3 = 400 := by decide

theorem envelopeConstant :
    3 * (1331 + 400) * 121 = 628353 /\
    628353 <= 2504 * 251 := by decide

-- Once the weights of the smaller words are scaled to the same
-- denominator, this is the inductive positive majorant inequality.
theorem weightedInduction (m a b c d : Nat)
    (ha : a <= 33275*m) (hb : b <= 15125*m)
    (hc : c <= 6875*m) (hd : d <= 3125*m) :
    2*a + 4*b + 4*c + 2*d <= 160800*m := by omega

-- 132/231 (penultimate, final, successor's minimum), and 213/312
-- (final, successor's first, successor's second), exhaust the two
-- mixed triples at a genuine descending run boundary.
theorem leftTriple (p x y : Nat) (hpx : p < x) (hyx : y < x)
    (hpy : Not (p = y)) : (p < y /\ y < x) \/ (y < p /\ p < x) := by omega

theorem rightTriple (x y z : Nat) (hyx : y < x) (hyz : y < z)
    (hxz : Not (x = z)) : (y < x /\ x < z) \/ (y < z /\ z < x) := by omega

-- Crossing-pair weights are obtained by partitioning ascending and
-- descending pairs into below, above, crossing and one incident pair.
theorem pairRecombination
    (ab aa ac db da dc na nd b u l v ea ed : Int)
    (ha : na = b + u + ea) (hd : nd = l + v + ed) :
    ab*b + aa*u + ac*ea + db*l + da*v + dc*ed =
    ac*na + dc*nd + (ab-ac)*b + (aa-ac)*u + (db-dc)*l + (da-dc)*v := by
  subst na; subst nd
  simp only [Int.mul_add, Int.sub_eq_add_neg, Int.add_mul, Int.neg_mul]
  omega

#print axioms alphabetNumerator
#print axioms alphabetContraction
#print axioms absentNumerator
#print axioms envelopeConstant
#print axioms weightedInduction
#print axioms leftTriple
#print axioms rightTriple
#print axioms pairRecombination
end ActiveRun80
