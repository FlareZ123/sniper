import Std

namespace CheegerFixedIncidence

/-- If an integer incidence balance is m*b = n*r, then the reduced
    denominator n/gcd(m,n) divides the component size b. -/
theorem gcd_component_divisibility
    {m n b r : Nat} (hm : 0 < m)
    (hbal : m * b = n * r) : n / Nat.gcd m n ∣ b := by
  let g := Nat.gcd m n
  have hg : 0 < g := Nat.gcd_pos_of_pos_left n hm
  have hcop : Nat.Coprime (m / g) (n / g) := Nat.coprime_div_gcd_div_gcd hg
  have hgm : g ∣ m := Nat.gcd_dvd_left m n
  have hgn : g ∣ n := Nat.gcd_dvd_right m n
  have hmg : g * (m / g) = m := by
    have h := Nat.div_mul_cancel hgm
    simpa [g, Nat.mul_comm] using h
  have hng : g * (n / g) = n := by
    have h := Nat.div_mul_cancel hgn
    simpa [g, Nat.mul_comm] using h
  have hmul : g * ((m / g) * b) = g * ((n / g) * r) := by
    calc
      g * ((m / g) * b) = (g * (m / g)) * b := by rw [Nat.mul_assoc]
      _ = m * b := by rw [hmg]
      _ = n * r := hbal
      _ = (g * (n / g)) * r := by rw [hng]
      _ = g * ((n / g) * r) := by rw [Nat.mul_assoc]
  have hcancel : (m / g) * b = (n / g) * r := Nat.mul_left_cancel hg hmul
  have hdiv : n / g ∣ (m / g) * b := ⟨r, by simpa [Nat.mul_comm] using hcancel⟩
  exact hcop.symm.dvd_of_dvd_mul_left hdiv

private theorem sum_ge_mul_length {d : Nat} (xs : List Nat)
    (h : ∀ x, x ∈ xs → d ≤ x) : d * xs.length ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
      have ha : d ≤ a := h a (by simp)
      have ht : d * xs.length ≤ xs.sum := ih (by
        intro x hx
        exact h x (by simp [hx]))
      calc
        d * (a :: xs).length = d * (xs.length + 1) := by simp
        _ = d * xs.length + d := by rw [Nat.mul_add]; simp
        _ ≤ xs.sum + a := Nat.add_le_add ht ha
        _ = (a :: xs).sum := by simp [Nat.add_comm]

/-- Positive components of total size n, each divisible by n/gcd(m,n),
    number at most gcd(m,n). -/
theorem q_component_count
    {m n : Nat} (hm : 0 < m) (hn : 0 < n) (g : Nat)
    (hg : g = Nat.gcd m n) (xs : List Nat)
    (hpos : ∀ b, b ∈ xs → 0 < b)
    (hsum : xs.sum = n)
    (hdiv : ∀ b, b ∈ xs → n / g ∣ b) : xs.length ≤ g := by
  have hgd : 0 < n / g := by
    rw [hg]
    exact Nat.div_pos (Nat.gcd_le_right m hn) (Nat.gcd_pos_of_pos_left n hm)
  have hsmall : n / g * xs.length ≤ xs.sum :=
    sum_ge_mul_length xs (by
      intro b hb
      exact Nat.le_of_dvd (hpos b hb) (hdiv b hb))
  have hfactor : (n / g) * g = n := by
    rw [hg]
    exact Nat.div_mul_cancel (Nat.gcd_dvd_right m n)
  rw [hsum] at hsmall
  have hsmall' : n / g * xs.length ≤ (n / g) * g := by
    calc
      n / g * xs.length ≤ n := hsmall
      _ = (n / g) * g := hfactor.symm
  exact Nat.le_of_mul_le_mul_left hsmall' hgd

/-- The component-count lower bound after adding the 18m prescribed edges. -/
theorem fixed_incidence_edge_bound
    {n m g K e : Nat}
    (hcomponents : K ≤ 5 + 6 * g)
    (hcount : e + K ≥ n + 18 * m)
    : n + 18 * m - 6 * g - 5 ≤ e := by
  omega

end CheegerFixedIncidence
