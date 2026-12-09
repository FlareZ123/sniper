import Lean

namespace Rainbow81

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

theorem choose_succ (n k : Nat) : choose n k ≤ choose (n+1) k := by
  cases k with
  | zero => simp [choose]
  | succ k => simp only [choose]; omega

theorem choose_mono {a b : Nat} (h : a ≤ b) (k : Nat) : choose a k ≤ choose b k := by
  induction h with
  | refl => exact Nat.le_refl _
  | step h ih => exact Nat.le_trans ih (choose_succ _ _)

def parityCount (t : Nat) : Nat → Nat
  | 0 => 1
  | 1 => t
  | k+2 => parityCount t k + choose t (k+2)

theorem parity_mono {a b : Nat} (h : a ≤ b) : ∀ k, parityCount a k ≤ parityCount b k
  | 0 => Nat.le_refl _
  | 1 => h
  | k+2 => Nat.add_le_add (parity_mono h k) (choose_mono h (k+2))

def cap (t k : Nat) : Nat := max (parityCount t k) (parityCount t (k-1))

theorem cap_mono {a b : Nat} (h : a ≤ b) (k : Nat) : cap a k ≤ cap b k := by
  unfold cap
  have h1 := parity_mono h k
  have h2 := parity_mono h (k-1)
  omega

theorem cap_bound {p t k B : Nat} (he : t % 2 = 0) (hb : B % 2 = 0)
    (hc : cap t k ≤ p) (hf : p < cap (B+2) k) : t ≤ B := by
  by_cases hn : t ≤ B
  · exact hn
  · have hh : B+2 ≤ t := by omega
    have hm := cap_mono hh k
    omega

theorem signed_bound {p t B : Nat} (he : t % 2 = 0) (hb : B % 2 = 0)
    (hs : t * (t-3) ≤ (p-1)/2)
    (hf : (p-1)/2 < (B+2)*(B+2-3)) : t ≤ B := by
  by_cases hn : t ≤ B
  · exact hn
  · have hh : B+2 ≤ t := by omega
    have hm := Nat.mul_le_mul hh (Nat.sub_le_sub_right hh 3)
    omega

theorem large_cutoff {p t : Nat} (hp : 6400 ≤ p)
    (hs : t*(t-3) ≤ (p-1)/2) : 110*t+6 < p := by
  by_cases hn : 110*t+6 < p
  · exact hn
  · have ht : 59 ≤ t := by omega
    have hm : t*56 ≤ t*(t-3) := Nat.mul_le_mul_left t (by omega)
    omega

-- All weights are counted in units of one quarter; the identities are
-- multiplied by 8 so no rational rounding is hidden.
theorem ledger7 (p m d q0 q2 q3 q4 q5 q6 q7 u A t0 t2 t3 t4 t5 t6 t7 : Nat)
    (hp : p = 2*m+d) (hd : 1 ≤ d)
    (hm : m = 4*q0+4*q2+6*q3+8*q4+10*q5+12*q6+14*q7+2*u)
    (h0 : t0 = 4*q2+6*q3+8*q4+10*q5+12*q6+14*q7+2*u)
    (h2 : t2 = 6*q3+8*q4+10*q5+12*q6+14*q7+2*u)
    (h3 : t3 = 8*q4+10*q5+12*q6+14*q7+2*u)
    (h4 : t4 = 10*q5+12*q6+14*q7+2*u)
    (h5 : t5 = 12*q6+14*q7+2*u)
    (h6 : t6 = 14*q7+2*u) (h7 : t7 = 2*u)
    (hr : 2*t0 ≤ 3*(d+1))
    (hA : A = 7*q0+9*q2+18*q3+32*q4+50*q5+72*q6+98*q7+32*u) :
    8*A ≤ 7*p+5+6*t2+8*t3+8*t4+8*t5+8*t6+72*t7 := by omega

theorem ledger2 (p m d q0 q2 u A t0 t2 : Nat)
    (hp : p = 2*m+d) (hd : 1 ≤ d)
    (hm : m = 4*q0+4*q2+2*u)
    (h0 : t0 = 4*q2+2*u) (h2 : t2 = 2*u)
    (hr : 2*t0 ≤ 3*(d+1))
    (hA : A = 7*q0+9*q2+32*u) :
    8*A ≤ 7*p+5+110*t2 := by omega

