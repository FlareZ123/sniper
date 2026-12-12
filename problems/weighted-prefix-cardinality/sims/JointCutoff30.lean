import Std

namespace JointCutoff30

-- All masses in a fixed power-of-two unit; denominations are powers of two.
def coins (xs : List Nat) : Nat := (xs.map fun e => 2 ^ e).sum

def zeros : List Nat → Nat
  | [] => 0
  | 0 :: xs => 1 + zeros xs
  | (_+1) :: xs => zeros xs

def predPos : List Nat → List Nat
  | [] => []
  | 0 :: xs => predPos xs
  | (e+1) :: xs => e :: predPos xs

theorem coins_append (xs ys : List Nat) : coins (xs ++ ys) = coins xs + coins ys := by
  simp [coins, List.map_append, List.sum_append]

theorem mass_decompose (xs : List Nat) : coins xs = zeros xs + 2 * coins (predPos xs) := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases a with
    | zero =>
      simp [coins, zeros, predPos, List.sum_cons] at ih ⊢
      omega
    | succ a =>
      simp [coins, zeros, predPos, List.sum_cons, Nat.pow_succ] at ih ⊢
      omega

theorem len_decompose (xs : List Nat) : xs.length = zeros xs + (predPos xs).length := by
  induction xs with
  | nil => rfl
  | cons a xs ih => cases a <;> simp [zeros, predPos] <;> omega

theorem mem_pred (xs : List Nat) (a : Nat) (h : a+1 ∈ xs) : a ∈ predPos xs := by
  induction xs with
  | nil => simp at h
  | cons b xs ih =>
    cases b with
    | zero => simp [predPos] at h ⊢; exact ih h
    | succ b =>
      simp [predPos] at h ⊢
      rcases h with e|h
      · exact Or.inl (by omega)
      · exact Or.inr (ih h)

theorem zero_pos (xs : List Nat) (h : 0 ∈ xs) : 0 < zeros xs := by
  induction xs with
  | nil => simp at h
  | cons a xs ih =>
    cases a with
    | zero => simp [zeros]; omega
    | succ a =>
      simp [zeros] at h ⊢
      exact ih h

def halfCoins (xs : List Nat) : List Nat :=
  predPos xs ++ List.replicate (zeros xs / 2) 0

theorem half_mass (xs : List Nat) (he : coins xs % 2 = 0) :
    coins xs = 2 * coins (halfCoins xs) := by
  have hd := mass_decompose xs
  have hz : zeros xs % 2 = 0 := by omega
  rw [halfCoins, coins_append]
  simp [coins]
  change coins xs = 2 * (coins (predPos xs) + zeros xs / 2)
  omega

theorem half_len (xs : List Nat) :
    (halfCoins xs).length + zeros xs / 2 ≤ xs.length := by
  have hd := len_decompose xs
  simp [halfCoins]
  omega

-- Divisibility alone suffices: a coin 2^a in a sum divisible by 2^k
-- forces at least k-a+1 coins, provided a≤k.
theorem carry_count (k : Nat) (xs : List Nat) (a : Nat)
    (hm : 2^k ∣ coins xs) (ha : a ∈ xs) (hak : a ≤ k) :
    k-a+1 ≤ xs.length := by
  induction k generalizing xs a with
  | zero =>
    have hl := List.length_pos_of_mem ha
    omega
  | succ k ih =>
    obtain ⟨q,hq⟩ := hm
    have he : coins xs % 2 = 0 := by
      have hq2 : coins xs = 2 * (2^k*q) := by
        rw [hq, Nat.pow_succ]
        ac_rfl
      omega
    have hh := half_mass xs he
    have hq' : coins (halfCoins xs) = 2^k*q := by
      rw [Nat.pow_succ] at hq
      have hx : 2 * coins (halfCoins xs) = 2 * (2^k*q) := by
        rw [← hh, hq]
        ac_rfl
      omega
    have hd : 2^k ∣ coins (halfCoins xs) := ⟨q,hq'⟩
    have hl := half_len xs
    cases a with
    | zero =>
      have hz := zero_pos xs ha
      have hde := mass_decompose xs
      have hz2 : 1 ≤ zeros xs / 2 := by omega
      have hm0 : 0 ∈ halfCoins xs := by
        simp [halfCoins, List.mem_replicate]
        exact Or.inr (by omega)
      have hi := ih (halfCoins xs) 0 hd hm0 (Nat.zero_le k)
      omega
    | succ a =>
      have hp := mem_pred xs a ha
      have hp' : a ∈ halfCoins xs := by simp [halfCoins, hp]
      have hi := ih (halfCoins xs) a hd hp' (by omega)
      omega

