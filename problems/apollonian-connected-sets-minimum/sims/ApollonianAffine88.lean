import ApollonianTensor88

namespace ApollonianTensor88

-- The alternative basis proposed by Agent 135 for one of three active axes.
def residual (s : Bool) (f : Seq) (n d : Nat) : Int :=
  f (n+3) d - xm s (fun k => f (n+2) k + f (n+1) k + f n k) d

theorem residual_succ {s : Bool} {f : Seq} (h : Rec s f) (n d : Nat) :
    residual s f (n+1) d = residual s f n d := by
  have hh := h n d
  cases s <;> cases d <;> simp [diff, xm, residual, Nat.add_assoc] at * <;> omega

theorem residual_const {s : Bool} {f : Seq} (h : Rec s f) (n d : Nat) :
    residual s f n d = residual s f 0 d := by
  induction n with
  | zero => rfl
  | succ n ih => rw [residual_succ h n d, ih]

def affine (s : Bool) (f : Seq) (i d : Nat) : Int :=
  if i<3 then f i d else residual s f 0 d

theorem extendA {s : Bool} {f : Seq} (h : Rec s f)
    (base : ∀ i, i<4 → ∀ d, 0 ≤ affine s f i d) : ∀ n d, 0 ≤ f n d := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro d
    by_cases hn : n<3
    · simpa [affine, hn] using base n (by omega) d
    · let a := n-3
      have ha0 : a<n := by dsimp [a]; omega
      have ha1 : a+1<n := by dsimp [a]; omega
      have ha2 : a+2<n := by dsimp [a]; omega
      have e : a+3=n := by dsimp [a]; omega
      have p : ∀ k, 0 ≤ f (a+2) k + f (a+1) k + f a k := by
        intro k
        have u := ih (a+2) ha2 k
        have v := ih (a+1) ha1 k
        have w := ih a ha0 k
        omega
      have hk : 0 ≤ residual s f 0 d := by
        simpa [affine] using base 3 (by decide) d
      rw [← residual_const h a d] at hk
      simp only [residual, e] at hk
      cases s with
      | false =>
        cases d with
        | zero => simpa [xm] using hk
        | succ k =>
          have u := p k
          simp [xm] at hk
          omega
      | true =>
        cases d with
        | zero =>
          have u := p 0
          simp [xm] at hk
          omega
        | succ k =>
          have u := p k
          have v := p (k+1)
          simp [xm] at hk
          omega

/-- Mixed D,D,A basis: the first two axes use differences and the third uses
    the affine residual. The theorem covers arbitrary lengths and degrees. -/
theorem extendDDA {s : Bool} {f : Cube}
    (hx : ∀ y z, Rec s (fun x d => f x y z d))
    (hy : ∀ x z, Rec s (fun y d => f x y z d))
    (hz : ∀ x y, Rec s (fun z d => f x y z d))
    (base : ∀ i, i<4 → ∀ j, j<4 → ∀ k, k<4 → ∀ d,
      0 ≤ affine s (fun z e => cxy f i j z e) k d) :
    ∀ x y z d, 0 ≤ f x y z d := by
  have hxy : ∀ i, i<4 → ∀ j, j<4 → ∀ z d, 0 ≤ cxy f i j z d := by
    intro i hi j hj
    exact extendA (cxy_rec_z hz i j) (fun k hk d => base i hi j hj k hk d)
  have hx' : ∀ i, i<4 → ∀ y z d, 0 ≤ cx f i y z d := by
    intro i hi y z d
    exact extend1 (cx_rec_y hy i z) (fun j hj e => hxy i hi j hj z e) y d
  intro x y z d
  exact extend1 (hx y z) (fun i hi e => hx' i hi y z e) x d

#print axioms residual_const
#print axioms extendA
#print axioms extendDDA
end ApollonianTensor88
