import Std
namespace MinimalTail25

-- A labeled block (8k+6, 8k+5, 8k+4), with binary subset index.
def baseDigit (i : Fin 8) : Nat := #[0,6,5,11,4,10,9,15][i]
def pop (i : Fin 8) : Nat := #[0,1,1,2,1,2,2,3][i]
def digit (k : Nat) (i : Fin 8) : Nat := baseDigit i + 8*k*pop i

theorem residue_base_injective : ∀ i j : Fin 8, baseDigit i % 8 = baseDigit j % 8 → i = j := by decide

theorem residue_base_surjective : ∀ r : Fin 8, ∃ i : Fin 8, baseDigit i % 8 = r.val := by decide

theorem digit_residue (k : Nat) (i : Fin 8) : digit k i % 8 = baseDigit i % 8 := by
  simp [digit, Nat.add_mod, Nat.mul_mod]

theorem digit_residue_injective (k : Nat) (i j : Fin 8) (h : digit k i % 8 = digit k j % 8) : i = j := by
  rw [digit_residue, digit_residue] at h
  exact residue_base_injective i j h

-- Least significant block comes first; reverse the usual ordered pref.
def pref (k : Nat) : List (Fin 8) → Nat
  | [] => 0
  | d :: ds => digit k d + 8*pref k ds

theorem prefix_injective (k : Nat) (xs ys : List (Fin 8))
    (hlen : xs.length = ys.length) (h : pref k xs = pref k ys) : xs = ys := by
  induction xs generalizing ys with
  | nil => simpa using hlen.symm
  | cons x xs ih =>
    cases ys with
    | nil => simp at hlen
    | cons y ys =>
      have hr := congrArg (fun n : Nat => n % 8) h
      simp [pref, Nat.add_mod] at hr
      have he := digit_residue_injective k x y hr
      subst y
      simp [pref] at h
      have ht : pref k xs = pref k ys := by omega
      have hlen' : xs.length = ys.length := by simpa using hlen
      simp [ih ys hlen' ht]

theorem integer_residue (k : Nat) (r : Int) : ∃ i : Fin 8, (digit k i : Int) % 8 = r % 8 := by
  let r0 : Fin 8 := ⟨(r % 8).toNat, by omega⟩
  obtain ⟨i, hi⟩ := residue_base_surjective r0
  have h := digit_residue k i
  refine ⟨i, ?_⟩
  simp [r0] at hi
  omega

theorem pref_residues (k n : Nat) (r : Int) :
    ∃ xs : List (Fin 8), xs.length = n ∧ ∃ c : Int, (pref k xs : Int) = r + 8^n*c := by
  induction n generalizing r with
  | zero =>
    refine ⟨[],rfl,-r,?_⟩
    simp [pref]; omega
  | succ n ih =>
    obtain ⟨i, hi⟩ := integer_residue k r
    let s := (r - (digit k i : Int))/8
    have hs : r = (digit k i : Int)+8*s := by dsimp [s]; omega
    obtain ⟨xs,hl,c,hc⟩ := ih s
    refine ⟨i::xs,by simp [hl],c,?_⟩
    simp [pref, hc, Int.pow_succ]
    grind

-- The denominator-cleared tail, ordering, gap and strict shifted inequality
-- for the whole family (not merely k=0).
theorem family_arithmetic (k : Nat) :
  0 < 8*k+4 ∧ 8*k+4 < 8*k+5 ∧ 8*k+5 < 8*k+6 ∧
  8*k+6 < 8*(8*k+4) ∧
  (8*k+6)+(8*k+5)+(8*k+4) = 24*k+15 ∧
  24*k+15 < 7*(8*k+4) ∧
  7*(8*k+6) < 7*(8*k+4)+(24*k+15) := by omega

theorem exact_bound_example : 15 < 3*7 := by decide

-- Each term is larger than the shifted tail for the reverse example;
-- common denominator 60, in block units.
theorem converse_five_arithmetic :
  12*60 > 116*4 ∧ 8*60 > 71*4 ∧ 3*60 > 41*4 ∧
  2*60 > 26*4 ∧ 60 > 59 ∧ 116 < 8*15 := by decide

-- Exact rational certificate of the parameter inequalities for sparse insertions.
theorem sparse_arithmetic (u t : Rat) (hlo : (55:Rat)/56 < u) (hhi : u < (5:Rat)/4)
    ( _ht : 0 ≤ t) (hbound : t ≤ u/15) :
    (3:Rat)/4 < u ∧ u < 2 ∧
    u+5/3+t < 3 ∧ (5:Rat)/3+t < 2 ∧ (11:Rat)/12+t < u := by
  grind

theorem sparse_uninserted (u t : Rat) (hhi : u < (5:Rat)/4) (ht : t ≤ 4*u/15) :
    (5:Rat)/3+t < 2 ∧ (5:Rat)/3+t-3/4 < 2 := by grind

#print axioms residue_base_injective
#print axioms residue_base_surjective
#print axioms digit_residue
#print axioms digit_residue_injective
#print axioms prefix_injective
#print axioms integer_residue
#print axioms pref_residues
#print axioms family_arithmetic
#print axioms exact_bound_example
#print axioms converse_five_arithmetic
#print axioms sparse_arithmetic
#print axioms sparse_uninserted
end MinimalTail25
