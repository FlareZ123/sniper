import Std

namespace TernaryObstruction

/-- Sum over the half-open interval [h,h+k). -/
def mass (f : Nat → Nat) (h : Nat) : Nat → Nat
  | 0 => 0
  | k+1 => mass f h k + f (h+k)

@[simp] theorem mass_zero (f : Nat → Nat) (h : Nat) : mass f h 0 = 0 := rfl
@[simp] theorem mass_succ (f : Nat → Nat) (h k : Nat) :
    mass f h (k+1) = mass f h k + f (h+k) := rfl

/-- Additivity for adjacent intervals. -/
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

theorem mass_congr (f g : Nat → Nat) (h k : Nat)
    (H : ∀ i, h ≤ i → i < h+k → f i = g i) : mass f h k = mass g h k := by
  apply Nat.le_antisymm
  · exact mass_mono f g h k (fun i h1 h2 => Nat.le_of_eq (H i h1 h2))
  · exact mass_mono g f h k (fun i h1 h2 => Nat.le_of_eq (H i h1 h2).symm)

theorem mass_const (c h k : Nat) : mass (fun _ => c) h k = k*c := by
  induction k with
  | zero => simp
  | succ k ih => simp [ih, Nat.add_mul]

theorem mass_mul (c : Nat) (f : Nat → Nat) (h k : Nat) :
    mass (fun i => c*f i) h k = c*mass f h k := by
  induction k with
  | zero => simp
  | succ k ih => simp [ih, Nat.mul_add]

theorem mass_subset (f : Nat → Nat) (x l y k : Nat)
    (H1 : x ≤ y) (H2 : y+k ≤ x+l) : mass f y k ≤ mass f x l := by
  have e : y = x + (y-x) := by omega
  have el : l = (y-x)+k+(x+l-(y+k)) := by omega
  have E : mass f x l = mass f x (y-x) + mass f y k + mass f (y+k) (x+l-(y+k)) := by
    calc
      mass f x l = mass f x ((y-x)+k+(x+l-(y+k))) := congrArg (mass f x) el
      _ = _ := by rw [mass_add, mass_add, ← Nat.add_assoc, ← e]
  omega

/-- A fixed grid can be summed in either cells or individual entries. -/
theorem mass_grid (f : Nat → Nat) (L u r : Nat) :
    mass f (u*L) (r*L) = mass (fun v => mass f (v*L) L) u r := by
  induction r with
  | zero => simp
  | succ r ih => simp [Nat.add_mul, mass_add, ih]

/-- A ternary digit product with endpoint weights a, middle weight b. -/
def prodWeight (a b : Nat) : Nat → Nat → Nat
  | 0, _ => 1
  | d+1, i => (if i%3=1 then b else a) * prodWeight a b d (i/3)

@[simp] theorem prod_zero (a b i : Nat) : prodWeight a b 0 i = 1 := rfl

theorem prod_pos (a b d i : Nat) (ha : 0<a) (hb : 0<b) : 0 < prodWeight a b d i := by
  induction d generalizing i with
  | zero => simp
  | succ d ih =>
    unfold prodWeight
    apply Nat.mul_pos
    · split <;> assumption
    · exact ih (i/3)

theorem prod_triple0 (a b d u : Nat) :
    prodWeight a b (d+1) (3*u) = a*prodWeight a b d u := by
  have h1 : (3*u)%3 = 0 := by omega
  have h2 : (3*u)/3 = u := by omega
  simp [prodWeight, h1, h2]

theorem prod_triple1 (a b d u : Nat) :
    prodWeight a b (d+1) (3*u+1) = b*prodWeight a b d u := by
  have h1 : (3*u+1)%3 = 1 := by omega
  have h2 : (3*u+1)/3 = u := by omega
  simp [prodWeight, h1, h2]

theorem prod_triple2 (a b d u : Nat) :
    prodWeight a b (d+1) (3*u+2) = a*prodWeight a b d u := by
  have h1 : (3*u+2)%3 = 2 := by omega
  have h2 : (3*u+2)/3 = u := by omega
  simp [prodWeight, h1, h2]

theorem mass_triple (a b d u : Nat) :
    mass (prodWeight a b (d+1)) (u*3) 3 = (2*a+b)*prodWeight a b d u := by
  simp only [mass, Nat.zero_add, Nat.add_zero]
  rw [show u*3 = 3*u by ac_rfl]
  rw [prod_triple0, prod_triple1, prod_triple2]
  grind

/-- Exact cell mass, valid even in the periodic extension. -/
theorem aligned_mass (a b r s u : Nat) :
    mass (prodWeight a b (r+s)) (u*3^r) (3^r) = (2*a+b)^r*prodWeight a b s u := by
  induction r with
  | zero => simp [mass]
  | succ r ih =>
    rw [show r+1+s = (r+s)+1 by omega, Nat.pow_succ]
    rw [show u*(3^r*3) = (u*3^r)*3 by ac_rfl]
    rw [mass_grid]
    rw [mass_congr _ (fun v => (2*a+b)*prodWeight a b (r+s) v) _ _ (by
      intro i _ _; exact mass_triple a b (r+s) i)]
    rw [mass_mul, ih, Nat.pow_succ]
    ac_rfl