-- Stock labels are b-counts. Both children of a free node are available.
def expand : List Nat → List Nat
  | [] => []
  | b :: xs => b :: (b+1) :: expand xs

def mass (K : Nat) (xs : List Nat) : Nat := coins (xs.map fun b => K-b)

def high (K r : Nat) (xs : List Nat) : Nat := (xs.map fun b => if b ≤ r then 2^(K-b) else 0).sum

def low (K s : Nat) (xs : List Nat) : Nat := (xs.map fun b => if s ≤ b then 2^(K-b) else 0).sum

theorem mass_append (K : Nat) (xs ys : List Nat) : mass K (xs ++ ys) = mass K xs + mass K ys := by
  simp [mass, List.map_append, coins_append]

theorem mass_perm (K : Nat) {xs ys : List Nat} (h : xs.Perm ys) : mass K xs = mass K ys := by
  induction h with
  | nil => rfl
  | cons a h ih =>
    simp [mass, coins] at ih ⊢
    rw [ih]
  | swap a b xs => simp [mass, coins, Nat.add_left_comm]
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem high_perm (K r : Nat) {xs ys : List Nat} (h : xs.Perm ys) : high K r xs = high K r ys := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [high] at ih ⊢; rw [ih]
  | swap a b xs => simp [high, Nat.add_left_comm]
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem high_append (K r : Nat) (xs ys : List Nat) : high K r (xs ++ ys) = high K r xs + high K r ys := by
  simp [high, List.map_append, List.sum_append]

theorem high_mono (K r s : Nat) (xs : List Nat) (h : r ≤ s) : high K r xs ≤ high K s xs := by
  induction xs with
  | nil => simp [high]
  | cons a xs ih =>
    by_cases hr : a ≤ r
    · have hs : a ≤ s := Nat.le_trans hr h
      simp [high, hr, hs] at ih ⊢
      exact ih
    · by_cases hs : a ≤ s
      · simp [high, hr, hs] at ih ⊢
        exact Nat.le_trans ih (Nat.le_add_left _ _)
      · simpa [high, hr, hs] using ih

theorem cutoff_partition (K s : Nat) (xs : List Nat) (hs : 1 ≤ s) :
    mass K xs = high K (s-1) xs + low K s xs := by
  induction xs with
  | nil => simp [mass, high, low, coins]
  | cons a xs ih =>
    by_cases ha : a < s
    · have h1 : a ≤ s-1 := by omega
      have h2 : ¬ s ≤ a := by omega
      simp [mass, high, low, coins, h1, h2] at ih ⊢
      omega
    · have h1 : ¬ a ≤ s-1 := by omega
      have h2 : s ≤ a := by omega
      simp [mass, high, low, coins, h1, h2] at ih ⊢
      omega

theorem expand_high (K r : Nat) (xs : List Nat) (hr : r ≤ K) :
    2 * high K r (expand xs) ≤ 3 * high K r xs := by
  induction xs with
  | nil => simp [expand, high]
  | cons a xs ih =>
    by_cases ha : a ≤ r
    · by_cases hb : a+1 ≤ r
      · have he : 2^(K-a) = 2 * 2^(K-(a+1)) := by
          have h : K-a = (K-(a+1))+1 := by omega
          rw [h, Nat.pow_succ]; ac_rfl
        simp [expand, high, ha, hb] at ih ⊢
        rw [he]
        omega
      · simp [expand, high, ha, hb] at ih ⊢
        have hp : 0 ≤ (2:Nat)^(K-a) := Nat.zero_le _
        omega
    · have hb : ¬ a+1 ≤ r := by omega
      simpa [expand, high, ha, hb] using ih

