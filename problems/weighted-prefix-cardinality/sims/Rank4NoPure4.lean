import Std

namespace Rank4NoPure4

-- All numbers are signed integers in the virtual inventory.  The analytic
-- biased-Kraft sum supplies the upper inequality in bad_at_four.
theorem bad_at_four (h0 h1 h2 h3 h4 v4 : Int)
    (hzero : h0 = 1) (hone : 2 ≤ h1) (htwo : 6 ≤ h2)
    (hthree : 0 ≤ h3) (hv : 0 ≤ v4)
    (hbad : h4 < 0 ∨ h4 - h3 + v4 < 0)
    (hkraft : 0 ≤ h4-h3-(8*h0+4*h1+2*h2)+29) :
    h1 = 2 ∧ h2 = 6 ∧ h4-h3 = -1 ∧
      h4-h3-(8*h0+4*h1+2*h2)+29 = 0 := by
  have hdiff : h4 - h3 ≤ -1 := by rcases hbad with h|h <;> omega
  omega

-- If equality forces every positive-a source word to have rank four,
-- the rank-three inventory at b-degree 3 and 4 is respectively 10 and 15.
-- At b-degree 3 at most 20 distinct trimmed four-a cores are possible.
theorem uniform_excludes_bad_four (h2 h3 h4 v43 v44 : Int)
    (htwo : 6 ≤ h2) (hv43 : v43 ≤ 20)
    (hstep3 : h3 = 3*h2 + 10-v43)
    (hstep4 : h4 = 3*h3 + 15-v44)
    (hdiff : h4-h3 = -1) :
    0 ≤ h4 ∧ 0 ≤ h4-h3+v44 := by
  omega

-- Twice the geometric upper bound on the future F tail at b-degree S.
def tail2 (s : Nat) : Nat := s*s + 7*s + 14

-- Twice the contribution of the first three h values to the omitted-recent
-- stock. The first-bad proof uses S≥5, so all three are in that stock.
def lower2 (s : Nat) : Nat := 2 * (2^(s-1) + 2*2^(s-2) + 6*2^(s-3))

theorem tail2_doubles (s : Nat) : tail2 (s+1) ≤ 2*tail2 s := by
  unfold tail2
  simp only [Nat.add_mul,Nat.mul_add,Nat.mul_one,Nat.one_mul]
  omega

theorem lower2_doubles (s : Nat) (hs : 3 ≤ s) : lower2 (s+1) = 2*lower2 s := by
  have e1 : s+1-1=(s-1)+1 := by omega
  have e2 : s+1-2=(s-2)+1 := by omega
  have e3 : s+1-3=(s-3)+1 := by omega
  simp only [lower2,e1,e2,e3,Nat.pow_succ]
  omega

theorem stock_strict (s : Nat) (hs : 5 ≤ s) : tail2 s < lower2 s := by
  obtain ⟨k,rfl⟩ : ∃ k : Nat, s = 5+k := ⟨s-5,by omega⟩
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show 5+(k+1)=5+k+1 by omega, lower2_doubles (5+k) (by omega)]
    have hb := tail2_doubles (5+k)
    omega

-- Literal prefix-comparability residual reachability gives non-UD witnesses.
-- A residual r has two distinct leading codeword sequences with r appended
-- on one side. Each comparable-codeword step maintains this invariant.
abbrev Word := List Bool

def UD (C : List Word) : Prop :=
  ∀ xs ys : List Word, (∀ w ∈ xs, w ∈ C) → (∀ w ∈ ys, w ∈ C) →
    xs.flatten = ys.flatten → xs = ys

def Uses (C : List Word) (xs : List Word) : Prop := ∀ w ∈ xs, w ∈ C

def DifferentFirst (xs ys : List Word) : Prop :=
  ∃ x y xt yt, xs=x::xt ∧ ys=y::yt ∧ x≠y

def Residual (C : List Word) (r : Word) : Prop :=
  ∃ xs ys, Uses C xs ∧ Uses C ys ∧ DifferentFirst xs ys ∧ xs.flatten = ys.flatten ++ r

theorem residual_start (C : List Word) (x y r : Word)
    (hx : x∈C) (hy : y∈C) (hne : x≠y) (he : x=y++r) : Residual C r := by
  exact ⟨[x],[y],by simpa [Uses],by simpa [Uses],⟨x,y,[],[],rfl,rfl,hne⟩,by simpa using he⟩

theorem uses_append (C : List Word) (xs : List Word) (w : Word)
    (hx : Uses C xs) (hw : w∈C) : Uses C (xs++[w]) := by
  intro v hv
  simp only [List.mem_append,List.mem_singleton] at hv
  rcases hv with h|h
  · exact hx v h
  · simpa [h] using hw

theorem different_first_append (xs ys : List Word) (w : Word)
    (h : DifferentFirst xs ys) : DifferentFirst xs (ys++[w]) := by
  obtain ⟨x,y,xt,yt,rfl,rfl,hne⟩ := h
  exact ⟨x,y,xt,yt++[w],rfl,rfl,hne⟩

theorem different_first_symm (xs ys : List Word) (h : DifferentFirst xs ys) : DifferentFirst ys xs := by
  obtain ⟨x,y,xt,yt,rfl,rfl,hne⟩ := h
  exact ⟨y,x,yt,xt,rfl,rfl,Ne.symm hne⟩

theorem residual_step_short (C : List Word) (r w s : Word)
    (hr : Residual C r) (hw : w∈C) (he : r=w++s) : Residual C s := by
  obtain ⟨xs,ys,hx,hy,hd,hr⟩ := hr
  refine ⟨xs,ys++[w],hx,uses_append C ys w hy hw,different_first_append xs ys w hd,?_⟩
  simpa [List.flatten_append,List.append_assoc,he] using hr

theorem residual_step_long (C : List Word) (r w s : Word)
    (hr : Residual C r) (hw : w∈C) (he : w=r++s) : Residual C s := by
  obtain ⟨xs,ys,hx,hy,hd,hr⟩ := hr
  refine ⟨ys++[w],xs,uses_append C ys w hy hw,hx,different_first_symm _ _ (different_first_append xs ys w hd),?_⟩
  simp [List.flatten_append,he,hr,List.append_assoc]

theorem residual_empty_not_ud (C : List Word) (h : Residual C []) : ¬ UD C := by
  intro hu
  obtain ⟨xs,ys,hx,hy,hd,he⟩ := h
  have eq := hu xs ys hx hy (by simpa using he)
  obtain ⟨x,y,xt,yt,rfl,rfl,hne⟩ := hd
  exact hne (List.cons.inj eq).1

#print axioms bad_at_four
#print axioms uniform_excludes_bad_four
#print axioms tail2_doubles
#print axioms lower2_doubles
#print axioms stock_strict
#print axioms residual_start
#print axioms residual_step_short
#print axioms residual_step_long
#print axioms residual_empty_not_ud
end Rank4NoPure4
