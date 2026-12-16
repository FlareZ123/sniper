import Std

namespace SparsePLRS59

def total (h : Nat → Int) : Nat → Int
  | 0 => 1
  | n+1 => total h n + h n

def gap (h : Nat → Int) (n : Nat) : Int := total h n - h n

theorem gap_succ (h : Nat → Int) (n : Nat) :
    gap h (n+1) = gap h n + 2 * h n - h (n+1) := by
  simp [gap, total]
  omega

theorem source_prefix (h : Nat → Int) (m : Nat) (_hm : 4 ≤ m)
    (h0 : h 0 = 1)
    (hs : ∀ n : Nat, n+1 < m → h (n+1) = h n + 1) :
    ∀ n : Nat, n < m → h n = (n : Int)+1 := by
  intro n
  induction n with
  | zero => intro _; simpa using h0
  | succ n ih =>
    intro hn
    rw [hs n (by omega), ih (by omega)]
    omega

theorem prefix_gap_twice (h : Nat → Int) (m : Nat) (hm : 4 ≤ m)
    (h0 : h 0 = 1)
    (hs : ∀ n : Nat, n+1 < m → h (n+1) = h n + 1) :
    ∀ n : Nat, n < m → 2 * gap h n = (n : Int)*((n : Int)-1) := by
  have hp := source_prefix h m hm h0 hs
  intro n
  induction n with
  | zero =>
    intro hn
    simp [gap, total, h0]
  | succ n ih =>
    intro hn
    have hn' : n < m := by omega
    rw [gap_succ, hp n hn', hp (n+1) (by omega)]
    rw [show ((n+1 : Nat) : Int) = (n : Int)+1 by omega]
    rw [show ((n : Int)+1) * (↑n + 1 - 1) =
        (↑n : Int) * (↑n - 1) + 2 * ↑n by
          simp [Int.add_mul, Int.mul_sub]
          omega]
    omega

theorem prefix_gap_step (h : Nat → Int) (m : Nat) (hm : 4 ≤ m)
    (h0 : h 0 = 1)
    (hs : ∀ n : Nat, n+1 < m → h (n+1) = h n + 1) :
    ∀ n : Nat, n+1 < m → gap h (n+1) = gap h n + (n : Int) := by
  intro n hn
  have hp := source_prefix h m hm h0 hs
  rw [gap_succ, hp n (by omega), hp (n+1) hn]
  omega

theorem source_gap_end (h : Nat → Int) (m : Nat) (hm : 4 ≤ m)
    (h0 : h 0 = 1)
    (hs : ∀ n : Nat, n+1 < m → h (n+1) = h n + 1)
    (he : h m = 1 + h (m-1) + ((m : Int)+1) * h 0) :
    h m = 2*((m : Int)+1) ∧ gap h m = gap h (m-1) - 2 := by
  have hp := source_prefix h m hm h0 hs
  have hprev : h (m-1) = (m : Int) := by
    rw [hp (m-1) (by omega)]
    omega
  have hend : h m = 2*((m : Int)+1) := by
    rw [he, hprev, h0, Int.mul_one]
    omega
  refine ⟨hend, ?_⟩
  have hg := gap_succ h (m-1)
  rw [show m-1+1=m by omega, hprev, hend] at hg
  omega

-- Exact signed tail recurrence derived from the source sequence, not assumed.
theorem source_tail_gap (h : Nat → Int) (m : Nat) (N : Int)
    (h0 : h 0 = 1)
    (hend : h m = 2*((m : Int)+1))
    (ht : ∀ t : Nat, h (m+1+t) =
      h (m+t) + ((m : Int)+1)*h (t+1) + N*h t) :
    ∀ t : Nat, gap h (m+1+t) =
      gap h (m+t) + ((m : Int)+1)*gap h (t+1) + N*gap h t - N := by
  have ht1 : total h 1 = 2 := by simp [total, h0]
  have inv : ∀ t : Nat,
      h (m+t) - ((m : Int)+1)*total h (t+1) - N*total h t = -N := by
    intro t
    induction t with
    | zero =>
      simp only [Nat.add_zero, total, h0] at *
      rw [hend]
      simp [Int.mul_one, Int.mul_add]
      omega
    | succ t ih =>
      rw [show m+t.succ = m+1+t by omega, ht t,
        show t.succ+1 = (t+1)+1 by omega, total, total]
      rw [show total h (t+1) = total h t + h t by rfl] at ih
      simp only [Int.mul_add] at ih ⊢
      omega
  intro t
  have hi := inv t
  rw [gap, gap, gap, gap, ht t,
    show m+1+t = (m+t)+1 by omega, total]
  simp only [Int.mul_sub]
  omega

-- Nonnegative prefix and the exact e=2 signed recurrence suffice.
theorem exact_threshold (b : Nat → Int) (m : Nat) (N : Int)
    (hm : 4 ≤ m) (hN : 1 ≤ N)
    (b0 : b 0 = 0) (b1 : b 1 = 0)
    (b2 : b 2 = 1) (b3 : b 3 = 3)
    (bp : ∀ n : Nat, 2 ≤ n → n ≤ m → 1 ≤ b n)
    (bt : ∀ t : Nat, b (m+1+t) =
      b (m+t) + ((m : Int)+1)*b (t+1) + N*b t - N) :
    (∀ n : Nat, 0 ≤ b n) ↔
      (N ≤ b m ∧ 2*N ≤ b m + ((m : Int)+1)) := by
  have e0 : b (m+1) = b m - N := by
    have hh := bt 0
    simp [b0, b1] at hh
    omega
  have e1 : b (m+2) = b m + ((m : Int)+1) - 2*N := by
    have hh := bt 1
    simp [b1, b2] at hh
    rw [e0] at hh
    rw [show m+1+1=m+2 by omega] at hh
    omega
  constructor
  · intro h
    have h0 := h (m+1)
    have h1 := h (m+2)
    omega
  · rintro ⟨h0,h1⟩
    have a0 : 0 ≤ b (m+1) := by omega
    have a1 : 0 ≤ b (m+2) := by omega
    have a2 : 3*((m : Int)+1) ≤ b (m+3) := by
      have hh := bt 2
      rw [show (2 : Nat)+1=3 by decide, b2, b3, Int.mul_one] at hh
      rw [Int.mul_comm ((m : Int)+1) 3] at hh
      rw [show m+1+2=m+3 by omega] at hh
      omega
    have a3 : 3*((m : Int)+1)+2*N ≤ b (m+4) := by
      have hh := bt 3
      have hb4 := bp 4 (by omega) hm
      have hmul := Int.mul_nonneg (show 0 ≤ (m : Int)+1 by omega)
        (show 0 ≤ b 4 by omega)
      rw [show m+1+3=m+4 by omega, show (3 : Nat)+1=4 by decide, b3] at hh
      rw [Int.mul_comm N 3] at hh
      omega
    have mid : ∀ t : Nat, 3 ≤ t → t ≤ m →
        3*((m : Int)+1)+2*N ≤ b (m+1+t) := by
      intro t
      induction t with
      | zero => omega
      | succ t ih =>
        intro h3 ht
        by_cases ht3 : t+1=3
        · rw [show t+1=3 by omega, show m+1+3=m+4 by omega]
          exact a3
        · have prev := ih (by omega) (by omega)
          have hh := bt (t+1)
          have hp1 := bp (t+1) (by omega) ht
          have hp2 : 0 ≤ b (t+1+1) := by
            by_cases hz : t+1=m
            · rw [hz]; exact a0
            · have := bp (t+1+1) (by omega) (by omega)
              omega
          have hm1 := Int.mul_nonneg (show 0 ≤ (m : Int)+1 by omega) hp2
          have hn1 := Int.mul_nonneg (show 0 ≤ N by omega)
            (show 0 ≤ b (t+1)-1 by omega)
          rw [Int.mul_sub, Int.mul_one] at hn1
          rw [show m+(t+1)=m+1+t by omega] at hh
          omega
    have z0 := mid m (by omega) (by omega)
    have z1 : 3*((m : Int)+1)+N ≤ b (m+1+(m+1)) := by
      have hh := bt (m+1)
      have hm1 := Int.mul_nonneg (show 0 ≤ (m : Int)+1 by omega) a1
      have hn1 := Int.mul_nonneg (show 0 ≤ N by omega) a0
      rw [show m+(m+1)=m+1+m by omega, show m+1+1=m+2 by omega] at hh
      omega
    have z2 : 3*((m : Int)+1) ≤ b (m+1+(m+2)) := by
      have hh := bt (m+2)
      have hpos : 0 ≤ b (m+3) := by omega
      have hm1 := Int.mul_nonneg (show 0 ≤ (m : Int)+1 by omega) hpos
      have hn1 := Int.mul_nonneg (show 0 ≤ N by omega) a1
      rw [show m+(m+2)=m+1+(m+1) by omega, show m+2+1=m+3 by omega] at hh
      omega
    have pos : ∀ n : Nat, m+3 ≤ n → 3*((m : Int)+1) ≤ b n := by
      intro n
      induction n using Nat.strongRecOn with
      | ind n ih =>
        intro hn
        by_cases hlt : n ≤ 2*m+3
        · let t := n-(m+1)
          have hn' : n=m+1+t := by dsimp [t]; omega
          have ht : 2 ≤ t := by dsimp [t]; omega
          by_cases h2 : t=2
          · rw [hn', h2, show m+1+2=m+3 by omega]
            exact a2
          by_cases htm : t≤m
          · have hh := mid t (by omega) htm
            rw [hn']
            omega
          by_cases h1 : t=m+1
          · rw [hn', h1]
            omega
          · have h2' : t=m+2 := by dsimp [t] at *; omega
            rw [hn', h2']
            exact z2
        · let t := n-(m+1)
          have hn' : n=m+1+t := by dsimp [t]; omega
          have hprev := ih (m+t) (by omega) (by omega)
          have ht0 := ih t (by omega) (by omega)
          have ht1 := ih (t+1) (by omega) (by omega)
          have hm1 := Int.mul_nonneg (show 0 ≤ (m : Int)+1 by omega)
            (show 0 ≤ b (t+1) by omega)
          have hn1 := Int.mul_nonneg (show 0 ≤ N by omega)
            (show 0 ≤ b t-1 by omega)
          rw [Int.mul_sub, Int.mul_one] at hn1
          rw [hn', bt t]
          omega
    intro n
    by_cases hn : n ≤ m
    · by_cases hz : n=0
      · rw [hz, b0]; omega
      by_cases ho : n=1
      · rw [ho, b1]; omega
      have := bp n (by omega) hn
      omega
    by_cases ha : n=m+1
    · rw [ha]; exact a0
    by_cases hb : n=m+2
    · rw [hb]; exact a1
    have := pos n (by omega)
    omega

theorem literal_exact_threshold (h : Nat → Int) (m : Nat) (N : Int)
    (hm : 4 ≤ m) (hN : 1 ≤ N)
    (h0 : h 0 = 1)
    (hs : ∀ n : Nat, n+1 < m → h (n+1) = h n + 1)
    (he : h m = 1 + h (m-1) + ((m : Int)+1) * h 0)
    (ht : ∀ t : Nat, h (m+1+t) =
      h (m+t) + ((m : Int)+1)*h (t+1) + N*h t) :
    (∀ n : Nat, 0 ≤ gap h n) ↔
      (N ≤ gap h m ∧ 2*N ≤ gap h m+((m : Int)+1)) := by
  have hg := prefix_gap_step h m hm h0 hs
  have hend := source_gap_end h m hm h0 hs he
  have b0 : gap h 0=0 := by simp [gap,total,h0]
  have b1 : gap h 1=0 := by have hh := hg 0 (by omega); change gap h 1 = gap h 0 + 0 at hh; omega
  have b2 : gap h 2=1 := by have hh := hg 1 (by omega); change gap h 2 = gap h 1 + 1 at hh; omega
  have b3 : gap h 3=3 := by have hh := hg 2 (by omega); change gap h 3 = gap h 2 + 2 at hh; omega
  have bprefix : ∀ n : Nat, 3 ≤ n → n<m → 3 ≤ gap h n := by
    intro n
    induction n with
    | zero => omega
    | succ n ih =>
      intro h3 hn
      by_cases hh : n=2
      · rw [show n+1=3 by omega]; omega
      · have := ih (by omega) (by omega)
        have := hg n hn
        omega
  have bp : ∀ n : Nat, 2≤n → n≤m → 1≤gap h n := by
    intro n hn hn'
    by_cases heq : n=2
    · rw [heq]; omega
    by_cases heq : n=m
    · rw [heq, hend.2]
      have := bprefix (m-1) (by omega) (by omega)
      omega
    have := bprefix n (by omega) (by omega)
    omega
  exact exact_threshold (gap h) m N hm hN b0 b1 b2 b3 bp
    (source_tail_gap h m N h0 hend.1 ht)

-- The endpoint is determined by the literal startup, without division.
theorem endpoint_formula (h : Nat → Int) (m : Nat) (hm : 4 ≤ m)
    (h0 : h 0 = 1)
    (hs : ∀ n : Nat, n+1 < m → h (n+1) = h n + 1)
    (he : h m = 1 + h (m-1) + ((m : Int)+1) * h 0) :
    2 * gap h m = ((m : Int)-1)*((m : Int)-2)-4 := by
  have he' := (source_gap_end h m hm h0 hs he).2
  have hp := prefix_gap_twice h m hm h0 hs (m-1) (by omega)
  rw [show ((m-1 : Nat):Int) = (m:Int)-1 by omega] at hp
  rw [show (m:Int)-1-1=(m:Int)-2 by omega] at hp
  omega

theorem literal_closed_threshold (h : Nat → Int) (m : Nat) (N : Int)
    (hm : 4 ≤ m) (hN : 1 ≤ N)
    (h0 : h 0 = 1)
    (hs : ∀ n : Nat, n+1 < m → h (n+1) = h n + 1)
    (he : h m = 1 + h (m-1) + ((m : Int)+1) * h 0)
    (ht : ∀ t : Nat, h (m+1+t) =
      h (m+t) + ((m : Int)+1)*h (t+1) + N*h t) :
    (∀ n : Nat, 0 ≤ gap h n) ↔
      (2*N ≤ ((m : Int)-1)*((m : Int)-2)-4 ∧
       4*N ≤ ((m : Int)-1)*((m : Int)-2)-4+2*((m:Int)+1)) := by
  have hf := endpoint_formula h m hm h0 hs he
  rw [literal_exact_threshold h m N hm hN h0 hs he ht]
  omega

theorem quadratic_lt_dyadic (m : Nat) (hm : 4 ≤ m) :
    (m : Int)*(m : Int)+(m : Int)+2 < 2*(2 : Int)^m := by
  induction m with
  | zero => omega
  | succ n ih =>
    by_cases hn : n=3
    · subst n
      decide
    have old := ih (by omega)
    rw [show ((n+1 : Nat):Int)=(n:Int)+1 by omega, Int.pow_succ]
    have hpos := Int.mul_nonneg (show 0 ≤ (n:Int) by omega)
      (show 0 ≤ (n:Int)-1 by omega)
    rw [Int.mul_sub, Int.mul_one] at hpos
    simp only [Int.add_mul, Int.mul_add, Int.mul_one, Int.one_mul]
    omega

-- For the sparse family C(1/2)<1 is exactly this integer inequality.
-- The positive root of C(1/rho)=1 is >1 and <2 by monotonicity (prose).
theorem strict_dyadic_residual (m : Nat) (N : Int) (hm : 4 ≤ m)
    (hbound : 2*N ≤ ((m : Int)-1)*((m : Int)-2)-4) :
    2*((m : Int)+1)+N < (2 : Int)^m := by
  have hq := quadratic_lt_dyadic m hm
  have hid : ((m : Int)-1)*((m : Int)-2)-4+4*((m:Int)+1) =
      (m:Int)*(m:Int)+(m:Int)+2 := by
    simp only [Int.sub_mul, Int.mul_sub, Int.one_mul]
    omega
  omega

#print axioms endpoint_formula
#print axioms literal_closed_threshold
#print axioms quadratic_lt_dyadic
#print axioms strict_dyadic_residual


#print axioms source_tail_gap
#print axioms exact_threshold
#print axioms literal_exact_threshold
#print axioms prefix_gap_twice

end SparsePLRS59
