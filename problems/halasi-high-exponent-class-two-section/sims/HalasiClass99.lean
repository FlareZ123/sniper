import Std

namespace HalasiClass99

-- A kernel row starts at coordinate 2. Each factor in the kernel
-- polynomial T-I shifts it by at least p positions.
inductive ShiftPath (p : Nat) : Nat → Nat → Nat → Prop where
  | nil (s : Nat) : ShiftPath p 0 s s
  | cons {k s t u : Nat} : ShiftPath p k s t → t + p ≤ u → ShiftPath p (k+1) s u

theorem shiftPath_lower {p k s t : Nat} (h : ShiftPath p k s t) : s + p*k ≤ t := by
  induction h with
  | nil => simp
  | cons _ hstep ih => rw [Nat.mul_succ]; omega

theorem row_cutoff {p k c s t : Nat} (hk : 1 ≤ k)
    (hc : c+p ≤ p*k) (hs : 2 ≤ s) (ht : t ≤ c+1)
    (h : ShiftPath p (k-1) s t) : False := by
  have hlow := shiftPath_lower h
  have hpk : p * (k-1) + p = p*k := by
    have he : k-1+1=k := by omega
    calc
      p*(k-1)+p = p*(k-1+1) := by rw [Nat.mul_succ]
      _ = p*k := by rw [he]
  omega

theorem power_cutoff {p r c s t : Nat} (hp : 2 ≤ p) (hr : 2 ≤ r)
    (hc : c+p ≤ p^r) (hs : 2 ≤ s) (ht : t ≤ c+1)
    (h : ShiftPath p (p^(r-1)-1) s t) : False := by
  have hk : 1 ≤ p^(r-1) := Nat.one_le_pow _ _ (by omega)
  have he : r-1+1=r := by omega
  have hpow : p^r = p^(r-1)*p := by
    calc
      p^r = p^(r-1+1) := congrArg (fun n => p^n) he.symm
      _ = p^(r-1)*p := Nat.pow_succ p (r-1)
  rw [hpow, Nat.mul_comm] at hc
  exact row_cutoff hk hc hs ht h

-- Explicit F4 = F2[w]/(w^2+w+1), binary encoding a0+2*a1.
abbrev F4 := Fin 4
def f4 (n : Nat) : F4 := ⟨n % 4, Nat.mod_lt _ (by decide)⟩
def plus (a b : F4) : F4 := f4 (a.val ^^^ b.val)
def times (a b : F4) : F4 :=
  let a0 := a.val % 2
  let a1 := a.val / 2
  let b0 := b.val % 2
  let b1 := b.val / 2
  f4 ((a0*b0+a1*b1)%2 + 2*((a0*b1+a1*b0+a1*b1)%2))
def sq (a : F4) : F4 := times a a
def det (a b : F4) : F4 := plus (times a (sq b)) (times b (sq a))
def leading (a b : F4) : Nat → F4
  | 0 => det a b
  | j+1 => times (leading a b j) (sq a)

theorem moore_F4 : ∀ a b : Fin 4, a ≠ f4 0 → b ≠ f4 0 → a ≠ b → det a b ≠ f4 0 := by decide

theorem mul_ne_zero_F4 : ∀ a b : Fin 4, a ≠ f4 0 → b ≠ f4 0 → times a b ≠ f4 0 := by decide

theorem repeated_F4 (a b : F4) (ha : a ≠ f4 0) (hb : b ≠ f4 0) (hab : a ≠ b) :
    ∀ j : Nat, leading a b j ≠ f4 0 := by
  intro j
  induction j with
  | zero => exact moore_F4 a b ha hb hab
  | succ j ih => exact mul_ne_zero_F4 _ _ ih (mul_ne_zero_F4 _ _ ha ha)

-- At p=2, r=3, c=6 the new construction has class exactly seven;
-- its kernel row vanishes at the fourth power by the general bound.
theorem binary_class6_cutoff {s t : Nat} (hs : 2 ≤ s) (ht : t ≤ 7)
    (h : ShiftPath 2 3 s t) : False :=
  power_cutoff (p := 2) (r := 3) (c := 6) (by decide) (by decide) (by decide) hs ht h

theorem binary_class7_bracket (a b : F4) (ha : a ≠ f4 0) (hb : b ≠ f4 0) (hab : a ≠ b) :
    leading a b 5 ≠ f4 0 := repeated_F4 a b ha hb hab 5

#print axioms shiftPath_lower
#print axioms row_cutoff
#print axioms power_cutoff
#print axioms moore_F4
#print axioms mul_ne_zero_F4
#print axioms repeated_F4
#print axioms binary_class6_cutoff
#print axioms binary_class7_bracket
end HalasiClass99
