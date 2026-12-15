import Std

namespace ExactMAvoidance

/-- Half-open interval sum, matching TernaryObstruction.mass. -/
def mass (f : Nat → Nat) (h : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => mass f h n + f (h+n)

@[simp] theorem mass_zero (f : Nat → Nat) (h : Nat) : mass f h 0 = 0 := rfl
@[simp] theorem mass_succ (f : Nat → Nat) (h n : Nat) :
    mass f h (n+1) = mass f h n + f (h+n) := rfl

theorem mass_add (f : Nat → Nat) (h n l : Nat) :
    mass f h (n+l) = mass f h n + mass f (h+n) l := by
  induction l with
  | zero => simp
  | succ l ih =>
    rw [show n+(l+1) = (n+l)+1 by omega, mass_succ, ih, mass_succ]
    rw [Nat.add_assoc, Nat.add_assoc h n l]

theorem mass_mono (f g : Nat → Nat) (h n : Nat)
    (H : ∀ i, h ≤ i → i < h+n → f i ≤ g i) : mass f h n ≤ mass g h n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [mass_succ, mass_succ]
    exact Nat.add_le_add (ih (fun i hl hr => H i hl (by omega))) (H (h+n) (by omega) (by omega))

theorem mass_congr (f g : Nat → Nat) (h n : Nat)
    (H : ∀ i, h ≤ i → i < h+n → f i = g i) : mass f h n = mass g h n := by
  apply Nat.le_antisymm
  · exact mass_mono f g h n (fun i hl hr => Nat.le_of_eq (H i hl hr))
  · exact mass_mono g f h n (fun i hl hr => Nat.le_of_eq (H i hl hr).symm)

theorem mass_subset (f : Nat → Nat) (h n t k : Nat)
    (H1 : h≤t) (H2 : t+k≤h+n) : mass f t k ≤ mass f h n := by
  have e : t = h + (t-h) := by omega
  have en : n = (t-h)+k+(h+n-(t+k)) := by omega
  have E : mass f h n = mass f h (t-h) + mass f t k + mass f (t+k) (h+n-(t+k)) := by
    calc
      mass f h n = mass f h ((t-h)+k+(h+n-(t+k))) := congrArg (mass f h) en
      _ = _ := by rw [mass_add, mass_add, ← Nat.add_assoc, ← e]
  omega

theorem mass_mul (c : Nat) (f : Nat → Nat) (h n : Nat) :
    mass (fun i => c*f i) h n = c*mass f h n := by
  induction n with
  | zero => simp
  | succ n ih => simp [ih, Nat.mul_add]

theorem mass_const (c h n : Nat) : mass (fun _ => c) h n = n*c := by
  induction n with
  | zero => simp
  | succ n ih => simp [ih, Nat.add_mul]

theorem mass_sum (f g : Nat → Nat) (h n : Nat) :
    mass (fun i => f i + g i) h n = mass f h n + mass g h n := by
  induction n with
  | zero => simp
  | succ n ih => simp [ih]; ac_rfl

def group (f : Nat → Nat) (h k j : Nat) : Nat := mass f (h+j*k) k

theorem mass_group (f : Nat → Nat) (h k m : Nat) :
    mass (group f h k) 0 m = mass f h (m*k) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [mass_succ, ih, Nat.add_mul, Nat.one_mul, mass_add]
    simp [group]

/-- Indicator for an entry at least p/q times the mean of [h,h+n). -/
def heavy (f : Nat → Nat) (h n p q i : Nat) : Nat :=
  if p*mass f h n ≤ q*n*f i then 1 else 0

def Dense (f : Nat → Nat) (h n p q : Nat) : Prop :=
  p*n < q*mass (heavy f h n p q) h n

/-- No epsilon-sparse grouping into EXACTLY m blocks, all widths and offsets. -/
def Avoid (f : Nat → Nat) (h n m p q : Nat) : Prop :=
  ∀ t k, h≤t → 0<k → t+m*k≤h+n → Dense (group f t k) 0 m p q

/-- Choosing an m-grid with width floor(n/m): it covers at least half the
    length and one of the two end-aligned windows has at least half the mass. -/
theorem choose_window (f : Nat → Nat) (h n m : Nat) (hm : 0<m) (hmn : m≤n) :
    ∃ t k, k=n/m ∧ 0<k ∧ h≤t ∧ t+m*k≤h+n ∧ n≤2*(m*k) ∧
      mass f h n ≤ 2*mass f t (m*k) := by
  let k := n/m
  have hk : 0<k := by
    have H : 1≤n/m := (Nat.le_div_iff_mul_le hm).2 (by simpa using hmn)
    omega
  have hL : m*k≤n := by simpa [k, Nat.mul_comm] using Nat.div_mul_le_self n m
  have hr : n%m<m := Nat.mod_lt n hm
  have hdiv : m*k+n%m=n := by simpa [k, Nat.mul_comm] using Nat.div_add_mod n m
  have hmk : m≤m*k := by simpa using Nat.mul_le_mul_left m (show 1≤k by omega)
  have hhalf : n≤2*(m*k) := by omega
  let t := h+n-m*k
  have ht : h≤t := by omega
  have htend : t+m*k=h+n := by omega
  have htail : mass f (h+m*k) (n-m*k) ≤ mass f t (m*k) :=
    mass_subset f t (m*k) (h+m*k) (n-m*k) (by omega) (by omega)
  have htotal : mass f h n ≤ mass f h (m*k)+mass f t (m*k) := by
    have E : mass f h n = mass f h (m*k)+mass f (h+m*k) (n-m*k) := by
      calc
        mass f h n = mass f h (m*k+(n-m*k)) := congrArg (mass f h) (by omega)
        _ = _ := mass_add f h (m*k) (n-m*k)
    omega
  by_cases H : mass f h n ≤ 2*mass f h (m*k)
  · exact ⟨h,k,rfl,hk,by omega,by omega,hhalf,H⟩
  · exact ⟨t,k,rfl,hk,ht,by omega,hhalf,by omega⟩

/-- One complete arbitrary-offset recursion step for EXACT-m avoidance.
    Local dense subblocks at c/d imply parent density p*c/(2*q*d).
    No comparability assumption is used. -/
theorem density_step (f : Nat → Nat) (h n m p q c d t k : Nat)
    (hc : 0<c) (hk : 0<k) (ht : h≤t) (hend : t+m*k≤h+n)
    (hlen : n≤2*(m*k)) (hmass : mass f h n ≤ 2*mass f t (m*k))
    (H : Dense (group f t k) 0 m p q)
    (Hlocal : ∀ j, j<m → Dense f (t+j*k) k c d) :
    Dense f h n (p*c) (2*q*d) := by
  let S := mass f h n
  let W := mass f t (m*k)
  let g := heavy (group f t k) 0 m p q
  let z := heavy f h n (p*c) (2*q*d)
  have Hcount : p*m<q*mass g 0 m := H
  have Hpoint : ∀ j, j<m → c*k*g j≤d*mass z (t+j*k) k := by
    intro j hj
    by_cases hjheavy : p*W≤q*m*group f t k j
    · have hgj : g j=1 := by simp [g,heavy,mass_group,W,hjheavy]
      have Hloc := Hlocal j hj
      let a := t+j*k
      let Sj := mass f a k
      let u := heavy f a k c d
      have Hloc' : c*k<d*mass u a k := Hloc
      have Hu : ∀ i, a≤i → i<a+k → u i≤z i := by
        intro i _ _
        by_cases hui : c*Sj≤d*k*f i
        · have hh : p*c*S≤(2*q*d)*n*f i := calc
            p*c*S ≤ p*c*(2*W) := Nat.mul_le_mul_left _ hmass
            _ = (2*c)*(p*W) := by ac_rfl
            _ ≤ (2*c)*(q*m*Sj) := Nat.mul_le_mul_left _ hjheavy
            _ = (2*q*m)*(c*Sj) := by ac_rfl
            _ ≤ (2*q*m)*(d*k*f i) := Nat.mul_le_mul_left _ hui
            _ = (2*q*d)*(m*k)*f i := by ac_rfl
            _ ≤ (2*q*d)*n*f i := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (by omega))
          simp [u,z,heavy,Sj,S,hui,hh]
        · simp [u,heavy,Sj,hui]
      have Hu' := mass_mono u z a k Hu
      rw [hgj,Nat.mul_one]
      exact Nat.le_trans (Nat.le_of_lt Hloc') (Nat.mul_le_mul_left d Hu')
    · have hgj : g j=0 := by simp [g,heavy,mass_group,W,hjheavy]
      simp [hgj]
  have Hsum := mass_mono (fun j => (c*k)*g j) (fun j => d*group z t k j) 0 m
    (fun j _ hj => Hpoint j (by omega))
  rw [mass_mul,mass_mul,mass_group] at Hsum
  have Hsub := mass_subset z h n t (m*k) ht hend
  have Hstrict : (p*c)*(m*k)<q*d*mass z h n := calc
    (p*c)*(m*k) = (c*k)*(p*m) := by ac_rfl
    _ < (c*k)*(q*mass g 0 m) := Nat.mul_lt_mul_of_pos_left Hcount (Nat.mul_pos hc hk)
    _ = q*((c*k)*mass g 0 m) := by ac_rfl
    _ ≤ q*(d*mass z t (m*k)) := Nat.mul_le_mul_left _ Hsum
    _ ≤ q*(d*mass z h n) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ Hsub)
    _ = q*d*mass z h n := by ac_rfl
  have Hfinal : (p*c)*n < (2*q*d)*mass z h n := calc
    (p*c)*n ≤ (p*c)*(2*(m*k)) := Nat.mul_le_mul_left _ hlen
    _ = 2*((p*c)*(m*k)) := by ac_rfl
    _ < 2*(q*d*mass z h n) := Nat.mul_lt_mul_of_pos_left Hstrict (by decide)
    _ = (2*q*d)*mass z h n := by ac_rfl
  exact Hfinal

