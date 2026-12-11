import Std

namespace SupportReview60

/-- Pascal coefficients, with no imported combinatorial theorem. -/
def binom : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _ + 1 => 0
  | _ + 1, 0 => 1
  | n + 1, j + 1 => binom n j + binom n (j+1)

theorem binom_zero (n : Nat) : binom n 0 = 1 := by cases n <;> rfl

theorem binom_pos_iff (n j : Nat) : 0 < binom n j ↔ j ≤ n := by
  induction n generalizing j with
  | zero => cases j <;> simp [binom]
  | succ n ih =>
    cases j with
    | zero => simp [binom]
    | succ j =>
      simp only [binom]
      have h₁ := ih j
      have h₂ := ih (j+1)
      omega

/-- Coefficients of (q^(k+1/2)+q^(-k-1/2))/(q^(1/2)+q^(-1/2))
    in y=q+q^(-1)-2. The Laurent-polynomial identification uses the
    following recurrence and its two initial rows. -/
def D (k j : Nat) : Nat := binom (k+j) (2*j)

theorem D_const (k : Nat) : D k 0 = 1 := by simp [D, binom_zero]

theorem D_pos_iff (k j : Nat) : 0 < D k j ↔ j ≤ k := by
  unfold D
  rw [binom_pos_iff]
  omega

theorem D_zero_row (j : Nat) : D 0 j = if j = 0 then 1 else 0 := by
  by_cases h : j = 0
  · subst j; simp [D_const]
  · have hh := D_pos_iff 0 j
    simp [h]
    omega

theorem D_one_row (j : Nat) : D 1 j = if j ≤ 1 then 1 else 0 := by
  by_cases h : j ≤ 1
  · have hj : j = 0 ∨ j = 1 := by omega
    rcases hj with hj | hj <;> subst j <;> decide
  · have hh := D_pos_iff 1 j
    simp [h]
    omega

/-- D_{k+2}+D_k=(2+y)D_{k+1} coefficientwise, positive degrees. -/
theorem D_recurrence (k j : Nat) :
    D (k+2) (j+1) + D k (j+1) =
      2 * D (k+1) (j+1) + D (k+1) j := by
  unfold D
  have h1 : k+2+(j+1) = (k+j+2)+1 := by omega
  have h2 : k+1+(j+1) = (k+j+1)+1 := by omega
  have h3 : k+(j+1) = k+j+1 := by omega
  have h4 : k+1+j = k+j+1 := by omega
  have h5 : 2*(j+1) = (2*j+1)+1 := by omega
  rw [h1,h2,h3,h4,h5]
  have c : binom (k+j+2+1) (2*j+1+1) =
      binom (k+j+2) (2*j+1) + binom (k+j+2) (2*j+1+1) := by
    rw [binom]
  rw [c]
  -- Expand two intermediate Pascal entries only, not the remaining base row.
  have a : binom (k+j+2) (2*j+1+1) =
       binom (k+j+1) (2*j+1) + binom (k+j+1) (2*j+1+1) := by
    change binom ((k+j+1)+1) ((2*j+1)+1) = _
    rw [binom]
  have b : binom (k+j+2) (2*j+1) =
       binom (k+j+1) (2*j) + binom (k+j+1) (2*j+1) := by
    change binom ((k+j+1)+1) (2*j+1) = _
    rw [binom]
  rw [a,b]
  omega

/-- Strict coefficient support of the even-imbalance factor (twice the
    normalized factor). Handle d=0 separately as the constant 2. -/
def C (k j : Nat) : Nat :=
  match k with
  | 0 => if j = 0 then 2 else 0
  | k+1 => D (k+1) j + D k j

theorem C_const (k : Nat) : C k 0 = 2 := by cases k <;> simp [C,D_const]

theorem C_pos_iff (k j : Nat) : 0 < C k j ↔ j ≤ k := by
  cases k with
  | zero => by_cases h : j=0 <;> simp [C,h]
  | succ k =>
    have h₁ := D_pos_iff (k+1) j
    have h₂ := D_pos_iff k j
    simp only [C]
    omega

