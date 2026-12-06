import Std

/-! Arithmetic and recurrence certificate for the symmetric-group psi-normal
    divisibility theorem. The accompanying proof identifies these recurrences
    with labelled cycle counts; this file has no group-library assumptions. -/
namespace SymmetricPsi85

set_option maxHeartbeats 3000000

def involCounts : Nat → Nat × Nat
  | 0 => (1, 0)
  | 1 => (1, 0)
  | n + 2 =>
    let a := involCounts (n + 1)
    let b := involCounts n
    (a.1 + (n+1)*b.2, a.2 + (n+1)*b.1)

def ev (n : Nat) := (involCounts n).1
def od (n : Nat) := (involCounts n).2

theorem ev_step (n : Nat) : ev (n+2) = ev (n+1) + (n+1)*od n := by
  simp [ev, od, involCounts]

theorem od_step (n : Nat) : od (n+2) = od (n+1) + (n+1)*ev n := by
  simp [ev, od, involCounts]

theorem ev_five (n : Nat) :
    ev (n+5) = (n+3)^2 * ev (n+1) + (3*n+9) * od (n+1) +
      (n+1)*od n + (n+1)*(2*n+7)*ev n := by
  rw [show n+5 = (n+3)+2 by omega, ev_step,
      show n+3+1 = (n+2)+2 by omega, ev_step, od_step,
      show n+2+1 = (n+1)+2 by omega, ev_step, od_step,
      show n+1+1 = n+2 by omega, ev_step, od_step]
  grind [Nat.pow_succ]

theorem od_five (n : Nat) :
    od (n+5) = (n+3)^2 * od (n+1) + (3*n+9) * ev (n+1) +
      (n+1)*ev n + (n+1)*(2*n+7)*od n := by
  rw [show n+5 = (n+3)+2 by omega, od_step,
      show n+3+1 = (n+2)+2 by omega, od_step, ev_step,
      show n+2+1 = (n+1)+2 by omega, od_step, ev_step,
      show n+1+1 = n+2 by omega, od_step, ev_step]
  grind [Nat.pow_succ]

def DvdBoth (d n : Nat) : Prop := d ∣ ev n ∧ d ∣ od n

theorem dvdBoth_step (d n : Nat) (a : DvdBoth d (n+1)) (b : DvdBoth d n) :
    DvdBoth d (n+2) := by
  obtain ⟨ae, ao⟩ := a
  obtain ⟨be, bo⟩ := b
  exact ⟨ev_step n ▸ Nat.dvd_add ae (Nat.dvd_mul_left_of_dvd bo (n+1)),
         od_step n ▸ Nat.dvd_add ao (Nat.dvd_mul_left_of_dvd be (n+1))⟩

-- A factor 2 upgrades both counts by one exponent.
theorem upgrade (k c a : Nat) (hc : 2 ∣ c) (ha : 2^k ∣ a) : 2^(k+1) ∣ c*a := by
  rw [Nat.pow_succ, Nat.mul_comm (2^k) 2]
  exact Nat.mul_dvd_mul hc ha

theorem upgradeTwo (k c a : Nat) (hc : 4 ∣ c) (ha : 2^k ∣ a) : 2^(k+2) ∣ c*a := by
  rw [show k+2=k+2 by rfl, Nat.pow_add, Nat.mul_comm (2^k) (2^2)]
  exact Nat.mul_dvd_mul hc ha

def Block (k : Nat) : Prop :=
  DvdBoth (2^k) (4*k) ∧ DvdBoth (2^k) (4*k+1) ∧
  DvdBoth (2^k) (4*k+2) ∧ DvdBoth (2^k) (4*k+3)

