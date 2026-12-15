import Std

namespace ScalarThreshold100

variable {R : Type}

/-- Unit-bearing Fourier states are scalar C_i or immediate mixed M_i. -/
structure State where
  low : Nat
  high : Nat
  pos : 0 < low
  ord : low ≤ high
  gap : high ≤ low + 1

def Scalar (x : State) : Prop := x.low = x.high

def Match (f : Nat → R) (x y : State) : Prop :=
  (f x.low = f y.low ∧ f x.high = f y.high) ∨
  (f x.low = f y.high ∧ f x.high = f y.low)

def Pair (f : Nat → R) (x : State) (a b : R) : Prop :=
  (f x.low = a ∧ f x.high = b) ∨ (f x.low = b ∧ f x.high = a)

theorem match_symm (f : Nat → R) (x y : State) (h : Match f x y) : Match f y x := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · exact Or.inl ⟨h1.symm,h2.symm⟩
  · exact Or.inr ⟨h2.symm,h1.symm⟩

theorem pair_transport (f : Nat → R) (x y : State) (a b : R)
    (h : Match f x y) (hx : Pair f x a b) : Pair f y a b := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩ <;> rcases hx with ⟨e1,e2⟩ | ⟨e1,e2⟩
  · exact Or.inl ⟨h1.symm.trans e1,h2.symm.trans e2⟩
  · exact Or.inr ⟨h1.symm.trans e1,h2.symm.trans e2⟩
  · exact Or.inr ⟨h2.symm.trans e2,h1.symm.trans e1⟩
  · exact Or.inl ⟨h2.symm.trans e2,h1.symm.trans e1⟩

theorem scalar_pair (f : Nat → R) (x : State) (a b : R)
    (hx : Scalar x) (h : Pair f x a b) : a = b := by
  unfold Scalar at hx
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩
  · rw [← hx] at h2
    exact h1.symm.trans h2
  · rw [← hx] at h2
    exact h2.symm.trans h1

theorem mixed_high (x : State) (h : ¬ Scalar x) : x.high = x.low + 1 := by
  unfold Scalar at h
  have := x.ord
  have := x.gap
  omega

/-- Abstract anchored-switch prefix certificate, oriented from shorter low grade.
The final premise is the scalar-prefix obstruction for a mixed endpoint. -/
def Prefix (f : Nat → R) (allowed : State → Prop) (x y : State) : Prop :=
  ∀ k, 0 < k → k ≤ x.low →
    ∃ u v : State, u.low = k ∧ k + (y.low - x.low) ≤ v.low ∧
      v.low ≤ k + 2 ∧ Match f u v ∧ (¬ Scalar x → ¬ Scalar u) ∧ allowed u ∧ allowed v

/-- All labels before t merge; the first departure gives an invariant
upper-grade cut, even across a two-step axis move. -/
theorem collapsed_cut (f : Nat → R) (x y : State) (t : Nat)
    (ht : 3 ≤ t) (h0 : ∀ i, 0 < i → i < t → f i = f 1)
    (depart : f t ≠ f 1) (hm : Match f x y)
    (hl : y.low ≤ x.low + 2) (hh : y.high ≤ x.high + 2)
    (allowed : State → Prop) (pref : Prefix f allowed x y) (hx : x.high < t) (hy : t ≤ y.high) : False := by
  have xp : Pair f x (f 1) (f 1) := Or.inl ⟨h0 x.low x.pos (by have := x.ord; omega),
    h0 x.high (by have := x.pos; have := x.ord; omega) hx⟩
  have yp := pair_transport f x y (f 1) (f 1) hm xp
  have yl : f y.low = f 1 := by rcases yp with h|h <;> exact h.1
  have yh : f y.high = f 1 := by rcases yp with h|h <;> exact h.2
  have hne : y.high ≠ t := by intro e; rw [e] at yh; exact depart yh
  have yhigh : y.high = t + 1 := by omega
  have xhigh : x.high = t - 1 := by omega
  have ylow : y.low = t + 1 := by
    have := y.ord
    have := y.gap
    by_cases he : y.low = t + 1
    · exact he
    · have eq : y.low = t := by omega
      rw [eq] at yl
      exact False.elim (depart yl)
  have xlow : x.low = t - 1 := by have := x.ord; omega
  obtain ⟨u,v,hu,hv1,hv2,hmatch,_,_,_⟩ := pref (t-2) (by omega) (by omega)
  have vlow : v.low = t := by omega
  have uh : u.high < t := by have := u.gap; omega
  have up : Pair f u (f 1) (f 1) := Or.inl ⟨h0 u.low u.pos (by omega),
    h0 u.high (by have := u.pos; have := u.ord; omega) uh⟩
  have vp := pair_transport f u v (f 1) (f 1) hmatch up
  rcases vp with h|h <;> exact depart (by simpa [vlow] using h.1)