-- Each positive low mass is bounded by the number of leaves times the
-- maximum denomination allowed beyond the cutoff.
theorem low_count_bound (K s : Nat) (xs : List Nat) (hs : s ≤ K) :
    low K s xs ≤ xs.length * 2^(K-s) := by
  induction xs with
  | nil => simp [low]
  | cons a xs ih =>
    by_cases ha : s ≤ a
    · have hw : 2^(K-a) ≤ 2^(K-s) := Nat.pow_le_pow_right (by decide) (by omega)
      simp [low, ha, Nat.succ_mul] at ih ⊢
      exact Nat.add_le_add hw ih |> (fun h => by simpa [Nat.add_comm] using h)
    · simp [low, ha, Nat.succ_mul] at ih ⊢
      exact Nat.le_trans ih (Nat.le_add_right _ _)

theorem low_positive_mem (K s : Nat) (xs : List Nat) (h : 0 < low K s xs) :
    ∃ b ∈ xs, s ≤ b := by
  induction xs with
  | nil => simp [low] at h
  | cons a xs ih =>
    by_cases ha : s ≤ a
    · exact ⟨a, by simp, ha⟩
    · have h' : 0 < low K s xs := by simpa [low, ha] using h
      obtain ⟨b,hb,hbs⟩ := ih h'
      exact ⟨b, by simp [hb], hbs⟩

-- A record cutoff drop u→v: the previous high stock at u-1 is at most
-- one unit.  At the next interior step demand=1/2 unit and new stock
-- at v exceeds one by at least 2^-v.  At the terminal step demand=3/2
-- units and new stock at v contains at least one coin of that size.
-- The unified hypotheses use the sum of demand and surviving high mass.
theorem drop_mass (K u v : Nat) (prev leaves next : List Nat)
    (hK : 1 ≤ K) (hu : 1 ≤ u) (huK : u ≤ K) (hv : v < u)
    (hpart : (expand prev).Perm (leaves ++ next))
    (hprev : high K (u-1) prev ≤ 2^K)
    (hnext : 3 * 2^(K-1) + 2^(K-v) ≤ mass K leaves + high K v next) :
    2^(K-v) ≤ low K u leaves := by
  have he := expand_high K (u-1) prev (by omega)
  have hpa := high_perm K (u-1) hpart
  rw [high_append] at hpa
  have hm := high_mono K v (u-1) next (by omega)
  have hc := cutoff_partition K u leaves hu
  have hp : 2^K = 2 * 2^(K-1) := by
    have hh : K = K-1+1 := by omega
    calc
      2^K = 2^(K-1+1) := congrArg (fun n => (2:Nat)^n) hh
      _ = 2 * 2^(K-1) := by rw [Nat.pow_succ, Nat.mul_comm]
  omega

theorem drop_leaf_count (K u v : Nat) (prev leaves next : List Nat)
    (hK : 1 ≤ K) (hu : 1 ≤ u) (huK : u ≤ K) (hv : v < u)
    (hpart : (expand prev).Perm (leaves ++ next))
    (hprev : high K (u-1) prev ≤ 2^K)
    (hnext : 3 * 2^(K-1) + 2^(K-v) ≤ mass K leaves + high K v next)
    (hvalid : ∀ b ∈ leaves, b ≤ K)
    (hdiv : 2^(K-1) ∣ mass K leaves) :
    u ≤ leaves.length ∧ 2^(u-v) ≤ leaves.length := by
  have hd := drop_mass K u v prev leaves next hK hu huK hv hpart hprev hnext
  have hl := low_count_bound K u leaves huK
  have hp : 2^(K-v) = 2^(u-v) * 2^(K-u) := by
    have hh : K-v = (u-v)+(K-u) := by omega
    rw [hh, Nat.pow_add]
  rw [hp] at hd
  have hp0 : 0 < 2^(K-u) := Nat.two_pow_pos _
  have hcount : 2^(u-v) ≤ leaves.length := by
    exact Nat.le_of_mul_le_mul_right (Nat.le_trans hd hl) hp0
  have hdpos : 0 < low K u leaves := Nat.lt_of_lt_of_le (Nat.two_pow_pos _) (drop_mass K u v prev leaves next hK hu huK hv hpart hprev hnext)
  obtain ⟨b,hb,hbu⟩ := low_positive_mem K u leaves hdpos
  have hbk := hvalid b hb
  have hmem : K-b ∈ leaves.map (fun b => K-b) := List.mem_map.mpr ⟨b,hb,rfl⟩
  have hcc := carry_count (K-1) (leaves.map (fun b => K-b)) (K-b) hdiv hmem (by omega)
  rw [List.length_map] at hcc
  omega

