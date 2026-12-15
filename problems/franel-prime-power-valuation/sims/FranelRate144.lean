import Std

namespace FranelRate144

def sumN : Nat → (Nat → Int) → Int
  | 0, _ => 0
  | n+1, f => sumN n f + f n

theorem sumN_congr {f g : Nat → Int} (n : Nat)
    (h : ∀ i, i < n → f i = g i) : sumN n f = sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumN, sumN, ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sumN_add (n : Nat) (f g : Nat → Int) :
    sumN n (fun i => f i + g i) = sumN n f + sumN n g := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN, ih]; omega

theorem sumN_mul (n : Nat) (f : Nat → Int) (a : Int) :
    sumN n (fun i => a * f i) = a * sumN n f := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp [sumN, ih, Int.mul_add]

theorem sumN_const (n : Nat) (a : Int) : sumN n (fun _ => a) = (n : Int) * a := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp [sumN, ih, Int.add_mul]

theorem dvd_sumN (n : Nat) (f : Nat → Int) (a : Int)
    (h : ∀ i, i < n → a ∣ f i) : a ∣ sumN n f := by
  induction n with
  | zero => exact Int.dvd_zero a
  | succ n ih => exact Int.dvd_add (ih (fun i hi => h i (by omega))) (h n (by omega))

theorem sumN_diff (n : Nat) (f g : Nat → Int) :
    sumN n (fun i => f i - g i) = sumN n f - sumN n g := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN, ih]; omega

theorem dvd_sumN_diff (n : Nat) (f g : Nat → Int) (a : Int)
    (h : ∀ i, i < n → a ∣ f i - g i) : a ∣ sumN n f - sumN n g := by
  rw [← sumN_diff]; exact dvd_sumN n _ a h

theorem sumN_append (a b : Nat) (f : Nat → Int) :
    sumN (a+b) f = sumN a f + sumN b (fun i => f (a+i)) := by
  induction b with
  | zero => simp [sumN]
  | succ b ih => rw [Nat.add_succ, sumN, ih, sumN]; omega

theorem sumN_blocks (p n : Nat) (f : Nat → Int) :
    sumN (p*n) f = sumN p (fun a => sumN n (fun b => f (a*n+b))) := by
  induction p with
  | zero => simp [sumN]
  | succ p ih => rw [Nat.succ_mul, sumN_append, ih, sumN]

-- A polynomial over the p-local integers has this shift property after clearing
-- a common denominator coprime to p. We axiomatize only the elementary
-- shift congruence, not the block-sum conclusion.
def ShiftCong (p : Nat) (P : Nat → Int) : Prop :=
  ∀ a t d : Nat, (p : Int)^d ∣ P (a+t*p^d) - P a

