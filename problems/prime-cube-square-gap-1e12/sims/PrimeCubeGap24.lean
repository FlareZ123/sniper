import Std

namespace PrimeCubeGap24

def prime (n : Nat) : Prop := 2 <= n ∧ ∀ d : Nat, d ∣ n → d = 1 ∨ d = n

def gap (p q : Nat) : Nat := (p^3 - q^2) + (q^2 - p^3)

def certifiedRoot (n r : Nat) : Prop := r*r <= n ∧ n < (r+1)*(r+1)

theorem root_unique {n r s : Nat} (hr : certifiedRoot n r) (hs : certifiedRoot n s) : r = s := by
  obtain ⟨hrl,hru⟩ := hr
  obtain ⟨hsl,hsu⟩ := hs
  by_cases h : r = s
  · exact h
  cases Nat.lt_or_gt_of_ne h with
  | inl hlt =>
    have hm := Nat.mul_self_le_mul_self (show r+1 <= s by omega)
    omega
  | inr hgt =>
    have hm := Nat.mul_self_le_mul_self (show s+1 <= r by omega)
    omega

theorem exact_sqrt_certificate (n : Nat) : certifiedRoot n n.sqrt := by
  exact ⟨Nat.sqrt_le n,Nat.lt_succ_sqrt n⟩

-- If the root is at least 1e9, every square other than the two neighbors
-- is farther than 49600. Thus a composite near square does not hide a
-- qualifying farther prime square.
theorem neighboring_only {n r q : Nat} (hr : certifiedRoot n r)
    (hrmin : 1000000000 <= r)
    (hg : (n - q*q) + (q*q - n) <= 49600) : q = r ∨ q = r+1 := by
  obtain ⟨hl,hu⟩ := hr
  by_cases h : q = r ∨ q = r+1
  · exact h
  have hcase : q+1 <= r ∨ r+2 <= q := by omega
  cases hcase with
  | inl hle =>
    have h1 := Nat.mul_self_le_mul_self hle
    have he : (q+1)*(q+1) = q*q+2*q+1 := by simp [Nat.add_mul,Nat.mul_add]; omega
    by_cases hq : q < 49600
    · have hq2 := Nat.mul_self_le_mul_self (show q <= 49600 by omega)
      have hr2 := Nat.mul_self_le_mul_self hrmin
      omega
    · omega
  | inr hle =>
    have h1 := Nat.mul_self_le_mul_self hle
    have he : (r+2)*(r+2) = (r+1)*(r+1)+2*r+3 := by
      simp [Nat.add_mul,Nat.mul_add]; omega
    omega

theorem cube_root_min {p r : Nat} (hp : 1000000 <= p)
    (hr : certifiedRoot (p^3) r) : 1000000000 <= r := by
  obtain ⟨_,hu⟩ := hr
  by_cases h : 1000000000 <= r
  · exact h
  have h1 := Nat.mul_self_le_mul_self (show r+1 <= 1000000000 by omega)
  have h2 := Nat.pow_le_pow_left hp 3
  change 1000000000000000000 <= p^3 at h2
  omega

theorem prime_from_bounded_divisors {n b : Nat} (hn : 2 <= n)
    (hb : n < (b+1)*(b+1))
    (hc : ∀ d : Nat, 2 <= d → d <= b → n % d ≠ 0) : prime n := by
  refine ⟨hn, ?_⟩
  intro d hd
  obtain ⟨e,he⟩ := hd
  have hdpos : 0 < d := by
    by_cases hz : d = 0
    · simp [hz] at he; omega
    · omega
  have hepos : 0 < e := by
    by_cases hz : e = 0
    · simp [hz] at he; omega
    · omega
  by_cases hd1 : d = 1
  · exact Or.inl hd1
  by_cases he1 : e = 1
  · exact Or.inr (by simpa [he1] using he.symm)
  have hsmall : d <= b ∨ e <= b := by
    by_cases h : d <= b ∨ e <= b
    · exact h
    have hm := Nat.mul_le_mul (show b+1 <= d by omega) (show b+1 <= e by omega)
    omega
  exfalso
  cases hsmall with
  | inl hs =>
    exact hc d (by omega) hs (Nat.mod_eq_zero_of_dvd ⟨e,he⟩)
  | inr hs =>
    exact hc e (by omega) hs (Nat.mod_eq_zero_of_dvd ⟨d,by simpa [Nat.mul_comm] using he⟩)

-- The literal adjacent-prime problem is equivalent to minimizing across
-- all prime q, provided an attained pair is the nearest integer below.
def lowerAdjacent (p q : Nat) : Prop := prime q ∧ q^2 < p^3 ∧
  ∀ s : Nat, prime s → s^2 < p^3 → s <= q

