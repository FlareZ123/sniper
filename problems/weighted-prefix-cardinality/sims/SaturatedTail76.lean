import Std

namespace SaturatedTail76

-- A finite rank row, read as binary denominations (digits may exceed one).
def mass (f : Nat → Nat) (k : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => f k + 2 * mass f (k+1) n

-- Equal total mass and equal lower-rank digits force parity at the next rank.
theorem massParity (f g : Nat → Nat) (k m r : Nat)
    (hr : r < m) (hm : mass f k m = mass g k m)
    (hl : ∀ i, i < r → f (k+i) = g (k+i)) :
    f (k+r) % 2 = g (k+r) % 2 := by
  induction r generalizing k m with
  | zero =>
    cases m with
    | zero => omega
    | succ m =>
      simp only [mass] at hm
      simp only [Nat.add_zero]
      omega
  | succ r ih =>
    cases m with
    | zero => omega
    | succ m =>
      have h0 := hl 0 (by omega)
      simp only [Nat.add_zero] at h0
      simp only [mass] at hm
      have hm' : mass f (k+1) m = mass g (k+1) m := by omega
      have h := ih (k+1) m (by omega) hm' (by
        intro i hi
        have e := hl (i+1) (by omega)
        rwa [show k+(i+1) = k+1+i by omega] at e)
      rwa [show k+1+r = k+(r+1) by omega] at h

theorem sparseParity (a b : Nat) (ha : a ≤ 1) (hp : a % 2 = b % 2) : a ≤ b := by
  omega

