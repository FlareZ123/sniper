import Std

namespace CarryHarmonic18

def depth (c : Int) : Int := if 0 ≤ c then c else -c-1

theorem digit_bounds (M p q z : Int)
    (hp : 0 ≤ p) (hpm : p ≤ M) (hq : 0 ≤ q) (hqm : q ≤ M)
    (hz : 0 ≤ z) (hz1 : z ≤ 1) :
    let n := p+q+z; let m := p-q; let r := 2*M+2
    0 ≤ n ∧ n < r ∧ m ≤ n ∧ -m ≤ n ∧ m ≤ r-1-n ∧ -m ≤ r-1-n := by
  dsimp
  omega

-- A radix digit between 0 and R-1 is unique in its residue class.
theorem carry_branches (r a m n c : Int)
    (hr : 0 < r) (hn : 0 ≤ n) (hnr : n < r)
    (heq : c = r*(a+m)+n) (hc : -r < c) (hcr : c < r) :
    (a+m = 0 ∧ c=n) ∨ (a+m = -1 ∧ c=n-r) := by
  have hu : a+m ≤ 0 := by
    by_cases h : a+m ≤ 0
    · exact h
    · have h1 := Int.mul_le_mul_of_nonneg_left (show 1 ≤ a+m by omega) (Int.le_of_lt hr)
      simp at h1
      omega
  have hl : -1 ≤ a+m := by
    by_cases h : -1 ≤ a+m
    · exact h
    · have h1 := Int.mul_le_mul_of_nonneg_left (show a+m ≤ -2 by omega) (Int.le_of_lt hr)
      have h2 : r * (-2) = -2*r := by omega
      rw [h2] at h1
      omega
  have ht : a+m = 0 ∨ a+m = -1 := by omega
  rcases ht with h|h <;> rw [h] at heq <;> simp at heq <;> omega

