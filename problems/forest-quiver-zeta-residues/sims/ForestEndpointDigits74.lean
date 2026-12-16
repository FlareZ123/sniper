import Std

namespace ForestEndpointDigits74

-- A ternary positive coefficient bounded by four can never create carry two
-- from an incoming carry bounded by one.
theorem ternary_carry_bound (c incoming outgoing : Nat)
    (hc : c <= 4) (hi : incoming <= 1)
    (he : c + incoming = 3 * outgoing) : outgoing <= 1 := by omega

theorem ternary_top_obstruction (incoming outgoing : Nat)
    (hi : incoming <= 1) (he : 1 + incoming = 3 * outgoing) : False := by omega

-- The binary signed coefficient carry state is just 0 or -1.  An event
-- emits a digit iff its incoming state is 0; a non-event emits iff -1.
theorem signed_binary_state (a c : Int)
    (ha : a = -1 ∨ a = 0 ∨ a = 1) (hc : c = -1 ∨ c = 0) :
    let b := (a+c) % 2
    let k := (a+c-b) / 2
    (b = 0 ∨ b = 1) ∧ (k = -1 ∨ k = 0) ∧
    (a = -1 → k = -1) ∧ (a = 1 → k = 0) ∧ (a = 0 → k = c) ∧
    (a ≠ 0 → (b = 1 ↔ c = 0)) ∧ (a = 0 → (b = 1 ↔ c = -1)) := by
  rcases ha with h | h | h <;> rcases hc with h' | h' <;> simp [h,h'] <;> decide

-- In the overlapping progression case a+b=n.  Interior shifts cannot
-- agree with a raw event, or with each other after reducing mod n.
theorem cross_phase_interval (n a b j k : Int)
    (hs : a+b=n) (hj : 1 <= j ∧ j < a) (hk : 1 <= k ∧ k < b) :
    -n < j-k-a ∧ j-k-a < 0 := by omega

theorem distinct_phase_mod (n a b j k : Int)
    (hn : 0 < n) (hs : a+b=n) (hj : 1 <= j ∧ j < a)
    (hk : 1 <= k ∧ k < b) : (j-k-a) % n ≠ 0 := by
  have h := cross_phase_interval n a b j k hs hj hk
  intro hzero
  have hpos : 0 < j-k-a+n := by omega
  have hlt : j-k-a+n < n := by omega
  have hmod := Int.emod_eq_of_lt (by omega : 0 <= j-k-a+n) hlt
  rw [Int.add_emod, hzero, Int.emod_self] at hmod
  simp at hmod
  omega

theorem interior_phase_not_endpoint (n a j : Nat)
    (ha : a <= n) (hj : 0 < j) (hja : j < a) :
    j % n ≠ 0 ∧ j % n ≠ a % n := by
  have hjn : j < n := by omega
  rw [Nat.mod_eq_of_lt hjn]
  by_cases h : a < n
  · rw [Nat.mod_eq_of_lt h]; omega
  · have h' : a = n := by omega
    rw [h', Nat.mod_self]; omega

-- A gap longer than w+g inside the two same-parity raw event pairs
-- must contain BOTH missing raw events.
theorem bad_gap_contains_both (w g z a b : Nat)
    (hg : 0 < g) (hgw : g < w) (ha : z+g <= a)
    (hb : b <= z+2*w) (hgap : a+w+g < b) :
    a < z+w ∧ z+w+g < b := by omega

-- The earlier negative-time events in a steady state cannot generate a
-- spurious digit inside a long gap once both prior events have occurred.
theorem no_negative_origin (w g d alpha beta H K N z : Int)
    (hw : 0 < w) (hg : 0 < g) (hd : 0 < d)
    (hAlpha : alpha = g+H*w) (hBeta : beta = (N-H)*w-g)
    (hK1 : H <= K) (hK2 : N-H <= K)
    (hz : z >= (K-1)*w+g) :
    -w+alpha <= z ∧ -w+g+beta < z := by
  have h1 := Int.mul_le_mul_of_nonneg_right hK1 (by omega : 0 <= w)
  have h2 := Int.mul_le_mul_of_nonneg_right hK2 (by omega : 0 <= w)
  rw [Int.sub_mul, Int.one_mul] at hz
  rw [Int.sub_mul] at hBeta h2
  omega

-- Cyclic half-density gap count: if n distinct occupied lattice sites
-- fit in the complement of an empty cyclic gap of length G, G<=n+1.
theorem half_density_gap (n G : Nat) (hn : 0 < n)
    (hG : G <= 2*n) (hcount : n <= 2*n-G+1) : G <= n+1 := by omega

-- The outer convolution's next missing digit cannot occur after B1+g
-- when the inverse's digit gap is at most w+g.
theorem cutoff_contradiction (v w g B1 s : Nat)
    (hB : v+w < B1) (hs : B1+g <= s) (hgap : s <= v+w+g) : False := by omega

-- Disjoint paired shifts force a maximal lattice gap, not just a large
-- gap, since w and the denominator gap are eta-multiples.
theorem maximal_lattice_gap (eta n k w g G : Nat)
    (heta : 0 < eta) (hg : 0 < g) (hw : w=eta*n) (hG : G=eta*k)
    (hbig : w+2*g < G) (hsmall : G <= w+eta) :
    k=n+1 ∧ 2*g < eta := by
  have hk : n < k := Nat.lt_of_mul_lt_mul_left (show eta*n < eta*k by omega)
  have hk' : k <= n+1 := by
    apply Nat.le_of_mul_le_mul_left (c:=eta) _ heta
    rw [Nat.mul_add, Nat.mul_one]
    omega
  have he : k=n+1 := by omega
  rw [he,Nat.mul_add,Nat.mul_one] at hG
  omega

theorem maximal_gap_mass (B1 v w eta g : Nat)
    (hs : B1+g = v-g+w+eta) (hv : g <= v) :
    B1+2*g = v+w+eta := by omega

-- For Q>=3 the first positive moments of the paired transfer cannot
-- introduce a correction through B+H (the negative first moment is 0).
theorem deeper_window_margins (a b u v g B1 B S M c H : Nat)
    (hS : S=a+b) (hM : M=S+B+c) (hc : 0 < c)
    (hH : H=u+v) (hu : u < b) (hb : b+v < B1)
    (hg1 : g <= u) (hg2 : g <= v) (hg : 0 < g)
    (hB : B1 <= B) (hT : B+2*B1 <= S+g) :
    H < B1 ∧ H < a ∧ B+H < S ∧ B+H < M-S+a ∧
    B+H < 2*(M-(a+u)) ∧ B+H < M-(b+v) := by omega

-- The terminal unpaired digit is exposed in the extended linear window.
theorem pair_visible (t g B : Nat) (hg : 0 < g) (ht : g <= t)
    (h : t-g <= B) : t <= B+g := by omega

-- Binary nonnegative carry never exceeds one for coefficients <=2.
theorem binary_carry_bound (c incoming outgoing : Nat)
    (hc : c <= 2) (hi : incoming <= 1)
    (he : c+incoming=2*outgoing) : outgoing <= 1 := by omega

theorem single_positive_multiple (A P : Nat)
    (ha : 0 < A) (hp : A < 2*P) (hd : P ∣ A) : A=P := by
  obtain ⟨k,hk⟩ := hd
  have hP : 0 < P := by omega
  have hlt : P*k < P*2 := by rw [← hk,Nat.mul_comm P 2]; exact hp
  have hk2 := Nat.lt_of_mul_lt_mul_left hlt
  have hk0 : k ≠ 0 := by intro h; rw [h,Nat.mul_zero] at hk; omega
  have hk1 : k=1 := by omega
  simpa [hk1] using hk

-- All 2m distinct target digits are exposed before the quadratic
-- reciprocal factors, and within the extended valuation window.
theorem target_pair_window (s t w eta g d B1 B H : Nat)
    (hs : s=t+w+eta) (hH : H=t+w+g) (hb : B1+g=s)
    (hB : B1 <= B) (hd : d <= t+w) (he : 2*g < eta)
    (hg : 0 < g) (heta : eta <= d) :
    s+d-eta < 2*B1 ∧ s+d-eta <= B+H := by omega

-- The mass budget and the 2m forced inner cuts give a small-core
-- contradiction. z bounds the number of unshifted outer digits.
theorem forced_pairs_hull (f Q m eta g z t w H M B1 B S c R : Nat)
    (heta : 0 < eta) (hm : 0 < m) (hg : 0 < g) (heg : g < eta)
    (hM : M=f*(m*eta)) (hH : H=t+w+g)
    (ht : t+eta=eta*z) (hw : eta <= w) (hD : m*eta <= t+w)
    (hQB : 2*m+1 <= Q) (hR : R <= 2*z)
    (hMB : M=S+B+c) (hc : 0 < c) (hB : H < B1) (hB1 : B1 <= B)
    (hS : Q*B1 <= S+g) : R < f ∧ Q+1 < f ∧ R+Q+2 <= 4*f := by
  have hq := Nat.mul_le_mul_left Q (show H <= B1 by omega)
  have hmass : (Q+1)*H < M+g := by
    rw [Nat.add_mul]
    omega
  have hz : (Q+1)*(eta*z) <= (Q+1)*H := Nat.mul_le_mul_left _ (by omega)
  have hmul : (Q+1)*(eta*z)=eta*((Q+1)*z) := by
    simp [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm]
  rw [hmul] at hz
  have hMe : f*(m*eta)=eta*(f*m) := by simp [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm]
  rw [hM,hMe] at hmass
  have hzz : (Q+1)*z <= f*m := by
    by_cases h : (Q+1)*z <= f*m
    · exact h
    · have hl := Nat.mul_le_mul_left eta (show f*m+1 <= (Q+1)*z by omega)
      rw [Nat.mul_add,Nat.mul_one] at hl
      omega
  have hzp := Nat.mul_le_mul_right z hQB
  rw [Nat.add_mul,Nat.one_mul] at hzp
  have hzp2 : 2*m*z <= Q*z := by omega
  have hzpos : 0 < z := by
    by_cases h : 0 < z
    · exact h
    · have he : z=0 := by omega
      simp [he] at ht
      omega
  have hzstrict : m*(2*z) < f*m := by
    have he : 2*m*z = m*(2*z) := by simp [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm]
    rw [he] at hzp2
    rw [Nat.add_mul,Nat.one_mul] at hzz
    omega
  have hrf : 2*z < f := by
    rw [Nat.mul_comm f m] at hzstrict
    exact Nat.lt_of_mul_lt_mul_left hzstrict
  have hdh : m*eta+g <= H := by omega
  have hdprod := Nat.mul_le_mul_left (Q+1) hdh
  rw [Nat.mul_add] at hdprod
  have hgg : g <= (Q+1)*g := by
    simpa [Nat.add_mul] using Nat.mul_le_mul_right g (show 1 <= Q+1 by omega)
  have hdf : (Q+1)*(m*eta) < f*(m*eta) := by
    rw [hMe]
    omega
  have hqf := Nat.lt_of_mul_lt_mul_right hdf
  exact ⟨by omega,hqf,by omega⟩

#print axioms ternary_carry_bound
#print axioms ternary_top_obstruction
#print axioms signed_binary_state
#print axioms cross_phase_interval
#print axioms distinct_phase_mod
#print axioms interior_phase_not_endpoint
#print axioms bad_gap_contains_both
#print axioms no_negative_origin
#print axioms half_density_gap
#print axioms cutoff_contradiction
#print axioms maximal_lattice_gap
#print axioms maximal_gap_mass
#print axioms deeper_window_margins
#print axioms pair_visible
#print axioms binary_carry_bound
#print axioms single_positive_multiple
#print axioms target_pair_window
#print axioms forced_pairs_hull

end ForestEndpointDigits74
