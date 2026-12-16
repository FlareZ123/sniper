import Std

namespace DeficitMatching67

def nsum (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => nsum f n + f n

theorem nsum_add (f g : Nat → Nat) (n : Nat) :
    nsum (fun i => f i + g i) n = nsum f n + nsum g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [nsum, ih]; omega

theorem nsum_const (b n : Nat) : nsum (fun _ => b) n = n*b := by
  induction n with
  | zero => simp [nsum]
  | succ n ih => simp only [nsum, ih, Nat.succ_mul]

theorem nsum_mono (f g : Nat → Nat) (n : Nat)
    (h : ∀ i, i < n → f i ≤ g i) : nsum f n ≤ nsum g n := by
  induction n with
  | zero => simp [nsum]
  | succ n ih =>
    simp only [nsum]
    exact Nat.add_le_add (ih (fun j hj => h j (by omega))) (h n (by omega))

theorem nsum_congr (f g : Nat → Nat) (n : Nat)
    (h : ∀ i, i < n → f i = g i) : nsum f n = nsum g n := by
  apply Nat.le_antisymm
  · exact nsum_mono _ _ _ (fun j hj => Nat.le_of_eq (h j hj))
  · exact nsum_mono _ _ _ (fun j hj => Nat.le_of_eq (h j hj).symm)

/-- Mechanical nonnegative deficit sequence of total z per period n. -/
def mech (n z i : Nat) : Nat := ((i+1)*z)/n - (i*z)/n

theorem mech_tel (n z j l : Nat) :
    nsum (fun i => mech n z (j+i)) l + j*z/n = (j+l)*z/n := by
  induction l with
  | zero => simp [nsum]
  | succ l ih =>
    have h : (j+l)*z/n ≤ (j+l+1)*z/n :=
      Nat.div_le_div_right (Nat.mul_le_mul_right z (by omega))
    rw [nsum]
    change nsum (fun i => mech n z (j+i)) l + mech n z (j+l) + j*z/n = (j+(l+1))*z/n
    unfold mech at *
    rw [show j+(l+1)=j+l+1 by omega]
    omega

/-- Exact lower and upper window bounds, with the floor/ceiling chosen
    by integer inequalities rather than floating arithmetic. -/
theorem mech_window (n z j l lo hi : Nat) (hn : 0 < n)
    (hl : n*lo ≤ l*z) (hu : l*z ≤ n*hi) :
    lo ≤ nsum (fun i => mech n z (j+i)) l ∧
      nsum (fun i => mech n z (j+i)) l ≤ hi := by
  have ht := mech_tel n z j l
  have ha : j*z+n*lo ≤ (j+l)*z := by rw [Nat.add_mul]; omega
  have hb : (j+l)*z ≤ j*z+n*hi := by rw [Nat.add_mul]; omega
  have hla := Nat.div_le_div_right (c := n) ha
  have hub := Nat.div_le_div_right (c := n) hb
  rw [Nat.add_mul_div_left _ _ hn] at hla hub
  omega

/-- Membership in an ordinary cyclic window. -/
def inWin (n u l x : Nat) : Prop := (x+(n-u))%n < l

/-- Any window of length at most both cyclic separations of a pair contains
    at most one member. No alignment restriction is used. -/
theorem antipodal_disjoint (n u l x r : Nat) (_hn : 0<n)
    (hl : l ≤ r) (hr : l+r ≤ n) :
    inWin n u l x → ¬ inWin n u l ((x+r)%n) := by
  unfold inWin
  intro hx hy
  have he : (((x+r)%n)+(n-u))%n = (((x+(n-u))%n)+r)%n := by
    rw [Nat.mod_add_mod, Nat.mod_add_mod]
    rw [show x+r+(n-u)=x+(n-u)+r by omega]
  rw [he, Nat.mod_eq_of_lt (by omega : (x+(n-u))%n+r<n)] at hy
  omega

/-- Number of members of an antipodal pair contained in a window. -/
def pairCount (n u l r x : Nat) : Nat :=
  (if (x+(n-u))%n < l then 1 else 0) +
  (if (((x+r)%n)+(n-u))%n < l then 1 else 0)

theorem pairCount_le (n u l r x : Nat) (hn : 0<n)
    (hl : l≤r) (hr : l+r≤n) : pairCount n u l r x ≤ 1 := by
  unfold pairCount
  by_cases hx : (x+(n-u))%n < l
  · have hy := antipodal_disjoint n u l x r hn hl hr hx
    unfold inWin at hy
    simp only [if_pos hx, if_neg hy, Nat.add_zero, Nat.le_refl]
  · simp [hx]; split <;> omega

/-- A weighted collection of separated pairs contributes at most one
    endpoint's weight per pair to any sufficiently short cyclic window. -/
theorem weighted_pair_window (n u l r p : Nat) (x w : Nat → Nat)
    (hn : 0<n) (hl : l≤r) (hr : l+r≤n) :
    nsum (fun i => w i * pairCount n u l r (x i)) p ≤ nsum w p := by
  apply nsum_mono
  intro i _
  simpa only [Nat.mul_one] using
    Nat.mul_le_mul_left (w i) (pairCount_le n u l r (x i) hn hl hr)

/-- Translate a baseline plus two nonnegative deficit sequences into
    exact gap-sum inequalities. This is the arithmetic step in the new
    paired-window construction. -/
theorem gap_sum_identity (B l : Nat) (gap base extra : Nat → Nat)
    (h : ∀ i, i<l → gap i + base i + extra i = B) :
    nsum gap l + nsum base l + nsum extra l = l*B := by
  rw [← nsum_add, ← nsum_add, ← nsum_const B l]
  exact nsum_congr _ _ _ h

theorem lower_gap_window (B l J U V : Nat) (gap base extra : Nat → Nat)
    (h : ∀ i, i<l → gap i + base i + extra i = B)
    (hb : nsum base l ≤ U) (he : nsum extra l ≤ V)
    (hcap : J+U+V ≤ l*B) : J ≤ nsum gap l := by
  have hi := gap_sum_identity B l gap base extra h
  omega

theorem upper_gap_window (B l H L T : Nat) (gap base extra : Nat → Nat)
    (h : ∀ i, i<l → gap i + base i + extra i = B)
    (hb : L ≤ nsum base l) (he : T ≤ nsum extra l)
    (hcap : l*B ≤ H+L+T) : nsum gap l ≤ H := by
  have hi := gap_sum_identity B l gap base extra h
  omega

/-- The non-tight last band-one edge at s=57486 is an ordinary deficit
    certificate (h=339, baseline 340, paired deficit 288). -/
theorem last_band_example :
    339*340 = 114972+288 ∧ 169*340 = 57316+144 ∧
    2*144 = 288 ∧ 2≤144 ∧ 144≤169*339-1 := by decide

#print axioms mech_tel
#print axioms mech_window
#print axioms antipodal_disjoint
#print axioms pairCount_le
#print axioms weighted_pair_window
#print axioms gap_sum_identity
#print axioms lower_gap_window
#print axioms upper_gap_window
#print axioms last_band_example
end DeficitMatching67
