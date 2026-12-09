import Std

namespace CapRates3

-- A finite nonnegative weighted sum with a common bound on the weights.
-- This is the algebra behind the one-outgoing-germ contraction.
theorem weightedBound (q : Nat) (xs : List (Nat × Nat))
    (h : ∀ p ∈ xs, p.1 ≤ q) :
    (xs.map (fun p => p.1 * p.2)).sum ≤ q * (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    have hp : p.1 ≤ q := h p (List.mem_cons_self ..)
    have ht : ∀ a ∈ xs, a.1 ≤ q := fun a ha => h a (List.mem_cons_of_mem _ ha)
    have hmul := Nat.mul_le_mul_right p.2 hp
    have hi := ih ht
    simp only [List.map_cons, List.sum_cons, Nat.mul_add]
    omega

theorem contractionZero (d q s : Nat) (hq : q < d) (hs : d*s ≤ q*s) : s = 0 := by
  by_cases hz : s = 0
  · exact hz
  · have hpos : 0 < s := by omega
    have hlt : q*s < d*s := Nat.mul_lt_mul_of_pos_right hq hpos
    omega

-- Block bootstrap in fixed rational units. Starting with A≤2m and
-- V≤D m, loss ≤m/10 and a mixing remainder ≤m/4 restore A≤2m'.
theorem supBootstrap (m m' a : Nat) (hm : 9*m ≤ 10*m')
    (ha : 4*a ≤ 5*m) : a ≤ 2*m' := by omega

theorem variationBootstrap (m m' v d b : Nat)
    (hm : 9*m ≤ 10*m') (hd : 4*b + 2 ≤ d)
    (hv : 4*v ≤ (8*b+1)*m) : v ≤ d*m' := by
  have h1 : (8*b+1)*m ≤ (2*d)*m := Nat.mul_le_mul_right _ (by omega)
  have h2 : (d*m)*9 ≤ (d*m')*10 := by
    have h := Nat.mul_le_mul_left d hm
    simpa [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h
  have he : (2*d)*m = 2*(d*m) := by simp [Nat.mul_assoc]
  omega

-- A regularized clipped loss has no support if the cap exceeds the
-- continuation; below it, loss is exactly continuation minus cap.
theorem lossZero (c z : Nat) (h : z ≤ c) : z - min c z = 0 := by omega

theorem lossPositive (c z : Nat) (h : c ≤ z) : z - min c z = z-c := by omega

#print axioms weightedBound
#print axioms contractionZero
#print axioms supBootstrap
#print axioms variationBootstrap
#print axioms lossZero
#print axioms lossPositive
end CapRates3
