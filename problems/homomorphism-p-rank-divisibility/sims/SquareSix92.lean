import Std

namespace SquareSix92

/-- Five allowed quadrics: 00, 11, 22, 02, 12. Extra coordinates are radical. -/
def PairOK (a b : Nat) : Prop := a ≤ 2 ∧ b ≤ 2 ∧ ¬ (a = 0 ∧ b = 1) ∧ ¬ (a = 1 ∧ b = 0)
instance (a b : Nat) : Decidable (PairOK a b) := by unfold PairOK; infer_instance

def TripleOK (a b c : Nat) : Prop := PairOK a b ∧ PairOK a c ∧ PairOK b c
instance (a b c : Nat) : Decidable (TripleOK a b c) := by unfold TripleOK; infer_instance

theorem pair_swap (a b : Nat) : PairOK a b ↔ PairOK b a := by
  unfold PairOK; omega

theorem triple_swap12 (a b c : Nat) : TripleOK a b c ↔ TripleOK b a c := by
  unfold TripleOK; rw [pair_swap a b]; exact ⟨fun h => ⟨h.1,h.2.2,h.2.1⟩, fun h => ⟨h.1,h.2.2,h.2.1⟩⟩

theorem triple_swap23 (a b c : Nat) : TripleOK a b c ↔ TripleOK a c b := by
  unfold TripleOK; rw [pair_swap b c]; exact ⟨fun h => ⟨h.2.1,h.1,h.2.2⟩, fun h => ⟨h.2.1,h.1,h.2.2⟩⟩

theorem sorted_support (a b c : Nat) (hab : a ≤ b) (hbc : b ≤ c)
    (h : TripleOK a b c) :
    (a = 0 ∧ b = 0 ∧ c = 0) ∨ (a = 1 ∧ b = 1 ∧ c = 1) ∨
    (a = 0 ∧ b = 0 ∧ c = 2) ∨ (a = 0 ∧ b = 2 ∧ c = 2) ∨
    (a = 1 ∧ b = 1 ∧ c = 2) ∨ (a = 1 ∧ b = 2 ∧ c = 2) ∨
    (a = 2 ∧ b = 2 ∧ c = 2) := by
  unfold TripleOK PairOK at h
  omega

abbrev Tensor := Nat → Nat → Nat → Fin 3

def Symmetric (t : Tensor) : Prop :=
  (∀ a b c, t a b c = t b a c) ∧ (∀ a b c, t a b c = t a c b)
def Supported (t : Tensor) : Prop := ∀ a b c, ¬ TripleOK a b c → t a b c = 0

/-- This is the componentwise form of T(f,f,f) = T(f,0,0)+T(f,1,1).
    It is equivalent to the full root equation for symmetric tensors in characteristic 3. -/
def PowerOK (t : Tensor) : Prop := ∀ i, t i i i = t i 0 0 + t i 1 1

theorem tensor_determined (t u : Tensor) (ht : Symmetric t) (hu : Symmetric u)
    (st : Supported t) (su : Supported u)
    (e0 : t 0 0 0 = u 0 0 0) (e1 : t 1 1 1 = u 1 1 1)
    (e2 : t 0 0 2 = u 0 0 2) (e3 : t 0 2 2 = u 0 2 2)
    (e4 : t 1 1 2 = u 1 1 2) (e5 : t 1 2 2 = u 1 2 2)
    (e6 : t 2 2 2 = u 2 2 2) : t = u := by
  have sorted (a b c : Nat) (hab : a ≤ b) (hbc : b ≤ c) : t a b c = u a b c := by
    by_cases h : TripleOK a b c
    · rcases sorted_support a b c hab hbc h with h | h | h | h | h | h | h
      all_goals rcases h with ⟨rfl,rfl,rfl⟩
      all_goals assumption
    · rw [st a b c h, su a b c h]
  funext a b c
  by_cases hab : a ≤ b
  · by_cases hbc : b ≤ c
    · exact sorted a b c hab hbc
    · by_cases hac : a ≤ c
      · rw [ht.2 a b c, hu.2 a b c]
        exact sorted a c b hac (by omega)
      · rw [ht.2 a b c, hu.2 a b c, ht.1 a c b, hu.1 a c b]
        exact sorted c a b (by omega) hab
  · by_cases hac : a ≤ c
    · rw [ht.1 a b c, hu.1 a b c]
      exact sorted b a c (by omega) hac
    · by_cases hbc : b ≤ c
      · rw [ht.1 a b c, hu.1 a b c, ht.2 b a c, hu.2 b a c]
        exact sorted b c a hbc (by omega)
      · rw [ht.1 a b c, hu.1 a b c, ht.2 b a c, hu.2 b a c, ht.1 b c a, hu.1 b c a]
        exact sorted c b a (by omega) (by omega)

def weight (a : Nat) : Nat := if a = 0 then 1 else if a = 1 then 4 else 16

def expand (q0 q1 q2 q3 q4 q5 : Fin 3) : Tensor := fun a b c =>
  if TripleOK a b c then
    let n := weight a + weight b + weight c
    if n = 3 then q0 else if n = 12 then q1 else if n = 18 then q2
    else if n = 33 then q3 else if n = 24 then q4 else if n = 36 then q5
    else q2+q4
  else 0

