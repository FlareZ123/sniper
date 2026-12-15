import SparseThreshold25

namespace WeakGrouping25
open SparseThreshold25 (mass Sparse heavyCount)

/-- Root weights are natural numbers; the actual weights are their squares. -/
def sq (f : Nat → Nat) (i : Nat) : Nat := (f i)^2

theorem sq_shift (f : Nat → Nat) (h : Nat) :
    sq (fun i => f (h+i)) = fun i => sq f (h+i) := rfl

def blocks (f : Nat → Nat) (h k : Nat) (i : Nat) : Nat := mass f (h+i*k) k

def Avoid (a : Nat → Nat) (n m p q : Nat) : Prop :=
  ∀ h k, 0<k → h+m*k≤n → ¬Sparse (blocks a h k) m p q

@[simp] theorem mass_zero (f : Nat → Nat) (h : Nat) : mass f h 0 = 0 := rfl
@[simp] theorem mass_succ (f : Nat → Nat) (h k : Nat) :
    mass f h (k+1) = mass f h k + f (h+k) := rfl

theorem mass_shift (f : Nat → Nat) (h s k : Nat) :
    mass (fun i => f (h+i)) s k = mass f (h+s) k := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [mass_succ, ih, Nat.add_assoc]

theorem mass_add (f : Nat → Nat) (h a b : Nat) :
    mass f h (a+b) = mass f h a + mass f (h+a) b := by
  induction b with
  | zero => simp
  | succ b ih => simp only [Nat.add_succ, mass_succ, ih, Nat.add_assoc]

theorem mass_linear (f g : Nat → Nat) (h n : Nat) :
    mass (fun i => f i + g i) h n = mass f h n + mass g h n := by
  induction n with
  | zero => simp
  | succ n ih => simp only [mass_succ, ih]; ac_rfl

theorem mass_scale (f : Nat → Nat) (h n c : Nat) :
    mass (fun i => c*f i) h n = c*mass f h n := by
  induction n with
  | zero => simp
  | succ n ih => simp only [mass_succ, ih, Nat.mul_add]

theorem mass_const (h n c : Nat) : mass (fun _ => c) h n = n*c := by
  induction n with
  | zero => simp
  | succ n ih => simp only [mass_succ, ih, Nat.add_mul, Nat.one_mul]

theorem mass_subset (f : Nat → Nat) (h n s k : Nat) (hhs : h≤s)
    (hend : s+k≤h+n) : mass f s k ≤ mass f h n := by
  have hs : h+(s-h)=s := by omega
  have hn : n=(s-h)+k+(h+n-(s+k)) := by omega
  calc
    mass f s k ≤ mass f h (s-h) + mass f s k + mass f (s+k) (h+n-(s+k)) := by omega
    _ = mass f h n := by
      conv => rhs; rw [hn, mass_add, mass_add, hs]
      have he : h+(s-h+k)=s+k := by omega
      rw [he]

theorem cover_two (f : Nat → Nat) (N W : Nat) (hw : W≤N) (hc : N≤2*W) :
    mass f 0 N ≤ mass f 0 W + mass f (N-W) W := by
  have he : W+(N-W)=N := by omega
  calc
    mass f 0 N = mass f 0 W + mass f W (N-W) := by
      conv => lhs; rw [← he, mass_add, Nat.zero_add]
    _ ≤ mass f 0 W + mass f (N-W) W := Nat.add_le_add_left
      (mass_subset f (N-W) W W (N-W) (by omega) (by omega)) _

/-- One of the first and last equal windows captures at least half the total. -/
theorem half_window (f : Nat → Nat) (N W : Nat) (hw : W≤N) (hc : N≤2*W) :
    ∃ h, h+W≤N ∧ mass f 0 N ≤ 2*mass f h W := by
  have H := cover_two f N W hw hc
  by_cases h : mass f 0 N ≤ 2*mass f 0 W
  · exact ⟨0, by omega, h⟩
  · exact ⟨N-W, by omega, by omega⟩

theorem block_sum (f : Nat → Nat) (h k s l : Nat) :
    mass (blocks f h k) s l = mass f (h+s*k) (l*k) := by
  induction l with
  | zero => simp
  | succ l ih =>
    simp only [mass_succ, ih, blocks, Nat.add_mul, Nat.one_mul, mass_add]
    congr 2
    ac_rfl

