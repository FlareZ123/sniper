import Std

namespace UniformBoundary29

set_option linter.unusedSimpArgs false

/- Literal count model. Each overlap has q forward pairs (b,1), r reverse
pairs (1,b), e common b-pairs, s common units and one merged pair (h,H).
Every allowed tuple is an actual subset of joint quotient classes. -/
def EqList {α : Type} (F : Nat → α) (b q r e s h H : Nat) : Prop :=
  ∀ i ≤ q, ∀ j ≤ r, ∀ k ≤ e, ∀ u ≤ s, ∀ z ≤ 1,
    F (b*i+j+b*k+u+h*z) = F (i+b*j+b*k+u+H*z)

def Step {α : Type} (F : Nat → α) (b x : Nat) : Prop := F x = F (x+(b-1))
def Cover {α : Type} (F : Nat → α) (b L R : Nat) : Prop :=
  ∀ x, L ≤ x → x ≤ R → Step F b x

theorem windowChoices (jmax s x : Nat) (hs : 1 ≤ s)
    (hx : 1 ≤ x) (hmax : x ≤ jmax+s) :
    ∃ j u, j ≤ jmax ∧ 1 ≤ u ∧ u ≤ s ∧ x = j+u := by
  by_cases h : x ≤ s
  · exact ⟨0,x,by omega,hx,h,by omega⟩
  · exact ⟨x-s,s,by omega,hs,by omega,by omega⟩