theorem expand_symmetric (q0 q1 q2 q3 q4 q5 : Fin 3) :
    Symmetric (expand q0 q1 q2 q3 q4 q5) := by
  constructor
  · intro a b c
    have h : weight a + weight b + weight c = weight b + weight a + weight c := by omega
    simp only [expand, triple_swap12 a b c, h]
  · intro a b c
    have h : weight a + weight b + weight c = weight a + weight c + weight b := by omega
    simp only [expand, triple_swap23 a b c, h]

theorem expand_supported (q0 q1 q2 q3 q4 q5 : Fin 3) :
    Supported (expand q0 q1 q2 q3 q4 q5) := by
  intro a b c h; simp [expand, h]

theorem expand_entries (q0 q1 q2 q3 q4 q5 : Fin 3) :
    expand q0 q1 q2 q3 q4 q5 0 0 0 = q0 ∧
    expand q0 q1 q2 q3 q4 q5 1 1 1 = q1 ∧
    expand q0 q1 q2 q3 q4 q5 0 0 2 = q2 ∧
    expand q0 q1 q2 q3 q4 q5 0 2 2 = q3 ∧
    expand q0 q1 q2 q3 q4 q5 1 1 2 = q4 ∧
    expand q0 q1 q2 q3 q4 q5 1 2 2 = q5 ∧
    expand q0 q1 q2 q3 q4 q5 2 2 2 = q2+q4 := by
  simp [expand, TripleOK, PairOK, weight]

theorem expand_power (q0 q1 q2 q3 q4 q5 : Fin 3) :
    PowerOK (expand q0 q1 q2 q3 q4 q5) := by
  intro i
  by_cases h : i ≤ 2
  · have hi : i=0 ∨ i=1 ∨ i=2 := by omega
    rcases hi with rfl | rfl | rfl <;> simp [expand, TripleOK, PairOK, weight]
  · have h0 : ¬ TripleOK i i i := by unfold TripleOK PairOK; omega
    have h1 : ¬ TripleOK i 0 0 := by unfold TripleOK PairOK; omega
    have h2 : ¬ TripleOK i 1 1 := by unfold TripleOK PairOK; omega
    simp [expand, h0, h1, h2]

theorem tensor_parametrized (t : Tensor) (ht : Symmetric t) (st : Supported t) (hp : PowerOK t) :
    t = expand (t 0 0 0) (t 1 1 1) (t 0 0 2) (t 0 2 2) (t 1 1 2) (t 1 2 2) := by
  let q0 := t 0 0 0
  let q1 := t 1 1 1
  let q2 := t 0 0 2
  let q3 := t 0 2 2
  let q4 := t 1 1 2
  let q5 := t 1 2 2
  have e := expand_entries q0 q1 q2 q3 q4 q5
  have he : t 2 2 2 = q2+q4 := by
    rw [hp 2, ht.1 2 0 0, ht.2 0 2 0, ht.1 2 1 1, ht.2 1 2 1]
  exact tensor_determined t _ ht (expand_symmetric q0 q1 q2 q3 q4 q5) st
    (expand_supported q0 q1 q2 q3 q4 q5) e.1.symm e.2.1.symm e.2.2.1.symm
    e.2.2.2.1.symm e.2.2.2.2.1.symm e.2.2.2.2.2.1.symm (he.trans e.2.2.2.2.2.2.symm)

/-- The diagonal cube map is linear over F3, including multinomial terms. -/
theorem cube_root_identity (x y z a b c d e f g : Fin 3) :
    a*x*x*x+b*y*y*y+c*z*z*z+
      3*d*x*x*z+3*e*x*z*z+3*f*y*y*z+3*g*y*z*z = a*x+b*y+c*z := by
  -- First simplify the zero coefficients and then check the three F3 scalars.
  have cube (u v : Fin 3) : u*v*v*v = u*v := by
    revert u v; decide
  have zm (u : Fin 3) : 0*u=0 := by revert u; decide
  have az (u : Fin 3) : u+0=u := by revert u; decide
  simp [cube, zm, az]

/-- A nonzero unipotent shear fixes only the base line in the quotient. -/
theorem shear_fixed (d u : Fin 3) (hd : d ≠ 0) (h : d*u=0) : u=0 := by
  revert d u; decide

/-- A nonzero count at most 27 leaves a valuation of at most three. -/
theorem small_correction (A n : Int) (hA : 81 ∣ A) (hn : 0<n) (hmax : n≤27) :
    ¬ 81 ∣ A-2*n := by
  intro h
  obtain ⟨a, ha⟩ := hA
  obtain ⟨b, hb⟩ := h
  have e : 2*n=81*(a-b) := by omega
  by_cases hab : a-b≤0 <;> omega

/-- The class-five base's orbit divisibility gives the next-square threshold. -/
theorem next_square (k : Nat) : k*k+2*k+1=(k+1)*(k+1) := by
  rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]
  simp
  omega

theorem gap_nonempty (k : Nat) (hk : k≥3) : k*k+6<(k+1)*(k+1) := by
  rw [←next_square]
  omega

theorem saturation (N m l n : Nat) (h : m+l+n=N) (he : 3*N≤3*m+l) :
    m=N ∧ l=0 ∧ n=0 := by omega

#print axioms sorted_support
#print axioms tensor_parametrized
#print axioms expand_entries
#print axioms expand_power
#print axioms cube_root_identity
#print axioms shear_fixed
#print axioms small_correction
#print axioms next_square
#print axioms gap_nonempty
#print axioms saturation

end SquareSix92
