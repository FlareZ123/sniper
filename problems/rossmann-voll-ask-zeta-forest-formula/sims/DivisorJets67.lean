import Std

/- An elementary substitute for the primitive-root obstruction in Q10.5.
   Integer coefficients are obtained by clearing all rational denominators.
   No complex analysis or polynomial library is required. -/
namespace DivisorJets67

def peval : List Int → Int → Int
  | [], _ => 0
  | a :: as, x => a + x * peval as x

def pneg : List Int → List Int := List.map Int.neg

def padd : List Int → List Int → List Int
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a+b) :: padd p q

def mono (d : Nat) (c : Int) : List Int := List.replicate d 0 ++ [c]

theorem peval_neg (p : List Int) (x : Int) : peval (pneg p) x = -peval p x := by
  induction p with
  | nil => simp [peval, pneg]
  | cons a p ih => simp [peval, pneg] at *; rw [ih]; grind

theorem peval_add (p q : List Int) (x : Int) : peval (padd p q) x = peval p x + peval q x := by
  induction p generalizing q with
  | nil => simp [padd, peval]
  | cons a p ih => cases q with
    | nil => simp [padd, peval]
    | cons b q => simp [padd, peval, ih]; grind

theorem peval_mono (d : Nat) (c x : Int) : peval (mono d c) x = x^d * c := by
  induction d with
  | zero => simp [mono, peval]
  | succ d ih =>
    simp [mono, List.replicate_succ, peval] at *
    rw [ih, Int.pow_succ]; grind

-- At an integer root larger in absolute value than the constant coefficient,
-- that coefficient must vanish. Induction strips it from the polynomial.
theorem zero_of_unbounded_roots (p : List Int)
    (h : ∀ N : Nat, ∃ k : Nat, N ≤ k ∧ peval p (Int.ofNat k) = 0) :
    ∀ x : Int, peval p x = 0 := by
  induction p with
  | nil => simp [peval]
  | cons a p ih =>
    have ha : a = 0 := by
      obtain ⟨k, hk, hz⟩ := h (a.natAbs+1)
      change a + (Int.ofNat k) * peval p (Int.ofNat k) = 0 at hz
      have hm : (Int.ofNat k) * peval p (Int.ofNat k) = -a := by omega
      have hh := congrArg Int.natAbs hm
      rw [Int.natAbs_mul, Int.natAbs_neg] at hh
      change k * (peval p (Int.ofNat k)).natAbs = a.natAbs at hh
      by_cases hn : a = 0
      · exact hn
      · have hapos : 0 < a.natAbs := by
          by_cases h0 : a.natAbs = 0
          · exact False.elim (hn (Int.natAbs_eq_zero.mp h0))
          · omega
        have hp : 0 < (peval p (Int.ofNat k)).natAbs := by
          by_cases h0 : (peval p (Int.ofNat k)).natAbs = 0
          · rw [h0, Nat.mul_zero] at hh; omega
          · omega
        have hle := Nat.le_mul_of_pos_right k hp
        omega
    have hp : ∀ N : Nat, ∃ k : Nat, N ≤ k ∧ peval p (Int.ofNat k) = 0 := by
      intro N
      obtain ⟨k,hk,hz⟩ := h (N+1)
      change a + (Int.ofNat k) * peval p (Int.ofNat k) = 0 at hz
      rw [ha, Int.zero_add] at hz
      rcases Int.mul_eq_zero.mp hz with hz | hz
      · have : k = 0 := Int.ofNat_eq_zero.mp hz; omega
      · exact ⟨k, by omega, hz⟩
    intro x
    simp [peval, ha, ih hp x]

theorem equal_of_unbounded_roots (p q : List Int)
    (h : ∀ N : Nat, ∃ k : Nat, N ≤ k ∧ peval p (Int.ofNat k) = peval q (Int.ofNat k)) :
    ∀ x : Int, peval p x = peval q x := by
  have hz : ∀ N : Nat, ∃ k : Nat, N ≤ k ∧ peval (padd p (pneg q)) (Int.ofNat k) = 0 := by
    intro N
    obtain ⟨k,hk,he⟩ := h N
    exact ⟨k,hk, by rw [peval_add, peval_neg, he]; omega⟩
  intro x
  have h0 := zero_of_unbounded_roots _ hz x
  rw [peval_add, peval_neg] at h0
  omega

def dsum (c : Nat → Int) : Nat → Nat → Int
  | 0, _ => 0
  | n+1, k => dsum c n k + if (n+1) ∣ k then c (n+1) else 0

def period : Nat → Nat
  | 0 => 1
  | n+1 => period n * (n+1)

theorem period_pos (n : Nat) : 0 < period n := by
  induction n with
  | zero => decide
  | succ n ih => simp [period, Nat.mul_pos ih (Nat.succ_pos n)]

theorem period_dvd (n b : Nat) (hb : 1 ≤ b) (hbn : b ≤ n) : b ∣ period n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : b = n+1
    · subst b; exact Nat.dvd_mul_left _ _
    · exact Nat.dvd_trans (ih (by omega)) (Nat.dvd_mul_right _ _)