theorem avoid_shift (a : Nat → Nat) (n m p q h k : Nat)
    (H : Avoid a n m p q) (hk : h+k≤n) :
    Avoid (fun i => a (h+i)) k m p q := by
  intro g w hw hg
  have H' := H (h+g) w hw (by omega)
  have he : blocks (fun i => a (h+i)) g w = blocks a (h+g) w := by
    funext j
    simp only [blocks, mass_shift, Nat.add_assoc]
  rwa [he]

/-- Multiplication and taking a square preserve a common scaled comparison. -/
theorem scale_add (A B x y u v : Nat) (hx : B*x^2≤A*y^2) (hu : B*u^2≤A*v^2) :
    B*(x+u)^2≤A*(y+v)^2 := by
  have hm : B*x*u≤A*y*v := by
    apply (Nat.pow_le_pow_iff_left (by decide : 2≠0)).mp
    calc
      (B*x*u)^2 = (B*x^2)*(B*u^2) := by simp only [Nat.pow_two]; ac_rfl
      _ ≤ (A*y^2)*(A*v^2) := Nat.mul_le_mul hx hu
      _ = (A*y*v)^2 := by simp only [Nat.pow_two]; ac_rfl
  calc
    B*(x+u)^2 = B*x^2+B*x*u+B*x*u+B*u^2 := by
      simp only [Nat.pow_two, Nat.mul_add, Nat.add_mul]; ac_rfl
    _ ≤ A*y^2+A*y*v+A*y*v+A*v^2 := Nat.add_le_add (Nat.add_le_add (Nat.add_le_add hx hm) hm) hu
    _ = A*(y+v)^2 := by simp only [Nat.pow_two, Nat.mul_add, Nat.add_mul]; ac_rfl

/-- Summing any finite number of inequalities with the same square factors. -/
theorem scale_sum (A B : Nat) (f g : Nat → Nat) (h n : Nat)
    (H : ∀ i, h≤i → i<h+n → B*(g i)^2≤A*(f i)^2) :
    B*(mass g h n)^2≤A*(mass f h n)^2 := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp only [mass_succ]
    apply scale_add
    · exact ih (fun i hi hj => H i hi (by omega))
    · exact H (h+n) (by omega) (by omega)

/-- Literal heavy-cell indicator, with a fixed total G for the grouping. -/
def marks (a : Nat → Nat) (h k m p q G : Nat) (i : Nat) : Nat :=
    if p*G ≤ q*m*blocks a h k i then 1 else 0

theorem marks_le_one (a : Nat → Nat) (h k m p q G i : Nat) :
    marks a h k m p q G i ≤ 1 := by unfold marks; split <;> omega

theorem marks_bound (a : Nat → Nat) (h k m p q G s l : Nat) :
    mass (marks a h k m p q G) s l ≤ l := by
  calc
    mass (marks a h k m p q G) s l ≤ mass (fun _ => 1) s l :=
      SparseThreshold25.mass_mono _ _ _ _ (fun i _ _ => marks_le_one a h k m p q G i)
    _ = l := by simp only [mass_const, Nat.mul_one]

theorem marks_mass (a : Nat → Nat) (h k m p q G s l : Nat) :
    p*G*mass (marks a h k m p q G) s l ≤ q*m*mass (blocks a h k) s l := by
  rw [← mass_scale, ← mass_scale]
  apply SparseThreshold25.mass_mono
  intro i _ _
  unfold marks
  split
  · simpa only [Nat.mul_one] using (show p*G≤q*m*blocks a h k i from by assumption)
  · simp

/-- A non-sparse m-grouping has strictly more than (p/q)*m heavy blocks. -/
theorem avoid_marks (a : Nat → Nat) (n m p q h k : Nat) (H : Avoid a n m p q)
    (hk : 0<k) (hend : h+m*k≤n) :
    p*m < q*mass (marks a h k m p q (mass a h (m*k))) 0 m := by
  have HA := H h k hk hend
  unfold Sparse heavyCount at HA
  rw [block_sum, Nat.zero_mul, Nat.add_zero] at HA
  exact Nat.lt_of_not_ge HA

