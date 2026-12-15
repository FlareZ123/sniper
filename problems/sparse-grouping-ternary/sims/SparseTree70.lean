import Std

namespace SparseTree70

/-- The sum of the literal consecutive entries with indices h through h+k-1. -/
def mass (f : Nat → Nat) (h : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => mass f h k + f (h+k)

theorem mass_add (f : Nat → Nat) (h k l : Nat) :
    mass f h (k+l) = mass f h k + mass f (h+k) l := by
  induction l with
  | zero => simp [mass]
  | succ l ih =>
    rw [show k+(l+1) = (k+l)+1 by omega]
    simp only [mass, ih, Nat.add_assoc]

theorem mass_mono (f g : Nat → Nat) (h k : Nat)
    (H : ∀ i, h ≤ i → i < h+k → f i ≤ g i) : mass f h k ≤ mass g h k := by
  induction k with
  | zero => simp [mass]
  | succ k ih =>
    simp only [mass]
    exact Nat.add_le_add (ih (fun i hi hj => H i hi (by omega))) (H (h+k) (by omega) (by omega))

theorem mass_mul (c : Nat) (f : Nat → Nat) (h k : Nat) :
    mass (fun i => c*f i) h k = c*mass f h k := by
  induction k with
  | zero => simp [mass]
  | succ k ih => simp [mass, ih, Nat.mul_add]

theorem mass_grid (f : Nat → Nat) (h L r : Nat) :
    mass f h (r*L) = mass (fun j => mass f (h+j*L) L) 0 r := by
  induction r with
  | zero => simp [mass]
  | succ r ih => simp [Nat.add_mul, mass_add, ih, mass]

/-- Count indices in a literal interval satisfying P ≤ Q times their value. -/
def count (f : Nat → Nat) (h k P Q : Nat) : Nat :=
  mass (fun i => if P ≤ Q*f i then 1 else 0) h k

/-- A positive rational p/q sparsity condition, with both inequalities inclusive. -/
def Sparse (f : Nat → Nat) (n p q : Nat) : Prop :=
  q*count f 0 n (p*mass f 0 n) (q*n) ≤ p*n

/-- Every valid grouping into exactly m adjacent equal-width positive blocks is not sparse. -/
def Avoids (f : Nat → Nat) (n m p q : Nat) : Prop :=
  ∀ h k, 0<k → h+m*k≤n → ¬Sparse (fun j => mass f (h+j*k) k) m p q

/-- Any m-ary split in the literal domain has at least t heavy children,
    when t is an integer lower bound on a number strictly exceeding p*m/q. -/
theorem group_count (f : Nat → Nat) (n m p q t h L : Nat)
    (ha : Avoids f n m p q) (ht : t*q ≤ p*m+q) (hq : 0<q)
    (hL : 0<L) (hbound : h+m*L≤n) :
    t ≤ count (fun j => mass f (h+j*L) L) 0 m (p*mass f h (m*L)) (q*m) := by
  have hn := ha h L hL hbound
  unfold Sparse at hn
  have he : mass (fun j => mass f (h+j*L) L) 0 m = mass f h (m*L) := (mass_grid f h L m).symm
  rw [he] at hn
  have hn' := Nat.lt_of_not_ge hn
  by_cases hbad : t ≤ count (fun j => mass f (h+j*L) L) 0 m (p*mass f h (m*L)) (q*m)
  · exact hbad
  · exfalso
    have hh : (count (fun j => mass f (h+j*L) L) 0 m (p*mass f h (m*L)) (q*m)+1)*q ≤ t*q :=
      Nat.mul_le_mul_right q (by omega)
    rw [Nat.add_mul, Nat.one_mul] at hh
    have hcomm : q*count (fun j => mass f (h+j*L) L) 0 m (p*mass f h (m*L)) (q*m) =
        count (fun j => mass f (h+j*L) L) 0 m (p*mass f h (m*L)) (q*m)*q := Nat.mul_comm _ _
    rw [hcomm] at hn'
    omega

/-- An exact m^d interval contains at least t^d leaves of density at least
    (p/q)^d times that interval's own density. No conditions on other group sizes. -/
theorem tree_count (f : Nat → Nat) (n m p q t : Nat)
    (hm : 0<m) (hq : 0<q) (ha : Avoids f n m p q) (ht : t*q≤p*m+q)
    (d h : Nat) (hb : h+m^d≤n) :
    t^d ≤ count f h (m^d) (p^d*mass f h (m^d)) (q^d*m^d) := by
  induction d generalizing h with
  | zero => simp [count, mass]
  | succ d ih =>
    let L := m^d
    let S := mass f h (m*L)
    let g := fun j => mass f (h+j*L) L
    let good := fun j => if p*S ≤ q*m*g j then 1 else 0
    let leaf := fun i => if p^(d+1)*S ≤ (q^(d+1)*(m*L))*f i then 1 else 0
    have he : m^(d+1) = m*L := by simp [L, Nat.pow_succ, Nat.mul_comm]
    have hb' : h+m*L≤n := by simpa only [he] using hb
    have hL : 0<L := Nat.pow_pos hm
    have htop : t≤mass good 0 m := group_count f n m p q t h L ha ht hq hL hb'
    have hlocal : ∀ j, 0≤j → j<0+m → t^d*good j≤mass leaf (h+j*L) L := by
      intro j _ hj
      simp only [Nat.zero_add] at hj
      by_cases hg : p*S ≤ q*m*g j
      · have hj1 : (j+1)*L≤m*L := Nat.mul_le_mul_right L (by omega)
        have hchild : h+j*L+L≤n := by rw [Nat.add_mul, Nat.one_mul] at hj1; omega
        have hc := ih (h+j*L) (by simpa only [L, Nat.add_assoc] using hchild)
        change t^d≤count f (h+j*L) L (p^d*g j) (q^d*L) at hc
        have hdom : count f (h+j*L) L (p^d*g j) (q^d*L) ≤ mass leaf (h+j*L) L := by
          unfold count
          apply mass_mono
          intro i _ _
          by_cases hleaf : p^d*g j ≤ (q^d*L)*f i
          · have hh : p^(d+1)*S ≤ (q^(d+1)*(m*L))*f i := calc
              p^(d+1)*S = p^d*(p*S) := by rw [Nat.pow_succ]; ac_rfl
              _ ≤ p^d*(q*m*g j) := Nat.mul_le_mul_left _ hg
              _ = (q*m)*(p^d*g j) := by ac_rfl
              _ ≤ (q*m)*((q^d*L)*f i) := Nat.mul_le_mul_left _ hleaf
              _ = (q^(d+1)*(m*L))*f i := by rw [Nat.pow_succ]; ac_rfl
            simp [hleaf, leaf, hh]
          · simp [hleaf]
        simpa [good, hg] using Nat.le_trans hc hdom
      · simp [good, hg]
    have hsum := mass_mono (fun j => t^d*good j) (fun j => mass leaf (h+j*L) L) 0 m hlocal
    rw [mass_mul, ← mass_grid] at hsum
    have hres : t^(d+1)≤mass leaf h (m*L) := calc
      t^(d+1) = t^d*t := by rw [Nat.pow_succ]
      _ ≤ t^d*mass good 0 m := Nat.mul_le_mul_left _ htop
      _ ≤ mass leaf h (m*L) := hsum
    rw [he]
    exact hres

/-- A rational input threshold can only become less restrictive when raised. -/
theorem sparse_mono (f : Nat → Nat) (n a b c d : Nat) (hb : 0<b) (hd : 0<d)
    (hfrac : a*d≤c*b) (hs : Sparse f n a b) : Sparse f n c d := by
  let S := mass f 0 n
  have hcount : count f 0 n (c*S) (d*n)≤count f 0 n (a*S) (b*n) := by
    unfold count
    apply mass_mono
    intro i _ _
    by_cases h : c*S≤d*n*f i
    · have h' : d*(a*S)≤d*((b*n)*f i) := calc
        d*(a*S) = (a*d)*S := by ac_rfl
        _ ≤ (c*b)*S := Nat.mul_le_mul_right _ hfrac
        _ = b*(c*S) := by ac_rfl
        _ ≤ b*(d*n*f i) := Nat.mul_le_mul_left _ h
        _ = d*((b*n)*f i) := by ac_rfl
      have hh := Nat.le_of_mul_le_mul_left h' hd
      simp [h, hh]
    · simp [h]
  unfold Sparse at hs ⊢
  have hmul : b*(d*count f 0 n (c*mass f 0 n) (d*n))≤b*(c*n) := calc
    b*(d*count f 0 n (c*mass f 0 n) (d*n)) ≤ b*(d*count f 0 n (a*mass f 0 n) (b*n)) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ hcount)
    _ = d*(b*count f 0 n (a*mass f 0 n) (b*n)) := by ac_rfl
    _ ≤ d*(a*n) := Nat.mul_le_mul_left _ hs
    _ = (a*d)*n := by ac_rfl
    _ ≤ (c*b)*n := Nat.mul_le_mul_right _ hfrac
    _ = b*(c*n) := by ac_rfl
  exact Nat.le_of_mul_le_mul_left hmul hb