-- A high tail at cutoff r consists of integer multiples of 2^(K-r).
theorem high_dvd (K r : Nat) (xs : List Nat) (hr : r ≤ K) :
    2^(K-r) ∣ high K r xs := by
  induction xs with
  | nil => simp [high]
  | cons a xs ih =>
    by_cases ha : a ≤ r
    · have hp : K-a = (K-r)+(r-a) := by omega
      have hd : 2^(K-r) ∣ 2^(K-a) := by
        rw [hp, Nat.pow_add]
        exact Nat.dvd_mul_right _ _
      simpa [high, ha] using Nat.dvd_add hd ih
    · simpa [high, ha] using ih

theorem high_above (K r : Nat) (xs : List Nat) (hr : r ≤ K)
    (h : 2^K < high K r xs) :
    2^K + 2^(K-r) ≤ high K r xs := by
  obtain ⟨q,hq⟩ := high_dvd K r xs hr
  have hp : 2^K = 2^(K-r)*2^r := by
    have hh : K = (K-r)+r := by omega
    calc
      2^K = 2^((K-r)+r) := congrArg (fun x => (2:Nat)^x) hh
      _ = 2^(K-r)*2^r := Nat.pow_add _ _ _
  have hqgt : 2^r < q := by
    rw [hq, hp] at h
    exact Nat.lt_of_mul_lt_mul_left h
  rw [hq, hp, ← Nat.mul_succ]
  exact Nat.mul_le_mul_left _ (by omega)

theorem high_nonzero (K r : Nat) (xs : List Nat) (hr : r ≤ K)
    (h : 0 < high K r xs) :
    2^(K-r) ≤ high K r xs := by
  obtain ⟨q,hq⟩ := high_dvd K r xs hr
  have hqpos : 1 ≤ q := by
    cases q with
    | zero => simp [hq] at h
    | succ q => omega
  rw [hq]
  simpa using Nat.mul_le_mul_left (2^(K-r)) hqpos

-- The actual b-count expansion of literal binary words agrees with rank expansion.
-- Words are stored reversed, so prefix extension is cons.
abbrev Word := List Bool

def bCount : Word → Nat
  | [] => 0
  | b :: w => (if b then 1 else 0) + bCount w

def wordExpand : List Word → List Word
  | [] => []
  | w :: ws => (false :: w) :: (true :: w) :: wordExpand ws

theorem bCount_le_length (w : Word) : bCount w ≤ w.length := by
  induction w with
  | nil => simp [bCount]
  | cons b w ih => cases b <;> simp [bCount] <;> omega

theorem rank_expand (ws : List Word) : (wordExpand ws).map bCount = expand (ws.map bCount) := by
  induction ws with
  | nil => rfl
  | cons w ws ih => simp [wordExpand, expand, bCount, ih, Nat.add_comm]

theorem literal_partition (prev leaves next : List Word)
    (h : (wordExpand prev).Perm (leaves ++ next)) :
    (expand (prev.map bCount)).Perm (leaves.map bCount ++ next.map bCount) := by
  simpa [rank_expand, List.map_append] using h.map bCount