-- Four monotone endpoint rows cover the entire finite interval. Each row
-- uses the first forbidden even residual size B+2 for every stage.
theorem row1 (p t2 t3 t4 t5 t6 t7 : Nat)
    (hl : 1331 ≤ p) (hu : p ≤ 1399)
    (e2 : t2%2=0) (e3 : t3%2=0) (e4 : t4%2=0)
    (e5 : t5%2=0) (e6 : t6%2=0) (e7 : t7%2=0)
    (s2 : t2*(t2-3) ≤ (p-1)/2)
    (c3 : cap t3 3 ≤ p) (c4 : cap t4 4 ≤ p) (c5 : cap t5 5 ≤ p)
    (c6 : cap t6 6 ≤ p) (c7 : cap t7 7 ≤ p) :
    5+6*t2+8*t3+8*t4+8*t5+8*t6+72*t7 < p := by
  have b2 : t2 ≤ 26 := signed_bound e2 (by decide) s2 (by omega)
  have b3 : t3 ≤ 20 := cap_bound e3 (by decide) c3 (Nat.lt_of_le_of_lt hu (show 1399 < cap 22 3 by decide))
  have b4 : t4 ≤ 14 := cap_bound e4 (by decide) c4 (Nat.lt_of_le_of_lt hu (show 1399 < cap 16 4 by decide))
  have b5 : t5 ≤ 12 := cap_bound e5 (by decide) c5 (Nat.lt_of_le_of_lt hu (show 1399 < cap 14 5 by decide))
  have b6 : t6 ≤ 10 := cap_bound e6 (by decide) c6 (Nat.lt_of_le_of_lt hu (show 1399 < cap 12 6 by decide))
  have b7 : t7 ≤ 10 := cap_bound e7 (by decide) c7 (Nat.lt_of_le_of_lt hu (show 1399 < cap 12 7 by decide))
  omega

theorem row2 (p t2 t3 t4 t5 t6 t7 : Nat)
    (hl : 1401 ≤ p) (hu : p ≤ 1815)
    (e2 : t2%2=0) (e3 : t3%2=0) (e4 : t4%2=0)
    (e5 : t5%2=0) (e6 : t6%2=0) (e7 : t7%2=0)
    (s2 : t2*(t2-3) ≤ (p-1)/2)
    (c3 : cap t3 3 ≤ p) (c4 : cap t4 4 ≤ p) (c5 : cap t5 5 ≤ p)
    (c6 : cap t6 6 ≤ p) (c7 : cap t7 7 ≤ p) :
    5+6*t2+8*t3+8*t4+8*t5+8*t6+72*t7 < p := by
  have b2 : t2 ≤ 30 := signed_bound e2 (by decide) s2 (by omega)
  have b3 : t3 ≤ 22 := cap_bound e3 (by decide) c3 (Nat.lt_of_le_of_lt hu (show 1815 < cap 24 3 by decide))
  have b4 : t4 ≤ 14 := cap_bound e4 (by decide) c4 (Nat.lt_of_le_of_lt hu (show 1815 < cap 16 4 by decide))
  have b5 : t5 ≤ 12 := cap_bound e5 (by decide) c5 (Nat.lt_of_le_of_lt hu (show 1815 < cap 14 5 by decide))
  have b6 : t6 ≤ 12 := cap_bound e6 (by decide) c6 (Nat.lt_of_le_of_lt hu (show 1815 < cap 14 6 by decide))
  have b7 : t7 ≤ 10 := cap_bound e7 (by decide) c7 (Nat.lt_of_le_of_lt hu (show 1815 < cap 12 7 by decide))
  omega

theorem row3 (p t2 t3 t4 t5 t6 t7 : Nat)
    (hl : 1817 ≤ p) (hu : p ≤ 5035)
    (e2 : t2%2=0) (e3 : t3%2=0) (e4 : t4%2=0)
    (e5 : t5%2=0) (e6 : t6%2=0) (e7 : t7%2=0)
    (s2 : t2*(t2-3) ≤ (p-1)/2)
    (c3 : cap t3 3 ≤ p) (c4 : cap t4 4 ≤ p) (c5 : cap t5 5 ≤ p)
    (c6 : cap t6 6 ≤ p) (c7 : cap t7 7 ≤ p) :
    5+6*t2+8*t3+8*t4+8*t5+8*t6+72*t7 < p := by
  have b2 : t2 ≤ 50 := signed_bound e2 (by decide) s2 (by omega)
  have b3 : t3 ≤ 32 := cap_bound e3 (by decide) c3 (Nat.lt_of_le_of_lt hu (show 5035 < cap 34 3 by decide))
  have b4 : t4 ≤ 18 := cap_bound e4 (by decide) c4 (Nat.lt_of_le_of_lt hu (show 5035 < cap 20 4 by decide))
  have b5 : t5 ≤ 16 := cap_bound e5 (by decide) c5 (Nat.lt_of_le_of_lt hu (show 5035 < cap 18 5 by decide))
  have b6 : t6 ≤ 14 := cap_bound e6 (by decide) c6 (Nat.lt_of_le_of_lt hu (show 5035 < cap 16 6 by decide))
  have b7 : t7 ≤ 12 := cap_bound e7 (by decide) c7 (Nat.lt_of_le_of_lt hu (show 5035 < cap 14 7 by decide))
  omega