/-- For any N>=m>0, the longest m-block window covers >=half the indices. -/
theorem floor_cover (N m : Nat) (hm : 0<m) (hn : m≤N) :
    0<N/m ∧ m*(N/m)≤N ∧ N≤2*(m*(N/m)) := by
  have hk := Nat.div_pos hn hm
  have h := Nat.div_add_mod N m
  have hr := Nat.mod_lt N hm
  have h1 : m≤m*(N/m) := by
    simpa only [Nat.mul_one] using Nat.mul_le_mul_left m (show 1≤N/m from hk)
  exact ⟨hk, Nat.mul_div_le N m, by omega⟩


/-- The factor m cancels after squaring the heavy-count lower bound. -/
theorem heavy_square_combine (p q m k G C U A B : Nat) (hm : 0<m)
    (hc : p*m≤q*C) (H : B*p*k*G*C^2≤A*q*m*U^2) :
    B*p^3*m*k*G≤A*q^3*U^2 := by
  have hs := Nat.pow_le_pow_left hc 2
  apply Nat.le_of_mul_le_mul_right _ hm
  calc
    (B*p^3*m*k*G)*m = (B*p*k*G)*(p*m)^2 := by simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]; ac_rfl
    _ ≤ (B*p*k*G)*(q*C)^2 := Nat.mul_le_mul_left _ hs
    _ = q^2*(B*p*k*G*C^2) := by simp only [Nat.pow_two]; ac_rfl
    _ ≤ q^2*(A*q*m*U^2) := Nat.mul_le_mul_left _ H
    _ = (A*q^3*U^2)*m := by simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]; ac_rfl

/-- A whole equal-width grouping inherits a scaled affinity inequality from its blocks. -/
theorem window_transfer (f : Nat → Nat) (N m p q h k A B : Nat)
    (hm : 0<m) (H : Avoid (sq f) N m p q) (hk : 0<k) (hend : h+m*k≤N)
    (Hlocal : ∀ i, i<m → B*k*blocks (sq f) h k i≤A*(blocks f h k i)^2) :
    B*p^3*m*k*mass (sq f) h (m*k)≤A*q^3*(mass f h (m*k))^2 := by
  let G := mass (sq f) h (m*k)
  let e := marks (sq f) h k m p q G
  have hc : p*m≤q*mass e 0 m := Nat.le_of_lt (avoid_marks (sq f) N m p q h k H hk hend)
  have he : ∀ i, 0≤i → i<0+m → (B*p*k*G)*(e i)^2≤(A*q*m)*(blocks f h k i)^2 := by
    intro i _ hi
    have hl := Hlocal i (by omega)
    unfold e marks
    split
    · rename_i hmark
      simp only [Nat.one_pow, Nat.mul_one]
      calc
        B*p*k*G = (B*k)*(p*G) := by ac_rfl
        _ ≤ (B*k)*(q*m*blocks (sq f) h k i) := Nat.mul_le_mul_left _ hmark
        _ = (q*m)*(B*k*blocks (sq f) h k i) := by ac_rfl
        _ ≤ (q*m)*(A*(blocks f h k i)^2) := Nat.mul_le_mul_left _ hl
        _ = (A*q*m)*(blocks f h k i)^2 := by ac_rfl
    · simp
  have hs := scale_sum (A*q*m) (B*p*k*G) (blocks f h k) e 0 m he
  rw [block_sum, Nat.zero_mul, Nat.add_zero] at hs
  exact heavy_square_combine p q m k G (mass e 0 m) (mass f h (m*k)) A B hm hc hs

/-- Going from a half-cover window to its parent costs only a factor four. -/
theorem outer_transfer (f : Nat → Nat) (N m p q h k A B : Nat)
    (hn : N≤2*(m*k)) (hend : h+m*k≤N)
    (hhalf : mass (sq f) 0 N≤2*mass (sq f) h (m*k))
    (H : B*p^3*m*k*mass (sq f) h (m*k)≤A*q^3*(mass f h (m*k))^2) :
    B*p^3*N*mass (sq f) 0 N≤(4*A*q^3)*(mass f 0 N)^2 := by
  have hu := mass_subset f 0 N h (m*k) (by omega) (by omega)
  calc
    B*p^3*N*mass (sq f) 0 N ≤ B*p^3*(2*(m*k))*(2*mass (sq f) h (m*k)) :=
      Nat.mul_le_mul (Nat.mul_le_mul_left _ hn) hhalf
    _ = 4*(B*p^3*m*k*mass (sq f) h (m*k)) := by simp only [show 4=2*2 by decide]; ac_rfl
    _ ≤ 4*(A*q^3*(mass f h (m*k))^2) := Nat.mul_le_mul_left _ H
    _ = (4*A*q^3)*(mass f h (m*k))^2 := by ac_rfl
    _ ≤ (4*A*q^3)*(mass f 0 N)^2 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hu 2)

