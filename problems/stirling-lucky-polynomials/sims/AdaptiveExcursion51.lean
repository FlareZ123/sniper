import Std

namespace AdaptiveExcursion51

/-- Lindley scan in integer form. -/
def carry (u c : Int) : Int := max 0 (u+c-1)
def scan : List Int → Int
  | [] => 0
  | c::cs => carry (scan cs) c

/-- Maximum prefix deficit of a reversed list of multiplicities. -/
def maxDeficit : List Int → Int
  | [] => 0
  | c::cs => max 0 (c-1+maxDeficit cs)

theorem scanMaxDeficit (cs : List Int) : scan cs = maxDeficit cs := by
  induction cs with
  | nil => rfl
  | cons c cs ih => simp only [scan,maxDeficit,carry,ih]; congr 1; omega

/-- Product comparison without nonlinear automation. -/
theorem compareProducts (x k a b c : Nat)
    (hx : x+c ≤ k) (ha : a ≤ b+c) (hk : k ≤ a) : x*a ≤ k*b := by
  have h1 := Nat.mul_le_mul_right a hx
  rw [Nat.add_mul] at h1
  have h2 := Nat.mul_le_mul_left k ha
  rw [Nat.mul_add] at h2
  have h3 := Nat.mul_le_mul_left c hk
  rw [Nat.mul_comm c k] at h3
  omega

/-- Conditional reverse-deletion probabilities: if the remaining prefix
    has b seen positions and 2*s letters, there are b-1 pairs wholly
    before it and 2*s-1-b wholly after it. -/
theorem reverseRatio (m k t b s : Nat)
    (hk : k ≤ m) (hs : s+t=m) (hb : b+t ≤ k) (hb1 : 1 ≤ b) :
    (b-1)*(2*m-k) ≤ k*(2*s-1-b) := by
  apply compareProducts (b-1) k (2*m-k) (2*s-1-b) (t+1) <;> omega

/-- Drift check in a positive excursion: p ζ ≤ q implies
    p ζ + q/ζ + (1-p-q) ≤ 1.  w=1/ζ. -/
theorem stoppedDrift (p q z w : Rat) (hz : 1 ≤ z) (hw : 0 ≤ w)
    (hzw : z*w=1) (hpq : p*z ≤ q) :
    p*z+q*w+(1-p-q) ≤ 1 := by
  have hw1 := Rat.mul_le_mul_of_nonneg_right hz hw
  rw [Rat.one_mul,hzw] at hw1
  have h1 := Rat.mul_le_mul_of_nonneg_right hpq (show 0 ≤ 1-w by grind)
  have h2 : p*z*(1-w)=p*z-p := by grind
  have h3 : q*(1-w)=q-q*w := by grind
  grind

/-- The selected/absent walk, killed when it reaches zero. The first
    positive row applies to a state c+1, including the final downward step. -/
