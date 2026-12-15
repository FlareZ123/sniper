import Std

/-! Arithmetic core of the valuation-one coupling lemma in the prime-boundary
inverse theorem. No Mathlib, native_decide, or unchecked computation is used.
`EuclidPrime` is the standard Euclidean divisibility property of a prime;
no theorem here assumes the desired binomial valuation. -/
namespace Boundary146

def rising : Nat → Nat → Nat
  | 0, _ => 1
  | _+1, 0 => 1
  | s+1, n+1 => rising s (n+1) + rising (s+1) n
termination_by s n => s+n

def conv (u v : Nat → Nat) (n : Nat) : Nat :=
  match n with
  | 0 => u 0 * v 0
  | n+1 => u 0 * v (n+1) + conv (fun i => u (i+1)) v n
termination_by n

theorem rising_zero (s : Nat) : rising s 0 = 1 := by
  cases s <;> simp [rising]

theorem conv_add (u w v : Nat → Nat) (n : Nat) :
    conv (fun i => u i + w i) v n = conv u v n + conv w v n := by
  induction n generalizing u w with
  | zero => simp [conv, Nat.add_mul]
  | succ n ih =>
    rw [conv, conv, conv, Nat.add_mul]
    rw [ih (fun i => u (i+1)) (fun i => w (i+1))]
    ac_rfl

theorem conv_zero (a n : Nat) :
    conv (rising 0) (rising a) n = rising (a+1) n := by
  induction n with
  | zero => simp [conv, rising_zero]
  | succ n ih =>
    rw [conv, rising]
    have heq : (fun i => rising 0 (i+1)) = rising 0 := by
      funext i; simp [rising]
    rw [heq, ih, Nat.one_mul]
    exact (rising.eq_3 a n).symm

theorem conv_step (s a n : Nat) :
    conv (rising (s+1)) (rising a) (n+1) =
      conv (rising s) (rising a) (n+1) + conv (rising (s+1)) (rising a) n := by
  rw [conv.eq_2, conv.eq_2]
  have heq : (fun i => rising (s+1) (i+1)) =
      (fun i => rising s (i+1) + rising (s+1) i) := by
    funext i; rw [rising]
  rw [heq, conv_add, rising_zero, rising_zero, Nat.one_mul]
  exact (Nat.add_assoc _ _ _).symm

-- General Vandermonde convolution for the rising binomial coefficients.
theorem vandermonde (s a n : Nat) :
    conv (rising s) (rising a) n = rising (s+a+1) n := by
  induction s generalizing n with
  | zero => simpa [Nat.zero_add] using conv_zero a n
  | succ s ih =>
    induction n with
    | zero => simp [conv, rising_zero]
    | succ n jh =>
      rw [conv_step, ih (n+1), jh]
      have heq : s+1+a+1 = (s+a+1)+1 := by omega
      rw [heq]
      exact (rising.eq_3 (s+a+1) n).symm

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fact n

-- The chosen Pascal recursion is genuinely the ordinary binomial coefficient.
theorem rising_factorial (s n : Nat) :
    rising s n * fact s * fact n = fact (s+n) := by
  match s, n with
  | 0, n => simp [rising, fact]
  | s+1, 0 => simp [rising, fact]
  | s+1, n+1 =>
    rw [rising, Nat.add_mul, Nat.add_mul]
    have h1 : rising s (n+1) * fact (s+1) * fact (n+1) =
        (s+1) * fact (s+(n+1)) := by
      rw [fact.eq_2 s]
      calc
        _ = (s+1) * (rising s (n+1) * fact s * fact (n+1)) := by ac_rfl
        _ = _ := by rw [rising_factorial s (n+1)]
    have h2 : rising (s+1) n * fact (s+1) * fact (n+1) =
        (n+1) * fact ((s+1)+n) := by
      rw [fact.eq_2 n]
      calc
        _ = (n+1) * (rising (s+1) n * fact (s+1) * fact n) := by ac_rfl
        _ = _ := by rw [rising_factorial (s+1) n]
    rw [h1,h2]
    have e1 : s+(n+1) = (s+1)+n := by omega
    rw [e1, ← Nat.add_mul]
    have e2 : (s+1)+(n+1) = ((s+1)+n)+1 := by omega
    rw [e2, fact]
