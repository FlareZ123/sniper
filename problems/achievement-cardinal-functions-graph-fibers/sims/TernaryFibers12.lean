import Std
import Std.Tactic

namespace TernaryFibers12

-- At an ordinary ternary digit a, p and q are entering/leaving carries.
-- The redundant digit is 3*p+a-q, and must lie in {0,1,2,3}.
def Step (a p q : Nat) : Prop :=
  a ≤ 2 ∧ p ≤ 1 ∧ q ≤ 1 ∧ q ≤ 3*p+a ∧ 3*p+a ≤ q+3

def Path (a c : Nat → Nat) : Prop := c 0 = 0 ∧ ∀ n, Step (a n) (c n) (c (n+1))

theorem table (a p q : Nat) : Step a p q ↔
    (a=0 ∧ ((p=0 ∧ q=0) ∨ (p=1 ∧ (q=0 ∨ q=1)))) ∨
    (a=1 ∧ ((p=0 ∧ (q=0 ∨ q=1)) ∨ (p=1 ∧ q=1))) ∨
    (a=2 ∧ p=0 ∧ (q=0 ∨ q=1)) := by
  unfold Step; omega

theorem digit_bound {a p q : Nat} (h : Step a p q) :
    3*p+a-q ≤ 3 ∧ 3*p+a = (3*p+a-q)+q := by
  unfold Step at h; omega