/-- Counting good coarse bins from the assigned heavy fine cells.
    r_j counts assigned fine cells, cap k*r_j <= 3*m.
    Good means 2*q*k*r_j >= p*m. -/
theorem many_good_bins (r : Nat → Nat) (p q m k : Nat)
    (_hm : 0<m) (hk : 0<k) (Htotal : p*m<q*mass r 0 k)
    (Hcap : ∀ j, j<k → k*r j≤3*m) :
    p*k<6*q*mass (fun j => if p*m≤2*q*k*r j then 1 else 0) 0 k := by
  let good := fun j => if p*m≤2*q*k*r j then 1 else 0
  have Hpoint : ∀ j, j<k → (2*q*k)*r j≤p*m+(6*q*m)*good j := by
    intro j hj
    by_cases H : p*m≤2*q*k*r j
    · have hg : good j=1 := by simp [good,H]
      rw [hg,Nat.mul_one]
      calc
        (2*q*k)*r j = (2*q)*(k*r j) := by ac_rfl
        _ ≤ (2*q)*(3*m) := Nat.mul_le_mul_left _ (Hcap j hj)
        _ = 6*q*m := by grind
        _ ≤ p*m+6*q*m := by omega
    · simp [good,H]
      exact Nat.le_of_lt (Nat.lt_of_not_ge H)
  have Hsum := mass_mono (fun j => (2*q*k)*r j) (fun j => p*m+(6*q*m)*good j) 0 k
    (fun j _ hj => Hpoint j (by omega))
  rw [mass_mul,mass_sum,mass_const,mass_mul] at Hsum
  have Hstrict := Nat.mul_lt_mul_of_pos_left Htotal (Nat.mul_pos (by decide : 0<2) hk)
  have H1 : 2*(k*(p*m)) < (2*q*k)*mass r 0 k := by
    simpa only [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using Hstrict
  have H2 : k*(p*m)<(6*q*m)*mass good 0 k := by omega
  have H3 : m*(p*k)<m*(6*q*mass good 0 k) := by
    simpa only [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using H2
  exact Nat.lt_of_mul_lt_mul_left H3

/-- Base-case arithmetic after distributing every heavy fine block to a
    coarse m-block containing at least half its mass. The distribution
    hypotheses are established by the interval geometry in the manuscript. -/
theorem base_from_assignment (f r : Nat → Nat) (h n m p q t k : Nat)
    (hp : 0<p) (hpq : p≤q) (hm : 0<m) (hk : 0<k)
    (ht : h≤t) (hend : t+m*k≤h+n) (hlen : n≤2*(m*k))
    (hmass : mass f h n≤2*mass f t (m*k))
    (Htotal : p*m<q*mass r 0 k)
    (Hcap : ∀ j, j<k → k*r j≤3*m)
    (Hassigned : ∀ j, j<k → p*mass f t (m*k)*r j≤2*q*m*group f t m j)
    (Hloc : ∀ j, j<k → Dense f (t+j*m) m p q) :
    Dense f h n (p^3) (12*q^3) := by
  let S := mass f h n
  let W := mass f t (m*k)
  let good := fun j => if p*m≤2*q*k*r j then 1 else 0
  let z := heavy f h n (p^3) (12*q^3)
  have Hgood : p*k<6*q*mass good 0 k := many_good_bins r p q m k hm hk Htotal Hcap
  have Hpoint : ∀ j, j<k → (p*m)*good j≤q*mass z (t+j*m) m := by
    intro j hj
    by_cases Hgj : p*m≤2*q*k*r j
    · have hgood : good j=1 := by simp [good,Hgj]
      let a := t+j*m
      let Sj := mass f a m
      have Hmass1 : m*(p^2*W)≤m*(4*q^2*k*Sj) := calc
        m*(p^2*W) = (p*W)*(p*m) := by simp [Nat.pow_succ]; ac_rfl
        _ ≤ (p*W)*(2*q*k*r j) := Nat.mul_le_mul_left _ Hgj
        _ = (2*q*k)*(p*W*r j) := by ac_rfl
        _ ≤ (2*q*k)*(2*q*m*Sj) := Nat.mul_le_mul_left _ (Hassigned j hj)
        _ = m*(4*q^2*k*Sj) := by simp [Nat.pow_succ]; grind
      have Hmass2 : p^2*W≤4*q^2*k*Sj := Nat.le_of_mul_le_mul_left Hmass1 hm
      let u := heavy f a m p q
      have Hloc' : p*m<q*mass u a m := Hloc j hj
      have Hu : ∀ i, a≤i → i<a+m → u i≤z i := by
        intro i _ _
        by_cases hui : p*Sj≤q*m*f i
        · have hh : p^3*S≤12*q^3*n*f i := calc
            p^3*S ≤ p^3*(2*W) := Nat.mul_le_mul_left _ hmass
            _ = (2*p)*(p^2*W) := by simp [Nat.pow_succ]; ac_rfl
            _ ≤ (2*p)*(4*q^2*k*Sj) := Nat.mul_le_mul_left _ Hmass2
            _ = (8*q^2*k)*(p*Sj) := by grind
            _ ≤ (8*q^2*k)*(q*m*f i) := Nat.mul_le_mul_left _ hui
            _ = (8*q^3)*(m*k)*f i := by simp [Nat.pow_succ]; ac_rfl
            _ ≤ (8*q^3)*n*f i := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (by omega))
            _ ≤ (12*q^3)*n*f i := by
              exact Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ (by decide : 8≤12)))
          simp [u,z,heavy,Sj,S,hui,hh]
        · simp [u,heavy,Sj,hui]
      have Hu' := mass_mono u z a m Hu
      rw [hgood,Nat.mul_one]
      exact Nat.le_trans (Nat.le_of_lt Hloc') (Nat.mul_le_mul_left q Hu')
    · have hgood : good j=0 := by simp [good,Hgj]
      simp [hgood]
  have Hsum := mass_mono (fun j => (p*m)*good j) (fun j => q*group z t m j) 0 k
    (fun j _ hj => Hpoint j (by omega))
  rw [mass_mul,mass_mul,mass_group] at Hsum
  have Hsub : mass z t (k*m)≤mass z h n := mass_subset z h n t (k*m) ht (by simpa [Nat.mul_comm] using hend)
  have Hstrict : (p^2)*(m*k)<6*q^2*mass z h n := calc
    (p^2)*(m*k) = (p*m)*(p*k) := by simp [Nat.pow_succ]; ac_rfl
    _ < (p*m)*(6*q*mass good 0 k) := Nat.mul_lt_mul_of_pos_left Hgood (Nat.mul_pos hp hm)
    _ = (6*q)*((p*m)*mass good 0 k) := by ac_rfl
    _ ≤ (6*q)*(q*mass z t (k*m)) := Nat.mul_le_mul_left _ Hsum
    _ ≤ (6*q)*(q*mass z h n) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ Hsub)
    _ = 6*q^2*mass z h n := by simp [Nat.pow_succ]; ac_rfl
  have Hfinal : p^3*n<12*q^3*mass z h n := calc
    p^3*n ≤ q*(p^2*n) := calc
      p^3*n = p*(p^2*n) := by rw [Nat.pow_succ]; ac_rfl
      _ ≤ q*(p^2*n) := Nat.mul_le_mul_right _ hpq
    _ ≤ q*(p^2*(2*(m*k))) := Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ hlen)
    _ = (2*q)*(p^2*(m*k)) := by ac_rfl
    _ < (2*q)*(6*q^2*mass z h n) := Nat.mul_lt_mul_of_pos_left Hstrict (Nat.mul_pos (by decide) (by omega))
    _ = 12*q^3*mass z h n := by simp [Nat.pow_succ]; grind
  exact Hfinal

