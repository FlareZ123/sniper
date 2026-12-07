import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 1000000

namespace UniformSlack29

-- In a fixed singleton stratum, repeated letters are encoded by nonnegative
-- residue tokens above their least repeated baseline. The next two lemmas
-- certify concentration under arbitrary coordinate-context unit transfers.
theorem drain {D : Type} (F : List Nat -> D)
    (move : forall a b : Nat, forall p q : List Nat,
      F (a :: p ++ (b+1) :: q) = F ((a+1) :: p ++ b :: q))
    (a b : Nat) (p q : List Nat) :
    F (a :: p ++ b :: q) = F ((a+b) :: p ++ 0 :: q) := by
  induction b generalizing a with
  | zero => simp
  | succ b ih =>
    rw [move a b p q, ih (a+1)]
    have h : a + 1 + b = a + (b+1) := by omega
    rw [h]

theorem concentrate {D : Type} (F : List Nat -> D)
    (move : forall a b : Nat, forall p q : List Nat,
      F (a :: p ++ (b+1) :: q) = F ((a+1) :: p ++ b :: q))
    (a : Nat) (p xs : List Nat) :
    F (a :: p ++ xs) = F ((a+xs.sum) :: p ++ List.replicate xs.length 0) := by
  induction xs generalizing a p with
  | nil => simp
  | cons x xs ih =>
    rw [drain F move a x p xs]
    have h := ih (a+x) (p ++ [0])
    simpa [List.sum_cons, Nat.add_assoc, List.replicate_succ] using h

theorem fixedStratum {D : Type} (F : List Nat -> D)
    (move : forall a b : Nat, forall p q : List Nat,
      F (a :: p ++ (b+1) :: q) = F ((a+1) :: p ++ b :: q))
    (a c : Nat) (xs ys : List Nat) (hlen : xs.length = ys.length)
    (hsum : a + xs.sum = c + ys.sum) :
    F (a :: xs) = F (c :: ys) := by
  have h1 := concentrate F move a [] xs
  have h2 := concentrate F move c [] ys
  simp at h1 h2
  rw [h1,h2,hlen,hsum]

-- Grouped swap in the Z2 comparison: source masses b+1 and 2,
-- target masses both b+1. Both repeated labels remain repeated.
theorem groupedTransfer (b A C : Nat) (hb : b >= 2)
    (ha : A >= b+1) (hc : C >= 2) :
    A - (b+1) + 2 = A - (b-1) /\
    C - 2 + (b+1) = C + (b-1) /\
    A - (b-1) >= 2 /\ C + (b-1) >= 2 := by omega

-- Every donor above the least repeated residue baseline is large enough.
theorem tokenDonor (b r z : Nat) (hb : b >= 2) (hr : 1 <= r)
    (hru : r <= b-1) (hz : z >= 1) :
    (if r = 1 then b else r) + (b-1)*z >= b+1 := by
  have hp : (b-1)*1 <= (b-1)*z := Nat.mul_le_mul_left _ hz
  by_cases h : r = 1 <;> simp [h] <;> omega

-- Raising the residue-one repeated baseline by one token rules out
-- precisely the source count b that could become a target singleton.
theorem raisedBaseline (b r z : Nat) (hb : b >= 2)
    (hr : r >= 1) (hru : r <= b-1) :
    (if r = 1 then 2*b-1 else r) + (b-1)*z >= 2 /\
    (if r = 1 then 2*b-1 else r) + (b-1)*z != b := by
  by_cases h : r = 1
  · simp [h]; omega
  · simp [h]
    constructor
    · omega
    · by_cases hz : z = 0
      · simp [hz]; omega
      · have hz1 : z >= 1 := by omega
        have hp : (b-1)*1 <= (b-1)*z := Nat.mul_le_mul_left _ hz1
        omega

-- The high-high bypass only needs this product coefficient inequality.
theorem highCoefficient (b : Nat) (hb : b >= 3) :
    2*(2*b-1) <= (b+2)*(b-1) := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hb
  simp only [Nat.add_mul, Nat.mul_add]
  omega

-- n=(b+1)t+1 at Z2. Its token stock suffices to give every repeated
-- residue-one letter count >=2b-1, without separately reserving k units.
theorem raisedStock (b k t : Nat) (hb : b >= 2) (hk : k >= 2)
    (ht : t >= (b-1)*(k-1)+2) :
    (b+1)*t+1 >= (2*b-1)*k := by
  have h1 : (b+1)*((b-1)*(k-1)+2) <= (b+1)*t := Nat.mul_le_mul_left _ ht
  have hc : 2*b-1 <= (b+1)*(b-1) := by
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hb
    simp only [Nat.add_mul, Nat.mul_add]
    omega
  have h2 := Nat.mul_le_mul_right (k-1) hc
  have h3 : (b+1)*((b-1)*(k-1)+2) = ((b+1)*(b-1))*(k-1)+2*b+2 := by
    rw [Nat.mul_add, Nat.mul_assoc]
    omega
  have h4 : (2*b-1)*k = (2*b-1)*(k-1)+(2*b-1) := by
    have h : k = (k-1)+1 := by omega
    calc
      _ = (2*b-1)*((k-1)+1) := congrArg (fun x => (2*b-1)*x) h
      _ = _ := by rw [Nat.mul_add, Nat.mul_one]
  omega

-- Lower-merged case: two reserved ordinary classes, then the merged slot;
-- enough units remain for the exact all-size b-quota lemma.
theorem residualBudget (b k m j : Nat) (hb : b >= 2) (hk : k >= 2)
    (hm : m >= (b-1)*(k-1)+3) :
    m-3+j >= (b-1)*(k-1) := by omega

-- At Z2, t-2 source units survive the grouped swap reservations.
theorem zeroStockBudget (b k t : Nat) (ht : t >= (b-1)*(k-1)+2) :
    t-2 >= (b-1)*(k-1) := by omega

-- Improved large-multiplicity cutoff automatically meets the low merged
-- n>=bk+b+2 and order-covering m>=2(k-1) conditions for b>=3.
theorem largeCutoff (b k t m : Nat) (hb : b >= 3) (hk : k >= 2)
    (ht : t >= (b-1)*(k-1)+2) (hm : m >= t+1) :
    m >= (b-1)*(k-1)+3 /\ m >= 2*(k-1) /\
    b*t+m >= b*k+b+2 := by
  have h2 : 2*(k-1) <= (b-1)*(k-1) := Nat.mul_le_mul_right _ (by omega)
  have htk : t >= k+1 := by omega
  have hp : b*(k+1) <= b*t := Nat.mul_le_mul_left _ htk
  rw [Nat.mul_add,Nat.mul_one] at hp
  omega

#print axioms drain
#print axioms concentrate
#print axioms fixedStratum
#print axioms groupedTransfer
#print axioms tokenDonor
#print axioms raisedBaseline
#print axioms highCoefficient
#print axioms raisedStock
#print axioms residualBudget
#print axioms zeroStockBudget
#print axioms largeCutoff

end UniformSlack29