theorem total_mass (a b d : Nat) :
    mass (prodWeight a b d) 0 (3^d) = (2*a+b)^d := by
  simpa using aligned_mass a b d 0 0

theorem root_square (A B d i : Nat) :
    prodWeight (A^2) (B^2) d i = (prodWeight A B d i)^2 := by
  induction d generalizing i with
  | zero => simp
  | succ d ih =>
    simp only [prodWeight, ih]
    split <;> simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul] <;> ac_rfl

/-- Adjacent products differ by a factor at most b/a, including carries. -/
theorem adjacent (a b d i : Nat) (H : a≤b) :
    a*prodWeight a b d (i+1) ≤ b*prodWeight a b d i ∧
    a*prodWeight a b d i ≤ b*prodWeight a b d (i+1) := by
  induction d generalizing i with
  | zero => simpa using H
  | succ d ih =>
    rcases (show i%3=0 ∨ i%3=1 ∨ i%3=2 by omega) with h|h|h
    · have h1 : (i+1)%3=1 := by omega
      have hd : (i+1)/3=i/3 := by omega
      simp [prodWeight, h1, h, hd]
      constructor
      · exact Nat.le_of_eq (by ac_rfl)
      · rw [← Nat.mul_assoc, ← Nat.mul_assoc]
        exact Nat.mul_le_mul_right _ (Nat.mul_le_mul H H)
    · have h1 : (i+1)%3=2 := by omega
      have hd : (i+1)/3=i/3 := by omega
      simp [prodWeight, h1, h, hd]
      constructor
      · rw [← Nat.mul_assoc, ← Nat.mul_assoc]
        exact Nat.mul_le_mul_right _ (Nat.mul_le_mul H H)
      · exact Nat.le_of_eq (by ac_rfl)
    · have h1 : (i+1)%3=0 := by omega
      have hd : (i+1)/3=i/3+1 := by omega
      simp [prodWeight, h1, h, hd]
      have H' := ih (i/3)
      constructor
      · simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using Nat.mul_le_mul_left a H'.1
      · simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using Nat.mul_le_mul_left a H'.2

/-- The factor bound along any finite chain of neighbors. -/
theorem chain_compare (a b d i j : Nat) (H : a≤b) :
    a^j*prodWeight a b d (i+j) ≤ b^j*prodWeight a b d i ∧
    a^j*prodWeight a b d i ≤ b^j*prodWeight a b d (i+j) := by
  induction j with
  | zero => simp
  | succ j ih =>
    have hb := adjacent a b d (i+j) H
    constructor
    · calc
        a^(j+1)*prodWeight a b d (i+(j+1)) = a^j*(a*prodWeight a b d (i+j+1)) := by rw [Nat.pow_succ, Nat.add_assoc]; ac_rfl
        _ ≤ a^j*(b*prodWeight a b d (i+j)) := Nat.mul_le_mul_left _ hb.1
        _ = b*(a^j*prodWeight a b d (i+j)) := by ac_rfl
        _ ≤ b*(b^j*prodWeight a b d i) := Nat.mul_le_mul_left _ ih.1
        _ = b^(j+1)*prodWeight a b d i := by rw [Nat.pow_succ]; ac_rfl
    · calc
        a^(j+1)*prodWeight a b d i = a*(a^j*prodWeight a b d i) := by rw [Nat.pow_succ]; ac_rfl
        _ ≤ a*(b^j*prodWeight a b d (i+j)) := Nat.mul_le_mul_left _ ih.2
        _ = b^j*(a*prodWeight a b d (i+j)) := by ac_rfl
        _ ≤ b^j*(b*prodWeight a b d (i+j+1)) := Nat.mul_le_mul_left _ hb.2
        _ = b^(j+1)*prodWeight a b d (i+(j+1)) := by rw [Nat.pow_succ, Nat.add_assoc]; ac_rfl

/-- Increasing the exponent preserves a comparison when a<=b. -/
theorem lift_compare (a b x y j E : Nat) (hab : a≤b) (hj : j≤E)
    (H : a^j*x ≤ b^j*y) : a^E*x ≤ b^E*y := by
  calc
    a^E*x = a^(E-j)*(a^j*x) := by rw [← Nat.mul_assoc, ← Nat.pow_add, Nat.sub_add_cancel hj]
    _ ≤ b^(E-j)*(b^j*y) := Nat.mul_le_mul (Nat.pow_le_pow_left hab _) H
    _ = b^E*y := by rw [← Nat.mul_assoc, ← Nat.pow_add, Nat.sub_add_cancel hj]

