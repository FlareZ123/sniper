import Std

set_option warningAsError true
namespace BinomialRank91

/-- A finite collection with a nonzero coefficient has a maximal-degree nonzero coefficient. -/
theorem exists_max_support {I : Type} {p : Nat} [NeZero p]
    (l : List I) (a : I → Fin p) (deg : I → Nat)
    (h : ∃ i ∈ l, a i ≠ 0) :
    ∃ i ∈ l, a i ≠ 0 ∧ ∀ j ∈ l, a j ≠ 0 → deg j ≤ deg i := by
  induction l with
  | nil => simp at h
  | cons i l ih =>
    by_cases htail : ∃ j ∈ l, a j ≠ 0
    · obtain ⟨j, hj, hj0, hjmax⟩ := ih htail
      by_cases hi0 : a i = 0
      · refine ⟨j, by simp [hj], hj0, ?_⟩
        intro k hk hk0
        rcases List.mem_cons.mp hk with rfl | hk
        · contradiction
        · exact hjmax k hk hk0
      · by_cases hi : deg i ≤ deg j
        · refine ⟨j, by simp [hj], hj0, ?_⟩
          intro k hk hk0
          rcases List.mem_cons.mp hk with rfl | hk
          · exact hi
          · exact hjmax k hk hk0
        · refine ⟨i, by simp, hi0, ?_⟩
          intro k hk hk0
          rcases List.mem_cons.mp hk with rfl | hk
          · omega
          · have := hjmax k hk hk0
            omega
    · have hi0 : a i ≠ 0 := by
        intro hi0
        obtain ⟨j, hj, hj0⟩ := h
        rcases List.mem_cons.mp hj with rfl | hj
        · contradiction
        · exact htail ⟨j, hj, hj0⟩
      refine ⟨i, by simp, hi0, ?_⟩
      intro k hk hk0
      rcases List.mem_cons.mp hk with rfl | hk
      · omega
      · exact False.elim (htail ⟨k, hk, hk0⟩)

theorem sum_zero {I : Type} {p : Nat} [NeZero p]
    (l : List I) (f : I → Fin p) (h : ∀ i ∈ l, f i = 0) :
    (l.map f).sum = 0 := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [List.map_cons, List.sum_cons]
    rw [h i (by simp), ih (by intro j hj; exact h j (by simp [hj])), Fin.zero_add]