def upperAdjacent (p q : Nat) : Prop := prime q ∧ p^3 < q^2 ∧
  ∀ s : Nat, prime s → p^3 < s^2 → q <= s

theorem floor_prime_adjacent {p q : Nat} (hp : prime q)
    (hl : q*q < p^3) (hu : p^3 < (q+1)*(q+1)) : lowerAdjacent p q := by
  refine ⟨hp, by simpa [Nat.pow_two] using hl, ?_⟩
  intro s _ hs
  by_cases h : s <= q
  · exact h
  have hm := Nat.mul_self_le_mul_self (show q+1 <= s by omega)
  simp [Nat.pow_two] at hs
  omega

-- Trial division in small kernel-decided chunks. The chunk proof only
-- asserts concrete arithmetic, never the global large C++ sweep.
def chunkOK (n start len : Nat) : Bool :=
  (List.range len).all fun i => n % (start+i) != 0

theorem chunkOK_sound {n start len d : Nat} (h : chunkOK n start len = true)
    (hl : start <= d) (hu : d < start+len) : n % d ≠ 0 := by
  have hm : d-start ∈ List.range len := List.mem_range.mpr (by omega)
  have h2 := (List.all_eq_true.mp h) (d-start) hm
  have he : start + (d-start) = d := by omega
  simpa [he, bne_iff_ne] using h2

-- Source formula: universal lower bound plus an attained lower-adjacent
-- pair. The untrusted external search is an explicit hypothesis, not an axiom.
def searchCertificate : Prop := ∀ p q : Nat, 1000000 <= p → p <= 1000000000000 →
  prime p → prime q → gap p q <= 49600 → p = 1587809 ∧ q = 2000771023

-- The complete reduction of a two-neighbor search to the literal pair problem.
theorem two_neighbor_certificate
    (h : ∀ p r q : Nat, 1000000 <= p → p <= 1000000000000 → prime p → prime q →
      certifiedRoot (p^3) r → (q = r ∨ q = r+1) → gap p q <= 49600 →
      p = 1587809 ∧ q = 2000771023) : searchCertificate := by
  intro p q hp hP hprime hq hg
  let r := Nat.sqrt (p^3)
  have hr : certifiedRoot (p^3) r := exact_sqrt_certificate _
  have hrmin := cube_root_min hp hr
  have hnear := neighboring_only hr hrmin (by simpa [gap,Nat.pow_two] using hg)
  exact h p r q hp hP hprime hq hr hnear hg

end PrimeCubeGap24

namespace PrimeCubeGap24

def NoDiv (n lo hi : Nat) : Prop := ∀ d, lo <= d → d < hi → n % d ≠ 0

theorem chunk_interval {n lo len : Nat} (h : chunkOK n lo len = true) :
    NoDiv n lo (lo+len) := by
  intro d hl hu
  exact chunkOK_sound h hl hu

theorem interval_join {n lo mid hi : Nat} (h1 : NoDiv n lo mid) (h2 : NoDiv n mid hi) :
    NoDiv n lo hi := by
  intro d hl hu
  by_cases h : d < mid
  · exact h1 d hl h
  · exact h2 d (by omega) hu

set_option maxRecDepth 8192
set_option maxHeartbeats 0
private theorem p_chunk0 : NoDiv 1587809 2 514 :=
  chunk_interval (n := 1587809) (lo := 2) (len := 512) (by decide)
private theorem p_chunk1 : NoDiv 1587809 514 1026 :=
  chunk_interval (n := 1587809) (lo := 514) (len := 512) (by decide)
private theorem p_chunk2 : NoDiv 1587809 1026 1261 :=
  chunk_interval (n := 1587809) (lo := 1026) (len := 235) (by decide)
private theorem p_join0_0 : NoDiv 1587809 2 1026 := interval_join p_chunk0 p_chunk1
private theorem p_join1_0 : NoDiv 1587809 2 1261 := interval_join p_join0_0 p_chunk2
theorem incumbent_p_prime : prime 1587809 :=
  prime_from_bounded_divisors (b := 1260) (by decide) (by decide) (by
    intro d hl hu; exact p_join1_0 d hl (by omega))
private theorem q_chunk0 : NoDiv 2000771023 2 514 :=
  chunk_interval (n := 2000771023) (lo := 2) (len := 512) (by decide)
private theorem q_chunk1 : NoDiv 2000771023 514 1026 :=
  chunk_interval (n := 2000771023) (lo := 514) (len := 512) (by decide)
private theorem q_chunk2 : NoDiv 2000771023 1026 1538 :=
  chunk_interval (n := 2000771023) (lo := 1026) (len := 512) (by decide)
private theorem q_chunk3 : NoDiv 2000771023 1538 2050 :=
  chunk_interval (n := 2000771023) (lo := 1538) (len := 512) (by decide)
