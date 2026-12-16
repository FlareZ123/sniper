import Std

namespace SquareColorBudget10

/-! Arithmetic and finite transition certificates for random square-coloring
repairs. The manuscript proves the general forest-coloring distribution and
relative-domination construction analytically. -/

def colors : List (Fin 4) := [0,1,2,3]
def nextColors (a b : Fin 4) : List (Fin 4) :=
  colors.filter (fun c => c != a && c != b)

theorem next_two : ∀ a b : Fin 4, a ≠ b → (nextColors a b).length = 2 := by decide
theorem next_mem : ∀ a b c : Fin 4, c ∈ nextColors a b ↔ c ≠ a ∧ c ≠ b := by decide
theorem next_hit_count : ∀ a b c : Fin 4, a ≠ b →
    ((nextColors a b).filter (fun x => x == c)).length =
      1 - (if c = a then 1 else 0) - (if c = b then 1 else 0) := by decide

-- Denominator 2^k; p_k is num k / den k, with p_0=p_1=0 and
-- p_(k+2)=(1-p_(k+1)-p_k)/2.
def den (k : Nat) : Int := 2^k
def num : Nat → Int
  | 0 => 0
  | 1 => 0
  | k+2 => den (k+1) - num (k+1) - 2*num k

theorem den_pos (k : Nat) : 0 < den k := by
  unfold den
  exact Int.pow_pos (by decide : (0 : Int) < 2)

theorem den_succ (k : Nat) : den (k+1) = 2*den k := by
  simp [den, Int.pow_succ, Int.mul_comm]

theorem num_step (k : Nat) : num (k+2) = den (k+1) - num (k+1) - 2*num k := by
  rfl

def stable (k : Nat) : Prop := den k ≤ 5*num k ∧ 10*num k ≤ 3*den k

theorem stable_step (k : Nat) (h0 : stable k) (h1 : stable (k+1)) : stable (k+2) := by
  unfold stable at *
  have hd0 := den_succ k
  have hd1 := den_succ (k+1)
  change den (k+2) = 2*den (k+1) at hd1
  have hs := num_step k
  omega

theorem stable_tail (k : Nat) : stable (k+6) ∧ stable (k+7) := by
  induction k with
  | zero => unfold stable; decide
  | succ k ih =>
    have h := stable_step (k+6) ih.1 ih.2
    exact ⟨ih.2, h⟩

theorem stable_ge (k : Nat) (h : 6 ≤ k) : stable k := by
  have he : k-6+6=k := by omega
  rw [← he]
  exact (stable_tail (k-6)).1

-- Certified global minima over arbitrary matching distance d >= 2.
-- The first is p_d >= 1/8; the others certify (i+j)*p_d + i*j*p_(d+1).
theorem low01 (d : Nat) (hd : 2 ≤ d) : den d ≤ 8*num d := by
  by_cases h : d < 6
  · have hc : d=2 ∨ d=3 ∨ d=4 ∨ d=5 := by omega
    rcases hc with h|h|h|h <;> subst d <;> decide
  · have hs := stable_ge d (by omega)
    have hp := den_pos d
    unfold stable at hs
    omega

theorem low11 (d : Nat) (hd : 2 ≤ d) :
    9*den (d+1) ≤ 16*(4*num d + num (d+1)) := by
  by_cases h : d < 6
  · have hc : d=2 ∨ d=3 ∨ d=4 ∨ d=5 := by omega
    rcases hc with h|h|h|h <;> subst d <;> decide
  · have h0 := stable_ge d (by omega)
    have h1 := stable_ge (d+1) (by omega)
    have hp := den_pos d
    have he := den_succ d
    unfold stable at *
    omega

theorem low12 (d : Nat) (hd : 2 ≤ d) :
    den (d+1) ≤ 6*num d + 2*num (d+1) := by
  by_cases h : d < 6
  · have hc : d=2 ∨ d=3 ∨ d=4 ∨ d=5 := by omega
    rcases hc with h|h|h|h <;> subst d <;> decide
  · have h0 := stable_ge d (by omega)
    have h1 := stable_ge (d+1) (by omega)
    have he := den_succ d
    unfold stable at *
    omega

