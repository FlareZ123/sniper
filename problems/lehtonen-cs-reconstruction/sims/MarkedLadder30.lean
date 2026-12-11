import Std

set_option linter.unusedVariables false

namespace MarkedLadder30

-- Consecutive rows whose two endpoint bounds advance by zero or one.
theorem lower_neighbor (lo hi lo' hi' v : Int)
    (hlo : lo ≤ lo') (hlo' : lo' ≤ lo+1)
    (hhi : hi ≤ hi') (hhi' : hi' ≤ hi+1)
    (hn : lo' ≤ hi') (hv : lo ≤ v ∧ v ≤ hi) :
    ∃ w : Int, lo' ≤ w ∧ w ≤ hi' ∧ (w=v ∨ w=v+1) := by
  by_cases h : lo' ≤ v
  · exact ⟨v,h,by omega,Or.inl rfl⟩
  · exact ⟨v+1,by omega,by omega,Or.inr rfl⟩

theorem upper_neighbor (lo hi lo' hi' w : Int)
    (hlo : lo ≤ lo') (hlo' : lo' ≤ lo+1)
    (hhi : hi ≤ hi') (hhi' : hi' ≤ hi+1)
    (hn : lo ≤ hi) (hw : lo' ≤ w ∧ w ≤ hi') :
    ∃ v : Int, lo ≤ v ∧ v ≤ hi ∧ (w=v ∨ w=v+1) := by
  by_cases h : w ≤ hi
  · exact ⟨w,by omega,h,Or.inl rfl⟩
  · exact ⟨w-1,by omega,by omega,Or.inr (by omega)⟩

theorem lower_adjacent (lo hi lo' hi' v : Int)
    (hlo' : lo' ≤ lo+1) (hhi : hi ≤ hi')
    (hv : lo ≤ v ∧ v+1 ≤ hi) :
    lo' ≤ v+1 ∧ v+1 ≤ hi' := by omega

theorem upper_adjacent (lo hi lo' hi' w : Int)
    (hlo : lo ≤ lo') (hhi' : hi' ≤ hi+1)
    (hw : lo' ≤ w ∧ w+1 ≤ hi') :
    lo ≤ w ∧ w ≤ hi := by omega

-- Two distinct residues cannot both wrap in a single step.
def predResidue (L x : Int) : Int := if x=0 then L-1 else x-1

theorem residue_step (L x y : Int)
    (hL : 2 ≤ L) (hx : 0 ≤ x ∧ x < L)
    (hy : 0 ≤ y ∧ y < L) (hne : x ≠ y) :
    (0 ≤ predResidue L x ∧ predResidue L x < L) ∧
    (0 ≤ predResidue L y ∧ predResidue L y < L) ∧
    predResidue L x ≠ predResidue L y ∧
    (x+y+L-2 = predResidue L x + predResidue L y ∨
     x+y+L-2 = predResidue L x + predResidue L y+L) := by
  unfold predResidue
  split <;> split <;> omega

theorem split_capacity (A B n : Int) (hA : 0 ≤ A) (hB : 0 ≤ B) :
    (∃ p q : Int, 0 ≤ p ∧ p ≤ A ∧ 0 ≤ q ∧ q ≤ B ∧ p+q=n) ↔
    0 ≤ n ∧ n ≤ A+B := by
  constructor
  · rintro ⟨p,q,hp,hp',hq,hq',heq⟩; omega
  · intro hn
    by_cases h : n ≤ A
    · exact ⟨n,0,by omega,h,by omega,hB,by omega⟩
    · exact ⟨A,n-A,hA,by omega,by omega,by omega,by omega⟩

-- Endpoint absence and existence of a row reduce to three inequalities.
theorem contact_criterion (K l r d₁ d₂ : Int)
    (hl : -1 ≤ l ∧ l ≤ 0) (hr : -1 ≤ r ∧ r ≤ 0)
    (hd₁ : 0 ≤ d₁) (hd₂ : 0 ≤ d₂)
    (hc₁ : 0 ≤ K+d₁) (hc₂ : 0 ≤ K+d₂) :
    (∃ n : Int, K-r ≤ n ∧ n ≤ l ∧ -d₁ ≤ n ∧ n ≤ K+d₂) ↔
    K ≤ l+r ∧ d₁ ≥ -l ∧ d₂ ≥ -r := by
  constructor
  · rintro ⟨n,h1,h2,h3,h4⟩; omega
  · intro h
    by_cases h' : K-r ≤ -d₁
    · exact ⟨-d₁,by omega,by omega,by omega,by omega⟩
    · exact ⟨K-r,by omega,by omega,by omega,by omega⟩

-- A one-row obstruction is a pair of distinct coordinates in the overlap.
theorem one_row (s H : Int) (hs : 0 ≤ s) (hH : 0 ≤ H ∧ H ≤ s) :
    (∃ j k : Int, 0 ≤ j ∧ j ≤ s ∧ 0 ≤ k ∧ k ≤ s ∧ j ≠ k ∧
      j < H ∧ k < H ∧ s-H < j ∧ s-H < k) ↔ s ≤ 2*H-3 := by
  constructor
  · rintro ⟨j,k,hj,hj',hk,hk',hne,h1,h2,h3,h4⟩; omega
  · intro h
    exact ⟨s-H+1,s-H+2,by omega,by omega,by omega,by omega,by omega,
      by omega,by omega,by omega,by omega⟩

end MarkedLadder30
