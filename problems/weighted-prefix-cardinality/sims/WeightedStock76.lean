import Std

namespace WeightedStock76

-- h is the nonnegative history up to a hypothetical first bad index.
def cum (h : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => cum h n + h n

def stock (h : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => 2 * stock h n + h n

theorem stock_shift (h : Nat → Nat) (b k : Nat) :
    2^k * stock h b ≤ stock h (b+k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Nat.pow_succ, Nat.mul_assoc]
    rw [show b + (k+1) = (b+k)+1 by omega, stock]
    rw [← Nat.mul_assoc, Nat.mul_comm (2^k) 2, Nat.mul_assoc]
    omega

theorem three_initial_stock (h : Nat → Nat) (e : Nat)
    (h0 : 1 ≤ h e) (h1 : 2 ≤ h (e+1)) (h2 : 6 ≤ h (e+2)) :
    14 ≤ stock h (e+3) := by
  have p0 : 1 ≤ stock h (e+1) := by rw [stock]; omega
  have p1 : 4 ≤ stock h (e+2) := by
    rw [show e+2 = (e+1)+1 by omega, stock]; omega
  rw [show e+3 = (e+2)+1 by omega, stock]
  omega

theorem exp14 (n : Nat) : 2*n+8 < 14*2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ, ← Nat.mul_assoc]
    omega

theorem exp8 (n : Nat) : n+6 < 8*2^n := by
  induction n with
  | zero => decide
  | succ n ih =>
    rw [Nat.pow_succ, ← Nat.mul_assoc]
    omega

theorem no_pure_stock (S : Nat) (h : Nat → Nat) (hs : 4 ≤ S)
    (h0 : 1 ≤ h 0) : S+2 < stock h S := by
  have p : 1 ≤ stock h 1 := by simp [stock]; omega
  have hp := stock_shift h 1 (S-1)
  have he := exp8 (S-4)
  have heq : S-1 = (S-4)+3 := by omega
  rw [heq, Nat.pow_add] at hp
  rw [show (2 : Nat)^3=8 by decide] at hp
  have hx := Nat.mul_le_mul_left (2^(S-4)*2^3) p
  simp at hx
  have hidx : 1+((S-4)+3)=S := by omega
  rw [hidx] at hp
  omega

theorem rank3_stock_contradiction (S e : Nat) (h : Nat → Nat)
    (he : 1 ≤ e) (_hs : 5 ≤ S) (hse : e+3 ≤ S)
    (hwin : e ≤ 2 ∨ 2*e ≤ S)
    (h0 : 1 ≤ h e) (h1 : 2 ≤ h (e+1)) (h2 : 6 ≤ h (e+2)) :
    S+2 < stock h S := by
  let n := S-e-3
  have hi : e+3+n=S := by dsimp [n]; omega
  have hl := stock_shift h (e+3) n
  rw [hi] at hl
  have hx := Nat.mul_le_mul_left (2^n) (three_initial_stock h e h0 h1 h2)
  have hy := exp14 n
  rw [Nat.mul_comm 14 (2^n)] at hy
  have hz : S+2 ≤ 2*n+8 := by dsimp [n]; omega
  omega

-- Twice the geometric upper bound on the future rank-four increments.
def B2 (s : Nat) : Nat := s*s + 7*s + 14

theorem B2_step (s : Nat) : B2 (s+1) ≤ 2*B2 s := by
  simp only [B2, Nat.add_mul, Nat.mul_add]
  omega

theorem B2_two_step (s : Nat) (hs : 2 ≤ s) : B2 (s+2) ≤ 2*B2 s := by
  simp only [B2, Nat.add_mul, Nat.mul_add]
  omega

-- Lower bound on twice the truncated stock after k additional early terms.
def lower : Nat → Nat
  | 0 => 2
  | k+1 => 2*lower k + 4*3^k

theorem lower_step (k : Nat) : 2*lower k ≤ lower (k+1) := by
  rw [lower]; omega

theorem lower_closed (k : Nat) : lower k + 2^(k+1) = 4*3^k := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [lower, Nat.pow_succ (2 : Nat) (k+1), Nat.pow_succ (3 : Nat) k]
    omega

theorem lower_dominates (k : Nat) : B2 (2*(k+5)) ≤ 2*lower (k+3) := by
  induction k with
  | zero => decide
  | succ k ih =>
    have hp := B2_two_step (2*(k+5)) (by omega)
    have hq := lower_step (k+3)
    rw [show 2*(k+1+5)=2*(k+5)+2 by omega]
    rw [show k+1+3=k+3+1 by omega]
    omega

theorem cum_growth (h : Nat → Nat) (e k : Nat) (a : Nat)
    (he : a ≤ h e)
    (hD : ∀ i, i < k → 2*cum h (e+1+i) ≤ h (e+1+i)) :
    a*3^k ≤ cum h (e+1+k) := by
  induction k with
  | zero =>
    simp only [Nat.pow_zero, Nat.mul_one, cum]; omega
  | succ k ih =>
    have hi := ih (fun i hi => hD i (by omega))
    have hd := hD k (by omega)
    rw [show e+1+(k+1)=(e+1+k)+1 by omega, cum, Nat.pow_succ, ← Nat.mul_assoc]
    omega

theorem truncated_stock (h : Nat → Nat) (e k a : Nat)
    (he : a ≤ h e)
    (hD : ∀ i, i < k → 2*cum h (e+1+i) ≤ h (e+1+i)) :
    a*lower k ≤ 2*stock h (e+1+k) := by
  induction k with
  | zero => simp only [lower, stock]; omega
  | succ k ih =>
    have hi := ih (fun i hi => hD i (by omega))
    have hc := cum_growth h e k a he (fun i hi => hD i (by omega))
    have hd := hD k (by omega)
    rw [show e+1+(k+1)=(e+1+k)+1 by omega, stock, lower]
    rw [Nat.mul_add, ← Nat.mul_assoc, Nat.mul_comm a 2, Nat.mul_assoc]
    have hx : a*(4*3^k)=4*(a*3^k) := by ac_rfl
    rw [hx]
    omega

theorem rank4_stock_bound (h : Nat → Nat) (e S a : Nat)
    (he : 2 ≤ e) (hs : 2*e ≤ S) (ha : a ≤ h e)
    (hD : ∀ i, i < e-2 → 2*cum h (e+1+i) ≤ h (e+1+i))
    (hbound : B2 (2*e) ≤ 2*(a*lower (e-2))) :
    B2 S ≤ 4*stock h (S-1) := by
  have ht := truncated_stock h e (e-2) a ha hD
  rw [show e+1+(e-2)=2*e-1 by omega] at ht
  let n := S-2*e
  have hi : 2*e-1+n=S-1 := by dsimp [n]; omega
  have hp := stock_shift h (2*e-1) n
  rw [hi] at hp
  have hb : B2 (2*e+n) ≤ 2^n * B2 (2*e) := by
    induction n with
    | zero => simp
    | succ n ih =>
      have hp := B2_step (2*e+n)
      rw [show 2*e+(n+1)=2*e+n+1 by omega, Nat.pow_succ]
      rw [Nat.mul_comm (2^n) 2, Nat.mul_assoc]
      omega
  rw [show 2*e+n=S by dsimp [n]; omega] at hb
  have hm := Nat.mul_le_mul_left (2^n) (show B2 (2*e) ≤ 4*stock h (2*e-1) by omega)
  rw [show 2^n*(4*stock h (2*e-1))=4*(2^n*stock h (2*e-1)) by ac_rfl] at hm
  omega

theorem rank4_e5_bound (h : Nat → Nat) (e S : Nat)
    (he : 5 ≤ e) (hs : 2*e ≤ S) (ha : 1 ≤ h e)
    (hD : ∀ i, i < e-2 → 2*cum h (e+1+i) ≤ h (e+1+i)) :
    B2 S ≤ 4*stock h (S-1) := by
  apply rank4_stock_bound h e S 1 (by omega) hs ha hD
  have hp := lower_dominates (e-5)
  rw [show e-5+5=e by omega, show e-5+3=e-2 by omega] at hp
  simpa using hp

#print axioms no_pure_stock
#print axioms rank3_stock_contradiction
#print axioms lower_closed
#print axioms truncated_stock
#print axioms rank4_stock_bound
#print axioms rank4_e5_bound
end WeightedStock76
