import Lean
import MetabelianUpper23

/-! Agent 23. Arithmetic and exact profile encoding for the powerful-window
    upper theorem. The p-adic representation and finite-group inputs are analytic. -/
namespace PowerWindow23

-- A long window consumes a moving-dimension budget in multiples of k=p-1.
def budget (k : Nat) (ds : List Nat) : Nat :=
  (ds.map (fun d => d / k)).sum

def choices (k : Nat) (ds : List Nat) : Nat :=
  (ds.map (fun d => d / k + 1)).prod

theorem one_more_le_two_pow (n : Nat) : n+1 ≤ 2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ]
    omega

theorem budget_le_div_sum (k : Nat) (hk : 0 < k) (ds : List Nat) :
    budget k ds ≤ ds.sum / k := by
  induction ds with
  | nil => simp [budget]
  | cons d ds ih =>
    change d/k + budget k ds ≤ (d+ds.sum)/k
    have h1 := Nat.div_mul_le_self d k
    have h2 := Nat.div_mul_le_self ds.sum k
    have h3 := Nat.mul_le_mul_right k ih
    apply (Nat.le_div_iff_mul_le hk).2
    rw [Nat.add_mul]
    omega

theorem choices_le_two_pow_budget (k : Nat) (ds : List Nat) :
    choices k ds ≤ 2^(budget k ds) := by
  induction ds with
  | nil => simp [choices, budget]
  | cons d ds ih =>
    change (d/k+1)*choices k ds ≤ 2^(d/k+budget k ds)
    rw [Nat.pow_add]
    exact Nat.mul_le_mul (one_more_le_two_pow (d/k)) ih

theorem choices_le_two_pow_rank (k : Nat) (hk : 0 < k) (ds : List Nat) (r : Nat)
    (hr : ds.sum ≤ r) : choices k ds ≤ 2^(r/k) := by
  apply Nat.le_trans (choices_le_two_pow_budget k ds)
  apply Nat.pow_le_pow_right (by decide : 0 < 2)
  exact Nat.le_trans (budget_le_div_sum k hk ds) (Nat.div_le_div_right hr)

-- Encode a moving-rank profile by its decrements, normalized by k.
def profile (k : Nat) (cs : List Nat) : List Nat :=
  match cs with
  | [] => []
  | c::cs => k*(c::cs).sum :: profile k cs

def validDigits (k : Nat) (ds cs : List Nat) : Prop :=
  match ds, cs with
  | [], [] => True
  | d::ds, c::cs => c ≤ d/k ∧ validDigits k ds cs
  | _, _ => False

def allDigits (k : Nat) : List Nat → List (List Nat)
  | [] => [[]]
  | d::ds => (List.range (d/k+1)).flatMap (fun c => (allDigits k ds).map (fun cs => c::cs))

theorem allDigits_length (k : Nat) (ds : List Nat) :
    (allDigits k ds).length = choices k ds := by
  induction ds with
  | nil => rfl
  | cons d ds ih =>
    simp only [allDigits, choices, List.map_cons, List.prod_cons]
    have h : ∀ xs : List Nat,
      (xs.flatMap (fun c => (allDigits k ds).map (fun cs => c::cs))).length =
        xs.length*(allDigits k ds).length := by
      intro xs
      induction xs with
      | nil => simp
      | cons c xs hrec =>
        simp [List.flatMap_cons, hrec, Nat.succ_mul, Nat.add_comm]
    rw [h, List.length_range, ih]
    rfl

theorem validDigits_mem (k : Nat) (ds cs : List Nat) :
    validDigits k ds cs ↔ cs ∈ allDigits k ds := by
  induction ds generalizing cs with
  | nil => cases cs <;> simp [validDigits, allDigits]
  | cons d ds ih =>
    cases cs with
    | nil => simp [validDigits, allDigits]
    | cons c cs =>
      simp only [validDigits, allDigits, List.mem_flatMap, List.mem_range, List.mem_map]
      constructor
      · rintro ⟨hc, hs⟩
        exact ⟨c, by omega, cs, (ih cs).1 hs, rfl⟩
      · rintro ⟨a, ha, ys, hy, he⟩
        simp only [List.cons.injEq] at he
        obtain ⟨rfl,rfl⟩ := he
        exact ⟨by omega, (ih _).2 hy⟩

