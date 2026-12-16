import Std

namespace SignedPrefix

abbrev Lag := Nat × Nat

def lagSum (cs : List Lag) (u : Int → Int) (j : Int) : Int :=
  match cs with
  | [] => 0
  | (i,c)::rest => (c : Int) * u (j - (i : Int)) + lagSum rest u j

theorem lagSum_nonneg (cs : List Lag) (u : Int → Int) (j : Int)
    (h : ∀ a ∈ cs, 0 ≤ u (j - (a.1 : Int))) : 0 ≤ lagSum cs u j := by
  induction cs with
  | nil => simp [lagSum]
  | cons a cs ih =>
    rcases a with ⟨i,c⟩
    simp only [lagSum]
    apply Int.add_nonneg
    · exact Int.mul_nonneg (Int.natCast_nonneg c) (h (i,c) (by simp))
    · exact ih (fun a ha => h a (by simp [ha]))

theorem lagSum_diff (cs : List Lag) (u : Int → Int) (L j : Int) :
    lagSum cs u (L+j) - lagSum cs u j =
      lagSum cs (fun t => u (L+t) - u t) j := by
  induction cs with
  | nil => simp [lagSum]
  | cons a cs ih =>
    rcases a with ⟨i,c⟩
    simp only [lagSum]
    rw [show L+j-(i:Int) = L+(j-(i:Int)) by omega]
    rw [Int.mul_sub]
    omega

theorem healing_arithmetic (N d u p : Int) (hN : 1 ≤ N) (hd : -1 ≤ d)
    (hu : 1 ≤ u) (hp : p ≤ u) : 0 ≤ N*u+d+2-N-p := by
  have h := Int.mul_nonneg (show 0 ≤ N-1 by omega) (show 0 ≤ u-1 by omega)
  rw [Int.sub_mul, Int.mul_sub] at h
  simp at h
  omega

theorem healing_arithmetic_strict (N d u p : Int) (hN : 1 ≤ N) (hd : 0 ≤ d)
    (hu : 1 ≤ u) (hp : p ≤ u) : 1 ≤ N*u+d+2-N-p := by
  have h := Int.mul_nonneg (show 0 ≤ N-1 by omega) (show 0 ≤ u-1 by omega)
  rw [Int.sub_mul, Int.mul_sub] at h
  simp at h
  omega