private theorem q_chunk4 : NoDiv 2000771023 2050 2562 :=
  chunk_interval (n := 2000771023) (lo := 2050) (len := 512) (by decide)
private theorem q_chunk5 : NoDiv 2000771023 2562 3074 :=
  chunk_interval (n := 2000771023) (lo := 2562) (len := 512) (by decide)
private theorem q_chunk6 : NoDiv 2000771023 3074 3586 :=
  chunk_interval (n := 2000771023) (lo := 3074) (len := 512) (by decide)
private theorem q_chunk7 : NoDiv 2000771023 3586 4098 :=
  chunk_interval (n := 2000771023) (lo := 3586) (len := 512) (by decide)
private theorem q_chunk8 : NoDiv 2000771023 4098 4610 :=
  chunk_interval (n := 2000771023) (lo := 4098) (len := 512) (by decide)
private theorem q_chunk9 : NoDiv 2000771023 4610 5122 :=
  chunk_interval (n := 2000771023) (lo := 4610) (len := 512) (by decide)
private theorem q_chunk10 : NoDiv 2000771023 5122 5634 :=
  chunk_interval (n := 2000771023) (lo := 5122) (len := 512) (by decide)
private theorem q_chunk11 : NoDiv 2000771023 5634 6146 :=
  chunk_interval (n := 2000771023) (lo := 5634) (len := 512) (by decide)
private theorem q_chunk12 : NoDiv 2000771023 6146 6658 :=
  chunk_interval (n := 2000771023) (lo := 6146) (len := 512) (by decide)
private theorem q_chunk13 : NoDiv 2000771023 6658 7170 :=
  chunk_interval (n := 2000771023) (lo := 6658) (len := 512) (by decide)
private theorem q_chunk14 : NoDiv 2000771023 7170 7682 :=
  chunk_interval (n := 2000771023) (lo := 7170) (len := 512) (by decide)
private theorem q_chunk15 : NoDiv 2000771023 7682 8194 :=
  chunk_interval (n := 2000771023) (lo := 7682) (len := 512) (by decide)
private theorem q_chunk16 : NoDiv 2000771023 8194 8706 :=
  chunk_interval (n := 2000771023) (lo := 8194) (len := 512) (by decide)
private theorem q_chunk17 : NoDiv 2000771023 8706 9218 :=
  chunk_interval (n := 2000771023) (lo := 8706) (len := 512) (by decide)
private theorem q_chunk18 : NoDiv 2000771023 9218 9730 :=
  chunk_interval (n := 2000771023) (lo := 9218) (len := 512) (by decide)
private theorem q_chunk19 : NoDiv 2000771023 9730 10242 :=
  chunk_interval (n := 2000771023) (lo := 9730) (len := 512) (by decide)
private theorem q_chunk20 : NoDiv 2000771023 10242 10754 :=
  chunk_interval (n := 2000771023) (lo := 10242) (len := 512) (by decide)
private theorem q_chunk21 : NoDiv 2000771023 10754 11266 :=
  chunk_interval (n := 2000771023) (lo := 10754) (len := 512) (by decide)
private theorem q_chunk22 : NoDiv 2000771023 11266 11778 :=
  chunk_interval (n := 2000771023) (lo := 11266) (len := 512) (by decide)
private theorem q_chunk23 : NoDiv 2000771023 11778 12290 :=
  chunk_interval (n := 2000771023) (lo := 11778) (len := 512) (by decide)
private theorem q_chunk24 : NoDiv 2000771023 12290 12802 :=
  chunk_interval (n := 2000771023) (lo := 12290) (len := 512) (by decide)
private theorem q_chunk25 : NoDiv 2000771023 12802 13314 :=
  chunk_interval (n := 2000771023) (lo := 12802) (len := 512) (by decide)
private theorem q_chunk26 : NoDiv 2000771023 13314 13826 :=
  chunk_interval (n := 2000771023) (lo := 13314) (len := 512) (by decide)
private theorem q_chunk27 : NoDiv 2000771023 13826 14338 :=
  chunk_interval (n := 2000771023) (lo := 13826) (len := 512) (by decide)
private theorem q_chunk28 : NoDiv 2000771023 14338 14850 :=
  chunk_interval (n := 2000771023) (lo := 14338) (len := 512) (by decide)
private theorem q_chunk29 : NoDiv 2000771023 14850 15362 :=
  chunk_interval (n := 2000771023) (lo := 14850) (len := 512) (by decide)
private theorem q_chunk30 : NoDiv 2000771023 15362 15874 :=
  chunk_interval (n := 2000771023) (lo := 15362) (len := 512) (by decide)