theorem profile_length (k : Nat) (cs : List Nat) :
    (profile k cs).length = cs.length := by
  induction cs with
  | nil => rfl
  | cons c cs ih => simp [profile, ih]

theorem profile_inj (k : Nat) (hk : 0 < k) (xs ys : List Nat)
    (h : profile k xs = profile k ys) : xs = ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => rfl
    | cons y ys => simp [profile] at h
  | cons x xs ih =>
    cases ys with
    | nil => simp [profile] at h
    | cons y ys =>
      simp only [profile, List.sum_cons, List.cons.injEq] at h
      have he := ih ys h.2
      subst ys
      have hsum : x+xs.sum = y+xs.sum := Nat.eq_of_mul_eq_mul_left hk h.1
      have hxy : x = y := by omega
      simp [hxy]

-- The profile enumeration is complete for any sequence of legal decrements.
theorem profile_enumeration_bound (k : Nat) (hk : 0 < k) (ds : List Nat) (r : Nat)
    (hr : ds.sum ≤ r) :
    ∃ ps : List (List Nat), ps.length ≤ 2^(r/k) ∧
      ∀ cs, validDigits k ds cs → profile k cs ∈ ps := by
  refine ⟨(allDigits k ds).map (profile k), ?_, ?_⟩
  · rw [List.length_map, allDigits_length]
    exact choices_le_two_pow_rank k hk ds r hr
  · intro cs hcs
    exact List.mem_map.mpr ⟨cs, (validDigits_mem k ds cs).1 hcs, rfl⟩

-- Legal successive drops, including the final move to the zero window.
def legalProfile (k : Nat) (ds ts : List Nat) : Prop :=
  match ds, ts with
  | [], [] => True
  | d::ds, t::ts =>
      ts.headD 0 ≤ t ∧ t-ts.headD 0 ≤ d ∧ k ∣ t-ts.headD 0 ∧
      legalProfile k ds ts
  | _, _ => False

theorem profile_head (k : Nat) (cs : List Nat) :
    (profile k cs).headD 0 = k*cs.sum := by
  cases cs <;> simp [profile]

theorem decode_profile (k : Nat) (hk : 0 < k) (ds ts : List Nat)
    (h : legalProfile k ds ts) :
    ∃ cs, validDigits k ds cs ∧ profile k cs = ts := by
  induction ds generalizing ts with
  | nil =>
    cases ts with
    | nil => exact ⟨[], trivial, rfl⟩
    | cons t ts => simp [legalProfile] at h
  | cons d ds ih =>
    cases ts with
    | nil => simp [legalProfile] at h
    | cons t ts =>
      change ts.headD 0 ≤ t ∧ t-ts.headD 0 ≤ d ∧ k ∣ t-ts.headD 0 ∧ legalProfile k ds ts at h
      obtain ⟨cs,hcs,he⟩ := ih ts h.2.2.2
      obtain ⟨c,hc⟩ := h.2.2.1
      refine ⟨c::cs, ⟨?_,hcs⟩, ?_⟩
      · apply (Nat.le_div_iff_mul_le hk).2
        rw [Nat.mul_comm, ←hc]
        exact h.2.1
      · have ht : ts.headD 0 = k*cs.sum := by rw [←he,profile_head]
        change k*(c+cs.sum)::profile k cs = t::ts
        rw [he, Nat.mul_add]
        congr 1
        omega

theorem legal_profile_enumeration (k : Nat) (hk : 0 < k) (ds : List Nat) (r : Nat)
    (hr : ds.sum ≤ r) :
    ∃ ps : List (List Nat), ps.length ≤ 2^(r/k) ∧
      ∀ ts, legalProfile k ds ts → ts ∈ ps := by
  obtain ⟨ps,hp,hm⟩ := profile_enumeration_bound k hk ds r hr
  refine ⟨ps,hp,?_⟩
  intro ts ht
  obtain ⟨cs,hcs,he⟩ := decode_profile k hk ds ts ht
  rw [←he]
  exact hm cs hcs

-- A complete histogram indexed by legal profiles. Each nonempty bucket holds
-- its minimal orbit exponent and the sum of its normalized p-power weights.
def histogram (k : Nat) (ds : List Nat)
    (f : List Nat → Option (Nat × Nat)) : List (Nat × Nat) :=
  ((allDigits k ds).map (profile k)).filterMap f