/-- Direct rooted partition: for a nonempty original subgame, exactly one
    root orientation has the root absent, and the other has it present. -/
theorem unique_root_present (absent present : Bool → Prop) (a : Bool)
    (ha : ∀ b, absent b ↔ b = a)
    (hp : ∀ b, present b ↔ ¬ absent b) :
    ∃ b, present b ∧ ∀ c, present c → c = b := by
  refine ⟨!a, ?_, ?_⟩
  · rw [hp,ha]; cases a <;> decide
  · intro c hc
    have hh : c ≠ a := by simpa only [hp,ha] using hc
    cases a <;> cases c <;> simp_all

def altSign (i : Nat) : Int := if i % 2 = 0 then 1 else -1

def altsum : Nat → Int
  | 0 => 0
  | n+1 => altsum n + altSign n

theorem altsum_parity (n : Nat) : altsum n = if n%2=0 then 0 else 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    by_cases h : n%2=0
    · have h' : (n+1)%2 ≠ 0 := by omega
      simp [altsum,ih,altSign,h,h']
    · have h' : (n+1)%2=0 := by omega
      simp [altsum,ih,altSign,h,h']

/-- Prefix-sum row of the transitive skew matrix on the alternating vector. -/
theorem transitive_kernel_row (m i : Nat) (hm : m%2=1) :
    altsum m - altsum i - altsum (i+1) = 0 := by
  have hm' : m%2 ≠ 0 := by omega
  by_cases h : i%2=0
  · have h' : (i+1)%2 ≠ 0 := by omega
    simp [altsum_parity,hm',h,h']
  · have h' : (i+1)%2=0 := by omega
    simp [altsum_parity,hm',h,h']

/-- When selected vertices are deleted, the external signs in a perfectly
    alternating switched order alternate in the remaining order. -/
theorem external_sign (j r : Nat) (hr : r ≤ j) :
    altSign j * altSign r = altSign (j-r) := by
  by_cases hj : j%2=0 <;> by_cases hr' : r%2=0
  · have h : (j-r)%2=0 := by omega
    simp [altSign,hj,hr',h]
  · have h : (j-r)%2 ≠ 0 := by omega
    simp [altSign,hj,hr',h]
  · have h : (j-r)%2 ≠ 0 := by omega
    simp [altSign,hj,hr',h]
  · have h : (j-r)%2=0 := by omega
    simp [altSign,hj,hr',h]

def switchedArc (i j : Nat) : Int :=
  altSign i * (if i < j then 1 else -1) * altSign j

def circGap (m i j : Nat) : Nat := if i < j then j-i else m+j-i

/-- Odd alternating transitive sets switch to the even-step carousel. -/
theorem switch_carousel (m i j : Nat) (hm : m%2=1) (hi : i<m) (hj : j<m)
    (hij : i≠j) : switchedArc i j = 1 ↔ circGap m i j % 2=0 := by
  by_cases h : i<j <;> by_cases hi' : i%2=0 <;> by_cases hj' : j%2=0 <;>
    simp [switchedArc,altSign,circGap,h,hi',hj'] <;> omega

/-- The gap really is a nonzero residue below m. -/
theorem circGap_range (m i j : Nat) (hi : i<m) (hj : j<m) (hij : i≠j) :
    0 < circGap m i j ∧ circGap m i j < m := by
  by_cases h : i<j <;> simp [circGap,h] <;> omega

#print axioms binom_pos_iff
#print axioms D_const
#print axioms D_pos_iff
#print axioms D_zero_row
#print axioms D_one_row
#print axioms D_recurrence
#print axioms C_const
#print axioms C_pos_iff
#print axioms unique_root_present
#print axioms altsum_parity
#print axioms transitive_kernel_row
#print axioms external_sign
#print axioms switch_carousel
#print axioms circGap_range

end SupportReview60