theorem pair_compare (a b d x y E : Nat) (hab : a≤b)
    (hx : x≤y+E) (hy : y≤x+E) : a^E*prodWeight a b d x ≤ b^E*prodWeight a b d y := by
  by_cases h : x≤y
  · have H := (chain_compare a b d x (y-x) hab).2
    rw [show x+(y-x)=y by omega] at H
    exact lift_compare a b _ _ (y-x) E hab (by omega) H
  · have H := (chain_compare a b d y (x-y) hab).1
    rw [show y+(x-y)=x by omega] at H
    exact lift_compare a b _ _ (x-y) E hab (by omega) H

theorem cell_compare (a b r s x y E : Nat) (hab : a≤b)
    (hx : x≤y+E) (hy : y≤x+E) :
    a^E*mass (prodWeight a b (r+s)) (x*3^r) (3^r) ≤
      b^E*mass (prodWeight a b (r+s)) (y*3^r) (3^r) := by
  rw [aligned_mass, aligned_mass]
  simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using
    Nat.mul_le_mul_left ((2*a+b)^r) (pair_compare a b s x y E hab hx hy)

/-- Pairwise cross-comparison of two intervals implies their average comparison. -/
theorem mass_pair (f : Nat → Nat) (u U v V a b : Nat)
    (H : ∀ i, u≤i → i<u+U → ∀ j, v≤j → j<v+V → a*f i≤b*f j) :
    V*a*mass f u U ≤ U*b*mass f v V := by
  have H1 : ∀ i, u≤i → i<u+U → V*(a*f i) ≤ b*mass f v V := by
    intro i hi hj
    have H2 := mass_mono (fun _ => a*f i) (fun j => b*f j) v V (H i hi hj)
    rw [mass_const, mass_mul] at H2
    exact H2
  have H3 := mass_mono (fun i => (V*a)*f i) (fun _ => b*mass f v V) u U (by
    intro i hi hj
    simpa only [Nat.mul_assoc] using H1 i hi hj)
  rw [mass_mul, mass_const] at H3
  simpa only [Nat.mul_assoc] using H3

/-- A half-open interval of length k with floor(k/L)=N contains at least N-1
    complete cells and is covered by N+2 complete cells, independent of offset. -/
theorem grid_envelopes (f : Nat → Nat) (L x k N : Nat) (hL : 0<L) (hN : 1≤N)
    (hk1 : N*L≤k) (hk2 : k<(N+1)*L) :
    mass f ((x/L+1)*L) ((N-1)*L) ≤ mass f x k ∧
    mass f x k ≤ mass f ((x/L)*L) ((N+2)*L) := by
  have hdiv : (x/L)*L + x%L = x := by simpa [Nat.mul_comm] using Nat.div_add_mod x L
  have hmod := Nat.mod_lt x hL
  have hNL : L≤N*L := by simpa using Nat.mul_le_mul_right L hN
  constructor
  · apply mass_subset
    · rw [Nat.add_mul, Nat.one_mul]; omega
    · rw [Nat.add_mul, Nat.one_mul, Nat.mul_sub_right_distrib, Nat.one_mul]; omega
  · apply mass_subset
    · omega
    · rw [Nat.add_mul] at hk2
      rw [Nat.add_mul]
      simp only [Nat.one_mul] at hk2
      omega

/-- All grid-cell indices used for a block in a grouping lie in a bounded
    window of cell indices, uniformly over h and L. -/
theorem grid_index_bounds (h L k N m j u : Nat) (hL : 0<L)
    (hk : k<(N+1)*L) (hj : j<m)
    (hu1 : (h+j*k)/L≤u) (hu2 : u<(h+j*k)/L+N+2) :
    h/L≤u ∧ u≤h/L+m*(N+1) := by
  have hq : h/L≤(h+j*k)/L := by
    apply (Nat.le_div_iff_mul_le hL).2
    exact Nat.le_trans (Nat.div_mul_le_self h L) (Nat.le_add_right _ _)
  have hdiv : (h/L)*L + h%L = h := by simpa [Nat.mul_comm] using Nat.div_add_mod h L
  have hmod := Nat.mod_lt h hL
  have hmul := Nat.mul_le_mul_left j (Nat.le_of_lt hk)
  have qbound : (h+j*k)/L < h/L+j*(N+1)+1 := by
    apply (Nat.div_lt_iff_lt_mul hL).2
    rw [Nat.add_mul, Nat.one_mul, Nat.add_mul]
    rw [← Nat.mul_assoc] at hmul
    omega
  have hjm : (j+1)*(N+1)≤m*(N+1) := Nat.mul_le_mul_right _ (by omega)
  rw [Nat.add_mul, Nat.one_mul] at hjm
  exact ⟨by omega, by omega⟩