theorem sum_single {I : Type} {p : Nat} [NeZero p]
    (l : List I) (f : I → Fin p) (i : I)
    (hn : l.Nodup) (hi : i ∈ l) (hz : ∀ j ∈ l, j ≠ i → f j = 0) :
    (l.map f).sum = f i := by
  induction l with
  | nil => simp at hi
  | cons j l ih =>
    obtain ⟨hnot, hn'⟩ := List.nodup_cons.mp hn
    rcases List.mem_cons.mp hi with rfl | hi
    · simp only [List.map_cons, List.sum_cons]
      rw [sum_zero l f (by
        intro k hk
        exact hz k (by simp [hk]) (by intro he; subst k; exact hnot hk)), Fin.add_zero]
    · have hj : j ≠ i := by intro he; exact hnot (he.symm ▸ hi)
      simp only [List.map_cons, List.sum_cons]
      rw [hz j (by simp) hj, ih hn' hi (by intro k hk hki; exact hz k (by simp [hk]) hki), Fin.zero_add]

/-- Kernel-checked graded triangular independence core. Each row has a private pivot
    of coefficient 1; rows of no larger degree do not hit that pivot. -/
theorem triangular_independence {I M : Type} {p : Nat} [NeZero p]
    (l : List I) (hn : l.Nodup) (degree : I → Nat) (pivot : I → M)
    (row : I → M → Fin p)
    (hdiag : ∀ i ∈ l, row i (pivot i) = 1)
    (htri : ∀ i ∈ l, ∀ j ∈ l, i ≠ j → degree i ≤ degree j → row i (pivot j) = 0)
    (a : I → Fin p)
    (hrel : ∀ m, (l.map fun i => a i * row i m).sum = 0) :
    ∀ i ∈ l, a i = 0 := by
  intro i hi
  by_cases h : a i = 0
  · exact h
  · exfalso
    obtain ⟨j,hj,hj0,hmax⟩ := exists_max_support l a degree ⟨i,hi,h⟩
    have heq := sum_single l (fun k => a k * row k (pivot j)) j hn hj (by
      intro k hk hkj
      by_cases hk0 : a k = 0
      · rw [hk0, Fin.zero_mul]
      · rw [htri k hk j hj hkj (hmax k hk hk0), Fin.mul_zero])
    rw [hdiag j hj, Fin.mul_one] at heq
    exact hj0 (heq.symm.trans (hrel (pivot j)))

/-- Binomial expansion of the aggregate rank lower bound, without a division
    convention or any primality assumptions. -/
def choices (a b : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => a * choices a b n + b * choices a b n

theorem choices_eq (a b n : Nat) : choices a b n = (a+b)^n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [choices, ih, Nat.pow_succ]; grind

/-- Partition the low-digit choices into zero and nonzero: the all-size
    prime-power contribution is 2q-1. -/
theorem prime_power_factor (p q0 : Nat) (hp : 0 < p) (hq : 0 < q0) :
    (q0-1)*(2*p)+(2*p-1) = 2*(p*q0)-1 := by
  have h1 : q0-1+1=q0 := by omega
  have h2 : 2*p-1+1=2*p := by omega
  have h3 : (q0-1)*(2*p)+(2*p-1)+1 = q0*(2*p) := by grind
  have h4 : q0*(2*p)=2*(p*q0) := by grind
  omega

/-- The carry step factors through the quotient that erases the common
    low digits. No group-theoretic hypothesis is hidden in this identity. -/
theorem carry_block_eq (k q0 u0 x : Nat) (hk : 0 < k) :
    k*q0 ≤ x+k*u0 ↔ q0 ≤ x/k+u0 := by
  rw [← Nat.add_mul_div_left x u0 hk]
  rw [Nat.le_div_iff_mul_le hk]
  rw [Nat.mul_comm q0 k]

/-- Exactly n-K residues of [0,n) lie at or above a threshold K≤n. -/
theorem threshold_count (n K : Nat) :
    ((List.range n).filter (fun x => decide (K ≤ x))).length = n-K := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.filter_append, List.length_append, ih]
    by_cases h : K ≤ n
    · simp [h]; omega
    · simp [h]; omega

/-- The highest possible index after discarding v low digits. -/
theorem carry_index (k q0 : Nat) : k*q0-k = k*(q0-1) := by
  rw [Nat.mul_sub_left_distrib, Nat.mul_one]

/-- Literal finite-difference Newton coefficients over Z/p. -/
def fd (p : Nat) (l : List Nat) : List Nat :=
  List.zipWith (fun a b => (b+p-a)%p) l l.tail

def newton (p : Nat) : Nat → List Nat → List Nat
  | 0, _ => []
  | n+1, l => l.headD 0 :: newton p n (fd p l)

def powerDivisor (p : Nat) : Nat → Nat → Nat
  | 0, _ => 1
  | b+1, u => if u%p=0 then p*powerDivisor p b (u/p) else 1

def carryChecks (p b : Nat) : Bool :=
  let q := p^b
  (List.range (q-1)).all fun i =>
    let u := i+1
    let k := powerDivisor p b u
    let d := q-k
    let c := newton p q ((List.range q).map fun x => if q ≤ x+u then 1 else 0)
    let a := c[d]!
    a != 0 && a == (u/k)%p && (c.drop (d+1)).all (· == 0)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem literal_carry_checks :
    carryChecks 2 1 ∧ carryChecks 2 2 ∧ carryChecks 2 3 ∧
    carryChecks 2 4 ∧ carryChecks 2 5 ∧ carryChecks 3 1 ∧
    carryChecks 3 2 ∧ carryChecks 3 3 ∧ carryChecks 5 1 ∧
    carryChecks 5 2 := by decide

#print axioms carry_block_eq
#print axioms threshold_count
#print axioms carry_index
#print axioms literal_carry_checks

#print axioms exists_max_support
#print axioms sum_single
#print axioms triangular_independence
#print axioms choices_eq
#print axioms prime_power_factor
end BinomialRank91
