import Std

namespace ProjectiveRank44

-- A list of projective directions, with one integer multiplicity per direction.
def outsideWeight (w : List Nat) (i : Nat) : Nat :=
  (w.take i).sum + (w.drop (i+1)).sum

theorem sum_split_at (w : List Nat) (i : Nat) (hi : i < w.length) :
    outsideWeight w i + w[i] = w.sum := by
  induction w generalizing i with
  | nil => simp at hi
  | cons a w ih =>
    cases i with
    | zero => simp [outsideWeight, Nat.add_comm]
    | succ i =>
      have h : i < w.length := by simpa using hi
      have h' := ih i h
      simp only [outsideWeight, List.take_succ_cons, List.drop_succ_cons,
        List.sum_cons, List.getElem_cons_succ] at *
      omega

-- Given a modulus and desired rank residue d, its exceptional block count
-- is the least nonnegative representative of -d.
def exceptional (m d : Nat) : Nat := (m - d % m) % m

theorem exceptional_cancel (m d : Nat) (hm : 0 < m) :
    (exceptional m d + d) % m = 0 := by
  have hd : d % m < m := Nat.mod_lt _ hm
  unfold exceptional
  rw [Nat.add_mod]
  rw [Nat.mod_mod]
  by_cases h : d % m = 0
  · simp [h]
  · have hlt : m - d % m < m := by omega
    rw [Nat.mod_eq_of_lt hlt]
    have he : m - d % m + d % m = m := by omega
    rw [he, Nat.mod_self]

-- If the universal blocks cancel the total exceptional multiplicity modulo m,
-- the rank residue at direction i is the prescribed one.
theorem isolated_direction (m d u B w : Nat) (hm : 0 < m)
    (hB : (u + B) % m = 0) (hw : w = exceptional m d)
    (hle : w ≤ B) :
    (u + (B - w)) % m = d % m := by
  have hc : (w + d) % m = 0 := hw ▸ exceptional_cancel m d hm
  have hsum : u + (B - w) + w = u + B := by omega
  have hr : ((u + (B - w)) % m + w % m) % m = 0 := by
    rw [← Nat.add_mod, hsum, hB]
  have hd : (w % m + d % m) % m = 0 := by
    rw [← Nat.add_mod, hc]
  have hb : (u + (B - w)) % m < m := Nat.mod_lt _ hm
  have hwlt : w % m < m := Nat.mod_lt _ hm
  have hdlt : d % m < m := Nat.mod_lt _ hm
  have haux : ∀ a b, a < m → b < m → (a+b)%m=0 → a+b=0 ∨ a+b=m := by
    intro a b ha hb hh
    have hs : a+b < 2*m := by omega
    have hdiv := Nat.mod_add_div (a+b) m
    have hq : (a+b)/m < 2 := (Nat.div_lt_iff_lt_mul hm).2 (by omega)
    have hq' : (a+b)/m = 0 ∨ (a+b)/m = 1 :=
      Nat.le_one_iff_eq_zero_or_eq_one.mp (Nat.le_of_lt_succ hq)
    rcases hq' with hq'|hq' <;> rw [hh,hq'] at hdiv <;> simp at hdiv <;> omega
  rcases haux _ _ hb hwlt hr with h1|h1 <;>
    rcases haux _ _ hwlt hdlt hd with h2|h2 <;> omega

-- Universal copies can always be chosen positive, including when m=1.
theorem positive_universal (m B : Nat) (hm : 0 < m) :
    0 < exceptional m B + m ∧ ((exceptional m B + m) + B) % m = 0 := by
  constructor
  · omega
  · rw [Nat.add_right_comm, Nat.add_mod]
    simp [exceptional_cancel m B hm]

-- Simultaneous construction, not one direction at a time.
def weights (m : Nat) (ds : List Nat) : List Nat := ds.map (exceptional m)

def universal (m : Nat) (ds : List Nat) : Nat := exceptional m (weights m ds).sum + m

theorem prescribe_all (m : Nat) (hm : 0 < m) (ds : List Nat)
    (i : Nat) (hi : i < ds.length) :
    (universal m ds + outsideWeight (weights m ds) i) % m = ds[i] % m := by
  have hw : i < (weights m ds).length := by simpa [weights] using hi
  have hs := sum_split_at (weights m ds) i hw
  have hg : (weights m ds)[i] = exceptional m ds[i] := by simp [weights]
  have hle : (weights m ds)[i] ≤ (weights m ds).sum := by omega
  have he : (weights m ds).sum - (weights m ds)[i] = outsideWeight (weights m ds) i := by omega
  rw [← he]
  exact isolated_direction m ds[i] (universal m ds) (weights m ds).sum
    (weights m ds)[i] hm (positive_universal m _ hm).2 hg hle

theorem universal_nonempty (m : Nat) (hm : 0 < m) (ds : List Nat) :
    0 < universal m ds := (positive_universal m _ hm).1

-- Add unused rank-class-zero points to achieve exactly the required census.
theorem pad_count (n : Nat) (cs : List Nat) (h : cs.sum ≤ n) :
    ((n - cs.sum) :: cs).sum = n := by simp; omega

-- Normalizing the finite projective rank average subtracts its value at r=0.
theorem offset_sum (cs : List (Int × Int)) :
    (cs.map fun z => z.1 * z.2).sum - (cs.map Prod.fst).sum =
      (cs.map fun z => z.1 * (z.2 - 1)).sum := by
  induction cs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, Int.mul_sub, Int.mul_one] at *
    omega

#print axioms sum_split_at
#print axioms exceptional_cancel
#print axioms isolated_direction
#print axioms positive_universal
#print axioms prescribe_all
#print axioms universal_nonempty
#print axioms pad_count
#print axioms offset_sum

end ProjectiveRank44
