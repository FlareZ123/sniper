import Std

namespace WeakGrouping99

/-- Sum of a sequence on the half-open interval [h,h+k). -/
def mass (f : Nat → Nat) (h : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => mass f h k + f (h+k)

@[simp] theorem mass_zero (f : Nat → Nat) (h : Nat) : mass f h 0 = 0 := rfl
@[simp] theorem mass_succ (f : Nat → Nat) (h k : Nat) :
    mass f h (k+1) = mass f h k + f (h+k) := rfl

theorem mass_add (f : Nat → Nat) (h k l : Nat) :
    mass f h (k+l) = mass f h k + mass f (h+k) l := by
  induction l with
  | zero => simp
  | succ l ih =>
    rw [show k+(l+1) = (k+l)+1 by omega, mass_succ, ih, mass_succ]
    rw [Nat.add_assoc, Nat.add_assoc h k l]

theorem mass_mono (f g : Nat → Nat) (h k : Nat)
    (H : ∀ i, h ≤ i → i < h+k → f i ≤ g i) : mass f h k ≤ mass g h k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [mass_succ, mass_succ]
    apply Nat.add_le_add
    · apply ih
      intro i h1 h2
      exact H i h1 (by omega)
    · exact H (h+k) (by omega) (by omega)

theorem mass_mul (c : Nat) (f : Nat → Nat) (h k : Nat) :
    mass (fun i => c*f i) h k = c*mass f h k := by
  induction k with
  | zero => simp
  | succ k ih => simp [ih, Nat.mul_add]

theorem mass_grid (f : Nat → Nat) (h L r : Nat) :
    mass f h (r*L) = mass (fun v => mass f (h+v*L) L) 0 r := by
  induction r with
  | zero => simp
  | succ r ih => simp [Nat.add_mul, mass_add, ih]

def indicator (P : Nat → Prop) [DecidablePred P] (i : Nat) : Nat := if P i then 1 else 0

def heavy (f : Nat → Nat) (h k p q : Nat) : Nat :=
  mass (fun i => if p * mass f h k ≤ q * k * f i then 1 else 0) h k

def Sparse (f : Nat → Nat) (h k p q : Nat) : Prop := q * heavy f h k p q ≤ p*k

def Avoids (f : Nat → Nat) (n m p q : Nat) : Prop :=
  ∀ h k, 0<k → h+m*k≤n → ¬Sparse (fun j => mass f (h+j*k) k) 0 m p q

/-- Recursive heavy-leaf count at the threshold (p/q)^d times window mean. -/
theorem many_heavy (f : Nat → Nat) (n m p q H : Nat)
    (hm : 0<m) (hq : 0<q) (hH : H≤(p*m)/q+1) (avoid : Avoids f n m p q)
    (d h : Nat) (hbound : h+m^d≤n) :
    H^d ≤ heavy f h (m^d) (p^d) (q^d) := by
  induction d generalizing h with
  | zero => simp [heavy]
  | succ d ih =>
    let L := m^d
    let b := fun j => mass f (h+j*L) L
    let S := mass f h (m*L)
    have hpL : 0<L := Nat.pow_pos hm
    have hbnd : h+m*L≤n := by simpa [L, Nat.pow_succ, Nat.mul_comm] using hbound
    have hS : mass b 0 m = S := (mass_grid f h L m).symm
    have hb : ¬Sparse b 0 m p q := avoid h L hpL hbnd
    have hbcount : H ≤ heavy b 0 m p q := by
      unfold Sparse at hb
      have hh : p*m < q*heavy b 0 m p q := Nat.lt_of_not_ge hb
      have hh' : (p*m)/q < heavy b 0 m p q := (Nat.div_lt_iff_lt_mul hq).2 (by simpa [Nat.mul_comm] using hh)
      omega
    let g := fun i => if p^(d+1)*S ≤ q^(d+1)*(m*L)*f i then 1 else 0
    let J := fun j => if p*S ≤ q*m*b j then 1 else 0
    have hJ : mass J 0 m = heavy b 0 m p q := by simp [J, heavy, hS]
    have hEach : ∀ j, 0≤j → j<0+m → H^d * J j ≤ mass g (h+j*L) L := by
      intro j _ hj
      by_cases good : p*S ≤ q*m*b j
      · have hjbound : h+j*L+m^d≤n := by
          change h+j*L+L≤n
          have hh : (j+1)*L≤m*L := Nat.mul_le_mul_right _ (by omega)
          rw [Nat.add_mul, Nat.one_mul] at hh
          omega
        have sub := ih (h+j*L) hjbound
        have incl : ∀ i, h+j*L≤i → i<h+j*L+L →
            (if p^d*b j ≤ q^d*L*f i then 1 else 0) ≤ g i := by
          intro i _ _
          by_cases hi : p^d*b j ≤ q^d*L*f i
          · have hg : p^(d+1)*S ≤ q^(d+1)*(m*L)*f i := calc
              p^(d+1)*S = p^d*(p*S) := by rw [Nat.pow_succ]; ac_rfl
              _ ≤ p^d*(q*m*b j) := Nat.mul_le_mul_left _ good
              _ = q*m*(p^d*b j) := by ac_rfl
              _ ≤ q*m*(q^d*L*f i) := Nat.mul_le_mul_left _ hi
              _ = q^(d+1)*(m*L)*f i := by rw [Nat.pow_succ]; ac_rfl
            simp [hi, g, hg]
          · simp [hi]
        have hsub : heavy f (h+j*L) L (p^d) (q^d) ≤ mass g (h+j*L) L := by
          unfold heavy
          exact mass_mono _ _ _ _ incl
        have sub' : H^d ≤ heavy f (h+j*L) L (p^d) (q^d) := sub
        simp only [J, good, ite_true, Nat.mul_one]
        exact Nat.le_trans sub' hsub
      · simp [J, good]
    have hs := mass_mono (fun j => H^d*J j) (fun j => mass g (h+j*L) L) 0 m hEach
    rw [mass_mul, hJ, ← mass_grid g h L m] at hs
    have ht : H^(d+1) ≤ mass g h (m*L) := calc
      H^(d+1) = H^d*H := Nat.pow_succ _ _
      _ ≤ H^d*heavy b 0 m p q := Nat.mul_le_mul_left _ hbcount
      _ ≤ mass g h (m*L) := hs
    simpa [g, S, L, heavy, Nat.pow_succ, Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc] using ht

/-- Sparsity is monotone in its threshold (r/s ≤ p/q). -/
theorem heavy_threshold (f : Nat → Nat) (h n r s p q : Nat)
    (_hs : 0<s) (hq : 0<q) (hrp : r*q≤s*p) : heavy f h n p q ≤ heavy f h n r s := by
  unfold heavy
  apply mass_mono
  intro i _ _
  by_cases H : p*mass f h n≤q*n*f i
  · have H' : q*(r*mass f h n)≤q*(s*n*f i) := calc
      q*(r*mass f h n) = (r*q)*mass f h n := by ac_rfl
      _ ≤ (s*p)*mass f h n := Nat.mul_le_mul_right _ hrp
      _ = s*(p*mass f h n) := by ac_rfl
      _ ≤ s*(q*n*f i) := Nat.mul_le_mul_left _ H
      _ = q*(s*n*f i) := by ac_rfl
    have H'' := Nat.le_of_mul_le_mul_left H' hq
    simp [H, H'']
  · simp [H]

/-- Weak avoidance at p/q already excludes sparsity at any r/s ≤ (p/q)^d
    for sequences whose length is exactly m^d, d≥1. -/
theorem power_length_obstruction (f : Nat → Nat) (m p q r s d : Nat)
    (hm : 0<m) (hq : 0<q) (hs : 0<s) (hd : 0<d)
    (hsmall : r*q^d≤s*p^d) (avoid : Avoids f (m^d) m p q) :
    ¬Sparse f 0 (m^d) r s := by
  let H := p*m/q+1
  have hH : p*m<q*H := by
    have hh : p*m/q<H := by simp [H]
    simpa [Nat.mul_comm] using (Nat.div_lt_iff_lt_mul hq).1 hh
  have hpow : (p*m)^d<(q*H)^d := Nat.pow_lt_pow_left hH (by omega)
  rw [Nat.mul_pow, Nat.mul_pow] at hpow
  have hcount := many_heavy f (m^d) m p q H hm hq (by exact Nat.le_refl _) avoid d 0 (by omega)
  have hmono := heavy_threshold f 0 (m^d) r s (p^d) (q^d) hs (Nat.pow_pos hq) hsmall
  have hh : H^d≤heavy f 0 (m^d) r s := Nat.le_trans hcount hmono
  intro hsp
  have hc : s*H^d≤r*m^d := Nat.le_trans (Nat.mul_le_mul_left _ hh) hsp
  have hslt := Nat.mul_lt_mul_of_pos_left hpow hs
  have hbad : s*(q^d*H^d)≤s*(p^d*m^d) := calc
    s*(q^d*H^d) = q^d*(s*H^d) := by ac_rfl
    _ ≤ q^d*(r*m^d) := Nat.mul_le_mul_left _ hc
    _ = (r*q^d)*m^d := by ac_rfl
    _ ≤ (s*p^d)*m^d := Nat.mul_le_mul_right _ hsmall
    _ = s*(p^d*m^d) := by ac_rfl
  exact Nat.not_lt_of_ge hbad hslt

theorem mass_const (c h k : Nat) : mass (fun _ => c) h k = k*c := by
  induction k with
  | zero => simp
  | succ k ih => simp [ih, Nat.add_mul]

theorem mass_subset (f : Nat → Nat) (x l y k : Nat)
    (H1 : x ≤ y) (H2 : y+k ≤ x+l) : mass f y k ≤ mass f x l := by
  have e : y = x + (y-x) := by omega
  have el : l = (y-x)+k+(x+l-(y+k)) := by omega
  have E : mass f x l = mass f x (y-x) + mass f y k + mass f (y+k) (x+l-(y+k)) := by
    calc
      mass f x l = mass f x ((y-x)+k+(x+l-(y+k))) := congrArg (mass f x) el
      _ = _ := by rw [mass_add, mass_add, ← Nat.add_assoc, ← e]
  omega

/-- A window of any admissible width has at least half the overall mean.
    Partition into full windows and cover the last remainder by one more window. -/
theorem dense_window (f : Nat → Nat) (n L : Nat) (hL : 0<L) (hLn : L≤n) :
    ∃ h, h+L≤n ∧ L*mass f 0 n ≤ 2*n*mass f h L := by
  let Q := n/L
  let R := n%L
  let S := mass f 0 n
  have hn : Q*L+R=n := by
    dsimp [Q,R]
    simpa [Nat.add_comm, Nat.mul_comm] using Nat.mod_add_div n L
  have hR : R<L := Nat.mod_lt _ hL
  by_cases ex : ∃ h, h+L≤n ∧ L*S≤2*n*mass f h L
  · exact ex
  exfalso
  have no : ∀ h, h+L≤n → 2*n*mass f h L<L*S := by
    intro h hh
    exact Nat.lt_of_not_ge (fun H => ex ⟨h,hh,H⟩)
  have hleft : 2*n*mass f 0 (Q*L)≤Q*(L*S) := by
    have H := mass_mono (fun j => 2*n*mass f (j*L) L) (fun _ => L*S) 0 Q (by
      intro j _ hj
      have hb : (j+1)*L≤Q*L := Nat.mul_le_mul_right _ (by omega)
      rw [Nat.add_mul, Nat.one_mul] at hb
      exact Nat.le_of_lt (no (j*L) (by omega)))
    rw [mass_mul, mass_const] at H
    have HG := mass_grid f 0 L Q
    simp only [Nat.zero_add] at HG
    rw [← HG] at H
    exact H
  have htail : mass f (Q*L) R ≤ mass f (n-L) L :=
    mass_subset f (n-L) L (Q*L) R (by omega) (by omega)
  have hright : 2*n*mass f (Q*L) R < L*S := Nat.lt_of_le_of_lt
    (Nat.mul_le_mul_left _ htail) (no (n-L) (by omega))
  have hsum : S=mass f 0 (Q*L)+mass f (Q*L) R := by
    dsimp [S]
    rw [← hn, mass_add, Nat.zero_add]
  have hlt : 2*n*S < (Q+1)*(L*S) := calc
    2*n*S = 2*n*(mass f 0 (Q*L)+mass f (Q*L) R) := congrArg (fun z => 2*n*z) hsum
    _ = 2*n*mass f 0 (Q*L)+2*n*mass f (Q*L) R := by rw [Nat.mul_add]
    _ < Q*(L*S)+L*S := Nat.add_lt_add_of_le_of_lt hleft hright
    _ = (Q+1)*(L*S) := by rw [Nat.add_mul,Nat.one_mul]
  have hle : (Q+1)*(L*S)≤2*n*S := by
    have H : (Q+1)*L≤2*n := by rw [Nat.add_mul,Nat.one_mul]; omega
    calc
      (Q+1)*(L*S) = ((Q+1)*L)*S := by ac_rfl
      _ ≤ (2*n)*S := Nat.mul_le_mul_right _ H
  exact Nat.not_lt_of_ge hle hlt

/-- Arbitrary-length obstruction, using only the original m-grouping avoidance.
    With L=m^d, it suffices that r/s ≤ (p/q)^d/2 and r*n/s < H^d. -/
theorem arbitrary_length_obstruction (f : Nat → Nat) (n m p q r s d : Nat)
    (hm : 0<m) (hq : 0<q) (_hs : 0<s) (hL : m^d≤n)
    (hsmall : r*(2*q^d)≤s*p^d) (hcount : r*n<s*(p*m/q+1)^d)
    (avoid : Avoids f n m p q) : ¬Sparse f 0 n r s := by
  let L := m^d
  let H := p*m/q+1
  have hLp : 0<L := Nat.pow_pos hm
  obtain ⟨h,hh,hdense⟩ := dense_window f n L hLp hL
  have hlocal := many_heavy f n m p q H hm hq (by exact Nat.le_refl _) avoid d h hh
  let global := fun i => if r*mass f 0 n ≤ s*n*f i then 1 else 0
  have hmono : heavy f h L (p^d) (q^d) ≤ mass global h L := by
    unfold heavy
    apply mass_mono
    intro i _ _
    by_cases hi : p^d*mass f h L≤q^d*L*f i
    · have hmul : L*(p^d*mass f 0 n)≤L*(2*q^d*n*f i) := calc
        L*(p^d*mass f 0 n) = p^d*(L*mass f 0 n) := by ac_rfl
        _ ≤ p^d*(2*n*mass f h L) := Nat.mul_le_mul_left _ hdense
        _ = 2*n*(p^d*mass f h L) := by ac_rfl
        _ ≤ 2*n*(q^d*L*f i) := Nat.mul_le_mul_left _ hi
        _ = L*(2*q^d*n*f i) := by ac_rfl
      have H1 := Nat.le_of_mul_le_mul_left hmul hLp
      have H2 : (2*q^d)*(r*mass f 0 n)≤(2*q^d)*(s*n*f i) := calc
        (2*q^d)*(r*mass f 0 n) = (r*(2*q^d))*mass f 0 n := by ac_rfl
        _ ≤ (s*p^d)*mass f 0 n := Nat.mul_le_mul_right _ hsmall
        _ = s*(p^d*mass f 0 n) := by ac_rfl
        _ ≤ s*(2*q^d*n*f i) := Nat.mul_le_mul_left _ H1
        _ = (2*q^d)*(s*n*f i) := by ac_rfl
      have H3 := Nat.le_of_mul_le_mul_left H2 (Nat.mul_pos (by decide : 0<2) (Nat.pow_pos hq))
      simp [hi, global, H3]
    · simp [hi]
  have hglob : mass global h L≤mass global 0 n := mass_subset global 0 n h L (by omega) (by omega)
  have hf : H^d≤heavy f 0 n r s := Nat.le_trans hlocal (Nat.le_trans hmono hglob)
  intro hsp
  have hb : s*H^d≤r*n := Nat.le_trans (Nat.mul_le_mul_left _ hf) hsp
  exact Nat.not_lt_of_ge hb hcount

#print axioms many_heavy
#print axioms power_length_obstruction
#print axioms dense_window
#print axioms arbitrary_length_obstruction
end WeakGrouping99
