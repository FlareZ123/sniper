import Std

/-! Independent algebraic core of the all-length marked-subset comparison.
A sequence is represented coefficientwise, without any truncation.  `shifted`
means multiplication by 1+t rather than t.  No finite-length conclusion is
assumed for the infinite tensor extension. -/
namespace ApollonianTensor88

abbrev Seq := Nat → Nat → Int

def diff (f : Seq) (n d : Nat) : Int := f (n+1) d - f n d

def xm (shifted : Bool) (p : Nat → Int) (d : Nat) : Int :=
  (if shifted then p d else 0) + (match d with | 0 => 0 | k+1 => p k)

def Rec (shifted : Bool) (f : Seq) : Prop := ∀ n d,
  diff f (n+3) d = xm shifted (fun k => diff f (n+2) k + diff f (n+1) k + diff f n k) d

def cut (g : Nat → Seq) (i : Nat) : Seq :=
  match i with
  | 0 => g 0
  | k+1 => fun n d => g (k+1) n d - g k n d

def corner (f : Seq) (i d : Nat) : Int :=
  match i with
  | 0 => f 0 d
  | k+1 => diff f k d

theorem rec_sub {s : Bool} {f g : Seq} (hf : Rec s f) (hg : Rec s g) :
    Rec s (fun n d => f n d - g n d) := by
  intro n d
  have h1 := hf n d
  have h2 := hg n d
  cases s <;> cases d <;> simp [diff, xm] at * <;> omega

theorem rec_cut {s : Bool} {g : Nat → Seq} (h : ∀ i, Rec s (g i)) (i : Nat) :
    Rec s (cut g i) := by
  cases i with
  | zero => exact h 0
  | succ k => exact rec_sub (h (k+1)) (h k)

theorem all_diffs {s : Bool} {f : Seq} (h : Rec s f)
    (h0 : ∀ d, 0 ≤ diff f 0 d) (h1 : ∀ d, 0 ≤ diff f 1 d)
    (h2 : ∀ d, 0 ≤ diff f 2 d) : ∀ n d, 0 ≤ diff f n d := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro d
    by_cases hn : n < 3
    · have hsmall : n=0 ∨ n=1 ∨ n=2 := by omega
      rcases hsmall with rfl | rfl | rfl
      · exact h0 d
      · exact h1 d
      · exact h2 d
    · let a := n-3
      have ha0 : a < n := by dsimp [a]; omega
      have ha1 : a+1 < n := by dsimp [a]; omega
      have ha2 : a+2 < n := by dsimp [a]; omega
      have hp : ∀ k, 0 ≤ diff f (a+2) k + diff f (a+1) k + diff f a k := by
        intro k
        have u := ih (a+2) ha2 k
        have v := ih (a+1) ha1 k
        have w := ih a ha0 k
        omega
      have hh := h a d
      change diff f (a+3) d = _ at hh
      have ee : a+3=n := by dsimp [a]; omega
      rw [ee] at hh
      rw [hh]
      cases s with
      | false =>
        cases d with
        | zero => simp [xm]
        | succ k => simpa [xm] using hp k
      | true =>
        cases d with
        | zero => simpa [xm] using hp 0
        | succ k =>
          have u := hp k
          have v := hp (k+1)
          simp only [xm, ite_true]
          omega

theorem extend1 {s : Bool} {f : Seq} (h : Rec s f)
    (base : ∀ i, i<4 → ∀ d, 0 ≤ corner f i d) : ∀ n d, 0 ≤ f n d := by
  have h0 : ∀ d, 0 ≤ diff f 0 d := base 1 (by decide)
  have h1 : ∀ d, 0 ≤ diff f 1 d := base 2 (by decide)
  have h2 : ∀ d, 0 ≤ diff f 2 d := base 3 (by decide)
  have hdiff := all_diffs h h0 h1 h2
  intro n
  induction n with
  | zero => exact base 0 (by decide)
  | succ n ih =>
    intro d
    have a := ih d
    have b := hdiff n d
    simp [diff] at b
    omega

abbrev Cube := Nat → Nat → Nat → Nat → Int

def cx (f : Cube) (i y z d : Nat) : Int := corner (fun x k => f x y z k) i d

def cxy (f : Cube) (i j z d : Nat) : Int := corner (fun y k => cx f i y z k) j d

def cxyz (f : Cube) (i j k d : Nat) : Int := corner (fun z e => cxy f i j z e) k d

theorem cx_rec_y {s : Bool} {f : Cube} (hy : ∀ x z, Rec s (fun y d => f x y z d))
    (i z : Nat) : Rec s (fun y d => cx f i y z d) := by
  cases i with
  | zero => exact hy 0 z
  | succ k => exact rec_sub (hy (k+1) z) (hy k z)

theorem cx_rec_z {s : Bool} {f : Cube} (hz : ∀ x y, Rec s (fun z d => f x y z d))
    (i y : Nat) : Rec s (fun z d => cx f i y z d) := by
  cases i with
  | zero => exact hz 0 y
  | succ k => exact rec_sub (hz (k+1) y) (hz k y)

theorem cxy_rec_z {s : Bool} {f : Cube} (hz : ∀ x y, Rec s (fun z d => f x y z d))
    (i j : Nat) : Rec s (fun z d => cxy f i j z d) := by
  cases j with
  | zero => exact cx_rec_z hz i 0
  | succ k => exact rec_sub (cx_rec_z hz i (k+1)) (cx_rec_z hz i k)

/-- The finite 4^3 mixed-corner certificate suffices in ALL three length axes,
    for every coefficient index.  Constant axes satisfy the same recurrence. -/
theorem extend3 {s : Bool} {f : Cube}
    (hx : ∀ y z, Rec s (fun x d => f x y z d))
    (hy : ∀ x z, Rec s (fun y d => f x y z d))
    (hz : ∀ x y, Rec s (fun z d => f x y z d))
    (base : ∀ i, i<4 → ∀ j, j<4 → ∀ k, k<4 → ∀ d, 0 ≤ cxyz f i j k d) :
    ∀ x y z d, 0 ≤ f x y z d := by
  have hxy : ∀ i, i<4 → ∀ j, j<4 → ∀ z d, 0 ≤ cxy f i j z d := by
    intro i hi j hj
    exact extend1 (cxy_rec_z hz i j) (fun k hk d => base i hi j hj k hk d)
  have hx' : ∀ i, i<4 → ∀ y z d, 0 ≤ cx f i y z d := by
    intro i hi y z d
    exact extend1 (cx_rec_y hy i z) (fun j hj e => hxy i hi j hj z e) y d
  intro x y z d
  exact extend1 (hx y z) (fun i hi e => hx' i hi y z e) x d

#print axioms rec_sub
#print axioms all_diffs
#print axioms extend1
#print axioms extend3
end ApollonianTensor88