private theorem q_chunk31 : NoDiv 2000771023 15874 16386 :=
  chunk_interval (n := 2000771023) (lo := 15874) (len := 512) (by decide)
private theorem q_chunk32 : NoDiv 2000771023 16386 16898 :=
  chunk_interval (n := 2000771023) (lo := 16386) (len := 512) (by decide)
private theorem q_chunk33 : NoDiv 2000771023 16898 17410 :=
  chunk_interval (n := 2000771023) (lo := 16898) (len := 512) (by decide)
private theorem q_chunk34 : NoDiv 2000771023 17410 17922 :=
  chunk_interval (n := 2000771023) (lo := 17410) (len := 512) (by decide)
private theorem q_chunk35 : NoDiv 2000771023 17922 18434 :=
  chunk_interval (n := 2000771023) (lo := 17922) (len := 512) (by decide)
private theorem q_chunk36 : NoDiv 2000771023 18434 18946 :=
  chunk_interval (n := 2000771023) (lo := 18434) (len := 512) (by decide)
private theorem q_chunk37 : NoDiv 2000771023 18946 19458 :=
  chunk_interval (n := 2000771023) (lo := 18946) (len := 512) (by decide)
private theorem q_chunk38 : NoDiv 2000771023 19458 19970 :=
  chunk_interval (n := 2000771023) (lo := 19458) (len := 512) (by decide)
private theorem q_chunk39 : NoDiv 2000771023 19970 20482 :=
  chunk_interval (n := 2000771023) (lo := 19970) (len := 512) (by decide)
private theorem q_chunk40 : NoDiv 2000771023 20482 20994 :=
  chunk_interval (n := 2000771023) (lo := 20482) (len := 512) (by decide)
private theorem q_chunk41 : NoDiv 2000771023 20994 21506 :=
  chunk_interval (n := 2000771023) (lo := 20994) (len := 512) (by decide)
private theorem q_chunk42 : NoDiv 2000771023 21506 22018 :=
  chunk_interval (n := 2000771023) (lo := 21506) (len := 512) (by decide)
private theorem q_chunk43 : NoDiv 2000771023 22018 22530 :=
  chunk_interval (n := 2000771023) (lo := 22018) (len := 512) (by decide)
private theorem q_chunk44 : NoDiv 2000771023 22530 23042 :=
  chunk_interval (n := 2000771023) (lo := 22530) (len := 512) (by decide)
private theorem q_chunk45 : NoDiv 2000771023 23042 23554 :=
  chunk_interval (n := 2000771023) (lo := 23042) (len := 512) (by decide)
private theorem q_chunk46 : NoDiv 2000771023 23554 24066 :=
  chunk_interval (n := 2000771023) (lo := 23554) (len := 512) (by decide)
private theorem q_chunk47 : NoDiv 2000771023 24066 24578 :=
  chunk_interval (n := 2000771023) (lo := 24066) (len := 512) (by decide)
private theorem q_chunk48 : NoDiv 2000771023 24578 25090 :=
  chunk_interval (n := 2000771023) (lo := 24578) (len := 512) (by decide)
private theorem q_chunk49 : NoDiv 2000771023 25090 25602 :=
  chunk_interval (n := 2000771023) (lo := 25090) (len := 512) (by decide)
private theorem q_chunk50 : NoDiv 2000771023 25602 26114 :=
  chunk_interval (n := 2000771023) (lo := 25602) (len := 512) (by decide)
private theorem q_chunk51 : NoDiv 2000771023 26114 26626 :=
  chunk_interval (n := 2000771023) (lo := 26114) (len := 512) (by decide)
private theorem q_chunk52 : NoDiv 2000771023 26626 27138 :=
  chunk_interval (n := 2000771023) (lo := 26626) (len := 512) (by decide)
private theorem q_chunk53 : NoDiv 2000771023 27138 27650 :=
  chunk_interval (n := 2000771023) (lo := 27138) (len := 512) (by decide)
private theorem q_chunk54 : NoDiv 2000771023 27650 28162 :=
  chunk_interval (n := 2000771023) (lo := 27650) (len := 512) (by decide)
private theorem q_chunk55 : NoDiv 2000771023 28162 28674 :=
  chunk_interval (n := 2000771023) (lo := 28162) (len := 512) (by decide)
private theorem q_chunk56 : NoDiv 2000771023 28674 29186 :=
  chunk_interval (n := 2000771023) (lo := 28674) (len := 512) (by decide)
private theorem q_chunk57 : NoDiv 2000771023 29186 29698 :=
  chunk_interval (n := 2000771023) (lo := 29186) (len := 512) (by decide)
private theorem q_chunk58 : NoDiv 2000771023 29698 30210 :=
  chunk_interval (n := 2000771023) (lo := 29698) (len := 512) (by decide)