/-- Uniform block comparison for a large block at a chosen ternary scale. -/
theorem scaled_block_compare (a b r s h k N m i j E : Nat) (hab : a≤b)
    (hN : 1≤N) (hk1 : N*3^r≤k) (hk2 : k<(N+1)*3^r)
    (hi : i<m) (hj : j<m) (hE : m*(N+1)≤E) :
    (N-1)*a^E*mass (prodWeight a b (r+s)) (h+i*k) k ≤
      (N+2)*b^E*mass (prodWeight a b (r+s)) (h+j*k) k := by
  let L := 3^r
  let f := prodWeight a b (r+s)
  let W := fun u => mass f (u*L) L
  let x := h+i*k
  let y := h+j*k
  have hL : 0<L := by exact Nat.pow_pos (by decide)
  have Hx := grid_envelopes f L x k N hL hN hk1 hk2
  have Hy := grid_envelopes f L y k N hL hN hk1 hk2
  have Hp : ∀ u, x/L≤u → u<x/L+(N+2) →
      ∀ v, y/L+1≤v → v<y/L+1+(N-1) → a^E*W u≤b^E*W v := by
    intro u hu1 hu2 v hv1 hv2
    change (h+i*k)/L≤u at hu1
    change u<(h+i*k)/L+(N+2) at hu2
    change (h+j*k)/L+1≤v at hv1
    change v<(h+j*k)/L+1+(N-1) at hv2
    have U := grid_index_bounds h L k N m i u hL hk2 hi hu1 (by omega)
    have V := grid_index_bounds h L k N m j v hL hk2 hj (by omega) (by omega)
    exact cell_compare a b r s u v E hab (by omega) (by omega)
  have Hcross := mass_pair W (x/L) (N+2) (y/L+1) (N-1) (a^E) (b^E) Hp
  -- Hx and Hy are conjunctions; use the relevant half at each endpoint.
  have Hxo : mass f x k≤mass W (x/L) (N+2) := by
    rw [← mass_grid f L (x/L) (N+2)]
    exact Hx.2
  have Hyi : mass W (y/L+1) (N-1)≤mass f y k := by
    rw [← mass_grid f L (y/L+1) (N-1)]
    exact Hy.1
  exact Nat.le_trans (Nat.mul_le_mul_left _ Hxo) (Nat.le_trans Hcross (Nat.mul_le_mul_left _ Hyi))

/-- The selected ternary scale has k/L between K and 3K. -/
theorem choose_scale (K k : Nat) (hK : 0<K) (hk : K≤k) :
    ∃ r : Nat, K*3^r≤k ∧ k<K*3^(r+1) := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    by_cases h : k<3*K
    · refine ⟨0, ?_, ?_⟩
      · simpa using hk
      · simp; omega
    · have hq : K≤k/3 := by omega
      have hlt : k/3<k := by omega
      obtain ⟨r, hr1, hr2⟩ := ih (k/3) hlt hq
      refine ⟨r+1, ?_, ?_⟩
      · rw [Nat.pow_succ, ← Nat.mul_assoc]
        omega
      · rw [Nat.pow_succ, ← Nat.mul_assoc]
        omega

theorem small_block_compare (a b d h k m i j E : Nat) (hab : a≤b) (hk : 0<k)
    (hi : i<m) (hj : j<m) (hE : m*k≤E) :
    a^E*mass (prodWeight a b d) (h+i*k) k ≤
      b^E*mass (prodWeight a b d) (h+j*k) k := by
  have him : (i+1)*k≤m*k := Nat.mul_le_mul_right _ (by omega)
  have hjm : (j+1)*k≤m*k := Nat.mul_le_mul_right _ (by omega)
  rw [Nat.add_mul, Nat.one_mul] at him hjm
  have H := mass_pair (prodWeight a b d) (h+i*k) k (h+j*k) k (a^E) (b^E) (by
    intro u hu1 hu2 v hv1 hv2
    exact pair_compare a b d u v E hab (by omega) (by omega))
  rw [Nat.mul_assoc, Nat.mul_assoc] at H
  exact Nat.le_of_mul_le_mul_left H hk

theorem weaken_ratio (K N x y : Nat) (hK : 1<K) (hKN : K≤N)
    (H : (N-1)*x≤(N+2)*y) : (K-1)*x≤(K+2)*y := by
  have hcross : (K-1)*(N+2)≤(K+2)*(N-1) := by
    have e1 : N-1 = (K-1)+(N-K) := by omega
    have e2 : N+2 = (K+2)+(N-K) := by omega
    calc
      (K-1)*(N+2) = (K-1)*(K+2)+(K-1)*(N-K) := by rw [e2, Nat.mul_add]
      _ ≤ (K+2)*(K-1)+(K+2)*(N-K) := by
        rw [show (K-1)*(K+2)=(K+2)*(K-1) by ac_rfl]
        exact Nat.add_le_add_left (Nat.mul_le_mul_right _ (by omega)) _
      _ = (K+2)*(N-1) := by rw [e1, Nat.mul_add]
  have G : (N-1)*((K-1)*x)≤(N-1)*((K+2)*y) := calc
    (N-1)*((K-1)*x) = (K-1)*((N-1)*x) := by ac_rfl
    _ ≤ (K-1)*((N+2)*y) := Nat.mul_le_mul_left _ H
    _ = ((K-1)*(N+2))*y := by ac_rfl
    _ ≤ ((K+2)*(N-1))*y := Nat.mul_le_mul_right _ hcross
    _ = (N-1)*((K+2)*y) := by ac_rfl
  exact Nat.le_of_mul_le_mul_left G (by omega)