theorem blockSumDiv (p : Nat) (P : Nat → Int) (hP : ShiftCong p P)
    (d a : Nat) : (p : Int)^d ∣ sumN (p^(d+1)) (fun k => P (a+k)) := by
  induction d with
  | zero => simp
  | succ d ih =>
    let n := p^(d+1)
    let f := fun t => sumN n (fun k => P (a+t*n+k))
    let g := fun _ : Nat => sumN n (fun k => P (a+k))
    have hdiff : (p : Int)^(d+1) ∣ sumN p f - sumN p g := by
      apply dvd_sumN_diff
      intro t ht
      apply dvd_sumN_diff
      intro k hk
      have H := hP (a+k) t (d+1)
      simpa [f, g, n, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using H
    have hg : (p : Int)^(d+1) ∣ sumN p g := by
      rw [show sumN p g = (p : Int) * sumN n (fun k => P (a+k)) from sumN_const _ _]
      obtain ⟨x, hx⟩ := ih
      exact ⟨x, by simp [n, hx, Int.pow_succ, Int.mul_comm, Int.mul_left_comm]⟩
    have hfg := Int.dvd_add hdiff hg
    rw [Int.sub_add_cancel] at hfg
    rw [Nat.pow_succ, Nat.mul_comm, sumN_blocks]
    simpa [f, n, Nat.add_assoc] using hfg

-- A single prefix increment of level j, already constant on blocks of depth d.
-- Its contribution to the whole moment is divisible by p^(m+j+d-1),
-- provided the blocks are nonempty and j>=1. For d=0 we keep p^(m+j).
theorem weightedBlocks (p m j d blocks : Nat) (E P : Nat → Int)
    (hP : ShiftCong p P) :
    (p : Int)^(m+j+(d-1)) ∣
      sumN blocks (fun a => sumN (p^d) (fun b =>
        ((p : Int)^(m+j)*E a) * P (a*p^d+b))) := by
  apply dvd_sumN
  intro a ha
  rw [sumN_mul]
  cases d with
  | zero =>
    change (p : Int)^(m+j) ∣ _
    exact ⟨E a * sumN (p^0) (fun b => P (a*p^0+b)), by simp [Int.mul_assoc]⟩
  | succ d =>
    obtain ⟨x, hx⟩ := blockSumDiv p P hP d (a*p^(d+1))
    rw [Nat.succ_sub_one, hx]
    exact ⟨E a*x, by simp [Int.pow_add, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]⟩

theorem pow_dvd_of_le (p : Int) {i j : Nat} (h : i ≤ j) : p^i ∣ p^j := by
  exact ⟨p^(j-i), by rw [← Int.pow_add, Nat.add_sub_of_le h]⟩

-- Taylor property: all integer polynomials satisfy it with their formal
-- derivative. The first-level base sum is the only residue-field input.
def TaylorCong (p : Nat) (P P' : Nat → Int) : Prop :=
  ∀ a t d : Nat, 1 ≤ d → (p : Int)^(2*d) ∣
    P (a+t*p^d) - (P a + (t : Int)*(p : Int)^d*P' a)

theorem blockSumStrong (p : Nat) (P P' : Nat → Int)
    (hTaylor : TaylorCong p P P')
    (hBase : ∀ a, (p : Int) ∣ sumN p (fun k => P (a+k)))
    (hIndex : (p : Int) ∣ sumN p (fun t => (t : Int)))
    (d a : Nat) : (p : Int)^d ∣ sumN (p^d) (fun k => P (a+k)) := by
  induction d with
  | zero => simp
  | succ d ih =>
    cases d with
    | zero => simpa [Int.pow_succ] using hBase a
    | succ d =>
      let n := p^(d+1)
      let f := fun t => sumN n (fun k => P (a+t*n+k))
      let g := fun (t : Nat) => sumN n (fun k => P (a+k) + (t : Int)*(p : Int)^(d+1)*P' (a+k))
      have hdiff : (p : Int)^(d+2) ∣ sumN p f - sumN p g := by
        apply dvd_sumN_diff
        intro t ht
        apply dvd_sumN_diff
        intro k hk
        have H := hTaylor (a+k) t (d+1) (by omega)
        have H' := Int.dvd_trans (pow_dvd_of_le (p : Int) (show d+2 ≤ 2*(d+1) by omega)) H
        simpa [f, g, n, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using H'
      have gsum : sumN p g = (p : Int)*sumN n (fun k => P (a+k)) +
          ((p : Int)^(d+1)*sumN n (fun k => P' (a+k))) * sumN p (fun t => (t : Int)) := by
        have h1 : g = fun (t : Nat) => sumN n (fun k => P (a+k)) +
          ((p : Int)^(d+1)*sumN n (fun k => P' (a+k))) * (t : Int) := by
          funext t
          simp only [g, sumN_add, sumN_mul]
          grind
        rw [h1, sumN_add, sumN_const, sumN_mul]
      have hg : (p : Int)^(d+2) ∣ sumN p g := by
        rw [gsum]
        apply Int.dvd_add
        · obtain ⟨x, hx⟩ := ih
          exact ⟨x, by simp [n, hx, Int.pow_succ, Int.mul_comm, Int.mul_left_comm]⟩
        · obtain ⟨x, hx⟩ := hIndex
          exact ⟨x*sumN n (fun k => P' (a+k)), by simp [hx, Int.pow_succ, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]⟩
      have hfg := Int.dvd_add hdiff hg
      rw [Int.sub_add_cancel] at hfg
      rw [Nat.pow_succ, Nat.mul_comm, sumN_blocks]
      simpa [f, n, Nat.add_assoc] using hfg

theorem weightedBlocksStrong (p m j d blocks : Nat) (E P P' : Nat → Int)
    (hTaylor : TaylorCong p P P')
    (hBase : ∀ a, (p : Int) ∣ sumN p (fun k => P (a+k)))
    (hIndex : (p : Int) ∣ sumN p (fun t => (t : Int))) :
    (p : Int)^(m+j+d) ∣
      sumN blocks (fun a => sumN (p^d) (fun b =>
        ((p : Int)^(m+j)*E a) * P (a*p^d+b))) := by
  apply dvd_sumN
  intro a ha
  rw [sumN_mul]
  obtain ⟨x, hx⟩ := blockSumStrong p P P' hTaylor hBase hIndex d (a*p^d)
  rw [hx]
  exact ⟨E a*x, by simp [Int.pow_add, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm]⟩

-- All-level weighted prefix sum, formulated directly in terms of prefix
-- increments E_j. The sum in j starts at level 1; each block count times
-- its length equals p^r. This is the exact sum obtained by telescoping D.
def prefixMoment (p m r : Nat) (E : Nat → Nat → Int) (P : Nat → Int) : Int :=
  sumN r (fun i =>
    sumN (p^(i+1)) (fun a => sumN (p^(r-(i+1))) (fun b =>
      ((p : Int)^(m+(i+1))*E (i+1) a)*P (a*p^(r-(i+1))+b))))

theorem prefixMomentDiv (p m r : Nat) (E : Nat → Nat → Int) (P : Nat → Int)
    (hP : ShiftCong p P) : (p : Int)^(m+(r-1)) ∣ prefixMoment p m r E P := by
  unfold prefixMoment
  apply dvd_sumN
  intro i hi
  have H := weightedBlocks p m (i+1) (r-(i+1)) (p^(i+1)) (E (i+1)) P hP
  exact Int.dvd_trans (pow_dvd_of_le (p : Int) (by omega)) H

theorem prefixMomentDivStrong (p m r : Nat) (E : Nat → Nat → Int) (P P' : Nat → Int)
    (hTaylor : TaylorCong p P P')
    (hBase : ∀ a, (p : Int) ∣ sumN p (fun k => P (a+k)))
    (hIndex : (p : Int) ∣ sumN p (fun t => (t : Int))) :
    (p : Int)^(m+r) ∣ prefixMoment p m r E P := by
  unfold prefixMoment
  apply dvd_sumN
  intro i hi
  have H := weightedBlocksStrong p m (i+1) (r-(i+1)) (p^(i+1)) (E (i+1)) P P' hTaylor hBase hIndex
  exact Int.dvd_trans (pow_dvd_of_le (p : Int) (by omega)) H

theorem sumN_swap (n m : Nat) (f : Nat → Nat → Int) :
    sumN n (fun i => sumN m (f i)) = sumN m (fun j => sumN n (fun i => f i j)) := by
  induction n with
  | zero =>
    have H := sumN_const m (0 : Int)
    simpa [sumN] using H.symm
  | succ n ih =>
    rw [sumN, ih]
    symm
    exact sumN_add m _ _

def prefixValue (p m r : Nat) (E : Nat → Nat → Int) (s : Nat) : Int :=
  sumN r (fun i => ((p : Int)^(m+(i+1))) * E (i+1) (s / p^(r-(i+1))))

theorem prefixMoment_eq (p m r : Nat) (E : Nat → Nat → Int) (P : Nat → Int)
    (hp : 0 < p) :
    prefixMoment p m r E P = sumN (p^r) (fun s => prefixValue p m r E s * P s) := by
  unfold prefixMoment prefixValue
  have H : sumN (p^r) (fun s =>
      (sumN r (fun i => (p : Int)^(m+(i+1)) * E (i+1) (s / p^(r-(i+1))))) * P s) =
      sumN (p^r) (fun s => sumN r (fun i =>
        ((p : Int)^(m+(i+1)) * E (i+1) (s / p^(r-(i+1)))) * P s)) := by
    apply sumN_congr
    intro s hs
    rw [Int.mul_comm _ (P s), ← sumN_mul]
    apply sumN_congr
    intro i hi
    exact Int.mul_comm _ _
  rw [H, sumN_swap]
  apply sumN_congr
  intro i hi
  have Hr : p^r = p^(i+1)*p^(r-(i+1)) := by
    rw [← Nat.pow_add, Nat.add_sub_of_le (show i+1 ≤ r by omega)]
  rw [Hr, sumN_blocks]
  apply sumN_congr
  intro a ha
  apply sumN_congr
  intro b hb
  have Hd : (a*p^(r-(i+1))+b) / p^(r-(i+1)) = a := by
    rw [Nat.mul_comm a, Nat.mul_add_div (Nat.pow_pos hp), Nat.div_eq_of_lt hb, Nat.add_zero]
  rw [Hd]

theorem prefixValueSucc (p m r : Nat) (E : Nat → Nat → Int) (s : Nat) :
    prefixValue p m (r+1) E s = prefixValue p m r E (s/p) +
      (p : Int)^(m+(r+1))*E (r+1) s := by
  unfold prefixValue
  rw [sumN]
  have H : sumN r (fun i => (p : Int)^(m+(i+1))*E (i+1) (s / p^(r+1-(i+1)))) =
      sumN r (fun i => (p : Int)^(m+(i+1))*E (i+1) ((s/p) / p^(r-(i+1)))) := by
    apply sumN_congr
    intro i hi
    rw [Nat.div_div_eq_div_mul, Nat.mul_comm p, ← Nat.pow_succ,
      show r+1-(i+1) = r-(i+1)+1 by omega]
  rw [H, Nat.sub_self, Nat.pow_zero, Nat.div_one]

def increments (p m : Nat) (D : Nat → Nat → Int) (j s : Nat) : Int :=
  (D j s - D (j-1) (s/p)) / (p : Int)^(m+j)

theorem prefixValueOfD (p m r : Nat) (D : Nat → Nat → Int) (hp : 0 < p)
    (hzero : D 0 0 = 0)
    (hstep : ∀ j s, s < p^(j+1) →
      (p : Int)^(m+(j+1)) ∣ D (j+1) s - D j (s/p))
    (s : Nat) (hs : s < p^r) : prefixValue p m r (increments p m D) s = D r s := by
  induction r generalizing s with
  | zero =>
    have H : s=0 := by simpa using hs
    simp [prefixValue, sumN, H, hzero]
  | succ r ih =>
    have Hs : s/p < p^r := by
      apply (Nat.div_lt_iff_lt_mul hp).mpr
      simpa [Nat.pow_succ] using hs
    have H := Int.ediv_mul_cancel (hstep r s hs)
    rw [prefixValueSucc, ih (s/p) Hs]
    have H' : (p : Int)^(m+(r+1))*increments p m D (r+1) s = D (r+1) s - D r (s/p) := by
      unfold increments
      rw [Nat.add_sub_cancel]
      simpa [Int.mul_comm] using H
    rw [H']; omega

theorem weightedD (p m r : Nat) (D : Nat → Nat → Int) (P : Nat → Int)
    (hp : 0 < p) (hzero : D 0 0 = 0)
    (hstep : ∀ j s, s < p^(j+1) →
      (p : Int)^(m+(j+1)) ∣ D (j+1) s - D j (s/p))
    (hP : ShiftCong p P) :
    (p : Int)^(m+(r-1)) ∣ sumN (p^r) (fun s => D r s * P s) := by
  have H := prefixMomentDiv p m r (increments p m D) P hP
  rw [prefixMoment_eq p m r (increments p m D) P hp] at H
  have Heq : sumN (p^r) (fun s => prefixValue p m r (increments p m D) s*P s) =
      sumN (p^r) (fun s => D r s*P s) := by
    apply sumN_congr
    intro s hs
    rw [prefixValueOfD p m r D hp hzero hstep s hs]
  rw [Heq] at H
  exact H

theorem weightedDStrong (p m r : Nat) (D : Nat → Nat → Int) (P P' : Nat → Int)
    (hp : 0 < p) (hzero : D 0 0 = 0)
    (hstep : ∀ j s, s < p^(j+1) →
      (p : Int)^(m+(j+1)) ∣ D (j+1) s - D j (s/p))
    (hTaylor : TaylorCong p P P')
    (hBase : ∀ a, (p : Int) ∣ sumN p (fun k => P (a+k)))
    (hIndex : (p : Int) ∣ sumN p (fun t => (t : Int))) :
    (p : Int)^(m+r) ∣ sumN (p^r) (fun s => D r s * P s) := by
  have H := prefixMomentDivStrong p m r (increments p m D) P P' hTaylor hBase hIndex
  rw [prefixMoment_eq p m r (increments p m D) P hp] at H
  have Heq : sumN (p^r) (fun s => prefixValue p m r (increments p m D) s*P s) =
      sumN (p^r) (fun s => D r s*P s) := by
    apply sumN_congr
    intro s hs
    rw [prefixValueOfD p m r D hp hzero hstep s hs]
  rw [Heq] at H
  exact H

#print axioms sumN_blocks
#print axioms blockSumDiv
#print axioms weightedBlocks
#print axioms blockSumStrong
#print axioms weightedBlocksStrong
#print axioms prefixMomentDiv
#print axioms prefixMomentDivStrong
#print axioms prefixMoment_eq
#print axioms prefixValueOfD
#print axioms weightedD
#print axioms weightedDStrong

end FranelRate144