private theorem q_chunk59 : NoDiv 2000771023 30210 30722 :=
  chunk_interval (n := 2000771023) (lo := 30210) (len := 512) (by decide)
private theorem q_chunk60 : NoDiv 2000771023 30722 31234 :=
  chunk_interval (n := 2000771023) (lo := 30722) (len := 512) (by decide)
private theorem q_chunk61 : NoDiv 2000771023 31234 31746 :=
  chunk_interval (n := 2000771023) (lo := 31234) (len := 512) (by decide)
private theorem q_chunk62 : NoDiv 2000771023 31746 32258 :=
  chunk_interval (n := 2000771023) (lo := 31746) (len := 512) (by decide)
private theorem q_chunk63 : NoDiv 2000771023 32258 32770 :=
  chunk_interval (n := 2000771023) (lo := 32258) (len := 512) (by decide)
private theorem q_chunk64 : NoDiv 2000771023 32770 33282 :=
  chunk_interval (n := 2000771023) (lo := 32770) (len := 512) (by decide)
private theorem q_chunk65 : NoDiv 2000771023 33282 33794 :=
  chunk_interval (n := 2000771023) (lo := 33282) (len := 512) (by decide)
private theorem q_chunk66 : NoDiv 2000771023 33794 34306 :=
  chunk_interval (n := 2000771023) (lo := 33794) (len := 512) (by decide)
private theorem q_chunk67 : NoDiv 2000771023 34306 34818 :=
  chunk_interval (n := 2000771023) (lo := 34306) (len := 512) (by decide)
private theorem q_chunk68 : NoDiv 2000771023 34818 35330 :=
  chunk_interval (n := 2000771023) (lo := 34818) (len := 512) (by decide)
private theorem q_chunk69 : NoDiv 2000771023 35330 35842 :=
  chunk_interval (n := 2000771023) (lo := 35330) (len := 512) (by decide)
private theorem q_chunk70 : NoDiv 2000771023 35842 36354 :=
  chunk_interval (n := 2000771023) (lo := 35842) (len := 512) (by decide)
private theorem q_chunk71 : NoDiv 2000771023 36354 36866 :=
  chunk_interval (n := 2000771023) (lo := 36354) (len := 512) (by decide)
private theorem q_chunk72 : NoDiv 2000771023 36866 37378 :=
  chunk_interval (n := 2000771023) (lo := 36866) (len := 512) (by decide)
private theorem q_chunk73 : NoDiv 2000771023 37378 37890 :=
  chunk_interval (n := 2000771023) (lo := 37378) (len := 512) (by decide)
private theorem q_chunk74 : NoDiv 2000771023 37890 38402 :=
  chunk_interval (n := 2000771023) (lo := 37890) (len := 512) (by decide)
private theorem q_chunk75 : NoDiv 2000771023 38402 38914 :=
  chunk_interval (n := 2000771023) (lo := 38402) (len := 512) (by decide)
private theorem q_chunk76 : NoDiv 2000771023 38914 39426 :=
  chunk_interval (n := 2000771023) (lo := 38914) (len := 512) (by decide)
private theorem q_chunk77 : NoDiv 2000771023 39426 39938 :=
  chunk_interval (n := 2000771023) (lo := 39426) (len := 512) (by decide)
private theorem q_chunk78 : NoDiv 2000771023 39938 40450 :=
  chunk_interval (n := 2000771023) (lo := 39938) (len := 512) (by decide)
private theorem q_chunk79 : NoDiv 2000771023 40450 40962 :=
  chunk_interval (n := 2000771023) (lo := 40450) (len := 512) (by decide)
private theorem q_chunk80 : NoDiv 2000771023 40962 41474 :=
  chunk_interval (n := 2000771023) (lo := 40962) (len := 512) (by decide)
private theorem q_chunk81 : NoDiv 2000771023 41474 41986 :=
  chunk_interval (n := 2000771023) (lo := 41474) (len := 512) (by decide)
private theorem q_chunk82 : NoDiv 2000771023 41986 42498 :=
  chunk_interval (n := 2000771023) (lo := 41986) (len := 512) (by decide)
private theorem q_chunk83 : NoDiv 2000771023 42498 43010 :=
  chunk_interval (n := 2000771023) (lo := 42498) (len := 512) (by decide)
private theorem q_chunk84 : NoDiv 2000771023 43010 43522 :=
  chunk_interval (n := 2000771023) (lo := 43010) (len := 512) (by decide)
private theorem q_chunk85 : NoDiv 2000771023 43522 44034 :=
  chunk_interval (n := 2000771023) (lo := 43522) (len := 512) (by decide)
private theorem q_chunk86 : NoDiv 2000771023 44034 44546 :=
  chunk_interval (n := 2000771023) (lo := 44034) (len := 512) (by decide)