-- Cumulative leaf count and cumulative expensive-step count.
def totalCost (sel : Nat → List Nat) : Nat → Nat
  | 0 => 0
  | n+1 => totalCost sel n + (sel n).length

def expensive (t : Nat) (sel : Nat → List Nat) : Nat → Nat
  | 0 => 0
  | n+1 => expensive t sel n + if t ≤ (sel n).length then 1 else 0

theorem cost_monotone (sel : Nat → List Nat) (a b : Nat) (hab : a ≤ b) :
    totalCost sel a ≤ totalCost sel b := by
  induction b with
  | zero =>
    have ha : a = 0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases h : a ≤ b
    · exact Nat.le_trans (ih h) (by simp [totalCost])
    · have ha : a = b+1 := by omega
      subst a; exact Nat.le_refl _

theorem expensive_monotone (t : Nat) (sel : Nat → List Nat) (a b : Nat) (hab : a ≤ b) :
    expensive t sel a ≤ expensive t sel b := by
  induction b with
  | zero =>
    have ha : a = 0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases h : a ≤ b
    · exact Nat.le_trans (ih h) (by simp [expensive])
    · have ha : a = b+1 := by omega
      subst a; exact Nat.le_refl _

theorem expensive_charge (t : Nat) (sel : Nat → List Nat) (n : Nat) :
    t * expensive t sel n ≤ totalCost sel n := by
  induction n with
  | zero => simp [expensive, totalCost]
  | succ n ih =>
    by_cases h : t ≤ (sel n).length
    · simp [expensive, totalCost, h, Nat.mul_add]
      exact Nat.add_le_add ih h
    · simp [expensive, totalCost, h]
      exact Nat.le_trans ih (Nat.le_add_right _ _)

-- If the budget allows a cutoff u and a single step has ≤M leaves,
-- the cutoff can be decreased by log2 M only on a t-expensive step.
-- In this lemma the threshold v is the next excluded rank, i.e. u' - 1.
theorem step_safe (K u v t M : Nat) (prev leaves next : List Nat)
    (hK : 1 ≤ K) (hu : 1 ≤ u) (huK : u ≤ K) (ht : t ≤ u)
    (hv : v < u) (hm : leaves.length ≤ M)
    (hpart : (expand prev).Perm (leaves ++ next))
    (hprev : high K (u-1) prev ≤ 2^K)
    (hvalid : ∀ b ∈ leaves, b ≤ K)
    (hdiv : 2^(K-1) ∣ mass K leaves)
    (hgap : t ≤ leaves.length → M.log2 < u-v) :
    mass K leaves + high K v next < 3*2^(K-1)+2^(K-v) := by
  apply Nat.lt_of_not_ge
  intro hle
  obtain ⟨huL,hpow⟩ := drop_leaf_count K u v prev leaves next hK hu huK hv hpart hprev hle hvalid hdiv
  have htL : t ≤ leaves.length := Nat.le_trans ht huL
  have hg := hgap htL
  have hlarge : 2^(M.log2+1) ≤ 2^(u-v) := Nat.pow_le_pow_right (by decide) (by omega)
  have hsmall := Nat.lt_log2_self (n := M)
  omega