theorem dsum_shift (c : Nat → Int) (N k L m : Nat)
    (h : ∀ b : Nat, 1 ≤ b → b ≤ N → b ∣ L) :
    dsum c N (k+L*m) = dsum c N k := by
  induction N with
  | zero => rfl
  | succ N ih =>
    have hdiv : N+1 ∣ L*m := Nat.dvd_trans (h (N+1) (by omega) (by omega)) (Nat.dvd_mul_right _ _)
    have hi := Nat.dvd_add_iff_left (m := k) hdiv
    rw [dsum, dsum, ih (by intro b h1 h2; exact h b h1 (by omega))]
    by_cases hd : N+1 ∣ k
    · rw [ite_eq_left hd, ite_eq_left (hi.mp hd)]
    · rw [ite_eq_right hd, ite_eq_right (fun h => hd (hi.mpr h))]

theorem dsum_at_one (c : Nat → Int) (N : Nat) (h : 1 ≤ N) : dsum c N 1 = c 1 := by
  induction N with
  | zero => omega
  | succ N ih =>
    cases N with
    | zero => simp [dsum]
    | succ N =>
      rw [dsum, ite_eq_right (by intro h; have := Nat.le_of_dvd (by decide : 0 < 1) h; omega), ih (by omega), Int.add_zero]

theorem dsum_truncate (c : Nat → Int) (N k : Nat) (hk : 0 < k) (hle : k ≤ N) :
    dsum c N k = dsum c k k := by
  induction N with
  | zero => omega
  | succ N ih =>
    by_cases h : k = N+1
    · subst k; rfl
    · rw [dsum, ite_eq_right (by intro hd; have := Nat.le_of_dvd hk hd; omega), Int.add_zero, ih (by omega)]

theorem dsum_single (c : Nat → Int) (N k : Nat) (hN : 1 ≤ N)
    (h : ∀ b, 2 ≤ b → b ≤ N → c b = 0) : dsum c N k = c 1 := by
  induction N with
  | zero => omega
  | succ N ih =>
    cases N with
    | zero => simp [dsum]
    | succ N =>
      rw [dsum, ih (by omega) (by intro b h1 h2; exact h b h1 (by omega)), h (N+1+1) (by omega) (by omega)]
      split <;> simp

theorem dsum_constant_forces_zero (c : Nat → Int) (N : Nat)
    (h : ∀ k : Nat, 1 ≤ k → dsum c N k = c 1) :
    ∀ b : Nat, 2 ≤ b → b ≤ N → c b = 0 := by
  intro b
  induction b using Nat.strongRecOn with
  | ind b ih =>
    intro hb hN
    obtain ⟨m, hm⟩ : ∃ m : Nat, b = m+1 := ⟨b-1, by omega⟩
    have hh := h b (by omega)
    rw [dsum_truncate c N b (by omega) hN, hm, dsum, ite_eq_left (Nat.dvd_refl _)] at hh
    have hs : dsum c m (m+1) = c 1 := dsum_single _ _ _ (by omega) (by
      intro j hj1 hj2; exact ih j (by omega) hj1 (by omega))
    rw [hs, ← hm] at hh
    omega

-- Main statement: if a finite weighted divisor sum times a monomial agrees
-- with any rational polynomial eventually (after clearing denominators),
-- every divisor weight other than the one at 1 vanishes.
theorem eventual_polynomial_forces_unit_divisor (c : Nat → Int) (N d K : Nat)
    (p : List Int) (hN : 1 ≤ N)
    (h : ∀ k : Nat, K ≤ k → peval p (Int.ofNat k) = (Int.ofNat k)^d * dsum c N k) :
    ∀ b : Nat, 2 ≤ b → b ≤ N → c b = 0 := by
  let L := period N
  have hL : 0 < L := period_pos _
  have hdvd : ∀ b : Nat, 1 ≤ b → b ≤ N → b ∣ L := period_dvd N
  have hu : ∀ M : Nat, ∃ k : Nat, M ≤ k ∧ peval p (Int.ofNat k) = peval (mono d (c 1)) (Int.ofNat k) := by
    intro M
    let m := M+K+1
    let k := 1+L*m
    have hle : m ≤ L*m := Nat.le_mul_of_pos_left _ hL
    have hK : K ≤ k := by dsimp [k,m] at *; omega
    have hM : M ≤ k := by dsimp [k,m] at *; omega
    refine ⟨k,hM,?_⟩
    rw [h k hK, peval_mono, dsum_shift c N 1 L m hdvd, dsum_at_one c N hN]
  have hp := equal_of_unbounded_roots p (mono d (c 1)) hu
  apply dsum_constant_forces_zero c N
  intro k hk
  let m := K+1
  let x := k+L*m
  have hle : m ≤ L*m := Nat.le_mul_of_pos_left _ hL
  have hK : K ≤ x := by dsimp [x,m] at *; omega
  have hx : 0 < x := by dsimp [x]; omega
  have he := hp (Int.ofNat x)
  rw [peval_mono, h x hK, dsum_shift c N k L m hdvd] at he
  have hp0 : (Int.ofNat x)^d ≠ 0 := Int.pow_ne_zero (Int.ofNat_ne_zero.mpr (by omega))
  have hh : (Int.ofNat x)^d * (dsum c N k - c 1) = 0 := by grind
  rcases Int.mul_eq_zero.mp hh with h0 | h0
  · exact False.elim (hp0 h0)
  · omega

#print axioms zero_of_unbounded_roots
#print axioms equal_of_unbounded_roots
#print axioms period_dvd
#print axioms dsum_shift
#print axioms dsum_constant_forces_zero
#print axioms eventual_polynomial_forces_unit_divisor

end DivisorJets67
