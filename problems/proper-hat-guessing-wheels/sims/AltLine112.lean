import Std

namespace AltLine112

-- A mask records which rim sites guess the alternating word correctly.
def sites : List Nat := List.range 6
def triple (i : Nat) : Nat := 2^((i+5)%6) + 2^i + 2^((i+1)%6)
def card (m : Nat) : Nat := (sites.filter fun j => m.testBit j).length
def sensitive (m i : Nat) : Bool := (m &&& triple i) == m
def endpointHit (m i : Nat) : Bool := m.testBit ((i+5)%6) || m.testBit ((i+1)%6)
def baseline (m : Nat) : Nat := (sites.map fun i => if sensitive m i then 3 - (if endpointHit m i then 1 else 0) else 0).sum

def correction (m : Nat) : Nat := baseline m + 7 * card m - (14 + (if m == 0 then 4 else 0))

theorem mask_bound : ∀ m : Fin 64, 14 + (if m.val == 0 then 4 else 0) ≤ baseline m.val + 7 * card m.val := by decide

theorem two_hit_corrections : ∀ m : Fin 64, card m.val = 2 →
    correction m.val = (if (sites.any fun i => m.val == 2^i + 2^((i+1)%6)) then 4 else
      if (sites.any fun i => m.val == 2^i + 2^((i+2)%6)) then 2 else 0) := by decide

theorem correction_zero_characterization : ∀ m : Fin 64, correction m.val = 0 ↔
    card m.val ≤ 1 ∨ (sites.any fun i => m.val == 2^i + 2^((i+3)%6)) = true := by decide

-- Each selected line contains 6 choices in a fixed hub world; the two
-- off-diagonal endpoint hit sets have size at most 1+excess, and their
-- possible diagonal hits are the same alternating value.
theorem half_bound (l p q d c u v : Nat) (_hd : d ≤ 1) (hc : c ≤ 1)
    (hp : p ≤ 1+u) (hq : q ≤ 1+v) (hunion : 6 ≤ l+p+q+d+c) :
    3 ≤ l+d+u+v := by omega

-- Sum the mask bounds. The exact number of diagonal hits equals the
-- number of alternating (hub,word) incidences.
theorem aggregate_masks (ms : List (Fin 64)) :
    14 * ms.length + 4 * (ms.filter fun m => m.val == 0).length + (ms.map fun m => correction m.val).sum =
    (ms.map fun m => baseline m.val).sum + 7 * (ms.map fun m => card m.val).sum := by
  induction ms with
  | nil => simp
  | cons m ms ih =>
    have hb := mask_bound m
    have hc : baseline m.val + 7*card m.val = 14+(if m.val == 0 then 4 else 0)+correction m.val := by
      unfold correction
      omega
    by_cases hz : m.val == 0 <;> simp [hz] at hc ⊢ <;> omega

-- Global line occupancy, with an alternating loss contributing to all
-- six perturbed lines. Nonwinning strategies also satisfy the failure bound
-- with E counting extra incidences over capacity.
theorem global_bound (D Z C B L E : Nat)
    (hbase : B = 2352 + 4*Z + C)
    (hlower : B ≤ L+D) (hupper : L ≤ 2016+6*Z+E) :
    336+C ≤ D+2*Z+E := by omega

theorem winning_bound (D Z C : Nat) (hz : Z ≤ 56)
    (h : 336+C ≤ D+2*Z) : 224+C ≤ D := by omega

theorem threshold_equality (Z C : Nat) (hz : Z ≤ 56)
    (h : 336+C ≤ 224+2*Z) : Z = 56 ∧ C = 0 := by omega

#print axioms mask_bound
#print axioms two_hit_corrections
#print axioms correction_zero_characterization
#print axioms half_bound
#print axioms aggregate_masks
#print axioms global_bound
#print axioms winning_bound
#print axioms threshold_equality
end AltLine112
