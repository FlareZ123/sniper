import Std

set_option autoImplicit false
namespace SpikeSource62

/-- Indicator of membership of a leg of a doubled pair. -/
def bit (b : Bool) : Nat := if b then 1 else 0

/-- Coefficient of 1 in the independent basis (1,u_1,...,u_r)
    of the sum of a selection of (u_i,1-u_i). -/
def constCoeff (s : List (Bool × Bool)) : Nat := s.countP Prod.snd

/-- Literal coefficientwise zero condition in F_p. The u_i coefficient
    is bit(a)-bit(b), zero iff the two bits have equal residues. -/
def zeroSum (p : Nat) (s : List (Bool × Bool)) : Prop :=
  constCoeff s % p = 0 ∧ ∀ x ∈ s, bit x.1 % p = bit x.2 % p

theorem pair_coeff_iff (p : Nat) (hp : 2 ≤ p) (a b : Bool) :
    bit a % p = bit b % p ↔ a = b := by
  have h1 : 1 % p = 1 := Nat.mod_eq_of_lt (by omega)
  cases a <;> cases b <;> simp [bit,h1]

theorem count_le (s : List (Bool × Bool)) : constCoeff s ≤ s.length :=
  List.countP_le_length

theorem count_eq_zero_iff (s : List (Bool × Bool)) :
    constCoeff s = 0 ↔ ∀ x ∈ s, x.2 = false := by
  rw [constCoeff, List.countP_eq_zero]
  simp

theorem count_eq_length_iff (s : List (Bool × Bool)) :
    constCoeff s = s.length ↔ ∀ x ∈ s, x.2 = true :=
  List.countP_eq_length

theorem count_mod_iff (p k : Nat) (hp : 2 ≤ p) (hk : k ≤ p+1) :
    k % p = 0 ↔ k = 0 ∨ k = p := by
  constructor
  · intro h
    by_cases hlt : k < p
    · rw [Nat.mod_eq_of_lt hlt] at h
      exact Or.inl h
    · have hge : k ≥ p := by omega
      rw [Nat.mod_eq_sub_mod hge, Nat.mod_eq_of_lt (by omega : k-p < p)] at h
      exact Or.inr (by omega)
  · intro h
    rcases h with rfl | rfl <;> simp

theorem doubled_zero_iff (p : Nat) (hp : 2 ≤ p) (s : List (Bool × Bool))
    (hs : s.length = p+1) :
    zeroSum p s ↔ (∀ x ∈ s, x.1 = x.2) ∧
      (constCoeff s = 0 ∨ constCoeff s = p) := by
  unfold zeroSum
  have h := count_le s
  rw [hs] at h
  rw [count_mod_iff p (constCoeff s) hp h]
  constructor
  · intro ⟨h0,h1⟩
    exact ⟨fun x hx => (pair_coeff_iff p hp x.1 x.2).mp (h1 x hx), h0⟩
  · intro ⟨h0,h1⟩
    exact ⟨h1, fun x hx => (pair_coeff_iff p hp x.1 x.2).mpr (h0 x hx)⟩

/-- All pairs except pair j selected. -/
def exceptPair (r j : Nat) : List (Bool × Bool) :=
  (List.range r).map (fun i => (i != j, i != j))

theorem exceptPair_count (r j : Nat) (hj : j < r) :
    constCoeff (exceptPair r j) = r-1 := by
  induction r with
  | zero => omega
  | succ r ih =>
    rw [exceptPair, List.range_succ, List.map_append]
    change constCoeff (exceptPair r j ++ [(r != j,r != j)]) = _
    rw [constCoeff, List.countP_append]
    change constCoeff (exceptPair r j) + _ = _
    by_cases h : j = r
    · subst j
      have hall : ∀ x ∈ exceptPair r r, x.2 = true := by
        intro x hx
        simp [exceptPair] at hx
        obtain ⟨i,hi, rfl⟩ := hx
        simp
        omega
      have hh := (count_eq_length_iff (exceptPair r r)).mpr hall
      have hl : (exceptPair r r).length = r := by simp [exceptPair]
      rw [hl] at hh
      simp [hh]
    · have hlt : j < r := by omega
      have hi := ih hlt
      have hrj : r ≠ j := Ne.symm h
      simp [hrj, hi]
      omega

theorem complement_dependent (p j : Nat) (hp : 2 ≤ p) (hj : j < p+1) :
    zeroSum p (exceptPair (p+1) j) := by
  apply (doubled_zero_iff p hp _ (by simp [exceptPair])).mpr
  refine ⟨?_, Or.inr ?_⟩
  · intro x hx
    simp [exceptPair] at hx
    obtain ⟨i, hi, rfl⟩ := hx
    rfl
  · rw [exceptPair_count _ _ hj]
    omega

theorem full_independent (p : Nat) (hp : 2 ≤ p) :
    ¬ zeroSum p (List.replicate (p+1) (true,true)) := by
  intro h
  have h' := (doubled_zero_iff p hp _ (by simp)).mp h
  have hc : constCoeff (List.replicate (p+1) (true,true)) = p+1 := by
    have hh := (count_eq_length_iff (List.replicate (p+1) (true,true))).mpr (by simp)
    simpa using hh
  omega

/-- Actual coordinatewise integer indicator identity, counted over all
    omitted-pair indices. Either leg of fixed pair i has the same indicator. -/
theorem complement_identity (p i : Nat) (hi : i < p+1) :
    ((List.range (p+1)).countP (fun j => j != i)) = p := by
  have h := exceptPair_count (p+1) i hi
  simpa [constCoeff,exceptPair,List.countP_map,Function.comp_def] using h

#print axioms pair_coeff_iff
#print axioms doubled_zero_iff
#print axioms complement_dependent
#print axioms full_independent
#print axioms complement_identity

end SpikeSource62