def step (p a : Rat) (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | c+1 => p*f (c+2)+a*f c

def iter (p a : Rat) : Nat → (Nat → Rat) → Nat → Rat
  | 0, f => f
  | n+1, f => step p a (iter p a n f)

theorem stepMono (p a : Rat) (hp : 0 ≤ p) (ha : 0 ≤ a)
    (f g : Nat → Rat) (h : ∀ c, f c ≤ g c) (c : Nat) :
    step p a f c ≤ step p a g c := by
  cases c with
  | zero => simp [step]
  | succ c =>
    simp only [step]
    have h1 := Rat.mul_le_mul_of_nonneg_left (h (c+2)) hp
    have h2 := Rat.mul_le_mul_of_nonneg_left (h c) ha
    grind

theorem stepScale (p a v : Rat) (f : Nat → Rat) (c : Nat) :
    step p a (fun x => v*f x) c = v*step p a f c := by
  cases c <;> simp only [step] <;> grind

theorem iterMono (p a : Rat) (hp : 0 ≤ p) (ha : 0 ≤ a)
    (f g : Nat → Rat) (h : ∀ c, f c ≤ g c) (n c : Nat) :
    iter p a n f c ≤ iter p a n g c := by
  induction n generalizing c with
  | zero => exact h c
  | succ n ih => exact stepMono p a hp ha _ _ ih c

theorem positiveRow (p a U V mu : Rat) (hU : U*V=1)
    (hm : mu=p*U+a*V) (c : Nat) :
    step p a (fun j => U^j) (c+1) = mu*U^(c+1) := by
  simp only [step,Rat.pow_succ]
  grind

theorem killedSubEigen (p a U V mu : Rat) (hp : 0 ≤ p) (ha : 0 ≤ a)
    (hU : U*V=1) (hm : mu=p*U+a*V) (hm0 : 0 ≤ mu)
    (n c : Nat) : iter p a n (fun j => U^j) c ≤ mu^n*U^c := by
  induction n generalizing c with
  | zero => simp [iter]
  | succ n ih =>
    simp only [iter]
    have h1 := stepMono p a hp ha _ _ ih c
    rw [stepScale] at h1
    have row : step p a (fun j => U^j) c ≤ mu*U^c := by
      cases c with
      | zero => simpa [step] using hm0
      | succ c => rw [positiveRow p a U V mu hU hm]; exact Rat.le_refl
    have h2 := Rat.mul_le_mul_of_nonneg_left row (Rat.pow_nonneg (n:=n) hm0)
    rw [Rat.pow_succ]
    grind

theorem killedPathBound (p a U V mu : Rat) (hp : 0 ≤ p) (ha : 0 ≤ a)
    (hU : U*V=1) (hm : mu=p*U+a*V) (hm0 : 0 ≤ mu)
    (hw : ∀ c : Nat, 1 ≤ U^c) (n c : Nat) :
    iter p a n (fun _ => 1) c ≤ mu^n*U^c := by
  have h1 := iterMono p a hp ha _ _ hw n c
  exact Rat.le_trans h1 (killedSubEigen p a U V mu hp ha hU hm hm0 n c)

/-- A nontrivial same-band tree with s nodes and one root has
    s ≤ 2(s-1), so bad nodes are charged to nonroots. -/
theorem badCharge (s : Nat) (hs : 2 ≤ s) : s ≤ 2*(s-1) := by omega

/-- The gap jump dichotomy for monotone cumulative sums, in integer form.
    Starting below a, if all cumulative counts avoid [a,b] and the last
    is above b, then a single increment exceeds b-a. -/
theorem gapJump (xs : List Nat) (a b : Nat) (hab : a ≤ b)
    (ha : 0 < a) (hend : b < xs.sum)
    (havoid : ∀ ys : List Nat, ys <+: xs → ys.sum < a ∨ b < ys.sum) :
    ∃ x ∈ xs, b-a < x := by
  induction xs generalizing a b with
  | nil => simp at hend
  | cons x xs ih =>
    have hx := havoid [x] (by exact ⟨xs,rfl⟩)
    simp only [List.sum_cons,List.sum_nil,Nat.add_zero] at hx
    cases hx with
    | inr hx => exact ⟨x,by simp,by omega⟩
    | inl hx =>
      have hab' : a-x ≤ b-x := by omega
      have ha' : 0 < a-x := by omega
      have hend' : b-x < xs.sum := by simp at hend; omega
      have hv : ∀ ys : List Nat, ys <+: xs → ys.sum < a-x ∨ b-x < ys.sum := by
        intro ys hys
        rcases hys with ⟨zs,hzs⟩
        have hp : x::ys <+: x::xs := ⟨zs,by simp [hzs]⟩
        have hh := havoid _ hp
        simp only [List.sum_cons] at hh
        omega
      obtain ⟨v,hv1,hv2⟩ := ih (a-x) (b-x) hab' ha' hend' hv
      exact ⟨v,by simp [hv1],by omega⟩

/-- Exact favorable interval for U=3/2. -/
theorem threshold (p q : Rat) :
    (1-p ≤ q ∧ (3/2 : Rat)*p+(2/3)*(1-p) ≤ q) ↔
    (1-q ≤ p ∧ p ≤ (6/5)*q-4/5) := by grind

theorem parameterCheck : (1 : Rat) < 3/2 ∧
    (3/2 : Rat) < (2-79/100)/(79/100) ∧
    (1-9/11 : Rat) = (6/5)*(9/11)-4/5 ∧
    (1-9/11 : Rat) < 79/200 := by grind

#print axioms scanMaxDeficit
#print axioms reverseRatio
#print axioms stoppedDrift
#print axioms stepMono
#print axioms stepScale
#print axioms iterMono
#print axioms positiveRow
#print axioms killedSubEigen
#print axioms killedPathBound
#print axioms badCharge
#print axioms gapJump
#print axioms threshold
#print axioms parameterCheck
end AdaptiveExcursion51