/-- Every length between m and 2m inherits the width-one obstruction. -/
theorem small_window_bound (f : Nat → Nat) (N m p q : Nat) (hm : 0<m)
    (hn : m≤N) (hn' : N≤2*m) (H : Avoid (sq f) N m p q) :
    p^3*N*mass (sq f) 0 N≤4*q^3*(mass f 0 N)^2 := by
  obtain ⟨h,hend,hhalf⟩ := half_window (sq f) N m hn hn'
  have hl : ∀ i, i<m → 1*1*blocks (sq f) h 1 i≤1*(blocks f h 1 i)^2 := by
    intro i _
    simp [blocks, sq]
  have ht := window_transfer f N m p q h 1 1 1 hm H (by decide) (by simpa using hend) hl
  have ho := outer_transfer f N m p q h 1 1 1 (by simpa using hn') (by simpa using hend) (by simpa using hhalf) ht
  simpa only [Nat.mul_one, Nat.one_mul] using ho

/-- If 0<k<=m, the least positive multiple r*k >= m has r<=m and r*k<=2m. -/
theorem ceil_chunk (m k : Nat) (hm : 0<m) (hk : 0<k) (hkm : k≤m) :
    ∃ r, 0<r ∧ r≤m ∧ m≤r*k ∧ r*k≤2*m := by
  let r := (m+k-1)/k
  have hdiv := Nat.div_add_mod (m+k-1) k
  have hrem := Nat.mod_lt (m+k-1) hk
  have hdiv' : r*k + (m+k-1)%k = m+k-1 := by simpa [r, Nat.mul_comm] using hdiv
  have hmul : m≤m*k := by simpa only [Nat.mul_one] using Nat.mul_le_mul_left m (show 1≤k from hk)
  have hrm : r≤m := (Nat.div_le_iff_le_mul hk).mpr (by omega)
  have hr : 0<r := Nat.div_pos (by omega) hk
  exact ⟨r, hr, hrm, by omega, by omega⟩

/-- When k<m, chunks of r consecutive coarse blocks contain between m and 2m entries.
    We use the prefix/suffix cover of the coarse block indices so no unaligned or
    unequal final chunk is assumed. The selected chunks carry at least half the
    heavy-block count. -/
theorem two_scale_bound (f : Nat → Nat) (N m p q h k : Nat)
    (hm : 0<m) (H : Avoid (sq f) N m p q) (hk : 0<k) (hkm : k≤m)
    (hend : h+m*k≤N) :
    p^6*m*k*mass (sq f) h (m*k)≤16*q^6*(mass f h (m*k))^2 := by
  let G := mass (sq f) h (m*k)
  let e := marks (sq f) h k m p q G
  have hc : p*m≤q*mass e 0 m := Nat.le_of_lt (avoid_marks (sq f) N m p q h k H hk hend)
  obtain ⟨r,hr,hrm,hrk,hrk'⟩ := ceil_chunk m k hm hk hkm
  obtain ⟨hspos,hslen,hscover⟩ := floor_cover m r hr hrm
  let s := m/r
  have hsr : s*r≤m := by simpa [s,Nat.mul_comm] using hslen
  have hsc : m≤2*(s*r) := by simpa [s,Nat.mul_comm] using hscover
  obtain ⟨j,hj,hhalf⟩ := half_window e m (s*r) hsr hsc
  let T := blocks e j r
  let W := fun i => mass f (h+(j+i*r)*k) (r*k)
  have Hchunk : ∀ i, 0≤i → i<0+s → (p^4*k*G)*(T i)^2≤(4*q^4*m)*(W i)^2 := by
    intro i _ hi
    have hi' : (i+1)*r≤s*r := Nat.mul_le_mul_right r (by omega)
    have hic : j+i*r+r≤m := by rw [Nat.add_mul, Nat.one_mul] at hi'; omega
    have hpos : h+(j+i*r)*k+r*k≤N := by
      have Hmul := Nat.mul_le_mul_right k hic
      rw [Nat.add_mul] at Hmul
      omega
    let g := fun t => f (h+(j+i*r)*k+t)
    have Ha : Avoid (sq g) (r*k) m p q :=
      avoid_shift (sq f) N m p q (h+(j+i*r)*k) (r*k) H hpos
    have HL := small_window_bound g (r*k) m p q hm hrk hrk' Ha
    have HL' : p^3*(r*k)*mass (sq f) (h+(j+i*r)*k) (r*k)≤4*q^3*(W i)^2 := by
      simpa only [g,sq_shift,mass_shift,Nat.add_zero,W] using HL
    have hT : T i≤r := marks_bound (sq f) h k m p q G (j+i*r) r
    have hmass := marks_mass (sq f) h k m p q G (j+i*r) r
    rw [block_sum] at hmass
    change p*G*T i≤q*m*mass (sq f) (h+(j+i*r)*k) (r*k) at hmass
    calc
      (p^4*k*G)*(T i)^2 = (p^3*k*T i)*(p*G*T i) := by
        simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]; ac_rfl
      _ ≤ (p^3*k*T i)*(q*m*mass (sq f) (h+(j+i*r)*k) (r*k)) := Nat.mul_le_mul_left _ hmass
      _ ≤ (p^3*k*r)*(q*m*mass (sq f) (h+(j+i*r)*k) (r*k)) :=
        Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ hT)
      _ = (q*m)*(p^3*(r*k)*mass (sq f) (h+(j+i*r)*k) (r*k)) := by ac_rfl
      _ ≤ (q*m)*(4*q^3*(W i)^2) := Nat.mul_le_mul_left _ HL'
      _ = (4*q^4*m)*(W i)^2 := by simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]; ac_rfl
  have hsum := scale_sum (4*q^4*m) (p^4*k*G) W T 0 s Hchunk
  have hTsum : mass T 0 s=mass e j (s*r) := by simp only [T,block_sum,Nat.zero_mul,Nat.add_zero]
  have hWfun : W=blocks f (h+j*k) (r*k) := by
    funext i
    simp only [W,blocks,Nat.add_mul,Nat.mul_assoc,Nat.add_assoc]
  have hWsum : mass W 0 s=mass f (h+j*k) (s*(r*k)) := by rw [hWfun,block_sum,Nat.zero_mul,Nat.add_zero]
  rw [hTsum,hWsum] at hsum
  have hcs : p*m≤(2*q)*mass e j (s*r) := calc
    p*m ≤ q*mass e 0 m := hc
    _ ≤ q*(2*mass e j (s*r)) := Nat.mul_le_mul_left _ hhalf
    _ = (2*q)*mass e j (s*r) := by ac_rfl
  have hcss := Nat.pow_le_pow_left hcs 2
  have hu : mass f (h+j*k) (s*(r*k))≤mass f h (m*k) := by
    apply mass_subset
    · omega
    · have hmul := Nat.mul_le_mul_right k hj
      simp only [Nat.add_mul,Nat.mul_assoc] at hmul
      omega
  apply Nat.le_of_mul_le_mul_right _ hm
  calc
    (p^6*m*k*G)*m = (p^4*k*G)*(p*m)^2 := by simp only [Nat.pow_succ,Nat.pow_zero,Nat.one_mul]; ac_rfl
    _ ≤ (p^4*k*G)*((2*q)*mass e j (s*r))^2 := Nat.mul_le_mul_left _ hcss
    _ = (4*q^2)*((p^4*k*G)*(mass e j (s*r))^2) := by
      simp only [Nat.pow_two,show 4=2*2 by decide]; ac_rfl
    _ ≤ (4*q^2)*((4*q^4*m)*(mass f (h+j*k) (s*(r*k)))^2) := Nat.mul_le_mul_left _ hsum
    _ = (16*q^6*(mass f (h+j*k) (s*(r*k)))^2)*m := by
      simp only [Nat.pow_succ,Nat.pow_zero,Nat.one_mul,show 16=4*4 by decide]; ac_rfl
    _ ≤ (16*q^6*(mass f h (m*k))^2)*m :=
      Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hu 2))