/-- Finite double sums may be transposed, with arbitrary starts. -/
theorem mass_swap (F : Nat → Nat → Nat) (a m b k : Nat) :
    mass (fun j => mass (fun i => F i j) a m) b k =
    mass (fun i => mass (F i) b k) a m := by
  induction m with
  | zero => simp [mass_const]
  | succ m ih =>
    rw [mass_succ]
    calc
      mass (fun j => mass (fun i => F i j) a (m+1)) b k =
          mass (fun j => mass (fun i => F i j) a m + F (a+m) j) b k := rfl
      _ = mass (fun j => mass (fun i => F i j) a m) b k + mass (F (a+m)) b k :=
        mass_sum _ _ _ _
      _ = _ := by rw [ih]

/-- The sum of a single supported value on a finite range. -/
theorem mass_single (a n i v : Nat) (ha : a≤i) (hi : i<a+n) :
    mass (fun j => if j=i then v else 0) a n = v := by
  let f := fun j => if j=i then v else 0
  have hleft : mass f a (i-a)=0 := by
    rw [mass_congr f (fun _ => 0) _ _ (by
      intro j hj hj'
      have h : j≠i := by omega
      simp [f,h]),mass_const]
    simp
  have hright : mass f (i+1) (a+n-(i+1))=0 := by
    rw [mass_congr f (fun _ => 0) _ _ (by
      intro j hj hj'
      have h : j≠i := by omega
      simp [f,h]),mass_const]
    simp
  have E : n=(i-a)+1+(a+n-(i+1)) := by omega
  change mass f a n=v
  conv => lhs; rw [E,mass_add,mass_add]
  rw [show a+(i-a)=i by omega, show a+(i-a+1)=i+1 by omega,hleft,hright]
  simp [mass,f]

