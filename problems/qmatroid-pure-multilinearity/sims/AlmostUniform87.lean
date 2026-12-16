import Std

/-! Independent arithmetic of the sub-ground-width obstruction.
The geometric bridge supplies a count G of d-planes, a count J of d-planes
through a fixed nonzero vector, the incidence identity, and the rank-word
inequality. No field-linearity hypothesis is used. -/
namespace AlmostUniform87

theorem single_exception_width
    (q n m d G J : Nat)
    (hq : 2 <= q) (hd : 1 <= d) (hdm : d <= m) (hm : m < n)
    (hJ : 1 <= J)
    (hI : G * (q^d - 1) = (q^m - 1) * J)
    (hC : G * (q^(d*(n-m)) - 1) <= q^m - 1) :
    n = m + 1 /\ J = 1 := by
  have hqm : 1 < q^m := Nat.one_lt_pow (by omega) (by omega)
  have hqd : 1 < q^d := Nat.one_lt_pow (by omega) (by omega)
  have hG : 0 < G := by
    by_cases hz : G = 0
    · have hpos : 0 < (q^m - 1) * J := Nat.mul_pos (by omega) (by omega)
      simp [hz] at hI
      omega
    · omega
  have hprod : q^m - 1 <= G * (q^d - 1) := by
    rw [hI]
    simpa using Nat.mul_le_mul_left (q^m - 1) hJ
  have hwidth : n = m+1 := by
    by_cases hn : n=m+1
    · exact hn
    · have htwo : 2 <= n-m := by omega
      have he : d < d*(n-m) := by
        have hh := Nat.mul_le_mul_left d htwo
        omega
      have hp : q^d < q^(d*(n-m)) := Nat.pow_lt_pow_right (by omega) he
      have hs : q^d-1 < q^(d*(n-m))-1 := by omega
      have ht := Nat.mul_lt_mul_of_pos_left hs hG
      omega
  subst n
  have hExp : d * (m + 1 - m) = d := by
    have : m + 1 - m = 1 := by omega
    rw [this, Nat.mul_one]
  rw [hExp, hI] at hC
  have hJle : J <= 1 := by
    apply Nat.le_of_mul_le_mul_left (c := q^m - 1) _ (by omega)
    simpa using hC
  exact ⟨rfl, by omega⟩

-- Gaussian coefficients count j-subspaces of an n-space. This form of
-- q-Pascal splits by projection onto a fixed one-dimensional quotient.
def gauss (q : Nat) : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, j+1 => q^(j+1) * gauss q n (j+1) + gauss q n j

theorem gauss_pos (q : Nat) (_hq : 1 <= q) (n j : Nat) (hj : j <= n) :
    0 < gauss q n j := by
  induction n generalizing j with
  | zero =>
    have he : j = 0 := by omega
    simp [he, gauss]
  | succ n ih =>
    cases j with
    | zero => simp [gauss]
    | succ j =>
      have h := ih j (by omega)
      simp only [gauss]
      omega

theorem gauss_gt_one (q : Nat) (hq : 2 <= q) (n j : Nat)
    (hj : 0 < j) (hjn : j < n) : 1 < gauss q n j := by
  cases n with
  | zero => omega
  | succ n =>
    cases j with
    | zero => omega
    | succ j =>
      have h1 := gauss_pos q (by omega) n (j+1) (by omega)
      have h2 := gauss_pos q (by omega) n j (by omega)
      have hp : 0 < q^(j+1) := Nat.pow_pos (by omega)
      have h := Nat.mul_pos hp h1
      simp only [gauss]
      omega

-- All interior ranks are obstructed at every sub-ground width; equality
-- can occur only at the two edge ranks with m=n-1.
theorem single_exception_edges
    (q n m d G : Nat) (hq : 2 <= q) (hd : 1 <= d)
    (hdm : d <= m) (hm : m < n)
    (hI : G*(q^d-1) = (q^m-1)*gauss q (m-1) (d-1))
    (hC : G*(q^(d*(n-m))-1) <= q^m-1) :
    n=m+1 /\ (d=1 \/ d=m) := by
  have hpos := gauss_pos q (by omega) (m-1) (d-1) (by omega)
  obtain ⟨hn, hj⟩ := single_exception_width q n m d G
    (gauss q (m-1) (d-1)) hq hd hdm hm (by omega) hI hC
  constructor
  · exact hn
  · by_cases h : d=1
    · exact Or.inl h
    · by_cases h' : d=m
      · exact Or.inr h'
      · have ht := gauss_gt_one q hq (m-1) (d-1) (by omega) (by omega)
        omega

-- The transposed Singleton bounds for C and its trace-dual reduce to
-- s*d <= n and s*k <= n, where s=n-m and k+d=n.
theorem dual_singleton_gap (n m k d : Nat) (hn : 0 < n)
    (hkm : k+d=n) (hm : m<n)
    (h1 : (n-m)*d<=n) (h2 : (n-m)*k<=n) :
    n=m+1 \/ (n=m+2 /\ k=d) := by
  have hsum : (n-m)*n <= 2*n := by
    calc
      (n-m)*n = (n-m)*(k+d) := congrArg (fun a => (n-m)*a) hkm.symm
      _ = (n-m)*k+(n-m)*d := Nat.mul_add ..
      _ <= 2*n := by omega
  have hgap : n-m<=2 := Nat.le_of_mul_le_mul_right hsum hn
  by_cases h : n=m+1
  · exact Or.inl h
  · have hh : n-m=2 := by omega
    rw [hh] at h1 h2
    exact Or.inr ⟨by omega, by omega⟩

-- Derive the simplified inequalities directly from the two Singleton
-- inequalities, with no division or subtraction ambiguity.
theorem singleton_bounds_to_gap (n m k d : Nat)
    (hkd : k+d=n) (hm : m<n) (hk : k<=m) (hd : d<=m)
    (hC : k*m<=n*(m-d+1)) (hD : d*m<=n*(m-k+1)) :
    n=m+1 \/ (n=m+2 /\ k=d) := by
  have hn : 0<n := by omega
  have hnm : m+(n-m)=n := by omega
  have hmd : m-d+d=m := by omega
  have hmk : m-k+k=m := by omega
  have hh1 : (n-m)*d<=n := by
    have a : n*(m-d+1)+n*d=n*m+n := by
      rw [← Nat.mul_add]
      have : m-d+1+d=m+1 := by omega
      rw [this, Nat.mul_add, Nat.mul_one]
    have b : k*m+d*m=n*m := by rw [← Nat.add_mul,hkd]
    have c : m*d+(n-m)*d=n*d := by rw [← Nat.add_mul,hnm]
    rw [Nat.mul_comm m d] at c
    omega
  have hh2 : (n-m)*k<=n := by
    have a : n*(m-k+1)+n*k=n*m+n := by
      rw [← Nat.mul_add]
      have : m-k+1+k=m+1 := by omega
      rw [this, Nat.mul_add, Nat.mul_one]
    have b : k*m+d*m=n*m := by rw [← Nat.add_mul,hkd]
    have c : m*k+(n-m)*k=n*k := by rw [← Nat.add_mul,hnm]
    rw [Nat.mul_comm m k] at c
    omega
  exact dual_singleton_gap n m k d hn hkd hm hh1 hh2

#print axioms dual_singleton_gap
#print axioms singleton_bounds_to_gap
#print axioms single_exception_width
#print axioms gauss_pos
#print axioms gauss_gt_one
#print axioms single_exception_edges
end AlmostUniform87