theorem row4 (p t2 t3 t4 t5 t6 t7 : Nat)
    (hl : 5037 ≤ p) (hu : p ≤ 6399)
    (e2 : t2%2=0) (e3 : t3%2=0) (e4 : t4%2=0)
    (e5 : t5%2=0) (e6 : t6%2=0) (e7 : t7%2=0)
    (s2 : t2*(t2-3) ≤ (p-1)/2)
    (c3 : cap t3 3 ≤ p) (c4 : cap t4 4 ≤ p) (c5 : cap t5 5 ≤ p)
    (c6 : cap t6 6 ≤ p) (c7 : cap t7 7 ≤ p) :
    5+6*t2+8*t3+8*t4+8*t5+8*t6+72*t7 < p := by
  have b2 : t2 ≤ 58 := signed_bound e2 (by decide) s2 (by omega)
  have b3 : t3 ≤ 34 := cap_bound e3 (by decide) c3 (Nat.lt_of_le_of_lt hu (show 6399 < cap 36 3 by decide))
  have b4 : t4 ≤ 20 := cap_bound e4 (by decide) c4 (Nat.lt_of_le_of_lt hu (show 6399 < cap 22 4 by decide))
  have b5 : t5 ≤ 16 := cap_bound e5 (by decide) c5 (Nat.lt_of_le_of_lt hu (show 6399 < cap 18 5 by decide))
  have b6 : t6 ≤ 14 := cap_bound e6 (by decide) c6 (Nat.lt_of_le_of_lt hu (show 6399 < cap 16 6 by decide))
  have b7 : t7 ≤ 14 := cap_bound e7 (by decide) c7 (Nat.lt_of_le_of_lt hu (show 6399 < cap 16 7 by decide))
  omega

theorem finite_cutoff (p t2 t3 t4 t5 t6 t7 : Nat)
    (hl : 1331 ≤ p) (hu : p < 6400) (ho : p%2=1)
    (e2 : t2%2=0) (e3 : t3%2=0) (e4 : t4%2=0)
    (e5 : t5%2=0) (e6 : t6%2=0) (e7 : t7%2=0)
    (s2 : t2*(t2-3) ≤ (p-1)/2)
    (c3 : cap t3 3 ≤ p) (c4 : cap t4 4 ≤ p) (c5 : cap t5 5 ≤ p)
    (c6 : cap t6 6 ≤ p) (c7 : cap t7 7 ≤ p) :
    5+6*t2+8*t3+8*t4+8*t5+8*t6+72*t7 < p := by
  if h1 : p ≤ 1399 then
    exact row1 p t2 t3 t4 t5 t6 t7 hl h1 e2 e3 e4 e5 e6 e7 s2 c3 c4 c5 c6 c7
  else if h2 : p ≤ 1815 then
    exact row2 p t2 t3 t4 t5 t6 t7 (by omega) h2 e2 e3 e4 e5 e6 e7 s2 c3 c4 c5 c6 c7
  else if h3 : p ≤ 5035 then
    exact row3 p t2 t3 t4 t5 t6 t7 (by omega) h3 e2 e3 e4 e5 e6 e7 s2 c3 c4 c5 c6 c7
  else
    exact row4 p t2 t3 t4 t5 t6 t7 (by omega) (by omega) e2 e3 e4 e5 e6 e7 s2 c3 c4 c5 c6 c7

#print axioms choose_mono
#print axioms cap_bound
#print axioms signed_bound
#print axioms large_cutoff
#print axioms ledger2
#print axioms ledger7
#print axioms finite_cutoff

end Rainbow81