private theorem q_chunk87 : NoDiv 2000771023 44546 44730 :=
  chunk_interval (n := 2000771023) (lo := 44546) (len := 184) (by decide)
private theorem q_join0_0 : NoDiv 2000771023 2 1026 := interval_join q_chunk0 q_chunk1
private theorem q_join0_1 : NoDiv 2000771023 1026 2050 := interval_join q_chunk2 q_chunk3
private theorem q_join0_2 : NoDiv 2000771023 2050 3074 := interval_join q_chunk4 q_chunk5
private theorem q_join0_3 : NoDiv 2000771023 3074 4098 := interval_join q_chunk6 q_chunk7
private theorem q_join0_4 : NoDiv 2000771023 4098 5122 := interval_join q_chunk8 q_chunk9
private theorem q_join0_5 : NoDiv 2000771023 5122 6146 := interval_join q_chunk10 q_chunk11
private theorem q_join0_6 : NoDiv 2000771023 6146 7170 := interval_join q_chunk12 q_chunk13
private theorem q_join0_7 : NoDiv 2000771023 7170 8194 := interval_join q_chunk14 q_chunk15
private theorem q_join0_8 : NoDiv 2000771023 8194 9218 := interval_join q_chunk16 q_chunk17
private theorem q_join0_9 : NoDiv 2000771023 9218 10242 := interval_join q_chunk18 q_chunk19
private theorem q_join0_10 : NoDiv 2000771023 10242 11266 := interval_join q_chunk20 q_chunk21
private theorem q_join0_11 : NoDiv 2000771023 11266 12290 := interval_join q_chunk22 q_chunk23
private theorem q_join0_12 : NoDiv 2000771023 12290 13314 := interval_join q_chunk24 q_chunk25
private theorem q_join0_13 : NoDiv 2000771023 13314 14338 := interval_join q_chunk26 q_chunk27
private theorem q_join0_14 : NoDiv 2000771023 14338 15362 := interval_join q_chunk28 q_chunk29
private theorem q_join0_15 : NoDiv 2000771023 15362 16386 := interval_join q_chunk30 q_chunk31
private theorem q_join0_16 : NoDiv 2000771023 16386 17410 := interval_join q_chunk32 q_chunk33
private theorem q_join0_17 : NoDiv 2000771023 17410 18434 := interval_join q_chunk34 q_chunk35
private theorem q_join0_18 : NoDiv 2000771023 18434 19458 := interval_join q_chunk36 q_chunk37
private theorem q_join0_19 : NoDiv 2000771023 19458 20482 := interval_join q_chunk38 q_chunk39
private theorem q_join0_20 : NoDiv 2000771023 20482 21506 := interval_join q_chunk40 q_chunk41
private theorem q_join0_21 : NoDiv 2000771023 21506 22530 := interval_join q_chunk42 q_chunk43
private theorem q_join0_22 : NoDiv 2000771023 22530 23554 := interval_join q_chunk44 q_chunk45
private theorem q_join0_23 : NoDiv 2000771023 23554 24578 := interval_join q_chunk46 q_chunk47
private theorem q_join0_24 : NoDiv 2000771023 24578 25602 := interval_join q_chunk48 q_chunk49
private theorem q_join0_25 : NoDiv 2000771023 25602 26626 := interval_join q_chunk50 q_chunk51
private theorem q_join0_26 : NoDiv 2000771023 26626 27650 := interval_join q_chunk52 q_chunk53
private theorem q_join0_27 : NoDiv 2000771023 27650 28674 := interval_join q_chunk54 q_chunk55
private theorem q_join0_28 : NoDiv 2000771023 28674 29698 := interval_join q_chunk56 q_chunk57
private theorem q_join0_29 : NoDiv 2000771023 29698 30722 := interval_join q_chunk58 q_chunk59
private theorem q_join0_30 : NoDiv 2000771023 30722 31746 := interval_join q_chunk60 q_chunk61
private theorem q_join0_31 : NoDiv 2000771023 31746 32770 := interval_join q_chunk62 q_chunk63
private theorem q_join0_32 : NoDiv 2000771023 32770 33794 := interval_join q_chunk64 q_chunk65
private theorem q_join0_33 : NoDiv 2000771023 33794 34818 := interval_join q_chunk66 q_chunk67
private theorem q_join0_34 : NoDiv 2000771023 34818 35842 := interval_join q_chunk68 q_chunk69
private theorem q_join0_35 : NoDiv 2000771023 35842 36866 := interval_join q_chunk70 q_chunk71
private theorem q_join0_36 : NoDiv 2000771023 36866 37890 := interval_join q_chunk72 q_chunk73
private theorem q_join0_37 : NoDiv 2000771023 37890 38914 := interval_join q_chunk74 q_chunk75
private theorem q_join0_38 : NoDiv 2000771023 38914 39938 := interval_join q_chunk76 q_chunk77
private theorem q_join0_39 : NoDiv 2000771023 39938 40962 := interval_join q_chunk78 q_chunk79
private theorem q_join0_40 : NoDiv 2000771023 40962 41986 := interval_join q_chunk80 q_chunk81
private theorem q_join0_41 : NoDiv 2000771023 41986 43010 := interval_join q_chunk82 q_chunk83
private theorem q_join0_42 : NoDiv 2000771023 43010 44034 := interval_join q_chunk84 q_chunk85
private theorem q_join0_43 : NoDiv 2000771023 44034 44730 := interval_join q_chunk86 q_chunk87
private theorem q_join1_0 : NoDiv 2000771023 2 2050 := interval_join q_join0_0 q_join0_1
private theorem q_join1_1 : NoDiv 2000771023 2050 4098 := interval_join q_join0_2 q_join0_3
private theorem q_join1_2 : NoDiv 2000771023 4098 6146 := interval_join q_join0_4 q_join0_5
private theorem q_join1_3 : NoDiv 2000771023 6146 8194 := interval_join q_join0_6 q_join0_7
private theorem q_join1_4 : NoDiv 2000771023 8194 10242 := interval_join q_join0_8 q_join0_9
private theorem q_join1_5 : NoDiv 2000771023 10242 12290 := interval_join q_join0_10 q_join0_11
private theorem q_join1_6 : NoDiv 2000771023 12290 14338 := interval_join q_join0_12 q_join0_13
private theorem q_join1_7 : NoDiv 2000771023 14338 16386 := interval_join q_join0_14 q_join0_15
private theorem q_join1_8 : NoDiv 2000771023 16386 18434 := interval_join q_join0_16 q_join0_17
private theorem q_join1_9 : NoDiv 2000771023 18434 20482 := interval_join q_join0_18 q_join0_19
private theorem q_join1_10 : NoDiv 2000771023 20482 22530 := interval_join q_join0_20 q_join0_21
private theorem q_join1_11 : NoDiv 2000771023 22530 24578 := interval_join q_join0_22 q_join0_23
private theorem q_join1_12 : NoDiv 2000771023 24578 26626 := interval_join q_join0_24 q_join0_25
private theorem q_join1_13 : NoDiv 2000771023 26626 28674 := interval_join q_join0_26 q_join0_27
private theorem q_join1_14 : NoDiv 2000771023 28674 30722 := interval_join q_join0_28 q_join0_29
private theorem q_join1_15 : NoDiv 2000771023 30722 32770 := interval_join q_join0_30 q_join0_31
private theorem q_join1_16 : NoDiv 2000771023 32770 34818 := interval_join q_join0_32 q_join0_33
private theorem q_join1_17 : NoDiv 2000771023 34818 36866 := interval_join q_join0_34 q_join0_35
private theorem q_join1_18 : NoDiv 2000771023 36866 38914 := interval_join q_join0_36 q_join0_37
private theorem q_join1_19 : NoDiv 2000771023 38914 40962 := interval_join q_join0_38 q_join0_39
private theorem q_join1_20 : NoDiv 2000771023 40962 43010 := interval_join q_join0_40 q_join0_41
private theorem q_join1_21 : NoDiv 2000771023 43010 44730 := interval_join q_join0_42 q_join0_43
private theorem q_join2_0 : NoDiv 2000771023 2 4098 := interval_join q_join1_0 q_join1_1
private theorem q_join2_1 : NoDiv 2000771023 4098 8194 := interval_join q_join1_2 q_join1_3
private theorem q_join2_2 : NoDiv 2000771023 8194 12290 := interval_join q_join1_4 q_join1_5
private theorem q_join2_3 : NoDiv 2000771023 12290 16386 := interval_join q_join1_6 q_join1_7
private theorem q_join2_4 : NoDiv 2000771023 16386 20482 := interval_join q_join1_8 q_join1_9
private theorem q_join2_5 : NoDiv 2000771023 20482 24578 := interval_join q_join1_10 q_join1_11
private theorem q_join2_6 : NoDiv 2000771023 24578 28674 := interval_join q_join1_12 q_join1_13
private theorem q_join2_7 : NoDiv 2000771023 28674 32770 := interval_join q_join1_14 q_join1_15
private theorem q_join2_8 : NoDiv 2000771023 32770 36866 := interval_join q_join1_16 q_join1_17
private theorem q_join2_9 : NoDiv 2000771023 36866 40962 := interval_join q_join1_18 q_join1_19
private theorem q_join2_10 : NoDiv 2000771023 40962 44730 := interval_join q_join1_20 q_join1_21
private theorem q_join3_0 : NoDiv 2000771023 2 8194 := interval_join q_join2_0 q_join2_1
private theorem q_join3_1 : NoDiv 2000771023 8194 16386 := interval_join q_join2_2 q_join2_3
private theorem q_join3_2 : NoDiv 2000771023 16386 24578 := interval_join q_join2_4 q_join2_5
private theorem q_join3_3 : NoDiv 2000771023 24578 32770 := interval_join q_join2_6 q_join2_7
private theorem q_join3_4 : NoDiv 2000771023 32770 40962 := interval_join q_join2_8 q_join2_9
private theorem q_join4_0 : NoDiv 2000771023 2 16386 := interval_join q_join3_0 q_join3_1
private theorem q_join4_1 : NoDiv 2000771023 16386 32770 := interval_join q_join3_2 q_join3_3
private theorem q_join4_2 : NoDiv 2000771023 32770 44730 := interval_join q_join3_4 q_join2_10
private theorem q_join5_0 : NoDiv 2000771023 2 32770 := interval_join q_join4_0 q_join4_1
private theorem q_join6_0 : NoDiv 2000771023 2 44730 := interval_join q_join5_0 q_join4_2
theorem incumbent_q_prime : prime 2000771023 :=
  prime_from_bounded_divisors (b := 44729) (by decide) (by decide) (by
    intro d hl hu; exact q_join6_0 d hl (by omega))