termination_by s+n

def EuclidPrime (p : Nat) : Prop :=
  1 < p ∧ ∀ x y : Nat, p ∣ x*y → p ∣ x ∨ p ∣ y

theorem not_dvd_small (p n : Nat) (hn : 0 < n) (hlt : n < p) : ¬ p ∣ n :=
  fun h => (Nat.not_le_of_lt hlt) (Nat.le_of_dvd hn h)

theorem fact_unit (p n : Nat) (hp : EuclidPrime p) (hn : n < p) : ¬ p ∣ fact n := by
  induction n with
  | zero => exact not_dvd_small p 1 (by omega) hp.1
  | succ n ih =>
    rw [fact]
    intro h
    rcases hp.2 (n+1) (fact n) h with h | h
    · exact not_dvd_small p (n+1) (by omega) hn h
    · exact ih (by omega) h

theorem fact_valuation_one (p a : Nat) (hp : EuclidPrime p) (ha : a < p) :
    ∃ u : Nat, fact (p+a) = p*u ∧ ¬ p ∣ u := by
  induction a with
  | zero =>
    have ppos : 0 < p := by have := hp.1; omega
    refine ⟨fact (p-1), ?_, fact_unit p (p-1) hp (by omega)⟩
    rw [Nat.add_zero]
    have e : p-1+1 = p := by omega
    calc
      fact p = fact (p-1+1) := by rw [e]
      _ = (p-1+1)*fact (p-1) := by rw [fact]
      _ = p*fact (p-1) := by rw [e]
  | succ a ih =>
    obtain ⟨u, hu, hunit⟩ := ih (by omega)
    refine ⟨(p+(a+1))*u, ?_, ?_⟩
    · have eq : p+(a+1) = (p+a)+1 := by omega
      rw [eq, fact, hu]
      ac_rfl
    · intro hd
      rcases hp.2 (p+(a+1)) u hd with h | h
      · have hsmall : p ∣ a+1 := (Nat.dvd_add_iff_right (Nat.dvd_refl p)).mpr h
        exact not_dvd_small p (a+1) (by omega) ha hsmall
      · exact hunit h

-- Exactly one p in the numerator binomial in the coupling formula.
theorem binomial_valuation_one (p a k : Nat) (hp : EuclidPrime p)
    (hak : a < k) (hkp : k < p) :
    p ∣ rising k (p+a-k) ∧ ¬ (p*p) ∣ rising k (p+a-k) := by
  let n := p+a-k
  have hn : n < p := by dsimp [n]; omega
  have hs : k+n = p+a := by dsimp [n]; omega
  have hfact := rising_factorial k n
  rw [hs] at hfact
  obtain ⟨u,hu,hunit⟩ := fact_valuation_one p a hp (by omega)
  rw [hu] at hfact
  have hd : p ∣ rising k n * fact k * fact n := by
    rw [hfact]; exact Nat.dvd_mul_right _ _
  have hbd : p ∣ rising k n := by
    rcases hp.2 _ _ hd with h | h
    · rcases hp.2 _ _ h with h | h
      · exact h
      · exact False.elim (fact_unit p k hp hkp h)
    · exact False.elim (fact_unit p n hp hn h)
  refine ⟨hbd,?_⟩
  intro hd2
  have hwhole : p*p ∣ rising k n * fact k * fact n :=
    Nat.dvd_trans (Nat.dvd_trans hd2 (Nat.dvd_mul_right _ _)) (Nat.dvd_mul_right _ _)
  rw [hfact] at hwhole
  have ppos : 0 < p := by have := hp.1; omega
  exact hunit ((Nat.mul_dvd_mul_iff_left ppos).mp hwhole)

theorem binomial_unit (p s n : Nat) (hp : EuclidPrime p) (h : s+n < p) :
    ¬ p ∣ rising s n := by
  intro hd
  have hf : p ∣ rising s n * fact s * fact n :=
    Nat.dvd_trans (Nat.dvd_trans hd (Nat.dvd_mul_right _ _)) (Nat.dvd_mul_right _ _)
  rw [rising_factorial] at hf
  exact fact_unit p (s+n) hp h hf