-- All lags are positive; no upper bound on them is needed for this comparison.
-- q is the forcing, constant d+2-N from index k onward.
theorem shift_healing_zeros (L k : Nat) (N d : Int) (cs : List Lag)
    (u q : Int → Int) (hL : 0 < L) (hk : k ≤ L)
    (hN : 1 ≤ N) (hd : -1 ≤ d)
    (hpos : ∀ a ∈ cs, 0 < a.1)
    (hzero : ∀ j, j < 0 → u j = 0)
    (hrec : ∀ j, 0 ≤ j → u j = lagSum cs u j + N*u (j-(L:Int)) + q j)
    (hconst : ∀ j, (k:Int) ≤ j → q j = d+2-N)
    (hprefix : ∀ j, 0 ≤ j → j < (L:Int) → 0 ≤ u j)
    (hzeros : ∀ j, 0 ≤ j → j < (k:Int) → u j = 0 → 0 ≤ u ((L:Int)+j)) :
    (∀ j, 0 ≤ u j) ∧ (∀ j, u j ≤ u ((L:Int)+j)) := by
  let D : Int → Int := fun j => u ((L:Int)+j)-u j
  have hneg : ∀ j, j < 0 → 0 ≤ D j := by
    intro j hj
    dsimp [D]
    rw [hzero j hj]
    by_cases h : (L:Int)+j < 0
    · rw [hzero _ h]; omega
    · have h' := hprefix ((L:Int)+j) (by omega) (by omega)
      omega
  have hdrec : ∀ j, 0 ≤ j → D j = lagSum cs D j + N*D (j-(L:Int)) + q ((L:Int)+j)-q j := by
    intro j hj
    dsimp [D]
    have h1 := hrec ((L:Int)+j) (by omega)
    have h2 := hrec j hj
    have hs := lagSum_diff cs u (L:Int) j
    have heq : (L:Int)+j-(L:Int)=j := by omega
    rw [heq] at h1
    have heq2 : (L:Int)+(j-(L:Int))=j := by omega
    rw [heq2]
    rw [Int.mul_sub]
    omega
  have hDnat : ∀ n : Nat, 0 ≤ D (n:Int) := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      have hbefore : ∀ j : Int, j < (n:Int) → 0 ≤ D j := by
        intro j hj
        by_cases hn : j < 0
        · exact hneg j hn
        · have hh : (j.toNat:Int)=j := Int.toNat_of_nonneg (by omega)
          rw [← hh]
          exact ih j.toNat (by omega)
      have hs := lagSum_nonneg cs D (n:Int) (fun a ha => hbefore _ (by have := hpos a ha; omega))
      have hr := hdrec (n:Int) (by omega)
      have hc := hconst ((L:Int)+(n:Int)) (by omega)
      by_cases hnk : (n:Int) < (k:Int)
      · have hz := hzero ((n:Int)-(L:Int)) (by omega)
        have hdn : D ((n:Int)-(L:Int))=u (n:Int) := by
          dsimp [D]
          rw [show (L:Int)+((n:Int)-(L:Int))=(n:Int) by omega, hz]
          omega
        by_cases huz : u (n:Int) = 0
        · have hzshift := hzeros (n:Int) (by omega) hnk huz
          dsimp [D]
          omega
        · have hu0 := hprefix (n:Int) (by omega) (by omega)
          have hu : 1 ≤ u (n:Int) := by omega
          have hp : q (n:Int) ≤ u (n:Int) := by
            have hs0 := lagSum_nonneg cs u (n:Int) (fun a ha => by
              by_cases h : (n:Int)-(a.1:Int)<0
              · rw [hzero _ h]; omega
              · exact hprefix _ (by omega) (by have := hpos a ha; omega))
            have hrec0 := hrec (n:Int) (by omega)
            rw [hz, Int.mul_zero] at hrec0
            omega
          have hx := healing_arithmetic N d (u (n:Int)) (q (n:Int)) hN hd hu hp
          rw [hdn,hc] at hr
          omega
      · have hcn := hconst (n:Int) (by omega)
        have ht := Int.mul_nonneg (show 0 ≤ N by omega) (hbefore ((n:Int)-(L:Int)) (by omega))
        rw [hc,hcn] at hr
        omega
  have hD : ∀ j : Int, 0 ≤ D j := by
    intro j
    by_cases hn : j < 0
    · exact hneg j hn
    · have h : (j.toNat:Int)=j := Int.toNat_of_nonneg (by omega)
      rw [← h]
      exact hDnat j.toNat
  have huNat : ∀ n : Nat, 0 ≤ u (n:Int) := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      by_cases h : n < L
      · exact hprefix _ (by omega) (by omega)
      · have hd0 := hD ((n:Int)-(L:Int))
        dsimp [D] at hd0
        rw [show (L:Int)+((n:Int)-(L:Int))=(n:Int) by omega] at hd0
        have ht := ih (n-L) (by omega)
        have he : ((n-L:Nat):Int)=(n:Int)-(L:Int) := by omega
        rw [he] at ht
        omega
  constructor
  · intro j
    by_cases hn : j < 0
    · rw [hzero j hn]; omega
    · rw [← Int.toNat_of_nonneg (show 0≤j by omega)]
      exact huNat j.toNat
  · intro j
    have h := hD j
    dsimp [D] at h
    omega

#print axioms lagSum_diff
#print axioms healing_arithmetic
#print axioms healing_arithmetic_strict
-- A zero in the first L entries needs only its L-shift checked.
theorem exact_zero_test (L : Nat) (N d : Int) (cs : List Lag)
    (u q : Int → Int) (hL : 0 < L) (hN : 1 ≤ N) (hd : -1 ≤ d)
    (hpos : ∀ a ∈ cs, 0 < a.1)
    (hzero : ∀ j, j < 0 → u j = 0)
    (hrec : ∀ j, 0 ≤ j → u j = lagSum cs u j + N*u (j-(L:Int)) + q j)
    (hconst : ∀ j, (L:Int) ≤ j → q j = d+2-N) :
    (∀ j, 0 ≤ u j) ↔
    ((∀ j, 0 ≤ j → j < (L:Int) → 0 ≤ u j) ∧
      (∀ j, 0 ≤ j → j < (L:Int) → u j = 0 → 0 ≤ u ((L:Int)+j))) := by
  constructor
  · intro h
    exact ⟨fun j _ _ => h j, fun j _ _ _ => h ((L:Int)+j)⟩
  · intro ⟨hp,hz⟩
    exact (shift_healing_zeros L L N d cs u q hL (Nat.le_refl L) hN hd hpos hzero hrec hconst hp hz).1

#print axioms shift_healing_zeros
#print axioms exact_zero_test
end SignedPrefix
