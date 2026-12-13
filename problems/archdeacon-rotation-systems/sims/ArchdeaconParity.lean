import Std

def H4 (n : Nat) : Nat :=
  (n / 2) * ((n - 1) / 2) * ((n - 2) / 2) * ((n - 3) / 2)

theorem H4_even (n : Nat) (hn : 6 ≤ n) (he : n % 2 = 0) :
    (n - 4) * H4 n = n * H4 (n - 1) := by
  let k := n / 2
  have hnEq : n = 2 * k := by dsimp [k]; omega
  rw [hnEq]
  have hk : 3 ≤ k := by dsimp [k]; omega
  have h0 : (2*k)/2 = k := by omega
  have h1 : (2*k-1)/2 = k-1 := by omega
  have h2 : (2*k-2)/2 = k-1 := by omega
  have h3 : (2*k-3)/2 = k-2 := by omega
  have h5 : (2*k-1-1)/2 = k-1 := by omega
  have h6 : (2*k-1-2)/2 = k-2 := by omega
  have h7 : (2*k-1-3)/2 = k-2 := by omega
  have hfac : 2*k-4 = 2*(k-2) := by omega
  simp [H4, h0,h1,h2,h3,h5,h6,h7]
  rw [hfac]
  ac_rfl

theorem H4_odd (n : Nat) (hn : 7 ≤ n) (ho : n % 2 = 1) :
    (n - 5) * H4 n = (n - 1) * H4 (n - 1) := by
  let k := n / 2
  have hnEq : n = 2 * k + 1 := by dsimp [k]; omega
  rw [hnEq]
  have hk : 3 ≤ k := by dsimp [k]; omega
  have h0 : (2*k+1)/2 = k := by omega
  have h1 : (2*k)/2 = k := by omega
  have h2 : (2*k-1)/2 = k-1 := by omega
  have h3 : (2*k-2)/2 = k-1 := by omega
  have h4 : (2*k-3)/2 = k-2 := by omega
  have hfac : 2*k-4 = 2*(k-2) := by omega
  simp [H4, h0,h1,h2,h3,h4]
  rw [hfac]
  ac_rfl

theorem odd_gap_numerator (n : Nat) (hn : 5 ≤ n) :
    n * (n - 5) + 4 = (n - 1) * (n - 4) := by
  have hB : n - 5 + 4 = n - 1 := by omega
  calc
    n * (n - 5) + 4 = ((n - 1) + 1) * (n - 5) + 4 := by congr 2 <;> omega
    _ = (n - 1) * (n - 5) + (n - 5) + 4 := by rw [Nat.add_mul]; simp
    _ = (n - 1) * (n - 5) + (n - 1) := by rw [Nat.add_assoc, hB]
    _ = (n - 1) * (n - 5 + 1) := by rw [Nat.mul_add]; simp
    _ = (n - 1) * (n - 4) := by congr 2 <;> omega

#print axioms H4_even
#print axioms H4_odd
#print axioms odd_gap_numerator