-- Connect the recursive convolution to the literal finite sum in the paper.
theorem conv_eq_sum (u v : Nat → Nat) (n : Nat) :
    conv u v n = ((List.range (n+1)).map (fun i => u i * v (n-i))).sum := by
  induction n generalizing u with
  | zero => simp [conv]
  | succ n ih =>
    rw [conv.eq_2, ih, List.range_succ_eq_map (n := n+1), List.map_cons,
      List.sum_cons, List.map_map]
    simp only [Nat.sub_zero]
    have heq : (fun i => u (i+1) * v (n-i)) =
        ((fun i => u i * v (n+1-i)) ∘ Nat.succ) := by
      funext i
      change u (i+1) * v (n-i) = u (i+1) * v (n+1-(i+1))
      have e : n-i = n+1-(i+1) := by omega
      rw [e]
    rw [heq]

theorem fact_pos (n : Nat) : 0 < fact n := by
  induction n with
  | zero => decide
  | succ n ih => rw [fact]; exact Nat.mul_pos (by omega) ih

-- Cross-multiplied ratio identity used to rewrite the coupling sum.
theorem binomial_ratio (N a l : Nat) (hl : l ≤ N) :
    rising l (N-l) * rising a N = rising l (N+a-l) * rising a (N-l) := by
  have h1 := rising_factorial l (N-l)
  have h2 := rising_factorial a N
  have h3 := rising_factorial l (N+a-l)
  have h4 := rising_factorial a (N-l)
  have e1 : l+(N-l) = N := by omega
  have e2 : a+N = N+a := by omega
  have e3 : l+(N+a-l) = N+a := by omega
  have e4 : a+(N-l) = N+a-l := by omega
  rw [e1] at h1
  rw [e2] at h2
  rw [e3] at h3
  rw [e4] at h4
  apply Nat.mul_left_cancel (n := fact l * fact (N-l) * fact a)
      (Nat.mul_pos (Nat.mul_pos (fact_pos _) (fact_pos _)) (fact_pos _))
  calc
    _ = rising a N * fact a * (rising l (N-l) * fact l * fact (N-l)) := by ac_rfl
    _ = fact (N+a) := by rw [h1,h2]
    _ = rising l (N+a-l) * fact l * fact (N+a-l) := h3.symm
    _ = rising l (N+a-l) * fact l * (rising a (N-l) * fact a * fact (N-l)) := by rw [h4]
    _ = _ := by ac_rfl

-- The exact coupling parameters in Section 4, equation (4).
theorem coupling_arithmetic (p r t : Nat) (hp : EuclidPrime p)
    (ht : 1 ≤ t) (htr : t ≤ r) (hr : 2*r+1 < p) :
    let d := p-1
    let a := r-t
    let s := r+t
    let N := d-s
    let C := ((List.range (N+1)).map (fun l => rising s l * rising a (N-l))).sum
    C = rising (2*r+1) (p+a-(2*r+1)) ∧ p ∣ C ∧ ¬ (p*p) ∣ C ∧
      ¬ p ∣ rising a N := by
  dsimp only
  rw [← conv_eq_sum, vandermonde]
  have e1 : r+t+(r-t)+1 = 2*r+1 := by omega
  have e2 : p-1-(r+t) = p+(r-t)-(2*r+1) := by omega
  rw [e1]
  have hunit := binomial_unit p (r-t) (p-1-(r+t)) hp (by omega)
  rw [e2]
  have hv := binomial_valuation_one p (r-t) (2*r+1) hp (by omega) hr
  exact ⟨rfl,hv.1,hv.2,by simpa only [e2] using hunit⟩

#print axioms conv_eq_sum
#print axioms binomial_ratio
#print axioms coupling_arithmetic
#print axioms vandermonde
#print axioms rising_factorial
#print axioms binomial_valuation_one
#print axioms binomial_unit
end Boundary146
