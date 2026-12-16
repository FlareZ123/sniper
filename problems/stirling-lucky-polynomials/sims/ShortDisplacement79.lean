import Std

namespace ShortDisplacement79

/-- Positive carry until the first zero, and no higher singleton.  x i is
    the count at the next slot, not the count at the deleted label. -/
def Trace (d : Nat) (q x : Nat → Nat) : Prop :=
  q d = 0 ∧ (∀ i, i < d → 0 < q i) ∧
  (∀ i, i < d → x i = 0 ∨ x i = 2) ∧
  (∀ i, i < d → q (i+1) + 1 = q i + x i)

theorem distance_bound_aux (d : Nat) (q x : Nat → Nat) (h : Trace d q x)
    (i k : Nat) (hik : i+k ≤ d) : q i ≤ q (i+k) + k := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hk : i+k ≤ d := by omega
    have hs := h.2.2.2 (i+k) (by omega)
    have hi := ih hk
    simp only [Nat.add_assoc] at hs
    omega

theorem distance_bound (d : Nat) (q x : Nat → Nat) (h : Trace d q x)
    (i : Nat) (hi : i ≤ d) : q i ≤ d-i := by
  have hb := distance_bound_aux d q x h i (d-i) (by omega)
  have he : i+(d-i)=d := by omega
  rw [he, h.1] at hb
  omega

theorem short_trace (d : Nat) (q x : Nat → Nat) (h : Trace d q x)
    (hd : d ≤ 3) :
    (d=0 ∧ q 0=0) ∨
    (d=1 ∧ q 0=1 ∧ x 0=0) ∨
    (d=2 ∧ q 0=2 ∧ q 1=1 ∧ x 0=0 ∧ x 1=0) ∨
    (d=3 ∧ q 0=3 ∧ q 1=2 ∧ q 2=1 ∧ x 0=0 ∧ x 1=0 ∧ x 2=0) ∨
    (d=3 ∧ q 0=1 ∧ q 1=2 ∧ q 2=1 ∧ x 0=2 ∧ x 1=0 ∧ x 2=0) := by
  obtain ⟨he,hp,hx,hs⟩ := h
  have dc : d=0 ∨ d=1 ∨ d=2 ∨ d=3 := by omega
  rcases dc with rfl | rfl | rfl | rfl
  · exact Or.inl ⟨rfl,he⟩
  · have p0 := hp 0 (by decide)
    have x0 := hx 0 (by decide)
    have s0 := hs 0 (by decide)
    change q 1 + 1 = q 0 + x 0 at s0
    omega
  · have p0 := hp 0 (by decide)
    have p1 := hp 1 (by decide)
    have x0 := hx 0 (by decide)
    have x1 := hx 1 (by decide)
    have s0 := hs 0 (by decide)
    change q 1 + 1 = q 0 + x 0 at s0
    have s1 := hs 1 (by decide)
    change q 2 + 1 = q 1 + x 1 at s1
    omega
  · have p0 := hp 0 (by decide)
    have p1 := hp 1 (by decide)
    have p2 := hp 2 (by decide)
    have x0 := hx 0 (by decide)
    have x1 := hx 1 (by decide)
    have x2 := hx 2 (by decide)
    have s0 := hs 0 (by decide)
    change q 1 + 1 = q 0 + x 0 at s0
    have s1 := hs 1 (by decide)
    change q 2 + 1 = q 1 + x 1 at s1
    have s2 := hs 2 (by decide)
    change q 3 + 1 = q 2 + x 2 at s2
    omega

theorem high_cell_starts (d : Nat) (q x : Nat → Nat) (h : Trace d q x)
    (hd : d ≤ 3) (i : Nat) (hi : i < d) (hq : q i = 3) :
    i = 0 ∧ d = 3 := by
  have hb := distance_bound d q x h i (by omega)
  omega

theorem height_two_off_start (d : Nat) (q x : Nat → Nat) (h : Trace d q x)
    (hd : d ≤ 3) (i : Nat) (hi : 0 < i) (hj : i < d) (hq : q i = 2) :
    i = 1 ∧ d = 3 := by
  have hb := distance_bound d q x h i (by omega)
  omega

theorem two_trace_never_lowers_height_two_off_start (d : Nat) (q x : Nat → Nat)
    (h : Trace d q x) (hd : d ≤ 2) (i : Nat) (hi : i < d) (hq : q i = 2) :
    i = 0 ∧ d = 2 := by
  have hb := distance_bound d q x h i (by omega)
  omega

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

theorem fac_pos (n : Nat) : 0 < fac n := by
  induction n with
  | zero => decide
  | succ n ih => simp [fac, ih]

theorem fac_mono (a b : Nat) (h : a ≤ b) : fac a ≤ fac b := by
  induction b with
  | zero =>
    have ha : a=0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases h' : a ≤ b
    · have h1 := ih h'
      have h2 : fac b ≤ (b+1)*fac b := by
        simpa using Nat.mul_le_mul_right (fac b) (show 1 ≤ b+1 by omega)
      exact Nat.le_trans h1 (by simpa [fac] using h2)
    · have ha : a=b+1 := by omega
      subst a
      exact Nat.le_refl _

theorem two_nonempty_groups (a b : Nat) (ha : 0 < a) (hb : 0 < b) :
    fac a * fac b ≤ fac (a+b-1) := by
  induction b with
  | zero => omega
  | succ b ih =>
    by_cases hz : b=0
    · subst b
      simp [fac]
    · have hprev := ih (by omega)
      have hmul := Nat.mul_le_mul (show b+1 ≤ a+b by omega) hprev
      have he : a+b = (a+b-1)+1 := by omega
      have he2 : fac (a+b) = (a+b)*fac (a+b-1) := by
        calc
          fac (a+b) = fac ((a+b-1)+1) := congrArg fac he
          _ = ((a+b-1)+1)*fac (a+b-1) := rfl
          _ = (a+b)*fac (a+b-1) := congrArg (fun z => z*fac (a+b-1)) he.symm
      calc
        fac a * fac (b+1) = (b+1)*(fac a*fac b) := by simp [fac, Nat.mul_left_comm]
        _ ≤ (a+b)*fac (a+b-1) := hmul
        _ = fac (a+b) := he2.symm
        _ = fac (a+(b+1)-1) := by congr 1

/-- In the two-large-block mixed case there are N+1 occurrences of d=1.
    Choosing an ordered pair of their positions costs N(N+1)/2; the two
    assignments of roles cancel this factor two. -/
theorem mixed_two_identity (s : Nat) :
    (s+3)*(s+2)*(s+1)*fac s = fac (s+3) := by
  simp [fac, Nat.mul_assoc]

#print axioms distance_bound
#print axioms short_trace
#print axioms high_cell_starts
#print axioms height_two_off_start
#print axioms two_trace_never_lowers_height_two_off_start
#print axioms fac_mono
#print axioms two_nonempty_groups
#print axioms mixed_two_identity
end ShortDisplacement79