/-- The sub-m^2 regime, including arbitrary final remainders. -/
theorem shallow_bound (f : Nat → Nat) (N m p q : Nat) (hm : 0<m)
    (hn : m≤N) (hk : N/m≤m) (H : Avoid (sq f) N m p q) :
    p^6*N*mass (sq f) 0 N≤64*q^6*(mass f 0 N)^2 := by
  obtain ⟨hkpos,hlen,hcover⟩ := floor_cover N m hm hn
  let k := N/m
  obtain ⟨h,hend,hhalf⟩ := half_window (sq f) N (m*k) hlen hcover
  have ht := two_scale_bound f N m p q h k hm H hkpos hk hend
  have hu := mass_subset f 0 N h (m*k) (by omega) (by omega)
  calc
    p^6*N*mass (sq f) 0 N ≤ p^6*(2*(m*k))*(2*mass (sq f) h (m*k)) :=
      Nat.mul_le_mul (Nat.mul_le_mul_left _ hcover) hhalf
    _ = 4*(p^6*m*k*mass (sq f) h (m*k)) := by simp only [show 4=2*2 by decide]; ac_rfl
    _ ≤ 4*(16*q^6*(mass f h (m*k))^2) := Nat.mul_le_mul_left _ ht
    _ = 64*q^6*(mass f h (m*k))^2 := by rw [← Nat.mul_assoc,← Nat.mul_assoc]
    _ ≤ 64*q^6*(mass f 0 N)^2 := Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hu 2)

