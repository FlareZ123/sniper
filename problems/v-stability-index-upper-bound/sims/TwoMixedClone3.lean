import Std

namespace TwoMixedClone3

/-- Weighted zero-sum-free block count: the larger weight wins on an axis. -/
theorem weightedBlockBound (P Q i j g : Nat) (hg : 0 < g)
    (hij : i + j < g) (hPQ : Q ≤ P) : P*i + Q*j ≤ P*(g-1) := by
  have h1 : Q*j ≤ P*j := Nat.mul_le_mul_right j hPQ
  have h2 : i+j ≤ g-1 := by omega
  calc
    P*i + Q*j ≤ P*i + P*j := Nat.add_le_add_left h1 _
    _ = P*(i+j) := (Nat.mul_add _ _ _).symm
    _ ≤ P*(g-1) := Nat.mul_le_mul_left P h2

/-- The weighted axis is attained (separate group-theoretic zero-sum proof). -/
theorem weightedAxis (P Q g : Nat) : P*(g-1) + Q*0 = P*(g-1) := by simp

/-- For a fixed number of reserved pure factors, the remaining capacities
    of two cloned exclusive coordinates accept any count up to their sum. -/
theorem splitCount (b c z : Nat) (h : z ≤ b+c) :
    ∃ s t : Nat, s ≤ b ∧ t ≤ c ∧ s+t=z := by
  refine ⟨min b z, z-min b z, ?_, ?_, ?_⟩ <;> omega

/-- Any integer pure-factor count below the aggregate quotient can be split. -/
theorem splitPure (qb qc p : Nat) (h : p ≤ qb+qc) :
    ∃ pb pc : Nat, pb ≤ qb ∧ pc ≤ qc ∧ pb+pc=p := splitCount qb qc p h

/-- Exact aggregate constraint on the remaining capacity, in linear form. -/
theorem reserveCapacity (a qb qc rb rc pb pc z : Int)
    (_hp : pb+pc ≤ qb+qc)
    (h : z ≤ a*(qb+qc-(pb+pc))+rb+rc) :
    z ≤ (a*qb+rb-a*pb)+(a*qc+rc-a*pc) := by
  simp [Int.mul_add, Int.mul_sub] at h
  omega

/-- Signed ceiling division. -/
def cdiv (x a : Int) : Int := -((-x)/a)

def cap (z C a lo : Int) : Int := max lo (cdiv (z-C) a)

theorem cdivPeriod (x a m : Int) (ha : a ≠ 0) :
    cdiv (x+a*m) a = cdiv x a+m := by
  unfold cdiv
  have hh : -(x+a*m) = -x+(-m)*a := by
    rw [Int.neg_add, Int.mul_comm a m, ← Int.neg_mul]
  rw [hh, Int.add_mul_ediv_right _ _ ha]
  omega

theorem capPeriod (z C a lo m : Int) (ha : a ≠ 0) (hm : 0 ≤ m)
    (h : lo ≤ cdiv (z-C) a) : cap (z+a*m) C a lo = cap z C a lo + m := by
  unfold cap
  have he : z+a*m-C = (z-C)+a*m := by omega
  rw [he, cdivPeriod _ _ _ ha, Int.max_eq_right h, Int.max_eq_right (by omega : lo ≤ cdiv (z-C) a+m)]

/-- Generic signed ceiling comparison for positive divisor. -/
theorem leCdiv (x a b : Int) (ha : 0 < a) :
    b ≤ cdiv x a ↔ a*(b-1) < x := by
  unfold cdiv
  have h1 : b ≤ -((-x)/a) ↔ (-x)/a < 1-b := by omega
  rw [h1, Int.ediv_lt_iff_lt_mul ha]
  rw [Int.mul_sub, Int.mul_one, Int.mul_comm (1-b) a]
  simp [Int.mul_sub]
  omega

theorem capPeriodOrdinary (Cmax C a m : Int) (ha : 2 ≤ a) (hm : 0 ≤ m)
    (hC : C ≤ Cmax-1) :
    cap (Cmax-a+a*m) C a 0 = cap (Cmax-a) C a 0+m := by
  apply capPeriod _ _ _ _ _ (by omega) hm
  rw [leCdiv _ _ _ (by omega)]
  simp
  omega