theorem block_dvd (k : Nat) : Block k := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    match k with
    | 0 => unfold Block DvdBoth; decide
    | 1 => unfold Block DvdBoth; decide
    | j+2 =>
      have h := ih (j+1) (by omega)
      have hp := ih j (by omega)
      obtain ⟨he,ho⟩ := h.1
      obtain ⟨pe,po⟩ := hp.2.2.2
      let n := 4*(j+1)-1
      have hn : n+1 = 4*(j+1) := by dsimp [n]; omega
      have hpn : n = 4*j+3 := by dsimp [n]; omega
      have hn5 : n+5 = 4*(j+2) := by omega
      have hc1 : 2 ∣ (n+3)^2 := by
        have h2 : 2 ∣ n+3 := by exact ⟨2*(j+1)+1, by omega⟩
        rw [Nat.pow_succ, Nat.pow_one]
        exact Nat.dvd_mul_right_of_dvd h2 (n+3)
      have hc2 : 2 ∣ 3*n+9 := by exact ⟨6*(j+1)+3, by omega⟩
      have hc3 : 4 ∣ n+1 := ⟨j+1, hn⟩
      have hc4 : 4 ∣ (n+1)*(2*n+7) := Nat.dvd_mul_right_of_dvd hc3 _
      have ha : DvdBoth (2^(j+2)) (4*(j+2)) := by
        constructor
        · rw [←hn5, ev_five, hn, hpn]
          exact Nat.dvd_add (Nat.dvd_add (Nat.dvd_add
            (upgrade (j+1) _ _ hc1 he) (upgrade (j+1) _ _ hc2 ho))
            (upgradeTwo j _ _ hc3 po)) (upgradeTwo j _ _ hc4 pe)
        · rw [←hn5, od_five, hn, hpn]
          exact Nat.dvd_add (Nat.dvd_add (Nat.dvd_add
            (upgrade (j+1) _ _ hc1 ho) (upgrade (j+1) _ _ hc2 he))
            (upgradeTwo j _ _ hc3 pe)) (upgradeTwo j _ _ hc4 po)
      have h4 : 4*(j+2) = 4*(j+1)+4 := by omega
      have hm : 2 ∣ 4*(j+2) := ⟨2*(j+2), by omega⟩
      have hb : DvdBoth (2^(j+2)) (4*(j+2)+1) := by
        have hf : 4*(j+2)+1 = (4*(j+1)+3)+2 := by omega
        rw [hf]
        constructor
        · rw [ev_step, show 4*(j+1)+3+1 = 4*(j+2) by omega]
          exact Nat.dvd_add ha.1 (upgrade (j+1) _ _ hm h.2.2.2.2)
        · rw [od_step, show 4*(j+1)+3+1 = 4*(j+2) by omega]
          exact Nat.dvd_add ha.2 (upgrade (j+1) _ _ hm h.2.2.2.1)
      have hc := dvdBoth_step (2^(j+2)) (4*(j+2)) hb ha
      have hd := dvdBoth_step (2^(j+2)) (4*(j+2)+1) hc hb
      exact ⟨ha,hb,hc,hd⟩

theorem involution_dvd (n : Nat) : DvdBoth (2^(n/4)) n := by
  have h := block_dvd (n/4)
  have heq : n = 4*(n/4)+n%4 := by omega
  have hcases : n%4=0 ∨ n%4=1 ∨ n%4=2 ∨ n%4=3 := by omega
  rcases hcases with h0|h1|h2|h3
  · have eq : n=4*(n/4) := by omega
    exact (congrArg (DvdBoth (2^(n/4))) eq).mpr h.1
  · have eq : n=4*(n/4)+1 := by omega
    exact (congrArg (DvdBoth (2^(n/4))) eq).mpr h.2.1
  · have eq : n=4*(n/4)+2 := by omega
    exact (congrArg (DvdBoth (2^(n/4))) eq).mpr h.2.2.1
  · have eq : n=4*(n/4)+3 := by omega
    exact (congrArg (DvdBoth (2^(n/4))) eq).mpr h.2.2.2

-- Factorial counts and product-of-cycle-lengths totals.
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def prodSum : Nat → Nat
  | 0 => 1
  | 1 => 1
  | n+2 => (2*n+3)*prodSum (n+1) - (n+1)*n*prodSum n

theorem prod_step (n : Nat) : prodSum (n+2) =
    (2*n+3)*prodSum (n+1) - (n+1)*n*prodSum n := by
  simp [prodSum]

theorem fact_pos (n : Nat) : 0 < fact n := by
  induction n with
  | zero => decide
  | succ n ih => exact Nat.mul_pos (by omega) ih