theorem incumbent_gap : gap 1587809 2000771023 = 49600 := by decide

theorem incumbent_adjacent : lowerAdjacent 1587809 2000771023 :=
  floor_prime_adjacent incumbent_q_prime (by decide) (by decide)

-- Exclude zero-gap for primes without assuming unique factorization.
theorem prime_cube_not_square {p q : Nat} (hp : prime p) (hq : prime q) : p^3 ≠ q^2 := by
  intro he
  have hdiv : p ∣ q^2 := by
    rw [← he]
    exact ⟨p*p,by simp [Nat.pow_succ,Nat.mul_assoc]⟩
  -- A prime p dividing q*q divides q; use coprimality from p and q.
  by_cases h : p = q
  · subst q
    have hpos : 0 < p*p := Nat.mul_pos (by have := hp.1; omega) (by have := hp.1; omega)
    have hlt : p*p*1 < p*p*p := Nat.mul_lt_mul_of_pos_left (by have := hp.1; omega) hpos
    simp [Nat.pow_succ] at he
    simp at hlt
    omega
  · have hcop : Nat.Coprime p q := by
      unfold Nat.Coprime
      have hd1 := (hp.2 (Nat.gcd p q) (Nat.gcd_dvd_left p q))
      have hd2 := (hq.2 (Nat.gcd p q) (Nat.gcd_dvd_right p q))
      cases hd1 with
      | inl h1 => exact h1
      | inr h1 =>
        cases hd2 with
        | inl h2 => have := hp.1; omega
        | inr h2 => exact False.elim (h (h1.symm.trans h2))
    have hc2 : Nat.Coprime p (q^2) := hcop.pow_right 2
    have hp1 := Nat.Coprime.eq_one_of_dvd hc2 hdiv
    have := hp.1
    omega