/-- A 0/1 function supported in the integer interval [lo,hi) contributes
    at most hi-lo to any initial segment. -/
theorem mass_support_bound (f : Nat → Nat) (n lo hi : Nat) (hlo : lo≤hi)
    (Hone : ∀ i, i<n → f i≤1)
    (Hzero : ∀ i, i<n → f i≠0 → lo≤i ∧ i<hi) :
    mass f 0 n≤hi-lo := by
  let g := fun i => if lo≤i ∧ i<hi then 1 else 0
  have H := mass_mono f g 0 n (by
    intro i _ hi'
    by_cases hz : f i=0
    · simp [hz]
    · have h := Hzero i (by omega) hz
      simpa [g,h] using Hone i (by omega))
  let N := max n hi
  have Hsub : mass g 0 n≤mass g 0 N := mass_subset g 0 N 0 n (by omega) (by simpa [N] using Nat.le_max_left n hi)
  have h1 : mass g 0 lo=0 := by
    rw [mass_congr g (fun _ => 0) _ _ (by
      intro i _ h
      have h' : ¬lo≤i := by omega
      simp [g,h']),mass_const]; simp
  have h2 : mass g lo (hi-lo)=hi-lo := by
    rw [mass_congr g (fun _ => 1) _ _ (by
      intro i hl hr
      have hh : lo≤i ∧ i<hi := by omega
      simp [g,hh]),mass_const]; simp
  have h3 : mass g hi (N-hi)=0 := by
    rw [mass_congr g (fun _ => 0) _ _ (by
      intro i hl _
      have hh : ¬i<hi := by omega
      simp [g,hh]),mass_const]; simp
  have hN : hi≤N := Nat.le_max_right _ _
  have E : N=lo+(hi-lo)+(N-hi) := by omega
  have Hexact : mass g 0 N=hi-lo := by
    conv => lhs; rw [E,mass_add,mass_add]
    simp only [Nat.zero_add]
    rw [show lo+(hi-lo)=hi by omega,h1,h2,h3]
    omega
  omega

/-- Mass of the intersection of fine cell i (width k) with coarse cell j
    (width m), written as a restricted sum over the latter. -/
def part (f : Nat → Nat) (t k m i j : Nat) : Nat :=
    mass (fun x => if t+i*k≤x ∧ x<t+(i+1)*k then f x else 0) (t+j*m) m

/-- A subinterval of the intersection contributes no more than part. -/
theorem segment_le_part (f : Nat → Nat) (t k m i j a l : Nat)
    (H1 : t+j*m≤a) (H2 : a+l≤t+(j+1)*m)
    (H3 : t+i*k≤a) (H4 : a+l≤t+(i+1)*k) :
    mass f a l≤part f t k m i j := by
  let g := fun x => if t+i*k≤x ∧ x<t+(i+1)*k then f x else 0
  have H := mass_subset g (t+j*m) m a l H1 (by rw [Nat.add_mul,Nat.one_mul] at H2; omega)
  have he : mass f a l=mass g a l := mass_congr f g a l (by
    intro x h1 h2
    have hx : t+i*k≤x ∧ x<t+(i+1)*k := by omega
    simp [g,hx])
  rw [he]
  exact H

/-- Every fine block of width k<=m fits in at most two neighboring coarse
    blocks, and one contains at least half the fine mass. The chosen block
    has a nonempty interval intersection even when all weights are zero. -/
theorem choose_owner (f : Nat → Nat) (t k m i : Nat)
    (hk : 0<k) (hm : 0<m) (hkm : k≤m) (hi : i<m) :
    ∃ j, j<k ∧ i*k<(j+1)*m ∧ j*m<(i+1)*k ∧
      group f t k i≤2*part f t k m i j := by
  let j := i*k/m
  let A := i*k
  let E := (i+1)*k
  let B := (j+1)*m
  have hA : j*m≤A := by simpa [j,A,Nat.mul_comm] using Nat.div_mul_le_self (i*k) m
  have hB : A<B := by
    apply (Nat.div_lt_iff_lt_mul hm).1
    change j<j+1
    omega
  have hE : E=A+k := by simp [E,A,Nat.add_mul]
  have hiE : E≤m*k := Nat.mul_le_mul_right _ (by omega)
  have hj : j<k := by
    apply (Nat.div_lt_iff_lt_mul hm).2
    have H := Nat.mul_lt_mul_of_pos_right hi hk
    simpa [Nat.mul_comm] using H
  have hA' : A < E := by omega
  by_cases h : E≤B
  · have H := segment_le_part f t k m i j (t+A) k (by omega) (by omega) (by omega) (by omega)
    refine ⟨j,hj,hB,by omega,?_⟩
    change mass f (t+A) k≤2*part f t k m i j
    omega
  · have hE' : E≤(j+2)*m := by
      have H : (j+2)*m=B+m := by simp [B,Nat.add_mul]; omega
      omega
    have hj' : j+1<k := by
      by_cases hn : j+1<k
      · exact hn
      · have H := Nat.mul_le_mul_right m (show k≤j+1 by omega)
        have he : m*k=k*m := by ac_rfl
        change k*m≤B at H
        omega
    let L := mass f (t+A) (B-A)
    let R := mass f (t+B) (E-B)
    have hsplit : group f t k i=L+R := by
      change mass f (t+A) k=L+R
      have H : k=(B-A)+(E-B) := by omega
      conv => lhs; rw [H,mass_add]
      rw [show t+A+(B-A)=t+B by omega]
    have Hleft : L≤part f t k m i j := by
      apply segment_le_part
      all_goals omega
    have hnext : (j+1+1)*m=(j+2)*m := by rfl
    have Hright : R≤part f t k m i (j+1) := by
      apply segment_le_part
      all_goals omega
    by_cases H : L≥R
    · refine ⟨j,hj,hB,by omega,?_⟩
      omega
    · refine ⟨j+1,hj',by omega,by omega,?_⟩
      omega

/-- The fine grid partitions each coarse cell exactly, regardless of
    alignment of the two integer grids. -/
theorem part_sum (f : Nat → Nat) (t k m j : Nat)
    (hk : 0<k) (hj : j<k) : mass (fun i => part f t k m i j) 0 m=group f t m j := by
  unfold part group
  rw [mass_swap]
  apply mass_congr
  intro x hx1 hx2
  let y := x-t
  let i0 := y/k
  have hy : t+y=x := by omega
  have hmk : (j+1)*m≤k*m := Nat.mul_le_mul_right _ (by omega)
  rw [Nat.add_mul,Nat.one_mul] at hmk
  have hy2 : y<m*k := by
    have E : k*m=m*k := by ac_rfl
    omega
  have hi0 : i0<m := (Nat.div_lt_iff_lt_mul hk).2 hy2
  have h1 : i0*k≤y := Nat.div_mul_le_self y k
  have h2 : y<(i0+1)*k := (Nat.div_lt_iff_lt_mul hk).1 (by change i0<i0+1; omega)
  have he : ∀ i, (t+i*k≤x ∧ x<t+(i+1)*k) ↔ i=i0 := by
    intro i
    constructor
    · intro H
      have H1 : i≤i0 := (Nat.le_div_iff_mul_le hk).2 (by omega)
      have H2 : i0<i+1 := (Nat.div_lt_iff_lt_mul hk).2 (by omega)
      omega
    · intro H
      subst i
      omega
  rw [mass_congr _ (fun i => if i=i0 then f x else 0) 0 m (by
    intro i _ hi
    simp [he i])]
  exact mass_single 0 m i0 (f x) (Nat.zero_le _) (by simpa using hi0)

/-- At most m/k+2 fine cells of width k can meet a coarse cell of width m.
    Integer cross-multiplication yields the conservative bound 3*m/k. -/
theorem intersection_capacity (r : Nat → Nat) (k m j : Nat)
    (hk : 0<k) (hkm : k≤m)
    (Hone : ∀ i, i<m → r i≤1)
    (Hsupp : ∀ i, i<m → r i≠0 → i*k<(j+1)*m ∧ j*m<(i+1)*k) :
    k*mass r 0 m≤3*m := by
  let lo := j*m/k
  let hi := (j+1)*m/k+1
  have hmul : j*m≤(j+1)*m := Nat.mul_le_mul_right _ (by omega)
  have hlo : lo≤hi := by
    have H := Nat.div_le_div_right (c:=k) hmul
    omega
  have H := mass_support_bound r m lo hi hlo Hone (by
    intro i hi' hnz
    obtain ⟨H1,H2⟩ := Hsupp i hi' hnz
    have h1 : i≤(j+1)*m/k := (Nat.le_div_iff_mul_le hk).2 (Nat.le_of_lt H1)
    have h2 : j*m/k<i+1 := (Nat.div_lt_iff_lt_mul hk).2 H2
    exact ⟨by omega,by omega⟩)
  have hleft : lo*k+(j*m)%k=j*m := by simpa [lo,Nat.mul_comm] using Nat.div_add_mod (j*m) k
  have hmod : (j*m)%k<k := Nat.mod_lt _ hk
  have hright : ((j+1)*m/k)*k≤(j+1)*m := Nat.div_mul_le_self _ _
  have hhi : hi*k≤(j+1)*m+k := calc
    hi*k = ((j+1)*m/k)*k+k := by dsimp [hi]; rw [Nat.add_mul,Nat.one_mul]
    _ ≤ (j+1)*m+k := Nat.add_le_add_right hright k
  have hJ : (j+1)*m=j*m+m := by rw [Nat.add_mul,Nat.one_mul]
  have hdiff : (hi-lo)*k≤3*m := by
    rw [Nat.mul_sub_right_distrib]
    omega
  have H' := Nat.mul_le_mul_right k H
  simpa only [Nat.mul_comm] using Nat.le_trans H' hdiff

/-- The geometric assignment supplies every hypothesis of base_from_assignment.
    This is not a finite numerical check: m,k and weights are arbitrary. -/
theorem assignment_exists (f : Nat → Nat) (t k m p q : Nat)
    (hk : 0<k) (hm : 0<m) (hkm : k≤m)
    (H : Dense (group f t k) 0 m p q) :
    ∃ r : Nat → Nat,
      p*m<q*mass r 0 k ∧
      (∀ j, j<k → k*r j≤3*m) ∧
      (∀ j, j<k → p*mass f t (m*k)*r j≤2*q*m*group f t m j) := by
  classical
  let W := mass f t (m*k)
  let g := heavy (group f t k) 0 m p q
  have E : ∀ i, i<m → ∃ j, j<k ∧ i*k<(j+1)*m ∧ j*m<(i+1)*k ∧
      group f t k i≤2*part f t k m i j :=
    fun i hi => choose_owner f t k m i hk hm hkm hi
  let owner := fun i => if hi : i<m then Classical.choose (E i hi) else 0
  have ho : ∀ i, i<m → owner i<k ∧ i*k<(owner i+1)*m ∧
      owner i*m<(i+1)*k ∧ group f t k i≤2*part f t k m i (owner i) := by
    intro i hi
    simp only [owner,dite_eq_left hi]
    exact Classical.choose_spec (E i hi)
  let r := fun j => mass (fun i => if owner i=j then g i else 0) 0 m
  refine ⟨r,?_,?_,?_⟩
  · have Hcount : mass r 0 k=mass g 0 m := by
      change mass (fun j => mass (fun i => if owner i=j then g i else 0) 0 m) 0 k=mass g 0 m
      rw [mass_swap]
      apply mass_congr
      intro i _ hi
      have h := (ho i (by omega)).1
      rw [mass_congr _ (fun j => if j=owner i then g i else 0) 0 k (by
        intro j _ _
        by_cases H : owner i=j
        · simp [H]
        · have H' : j≠owner i := fun e => H e.symm
          simp [H,H'])]
      exact mass_single 0 k (owner i) (g i) (by omega) (by omega)
    rw [Hcount]
    exact H
  · intro j _
    apply intersection_capacity (fun i => if owner i=j then g i else 0) k m j hk hkm
    · intro i _
      by_cases hi : owner i=j
      · simp [hi,g,heavy]
        split <;> omega
      · simp [hi]
    · intro i hi hnz
      have he : owner i=j := by
        by_cases H' : owner i=j
        · exact H'
        · simp [H'] at hnz
      have hh := ho i hi
      rw [he] at hh
      exact ⟨hh.2.1,hh.2.2.1⟩
  · intro j hj
    have Hpoint : ∀ i, i<m → (p*W)*(if owner i=j then g i else 0)≤
        (2*q*m)*part f t k m i j := by
      intro i hi
      by_cases howner : owner i=j
      · by_cases hg : p*W≤q*m*group f t k i
        · have Hpart := (ho i hi).2.2.2
          rw [howner] at Hpart
          have he : g i=1 := by simp [g,heavy,mass_group,W,hg]
          rw [ite_eq_left howner,he,Nat.mul_one]
          calc
            p*W≤q*m*group f t k i := hg
            _≤q*m*(2*part f t k m i j) := Nat.mul_le_mul_left _ Hpart
            _=(2*q*m)*part f t k m i j := by ac_rfl
        · have he : g i=0 := by simp [g,heavy,mass_group,W,hg]
          simp [howner,he]
      · simp [howner]
    have Hsum := mass_mono (fun i => (p*W)*(if owner i=j then g i else 0))
      (fun i => (2*q*m)*part f t k m i j) 0 m (fun i _ hi => Hpoint i (by omega))
    rw [mass_mul,mass_mul,part_sum f t k m j hk hj] at Hsum
    exact Hsum

/-- Translation invariance of the half-open interval sum. -/
theorem mass_shift (f : Nat → Nat) (h n : Nat) :
    mass (fun i => f (h+i)) 0 n = mass f h n := by
  induction n with
  | zero => simp
  | succ n ih => simp [mass_succ, ih]

theorem dense_width_one (f : Nat → Nat) (h m p q : Nat) :
    Dense (group f h 1) 0 m p q → Dense f h m p q := by
  intro H
  unfold Dense heavy at H ⊢
  rw [mass_group, Nat.mul_one] at H
  have E : group f h 1 = fun i => f (h+i) := by
    funext i
    simp [group, mass_succ]
  rw [E] at H
  rw [mass_shift (fun x => if p*mass f h m ≤ q*m*f x then 1 else 0) h m] at H
  exact H

/-- The full short-length case, with no supplied assignment hypothesis. -/
theorem base_case (f : Nat → Nat) (h n m p q : Nat)
    (hp : 0<p) (hpq : p≤q) (hm : 1<m) (hn : m≤n) (hn2 : n<m*m)
    (H : Avoid f h n m p q) : Dense f h n (p^3) (12*q^3) := by
  obtain ⟨t,k,hke,hk,ht,hend,hlen,hmass⟩ := choose_window f h n m (by omega) hn
  have hkm : k≤m := by
    rw [hke]
    exact Nat.le_of_lt ((Nat.div_lt_iff_lt_mul (show 0<m by omega)).2 hn2)
  obtain ⟨r,Htotal,Hcap,Hassigned⟩ := assignment_exists f t k m p q hk (by omega) hkm (H t k ht hk hend)
  apply base_from_assignment f r h n m p q t k hp hpq (by omega) hk ht hend hlen hmass Htotal Hcap Hassigned
  intro j hj
  apply dense_width_one
  apply H (t+j*m) 1 (by omega) (by decide)
  have hJ : (j+1)*m≤k*m := Nat.mul_le_mul_right _ (by omega)
  rw [Nat.add_mul,Nat.one_mul] at hJ
  have E : k*m=m*k := by ac_rfl
  rw [Nat.mul_one]
  omega

/-- An unconditional lower bound on the length of counterexamples to the
    ORIGINAL exactly-m grouping question. It is valid for all natural
    weights, rational 0<p/q<1, arbitrary offsets, and all depth bands.
    The threshold is (p/q)^3/12 * (p/(2*q))^r. -/
theorem exact_m_density (f : Nat → Nat) (h n m p q r : Nat)
    (hp : 0<p) (hpq : p<q) (hm : 1<m)
    (hlo : m^(r+1)≤n) (hhi : n<m^(r+2))
    (H : Avoid f h n m p q) :
    Dense f h n (p^3*p^r) (12*q^3*(2*q)^r) := by
  induction r generalizing h n with
  | zero =>
    simp only [Nat.pow_zero, Nat.mul_one]
    apply base_case f h n m p q hp (by omega) hm
    · simpa using hlo
    · simpa [Nat.pow_succ] using hhi
    · exact H
  | succ r ih =>
    have hmpos : 0<m := by omega
    have Hpow : m≤m^(r+1+1) := by
      rw [Nat.pow_succ]
      have H1 : 1≤m^(r+1) := Nat.pow_pos hmpos
      simpa using Nat.mul_le_mul_right m H1
    have Hmn : m≤n := Nat.le_trans Hpow hlo
    obtain ⟨t,k,hke,hk,ht,hend,hlen,hmass⟩ := choose_window f h n m hmpos Hmn
    have hklo : m^(r+1)≤k := by
      rw [hke]
      apply (Nat.le_div_iff_mul_le hmpos).2
      simpa only [Nat.pow_succ] using hlo
    have hkhi : k<m^(r+2) := by
      rw [hke]
      apply (Nat.div_lt_iff_lt_mul hmpos).2
      simpa only [Nat.pow_succ] using hhi
    have Hlocal : ∀ j, j<m → Dense f (t+j*k) k (p^3*p^r) (12*q^3*(2*q)^r) := by
      intro j hj
      apply ih (t+j*k) k hklo hkhi
      intro u l hu hl huend
      have HJ : (j+1)*k≤m*k := Nat.mul_le_mul_right _ (by omega)
      rw [Nat.add_mul,Nat.one_mul] at HJ
      exact H u l (by omega) hl (by omega)
    have Hstep := density_step f h n m p q (p^3*p^r) (12*q^3*(2*q)^r) t k
      (Nat.mul_pos (Nat.pow_pos hp) (Nat.pow_pos hp)) hk ht hend hlen hmass
      (H t k ht hk hend) Hlocal
    have E1 : p^3*p^(r+1)=p*(p^3*p^r) := by rw [Nat.pow_succ p r]; ac_rfl
    have E2 : 12*q^3*(2*q)^(r+1)=2*q*(12*q^3*(2*q)^r) := by rw [Nat.pow_succ (2*q) r]; ac_rfl
    rw [E1,E2]
    exact Hstep

#print axioms base_case
#print axioms exact_m_density

#print axioms choose_window
#print axioms density_step
#print axioms many_good_bins
#print axioms base_from_assignment
#print axioms choose_owner
#print axioms assignment_exists

end ExactMAvoidance
