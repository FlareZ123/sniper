import Std

/-! Independent constructive packing and cut-capacity lemmas.
Integer positions are strictly increasing and block intervals are half-open. -/
namespace RegionPacking5

def Clip (a : Nat → Int) (P : Int) (i : Nat) : Int := max (a i) (P + (i : Int))

theorem clip_ge (a : Nat → Int) (P : Int) (i : Nat) : a i ≤ Clip a P i := by
  exact Int.le_max_left _ _

theorem clip_strict (a : Nat → Int) (P : Int) (i : Nat) (h : a i < a (i+1)) :
    Clip a P i < Clip a P (i+1) := by
  unfold Clip
  simp only [Int.natCast_succ]
  omega

theorem clip_bound (a : Nat → Int) (P Q : Int) (i : Nat)
    (ha : a i < Q) (hc : P+(i:Int)<Q) : Clip a P i < Q := by
  unfold Clip; omega

-- A reset inserts a new first at p, and retains the clipped old prefix.
def Reset (a : Nat → Int) (p P : Int) : Nat → Int
  | 0 => p
  | i+1 => Clip a P i

def IterReset (a : Nat → Int) (p P : Int) : Nat → Nat → Int
  | 0 => a
  | t+1 => Reset (IterReset a p P t) p P

-- The t-th reset has packed the first t+1 coordinates (if t>=1),
-- irrespective of the unspecified old tail. The original source is below P.
theorem reset_packs (a : Nat → Int) (p P : Int) (hp : p < P) (ha : a 0 < P) :
    ∀ t i : Nat, 1 ≤ t → i ≤ t →
      IterReset a p P t i = (if i=0 then p else P+(i:Int)-1) := by
  intro t
  induction t with
  | zero => omega
  | succ t ih =>
    intro i ht hi
    cases i with
    | zero => simp [IterReset,Reset]
    | succ i =>
      simp only [IterReset, Reset, Clip, Nat.succ_ne_zero, ite_false,Int.natCast_succ]
      by_cases h : t=0
      · subst t
        have he : i=0 := by omega
        subst i
        simp [IterReset]
        omega
      · have hh : i ≤ t := by omega
        have h1 := ih i (by omega) hh
        rw [h1]
        by_cases he : i=0
        · subst i; simp; omega
        · simp [he]; omega

-- A full packed tail after k-1 resets: index 1 starts exactly at P.
theorem packed_tail (a : Nat → Int) (p P : Int) (k : Nat)
    (hk : 2 ≤ k) (hp : p < P) (ha : a 0 < P) :
    ∀ i : Nat, i<k → IterReset a p P (k-1) i =
      if i=0 then p else P+(i:Int)-1 := by
  intro i hi
  exact reset_packs a p P hp ha (k-1) i (by omega) (by omega)

-- Any sorted retained positions within [L,U] force sufficient capacity.
theorem spread (a : Nat → Int) (inc : ∀ i : Nat, a i < a (i+1)) :
    ∀ t i : Nat, a i+(t:Int) ≤ a (i+t) := by
  intro t
  induction t with
  | zero => simp
  | succ t ih =>
    intro i
    have h := ih i
    have h' := inc (i+t)
    rw [show i+(t+1)=i+t+1 by omega]
    omega

theorem capacity (a : Nat → Int) (m : Nat) (L U : Int) (hm : 0 < m)
    (inc : ∀ i : Nat, a i < a (i+1)) (hL : L ≤ a 0) (hU : a (m-1) < U) :
    (m:Int) ≤ U-L := by
  have h := spread a inc (m-1) 0
  simp at h
  omega

-- In a reset starting at block j, any retained prefix after the sole first
-- must fit before the start of j+r+1; the reset's new tail stays in that window.
theorem reset_fits (a : Nat → Int) (P Q : Int) (k : Nat)
    (hK : 2 ≤ k) (hCapacity : (k:Int)-1 ≤ Q-P)
    (hA : ∀ i, i<k-1 → a i < Q) :
    ∀ i, i<k-1 → Clip a P i < Q := by
  intro i hi
  apply clip_bound
  · exact hA i hi
  · omega

-- For stepping into block j-1, all but the last token of the packed tail
-- fit in the r-1 intermediate blocks iff the displayed interval sum suffices.
theorem packed_middle (P Q : Int) (k : Nat) (hk : 2 ≤ k)
    (hCapacity : (k:Int)-2 ≤ Q-P) : ∀ i : Nat, i<k-2 → P+(i:Int)<Q := by
  intro i hi; omega

-- An attempted crossing from a sole-first configuration must fit k-2 further
-- retained positions in the r-1 middle blocks. This is the obstruction converse.
theorem bad_cut (tail : Nat → Int) (P Q : Int) (k : Nat) (hk : 2 ≤ k)
    (inc : ∀ i, tail i < tail (i+1)) (hP : P ≤ tail 0)
    (hQ : tail (k-3) < Q) (hbad : Q-P < (k:Int)-2) (hPQ : P ≤ Q) : False := by
  have hgt : 2<k := by omega
  have hc := capacity tail (k-2) P Q (by omega) inc hP (by
    rwa [show k-2-1=k-3 by omega])
  omega

#print axioms clip_strict
#print axioms clip_bound
#print axioms reset_packs
#print axioms packed_tail
#print axioms capacity
#print axioms reset_fits
#print axioms packed_middle
#print axioms bad_cut
end RegionPacking5