-- All exact prime-pair gaps (hence both adjacent gaps) are >= 49600
-- conditional on the explicit external exhaustive-search predicate.
theorem literal_source_statement (h : searchCertificate) :
    (∀ p q : Nat, 1000000 <= p → p <= 1000000000000 → prime p → prime q →
      49600 <= gap p q) ∧
    (1000000 <= 1587809 ∧ 1587809 <= 1000000000000 ∧
      prime 1587809 ∧ lowerAdjacent 1587809 2000771023 ∧
      1587809^3 - 2000771023^2 = 49600) := by
  constructor
  · intro p q hp hP hprime hq
    by_cases h0 : 49600 <= gap p q
    · exact h0
    obtain ⟨he1,he2⟩ := h p q hp hP hprime hq (by omega)
    subst p; subst q
    rw [incumbent_gap]
    omega
  · exact ⟨by decide,by decide,incumbent_p_prime,incumbent_adjacent,by decide⟩

#print axioms root_unique
#print axioms exact_sqrt_certificate
#print axioms neighboring_only
#print axioms cube_root_min
#print axioms prime_from_bounded_divisors
#print axioms floor_prime_adjacent
#print axioms incumbent_p_prime
#print axioms incumbent_q_prime
#print axioms incumbent_gap
#print axioms incumbent_adjacent
#print axioms prime_cube_not_square
#print axioms two_neighbor_certificate
#print axioms literal_source_statement
end PrimeCubeGap24