theorem histogram_length_bound (k : Nat) (hk : 0 < k) (ds : List Nat) (r : Nat)
    (hr : ds.sum ≤ r) (f : List Nat → Option (Nat × Nat)) :
    (histogram k ds f).length ≤ 2^(r/k) := by
  have h := List.length_filterMap_le (f := f) (l := (allDigits k ds).map (profile k))
  rw [List.length_map, allDigits_length] at h
  exact Nat.le_trans h (choices_le_two_pow_rank k hk ds r hr)

theorem window_histogram_carry (p : Nat) (hp : 2 ≤ p) (ds : List Nat) (r L v : Nat)
    (hr : ds.sum ≤ r) (f : List Nat → Option (Nat × Nat))
    (hc : ∀ bc ∈ histogram (p-1) ds f, 0 < bc.2 ∧ bc.2 ≤ p^L)
    (hb : ∃ bc ∈ histogram (p-1) ds f, bc.1 = 0)
    (hd : p^v ∣ MetabelianUpper23.wsum p (histogram (p-1) ds f)) :
    v ≤ 2^(r/(p-1))*(L+1) := by
  have h := MetabelianUpper23.grouped_carry p hp L v 0 (histogram (p-1) ds f) hc
    (by obtain ⟨bc,hbc,he⟩ := hb; exact ⟨bc,hbc,by omega⟩) hd
  simp only [Nat.zero_add] at h
  exact Nat.le_trans h (Nat.mul_le_mul_right (L+1) (histogram_length_bound (p-1) (by omega) ds r hr f))

-- Precision iteration in the p-adic averaging construction.
def precision (u : Nat) : Nat → Nat
  | 0 => 2*u+1
  | n+1 => 2*(precision u n-u)

theorem precision_closed (u n : Nat) : precision u n = 2*u + 2^n := by
  induction n with
  | zero => simp [precision]
  | succ n ih =>
    rw [precision, ih, Nat.pow_succ]
    omega

theorem precision_correction (u n : Nat) : u+1 ≤ precision u n-u := by
  rw [precision_closed]
  have h := one_more_le_two_pow n
  omega

theorem precision_unbounded (u n : Nat) : n+1 ≤ precision u n-u := by
  rw [precision_closed]
  have h := one_more_le_two_pow n
  omega

-- Explicit exponent bound after combining the orbit and exceptional-layer budgets.
theorem total_budget (a B u d : Nat) :
    a*(B+(u*u+4*u)*d)+a*d*(3*u+1+2*u*d) =
      a*B+a*((u*u+7*u+1)*d+2*u*d*d) := by
  simp only [Nat.mul_add, Nat.add_mul]
  have h : a * (4 * u * d) + a * d * (3 * u) = a * (7 * u * d) := by
    calc
      _ = a * (4 * (u*d)) + a * (3 * (u*d)) := by ac_rfl
      _ = a * (4 * (u*d) + 3 * (u*d)) := by rw [Nat.mul_add]
      _ = a * (7 * (u*d)) := by congr 1; omega
      _ = _ := by ac_rfl
  have he : a*d*(2*u*d) = a*(2*u*d*d) := by ac_rfl
  have h4 : a*(4*u*d) = a*(4*u)*d := by ac_rfl
  have h3 : a*d*(3*u) = a*(3*u*d) := by ac_rfl
  have h7 : a*(7*u*d) = a*(7*u)*d := by ac_rfl
  -- Distributivity above has parenthesized the first two factors.
  rw [h4] at h
  rw [h7] at h
  rw [he]
  simp only [Nat.one_mul]
  omega

#print axioms one_more_le_two_pow
#print axioms budget_le_div_sum
#print axioms choices_le_two_pow_budget
#print axioms choices_le_two_pow_rank
#print axioms allDigits_length
#print axioms validDigits_mem
#print axioms profile_length
#print axioms profile_inj
#print axioms profile_enumeration_bound
#print axioms profile_head
#print axioms decode_profile
#print axioms legal_profile_enumeration
#print axioms histogram_length_bound
#print axioms window_histogram_carry
#print axioms precision_closed
#print axioms precision_correction
#print axioms precision_unbounded
#print axioms total_budget

end PowerWindow23