/-- Increase an exponent in an inequality of the form B^d*X<=A^d*Y, A>=B. -/
theorem amplify (A B X Y r s : Nat) (hab : B≤A) (h : B^r*X≤A^r*Y) :
    B^(r+s)*X≤A^(r+s)*Y := by
  rw [Nat.pow_add,Nat.pow_add]
  calc
    B^r*B^s*X = B^s*(B^r*X) := by ac_rfl
    _ ≤ A^s*(A^r*Y) := Nat.mul_le_mul (Nat.pow_le_pow_left hab s) h
    _ = A^r*A^s*Y := by ac_rfl

/-- Full lower bound for all natural square weights and arbitrary lengths.
    No alignment assumption, no uniform-comparability premise. d is any
    integer upper bound for log_m N. The source-level Avoid uses exactly m blocks. -/
theorem affinity_lower (m p q : Nat) (hm : 2≤m) (hpq : p≤q) :
    ∀ d N (f : Nat → Nat), m≤N → N≤m^d → Avoid (sq f) N m p q →
      (p^3)^d*N*mass (sq f) 0 N≤(8*q^3)^d*(mass f 0 N)^2 := by
  have hmpos : 0<m := by omega
  have hab : p^3≤8*q^3 := Nat.le_trans (Nat.pow_le_pow_left hpq 3) (by omega)
  intro d
  induction d with
  | zero =>
    intro N f hN hd _
    simp at hd
    omega
  | succ d ih =>
    intro N f hN hd H
    obtain ⟨hkpos,hlen,hcover⟩ := floor_cover N m hmpos hN
    let k := N/m
    by_cases hkm : m≤k
    · have hkp : k≤m^d := by
        apply Nat.le_of_mul_le_mul_left _ hmpos
        calc
          m*k ≤ N := hlen
          _ ≤ m^(d+1) := hd
          _ = m*m^d := by rw [Nat.pow_succ,Nat.mul_comm]
      obtain ⟨h,hend,hhalf⟩ := half_window (sq f) N (m*k) hlen hcover
      have Hlocal : ∀ i, i<m → (p^3)^d*k*blocks (sq f) h k i≤(8*q^3)^d*(blocks f h k i)^2 := by
        intro i hi
        have hmul : (i+1)*k≤m*k := Nat.mul_le_mul_right k (by omega)
        have hpos : h+i*k+k≤N := by rw [Nat.add_mul,Nat.one_mul] at hmul; omega
        let g := fun t => f (h+i*k+t)
        have Ha : Avoid (sq g) k m p q := avoid_shift (sq f) N m p q (h+i*k) k H hpos
        have Hb := ih k g hkm hkp Ha
        simpa only [g,sq_shift,mass_shift,Nat.add_zero,blocks] using Hb
      have ht := window_transfer f N m p q h k ((8*q^3)^d) ((p^3)^d) hmpos H hkpos hend Hlocal
      have ho := outer_transfer f N m p q h k ((8*q^3)^d) ((p^3)^d) hcover hend hhalf ht
      rw [Nat.pow_succ,Nat.pow_succ]
      exact Nat.le_trans ho (by
        apply Nat.mul_le_mul_right
        calc
          4*(8*q^3)^d*q^3 = ((8*q^3)^d*q^3)*4 := by ac_rfl
          _ ≤ ((8*q^3)^d*q^3)*8 := Nat.mul_le_mul_left _ (by decide)
          _ = (8*q^3)^d*(8*q^3) := by ac_rfl)
    · cases d with
      | zero =>
        have hn : N≤m := by simpa using hd
        have hb := small_window_bound f N m p q hmpos hN (by omega) H
        have he : (p^3)^1*N*mass (sq f) 0 N≤(8*q^3)^1*(mass f 0 N)^2 := by
          simp only [Nat.pow_one]
          exact Nat.le_trans hb (Nat.mul_le_mul_right _ (by omega))
        exact he
      | succ e =>
        have hk : N/m≤m := by omega
        have hb := shallow_bound f N m p q hmpos hN hk H
        have hb' : (p^3)^2*(N*mass (sq f) 0 N)≤(8*q^3)^2*(mass f 0 N)^2 := by
          calc
            (p^3)^2*(N*mass (sq f) 0 N) = p^6*N*mass (sq f) 0 N := by
              simp only [Nat.pow_succ,Nat.pow_zero,Nat.one_mul]; ac_rfl
            _ ≤ 64*q^6*(mass f 0 N)^2 := hb
            _ = (8*q^3)^2*(mass f 0 N)^2 := by
              simp only [Nat.pow_succ,Nat.pow_zero,Nat.one_mul,show 64=8*8 by decide]; ac_rfl
        have he := amplify (8*q^3) (p^3) (N*mass (sq f) 0 N) ((mass f 0 N)^2) 2 e hab hb'
        have hd' : e+1+1=2+e := by omega
        simpa only [hd',Nat.mul_assoc] using he


/-- The arithmetic-mean/geometric-mean inequality, without real numbers. -/
theorem amgm4 (a b : Nat) : 4*a*b≤(a+b)^2 := by
  rcases Nat.le_total a b with h|h
  · obtain ⟨c,rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [Nat.pow_two,Nat.mul_add,Nat.add_mul]
    grind
  · obtain ⟨c,rfl⟩ := Nat.exists_eq_add_of_le h
    simp only [Nat.pow_two,Nat.mul_add,Nat.add_mul]
    grind

/-- The inductive two-term Cauchy-Schwarz inequality. -/
theorem cauchy_combine (x y a b c d : Nat) (hx : x^2≤a*b) (hy : y^2≤c*d) :
    (x+y)^2≤(a+c)*(b+d) := by
  have hxy : 2*x*y≤a*d+c*b := by
    apply (Nat.pow_le_pow_iff_left (by decide : 2≠0)).mp
    calc
      (2*x*y)^2 = 4*(x^2*y^2) := by simp only [Nat.pow_two,show 4=2*2 by decide]; ac_rfl
      _ ≤ 4*((a*b)*(c*d)) := Nat.mul_le_mul_left _ (Nat.mul_le_mul hx hy)
      _ = 4*(a*d)*(c*b) := by ac_rfl
      _ ≤ (a*d+c*b)^2 := amgm4 (a*d) (c*b)
  calc
    (x+y)^2 = x^2+2*x*y+y^2 := by
      simp only [Nat.pow_two,Nat.mul_add,Nat.add_mul]; grind
    _ ≤ a*b+(a*d+c*b)+c*d := Nat.add_le_add (Nat.add_le_add hx hxy) hy
    _ = (a+c)*(b+d) := by simp only [Nat.mul_add,Nat.add_mul]; ac_rfl

theorem mass_cauchy (f g : Nat → Nat) (h n : Nat) :
    (mass (fun i => f i*g i) h n)^2≤mass (sq f) h n*mass (sq g) h n := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp only [mass_succ]
    apply cauchy_combine _ _ _ _ _ _ ih
    simp only [sq,Nat.mul_pow]
    exact Nat.le_refl _

/-- Upper bound on squared Hellinger affinity for a sparse sequence. -/
theorem sparse_affinity_upper (f : Nat → Nat) (N u v : Nat) (hn : 0<N)
    (H : Sparse (sq f) N u v) : v*(mass f 0 N)^2≤4*u*N*mass (sq f) 0 N := by
  let S := mass (sq f) 0 N
  let e := fun i => if u*S≤v*N*sq f i then 1 else 0
  let z := fun i => e i*f i
  let w := fun i => if u*S≤v*N*sq f i then 0 else f i
  have he : sq e=e := by
    funext i
    unfold sq e
    split <;> simp
  have hcount : v*mass e 0 N≤u*N := H
  have hz : (mass z 0 N)^2≤mass e 0 N*S := by
    simpa only [z,he,S] using mass_cauchy e f 0 N
  have hZ : v*(mass z 0 N)^2≤u*N*S := calc
    v*(mass z 0 N)^2 ≤ v*(mass e 0 N*S) := Nat.mul_le_mul_left _ hz
    _ = (v*mass e 0 N)*S := by ac_rfl
    _ ≤ u*N*S := Nat.mul_le_mul_right _ hcount
  have hw : ∀ i, 0≤i → i<0+N → (v*N)*(w i)^2≤(u*S)*(1:Nat)^2 := by
    intro i _ _
    unfold w
    split
    · simp
    · rename_i h
      simp only [Nat.one_pow,Nat.mul_one]
      exact Nat.le_of_lt (Nat.lt_of_not_ge h)
  have hsum := scale_sum (u*S) (v*N) (fun _ => 1) w 0 N hw
  rw [mass_const,Nat.mul_one] at hsum
  have hW : v*(mass w 0 N)^2≤u*N*S := by
    apply Nat.le_of_mul_le_mul_right _ hn
    calc
      (v*(mass w 0 N)^2)*N = (v*N)*(mass w 0 N)^2 := by ac_rfl
      _ ≤ (u*S)*N^2 := hsum
      _ = (u*N*S)*N := by simp only [Nat.pow_two]; ac_rfl
  have hsumfun : (fun i => z i+w i)=f := by
    funext i
    unfold z e w
    split <;> simp
  have heq : mass z 0 N+mass w 0 N=mass f 0 N := by rw [← mass_linear,hsumfun]
  have h := scale_add (u*N*S) v (mass z 0 N) 1 (mass w 0 N) 1
    (by simpa using hZ) (by simpa using hW)
  rw [heq] at h
  calc
    v*(mass f 0 N)^2 ≤ u*N*S*(1+1)^2 := h
    _ = 4*u*N*S := by change u*N*S*4=4*u*N*S; ac_rfl

/-- Exact, source-level length obstruction for all positive square weights and
    arbitrary positive rational sparsity parameters. The analytic rational-density
    bridge extends the inequality to all positive real weights and thresholds.
    No strong comparability hypothesis is present. -/
theorem actual_weak_length_lower (f : Nat → Nat) (N m p q u v d : Nat)
    (hm : 2≤m) (hp : 0<p) (hpq : p<q) (hu : 0<u) (hv : 0<v)
    (hn : m≤N) (hd : N≤m^d) (hpos : ∀ i, i<N → 0<f i)
    (Havoid : Avoid (sq f) N m p q) (Hsparse : Sparse (sq f) N u v) :
    v*(p^3)^d≤4*u*(8*q^3)^d := by
  have hN : 0<N := by omega
  let S := mass (sq f) 0 N
  let U := mass f 0 N
  have hS : 0<S := by
    have hb : 0<mass (sq f) 0 1 := by
      simp only [mass_succ,mass_zero,Nat.zero_add,sq]
      exact Nat.pow_pos (hpos 0 hN)
    exact Nat.lt_of_lt_of_le hb (mass_subset (sq f) 0 N 0 1 (by omega) (by omega))
  have hl := affinity_lower m p q hm (Nat.le_of_lt hpq) d N f hn hd Havoid
  have hupp := sparse_affinity_upper f N u v hN Hsparse
  apply Nat.le_of_mul_le_mul_right _ (Nat.mul_pos hN hS)
  calc
    (v*(p^3)^d)*(N*S) = v*((p^3)^d*N*S) := by ac_rfl
    _ ≤ v*((8*q^3)^d*U^2) := Nat.mul_le_mul_left _ hl
    _ = (8*q^3)^d*(v*U^2) := by ac_rfl
    _ ≤ (8*q^3)^d*(4*u*N*S) := Nat.mul_le_mul_left _ hupp
    _ = (4*u*(8*q^3)^d)*(N*S) := by ac_rfl

#print axioms floor_cover
#print axioms two_scale_bound
#print axioms affinity_lower
#print axioms sparse_affinity_upper
#print axioms actual_weak_length_lower
end WeakGrouping25
