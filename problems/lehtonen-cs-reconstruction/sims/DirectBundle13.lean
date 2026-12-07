import Std

namespace DirectBundle13

-- Bundles are reserved in two distinct bins. Equal opposite masses imply
-- literal preservation of that shore under exchanging the two bundles.
theorem bundle_exchange (p q alpha beta : Nat) (hp : alpha ≤ p) (hq : beta ≤ q)
    (hab : alpha ≤ beta) :
    p-alpha+beta = p+(beta-alpha) ∧
    q-beta+alpha = q-(beta-alpha) ∧
    (p-alpha+beta)+(q-beta+alpha)=p+q ∧
    (p-alpha+beta) ≥ beta ∧ (q-beta+alpha) ≥ alpha := by omega

theorem opposite_mass_unchanged (rp rq wP wQ : Nat) (h : wP = wQ) :
    rp+wP=rp+wQ ∧ rq+wQ=rq+wP := by simp [h]

-- A swap need not know which of a_j and its compensator's mass is smaller.
-- Once both final residual counts are nonnegative, any move of size beta-alpha
-- is realizable at baseline B when alpha<=B.
theorem residual_move_threshold (B alpha beta x y : Nat)
    (ha : alpha ≤ B) (hab : alpha ≤ beta) (hy : beta-alpha ≤ y) :
    alpha ≤ B+x ∧ beta ≤ B+y := by omega

-- If there are m ordinary slots and a bundle reservation uses at most B+1,
-- the uniform bound leaves the standard greedy slack.
theorem reservation_slack (m k B used : Nat)
    (hk : 2 ≤ k) (hB : 2 ≤ B) (hm : k*(B-1)+2 ≤ m) (hu : used ≤ B+1) :
    (k-1)*(B-1) ≤ m-used := by
  have he : k=(k-1)+1 := by omega
  have hkB : k*(B-1) = (k-1)*(B-1)+(B-1) := by
    calc
      k*(B-1) = ((k-1)+1)*(B-1) := congrArg (fun x => x*(B-1)) he
      _ = (k-1)*(B-1)+(B-1) := by rw [Nat.add_mul, Nat.one_mul]
  omega

-- Compensation differences preserve precisely the arithmetic gcd: the
-- signed compensator difference differs from the reference difference by
-- a sum of right-unit source deviations. This divisibility equivalence is
-- what is used to adjoin each new generator.
theorem compensator_divisibility (d g e s : Int)
    (h : g=e+s) (hs : d ∣ s) : (d ∣ g) ↔ (d ∣ e) := by
  rw [h]
  constructor
  · intro hg
    have hz : d ∣ (e+s)-s := Int.dvd_sub hg hs
    simpa using hz
  · intro he
    exact Int.dvd_add he hs

-- Congruence of both sides follows from the reference unit pairs; proves
-- one direction of equality of left and right divisor sets (swap a,c,u,v
-- for the other direction).
theorem reverse_modulus (d a c u v : Int)
    (hac : d ∣ a*c-1) (hu : d ∣ u-a*v) : d ∣ v-c*u := by
  have hp : d ∣ c*(u-a*v) := Int.dvd_mul_of_dvd_right hu
  have hq : d ∣ (a*c-1)*v := Int.dvd_mul_of_dvd_left hac
  have hsum : d ∣ c*(u-a*v)+(a*c-1)*v := Int.dvd_add hp hq
  have he : c*(u-a*v)+(a*c-1)*v = c*u-v := by
    rw [Int.mul_sub, Int.sub_mul, Int.one_mul, ← Int.mul_assoc, Int.mul_comm c a]
    omega
  rw [he] at hsum
  have hn := Int.dvd_neg.mpr hsum
  have he' : -(c*u-v)=v-c*u := by omega
  rwa [he'] at hn

-- The average of the cheapest B slots is bounded by the overall average.
-- Let S be their sum; t is the largest of the chosen values, so S<=B*t
-- and every omitted value is >=t. N can include further slots as well.
theorem cheapest_average (m B S t N : Nat)
    (hBm : B ≤ m) (hS : S ≤ B*t) (hN : S+(m-B)*t ≤ N) : m*S ≤ B*N := by
  have h₁ : (m-B)*S ≤ (m-B)*(B*t) := Nat.mul_le_mul_left _ hS
  have h₂ : B*(S+(m-B)*t) ≤ B*N := Nat.mul_le_mul_left _ hN
  have he : m=B+(m-B) := by omega
  calc
    m*S = (B+(m-B))*S := congrArg (fun x => x*S) he
    _ = B*S+(m-B)*S := by rw [Nat.add_mul]
    _ ≤ B*S+(m-B)*(B*t) := Nat.add_le_add_left h₁ _
    _ = B*(S+(m-B)*t) := by
      rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm (m-B) B, Nat.mul_assoc]
    _ ≤ B*N := h₂