/-- Distinct alternating residues up to the first nonalternating label.
All scalar states, together with the high mixed states, form an invariant cut.
The lower mixed endpoint has mixed shortest prefixes. -/
theorem separated_cut (f : Nat → R) (x y : State) (t : Nat) (a b : R)
    (ht : 4 ≤ t) (hab : a ≠ b)
    (early : ∀ z : State, z.low < t-1 → ¬ Scalar z → Pair f z a b)
    (boundary : ∀ z : State, z.low = t-1 → ¬ Scalar z → ¬ Pair f z a b)
    (hm : Match f x y) (hl : y.low ≤ x.low + 2) (allowed : State → Prop) (pref : Prefix f allowed x y)
    (hx : x.low < t-1 ∧ ¬ Scalar x)
    (hy : Scalar y ∨ t-1 ≤ y.low) : False := by
  have xp := early x hx.1 hx.2
  have yp := pair_transport f x y a b hm xp
  have yns : ¬ Scalar y := by intro h; exact hab (scalar_pair f y a b h yp)
  have yhi : t-1 ≤ y.low := by rcases hy with h|h; exact False.elim (yns h); exact h
  by_cases eq : y.low = t-1
  · exact boundary y eq yns yp
  · have ylow : y.low = t := by omega
    have xlow : x.low = t-2 := by omega
    obtain ⟨u,v,hu,hv1,hv2,hmatch,umix,_,_⟩ := pref (t-3) (by omega) (by omega)
    have vlow : v.low = t-1 := by omega
    have up := early u (by omega) (umix hx.2)
    have vp := pair_transport f u v a b hmatch up
    have vns : ¬ Scalar v := by intro h; exact hab (scalar_pair f v a b h vp)
    exact boundary v vlow vns vp

/-- At the crossed low residue pattern, a positive length jump with lower
length at least two forces a shifted grade-two prefix into grade three or four.
If scalar grade three is absent, neither target can match the collapsed M2. -/
theorem crossed_high_cut (f : Nat → R) (x y : State)
    (h23 : f 2 = f 3) (h24 : f 2 ≠ f 4)
    (allowed : State → Prop) (pref : Prefix f allowed x y) (hx : 2 ≤ x.low) (hy : x.low < y.low)
    (noLowScalar : ∀ z : State, allowed z → z.low < 4 → ¬ Scalar z) : False := by
  obtain ⟨u,v,hu,hv1,hv2,hmatch,_,uok,vok⟩ := pref 2 (by omega) hx
  have uhigh : u.high = 3 := by
    have h := mixed_high u (noLowScalar u uok (by omega))
    omega
  have up : Pair f u (f 2) (f 2) := Or.inl ⟨by rw [hu], by rw [uhigh, ← h23]⟩
  have vp := pair_transport f u v (f 2) (f 2) hmatch up
  have vlo : 3 ≤ v.low := by omega
  have vhi : v.low ≤ 4 := by omega
  by_cases h : v.low = 3
  · have vh : v.high = 4 := by
      have hm := mixed_high v (noLowScalar v vok (by omega))
      omega
    rcases vp with e|e <;> exact h24 (by simpa [vh] using e.2.symm)
  · have vl : v.low = 4 := by omega
    rcases vp with e|e <;> exact h24 (by simpa [vl] using e.1.symm)

/-- The state alphabet permits three kinds of cuts. The level is the upper
label t; the mixed-low cut has threshold t-1. -/
inductive Cut where
  | upper (t : Nat)
  | scalarOrMixed (t : Nat)
  | low (t : Nat)

def level : Cut → Nat
  | .upper t | .scalarOrMixed t | .low t => t

def Holds (c : Cut) (x : State) : Prop :=
  match c with
  | .upper t => t ≤ x.high
  | .scalarOrMixed t => Scalar x ∨ t-1 ≤ x.low
  | .low t => t-1 ≤ x.low

/-- The numerical cut is always meaningful away from axes. Its only
non-nested possibility comes from scalar grades below a later upper or low cut. -/
def Compatible (s : Nat) : Cut → Prop
  | .upper t => 4 ≤ t ∧ t ≤ s
  | .scalarOrMixed t => 4 ≤ t
  | .low t => 4 ≤ t ∧ t-1 ≤ s

theorem scalar_start (s : Nat) (x : State) (c : Cut)
    (hx : Scalar x) (hs : s ≤ x.low) (hc : Compatible s c) : Holds c x := by
  cases c <;> simp [Holds,Compatible] at *
  · have := x.ord; omega
  · exact Or.inl hx
  · omega

theorem descending_cut (s : Nat) (x : State) (c d : Cut)
    (hs : Scalar x → s ≤ x.low) (hd : Compatible s d)
    (horder : level d ≤ level c) (hc : Holds c x) : Holds d x := by
  have hgap := x.gap
  have hord := x.ord
  by_cases hsc : Scalar x
  · exact scalar_start s x d hsc (hs hsc) hd
  · have hm := mixed_high x hsc
    cases c <;> cases d <;> simp [level,Holds,Compatible,hsc] at * <;> omega

theorem terminal_cut (s : Nat) (x : State) (c : Cut)
    (hs : 3 ≤ s) (hsc : Scalar x → s ≤ x.low)
    (hc : Compatible s c) (hh : Holds c x) : 3 ≤ x.low := by
  have := x.gap
  cases c <;> simp [Compatible,Holds] at *
  · omega
  · rcases hh with h|h
    · exact Nat.le_trans hs (hsc h)
    · omega
  · omega

#print axioms match_symm
#print axioms pair_transport
#print axioms scalar_pair
#print axioms mixed_high
#print axioms collapsed_cut
#print axioms separated_cut
#print axioms crossed_high_cut
#print axioms scalar_start
#print axioms descending_cut
#print axioms terminal_cut

end ScalarThreshold100