-- Endpoint carries 0 and -1 can only arise from the same endpoint
-- carry at the preceding level; this requires no small-carry assumption.
theorem forbidden_endpoints (r a m n c : Int)
    (hr : 1 < r) (hn : 0 ≤ n) (hnr : n < r)
    (hmn : m ≤ n) (hmn' : -m ≤ n)
    (hmd : m ≤ r-1-n) (hmd' : -m ≤ r-1-n)
    (heq : c = r*(a+m)+n) :
    (c=0 → a=0 ∧ m=0 ∧ n=0) ∧
    (c = -1 → a = -1 ∧ m=0 ∧ n=r-1) := by
  constructor
  · intro hc
    rcases carry_branches r a m n c (by omega) hn hnr heq (by omega) (by omega) with h|h
    · omega
    · omega
  · intro hc
    rcases carry_branches r a m n c (by omega) hn hnr heq (by omega) (by omega) with h|h
    · omega
    · omega

-- The central invariant: depth is monotone, grows by at least one
-- at a sign switch, and controls the magnitude and sign of vertical mass.
theorem carry_depth (r a m n c : Int)
    (hr : 1 < r) (hn : 0 ≤ n) (hnr : n < r)
    (hmn : m ≤ n) (hmn' : -m ≤ n)
    (hmd : m ≤ r-1-n) (hmd' : -m ≤ r-1-n)
    (heq : c = r*(a+m)+n) (hc : -r < c) (hcr : c < r)
    (ha0 : a ≠ 0) (ha1 : a ≠ -1) (hc0 : c ≠ 0) (hc1 : c ≠ -1) :
    1 ≤ depth a ∧ depth a ≤ depth c ∧
    (a ≥ 1 → m ≤ -(depth a)) ∧
    (a ≤ -2 → m ≥ depth a) ∧
    ((a ≥ 1 ∧ c ≤ -2) ∨ (a ≤ -2 ∧ c ≥ 1) → depth a + 1 ≤ depth c) := by
  rcases carry_branches r a m n c (by omega) hn hnr heq hc hcr with h|h <;>
    unfold depth <;> split <;> split <;> omega

-- A purely discrete version of the harmonic-run obstruction.
-- The inequality 4*t*(K'-K) <= K' is forced by a Cauchy bound 1/4
-- on a constant-sign run of depth at least t, with terms weighted 1/k.
theorem run_square_step (t K L : Int)
    (ht : 1 ≤ t) (hK : 0 ≤ K) (hL : 0 ≤ L)
    (h : 4*t*L ≤ K+L) :
    t*(K+L)*(K+L) ≤ (t+1)*K*K := by
  have ha := Int.mul_le_mul_of_nonneg_right (show 2*t+1 ≤ 4*t-1 by omega) hL
  have hb : (2*t+1)*L ≤ K := by
    rw [Int.sub_mul, Int.one_mul] at ha
    omega
  have hc := Int.mul_le_mul_of_nonneg_right (show t ≤ 2*t+1 by omega) hL
  have hd : t*L ≤ K := by omega
  have h1 := Int.mul_le_mul_of_nonneg_right hd hL
  have h2 := Int.mul_le_mul_of_nonneg_right hb hK
  have h3 : t*(K+L)*(K+L) = t*K*K + (2*t*L)*K + t*L*L := by grind
  have h4 : (t+1)*K*K = t*K*K+K*K := by grind
  have h5 : (2*t+1)*L*K = (2*t*L)*K+K*L := by grind
  rw [h5] at h2
  rw [h3,h4]
  omega

theorem run_growth_bound (K : Nat → Int)
    (hpos : ∀ i : Nat, 0 ≤ K i)
    (hmon : ∀ i : Nat, K i ≤ K (i+1))
    (hstep : ∀ i : Nat, 4*((i : Int)+1)*(K (i+1)-K i) ≤ K (i+1)) :
    ∀ i : Nat, K i * K i ≤ ((i : Int)+1)*K 0*K 0 := by
  intro i
  induction i with
  | zero => simp
  | succ i ih =>
    let t : Int := (i : Int)+1
    let a : Int := K i
    let b : Int := K (i+1)
    let C : Int := K 0*K 0
    have ht : 1 ≤ t := by dsimp [t]; omega
    have hstep' : 4*t*(b-a) ≤ a+(b-a) := by
      dsimp [t,a,b]
      have h := hstep i
      omega
    have hL : 0 ≤ b-a := by dsimp [a,b]; have h := hmon i; omega
    have h0 := run_square_step t a (b-a) ht (hpos i) hL hstep'
    have heq : a+(b-a)=b := by omega
    rw [heq] at h0
    have hi : a*a ≤ t*C := by
      dsimp [a,t,C]
      have he : ((i : Int)+1)*K 0*(K 0) = ((i : Int)+1)*(K 0*K 0) := by grind
      rw [he] at ih
      exact ih
    have h1 := Int.mul_le_mul_of_nonneg_left hi (show 0 ≤ t+1 by omega)
    have h2 : (t+1)*(a*a) = (t+1)*a*a := by grind
    rw [h2] at h1
    have h3 : t*b*b = t*(b*b) := by grind
    have h4 : (t+1)*(t*C) = t*((t+1)*C) := by grind
    rw [h3] at h0
    rw [h4] at h1
    have h5 : t*(b*b) ≤ t*((t+1)*C) := by omega
    have h6 : b*b ≤ (t+1)*C := by
      by_cases hh : b*b ≤ (t+1)*C
      · exact hh
      · have hh' := Int.mul_lt_mul_of_pos_left (show (t+1)*C < b*b by omega) (show 0 < t by omega)
        omega
    have h7 : (t+1)*C = ((Int.ofNat (i+1))+1)*K 0*K 0 := by
      dsimp [t,C]
      grind
    rw [h7] at h6
    exact h6

-- No infinite increasing sequence of run endpoints can satisfy the
-- discrete Cauchy constraint.  This is the entire combinatorial growth
-- contradiction, not a bounded experiment.
theorem no_infinite_short_runs (K : Nat → Int)
    (hlower : ∀ i : Nat, (i : Int)+1 ≤ K i)
    (hmon : ∀ i : Nat, K i ≤ K (i+1))
    (hstep : ∀ i : Nat, 4*((i : Int)+1)*(K (i+1)-K i) ≤ K (i+1)) : False := by
  have hpos : ∀ i : Nat, 0 ≤ K i := by intro i; have h := hlower i; omega
  have hbound := run_growth_bound K hpos hmon hstep
  let C := K 0*K 0
  let i := C.toNat
  have hC : 0 ≤ C := by dsimp [C]; exact Int.mul_nonneg (hpos 0) (hpos 0)
  have hi : (i : Int) = C := by dsimp [i]; omega
  let t : Int := (i : Int)+1
  have ht : 0 < t := by dsimp [t]; omega
  have hlo : t ≤ K i := hlower i
  have h1 := Int.mul_le_mul_of_nonneg_right hlo (show 0 ≤ t by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hlo (hpos i)
  have h3 : t*t ≤ K i*K i := by
    have he : K i*t = t*K i := by grind
    rw [he] at h1
    omega
  have h4 := hbound i
  have h5 : ((i : Int)+1)*K 0*K 0 = t*C := by dsimp [t,C]; grind
  rw [h5] at h4
  have htC : C < t := by dsimp [t]; omega
  have h6 := Int.mul_lt_mul_of_pos_left htC ht
  omega

-- Endpoint exclusion propagates through every finite prefix, including
-- prefixes for which the eventual small-carry condition is not yet true.
theorem no_endpoints_all (r m n c : Nat → Int)
    (hc0 : c 0 ≠ 0 ∧ c 0 ≠ -1)
    (hstep : ∀ k : Nat, 1 < r k ∧ 0 ≤ n k ∧ n k < r k ∧
      m k ≤ n k ∧ -m k ≤ n k ∧ m k ≤ r k-1-n k ∧ -m k ≤ r k-1-n k ∧
      c (k+1) = r k*(c k+m k)+n k) :
    ∀ k : Nat, c k ≠ 0 ∧ c k ≠ -1 := by
  intro k
  induction k with
  | zero => exact hc0
  | succ k ih =>
    obtain ⟨hr,hn,hnr,hmp,hmn,hdp,hdn,he⟩ := hstep k
    obtain ⟨h0,h1⟩ := forbidden_endpoints (r k) (c k) (m k) (n k) (c (k+1))
      hr hn hnr hmp hmn hdp hdn he
    exact ⟨fun h => ih.1 (h0 h).1,fun h => ih.2 (h1 h).1⟩

def switched (a b : Int) : Prop := (a ≥ 1 ∧ b ≤ -2) ∨ (a ≤ -2 ∧ b ≥ 1)

instance (a b : Int) : Decidable (switched a b) := by unfold switched; infer_instance

def switches (c : Nat → Int) : Nat → Nat
  | 0 => 0
  | k+1 => switches c k + if switched (c k) (c (k+1)) then 1 else 0

theorem depth_ge_switches (c : Nat → Int)
    (hbase : 1 ≤ depth (c 0))
    (hmon : ∀ k : Nat, depth (c k) ≤ depth (c (k+1)))
    (hjump : ∀ k : Nat, switched (c k) (c (k+1)) → depth (c k)+1 ≤ depth (c (k+1))) :
    ∀ k : Nat, (switches c k : Int)+1 ≤ depth (c k) := by
  intro k
  induction k with
  | zero => simpa [switches] using hbase
  | succ k ih =>
    rw [switches]
    by_cases h : switched (c k) (c (k+1))
    · have h' := hjump k h
      simp [h]
      omega
    · have h' := hmon k
      simp [h]
      omega

#print axioms digit_bounds
#print axioms carry_branches
#print axioms forbidden_endpoints
#print axioms carry_depth
#print axioms run_square_step
#print axioms run_growth_bound
#print axioms no_infinite_short_runs
#print axioms no_endpoints_all
#print axioms depth_ge_switches

end CarryHarmonic18