theorem low22 (d : Nat) (hd : 2 ≤ d) :
    3*den (d+1) ≤ 2*(8*num d + 4*num (d+1)) := by
  by_cases h : d < 6
  · have hc : d=2 ∨ d=3 ∨ d=4 ∨ d=5 := by omega
    rcases hc with h|h|h|h <;> subst d <;> decide
  · have h0 := stable_ge d (by omega)
    have h1 := stable_ge (d+1) (by omega)
    have hp := den_pos d
    have he := den_succ d
    unfold stable at *
    omega

-- The exact identity for the sum of repair counts is checked locally on
-- all finite missing-color subsets (encoded as Boolean predicates).
def count (p : Fin 4 → Bool) : Nat := (colors.filter p).length

theorem repair_union_budget (p q : Fin 4 → Bool) (a b : Fin 4)
    (ha : p a = false) (hb : q b = false) :
    count (fun x => (p x && x != b) || (q x && x != a)) +
      (if p b then 1 else 0) + (if q a then 1 else 0) +
      count (fun x => p x && q x) = count p + count q := by
  -- Reduce to 4 individual Boolean identities and add.
  have localId (x : Fin 4) :
      (if (p x && x != b) || (q x && x != a) then 1 else 0 : Nat) +
        (if p x && x == b then 1 else 0) +
        (if q x && x == a then 1 else 0) +
        (if p x && q x then 1 else 0) =
        (if p x then 1 else 0) + (if q x then 1 else 0) := by
    by_cases hxa : x = a
    · subst x
      simp [ha]
    · by_cases hxb : x = b
      · subst x
        simp [hb]
      · cases hp : p x <;> cases hq : q x <;> simp_all
  have h1 := localId 0
  have h2 := localId 1
  have h3 := localId 2
  have h4 := localId 3
  -- Count of a Boolean condition on an explicitly enumerated Fin 4.
  have sumCount (f : Fin 4 → Bool) : count f =
      (if f 0 then 1 else 0)+(if f 1 then 1 else 0)+
      (if f 2 then 1 else 0)+(if f 3 then 1 else 0) := by
    unfold count colors
    cases h0 : f 0 <;> cases h1 : f 1 <;> cases h2 : f 2 <;> cases h3 : f 3 <;> simp [h0,h1,h2,h3]
  have single (f : Fin 4 → Bool) (x : Fin 4) :
      count (fun y => f y && y == x) = if f x then 1 else 0 := by
    have hc : x=0 ∨ x=1 ∨ x=2 ∨ x=3 := by omega
    rcases hc with h|h|h|h <;> subst x <;> rw [sumCount] <;> simp
  have s1 := single p b
  have s2 := single q a
  rw [← s1, ← s2]
  simp only [sumCount] at *
  omega

-- Aggregate exact rational savings and sufficient weighted-budget criterion.
theorem budget (n D q m01 m02 m11 m12 m22 : Nat)
    (hD : D = m01+2*m02+2*m11+3*m12+4*m22)
    (hc : 64*q+2*m01+4*m02+9*m11+16*m12+24*m22 ≤ 16*(n+D))
    (hB : 118*D ≤ 48*n+65*m11+130*m12+208*m22) :
    13*q ≤ 4*n+D := by omega

theorem low_deficit (n D q m01 m02 m11 m12 m22 : Nat)
    (hD : D = m01+2*m02+2*m11+3*m12+4*m22)
    (hc : 64*q+2*m01+4*m02+9*m11+16*m12+24*m22 ≤ 16*(n+D))
    (h : 59*D ≤ 24*n) : 13*q ≤ 4*n+D := by
  exact budget n D q m01 m02 m11 m12 m22 hD hc (by omega)

-- If q <= 3n/8 via the obstruction-free clique completion, a positive
-- weighted score is possible only in the intermediate deficit band.
theorem intermediate_band (n D q m01 m02 m11 m12 m22 : Nat)
    (hD : D = m01+2*m02+2*m11+3*m12+4*m22)
    (hc : 64*q+2*m01+4*m02+9*m11+16*m12+24*m22 ≤ 16*(n+D))
    (hHSY : 8*q ≤ 3*n) (hpos : 4*n+D < 13*q) :
    24*n < 59*D ∧ 8*D < 7*n ∧
      48*n+65*m11+130*m12+208*m22 < 118*D := by
  omega

#print axioms next_two
#print axioms stable_tail
#print axioms low01
#print axioms low11
#print axioms low12
#print axioms low22
#print axioms repair_union_budget
#print axioms budget
#print axioms intermediate_band

end SquareColorBudget10