/-- Uniform comparison for every offset and width, with no alignment hypothesis.
    Only the width is bounded by the sequence length; the periodic extension
    makes the estimate valid even for blocks extending past that length. -/
theorem uniform_block_compare (a b d h k K m i j : Nat) (hab : a≤b)
    (hK : 1<K) (hk : 0<k) (hkD : k≤3^d) (hi : i<m) (hj : j<m) :
    (K-1)*a^(3*K*m+2)*mass (prodWeight a b d) (h+i*k) k ≤
      (K+2)*b^(3*K*m+2)*mass (prodWeight a b d) (h+j*k) k := by
  let E := 3*K*m+2
  change (K-1)*a^E*mass (prodWeight a b d) (h+i*k) k ≤
    (K+2)*b^E*mass (prodWeight a b d) (h+j*k) k
  rw [Nat.mul_assoc (K-1), Nat.mul_assoc (K+2)]
  by_cases hs : k<K
  · have hm := Nat.mul_le_mul_left m (Nat.le_of_lt hs)
    have he : m*K≤E := by
      change m*K≤3*K*m+2
      rw [show 3*K*m=3*(m*K) by ac_rfl]
      omega
    have H := small_block_compare a b d h k m i j E hab hk hi hj (Nat.le_trans hm he)
    exact Nat.le_trans (Nat.mul_le_mul_left (K-1) H)
      (Nat.mul_le_mul_right _ (show K-1≤K+2 by omega))
  · obtain ⟨r, hr1, hr2⟩ := choose_scale K k (by omega) (by omega)
    have hL : 0<3^r := Nat.pow_pos (by decide)
    have hrD : r≤d := by
      by_cases h : r≤d
      · exact h
      · have ht := Nat.pow_lt_pow_right (a:=3) (by decide) (show d<r by omega)
        have hl : 3^r≤K*3^r := by simpa using Nat.mul_le_mul_right (3^r) (show 1≤K by omega)
        omega
    let N := k/3^r
    have hKN : K≤N := (Nat.le_div_iff_mul_le hL).2 hr1
    have hNK : N<3*K := by
      apply (Nat.div_lt_iff_lt_mul hL).2
      rw [Nat.pow_succ] at hr2
      simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hr2
    have hn1 : N*3^r≤k := Nat.div_mul_le_self k (3^r)
    have hn2 : k<(N+1)*3^r := (Nat.div_lt_iff_lt_mul hL).1 (by change N<N+1; omega)
    have he : m*(N+1)≤E := by
      have ht := Nat.mul_le_mul_left m (show N+1≤3*K by omega)
      change m*(N+1)≤3*K*m+2
      rw [show 3*K*m=m*(3*K) by ac_rfl]
      omega
    have H := scaled_block_compare a b r (d-r) h k N m i j E hab (by omega) hn1 hn2 hi hj he
    rw [show r+(d-r)=d by omega, Nat.mul_assoc (N-1), Nat.mul_assoc (N+2)] at H
    exact weaken_ratio K N _ _ hK hKN H

/-- Integer reverse Bernoulli bound: (1+1/A)^s <= A/(A-s). -/
theorem power_upper (A s : Nat) (hs : s≤A) :
    (A+1)^s*(A-s) ≤ A^s*A := by
  induction s with
  | zero => simp
  | succ s ih =>
    have hsub : A-s = (A-(s+1))+1 := by omega
    have H : (A+1)*(A-(s+1)) ≤ A*(A-s) := by
      rw [hsub, Nat.mul_add, Nat.mul_one, Nat.add_mul, Nat.one_mul]
      omega
    calc
      (A+1)^(s+1)*(A-(s+1)) = (A+1)^s*((A+1)*(A-(s+1))) := by
        rw [Nat.pow_succ, Nat.mul_assoc]
      _ ≤ (A+1)^s*(A*(A-s)) := Nat.mul_le_mul_left _ H
      _ = A*((A+1)^s*(A-s)) := by ac_rfl
      _ ≤ A*(A^s*A) := Nat.mul_le_mul_left _ (ih (by omega))
      _ = A^(s+1)*A := by rw [Nat.pow_succ]; ac_rfl