/-- At every exact power of m, avoidance forbids sparsity at (p/q)^d. -/
theorem exact_power_not_sparse (f : Nat → Nat) (m p q d : Nat)
    (hm : 0<m) (hq : 0<q) (hd : 0<d)
    (ha : Avoids f (m^d) m p q) : ¬Sparse f (m^d) (p^d) (q^d) := by
  let t := p*m/q+1
  have ht1 : p*m<t*q := (Nat.div_lt_iff_lt_mul hq).mp (by dsimp [t]; omega)
  have ht2 : t*q≤p*m+q := by
    dsimp [t]
    rw [Nat.add_mul, Nat.one_mul]
    exact Nat.add_le_add_right (Nat.div_mul_le_self _ _) _
  have hc := tree_count f (m^d) m p q t hm hq ha ht2 d 0 (by omega)
  have hpow := Nat.pow_lt_pow_left ht1 (Nat.ne_of_gt hd)
  rw [Nat.mul_pow, Nat.mul_pow] at hpow
  intro hs
  unfold Sparse at hs
  have hh := Nat.mul_le_mul_right (q^d) hc
  have hle : t^d*q^d≤p^d*m^d := by
    exact Nat.le_trans hh (by simpa only [Nat.mul_comm (q^d)] using hs)
  omega

#print axioms exact_power_not_sparse
#print axioms tree_count
#print axioms sparse_mono

end SparseTree70