-- Sum over length indices 0,...,n-1.
def sumN (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sumMono (f g : Nat → Nat) (n : Nat)
    (h : ∀ k, k < n → f k ≤ g k) : sumN f n ≤ sumN g n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    have h1 := ih (by intro k hk; exact h k (by omega))
    have h2 := h n (by omega)
    simp only [sumN]
    omega

theorem sumRigid (f g : Nat → Nat) (n : Nat)
    (h : ∀ k, k < n → f k ≤ g k) (hs : sumN g n ≤ sumN f n) :
    ∀ k, k < n → f k = g k := by
  induction n with
  | zero => intro k hk; omega
  | succ n ih =>
    have h1 := sumMono f g n (by intro k hk; exact h k (by omega))
    have h2 := h n (by omega)
    simp only [sumN] at hs
    intro k hk
    by_cases he : k = n
    · subst k; omega
    · exact ih (by intro j hj; exact h j (by omega)) (by omega) k (by omega)

theorem earlySum (f g : Nat → Nat) (n K : Nat) (hK : K ≤ n)
    (hLate : ∀ k, K ≤ k → k < n → f k ≤ g k)
    (hTotal : sumN g n ≤ sumN f n) : sumN g K ≤ sumN f K := by
  induction n with
  | zero =>
    have he : K = 0 := by omega
    rw [he]
    simp [sumN]
  | succ n ih =>
    by_cases he : K = n+1
    · subst K; exact hTotal
    · have h := hLate n (by omega) (by omega)
      simp only [sumN] at hTotal
      exact ih (by omega) (by intro k hk hn; exact hLate k hk (by omega)) (by omega)

-- A profile is rank -> length index -> multiplicity; length index k = depth k+1.
def Profile := Nat → Nat → Nat

def LowerEq (f g : Profile) (n r : Nat) : Prop :=
  ∀ i, i < r → ∀ k, k < n → f i k = g i k

-- This premise is the conclusion of the leading Bernoulli-deficit comparison:
-- if all lower-rank rows agree, then the total output at the next rank cannot
-- exceed the saturated source total at that rank.
def KraftBound (f g : Profile) (n r : Nat) : Prop :=
  ∀ i, i ≤ r → LowerEq f g n i → sumN (g i) n ≤ sumN (f i) n

theorem lowerRigid (f g : Profile) (n m r : Nat) (hr : r ≤ m)
    (hw : ∀ k, k < n → mass (fun i => f i k) 0 m = mass (fun i => g i k) 0 m)
    (hs : ∀ i, i < r → ∀ k, k < n → f i k ≤ 1)
    (hb : KraftBound f g n r) : LowerEq f g n r := by
  induction r with
  | zero => intro i hi; omega
  | succ r ih =>
    have hl := ih (by omega) (by intro i hi k hk; exact hs i (by omega) k hk) (by
      intro i hi he; exact hb i (by omega) he)
    intro i hi
    by_cases h : i = r
    · subst i
      have ht := hb r (by omega) hl
      apply sumRigid (f r) (g r) n _ ht
      intro k hk
      apply sparseParity _ _ (hs r hi k hk)
      have hp := massParity (fun j => f j k) (fun j => g j k) 0 m r (by omega) (hw k hk) (by
        intro j hj
        simpa using hl j hj k hk)
      simpa using hp
    · exact hl i (by omega)

theorem topEarly (f g : Profile) (n m r K : Nat) (hr : r < m) (hK : K ≤ n)
    (hw : ∀ k, k < n → mass (fun i => f i k) 0 m = mass (fun i => g i k) 0 m)
    (hs : ∀ k, K ≤ k → k < n → f r k ≤ 1)
    (hb : KraftBound f g n r) (hl : LowerEq f g n r) :
    sumN (g r) K ≤ sumN (f r) K := by
  apply earlySum (f r) (g r) n K hK _ (hb r (by omega) hl)
  intro k hk hn
  apply sparseParity _ _ (hs k hk hn)
  have h := massParity (fun i => f i k) (fun i => g i k) 0 m r hr (hw k hn) (by
    intro i hi
    simpa using hl i hi k hn)
  simpa using h

-- Virtual signed inventories. All actual residual leaf stocks of a prefix
-- code are nonnegative and obey this recurrence.
def stock (f : Profile) : Nat → Nat → Int
  | 0, i => if i = 0 then 1 else 0
  | k+1, 0 => stock f k 0 - (f 0 k : Int)
  | k+1, i+1 => stock f k (i+1) + stock f k i - (f (i+1) k : Int)

theorem stockEqual (f g : Profile) (K r : Nat) (hl : LowerEq f g K r) :
    ∀ i, i < r → stock f K i = stock g K i := by
  induction K with
  | zero => intro i hi; simp [stock]
  | succ K ih =>
    have hh := ih (by intro i hi k hk; exact hl i hi k (by omega))
    intro i hi
    cases i with
    | zero => simp only [stock, hh 0 hi, hl 0 hi K (by omega)]
    | succ i =>
      simp only [stock, hh (i+1) hi, hh i (by omega : i < r), hl (i+1) hi K (by omega)]

theorem stockDiff (f g : Profile) (K r : Nat) (hl : LowerEq f g K r) :
    stock g K r - stock f K r = (sumN (f r) K : Int) - (sumN (g r) K : Int) := by
  induction K with
  | zero => simp [stock, sumN]
  | succ K ih =>
    have hh : LowerEq f g K r := by intro i hi k hk; exact hl i hi k (by omega)
    have h := ih hh
    cases r with
    | zero => simp only [stock, sumN, Int.natCast_add]; omega
    | succ r =>
      have he := stockEqual f g K (r+1) hh r (by omega)
      simp only [stock, sumN, Int.natCast_add]
      omega

-- Mass of ranks 0 through r-1, with integer inventories.
def lowMass (f : Profile) (K : Nat) : Nat → Int
  | 0 => 0
  | r+1 => lowMass f K r + (2 : Int)^r * stock f K r

theorem lowMassEqual (f g : Profile) (K r : Nat) (hl : LowerEq f g K r) :
    lowMass f K r = lowMass g K r := by
  induction r with
  | zero => simp [lowMass]
  | succ r ih =>
    have h := ih (by intro i hi k hk; exact hl i (by omega) k hk)
    have he := stockEqual f g K (r+1) hl r (by omega)
    simp only [lowMass, h, he]

theorem lowMassDom (f g : Profile) (K r : Nat) (hl : LowerEq f g K r)
    (hs : sumN (g r) K ≤ sumN (f r) K) : lowMass f K (r+1) ≤ lowMass g K (r+1) := by
  have h := stockDiff f g K r hl
  have he := lowMassEqual f g K r hl
  have hd : stock f K r ≤ stock g K r := by omega
  have hp : (0 : Int) ≤ 2^r := Int.pow_nonneg (by decide)
  have hm := Int.mul_le_mul_of_nonneg_left hd hp
  simp only [lowMass, he]
  omega

-- Abstract obstruction theorem: no candidate prefix profile can satisfy the
-- matching rows, KraftBound and nonnegative residual mass beyond rank r.
theorem saturatedObstruction (f g : Profile) (n m r K : Nat) (R : Int)
    (hr : r < m) (hK : K ≤ n)
    (hw : ∀ k, k < n → mass (fun i => f i k) 0 m = mass (fun i => g i k) 0 m)
    (hs : ∀ i, i < r → ∀ k, k < n → f i k ≤ 1)
    (hLate : ∀ k, K ≤ k → k < n → f r k ≤ 1)
    (hb : KraftBound f g n r)
    (hBad : R < lowMass f K (r+1)) (hActual : lowMass g K (r+1) ≤ R) : False := by
  have hl := lowerRigid f g n m r (by omega) hw hs hb
  have ht := topEarly f g n m r K hr hK hw hLate hb hl
  have hh := lowMassDom f g K r (by intro i hi k hk; exact hl i hi k (by omega)) ht
  omega

-- Connect the finite positional representation to the usual weighted sum.
theorem massLast (f : Nat → Nat) (k n : Nat) :
    mass f k (n+1) = mass f k n + 2^n * f (k+n) := by
  induction n generalizing k with
  | zero => simp [mass]
  | succ n ih =>
    change f k + 2 * mass f (k+1) (n+1) = f k + 2 * mass f (k+1) n + 2^(n+1)*f (k+(n+1))
    rw [ih (k+1), Nat.mul_add, Nat.pow_succ]
    rw [show k+1+n = k+(n+1) by omega]
    rw [show 2 * (2^n * f (k+(n+1))) = (2^n*2)*f (k+(n+1)) by ac_rfl]
    omega

-- Use ordinary weighted sums and the exact virtual stock update.
def demand (f : Profile) (k : Nat) : Nat → Int
  | 0 => 0
  | r+1 => demand f k r + (2 : Int)^r * (f r k : Int)

theorem demandMass (f : Profile) (k r : Nat) : demand f k r = (mass (fun i => f i k) 0 r : Int) := by
  induction r with
  | zero => simp [demand, mass]
  | succ r ih =>
    rw [demand, ih, massLast]
    simp

theorem lowMassStep (f : Profile) (k r : Nat) :
    lowMass f (k+1) (r+1) = 3 * lowMass f k (r+1) - (2 : Int)^(r+1) * stock f k r - demand f k (r+1) := by
  induction r with
  | zero => simp [lowMass, stock, demand]; omega
  | succ r ih =>
    simp only [lowMass, stock, demand] at *
    -- Explicit distribution before linear normalization; symbolic powers are
    -- atoms, but their multiplication by the fixed factor 2 is expanded.
    simp only [Int.pow_succ, Int.mul_add, Int.mul_sub] at *
    -- keep a consistent order of products before applying omega
    simp only [Int.mul_assoc] at *
    -- normalize the power by commutativity of 2 and its preceding factor
    grind

-- R is the remaining full tree mass from the common demands.
def remain (f : Profile) (m : Nat) : Nat → Int
  | 0 => 1
  | k+1 => 3 * remain f m k - demand f k m

theorem remainEq (f g : Profile) (m K : Nat)
    (hw : ∀ k, k < K → mass (fun i => f i k) 0 m = mass (fun i => g i k) 0 m) :
    remain f m K = remain g m K := by
  induction K with
  | zero => rfl
  | succ K ih =>
    have he := ih (by intro k hk; exact hw k (by omega))
    simp only [remain, he, demandMass, hw K (by omega)]

theorem remainStock (f : Profile) (m K : Nat) (hm : 0 < m)
    (hTop : ∀ k, k < K → stock f k (m-1) = 0) : lowMass f K m = remain f m K := by
  induction K with
  | zero =>
    cases m with
    | zero => omega
    | succ m =>
      induction m with
      | zero => simp [lowMass, stock, remain]
      | succ m ih =>
        simp only [lowMass, stock, Nat.succ_ne_zero, ite_false, Int.mul_zero, Int.add_zero]
        exact ih (by omega) (by intro k hk; omega)
  | succ K ih =>
    cases m with
    | zero => omega
    | succ m =>
      have he := ih (by intro k hk; exact hTop k (by omega))
      have hz := hTop K (by omega)
      simp only [Nat.succ_sub_one] at hz
      rw [lowMassStep, he, hz, Int.mul_zero, Int.sub_zero, remain]

theorem lowMassLe (f : Profile) (K r m : Nat) (hr : r ≤ m)
    (hn : ∀ i, r ≤ i → i < m → 0 ≤ stock f K i) : lowMass f K r ≤ lowMass f K m := by
  induction m with
  | zero =>
    have he : r = 0 := by omega
    rw [he]
    exact Int.le_refl _
  | succ m ih =>
    by_cases h : r = m+1
    · rw [h]
      exact Int.le_refl _
    · have h1 := ih (by omega) (by intro i hi hm; exact hn i hi (by omega))
      have h2 := hn m (by omega) (by omega)
      have hp : (0 : Int) ≤ 2^m := Int.pow_nonneg (by decide)
      have h3 := Int.mul_nonneg hp h2
      simp only [lowMass]
      omega

-- A second interface discharges the residual-mass hypothesis via full stock
-- recurrence and nonnegative stocks. The supplied rank bound m can exceed
-- all codeword lengths by one, making the top-stock premise automatic.
theorem saturatedObstructionFromStocks (f g : Profile) (n m r K : Nat)
    (hr : r < m) (hK : K ≤ n)
    (hw : ∀ k, k < n → mass (fun i => f i k) 0 m = mass (fun i => g i k) 0 m)
    (hs : ∀ i, i < r → ∀ k, k < n → f i k ≤ 1)
    (hLate : ∀ k, K ≤ k → k < n → f r k ≤ 1)
    (hb : KraftBound f g n r)
    (hBad : remain f m K < lowMass f K (r+1))
    (hTop : ∀ k, k < K → stock g k (m-1) = 0)
    (hn : ∀ i, i < m → 0 ≤ stock g K i) : False := by
  have he := remainEq f g m K (by intro k hk; exact hw k (by omega))
  have hfull := remainStock g m K (by omega) hTop
  have hle := lowMassLe g K (r+1) m (by omega) (by intro i hi hm; exact hn i hm)
  exact saturatedObstruction f g n m r K (remain f m K) hr hK hw hs hLate hb hBad (by omega)

#print axioms massParity
#print axioms lowerRigid
#print axioms topEarly
#print axioms stockDiff
#print axioms lowMassDom
#print axioms saturatedObstruction
#print axioms massLast
#print axioms demandMass
#print axioms lowMassStep
#print axioms remainStock
#print axioms saturatedObstructionFromStocks

end SaturatedTail76
