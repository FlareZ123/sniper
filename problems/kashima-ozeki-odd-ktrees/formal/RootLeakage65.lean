import Std
namespace RootLeakage65

-- The root can be treated as an additional failure row: all free
-- old-color coordinates are seen there, so it costs only one cube point.
theorem strict_cube_with_root (k e n : Nat)
    (hk : k < 2^e) (hn : e + 1 ≤ n) :
    k * 2^(n-e) + 1 < 2^n := by
  have he : e ≤ n := by omega
  have hne : 1 ≤ n-e := by omega
  have h2 : 2 ≤ 2^(n-e) := Nat.pow_le_pow_right (by decide : 0 < 2) hne
  have hk' : k+1 ≤ 2^e := by omega
  have h := Nat.mul_le_mul_right (2^(n-e)) hk'
  have heq : e + (n-e) = n := by omega
  rw [← Nat.pow_add, heq, Nat.add_mul, Nat.one_mul] at h
  omega

-- The refined convex counting bound from the nested-control argument
-- has a spare unit for the root when n >= e+2.
theorem strict_half_with_root (k e n : Nat)
    (hk : k < 2^e) (hnk : n ≤ k) (hn : e+2 ≤ n) :
    k + n + 1 + 2^(n-1) < 2^n := by
  have he : e+1 ≤ n-1 := by omega
  have hp := Nat.pow_le_pow_right (by decide : 0 < 2) he
  rw [Nat.pow_succ] at hp
  have h1 : k+n+1 < 2^(n-1) := by omega
  have hne : n = (n-1)+1 := by omega
  have hpow : 2^n = 2^(n-1)*2 := by
    calc
      2^n = 2^((n-1)+1) := congrArg (fun x : Nat => 2^x) hne
      _ = _ := Nat.pow_succ _ _
  omega

-- A bounded number of child-face colors plus bounded leakage at
-- each later depth gives untouched witnesses; no factor R*L is needed.
theorem direct_witness_bound (k r : Nat) (hs caps : List Nat)
    (hlen : hs.length = caps.length)
    (hle : ∀ i (hi : i < hs.length), hs[i] ≤ caps[i]'(by omega))
    (hbudget : r + caps.sum + 1 ≤ k) :
    1 ≤ k - r - hs.sum := by
  have hsum : hs.sum ≤ caps.sum := by
    induction hs generalizing caps with
    | nil => simp
    | cons h hs ih =>
      cases caps with
      | nil => simp at hlen
      | cons c caps =>
        have h0 := hle 0 (by simp)
        have ht : ∀ i (hi : i < hs.length), hs[i] ≤ caps[i]'(by simp at hlen; omega) := by
          intro i hi
          have hh := hle (i+1) (by simp; omega)
          simpa using hh
        have hs' := ih caps (by simpa using hlen) ht
        simp only [List.sum_cons] at hbudget ⊢
        have htail : r+caps.sum+1 ≤ k := by omega
        have hh := hs' htail
        simp at h0
        omega
  omega

-- For the finite improvement k=22..27, the simple height-three
-- leakage inequality already guarantees at least four witnesses.
theorem witness3_22_27 (k r h : Nat)
    (hk : 22 ≤ k ∧ k ≤ 27) (hr : r ≤ 5) (hh : h ≤ k-r)
    (cover : 2^h ≤ 1+k-r+h+r*32) : 4 ≤ k-r-h := by
  by_cases h8 : 8 ≤ h
  · have he : 256 ≤ 2^h := Nat.pow_le_pow_right (by decide : 0 < 2) h8
    omega
  · omega

-- Private-coordinate pinning: distinct selected old labels and
-- unchanged contributions outside the selected vertex imply that
-- equality to the root's forbidden vector fixes every free bit.
def flip (old x : Bool) : Bool := old != x

theorem pin_unique {n : Nat} (old target : Fin n → Bool)
    (x y : Fin n → Bool)
    (hx : ∀ i, flip (old i) (x i) = target i)
    (hy : ∀ i, flip (old i) (y i) = target i) : x = y := by
  funext i
  have h := (hx i).trans (hy i).symm
  unfold flip at h
  cases ho : old i <;> cases hxv : x i <;> cases hyv : y i <;> simp_all

-- At most s switch colors and one selected earlier neighbor can
-- destroy witnesses; an untouched color remains if s+2 are available.
theorem untouched_survivor (W s removed : Nat)
    (hW : s+2 ≤ W) (hrem : removed ≤ s+1) : 1 ≤ W-removed := by omega

#print axioms strict_cube_with_root
#print axioms strict_half_with_root
#print axioms direct_witness_bound
#print axioms witness3_22_27
#print axioms pin_unique
#print axioms untouched_survivor
end RootLeakage65
