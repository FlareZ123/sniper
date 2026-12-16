import Std

namespace ForestEndpointAligned74

-- All correction denominators have exponent at least S; J_L's
-- second negative moment begins strictly above 2B.
theorem window_margins (a b u v H S B1 B E M c g : Nat)
    (hH : H=u+v) (hS : S=a+b) (hu : u<b) (hv : b+v<B1)
    (hB : B1<B) (hT : S+E=B1+B) (hE : E<=H)
    (hM : M=S+B+c) (hc : 0<c) (hg : g<E) :
    H<B1 ∧ H<S ∧ S<M-(b+v) ∧ S<M-S+a ∧ S<M-B+b ∧
      B<M-(a+u) ∧ S+g<2*B ∧ 2*H<M ∧ H+g<S+g := by omega

-- A late terminal digit makes the entire leading-digit range visible.
theorem late_window (H w g E d S B1 B : Nat)
    (hH : H=w+g) (hw : E+d<=w+2*g) (hT : S+E=B1+B)
    (hB : H<B1) (hB' : B1<B) (hd : d+g<=H) :
    H+d<S+g ∧ H+d<2*B1+E := by omega

-- The last negative event in the terminal block of alternating signs
-- is at E-g or E-2g, so its first repeat is already a late digit.
theorem terminal_repeat (w E g d b : Nat)
    (hb : E<=b+2*g) (hw : b+d<=w) : E+d<=w+2*g := by omega

-- If the finite alternating block ended and there is no digit in the
-- next two g-steps, an early endpoint implies d exceeds all r events.
theorem initial_gap_budget (k r j g d : Nat)
    (hjr : j+r<=k+1) (hjk : j<=k+1)
    (hgap : (k+1-j)*g<d) : r*g<d := by
  have h : r<=k+1-j := by omega
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right g h) hgap

theorem finite_prefix (k m r g d : Nat)
    (hr : r=min k m) (hm : d<=m*g) (hgap : r*g<d) :
    k<m ∧ k*g<d := by
  by_cases h : k<m
  · have hkm : k<=m := by omega
    rw [hr, Nat.min_eq_left hkm] at hgap
    exact ⟨h,hgap⟩
  · have hmk : m<=k := by omega
    rw [hr, Nat.min_eq_right hmk] at hgap
    omega

-- The raw block has no carry in its own range if d>E.
theorem no_early_repeat (E d a n : Nat)
    (hd : E<d) (hn : 0<n) : E<a+n*d := by
  have h := Nat.mul_le_mul_right d (show 1<=n by omega)
  simp at h
  omega

-- At most four residue classes of outer gaps survive, each with kappa
-- positions; mass geometry forces the internal count into A53's range.
theorem four_residue_hull (f d H w g kappa R I : Nat)
    (hd : 0<d) (hg : 0<g) (hH : H=w+g) (hwd : d<=w)
    (hM : 2*H<f*d) (hk : kappa=w/d+1)
    (hR : R<=4*kappa) (hI : I=R+4) : I<=4*f := by
  have hdiv := Nat.div_mul_le_self w d
  have h2 : (2*(kappa-1))*d < f*d := by
    rw [Nat.mul_assoc]
    have heq : kappa-1=w/d := by rw [hk]; simp
    rw [heq]
    omega
  have hcount := Nat.lt_of_mul_lt_mul_right h2
  have hthree : 3<=f := by
    by_cases hf : 3<=f
    · exact hf
    · have hsmall : f<=2 := by omega
      have h := Nat.mul_le_mul_right d hsmall
      omega
  omega

-- All-even profiles with B>2H+g expose at least three distinct required
-- digits before any paired correction or double-inner product.
theorem all_even_large_B (H g B1 B S d : Nat)
    (hB : 2*H+g<B) (hB1 : H<B1) (hH : 2*g<=H)
    (hT : S+H=B+B1) (hd : d+g=H+B1) :
    H<d ∧ d+3*g<S+g ∧ d+3*g<H+2*B1 := by omega

theorem all_even_small_hull (f d M H B1 B S c g : Nat)
    (hM : M=f*d) (hd : d+g=H+B1) (hS : S+H=B+B1)
    (hm : M=S+B+c) (hB : H<B) (hf : 0<f) : 2<=f := by
  by_cases h : 2<=f
  · exact h
  · have heq : f=1 := by omega
    rw [heq, Nat.one_mul] at hM
    omega

#print axioms window_margins
#print axioms late_window
#print axioms terminal_repeat
#print axioms initial_gap_budget
#print axioms finite_prefix
#print axioms no_early_repeat
#print axioms four_residue_hull
#print axioms all_even_large_B
#print axioms all_even_small_hull
end ForestEndpointAligned74