/-- Explicit mild digit bias for any rational 0<p/q<1 and count m. -/
theorem choose_bias (p q m : Nat) (_hp : 0<p) (hpq : p<q) :
    ∃ K A : Nat, 1<K ∧ 0<A ∧
      p*(K+2)*((A+1)^2)^(3*K*m+2) < q*(K-1)*(A^2)^(3*K*m+2) := by
  let K := 3*q+2
  let E := 3*K*m+2
  let s := 2*E
  let X := p*(K+2)
  let Y := q*(K-1)
  have hK : 1<K := by omega
  have hXY : X<Y := by
    change p*(K+2)<q*(K-1)
    have H := Nat.mul_le_mul_right (K+2) (show p+1≤q by omega)
    rw [Nat.add_mul, Nat.one_mul] at H
    have h : q*(K+2)=q*(K-1)+3*q := by
      rw [show K+2=(K-1)+3 by omega, Nat.mul_add, Nat.mul_comm q 3]
    rw [h] at H
    have h' : K=3*q+2 := rfl
    omega
  let A := Y*s+1
  have hA : 0<A := by exact Nat.zero_lt_succ _
  have hsA : s<A := by
    have H : s≤Y*s := by simpa using Nat.mul_le_mul_right s (show 1≤Y by omega)
    change s<Y*s+1
    omega
  have Hcoef : X*A<Y*(A-s) := by
    have H := Nat.mul_le_mul_right A (show X+1≤Y by omega)
    rw [Nat.add_mul, Nat.one_mul] at H
    rw [Nat.mul_sub_left_distrib]
    have he : A=Y*s+1 := rfl
    omega
  have Hpow := power_upper A s (Nat.le_of_lt hsA)
  have hpos : 0<A^s := Nat.pow_pos hA
  have Hstrict : (A-s)*(X*(A+1)^s) < (A-s)*(Y*A^s) := calc
    (A-s)*(X*(A+1)^s) = X*((A+1)^s*(A-s)) := by ac_rfl
    _ ≤ X*(A^s*A) := Nat.mul_le_mul_left _ Hpow
    _ = (X*A)*A^s := by ac_rfl
    _ < (Y*(A-s))*A^s := Nat.mul_lt_mul_of_pos_right Hcoef hpos
    _ = (A-s)*(Y*A^s) := by ac_rfl
  have H := Nat.lt_of_mul_lt_mul_left Hstrict
  refine ⟨K,A,hK,hA,?_⟩
  change X*((A+1)^2)^E<Y*(A^2)^E
  rw [← Nat.pow_mul, ← Nat.pow_mul]
  exact H

theorem mass_pos (f : Nat → Nat) (h k : Nat) (hk : 0<k) (H : ∀ i, 0<f i) :
    0<mass f h k := by
  cases k with
  | zero => omega
  | succ k => rw [mass_succ]; have G := H (h+k); omega

/-- A positive integer digit product whose every block pair is strictly
    closer in mass than the prescribed rational ratio. -/
theorem strict_block_compare (p q m K A d h k i j : Nat)
    (hK : 1<K) (hA : 0<A)
    (Hcoef : p*(K+2)*((A+1)^2)^(3*K*m+2) < q*(K-1)*(A^2)^(3*K*m+2))
    (hk : 0<k) (hkD : k≤3^d) (hi : i<m) (hj : j<m) :
    p*mass (prodWeight (A^2) ((A+1)^2) d) (h+i*k) k <
      q*mass (prodWeight (A^2) ((A+1)^2) d) (h+j*k) k := by
  let a := A^2
  let b := (A+1)^2
  let f := prodWeight a b d
  let C := (K-1)*a^(3*K*m+2)
  let U := (K+2)*b^(3*K*m+2)
  let x := mass f (h+i*k) k
  let y := mass f (h+j*k) k
  have hab : a≤b := Nat.pow_le_pow_left (by omega) _
  have H : C*x≤U*y := uniform_block_compare a b d h k K m i j hab hK hk hkD hi hj
  have hcoef : p*U<q*C := by
    change p*((K+2)*b^(3*K*m+2))<q*((K-1)*a^(3*K*m+2))
    rw [← Nat.mul_assoc, ← Nat.mul_assoc]
    exact Hcoef
  have hy : 0<y := mass_pos f _ k hk (fun t => prod_pos a b d t (Nat.pow_pos hA) (Nat.pow_pos (by omega)))
  have H' : C*(p*x)<C*(q*y) := calc
    C*(p*x) = p*(C*x) := by ac_rfl
    _ ≤ p*(U*y) := Nat.mul_le_mul_left _ H
    _ = (p*U)*y := by ac_rfl
    _ < (q*C)*y := Nat.mul_lt_mul_of_pos_right hcoef hy
    _ = C*(q*y) := by ac_rfl
  exact Nat.lt_of_mul_lt_mul_left H'

/-- Integer Bernoulli growth: any strictly larger base eventually wins
    by every fixed multiplicative factor. -/