-- With enough common unit slots T=B. The actual maximum-weight slot
-- contributes B outside the ordinary slots.
theorem common_mass_budget (m k B N : Nat)
    (hB : 2 ≤ B) (hm : k*(B-1)+2 ≤ m) (hN : m+B ≤ N) :
    k*B+B-k ≤ N := by
  have he : k*B = k*(B-1)+k := by
    calc
      k*B = k*((B-1)+1) := congrArg (fun x => k*x) (by omega)
      _ = k*(B-1)+k := by rw [Nat.mul_add, Nat.mul_one]
  omega

-- If common-unit slots are fewer than B, the source units outside the
-- opposite-unit set contribute additional mass. The cheapest-bundle
-- average is charged to N-t, where t=m-s is that additional mass.
theorem noncommon_mass_budget (m k B T s N : Nat)
    (hk : 2 ≤ k) (hB : 2 ≤ B) (hm : k*(B-1)+2 ≤ m)
    (hs : s < B) (hT : T ≤ B*B) (htN : m-s ≤ N)
    (havg : m*T ≤ B*(N-(m-s))) : k*T+B-k ≤ N := by
  have he : k*B = k*(B-1)+k := by
    calc
      k*B = k*((B-1)+1) := congrArg (fun x => k*x) (by omega)
      _ = k*(B-1)+k := by rw [Nat.mul_add, Nat.mul_one]
  have he2 : k*B = (k-1)*B+B := by
    calc
      k*B = ((k-1)+1)*B := congrArg (fun x => x*B) (by omega)
      _ = (k-1)*B+B := by rw [Nat.add_mul, Nat.one_mul]
  have hm' : k*B ≤ m+(k-2) := by omega
  have ht : (k-1)*B+3 ≤ (m-s)+k := by omega
  have hmT := Nat.mul_le_mul_right T hm'
  rw [Nat.add_mul] at hmT
  have hsmall := Nat.mul_le_mul_left (k-2) hT
  have htB := Nat.mul_le_mul_left B ht
  rw [Nat.mul_add, Nat.mul_add, ← Nat.mul_assoc B (k-1) B,
      Nat.mul_comm B (k-1), Nat.mul_assoc] at htB
  have hkBB : (k-1)*(B*B) = (k-2)*(B*B)+B*B := by
    calc
      (k-1)*(B*B) = ((k-2)+1)*(B*B) := congrArg (fun x => x*(B*B)) (by omega)
      _ = (k-2)*(B*B)+B*B := by rw [Nat.add_mul, Nat.one_mul]
  have hsum : B*N = B*(N-(m-s))+B*(m-s) := by
    calc
      B*N = B*((N-(m-s))+(m-s)) := congrArg (fun x => B*x) (by omega)
      _ = B*(N-(m-s))+B*(m-s) := by rw [Nat.mul_add]
  have hkT : B*(k*T) = k*B*T := by rw [← Nat.mul_assoc, Nat.mul_comm B k]
  have hmain : B*(k*T+B+3) ≤ B*(N+k) := by
    rw [Nat.mul_add, Nat.mul_add, Nat.mul_add, hkT]
    omega
  have hcancel := Nat.le_of_mul_le_mul_left hmain (by omega : 0 < B)
  omega

