import Std

set_option warningAsError true

namespace BinaryRunFPT56

def heavy (k : Nat) : Nat := 2*k+1
def light (k : Nat) (odd : Bool) : Nat := 4*k+(if odd then 2 else 0)+1

theorem even_preference (k : Nat) : 2*heavy k = light k false + 1 := by
  simp [heavy, light]
  omega

theorem odd_preference (k : Nat) : light k true = 2*heavy k + 1 := by
  simp [heavy, light]
  omega

theorem light_pseudo_bound (k : Nat) (b : Bool) : light k b ≤ 3*heavy k := by
  cases b <;> simp [heavy, light] <;> omega

def normalized (k : Nat) (odd toHeavy : Bool) : Int :=
  if toHeavy then 2*(heavy k : Int) else (light k odd : Int)

def gain (odd toHeavy : Bool) : Int :=
  if toHeavy then if odd then -1 else 1 else 0

theorem normalized_identity (k : Nat) (odd toHeavy : Bool) :
    normalized k odd toHeavy = (light k odd : Int) + gain odd toHeavy := by
  cases odd <;> cases toHeavy <;> simp [normalized, gain, heavy, light] <;> omega

def baseMass : List (Nat × Bool × Bool) → Int
  | [] => 0
  | (k, b, _) :: xs => (light k b : Int) + baseMass xs

def normMass : List (Nat × Bool × Bool) → Int
  | [] => 0
  | (k, b, h) :: xs => normalized k b h + normMass xs

def totalGain : List (Nat × Bool × Bool) → Int
  | [] => 0
  | (_, b, h) :: xs => gain b h + totalGain xs

theorem mass_identity (xs : List (Nat × Bool × Bool)) :
    normMass xs = baseMass xs + totalGain xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rcases x with ⟨k,b,h⟩
    simp [normMass, baseMass, totalGain, normalized_identity, ih]
    omega

theorem heavy_complement (m k : Nat) (hk : k < m) :
    heavy k + heavy (m-1-k) = 2*m := by
  simp [heavy]
  omega

theorem light_odd_complement (m k : Nat) (hk : k < m) :
    light k true + light (m-1-k) true = 4*m+2 := by
  simp [light]
  omega

theorem pair_index_interval (N z : Int) (_hN : 0 ≤ N)
    (_hz : 0 ≤ z) (_hz2 : z ≤ 2*N) :
    ∀ x : Int, max 0 (z-N) ≤ x → x ≤ min N ((z-1)/2) →
      0 ≤ x ∧ x < z-x ∧ z-x ≤ N := by
  intro x hx hy
  omega

-- A pair-sum candidate count bound, written using integer intervals.
theorem pair_count_bound (N z Q : Int) (hQ : 0 ≤ Q)
    (hl : Q ≤ z) (hu : Q ≤ 2*N-z) :
    Q/2 ≤ min N ((z-1)/2) - max 0 (z-N) + 1 := by
  omega

theorem residue_pick (P K b : Nat) (hP : 0 < P) (hK : K ≤ P) (hb : K ≤ b)
    (hr : 0 < b%P) :
    let r := b%P
    let D := if K ≤ r then r else r+P
    K ≤ D ∧ D < P+K ∧ D ≤ b ∧ D%P = r := by
  dsimp
  have hlt : b%P < P := Nat.mod_lt _ hP
  have hdec : b%P + P*(b/P) = b := Nat.mod_add_div _ _
  split <;> rename_i hh
  · simp
    omega
  · have hq : 0 < b/P := by
      by_cases he : b/P=0
      · simp [he] at hdec
        omega
      · exact Nat.pos_of_ne_zero he
    have hmul : P ≤ P*(b/P) := by
      have ht := Nat.mul_le_mul_left P (show 1 ≤ b/P by omega)
      simpa using ht
    simp
    omega

-- Four possible numbers of exceptional items suffice for both progressions.
theorem residue_count_2 (D : Nat) : ∃ j : Nat, 2 ≤ j ∧ j ≤ 5 ∧ j%2 = D%2 := by
  refine ⟨2+D%2, ?_, ?_, ?_⟩ <;> omega

theorem residue_count_4 (D : Nat) : ∃ j : Nat, 2 ≤ j ∧ j ≤ 5 ∧ (3*j)%4 = D%4 := by
  by_cases h0 : D%4=0
  · exact ⟨4, by decide, by decide, by omega⟩
  by_cases h1 : D%4=1
  · exact ⟨3, by decide, by decide, by omega⟩
  by_cases h2 : D%4=2
  · exact ⟨2, by decide, by decide, by omega⟩
  exact ⟨5, by decide, by decide, by omega⟩

-- If a square-root lower count is missed by at most 10p, excess mass
-- above the minimum e^2 is at most 21pe once e>=100p.
theorem excess_bound (p e tau : Nat) (he : 100*p ≤ e)
    (ht : tau ≤ (e+10*p)*(e+10*p)) : tau ≤ e*e+21*p*e := by
  have hm : 100*(p*p) ≤ p*e := by
    calc
      100*(p*p) = p*(100*p) := by ac_rfl
      _ ≤ p*e := Nat.mul_le_mul_left p he
  have hcross : e*(10*p) = 10*(p*e) := by ac_rfl
  have hcross2 : (10*p)*e = 10*(p*e) := by ac_rfl
  have hsquare : (10*p)*(10*p) = 100*(p*p) := by
    calc
      (10*p)*(10*p) = (10*10)*(p*p) := by ac_rfl
      _ = _ := by rfl
  have h21 : 21*p*e = 21*(p*e) := by ac_rfl
  calc
    tau ≤ (e+10*p)*(e+10*p) := ht
    _ = e*e+20*(p*e)+100*(p*p) := by
      simp only [Nat.add_mul, Nat.mul_add, hcross, hcross2, hsquare]
      omega
    _ ≤ e*e+21*p*e := by omega

end BinaryRunFPT56

#print axioms BinaryRunFPT56.even_preference
#print axioms BinaryRunFPT56.odd_preference
#print axioms BinaryRunFPT56.light_pseudo_bound
#print axioms BinaryRunFPT56.normalized_identity
#print axioms BinaryRunFPT56.mass_identity
#print axioms BinaryRunFPT56.heavy_complement
#print axioms BinaryRunFPT56.light_odd_complement
#print axioms BinaryRunFPT56.pair_index_interval
#print axioms BinaryRunFPT56.pair_count_bound
#print axioms BinaryRunFPT56.residue_pick
#print axioms BinaryRunFPT56.residue_count_2
#print axioms BinaryRunFPT56.residue_count_4
#print axioms BinaryRunFPT56.excess_bound
