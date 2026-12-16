import Std

namespace JumpChains52

-- All-length modular digit exclusion, not a finite residue census.
def evalDigits (B : Int) : List Int -> Int
  | [] => 0
  | a :: l => a + B * evalDigits B l

theorem small_multiple_zero (B a z : Int) (_hB : 0 < B)
    (ha : -B < a ∧ a < B) (he : a = B*z) : a = 0 := by
  have hd : B ∣ a := ⟨z, he⟩
  by_cases h : 0 ≤ a
  · have hm := Int.emod_eq_zero_of_dvd hd
    rw [Int.emod_eq_of_lt h ha.2] at hm
    exact hm
  · have hn : 0 ≤ -a := by omega
    have hb : -a < B := by omega
    have hd' : B ∣ -a := Int.dvd_neg.mpr hd
    have hm := Int.emod_eq_zero_of_dvd hd'
    rw [Int.emod_eq_of_lt hn hb] at hm
    omega

theorem bounded_digits_zero (B : Int) (hB : 0 < B) (l : List Int)
    (hb : ∀ a ∈ l, -B < a ∧ a < B) (z : Int)
    (he : evalDigits B l = B ^ l.length * z) : ∀ a ∈ l, a=0 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have hb0 := hb a (by simp)
    have hbl : ∀ b ∈ l, -B < b ∧ b < B := by
      intro b hm
      exact hb b (by simp [hm])
    simp only [evalDigits, List.length_cons, Int.pow_succ] at he
    have hp : (B ^ l.length * B) * z = B * (B ^ l.length * z) := by
      rw [Int.mul_comm (B ^ l.length) B, Int.mul_assoc]
    rw [hp] at he
    have ha : a = B * (B ^ l.length * z - evalDigits B l) := by
      rw [Int.mul_sub]
      omega
    have ha0 := small_multiple_zero B a _ hB hb0 ha
    rw [ha0, Int.zero_add] at he
    have hl := Int.eq_of_mul_eq_mul_left (by omega : B ≠ 0) he
    intro b hm
    rcases List.mem_cons.mp hm with h | h
    · rw [h, ha0]
    · exact ih hbl hl b h

theorem eval_scaled_add (B L : Int) (l : List (Int × Int)) :
    evalDigits B (l.map fun p => p.1 + L*p.2) =
      evalDigits B (l.map Prod.fst) + L*evalDigits B (l.map Prod.snd) := by
  induction l with
  | nil => simp [evalDigits]
  | cons p l ih =>
    simp only [List.map_cons, evalDigits, ih, Int.mul_add]
    ac_rfl

-- A local digit budget plus a forbidden overflow is incompatible with a
-- congruence, for arbitrary lengths and all radices B > 3a.
theorem overflow_residue_excluded (B A L : Int) (hB : 0 < B)
    (_hA : 0 ≤ A) (h3 : 3*A < B) (l : List (Int × Int))
    (hb : ∀ p ∈ l, -A ≤ p.1 ∧ p.1 ≤ A ∧ -(2*A) ≤ L*p.2 ∧ L*p.2 ≤ 2*A)
    (hw : ∃ p ∈ l, L*p.2 > A ∨ L*p.2 < -A) (z : Int) :
    evalDigits B (l.map fun p => p.1 + L*p.2) ≠ B ^ (l.map fun p => p.1 + L*p.2).length * z := by
  intro he
  have hbounded : ∀ a ∈ (l.map fun p => p.1 + L*p.2), -B < a ∧ a < B := by
    intro a hm
    obtain ⟨p,hp,rfl⟩ := List.mem_map.mp hm
    have h := hb p hp
    omega
  have hz := bounded_digits_zero B hB _ hbounded z he
  obtain ⟨p,hp,ho⟩ := hw
  have hp0 := hz (p.1+L*p.2) (List.mem_map.mpr ⟨p,hp,rfl⟩)
  have h := hb p hp
  omega

theorem overflow_evaluations_excluded (B A L : Int) (hB : 0 < B)
    (hA : 0 ≤ A) (h3 : 3*A < B) (l : List (Int × Int))
    (hb : ∀ p ∈ l, -A ≤ p.1 ∧ p.1 ≤ A ∧ -(2*A) ≤ L*p.2 ∧ L*p.2 ≤ 2*A)
    (hw : ∃ p ∈ l, L*p.2 > A ∨ L*p.2 < -A) (z : Int) :
    evalDigits B (l.map Prod.fst) + L*evalDigits B (l.map Prod.snd) ≠ B ^ l.length * z := by
  have h := overflow_residue_excluded B A L hB hA h3 l hb hw z
  rw [eval_scaled_add, List.length_map] at h
  exact h

-- All-length coefficient-budget bound for the layered lower construction.
theorem sum_digit_budget (b : Int) (l : List Int)
    (hb : ∀ d ∈ l, -b ≤ d ∧ d ≤ b) :
    -(Int.ofNat l.length*b) ≤ l.sum ∧ l.sum ≤ Int.ofNat l.length*b := by
  induction l with
  | nil => simp
  | cons d l ih =>
    have hd := hb d (by simp)
    have htail : ∀ e ∈ l, -b ≤ e ∧ e ≤ b := by
      intro e he
      exact hb e (by simp [he])
    have h := ih htail
    simp only [Int.ofNat_eq_natCast] at h
    simp only [List.sum_cons, List.length_cons, Int.ofNat_eq_natCast, Int.natCast_add, Int.natCast_one, Int.add_mul, Int.one_mul]
    omega

-- Floor budget and first-overflow arithmetic.
theorem digit_budget (a b : Nat) (hb : 0 < b) (hba : b ≤ a) :
    a/b*b ≤ a ∧ a < (a/b+1)*b ∧ (a/b+1)*b ≤ 2*a := by
  have h1 := Nat.div_mul_le_self a b
  have h2 := Nat.lt_mul_div_succ a hb
  rw [Nat.mul_comm b (a/b+1)] at h2
  refine ⟨h1, h2, ?_⟩
  rw [Nat.add_mul, Nat.one_mul]
  omega

-- Finite path layers: m internal transitions, m+1 vertex layers.
theorem layered_source (m c : Nat) : m*c+c=(m+1)*c := by
  rw [Nat.add_mul, Nat.one_mul]

-- A merge keeps all previous edge weight and inserts exactly one new edge.
theorem chain_merge_edge_count (p q : Nat) : (p+1)+(q+1)-1=p+q+1 := by omega

theorem half_roles_safe (a b u : Nat) (ha : 2*a ≤ u) (hb : 2*b ≤ u) : a+b ≤ u := by omega

theorem head_tail_defects (v h t eIn eOut : Nat)
    (hin : eIn+h=v) (hout : eOut+t=v) (hht : h=t) : eIn=eOut := by omega

theorem sharp_cut (m c u : Nat) (hc : c ≤ u) (h : c ≤ m*(u-c)) :
    (m+1)*c ≤ m*u := by
  have he : m*c + m*(u-c) = m*u := by
    rw [← Nat.mul_add]
    have hsum : c+(u-c)=u := by omega
    rw [hsum]
  rw [Nat.add_mul, Nat.one_mul]
  omega

#print axioms small_multiple_zero
#print axioms bounded_digits_zero
#print axioms eval_scaled_add
#print axioms overflow_residue_excluded
#print axioms overflow_evaluations_excluded
#print axioms sum_digit_budget
#print axioms digit_budget
#print axioms layered_source
#print axioms chain_merge_edge_count
#print axioms half_roles_safe
#print axioms head_tail_defects
#print axioms sharp_cut

end JumpChains52