theorem capPeriodNoncarry (Cmax C a m : Int) (ha : 2 ≤ a) (hm : 0 ≤ m)
    (hC : C ≤ Cmax-2) :
    cap (Cmax-a+a*m) (C+1) a 0 = cap (Cmax-a) (C+1) a 0+m := by
  apply capPeriodOrdinary Cmax (C+1) a m ha hm (by omega)

theorem capPeriodCarry (Cmax C a m : Int) (ha : 2 ≤ a) (hm : 0 ≤ m)
    (hC : C ≤ Cmax) :
    cap (Cmax-a+a*m) (C+1) a (-1) = cap (Cmax-a) (C+1) a (-1)+m := by
  apply capPeriod _ _ _ _ _ (by omega) hm
  rw [leCdiv _ _ _ (by omega)]
  have he : a*((-1 : Int)-1) = -a-a := by
    change a * (-2) = -a-a
    rw [show (-2 : Int) = -1 + -1 by decide, Int.mul_add]
    simp
    omega
  rw [he]
  omega

/-- Saturation of the aggregate envelope at the hypothetical last power. -/
theorem envelopeSaturation (Q S gamma Z R k : Int)
    (hQ : Q ≤ S) (hS : S ≤ Z-gamma) (hZ : Z ≤ R)
    (hk : k=Q+gamma+1) (hLast : k=R+1) :
    Q=S ∧ S=Z-gamma ∧ Z=R := by omega

/-- If just one augmentation reaches the last count and its cap loses one,
    an earlier count in that row has no larger cap (analytic monotonicity). -/
theorem earlierSharedArgument (z R w r : Int) (hz : z < R) (hw : 1 ≤ w) :
    z*w-r ≤ R*w-r-1 := by
  have h : (z+1)*w ≤ R*w := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
  rw [Int.add_mul, Int.one_mul] at h
  omega

/-- Ceiling drop by one is exactly the residue carry, expressed as equality. -/
theorem cdivDrop (x d : Int) (hd : 0 < d)
    (h : cdiv (x-1) d = cdiv x d-1) :
    d*cdiv x d = x+d-1 := by
  let b := cdiv x d
  have hu : d*(b-1) < x := (leCdiv x d b hd).mp (by omega)
  have hl : ¬ (b ≤ cdiv (x-1) d) := by omega
  have hle : x-1 ≤ d*(b-1) := by
    have := mt (leCdiv (x-1) d b hd).mpr hl
    omega
  rw [Int.mul_sub, Int.mul_one] at hu hle
  dsimp [b] at hu hle
  omega

/-- When all exclusive residues are maximal, equality of aggregate quotient
    with period-quotient minus one means the total exclusive count is R. -/
theorem fullExclusiveBudget (a m Cmax : Int) :
    a*(m-1)+Cmax = a*m+Cmax-a := by
  rw [Int.mul_sub, Int.mul_one]
  omega

/-- If a common row is saturated at R*w+d-1, all R+1 mixed factors fit. -/
theorem nextMixedFits (R w d : Int) (hw : w ≤ d-1) :
    (R+1)*w ≤ R*w+d-1 := by rw [Int.add_mul, Int.one_mul]; omega

end TwoMixedClone3

#print axioms TwoMixedClone3.weightedBlockBound
#print axioms TwoMixedClone3.weightedAxis
#print axioms TwoMixedClone3.splitCount
#print axioms TwoMixedClone3.splitPure
#print axioms TwoMixedClone3.reserveCapacity
#print axioms TwoMixedClone3.cdivPeriod
#print axioms TwoMixedClone3.capPeriod
#print axioms TwoMixedClone3.leCdiv
#print axioms TwoMixedClone3.capPeriodOrdinary
#print axioms TwoMixedClone3.capPeriodNoncarry
#print axioms TwoMixedClone3.capPeriodCarry
#print axioms TwoMixedClone3.envelopeSaturation
#print axioms TwoMixedClone3.earlierSharedArgument
#print axioms TwoMixedClone3.cdivDrop
#print axioms TwoMixedClone3.fullExclusiveBudget
#print axioms TwoMixedClone3.nextMixedFits