theorem digit_unique {a p q d e : Nat} (h : 3*p+a=d+q) (h' : 3*p+a=e+q) : d=e := by omega

theorem carry_bound {a c : Nat → Nat} (h : Path a c) (n : Nat) : c n ≤ 1 := (h.2 n).2.1

theorem zero_path (a : Nat → Nat) (ha : ∀ n, a n ≤ 2) : Path a (fun _ => 0) := by
  refine ⟨rfl, ?_⟩; intro n; have h := ha n; unfold Step; dsimp; omega

theorem zero_decreases {a p q : Nat} (h : Step a p q) (ha : a=0) : q≤p := by
  unfold Step at h; omega

theorem one_increases {a p q : Nat} (h : Step a p q) (ha : a=1) : p≤q := by
  unfold Step at h; omega

theorem nonzero_from_one {a p q : Nat} (h : Step a p q) (ha : a≠0) (hp : p=1) : q=1 ∧ a=1 := by
  unfold Step at h; omega

theorem zero_tail_decreases {a c : Nat → Nat} (hc : Path a c) (N : Nat)
    (ha : ∀ n, N≤n → a n=0) : ∀ k, c (N+k+1) ≤ c (N+k) := by
  intro k; exact zero_decreases (hc.2 (N+k)) (ha (N+k) (by omega))

theorem one_tail_increases {a c : Nat → Nat} (hc : Path a c) (N : Nat)
    (ha : ∀ n, N≤n → a n=1) : ∀ k, c (N+k) ≤ c (N+k+1) := by
  intro k; exact one_increases (hc.2 (N+k)) (ha (N+k) (by omega))

theorem persists_one {a c : Nat → Nat} (hc : Path a c) (N : Nat)
    (ha : ∀ n, N≤n → a n≠0) (hstart : c N=1) : ∀ k, c (N+k)=1 := by
  intro k; induction k with
  | zero => simpa using hstart
  | succ k ih => exact (nonzero_from_one (hc.2 (N+k)) (ha (N+k) (by omega)) ih).1

theorem forced_zero_tail {a c : Nat → Nat} (hc : Path a c) (N : Nat)
    (hnozero : ∀ n, N≤n → a n≠0) (htwo : ∀ n, ∃ m, n≤m ∧ a m=2) :
    ∀ n, N≤n → c n=0 := by
  intro n hn
  have hb := carry_bound hc n
  by_cases h : c n=0
  · exact h
  have hs : c n=1 := by omega
  obtain ⟨m,hm,ha⟩ := htwo n
  have hp := persists_one hc n (fun k hk => hnozero k (by omega)) hs (m-n)
  have he : n+(m-n)=m := by omega
  rw [he] at hp
  have hx := nonzero_from_one (hc.2 m) (hnozero m (by omega)) hp
  omega

-- A tail with a single monotonicity direction and values 0,1 is
-- determined by the start value and the possible position of a switch.
theorem monotone_up {c : Nat → Nat} (h : ∀ k, c k≤c (k+1)) (n : Nat) :
    ∀ k, c n≤c (n+k) := by
  intro k; induction k with
  | zero => simp
  | succ k ih => exact Nat.le_trans ih (h (n+k))

theorem monotone_down {c : Nat → Nat} (h : ∀ k, c (k+1)≤c k) (n : Nat) :
    ∀ k, c (n+k)≤c n := by
  intro k; induction k with
  | zero => simp
  | succ k ih => exact Nat.le_trans (h (n+k)) ih

theorem unique_up_switch {c : Nat → Nat} (h : ∀ k, c k≤c (k+1))
    {i j : Nat} (hi : c i=0 ∧ c (i+1)=1) (hj : c j=0 ∧ c (j+1)=1) : i=j := by
  by_cases hij : i=j
  · exact hij
  have hcases : i<j ∨ j<i := by omega
  rcases hcases with hlt | hlt
  · have hh := monotone_up h (i+1) (j-(i+1)); have he : i+1+(j-(i+1))=j := by omega
    rw [he] at hh; omega
  · have hh := monotone_up h (j+1) (i-(j+1)); have he : j+1+(i-(j+1))=i := by omega
    rw [he] at hh; omega

theorem unique_down_switch {c : Nat → Nat} (h : ∀ k, c (k+1)≤c k)
    {i j : Nat} (hi : c i=1 ∧ c (i+1)=0) (hj : c j=1 ∧ c (j+1)=0) : i=j := by
  by_cases hij : i=j
  · exact hij
  have hcases : i<j ∨ j<i := by omega
  rcases hcases with hlt | hlt
  · have hh := monotone_down h (i+1) (j-(i+1)); have he : i+1+(j-(i+1))=j := by omega
    rw [he] at hh; omega
  · have hh := monotone_down h (j+1) (i-(j+1)); have he : j+1+(i-(j+1))=i := by omega
    rw [he] at hh; omega

-- Every occurrence of a nonzero digit immediately followed by zero
-- permits an independent carry pulse 0 -> 1 -> 0.
def Eligible (a : Nat → Nat) (i : Nat) : Prop := a i ≠ 0 ∧ a (i+1)=0

instance (a : Nat → Nat) (i : Nat) : Decidable (Eligible a i) := by
  unfold Eligible; infer_instance

theorem eligible_disjoint {a : Nat → Nat} {i : Nat} (h : Eligible a i) : ¬ Eligible a (i+1) := by
  intro h'; exact h'.1 h.2

def pulse (a : Nat → Nat) (b : Nat → Bool) : Nat → Nat
  | 0 => 0
  | n+1 => if Eligible a n ∧ b n=true then 1 else 0

theorem pulse_path {a : Nat → Nat} (ha : ∀ n, a n≤2) (b : Nat → Bool) : Path a (pulse a b) := by
  refine ⟨rfl, ?_⟩
  intro n
  cases n with
  | zero =>
    have hb := ha 0
    simp only [pulse]
    split
    · rename_i h; have hn := h.1.1; unfold Step; omega
    · unfold Step; omega
  | succ n =>
    have hb := ha (n+1)
    simp only [pulse]
    split <;> split
    · rename_i h h'; have hbad := eligible_disjoint h.1 h'.1; contradiction
    · rename_i h h'; have hz := h.1.2; unfold Step; omega
    · rename_i h h'; have hn := h'.1.1; unfold Step; omega
    · unfold Step; omega

theorem pulse_detect {a : Nat → Nat} {b b' : Nat → Bool} {i : Nat}
    (h : Eligible a i) (hp : pulse a b (i+1)=pulse a b' (i+1)) : b i=b' i := by
  simp [pulse,h] at hp
  cases h1 : b i <;> cases h2 : b' i <;> simp_all

theorem unbounded_eligible {a : Nat → Nat}
    (hz : ∀ n, ∃ m, n≤m ∧ a m=0) (hnz : ∀ n, ∃ m, n≤m ∧ a m≠0) :
    ∀ n, ∃ i, n≤i ∧ Eligible a i := by
  intro n
  apply Classical.byContradiction
  intro h
  obtain ⟨m,hm,hnm⟩ := hnz n
  have hnonzero : ∀ k, a (m+k)≠0 := by
    intro k; induction k with
    | zero => simpa using hnm
    | succ k ih =>
      intro hzero
      apply h
      exact ⟨m+k,by omega,ih,by simpa [Nat.add_assoc] using hzero⟩
  obtain ⟨l,hl,hzero⟩ := hz m
  have he : m+(l-m)=l := by omega
  have hnn := hnonzero (l-m)
  rw [he] at hnn
  exact hnn hzero

-- Explicit countably many paths for an eventual-one tail: delay one
-- transition from carry 0 to carry 1 until any chosen index k.
def rising (k n : Nat) : Nat := if n≤k then 0 else 1

theorem rising_path {a : Nat → Nat} (ha : ∀ n, a n≤2) {k : Nat}
    (hone : ∀ n, k≤n → a n=1) : Path a (rising k) := by
  refine ⟨by simp [rising], ?_⟩
  intro n; have hb := ha n
  by_cases hn : n<k
  · have h1 : n≤k := by omega
    have h2 : n+1≤k := by omega
    simp only [rising, ite_eq_left h1, ite_eq_left h2]; unfold Step; omega
  · have hh := hone n (by omega)
    unfold rising
    split <;> split <;> unfold Step <;> omega

theorem rising_injective {k l : Nat} (h : rising k = rising l) : k=l := by
  by_cases he : k=l
  · exact he
  have hcases : k<l ∨ l<k := by omega
  rcases hcases with hlt | hlt
  · have h' := congrFun h (k+1); have h1 : ¬ k+1≤k := by omega
    have h2 : k+1≤l := by omega
    simp [rising,h1,h2] at h'
  · have h' := congrFun h (l+1); have h1 : l+1≤k := by omega
    have h2 : ¬ l+1≤l := by omega
    simp [rising,h1,h2] at h'

-- If a final nonzero ordinary digit is at j, the path can enter
-- carry 1 there and leave it at any later digit k.
def falling (j k n : Nat) : Nat := if j<n ∧ n≤k then 1 else 0

theorem falling_path {a : Nat → Nat} (ha : ∀ n, a n≤2) {j k : Nat}
    (hj : a j≠0) (hk : j<k) (hz : ∀ n, j<n → a n=0) : Path a (falling j k) := by
  refine ⟨by simp [falling], ?_⟩
  intro n; have hb := ha n
  have hh : n<j ∨ n=j ∨ j<n := by omega
  rcases hh with hn | he | hn
  · unfold falling; split <;> split <;> unfold Step <;> omega
  · subst n; unfold falling; split <;> split <;> unfold Step <;> omega
  · have hzero := hz n hn
    unfold falling; split <;> split <;> unfold Step <;> omega

theorem falling_injective {j k l : Nat} (hk : j<k) (hl : j<l)
    (h : falling j k = falling j l) : k=l := by
  by_cases he : k=l
  · exact he
  have hcases : k<l ∨ l<k := by omega
  rcases hcases with hlt | hlt
  · have h' := congrFun h (k+1); have h1 : ¬ (j<k+1 ∧ k+1≤k) := by omega
    have h2 : j<k+1 ∧ k+1≤l  := by omega
    simp [falling,h2] at h'
  · have h' := congrFun h (l+1); have h1 : j<l+1 ∧ l+1≤k := by omega
    have h2 : ¬ (j<l+1 ∧ l+1≤l)  := by omega
    simp [falling,h1] at h'

-- Exact finite-prefix carry equation, compatible with the real tail bound.
def code (a : Nat → Nat) : Nat → Int
  | 0 => 0
  | n+1 => 3*code a n + Int.ofNat (a n)

def redundant (a c : Nat → Nat) (n : Nat) : Nat := 3*c n+a n-c (n+1)

theorem redundant_valid {a c : Nat → Nat} (hc : Path a c) (n : Nat) :
    redundant a c n≤3 ∧ 3*c n+a n=redundant a c n+c (n+1) := digit_bound (hc.2 n)

theorem carry_prefix {a c : Nat → Nat} (hc : Path a c) : ∀ n,
    code a n-code (redundant a c) n = Int.ofNat (c n) := by
  intro n; induction n with
  | zero => simp [code,hc.1]
  | succ n ih =>
    have hh := (redundant_valid hc n).2
    simp only [code, Int.ofNat_eq_natCast] at *; omega

-- A quarter shift of a number in the grid m/(2*3^n), after
-- multiplication by 3^n, has odd numerator over 4.
theorem pow_three_odd (n : Nat) : 3^n % 2 = 1 := by
  induction n with
  | zero => decide
  | succ n ih => rw [Nat.pow_succ]; omega

theorem quarter_numerator (m : Int) (n : Nat) :
    (2*m+Int.ofNat (3^n)) % 4=1 ∨ (2*m+Int.ofNat (3^n)) % 4=3 := by
  have h := pow_three_odd n
  simp only [Int.ofNat_eq_natCast]
  omega

theorem negative_quarter_numerator (m : Int) (n : Nat) :
    (2*m-Int.ofNat (3^n)) % 4=1 ∨ (2*m-Int.ofNat (3^n)) % 4=3 := by
  have h := pow_three_odd n
  simp only [Int.ofNat_eq_natCast]
  omega

#print axioms table
#print axioms digit_bound
#print axioms digit_unique
#print axioms zero_path
#print axioms zero_tail_decreases
#print axioms one_tail_increases
#print axioms persists_one
#print axioms forced_zero_tail
#print axioms unique_up_switch
#print axioms unique_down_switch
#print axioms eligible_disjoint
#print axioms pulse_path
#print axioms pulse_detect
#print axioms unbounded_eligible
#print axioms rising_path
#print axioms rising_injective
#print axioms falling_path
#print axioms falling_injective
#print axioms redundant_valid
#print axioms carry_prefix
#print axioms pow_three_odd
#print axioms quarter_numerator
#print axioms negative_quarter_numerator
end TernaryFibers12