-- General sequence theorem, using only the actual rank inventory partitions.
-- J>=1 steps after the initial head. All nonterminal demands are half a
-- unit; the terminal demand is three halves. If the total number of costly
-- improvements is too small, no final free coin can have b-count below t.
theorem sequence_cutoff (K h t M J : Nat) (stock sel : Nat → List Nat)
    (hK : 1 ≤ K) (hh : h ≤ K) (ht : 1 ≤ t) (hJ : 1 ≤ J)
    (hinit : high K (h-1) (stock 0) ≤ 2^K)
    (hbudget : totalCost sel J ≤ M)
    (hgap : M.log2 * expensive t sel J + t ≤ h)
    (hpart : ∀ j < J, (expand (stock j)).Perm (sel j ++ stock (j+1)))
    (hvalid : ∀ j < J, ∀ b ∈ sel j, b ≤ K)
    (hmid : ∀ j, j+1 < J → mass K (sel j) = 2^(K-1))
    (hlast : mass K (sel (J-1)) = 3*2^(K-1)) :
    high K (t-1) (stock J) = 0 := by
  let u := fun j => h - M.log2 * expensive t sel j
  have hu : ∀ j ≤ J, t ≤ u j ∧ u j ≤ K := by
    intro j hj
    have he := expensive_monotone t sel j J hj
    have hm := Nat.mul_le_mul_left M.log2 he
    dsimp [u]
    omega
  have hule : ∀ j < J, u (j+1) ≤ u j := by
    intro j hj
    have he := expensive_monotone t sel j (j+1) (by omega)
    have hm := Nat.mul_le_mul_left M.log2 he
    dsimp [u]
    omega
  have hm : ∀ j < J, (sel j).length ≤ M := by
    intro j hj
    have hc := cost_monotone sel (j+1) J (by omega)
    rw [totalCost] at hc
    omega
  have hstep : ∀ j < J, t ≤ (sel j).length → M.log2 < u j - (u (j+1)-1) := by
    intro j hj hcost
    have hnext := hu (j+1) (by omega)
    have hcurr := hu j (by omega)
    have huEq : u j = u (j+1) + M.log2 := by
      dsimp [u] at hnext hcurr ⊢
      simp [expensive, hcost, Nat.mul_add] at hnext ⊢
      omega
    omega
  have hp : 2^K = 2*2^(K-1) := by
    have he : K = K-1+1 := by omega
    calc
      2^K = 2^(K-1+1) := congrArg (fun n => (2:Nat)^n) he
      _ = 2*2^(K-1) := by rw [Nat.pow_succ, Nat.mul_comm]
  have hinv : ∀ j < J, high K (u j-1) (stock j) ≤ 2^K := by
    intro j
    induction j with
    | zero =>
      intro hj
      simpa [u, expensive] using hinit
    | succ j ih =>
      intro hj
      have hj' : j < J := by omega
      have hprev := ih hj'
      have hcu := hu j (by omega)
      have hnu := hu (j+1) (by omega)
      have hdec := hule j hj'
      have hv : u (j+1)-1 < u j := by omega
      have hd : 2^(K-1) ∣ mass K (sel j) := by
        rw [hmid j hj]
        exact Nat.dvd_refl _
      have hs := step_safe K (u j) (u (j+1)-1) t M (stock j) (sel j) (stock (j+1)) hK (by omega) hcu.2 hcu.1 hv (hm j hj') (hpart j hj') hprev (hvalid j hj') hd (hstep j hj')
      apply Nat.le_of_not_gt
      intro hn
      have ha := high_above K (u (j+1)-1) (stock (j+1)) (by omega) hn
      rw [hmid j hj] at hs
      omega
  have hj : J-1 < J := by omega
  have heq : J-1+1 = J := by omega
  have hprev := hinv (J-1) hj
  have hcu := hu (J-1) (by omega)
  have hnu := hu J (by omega)
  have hv : t-1 < u (J-1) := by omega
  have hfinalgap : t ≤ (sel (J-1)).length → M.log2 < u (J-1)-(t-1) := by
    intro hc
    have hd := hstep (J-1) hj hc
    rw [heq] at hd
    omega
  have hd : 2^(K-1) ∣ mass K (sel (J-1)) := by
    rw [hlast, Nat.mul_comm]
    exact Nat.dvd_mul_right _ _
  have hpar := hpart (J-1) hj
  rw [heq] at hpar
  have hs := step_safe K (u (J-1)) (t-1) t M (stock (J-1)) (sel (J-1)) (stock J) hK (by omega) hcu.2 hcu.1 hv (hm (J-1) hj) hpar hprev (hvalid (J-1) hj) hd hfinalgap
  rw [hlast] at hs
  by_cases hn : high K (t-1) (stock J) = 0
  · exact hn
  have hnz := high_nonzero K (t-1) (stock J) (by omega) (by omega)
  omega