theorem prod_step_bound (n a b : Nat) (hn : 29 ≤ n)
    (h : 6*b ≤ 7*n*a) :
    6*((2*n+1)*b - n*(n-1)*a) ≤ 7*(n+1)*b := by
  have hp : n-1+1=n := by omega
  have hc : 7*(5*n-1) ≤ 36*(n-1) := by omega
  have h1 := Nat.mul_le_mul_left (5*n-1) h
  have h2 := Nat.mul_le_mul_right (n*a) hc
  have h3 : 6*((5*n-1)*b) ≤ 6*(6*n*(n-1)*a) := by
    calc
      6*((5*n-1)*b) = (5*n-1)*(6*b) := by grind
      _ ≤ (5*n-1)*(7*n*a) := h1
      _ = (7*(5*n-1))*(n*a) := by grind
      _ ≤ (36*(n-1))*(n*a) := h2
      _ = 6*(6*n*(n-1)*a) := by grind
  have h4 := Nat.le_of_mul_le_mul_left h3 (by decide : 0 < 6)
  have he : 6*(2*n+1)*b = (5*n-1)*b + 7*(n+1)*b := by
    have he' : 6*(2*n+1) = (5*n-1)+7*(n+1) := by omega
    rw [he', Nat.add_mul]
  rw [Nat.mul_sub_left_distrib]
  have h5 : 6*((2*n+1)*b) = (5*n-1)*b+7*(n+1)*b := by grind
  have h6 : 6*(n*(n-1)*a) = 6*n*(n-1)*a := by grind
  rw [h5,h6]
  omega

theorem prod_ratio (n : Nat) (hn : 32 ≤ n) :
    6*prodSum (n+1) ≤ 7*(n+1)*prodSum n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n=32
    · subst n; decide
    · have hlt : n-1<n := by omega
      have hp := ih (n-1) hlt (by omega)
      have hn' : n-1+1=n := by omega
      rw [hn'] at hp
      have he : n+1 = (n-1)+2 := by omega
      rw [he, prod_step, hn', ←show 2*n+1 = 2*(n-1)+3 by omega, ←he]
      exact prod_step_bound n (prodSum (n-1)) (prodSum n) (by omega) hp

def fourFactors (n : Nat) : Nat := (n+1)*(n+2)*(n+3)*(n+4)

theorem fourFactors_pos (n : Nat) : 0 < fourFactors n := by
  unfold fourFactors
  exact Nat.mul_pos (Nat.mul_pos (Nat.mul_pos (by omega) (by omega)) (by omega)) (by omega)

theorem prod_four (n : Nat) (hn : 32 ≤ n) :
    prodSum (n+4) ≤ 2*fourFactors n*prodSum n := by
  have h1 := prod_ratio n hn
  have h2 := prod_ratio (n+1) (by omega)
  have h3 := prod_ratio (n+2) (by omega)
  have h4 := prod_ratio (n+3) (by omega)
  have ha : 36*prodSum (n+2) ≤ 49*(n+2)*(n+1)*prodSum n := by
    calc
      36*prodSum (n+2) = 6*(6*prodSum (n+1+1)) := by grind
      _ ≤ 6*(7*(n+1+1)*prodSum (n+1)) := Nat.mul_le_mul_left 6 h2
      _ = (7*(n+2))*(6*prodSum (n+1)) := by grind
      _ ≤ (7*(n+2))*(7*(n+1)*prodSum n) := Nat.mul_le_mul_left _ h1
      _ = _ := by grind
  have hb : 216*prodSum (n+3) ≤ 343*(n+3)*(n+2)*(n+1)*prodSum n := by
    calc
      216*prodSum (n+3) = 36*(6*prodSum (n+2+1)) := by grind
      _ ≤ 36*(7*(n+2+1)*prodSum (n+2)) := Nat.mul_le_mul_left 36 h3
      _ = (7*(n+3))*(36*prodSum (n+2)) := by grind
      _ ≤ (7*(n+3))*(49*(n+2)*(n+1)*prodSum n) := Nat.mul_le_mul_left _ ha
      _ = _ := by grind
  have hc : 1296*prodSum (n+4) ≤ 2401*fourFactors n*prodSum n := by
    calc
      1296*prodSum (n+4) = 216*(6*prodSum (n+3+1)) := by grind
      _ ≤ 216*(7*(n+3+1)*prodSum (n+3)) := Nat.mul_le_mul_left 216 h4
      _ = (7*(n+4))*(216*prodSum (n+3)) := by grind
      _ ≤ (7*(n+4))*(343*(n+3)*(n+2)*(n+1)*prodSum n) := Nat.mul_le_mul_left _ hb
      _ = _ := by grind [fourFactors]
  have hd : 1296*prodSum (n+4) ≤ 1296*(2*fourFactors n*prodSum n) := by
    calc
      _ ≤ 2401*fourFactors n*prodSum n := hc
      _ ≤ 2592*fourFactors n*prodSum n := Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (by decide : 2401 ≤ 2592))
      _ = _ := by grind
  exact Nat.le_of_mul_le_mul_left hd (by decide)

theorem fact_four (n : Nat) : fact (n+4) = fourFactors n*fact n := by
  change (n+4)*((n+3)*((n+2)*((n+1)*fact n))) = _
  grind [fourFactors]

def Upper (n : Nat) : Prop := 4*prodSum n < n*fact n*2^(n/4+1)

-- Only these 28 small recurrence values are used. No permutation enumeration
-- or floating point arithmetic is needed for the unbounded theorem.
theorem upper_base (n : Nat) (hl : 8 ≤ n) (hh : n < 36) : Upper n := by
  have h : n=8 ∨ n=9 ∨ n=10 ∨ n=11 ∨ n=12 ∨ n=13 ∨ n=14 ∨ n=15 ∨
    n=16 ∨ n=17 ∨ n=18 ∨ n=19 ∨ n=20 ∨ n=21 ∨ n=22 ∨ n=23 ∨
    n=24 ∨ n=25 ∨ n=26 ∨ n=27 ∨ n=28 ∨ n=29 ∨ n=30 ∨ n=31 ∨
    n=32 ∨ n=33 ∨ n=34 ∨ n=35 := by omega
  rcases h with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;>
    subst n <;> unfold Upper <;> decide

theorem upper_step (n : Nat) (hn : 32 ≤ n) (h : Upper n) : Upper (n+4) := by
  have hprod := prod_four n hn
  have hmult := Nat.mul_le_mul_left 4 hprod
  have hs : 0 < 2*fourFactors n := Nat.mul_pos (by decide) (fourFactors_pos n)
  have hi := Nat.mul_lt_mul_of_pos_left h hs
  have hm := Nat.mul_le_mul_right (fact n*2^(n/4+1)*2*fourFactors n)
     (by omega : n ≤ n+4)
  unfold Upper at *
  have hpow : 2^((n+4)/4+1) = 2^(n/4+1)*2 := by
    have eq : (n+4)/4+1 = n/4+1+1 := by omega
    rw [eq, Nat.pow_succ]
  rw [fact_four, hpow]
  calc
    4*prodSum (n+4) ≤ 4*(2*fourFactors n*prodSum n) := hmult
    _ = (2*fourFactors n)*(4*prodSum n) := by grind
    _ < (2*fourFactors n)*(n*fact n*2^(n/4+1)) := hi
    _ = n*(fact n*2^(n/4+1)*2*fourFactors n) := by grind
    _ ≤ (n+4)*(fact n*2^(n/4+1)*2*fourFactors n) := hm
    _ = _ := by grind

theorem upper_all (n : Nat) (hn : 8 ≤ n) : Upper n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n<36
    · exact upper_base n hn h
    · have hprev := ih (n-4) (by omega) (by omega)
      have hh := upper_step (n-4) (by omega) hprev
      rwa [show n-4+4=n by omega] at hh

-- The cycle-count contribution of all involutions after fixing long-cycle blocks.
theorem factorial_two (n : Nat) : 2^(n/2) ∣ fact n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    match n with
    | 0 => decide
    | 1 => decide
    | j+2 =>
      have h := ih j (by omega)
      have hpair : 2 ∣ (j+2)*(j+1) := by
        rw [Nat.dvd_iff_mod_eq_zero, Nat.mul_mod]
        have hp : (j+2)%2=j%2 := by omega
        rw [hp]
        rcases Nat.mod_two_eq_zero_or_one j with h0|h1
        · rw [h0]; simp
        · have hz : (j+1)%2=0 := by omega
          rw [hz]; simp
      have hp : (j+2)/2 = j/2+1 := by omega
      rw [hp, Nat.pow_succ, Nat.mul_comm (2^(j/2)) 2]
      change 2*2^(j/2) ∣ (j+2)*((j+1)*fact j)
      rw [←Nat.mul_assoc]
      exact Nat.mul_dvd_mul hpair h

theorem long_factor (k : Nat) (h : 3 ≤ k) : 2^((k+3)/4) ∣ fact (k-1) := by
  have he : (k+3)/4 ≤ (k-1)/2 := by omega
  exact Nat.dvd_trans (Nat.pow_dvd_pow 2 he) (factorial_two (k-1))

def cycleArrangements (ls : List Nat) : Nat := (ls.map (fun k => fact (k-1))).prod

theorem long_arrangement_dvd (ls : List Nat) (h : ∀ k ∈ ls, 3 ≤ k) :
    2^((ls.sum+3)/4) ∣ cycleArrangements ls := by
  induction ls with
  | nil => decide
  | cons k ks ih =>
    have hk : 3 ≤ k := h k (by simp)
    have hs : ∀ x ∈ ks, 3 ≤ x := fun x hx => h x (by simp [hx])
    have hd := Nat.mul_dvd_mul (long_factor k hk) (ih hs)
    have he : (k+ks.sum+3)/4 ≤ (k+3)/4+(ks.sum+3)/4 := by omega
    have hd' := Nat.dvd_trans (Nat.pow_dvd_pow 2 he) (Nat.pow_add 2 _ _ ▸ hd)
    simpa [cycleArrangements] using hd'

def cycleLcm (ls : List Nat) : Nat := ls.foldr Nat.lcm 1

def longOdd (ls : List Nat) : Bool := ((ls.map (fun k => k-1)).sum % 2 == 1)

structure LongClass where
  remaining : Nat
  lengths : List Nat
  blocks : Nat
  deriving Repr

-- blocks counts the unordered disjoint long-cycle supports (not arrangements).
-- For every odd full permutation its order is lcm(2, order of long cycles),
-- including when the long cycles themselves supply the odd sign.
def oddContribution (c : LongClass) : Nat :=
  c.blocks * cycleArrangements c.lengths * Nat.lcm 2 (cycleLcm c.lengths) *
    (if longOdd c.lengths then ev c.remaining else od c.remaining)

def ValidClass (n : Nat) (c : LongClass) : Prop :=
  c.remaining+c.lengths.sum=n ∧ ∀ k ∈ c.lengths, 3 ≤ k

theorem oddContribution_dvd (n : Nat) (c : LongClass) (h : ValidClass n c) :
    2^(n/4+1) ∣ oddContribution c := by
  have hcount : 2^(c.remaining/4) ∣
      (if longOdd c.lengths then ev c.remaining else od c.remaining) := by
    have hh := involution_dvd c.remaining
    split <;> first | exact hh.1 | exact hh.2
  have hlong := long_arrangement_dvd c.lengths h.2
  have hd := Nat.mul_dvd_mul (Nat.dvd_mul_left_of_dvd hlong c.blocks)
      (Nat.dvd_lcm_left 2 (cycleLcm c.lengths))
  have he := Nat.mul_dvd_mul hd hcount
  have hn := h.1
  have hpow : n/4+1 ≤ (c.lengths.sum+3)/4+1+c.remaining/4 := by omega
  have hm : 2^((c.lengths.sum+3)/4+1+c.remaining/4) =
       2^((c.lengths.sum+3)/4)*2*2^(c.remaining/4) := by
    rw [Nat.pow_add, Nat.pow_succ]
  rw [←hm] at he
  exact Nat.dvd_trans (Nat.pow_dvd_pow 2 hpow) he

def oddCycleSum (cs : List LongClass) : Nat := (cs.map oddContribution).sum

theorem oddCycleSum_dvd (n : Nat) (cs : List LongClass)
    (h : ∀ c ∈ cs, ValidClass n c) : 2^(n/4+1) ∣ oddCycleSum cs := by
  induction cs with
  | nil => exact Nat.dvd_zero _
  | cons c cs ih =>
    have hc := oddContribution_dvd n c (h c (by simp))
    have hs := ih (fun x hx => h x (by simp [hx]))
    exact Nat.dvd_add hc hs

-- This formula counts the even permutations in the same long-cycle class.
-- In the even-long-sign case the identity involution has order one, whereas
-- every other even involution has order two.
def evenContribution (c : LongClass) : Nat :=
  c.blocks * cycleArrangements c.lengths *
    (if longOdd c.lengths then Nat.lcm 2 (cycleLcm c.lengths) * od c.remaining
     else cycleLcm c.lengths + Nat.lcm 2 (cycleLcm c.lengths)*(ev c.remaining-1))

def evenCycleSum (cs : List LongClass) : Nat := (cs.map evenContribution).sum

theorem odd_coprime_two (a : Nat) (h : a%2=1) : Nat.Coprime 2 a := by
  unfold Nat.Coprime
  rw [Nat.gcd_rec,h,Nat.gcd_one_left]

theorem small_multiple_impossible (a b k : Nat) (ha : a%2=1) (hb : 0<b)
    (hpow : 2^k ∣ b) (hbound : b < a*2^k) : ¬ a ∣ b := by
  intro hd
  obtain ⟨r, hr⟩ := hd
  have hcp := Nat.Coprime.pow_left k (odd_coprime_two a ha)
  have hrd : 2^k ∣ r := hcp.dvd_of_dvd_mul_left (hr ▸ hpow)
  have hp : 0 < r := by
    cases r with
    | zero => simp at hr; omega
    | succ r => omega
  have hge := Nat.le_of_dvd hp hrd
  have hf := Nat.mul_le_mul_left a hge
  omega

theorem final_order_sum (n a b : Nat) (hn : 8 ≤ n) (ha : a%2=1)
    (hb : 0<b) (hd : 2^(n/4+1) ∣ b)
    (hbelow : b ≤ prodSum n) (habove : n*fact n ≤ 4*a) : ¬ a ∣ a+b := by
  have hupper := upper_all n hn
  unfold Upper at hupper
  have h1 := Nat.mul_le_mul_left 4 hbelow
  have h2 := Nat.mul_le_mul_right (2^(n/4+1)) habove
  have h3 : 4*b < 4*(a*2^(n/4+1)) := by
    calc
      _ ≤ 4*prodSum n := h1
      _ < n*fact n*2^(n/4+1) := hupper
      _ ≤ (4*a)*2^(n/4+1) := h2
      _ = _ := by grind
  have h4 := Nat.lt_of_mul_lt_mul_left h3
  intro hh
  have h5 : a ∣ b := (Nat.dvd_add_iff_right (Nat.dvd_refl a)).mpr hh
  exact small_multiple_impossible a b (n/4+1) ha hb hd h4 h5

-- Literal long-cycle-class form of the theorem. The accompanying combinatorial
-- argument establishes the class partition, oddness of the even sum, its lower
-- bound from the marked-letter cycle, and the product-sum upper bound.
theorem cycle_class_nondivisibility (n : Nat) (cs : List LongClass) (hn : 8 ≤ n)
    (hv : ∀ c ∈ cs, ValidClass n c)
    (ha : evenCycleSum cs % 2=1) (hb : 0 < oddCycleSum cs)
    (hlower : n*fact n ≤ 4*evenCycleSum cs)
    (hupper : oddCycleSum cs ≤ prodSum n) :
    ¬ evenCycleSum cs ∣ evenCycleSum cs + oddCycleSum cs :=
  final_order_sum n _ _ hn ha hb (oddCycleSum_dvd n cs hv) hupper hlower

#print axioms ev_five
#print axioms od_five
#print axioms involution_dvd
#print axioms prod_ratio
#print axioms prod_four
#print axioms upper_all
#print axioms factorial_two
#print axioms long_arrangement_dvd
#print axioms oddContribution_dvd
#print axioms oddCycleSum_dvd
#print axioms final_order_sum
#print axioms cycle_class_nondivisibility

end SymmetricPsi85