theorem rowWindows {α : Type} {F : Nat → α} {b q r e s h H : Nat}
    (E : EqList F b q r e s h H) (hb : 1 ≤ b) (hs : 1 ≤ s)
    (I z : Nat) (hI : I < q+e) (hq : 1 ≤ q) (hz : z ≤ 1) :
    Cover F b (b*I+1+h*z) (b*I+r+s+h*z) := by
  have split : ∃ i k, i < q ∧ k ≤ e ∧ I = i+k := by
    by_cases h : I < q
    · exact ⟨I,0,h,by omega,by omega⟩
    · exact ⟨q-1,I-(q-1),by omega,by omega,by omega⟩
  obtain ⟨i,k,hi,hk,hik⟩ := split
  intro x hx hy
  let w := x-(b*I+h*z)
  have hw : 1 ≤ w := by dsimp [w]; omega
  have hw' : w ≤ r+s := by dsimp [w]; omega
  obtain ⟨j,u,hj,hu,hus,hju⟩ := windowChoices r s w hs hw hw'
  have e0 := E i (by omega) j hj k hk u hus z hz
  have e1 := E (i+1) (by omega) j hj k hk (u-1) (by omega) z hz
  rw [Nat.mul_succ] at e1
  have hy' : i+1+b*j+b*k+(u-1)+H*z = i+b*j+b*k+u+H*z := by omega
  have hbI : b*I = b*i+b*k := by rw [hik,Nat.mul_add]
  have hx' : b*i+j+b*k+u+h*z = x := by dsimp [w] at hju; omega
  have hx'' : b*i+b+j+b*k+(u-1)+h*z = x+(b-1) := by omega
  unfold Step
  rw [hx'] at e0
  rw [hy',hx''] at e1
  exact e0.trans e1.symm

theorem swapEq {α : Type} {F : Nat → α} {b q r e s h H : Nat}
    (E : EqList F b q r e s h H) : EqList F b r q e s H h := by
  intro i hi j hj k hk u hu z hz
  simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using (E j hj i hi k hk u hu z hz).symm

theorem columnWindows {α : Type} {F : Nat → α} {b q r e s h H : Nat}
    (E : EqList F b q r e s h H) (hb : 1 ≤ b) (hs : 1 ≤ s)
    (I z : Nat) (hI : I < r+e) (hr : 1 ≤ r) (hz : z ≤ 1) :
    Cover F b (b*I+1+H*z) (b*I+q+s+H*z) :=
  rowWindows (swapEq E) hb hs I z hI hr hz

theorem windows {α : Type} {F : Nat → α} (b R shift : Nat)
    (hR : b ≤ R) : ∀ p : Nat,
    (∀ i ≤ p, Cover F b (b*i+1+shift) (b*i+R+shift)) →
    Cover F b (1+shift) (b*p+R+shift) := by
  intro p
  induction p with
  | zero =>
    intro h x hlo hhi
    exact h 0 (by omega) x (by simpa using hlo) hhi
  | succ p ih =>
    intro h x hlo hhi
    by_cases hs : x ≤ b*p+R+shift
    · exact ih (fun i hi => h i (by omega)) x hlo hs
    · apply h (p+1) (by omega) x _ hhi
      rw [Nat.mul_succ]
      omega

theorem coverUnion {α : Type} {F : Nat → α} {b L M U V : Nat}
    (h : M ≤ U+1) (h0 : Cover F b L U) (h1 : Cover F b M V) : Cover F b L V := by
  intro x hx hy
  by_cases hx' : x ≤ U
  · exact h0 x hx hx'
  · exact h1 x (by omega) hy

theorem shiftedTwo {α : Type} {F : Nat → α} {b q r e s H : Nat}
    (E : EqList F b q r e s 2 H) (hb : 4 ≤ b) (hq : 1 ≤ q) (hs : 1 ≤ s)
    (hR : b-2 ≤ r+s) : Cover F b 1 (b*(q+e-1)+(r+s)+2) := by
  apply windows b (r+s+2) 0 (by omega) (q+e-1)
  intro i hi
  have h0 := rowWindows E (by omega) hs i 0 (by omega) hq (by omega)
  have h2 := rowWindows E (by omega) hs i 1 (by omega) hq (by omega)
  simp only [Nat.mul_zero,Nat.add_zero] at h0
  simp only [Nat.mul_one] at h2
  simpa [Nat.add_assoc] using (coverUnion (show b*i+1+2 ≤ b*i+r+s+1 by omega) h0 h2)

-- All windows of width b-1 and their translates by b+1 miss at most
-- the first and last distinguished step, including the p=0 case.
theorem exceptionalWindows {α : Type} {F : Nat → α} (b : Nat) (hb : 4 ≤ b) : ∀ p,
    (∀ i ≤ p, Cover F b (b*i+1) (b*i+b-1)) →
    (∀ i ≤ p, Cover F b (b*i+b+2) (b*i+2*b)) →
    ∀ x, 1 ≤ x → x ≤ b*p+2*b → x ≠ b → x ≠ b*p+b+1 → Step F b x := by
  intro p
  induction p with
  | zero =>
    intro h0 h1 x hx hy hne hne'
    simp at hy hne'
    by_cases hz : x < b
    · exact h0 0 (by omega) x (by simp; omega) (by simp; omega)
    · exact h1 0 (by omega) x (by simp; omega) (by simp; omega)
  | succ p ih =>
    intro h0 h1 x hx hy hn hn'
    rw [Nat.mul_succ] at hy hn'
    by_cases hold : x ≤ b*p+2*b
    · by_cases hg : x = b*p+b+1
      · apply h0 (p+1) (by omega) x <;> rw [Nat.mul_succ] <;> omega
      · exact ih (fun i hi => h0 i (by omega)) (fun i hi => h1 i (by omega)) x hx hold hn hg
    · apply h1 (p+1) (by omega) x <;> rw [Nat.mul_succ] <;> omega

theorem exceptionalA {α : Type} {F : Nat → α} {b q e s : Nat}
    (E : EqList F b q q e s (b+1) (b+1)) (hb : 4 ≤ b) (hq : 1 ≤ q) (hs : 1 ≤ s)
    (hR : q+s+1=b) :
    ∀ x, 1 ≤ x → x ≤ b*(q+e-1)+2*b → x ≠ b → x ≠ b*(q+e-1)+b+1 → Step F b x := by
  apply exceptionalWindows b hb (q+e-1)
  · intro i hi x hx hy
    apply rowWindows E (by omega) hs i 0 (by omega) hq (by omega) x <;> simp <;> omega
  · intro i hi x hx hy
    apply rowWindows E (by omega) hs i 1 (by omega) hq (by omega) x <;> simp <;> omega

-- The t=2, m=b+1 exception has just one potentially missing step.
theorem exceptionalA2 {α : Type} {F : Nat → α} {b s : Nat}
    (E : EqList F b 1 1 0 s (b+1) (b+1)) (hb : 4 ≤ b) (hs : s+1=b) :
    ∀ x, 1 ≤ x → x ≤ 2*b+1 → x ≠ b+1 → Step F b x := by
  intro x hx hy hn
  by_cases hl : x ≤ b
  · apply rowWindows E (by omega) (by omega) 0 0 (by omega) (by omega) (by omega) x <;> simp <;> omega
  · apply rowWindows E (by omega) (by omega) 0 1 (by omega) (by omega) (by omega) x <;> simp <;> omega

-- Common-b shifts of a complete core preserve literal steps.
theorem shiftEq {α : Type} {F : Nat → α} {b q r e s h H k : Nat}
    (E : EqList F b q r e s h H) (hk : k ≤ e) :
    EqList (fun x => F (x+b*k)) b q r 0 s h H := by
  intro i hi j hj l hl u hu z hz
  have hl' : l=0 := by omega
  subst l
  simpa [Nat.add_comm,Nat.add_left_comm,Nat.add_assoc] using E i hi j hj k hk u hu z hz

theorem appendCommon {α : Type} {F : Nat → α} {b q r e s h H R : Nat}
    (E : EqList F b q r e s h H) (hR : b ≤ R)
    (core : ∀ G : Nat → α, EqList G b q r 0 s h H → Cover G b 1 R) :
    Cover F b 1 (b*e+R) := by
  apply windows b R 0 hR e
  intro i hi x hx hy
  let y := x-b*i
  have h := core (fun a => F (a+b*i)) (shiftEq E hi) y (by dsimp [y]; omega) (by dsimp [y]; omega)
  unfold Step at h ⊢
  dsimp at h
  have h0 : y+b*i=x := by dsimp [y]; omega
  have h1 : y+(b-1)+b*i=x+(b-1) := by omega
  rwa [h0,h1] at h

-- No forward pairs: the merged pair and one reverse pair give overlapping
-- intervals.  The two-reverse case also uses its genuine double-step edges.
theorem singleReverseCore {α : Type} {F : Nat → α} {b s H : Nat}
    (E : EqList F b 0 1 0 s (H+(b-1)) H) (hb : 4 ≤ b)
    (hH : H ≤ s+2) : Cover F b 1 (H+s) := by
  have low : Cover F b 1 (s+1) := by
    intro x hx hy
    have h := E 0 (by omega) 1 (by omega) 0 (by omega) (x-1) (by omega) 0 (by omega)
    simp at h
    unfold Step
    rw [show 1+(x-1)=x by omega,show b+(x-1)=x+(b-1) by omega] at h
    exact h
  have high : Cover F b H (H+s) := by
    intro x hx hy
    have h := E 0 (by omega) 0 (by omega) 0 (by omega) (x-H) (by omega) 1 (by omega)
    simp at h
    unfold Step
    rw [show x-H+H=x by omega,show x-H+(H+(b-1))=x+(b-1) by omega] at h
    exact h.symm
  exact coverUnion (by omega) low high

theorem doubleReverseCore {α : Type} {F : Nat → α} {b s : Nat}
    (E : EqList F b 0 2 0 s (2*b) 2) (hb : 4 ≤ b) (hs : b-2 ≤ s) :
    Cover F b 1 (b+2+s) := by
  have low : Cover F b 1 (s+1) := by
    intro x hx hy
    have h := E 0 (by omega) 1 (by omega) 0 (by omega) (x-1) (by omega) 0 (by omega)
    simp at h
    unfold Step
    rwa [show 1+(x-1)=x by omega,show b+(x-1)=x+(b-1) by omega] at h
  have high : Cover F b (b+2) (b+2+s) := by
    intro x hx hy
    have h := E 0 (by omega) 1 (by omega) 0 (by omega) (x-(b+2)) (by omega) 1 (by omega)
    simp at h
    unfold Step
    rw [show 1+(x-(b+2))+2*b=x+(b-1) by omega,
        show b+(x-(b+2))+2=x by omega] at h
    exact h.symm
  have jump : ∀ x, 2 ≤ x → x ≤ s+2 → F x = F (x+2*(b-1)) := by
    intro x hx hy
    have h := E 0 (by omega) 2 (by omega) 0 (by omega) (x-2) (by omega) 0 (by omega)
    simp at h
    rwa [show 2+(x-2)=x by omega,show b*2+(x-2)=x+2*(b-1) by omega] at h
  intro x hx hy
  by_cases hl : x ≤ s+1
  · exact low x hx hl
  by_cases hh : b+2 ≤ x
  · exact high x hh hy
  have cases : x=b ∨ x=b+1 := by omega
  rcases cases with h|h <;> subst x
  · have j := jump b (by omega) (by omega)
    have u := high (b+(b-1)) (by omega) (by omega)
    unfold Step at u ⊢
    rw [show b+(b-1)+(b-1)=b+2*(b-1) by omega] at u
    exact j.trans u.symm
  · have j := jump 2 (by omega) (by omega)
    have u := low 2 (by omega) (by omega)
    unfold Step at u ⊢
    rw [show 2+(b-1)=b+1 by omega] at u
    rw [show 2+2*(b-1)=b+1+(b-1) by omega] at j
    exact u.symm.trans j

-- The zero-unit equal-merged case with a common b-pair.
theorem zeroEqual {α : Type} {F : Nat → α} {b q : Nat}
    (E : EqList F b q q 1 0 2 2) (hb : 4 ≤ b) (hq : q+2=b) :
    Cover F b 1 (b*q+b) := by
  have win : ∀ i ≤ q, ∀ z ≤ 1, Cover F b (b*i+1+2*z) (b*i+q+2*z) := by
    intro i hi z hz x hx hy
    let j := x-(b*i+1+2*z)
    have hj : j<q := by dsimp [j]; omega
    have h0 := E i hi j (by omega) 1 (by omega) 0 (by omega) z hz
    have h1 := E i hi (j+1) (by omega) 0 (by omega) 0 (by omega) z hz
    simp only [Nat.mul_zero,Nat.zero_add,Nat.add_zero,Nat.mul_succ] at h0 h1
    have hy' : i+(b*j+b)+2*z = i+b*j+b+2*z := by omega
    rw [hy'] at h1
    have hx' : b*i+(j+1)+2*z=x := by dsimp [j]; omega
    have hx'' : b*i+j+b+2*z=x+(b-1) := by dsimp [j]; omega
    rw [hx'] at h1
    rw [hx''] at h0
    exact h1.trans h0.symm
  apply windows b b 0 (by omega) q
  intro i hi x hx hy
  have h0 := win i hi 0 (by omega)
  have h2 := win i hi 1 (by omega)
  simp only [Nat.mul_zero,Nat.add_zero] at h0
  simp only [Nat.mul_one] at h2
  exact (coverUnion (show b*i+1+2≤b*i+q+1 by omega) h0 h2) x (by omega) (by omega)

-- Zero-unit unequal-merged case: two explicit bridges close the low
-- residues b-1 and b that are outside the ordinary central windows.
theorem zeroUnequalLow {α : Type} {F : Nat → α} {b q r : Nat}
    (E : EqList F b q r 0 0 (b+1) 2) (hb : 4 ≤ b) (hq : q+2=b) (hr : r+1=b) :
    Cover F b 1 (b*q) := by
  have central : Cover F b (b+1) (b*q) := by
    have win : ∀ i ≤ q-2, Cover F b (b*i+1+b) (b*i+b+b) := by
      intro i hi x hx hy
      let j := x-(b*i+b+1)
      have hj : j≤r := by dsimp [j]; omega
      have h0 := E i (by omega) j hj 0 (by omega) 0 (by omega) 1 (by omega)
      have h1 := E (i+2) (by omega) j hj 0 (by omega) 0 (by omega) 0 (by omega)
      simp only [Nat.mul_zero,Nat.add_zero,Nat.mul_one] at h0 h1
      rw [show i+2=(i+1)+1 by omega,Nat.mul_succ,Nat.mul_succ] at h1
      rw [show i+1+1+b*j=i+b*j+2 by omega] at h1
      rw [show b*i+j+(b+1)=x by dsimp [j]; omega] at h0
      rw [show b*i+b+b+j=x+(b-1) by dsimp [j]; omega] at h1
      exact h0.trans h1.symm
    have h := windows b b b (by omega) (q-2) (by intro i hi; simpa [Nat.add_assoc] using win i hi)
    have he : b*(q-2)+b+b=b*q := by
      have hq' : q=(q-2)+1+1 := by omega
      calc
        b*(q-2)+b+b = b*((q-2)+1+1) := by simp [Nat.mul_succ]
        _ = b*q := congrArg (b*·) hq'.symm
    rw [he] at h
    simpa only [Nat.add_comm 1 b] using h
  intro x hx hy
  by_cases hc : b+1≤x
  · exact central x hc hy
  by_cases h1 : x=1
  · subst x
    have h := E 0 (by omega) 1 (by omega) 0 (by omega) 0 (by omega) 0 (by omega)
    simp at h
    unfold Step
    simpa [show 1+(b-1)=b by omega] using h
  by_cases hsmall : x≤q
  · have a := E 0 (by omega) x (by omega) 0 (by omega) 0 (by omega) 0 (by omega)
    have c := E 1 (by omega) (x-1) (by omega) 0 (by omega) 0 (by omega) 0 (by omega)
    simp only [Nat.mul_zero,Nat.zero_add,Nat.add_zero,Nat.mul_one] at a c
    have hxmul : b*x=b*(x-1)+b := by
      calc
        b*x = b*((x-1)+1) := congrArg (b*·) (by omega)
        _ = b*(x-1)+b := by rw [Nat.mul_succ]
    have hp : b≤b*(x-1) := by
      simpa using Nat.mul_le_mul_left b (show 1≤x-1 by omega)
    have hqmul : b*(x-1)+b≤b*q := by
      rw [← hxmul]
      exact Nat.mul_le_mul_left b hsmall
    have s := central (b*(x-1)+1) (by omega) (by omega)
    unfold Step at s ⊢
    rw [show b*(x-1)+1+(b-1)=b*x by omega] at s
    rw [show b+(x-1)=x+(b-1) by omega,show 1+b*(x-1)=b*(x-1)+1 by omega] at c
    exact a.trans (s.symm.trans c.symm)
  have hxlast : x=b-1 ∨ x=b := by omega
  rcases hxlast with h|h <;> subst x
  · have a := E (q-1) (by omega) 0 (by omega) 0 (by omega) 0 (by omega) 1 (by omega)
    have c := E 1 (by omega) q (by omega) 0 (by omega) 0 (by omega) 0 (by omega)
    simp only [Nat.mul_zero,Nat.zero_add,Nat.add_zero,Nat.mul_one] at a c
    have hmul : b*q=b*(q-1)+b := by
      calc
        b*q = b*((q-1)+1) := congrArg (b*·) (by omega)
        _ = b*(q-1)+b := by rw [Nat.mul_succ]
    rw [show b*(q-1)+(b+1)=1+b*q by omega,show q-1+2=b-1 by omega] at a
    rw [show b+q=(b-1)+(b-1) by omega] at c
    exact a.symm.trans c.symm
  · have a := E q (by omega) 0 (by omega) 0 (by omega) 0 (by omega) 1 (by omega)
    have c := E 1 (by omega) r (by omega) 0 (by omega) 0 (by omega) 0 (by omega)
    simp only [Nat.mul_zero,Nat.zero_add,Nat.add_zero,Nat.mul_one] at a c
    have hmul : b*r=b*q+b := by rw [show r=q+1 by omega,Nat.mul_succ]
    rw [show b*q+(b+1)=1+b*r by omega,show q+2=b by omega] at a
    rw [show b+r=b+(b-1) by omega] at c
    exact a.symm.trans c.symm

-- Complementing the tuple is literal subtraction from the total counts.
theorem reflectEq {α : Type} {F : Nat → α} {b q r e s h H N : Nat}
    (E : EqList F b q r e s h H)
    (hN : N=b*q+r+b*e+s+h) (hN' : N=q+b*r+b*e+s+H) :
    EqList (fun x => F (N-x)) b q r e s h H := by
  intro i hi j hj k hk u hu z hz
  have c := E (q-i) (by omega) (r-j) (by omega) (e-k) (by omega) (s-u) (by omega) (1-z) (by omega)
  simp only [Nat.mul_sub_left_distrib] at c
  have hi' := Nat.mul_le_mul_left b hi
  have hj' := Nat.mul_le_mul_left b hj
  have hk' := Nat.mul_le_mul_left b hk
  have hz' := Nat.mul_le_mul_left h hz
  have hz'' := Nat.mul_le_mul_left H hz
  simp only [Nat.mul_one] at c hz' hz''
  dsimp
  rw [show b*q-b*i+(r-j)+(b*e-b*k)+(s-u)+(h-h*z)=N-(b*i+j+b*k+u+h*z) by omega,
      show q-i+(b*r-b*j)+(b*e-b*k)+(s-u)+(H-H*z)=N-(i+b*j+b*k+u+H*z) by omega] at c
  exact c

theorem zeroUnequal {α : Type} {F : Nat → α} {b q r : Nat}
    (E : EqList F b q r 0 0 (b+1) 2) (hb : 4 ≤ b) (hq : q+2=b) (hr : r+1=b) :
    Cover F b 1 (b*q+b) := by
  have low := zeroUnequalLow E hb hq hr
  let N := b*q+2*b
  have hmul : b*r=b*q+b := by rw [show r=q+1 by omega,Nat.mul_succ]
  have rev := reflectEq E (N:=N) (by dsimp [N]; omega) (by dsimp [N]; omega)
  have revlow := zeroUnequalLow rev hb hq hr
  intro x hx hy
  by_cases h : x≤b*q
  · exact low x hx h
  let y := N-(x+(b-1))
  have hy' : 1≤y := by dsimp [y,N]; omega
  have hy'' : y≤b*q := by
    have hpos : b≤b*q := by simpa using Nat.mul_le_mul_left b (show 1≤q by omega)
    dsimp [y,N]; omega
  have c := revlow y hy' hy''
  unfold Step at c ⊢
  dsimp at c
  rw [show N-y=x+(b-1) by dsimp [y,N]; omega,
      show N-(y+(b-1))=x by dsimp [y,N]; omega] at c
  exact c.symm


theorem strideNext (b x y : Nat) (h : x+1=y) : b*y=b*x+b := by
  rw [← h,Nat.mul_succ]

theorem wideRows {α : Type} {F : Nat → α} {b q r e s h H : Nat}
    (E : EqList F b q r e s h H) (hb : 1 ≤ b) (hq : 1 ≤ q) (hs : 1 ≤ s)
    (hR : b≤r+s) (hh : h≤b*(q+e-1)+r+s) :
    Cover F b 1 (b*(q+e-1)+r+s+h) := by
  have low : Cover F b 1 (b*(q+e-1)+r+s) := by
    have z := windows (F:=F) b (r+s) 0 hR (q+e-1) (by
      intro i hi
      simpa [Nat.add_assoc] using rowWindows E hb hs i 0 (by omega) hq (by omega))
    simpa [Nat.add_assoc] using z
  have high : Cover F b (1+h) (b*(q+e-1)+r+s+h) := by
    have z := windows (F:=F) b (r+s) h hR (q+e-1) (by
      intro i hi
      simpa [Nat.add_assoc] using rowWindows E hb hs i 1 (by omega) hq (by omega))
    simpa [Nat.add_assoc] using z
  exact coverUnion (by omega) low high

theorem threeBlockMixed {α : Type} {F : Nat → α} {b s : Nat}
    (E : EqList F b 1 2 0 s (2*b) (b+1)) (hb : 4≤b) (hs : s+2=b) :
    Cover F b 1 (3*b) := by
  have ex : ∀ x, 1≤x → x≤3*b → x≠b → x≠2*b+1 → Step F b x := by
    intro x hx hy hn hn'
    apply exceptionalWindows b hb 1 _ _ x hx (by omega) hn (by omega)
    · intro i hi y hl hu
      have H := columnWindows E (by omega) (by omega) i 0 (by omega) (by omega) (by omega)
      simp only [Nat.mul_zero,Nat.add_zero] at H
      exact H y (by omega) (by omega)
    · intro i hi y hl hu
      have H := columnWindows E (by omega) (by omega) i 1 (by omega) (by omega) (by omega)
      simp only [Nat.mul_one] at H
      exact H y (by omega) (by omega)
  intro x hx hy
  by_cases hn : x=b
  · have H := rowWindows E (by omega) (by omega) 0 0 (by omega) (by omega) (by omega)
    simp at H
    exact H x (by omega) (by omega)
  by_cases hn' : x=2*b+1
  · have H := rowWindows E (by omega) (by omega) 0 1 (by omega) (by omega) (by omega)
    simp at H
    exact H x (by omega) (by omega)
  exact ex x hx hy hn hn'

/-- Complete local dichotomy at the two remaining binary boundary arities.
The exceptional types are A (equal merged count one), E (all common bits
flip with zero merged counts) and H (three blocks, both merged counts two).
The theorem states coverage of every interior residue step for all other
literal overlap lists. No finite truncation or native_decide is involved. -/
theorem boundaryLocal {α : Type} (F : Nat → α) (b t m a ap q r e s : Nat)
    (hb : 4≤b) (ht : 2≤t) (hmt : t<m) (hm : m=b ∨ (m=b+1 ∧ t=2))
    (ha : ap≤a) (ha2 : a≤2) (hq : a+q+e=t) (hr : r+ap=q+a) (hs : s+q+2=m+ap)
    (hne : a>ap ∨ q>0)
    (E : EqList F b q r e s (2+(b-1)*a) (2+(b-1)*ap)) :
    Cover F b 1 (b*(t-1)+m) ∨
    (a=1 ∧ ap=1 ∧ q>0 ∧
      ((m=b ∧ ∀ x, 1≤x → x≤b*(t-1)+m → x≠b → x≠b*(t-1)+1 → Step F b x) ∨
       (m=b+1 ∧ t=2 ∧ ∀ x, 1≤x → x≤2*b+1 → x≠b+1 → Step F b x))) ∨
    (a=0 ∧ ap=0 ∧ e=0 ∧ s=0 ∧ m=t+2) ∨
    (a=2 ∧ ap=2 ∧ q=1 ∧ e=0 ∧ t=3) := by
  have mm : b≤m := by omega
  have cases : a=0 ∨ a=1 ∨ a=2 := by omega
  rcases cases with h|h|h <;> subst a
  · have h : ap=0 := by omega
    subst ap
    have h : r=q := by omega
    subst r
    simp only [Nat.mul_zero,Nat.add_zero] at E
    by_cases hz : s=0
    · have hcase : m=b := by omega
      have hq' : q+2=b := by omega
      by_cases he : e=0
      · exact Or.inr (Or.inr (Or.inl ⟨rfl,rfl,he,hz,by omega⟩))
      · have he' : e=1 := by omega
        subst e; subst s
        left
        have z := zeroEqual E hb hq'
        have h : t-1=q := by omega
        simpa [h,hcase] using z
    · left
      have z := shiftedTwo E hb (by omega) (by omega) (by omega)
      have h : q+e-1=t-1 := by omega
      rw [h] at z
      exact fun x hx hy => z x hx (by omega)
  · have cases : ap=0 ∨ ap=1 := by omega
    rcases cases with h|h <;> subst ap
    · have h : 2+(b-1)*1=b+1 := by omega
      simp only [h,Nat.mul_zero,Nat.add_zero] at E
      by_cases hz : s=0
      · have hcase : m=b := by omega
        have he : e=0 := by omega
        subst e; subst s
        have z := zeroUnequal E hb (by omega) (by omega)
        have htq : t-1=q := by omega
        left
        simpa [htq,hcase] using z
      · left
        by_cases hq0 : q=0
        · subst q
          have h : r=1 := by omega
          subst r
          have hE : EqList F b 0 1 e s (2+(b-1)) 2 := by
            rwa [show 2+(b-1)=b+1 by omega]
          have z := appendCommon hE (R:=2+s) (by omega)
            (fun G H => singleReverseCore H hb (by omega))
          have he : e=t-1 := by omega
          simpa only [he,show 2+s=m by omega] using z
        · have z := shiftedTwo (swapEq E) hb (by omega) (by omega) (by omega)
          have h : r+e-1=t-1 := by omega
          rw [h] at z
          exact fun x hx hy => z x hx (by omega)
    · have h : r=q := by omega
      subst r
      have h : 2+(b-1)*1=b+1 := by omega
      simp only [h] at E
      right; left
      refine ⟨rfl,rfl,by omega,?_⟩
      rcases hm with hm|⟨hm,ht2⟩
      · left; refine ⟨hm,?_⟩
        have z := exceptionalA E hb (by omega) (by omega) (by omega)
        have h := strideNext b (q+e-1) (t-1) (by omega)
        intro x hx hy hn hn'
        apply z x hx (by omega) hn (by omega)
      · right; refine ⟨hm,ht2,?_⟩
        have he : e=0 := by omega
        have hq1 : q=1 := by omega
        subst e; subst q
        exact exceptionalA2 E hb (by omega)
  · have h2 : 2+(b-1)*2=2*b := by omega
    simp only [h2] at E
    by_cases hq0 : q=0
    · subst q
      have cases : ap=0 ∨ ap=1 := by omega
      left
      rcases cases with h|h <;> subst ap
      · have h : r=2 := by omega
        subst r
        simp only [Nat.mul_zero,Nat.add_zero] at E
        have z := appendCommon E (R:=b+2+s) (by omega)
          (fun G H => doubleReverseCore H hb (by omega))
        have h := strideNext b e (t-1) (by omega)
        exact fun x hx hy => z x hx (by omega)
      · have h : r=1 := by omega
        subst r
        have h : 2+(b-1)*1=b+1 := by omega
        simp only [h] at E
        have hE : EqList F b 0 1 e s (b+1+(b-1)) (b+1) := by
          rwa [show b+1+(b-1)=2*b by omega]
        have z := appendCommon hE (R:=b+1+s) (by omega)
          (fun G H => singleReverseCore H hb (by omega))
        have h := strideNext b e (t-1) (by omega)
        exact fun x hx hy => z x hx (by omega)
    · have hcase : m=b := by omega
      have hpos : 1≤s := by omega
      by_cases ht4 : 4≤t
      · left
        have hmul : b≤b*(q+e-1) := by
          simpa using Nat.mul_le_mul_left b (show 1≤q+e-1 by omega)
        have z := wideRows E (by omega) (by omega) hpos (by omega) (by omega)
        have h := strideNext b (q+e-1) (t-2) (by omega)
        have h' := strideNext b (t-2) (t-1) (by omega)
        exact fun x hx hy => z x hx (by omega)
      · have ht3 : t=3 := by omega
        have hq1 : q=1 := by omega
        have he : e=0 := by omega
        subst q; subst e; subst t
        have cases : ap=0 ∨ ap=1 ∨ ap=2 := by omega
        rcases cases with h|h|h <;> subst ap
        · left
          have h : r=3 := by omega
          subst r
          simp only [Nat.mul_zero,Nat.add_zero] at E
          have z := shiftedTwo (swapEq E) hb (by omega) hpos (by omega)
          exact fun x hx hy => z x hx (by simp; omega)
        · left
          have h : r=2 := by omega
          subst r
          have h : 2+(b-1)*1=b+1 := by omega
          simp only [h] at E
          have z := threeBlockMixed E hb (by omega)
          exact fun x hx hy => z x hx (by simp at hy; omega)
        · exact Or.inr (Or.inr (Or.inr ⟨rfl,rfl,rfl,rfl,rfl⟩))

-- At the one-extra-free-variable boundary, only a two-marked-class
-- support can take the exceptional value B.
def PairValue {α : Type} (F : Nat → α) (b x y : Nat) : α :=
  F (2+(b-1)*(x+y))

def FreeValue {α : Type} (F : Nat → α) (b k : Nat) : α :=
  F (b+1+(b-1)*k)

theorem pairB {α : Type} {F : Nat → α} {b x y : Nat}
    (hb : 4≤b) (hx : x≤1) (hy : y≤1)
    (hA : F 2=F (b+1)) (hne : F (b+1)≠F (2*b)) :
    PairValue F b x y=F (2*b) ↔ x=1 ∧ y=1 := by
  have h : x=0 ∨ x=1 := by omega
  have h' : y=0 ∨ y=1 := by omega
  rcases h with h|h <;> rcases h' with h'|h' <;> subst x <;> subst y <;>
    simp [PairValue, Nat.mul_succ, show 2+(b-1)=b+1 by omega,
      show 2+(b-1)*2=2*b by omega, show 2+(b-1)+(b-1)=2*b by omega,
      show 2+(b-1+(b-1))=2*b by omega, hA, hne]

theorem freeB {α : Type} {F : Nat → α} {b k : Nat}
    (hb : 4≤b) (hk : k≤2) (hB : F (2*b)=F (3*b-1))
    (hne : F (b+1)≠F (2*b)) :
    FreeValue F b k=F (2*b) ↔ 0<k := by
  have h : k=0 ∨ k=1 ∨ k=2 := by omega
  rcases h with h|h|h <;> subst k
  · simp [FreeValue,hne]
  · simp [FreeValue,show b+1+(b-1)=2*b by omega]
  · simp [FreeValue,show b+1+(b-1)*2=3*b-1 by omega,←hB]

/-- The three comparisons in the actual packing switch forbid a marked
free vertex, assuming the sole exceptional residue step is unequal.
Original blocks C,D and free U; switches use blocks U\{u},D and
U\{u},C, with free sets C∪{u} and D∪{u}, respectively. -/
theorem threePackingA2 {α : Type} {F : Nat → α} {b : Nat}
    (hb : 4≤b) (hA : F 2=F (b+1)) (hB : F (2*b)=F (3*b-1))
    (hne : F (b+1)≠F (2*b))
    (k k1 k2 c d u v1 u1 v2 u2 : Nat)
    (hk : k≤2) (hk1 : k1≤2) (hk2 : k2≤2)
    (hc : c≤1) (hd : d≤1) (hu : u≤1)
    (hv1 : v1≤1) (hu1 : u1≤1) (hv2 : v2≤1) (hu2 : u2≤1)
    (hmarks : c+d+u≤2) (hinc1 : u1≤k1) (hinc2 : u2≤k2)
    (hU1 : FreeValue F b k=PairValue F b v1 u1)
    (hU2 : FreeValue F b k=PairValue F b v2 u2)
    (hC : PairValue F b c u=FreeValue F b k1)
    (hD : PairValue F b d u=FreeValue F b k2) : k=0 := by
  apply Classical.byContradiction
  intro hn
  have hkpos : 0<k := by omega
  have hU := (freeB hb hk hB hne).mpr hkpos
  have h1 := (pairB hb hv1 hu1 hA hne).mp (hU1.symm.trans hU)
  have h2 := (pairB hb hv2 hu2 hA hne).mp (hU2.symm.trans hU)
  have hC' := (freeB hb hk1 hB hne).mpr (show 0<k1 by omega)
  have hD' := (freeB hb hk2 hB hne).mpr (show 0<k2 by omega)
  have h3 := (pairB hb hc hu hA hne).mp (hC.trans hC')
  have h4 := (pairB hb hd hu hA hne).mp (hD.trans hD')
  omega

-- At m=b the two exceptional starts have distinct residues. This
-- establishes the entire marked-free-count chain above its first step.
theorem boundaryHighChain {α : Type} {F : Nat → α} {b t : Nat}
    (hb : 4≤b) (ht : 2≤t) (htb : t<b)
    (H : ∀ x, 1≤x → x≤b*(t-1)+b → x≠b → x≠b*(t-1)+1 → Step F b x)
    (k : Nat) (hk : 1≤k) (hk' : k≤t) : F (b+(b-1)*k)=F (b+(b-1)) := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h0 : k=0
    · subst k; simp
    · have hpos : 1≤k := by omega
      have hm := Nat.mul_le_mul_left (b-1) (show k≤t-1 by omega)
      have hmul : b*(t-1)=(b-1)*(t-1)+(t-1) := by
        calc
          b*(t-1) = ((b-1)+1)*(t-1) := by rw [show (b-1)+1=b by omega]
          _ = (b-1)*(t-1)+(t-1) := by rw [Nat.add_mul,Nat.one_mul]
      have hlo : b≤b+(b-1)*k := by omega
      have hn : b+(b-1)*k≠b := by
        have z := Nat.mul_le_mul_left (b-1) hpos
        simp at z; omega
      have hn' : b+(b-1)*k≠b*(t-1)+1 := by
        by_cases hlast : k=t-1
        · rw [hlast,hmul]; omega
        · have hz := Nat.mul_le_mul_left (b-1) (show k≤t-2 by omega)
          have hmul' : (b-1)*(t-1)=(b-1)*(t-2)+(b-1) := by
            rw [show t-1=(t-2)+1 by omega,Nat.mul_succ]
          omega
      have hs := H (b+(b-1)*k) (by omega) (by omega) hn hn'
      unfold Step at hs
      rw [Nat.mul_succ,←Nat.add_assoc]
      exact hs.symm.trans (ih hpos (by omega))

#print axioms boundaryLocal
#print axioms threePackingA2
#print axioms boundaryHighChain

end UniformBoundary29
