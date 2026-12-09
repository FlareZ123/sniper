import Std

namespace BoundaryCycles35

def Bit (x : Int) : Prop := x = 0 ∨ x = 1

def Ternary (x : Int) : Prop := -1 <= x ∧ x <= 1

def theta {X : Type} (c : X → Int) (d : X → X) (x : X) := c (d x) - c x

def orbit {X : Type} (d : X → X) : Nat → X → X
  | 0, x => x
  | n+1, x => orbit d n (d x)

def part {X : Type} (c : X → Int) (d : X → X) (m : X → Bool) (x : X) :=
  if m x then theta c d x else 0

-- All level cuts of a ternary integral potential, not only its top cut.
theorem every_level_cut (x y z t : Int) (h : Ternary (2*x-y-z)) :
    Ternary (2*(if t <= x then 1 else 0) - (if t <= y then 1 else 0) - (if t <= z then 1 else 0)) := by
  unfold Ternary at *
  split <;> split <;> split <;> omega

-- Exact local converse, abstracting away the finite group geometry.
-- m=true sends a boundary along b=a+d, otherwise along a.
-- hcons is the signed cycle-cover conservation equation.
theorem converse {X : Type} (c : X → Int) (a b d p : X → X) (m : X → Bool)
    (hc : ∀ x, Bit (c x))
    (hcomm : ∀ x, a (d x) = d (a x))
    (hprev : ∀ x, p (d x) = x)
    (hnext : ∀ x, d (p x) = x)
    (hb : ∀ x, b x = d (a x))
    (hcons : ∀ x, theta c d (a x) = theta c d x - part c d m x + part c d m (p x))
    (hmove : ∀ x, theta c d x ≠ 0 →
      theta c d (if m x then b x else a x) = theta c d x)
    (hreach : ∀ x, ∃ n, theta c d (orbit d n x) ≠ 0) :
    ∀ x, Ternary (2*c x-c (a x)-c (b x)) := by
  let E := fun x => c (a x) - c x + part c d m (p x)
  have he : ∀ x, E (d x) = E x := by
    intro x
    have h := hcons x
    unfold E
    rw [hcomm, hprev]
    unfold theta at h
    omega
  have hz : ∀ x, theta c d x ≠ 0 → E x = 0 := by
    intro x hx
    have h := hmove x hx
    have hco := hcons x
    cases hm : m x
    · have hpx : part c d m x = 0 := by simp [part, hm]
      simp only [hm, Bool.false_eq_true, ite_false] at h
      rw [hpx] at hco
      have hs : c (a x) = c x := by
        have hbits := hc x
        have hbits' := hc (d x)
        have ha := hc (a x)
        have ha' := hc (d (a x))
        unfold Bit at hbits hbits' ha ha'
        unfold theta at h hx
        rcases hbits with h0|h1 <;> rcases hbits' with h2|h3 <;>
          rcases ha with h4|h5 <;> rcases ha' with h6|h7 <;> omega
      unfold E
      omega
    · have hpx : part c d m x = theta c d x := by simp [part, hm]
      simp only [hm, ite_true] at h
      rw [hpx] at hco
      have hs : c (b x) = c x := by
        have hbits := hc x
        have hbits' := hc (d x)
        have ha := hc (b x)
        have ha' := hc (d (b x))
        unfold Bit at hbits hbits' ha ha'
        unfold theta at h hx
        rcases hbits with h0|h1 <;> rcases hbits' with h2|h3 <;>
          rcases ha with h4|h5 <;> rcases ha' with h6|h7 <;> omega
      rw [hb] at hs
      unfold theta at hco
      unfold E
      omega
  have ho : ∀ n x, E (orbit d n x) = E x := by
    intro n
    induction n with
    | zero => intro x; rfl
    | succ n ih => intro x; simp only [orbit]; rw [ih, he]
  intro x
  obtain ⟨n, hn⟩ := hreach x
  have hx : E x = 0 := by rw [← ho n x]; exact hz _ hn
  unfold E at hx
  have ha := hc (a x)
  have hb' := hc (b x)
  have hc' := hc x
  by_cases hsame : c (a x) = c (b x)
  · have hzero : theta c d (a x) = 0 := by
      unfold theta
      rw [← hb]
      omega
    have hbp : b (p x) = a x := by rw [hb, ← hcomm, hnext]
    have hpzero : part c d m (p x) = 0 := by
      cases hm : m (p x)
      · simp [part, hm]
      · by_cases ht : theta c d (p x) = 0
        · simp [part, hm, ht]
        · have hv := hmove (p x) ht
          simp only [hm, ite_true] at hv
          rw [hbp, hzero] at hv
          omega
    unfold Ternary
    omega
  · unfold Bit at ha hb' hc'
    unfold Ternary
    rcases ha with h0|h1 <;> rcases hb' with h2|h3 <;>
      rcases hc' with h4|h5 <;> omega

#print axioms every_level_cut
#print axioms converse

end BoundaryCycles35