-- Numeric budget form: no terminal b-count below t if
-- h-t ≥ floor(M/t)*log2 M. This follows from the actual count of
-- expensive levels; no assumption on a greedy algorithm is present.
theorem sequence_budget (K h t M J : Nat) (stock sel : Nat → List Nat)
    (hK : 1 ≤ K) (hh : h ≤ K) (ht : 1 ≤ t) (hJ : 1 ≤ J)
    (hinit : high K (h-1) (stock 0) ≤ 2^K)
    (hbudget : totalCost sel J ≤ M)
    (hgap : M.log2 * (M/t) + t ≤ h)
    (hpart : ∀ j < J, (expand (stock j)).Perm (sel j ++ stock (j+1)))
    (hvalid : ∀ j < J, ∀ b ∈ sel j, b ≤ K)
    (hmid : ∀ j, j+1 < J → mass K (sel j) = 2^(K-1))
    (hlast : mass K (sel (J-1)) = 3*2^(K-1)) :
    high K (t-1) (stock J) = 0 := by
  have hc := expensive_charge t sel J
  have hc' : expensive t sel J ≤ M/t := by
    exact (Nat.le_div_iff_mul_le (by omega)).2 (by simpa [Nat.mul_comm] using Nat.le_trans hc hbudget)
  have hg := Nat.mul_le_mul_left M.log2 hc'
  exact sequence_cutoff K h t M J stock sel hK hh ht hJ hinit hbudget (by omega) hpart hvalid hmid hlast


theorem high_has_coin (K r b : Nat) (xs : List Nat) (hb : b ∈ xs) (hbr : b ≤ r) :
    2^(K-b) ≤ high K r xs := by
  induction xs with
  | nil => simp at hb
  | cons a xs ih =>
    simp at hb
    rcases hb with ha|hb
    · subst a
      simp [high, hbr]
    · have htail := ih hb
      by_cases ha : a ≤ r
      · simp [high, ha] at htail ⊢
        exact Nat.le_trans htail (Nat.le_add_left _ _)
      · simpa [high, ha] using htail

theorem literal_sequence_budget (K h t M J : Nat) (stock sel : Nat → List Word)
    (hK : 1 ≤ K) (hh : h ≤ K) (ht : 1 ≤ t) (hJ : 1 ≤ J)
    (hinit : high K (h-1) ((stock 0).map bCount) ≤ 2^K)
    (hbudget : totalCost (fun j => (sel j).map bCount) J ≤ M)
    (hgap : M.log2 * (M/t) + t ≤ h)
    (hpart : ∀ j < J, (wordExpand (stock j)).Perm (sel j ++ stock (j+1)))
    (hvalid : ∀ j < J, ∀ w ∈ sel j, w.length ≤ K)
    (hmid : ∀ j, j+1 < J → mass K ((sel j).map bCount) = 2^(K-1))
    (hlast : mass K ((sel (J-1)).map bCount) = 3*2^(K-1)) :
    ∀ w ∈ stock J, t ≤ bCount w := by
  have hz := sequence_budget K h t M J (fun j => (stock j).map bCount) (fun j => (sel j).map bCount)
    hK hh ht hJ hinit hbudget hgap (fun j hj => literal_partition _ _ _ (hpart j hj))
    (by
      intro j hj b hb
      obtain ⟨w,hw,heq⟩ := List.mem_map.mp hb
      subst b
      exact Nat.le_trans (bCount_le_length w) (hvalid j hj w hw)) hmid hlast
  intro w hw
  apply Nat.le_of_not_gt
  intro hbad
  have hc := high_has_coin K (t-1) (bCount w) ((stock J).map bCount)
    (List.mem_map.mpr ⟨w,hw,rfl⟩) (by omega)
  rw [hz] at hc
  have hp := Nat.two_pow_pos (K-bCount w)
  omega

#print axioms carry_count
#print axioms expand_high
#print axioms drop_mass
#print axioms drop_leaf_count
#print axioms literal_partition
#print axioms high_dvd
#print axioms sequence_cutoff
#print axioms sequence_budget
#print axioms literal_sequence_budget
end JointCutoff30
