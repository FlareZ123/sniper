import Std
namespace TwoGapPrivate14

def has (m i : Nat) : Bool := m.testBit i

def foreignCount (m : Nat) : Nat :=
  ([2,3,4,5] : List Nat).countP (fun i => has m i)

def allowedUnion (m : Nat) : Bool :=
  !(has m 0 && has m 1 && (foreignCount m >= 2))

def size (m : Nat) : Nat :=
  ([0,1,2,3,4,5] : List Nat).countP (fun i => has m i)

-- Relabel the two J-primes as 0 and 1 and two distinct foreign ones as 2 and 3.
-- If shared pairs join those foreign vertices to J, their endpoints in J agree.
theorem pairEndpoints : ∀ a b : Fin 2,
    allowedUnion ((2^a.val + 4) ||| (2^b.val + 8)) = true → a = b := by decide

-- Shared {0,2} and {0,3} force every 1-unit mask to be the singleton {1},
-- provided {0,1} cannot be contained and both pair unions obey the foreign-pair gate.
theorem singletonForced : ∀ m : Fin 64,
    has m.val 1 = true → has m.val 0 = false →
    allowedUnion (m.val ||| 5) = true → allowedUnion (m.val ||| 9) = true →
    m.val = 2 := by decide

-- A singleton {1} and a mask of size at most three cannot cover complement {0}.
theorem noComplement : ∀ m : Fin 64, size m.val ≤ 3 →
    ((m.val ||| 2) &&& 62) ≠ 62 := by decide

-- Cover with two private triples and a further nonempty private set is impossible.
theorem twoPrivateTriples (a b c : Nat) (ha : 3 ≤ a) (hb : 3 ≤ b)
    (hc : 1 ≤ c) : ¬ a+b+c ≤ 6 := by omega

-- At least two of three nonempty disjoint private sets cannot be singleton J
-- when there is only one possible singleton prime.
theorem privatePacking (a b c : Nat) (_ha : 1 ≤ a) (_hb : 1 ≤ b) (hc : 1 ≤ c)
    (hs : a+b+c ≤ 6) (hlarge : 3 ≤ a) (hnonsingleton : 2 ≤ b) :
    a=3 ∧ b=2 ∧ c=1 := by omega

-- If r divides A-C and C-B, it divides A-B.
theorem addGap (r a b c : Int) (h1 : r ∣ a-c) (h2 : r ∣ c-b) : r ∣ a-b := by
  obtain ⟨x,hx⟩ := h1
  obtain ⟨y,hy⟩ := h2
  refine ⟨x+y, ?_⟩
  rw [Int.mul_add]
  omega

#print axioms pairEndpoints
#print axioms singletonForced
#print axioms noComplement
#print axioms twoPrivateTriples
#print axioms privatePacking
#print axioms addGap
end TwoGapPrivate14