theorem growth_lower (u v t : Nat) (huv : u+1≤v) :
    (u+t)*u^t ≤ u*v^t := by
  induction t with
  | zero => simp
  | succ t ih =>
    have hcoef : (u+t+1)*u≤(u+t)*v := calc
      (u+t+1)*u = (u+t)*u+u := by rw [Nat.add_mul,Nat.one_mul]
      _ ≤ (u+t)*u+(u+t) := Nat.add_le_add_left (by omega) _
      _ = (u+t)*(u+1) := by rw [Nat.mul_add,Nat.mul_one]
      _ ≤ (u+t)*v := Nat.mul_le_mul_left _ huv
    calc
      (u+(t+1))*u^(t+1) = ((u+t+1)*u)*u^t := by rw [Nat.pow_succ, Nat.add_assoc]; ac_rfl
      _ ≤ ((u+t)*v)*u^t := Nat.mul_le_mul_right _ hcoef
      _ = v*((u+t)*u^t) := by ac_rfl
      _ ≤ v*(u*v^t) := Nat.mul_le_mul_left _ ih
      _ = u*v^(t+1) := by rw [Nat.pow_succ]; ac_rfl

theorem depth_ge (D : Nat) : D≤3^D := by
  induction D with
  | zero => simp
  | succ D ih =>
    rw [Nat.pow_succ]
    have hp : 0<3^D := Nat.pow_pos (by decide)
    omega

/-- With the two adjacent integer roots, squared root-mass has a strict
    exponential advantage over the squared first-moment. -/
theorem choose_depth (A d L : Nat) (hA : 0<A) (_hd : 0<d) :
    ∃ D : Nat, L≤3^D ∧
      d^3*((2*A+(A+1))^D)^2 ≤ 3^D*(2*A^2+(A+1)^2)^D := by
  let B := A+1
  let u := (2*A+B)^2
  let v := 3*(2*A^2+B^2)
  have hu : 0<u := Nat.pow_pos (by omega)
  have huv : u+1≤v := by
    have H : 3*(2*A^2+(A+1)^2)=(2*A+(A+1))^2+2 := by grind
    change (2*A+(A+1))^2+1≤3*(2*A^2+(A+1)^2)
    omega
  let D := d^3*u+L
  have H1 := growth_lower u v D huv
  have H2 : (d^3*u)*u^D≤u*v^D := Nat.le_trans
    (Nat.mul_le_mul_right _ (show d^3*u≤u+D by change d^3*u≤u+(d^3*u+L); omega)) H1
  have H3 : d^3*u^D≤v^D := by
    apply Nat.le_of_mul_le_mul_left _ hu
    simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using H2
  refine ⟨D,Nat.le_trans (show L≤D by change L≤d^3*u+L; omega) (depth_ge D),?_⟩
  have hU : u^D=((2*A+B)^D)^2 := by
    dsimp [u]
    rw [← Nat.pow_mul, ← Nat.pow_mul, Nat.mul_comm 2 D]
  have hV : v^D=3^D*(2*A^2+B^2)^D := by
    dsimp [v]
    exact Nat.mul_pow _ _ _
  rw [hU,hV] at H3
  exact H3

/-- Heavy count at threshold p/q times the mean, encoded without division. -/
def heavyCount (f : Nat → Nat) (n p q : Nat) : Nat :=
  mass (fun i => if p*mass f 0 n ≤ q*n*f i then 1 else 0) 0 n

/-- The positive rational p/q sparsity condition: heavy count <= (p/q)*n. -/
def Sparse (f : Nat → Nat) (n p q : Nat) : Prop :=
  q*heavyCount f n p q ≤ p*n

/-- The root-product first moment proves the desired global sparsity using
    only integer inequalities and the exact moment gap. -/
