import Std

namespace UniformBinary29

-- A subset-sum equality graph is represented by its value map F.
def Step {α : Type} (F : Nat → α) (d x : Nat) : Prop := F x = F (x+d)

theorem rowStep {α : Type} (F : Nat → α) (b i j u : Nat)
    (hb : 1 ≤ b) (hu : 1 ≤ u)
    (h0 : F (b*i+j+u) = F (i+b*j+u))
    (h1 : F (b*(i+1)+j+(u-1)) = F ((i+1)+b*j+(u-1))) :
    Step F (b-1) (b*i+j+u) := by
  unfold Step
  rw [Nat.mul_succ] at h1
  have hy : (i+1)+b*j+(u-1) = i+b*j+u := by omega
  have hx : b*i+b+j+(u-1) = b*i+j+u+(b-1) := by omega
  rw [hy, hx] at h1
  exact h0.trans h1.symm

theorem columnStep {α : Type} (F : Nat → α) (b i j u : Nat)
    (hb : 1 ≤ b) (hu : 1 ≤ u)
    (h0 : F (b*i+j+u) = F (i+b*j+u))
    (h1 : F (b*i+(j+1)+(u-1)) = F (i+b*(j+1)+(u-1))) :
    Step F (b-1) (i+b*j+u) := by
  rw [Nat.add_comm i (b*j)]
  apply rowStep F b j i u hb hu
  · simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using h0.symm
  · simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using h1.symm

-- No unit classes: use one common b-weight instead.
theorem commonBStep {α : Type} (F : Nat → α) (b i j : Nat)
    (hb : 1 ≤ b)
    (h0 : F (b*i+j+b) = F (i+b*j+b))
    (h1 : F (b*i+(j+1)) = F (i+b*(j+1))) :
    Step F (b-1) (b*i+j+1) := by
  unfold Step
  rw [Nat.mul_succ] at h1
  have hy : i+(b*j+b) = i+b*j+b := by omega
  rw [hy] at h1
  have hx : b*i+j+b = b*i+j+1+(b-1) := by omega
  rw [hx] at h0
  simpa [Nat.add_assoc] using h1.trans h0.symm

-- No units, and the merged class has weights (b+1,2).
theorem mergedStep {α : Type} (F : Nat → α) (b i j : Nat)
    (hb : 1 ≤ b)
    (h0 : F (b*i+j+(b+1)) = F (i+b*j+2))
    (h1 : F (b*(i+2)+j) = F ((i+2)+b*j)) :
    Step F (b-1) (b*i+j+(b+1)) := by
  unfold Step
  rw [show i+2 = (i+1)+1 by omega, Nat.mul_succ, Nat.mul_succ] at h1
  have hy : i+1+1+b*j = i+b*j+2 := by omega
  have hx : b*i+b+b+j = b*i+j+(b+1)+(b-1) := by omega
  rw [hy,hx] at h1
  exact h0.trans h1.symm

-- All unit-window positions are literal choices of j and u.
theorem windowChoices (jmax s x : Nat) (hs : 1 ≤ s)
    (hx : 1 ≤ x) (hmax : x ≤ jmax+s) :
    ∃ j u, j ≤ jmax ∧ 1 ≤ u ∧ u ≤ s ∧ x = j+u := by
  by_cases h : x ≤ s
  · exact ⟨0,x,by omega,hx,h,by omega⟩
  · exact ⟨x-s,s,by omega,hs,by omega,by omega⟩

-- If the width is at least the stride, windows are contiguous.
theorem windows {α : Type} (F : Nat → α) (d b R : Nat)
    (_hb : 1 ≤ b) (hR : b ≤ R) : ∀ p : Nat,
    (∀ i ≤ p, ∀ x, b*i+1 ≤ x → x ≤ b*i+R → Step F d x) →
    ∀ x, 1 ≤ x → x ≤ b*p+R → Step F d x := by
  intro p
  induction p with
  | zero =>
    intro h x hlo hhi
    exact h 0 (by omega) x (by simpa using hlo) hhi
  | succ p ih =>
    intro h x hlo hhi
    by_cases hsmall : x ≤ b*p+R
    · exact ih (fun i hi y hl hh => h i (by omega) y hl hh) x hlo hsmall
    · apply h (p+1) (by omega) x _ hhi
      rw [Nat.mul_succ]
      omega

-- A translate by 2 repairs width b-1 (even b-2 for b≥4).
theorem shiftTwoWindow {α : Type} (F : Nat → α) (d a R : Nat)
    (hR : 2 ≤ R)
    (h0 : ∀ x, a+1 ≤ x → x ≤ a+R → Step F d x)
    (h2 : ∀ x, a+3 ≤ x → x ≤ a+R+2 → Step F d x) :
    ∀ x, a+1 ≤ x → x ≤ a+R+2 → Step F d x := by
  intro x hl hh
  by_cases hx : x ≤ a+R
  · exact h0 x hl hx
  · exact h2 x (by omega) hh

-- Reflection of subset-sum paths gives a second interval.
theorem reflectedCover {α : Type} (F : Nat → α) (d L h : Nat)
    (hh : h ≤ L)
    (hlo : ∀ x, 1 ≤ x → x ≤ L → Step F d x)
    (hhi : ∀ x, h+1 ≤ x → x ≤ L+h → Step F d x) :
    ∀ x, 1 ≤ x → x ≤ L+h → Step F d x := by
  intro x hx hy
  by_cases hsmall : x ≤ L
  · exact hlo x hx hsmall
  · exact hhi x (by omega) hy

-- Connected chains in each residue class.
theorem residueChain {α : Type} (F : Nat → α) (d x : Nat) : ∀ j,
    (∀ i < j, Step F d (x+d*i)) → F x = F (x+d*j) := by
  intro j
  induction j with
  | zero => simp
  | succ j ih =>
    intro h
    have hprev := ih (fun i hi => h i (by omega))
    have hlast := h j (by omega)
    unfold Step at hlast
    rw [Nat.mul_succ, ← Nat.add_assoc]
    exact hprev.trans hlast

-- Zero-unit possibilities for all admissible counts.
theorem zeroUnitCases (m t a ap q : Nat)
    (ha : ap ≤ a) (hq : a+q ≤ t) (hm : t+1 ≤ m)
    (hs : m+ap = q+2) :
    (m=t+1 ∧ a=0 ∧ ap=0 ∧ q=t-1) ∨
    (m=t+1 ∧ a=1 ∧ ap=0 ∧ q=t-1) ∨
    (m=t+2 ∧ a=0 ∧ ap=0 ∧ q=t) := by omega

#print axioms rowStep
#print axioms columnStep
#print axioms commonBStep
#print axioms mergedStep
#print axioms windowChoices
#print axioms windows
#print axioms shiftTwoWindow
#print axioms reflectedCover
#print axioms residueChain
#print axioms zeroUnitCases
end UniformBinary29
