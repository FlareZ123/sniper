import Std

namespace RichSquareFree

variable {A : Type} (w : Nat → A)

def SquareAt (s p : Nat) : Prop := ∀ i < p, w (s+i) = w (s+p+i)
def PalSuffix (N L : Nat) : Prop := ∀ i < L, w (N-L+i) = w (N-1-i)
def UniqueSuffix (N L : Nat) : Prop :=
  ∀ s, s + L < N → ¬ (∀ i < L, w (s+i) = w (N-L+i))
def PrefixSquareFree (N : Nat) : Prop :=
  ∀ s p, 0 < p → s+2*p < N → ¬ SquareAt w s p

/-- A square ending at the new letter has period shorter than a unique suffix. -/
theorem period_lt_unique (N L p : Nat) (hp : 0 < p) (hN : 2*p ≤ N)
    (hu : UniqueSuffix w N L) (hs : SquareAt w (N-2*p) p) : p < L := by
  by_cases hn : p < L
  · exact hn
  · exfalso
    have h : L ≤ p := by omega
    apply hu (N-L-p) (by omega)
    intro i hi
    have hh := hs (p-L+i) (by omega)
    have he1 : N-2*p+(p-L+i) = N-L-p+i := by omega
    have he2 : N-2*p+p+(p-L+i) = N-L+i := by omega
    simpa only [he1, he2] using hh

/-- An odd palindrome extending past a suffix square would reflect it into the old prefix. -/
theorem unique_pal_period_bounds (N L p : Nat) (hp : 0 < p)
    (hN : 2*p ≤ N) (hL : L ≤ N) (hodd : L % 2 = 1)
    (hu : UniqueSuffix w N L) (hpal : PalSuffix w N L)
    (hf : PrefixSquareFree w N) (hs : SquareAt w (N-2*p) p) :
    p < L ∧ L < 2*p := by
  refine ⟨period_lt_unique w N L p hp hN hu hs, ?_⟩
  by_cases hn : L < 2*p
  · exact hn
  · exfalso
    have hgt : 2*p < L := by omega
    apply hf (N-L) p hp (by omega)
    intro i hi
    have e1 := hpal i (by omega)
    have e2 := hpal (p+i) (by omega)
    have e3 := hs (p-1-i) (by omega)
    have he1 : N-2*p+(p-1-i) = N-1-(p+i) := by omega
    have he2 : N-2*p+p+(p-1-i) = N-1-i := by omega
    rw [he1, he2] at e3
    calc
      w (N-L+i) = w (N-1-i) := e1
      _ = w (N-1-(p+i)) := e3.symm
      _ = w (N-L+(p+i)) := e2.symm
      _ = w (N-L+p+i) := by congr 1; omega

/-- The suffix of length L-p of the longest palindromic suffix is palindromic. -/
theorem square_implies_pal_border (N L p : Nat) (hp : p < L)
    (hN : 2*p ≤ N) (hL : L < 2*p) (hpal : PalSuffix w N L)
    (hs : SquareAt w (N-2*p) p) : PalSuffix w N (L-p) := by
  intro i hi
  have e1 := hs (2*p-L+i) (by omega)
  have e2 := hpal i (by omega)
  have he1 : N-2*p+(2*p-L+i) = N-L+i := by omega
  have he2 : N-2*p+p+(2*p-L+i) = N-(L-p)+i := by omega
  rw [he1, he2] at e1
  exact e1.symm.trans e2

/-- A palindromic border suffices for the portion of a period test inside the palindrome.
Only the first 2p-L pairs need to be tested separately. -/
theorem square_from_pal_border (N L p : Nat) (hp : p < L)
    (hN : 2*p ≤ N) (hL : L < 2*p) (hpal : PalSuffix w N L)
    (hb : PalSuffix w N (L-p))
    (hout : ∀ i < 2*p-L, w (N-2*p+i) = w (N-2*p+p+i)) :
    SquareAt w (N-2*p) p := by
  intro i hi
  by_cases h : i < 2*p-L
  · exact hout i h
  · let j := i-(2*p-L)
    have hj : j < L-p := by dsimp [j]; omega
    have e1 := hpal j (by omega)
    have e2 := hb j hj
    have he1 : N-L+j = N-2*p+i := by dsimp [j]; omega
    have he2 : N-(L-p)+j = N-2*p+p+i := by dsimp [j]; omega
    rw [he1] at e1
    rw [he2] at e2
    exact e1.trans e2.symm

#print axioms period_lt_unique
#print axioms unique_pal_period_bounds
#print axioms square_implies_pal_border
#print axioms square_from_pal_border
end RichSquareFree