-- The mass budget suffices for one-coordinate-at-a-time lifting. Other
-- k-2 coordinates never exceed h+d-1, and h+d<=T for the base move.
theorem pair_mass_budget (k B T h d N : Nat)
    (hk : 2 ≤ k) (hh : 0 < h) (hd : 0 < d) (hhd : h+d ≤ T)
    (hN : k*T+B-k ≤ N) :
    (k-2)*(h+d-1)+B+d-1+T ≤ N := by
  have hm : (k-2)*(h+d-1) ≤ (k-2)*(T-1) := Nat.mul_le_mul_left _ (by omega)
  have he : k*T = (k-2)*T+2*T := by
    calc
      k*T = ((k-2)+2)*T := congrArg (fun x => x*T) (by omega)
      _ = (k-2)*T+2*T := by rw [Nat.add_mul]
  have he2 : (k-2)*T = (k-2)*(T-1)+(k-2) := by
    calc
      (k-2)*T = (k-2)*((T-1)+1) := congrArg (fun x => (k-2)*x) (by omega)
      _ = (k-2)*(T-1)+(k-2) := by rw [Nat.mul_add, Nat.mul_one]
  omega

-- At the one-label lifting stage, a count in [B,B+d-1] leaves
-- at least T in the reservoir, even for a generator g larger than d.
theorem reservoir_pair_slack (B d T M z : Nat)
    (hd : 0 < d) (hM : B+d-1+T ≤ M) (hz : z < B+d) : T ≤ M-z := by omega

theorem positive_transfer_keeps_active (h alpha beta r : Nat)
    (hh : h ≤ alpha) (hab : alpha ≤ beta) (hr : beta ≤ r) :
    h ≤ r-(beta-alpha) := by omega

theorem concentration_keeps_active (h d z : Nat) (hz : h+d ≤ z) :
    h ≤ z-d := by omega

theorem lift_window (B d z : Nat) (hz : z < B) : z+d < B+d := by omega

-- If each mismatched slot's source weight is >=h, a label of total left
-- mass <h cannot contain a mismatch. Induction proves its exact frozen
-- count is preserved, independently of any modular classification.
def leftMass (l : List (Nat × Nat)) : Nat := (l.map Prod.fst).sum
def rightMass (l : List (Nat × Nat)) : Nat := (l.map Prod.snd).sum

theorem frozen_count (h : Nat) (l : List (Nat × Nat))
    (hslots : ∀ p ∈ l, p.1 ≠ p.2 → h ≤ p.1)
    (hm : leftMass l < h) : leftMass l = rightMass l := by
  induction l with
  | nil => rfl
  | cons p tail ih =>
    simp [leftMass, rightMass] at hm ⊢
    have hp : p.1=p.2 := by
      by_cases hp : p.1=p.2
      · exact hp
      · have hh := hslots p (by simp) hp
        omega
    have ht : ∀ q ∈ tail, q.1 ≠ q.2 → h ≤ q.1 := by
      intro q hq
      exact hslots q (by simp [hq])
    have ht' : leftMass tail < h := by
      simp [leftMass]
      omega
    have he := ih ht ht'
    simp [leftMass, rightMass] at he
    omega

#print axioms bundle_exchange
#print axioms opposite_mass_unchanged
#print axioms residual_move_threshold
#print axioms reservation_slack
#print axioms compensator_divisibility
#print axioms reverse_modulus
#print axioms cheapest_average
#print axioms common_mass_budget
#print axioms noncommon_mass_budget
#print axioms pair_mass_budget
#print axioms reservoir_pair_slack
#print axioms positive_transfer_keeps_active
#print axioms concentration_keeps_active
#print axioms lift_window
#print axioms frozen_count
end DirectBundle13