theorem sparse_of_gap (A B D d : Nat) (hA : 0<A) (hB : 0<B) (hd : 0<d)
    (Hgap : d^3*((2*A+B)^D)^2 ≤ 3^D*(2*A^2+B^2)^D) :
    Sparse (prodWeight (A^2) (B^2) D) (3^D) 1 d := by
  let n := 3^D
  let f := prodWeight (A^2) (B^2) D
  let r := prodWeight A B D
  let T := mass f 0 n
  let U := mass r 0 n
  have hT : T=(2*A^2+B^2)^D := total_mass (A^2) (B^2) D
  have hU : U=(2*A+B)^D := total_mass A B D
  have Hgap' : d^3*U^2≤n*T := by rw [hU,hT]; exact Hgap
  let g := fun i => if T≤d*n*f i then 1 else 0
  have H : ∀ i, 0≤i → i<0+n → (d*U)*g i≤n*r i := by
    intro i _ _
    by_cases hi : T≤d*n*f i
    · simp only [g, hi, ite_true, Nat.mul_one]
      have Hroot : f i=(r i)^2 := root_square A B D i
      have Hmul := Nat.mul_le_mul_left n hi
      have Hsq : d*(d*U)^2≤d*(n*r i)^2 := calc
        d*(d*U)^2 = d^3*U^2 := by grind
        _ ≤ n*T := Hgap'
        _ ≤ n*(d*n*f i) := Hmul
        _ = d*(n*r i)^2 := by rw [Hroot]; grind
      exact (Nat.pow_le_pow_iff_left (n:=2) (by decide)).1 (Nat.le_of_mul_le_mul_left Hsq hd)
    · simp [g,hi]
  have Hsum := mass_mono (fun i => (d*U)*g i) (fun i => n*r i) 0 n H
  rw [mass_mul,mass_mul] at Hsum
  change (d*U)*mass g 0 n≤n*U at Hsum
  have H' : U*(d*mass g 0 n)≤U*n := by
    simpa only [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using Hsum
  have hUp : 0<U := mass_pos r 0 n (Nat.pow_pos (by decide)) (fun i => prod_pos A B D i hA hB)
  have H'' := Nat.le_of_mul_le_mul_left H' hUp
  unfold Sparse heavyCount
  simp only [Nat.one_mul]
  exact H''

theorem mass_strict_mono (f g : Nat → Nat) (h k : Nat) (hk : 0<k)
    (H : ∀ i, h≤i → i<h+k → f i<g i) : mass f h k<mass g h k := by
  cases k with
  | zero => omega
  | succ k =>
    rw [mass_succ,mass_succ]
    have hp := mass_mono f g h k (fun i h1 h2 => Nat.le_of_lt (H i h1 (by omega)))
    have hl := H (h+k) (by omega) (by omega)
    omega

/-- If every pair of grouped terms is within the target factor, all terms
    are heavy relative to their own grouped mean, so sparsity fails. -/
theorem not_sparse_of_pair (f : Nat → Nat) (n p q : Nat) (hn : 0<n) (hpq : p<q)
    (H : ∀ i, i<n → ∀ j, j<n → p*f i<q*f j) : ¬Sparse f n p q := by
  have Hheavy : ∀ j, j<n → p*mass f 0 n≤q*n*f j := by
    intro j hj
    have Hsum := mass_strict_mono (fun i => p*f i) (fun _ => q*f j) 0 n hn (by
      intro i _ hi; exact H i (by omega) j hj)
    rw [mass_mul,mass_const] at Hsum
    exact Nat.le_of_lt (by simpa only [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using Hsum)
  have hc : heavyCount f n p q=n := by
    unfold heavyCount
    rw [mass_congr _ (fun _ => 1) 0 n (by
      intro i _ hi
      simp [Hheavy i (by omega)]), mass_const, Nat.mul_one]
  unfold Sparse
  rw [hc]
  exact Nat.not_le_of_lt (Nat.mul_lt_mul_of_pos_right hpq hn)

/-- Full rational counterexample theorem. For every target 0<p/q<1,
    grouping bound m, reciprocal input sparsity 1/d, and minimum length L,
    a positive integer sequence exists which is sparse at 1/d, but whose
    every consecutive equal-width grouping into at most m terms has all
    pairs strictly within the factor q/p and is not p/q-sparse. -/
theorem rational_counterexample (p q m d L : Nat)
    (hp : 0<p) (hpq : p<q) (_hm : 0<m) (hd : 0<d) :
    ∃ (n : Nat) (f : Nat → Nat),
      m≤n ∧ L≤n ∧ (∀ i, i<n → 0<f i) ∧ Sparse f n 1 d ∧
      ∀ mp h k, 0<mp → mp≤m → 0<k → h+mp*k≤n →
        (∀ i, i<mp → ∀ j, j<mp → p*mass f (h+i*k) k < q*mass f (h+j*k) k) ∧
        ¬Sparse (fun j => mass f (h+j*k) k) mp p q := by
  obtain ⟨K,A,hK,hA,Hcoef⟩ := choose_bias p q m hp hpq
  obtain ⟨D,hD,Hgap⟩ := choose_depth A d (max m L) hA hd
  let f := prodWeight (A^2) ((A+1)^2) D
  have hmD : m≤3^D := Nat.le_trans (Nat.le_max_left _ _) hD
  have hLD : L≤3^D := Nat.le_trans (Nat.le_max_right _ _) hD
  refine ⟨3^D,f,hmD,hLD,?_,?_,?_⟩
  · intro i _
    exact prod_pos _ _ D i (Nat.pow_pos hA) (Nat.pow_pos (by omega))
  · exact sparse_of_gap A (A+1) D d hA (by omega) hd Hgap
  · intro mp h k hmp hmpm hk hbound
    have hkD : k≤3^D := by
      have H : k≤mp*k := by simpa using Nat.mul_le_mul_right k (show 1≤mp by omega)
      omega
    have Hpair : ∀ i, i<mp → ∀ j, j<mp →
        p*mass f (h+i*k) k<q*mass f (h+j*k) k := by
      intro i hi j hj
      exact strict_block_compare p q m K A D h k i j hK hA Hcoef hk hkD (by omega) (by omega)
    exact ⟨Hpair,not_sparse_of_pair (fun j => mass f (h+j*k) k) mp p q hmp hpq Hpair⟩

#print axioms rational_counterexample
#print axioms uniform_block_compare
#print axioms sparse_of_gap

end TernaryObstruction
