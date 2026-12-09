import DesignStrength71

namespace EvenPunctured71
open DesignStrength71

/-- Monotonicity in the top index. -/
theorem binom_mono_top (a b k : Nat) (hab : a <= b) : binom a k <= binom b k := by
  have step (n k : Nat) : binom n k <= binom (n+1) k := by
    cases k with
    | zero => simp
    | succ k => simp only [binom]; omega
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hab
  induction d with
  | zero => simp
  | succ d ih => exact Nat.le_trans (ih (by omega)) (step (a+d) k)

/-- Consecutive binomials increase up to either central coefficient. -/
theorem binom_step (n k : Nat) (h : 2*k+1 <= n) : binom n k <= binom n (k+1) := by
  have w := weighted_pascal n k
  change (k+1)*(binom n k + binom n (k+1)) = (n+1)*binom n k at w
  have w' : (k+1)*binom n (k+1) = (n-k)*binom n k := by
    rw [Nat.mul_add] at w
    have H : (n+1)*binom n k = (k+1)*binom n k + (n-k)*binom n k := by
      rw [<- Nat.add_mul]
      congr 1
      omega
    omega
  have W : (k+1)*binom n k <= (n-k)*binom n k := Nat.mul_le_mul_right _ (by omega)
  rw [<- w'] at W
  exact Nat.le_of_mul_le_mul_left W (by omega)

theorem binom_mono_bottom (n i j : Nat) (hij : i <= j) (hj : 2*j <= n+1) :
    binom n i <= binom n j := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hij
  induction d with
  | zero => simp
  | succ d ih =>
    exact Nat.le_trans (ih (by omega) (by omega)) (binom_step n (i+d) (by omega))

/-- Single Vandermonde summand, with no finite-set infrastructure. -/
theorem vandermonde_lower (a b i j : Nat) :
    binom a i * binom b j <= binom (a+b) (i+j) := by
  induction a generalizing i with
  | zero =>
    cases i <;> simp [binom]
  | succ a ih =>
    cases i with
    | zero =>
      simp only [binom_zero, Nat.one_mul, Nat.zero_add]
      exact binom_mono_top b (a+1+b) j (by omega)
    | succ i =>
      have x := ih i
      have y := ih (i+1)
      have e1 : a+1+b = (a+b)+1 := by omega
      have e2 : i+1+j = (i+j)+1 := by omega
      rw [e1,e2]
      simp only [binom, Nat.add_mul]
      rw [show i+j+1 = i+1+j by omega]
      omega

/-- Quadratic lower bound for the central split. -/
theorem binom_two_large (B N : Nat) (hB : 18 <= B) (hN : N <= 2*B) :
    4*N-2 < binom B 2 := by
  have hpos : 2 <= B := by omega
  obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hpos
  have a := weighted_pascal (t+1) 1
  have b := weighted_pascal t 0
  simp only [binom_zero, Nat.zero_add, Nat.one_mul, Nat.mul_one] at b
  simp only [Nat.one_add] at a
  change 2*binom (t+1+1) 2 = (t+1+1)*binom (t+1) 1 at a
  have eq : binom (t+1) 1 = t+1 := by exact b
  rw [eq] at a
  have h : 16*(2+t) < (2+t)*(t+1) := by
    rw [Nat.mul_comm 16 (2+t)]
    exact Nat.mul_lt_mul_of_pos_left (by omega) (by omega)
  rw [show t+1+1=2+t by omega] at a
  omega

/-- Large-size dominance: the order-two contribution exceeds all potential
    higher-order contributions, using a single Vandermonde summand. -/
theorem dominant_order_two (N j : Nat) (hN : 36 <= N) (hj : 3 <= j) (hjN : 2*j <= N-2) :
    (4*N-2) * binom (N/2-2) (j/2) < binom (N-2) j := by
  let A := N/2-2
  let B := N-N/2
  let u := j/2
  let v := j-j/2
  have hab : A+B=N-2 := by dsimp [A,B]; omega
  have huv : u+v=j := by dsimp [u,v]; omega
  have hu : u <= A := by dsimp [u,A]; omega
  have hv : 2 <= v := by dsimp [v]; omega
  have hvB : 2*v <= B+1 := by dsimp [v,B]; omega
  have hm := binom_mono_bottom B 2 v hv hvB
  have hl := binom_two_large B N (by dsimp [B]; omega) (by dsimp [B]; omega)
  have hs : 4*N-2 < binom B v := Nat.lt_of_lt_of_le hl hm
  have hp := binom_pos A u hu
  have hs' := Nat.mul_lt_mul_of_pos_left hs hp
  have hvand := vandermonde_lower A B u v
  rw [hab,huv] at hvand
  have hh : (4*N-2)*binom A u < binom A u*binom B v := by simpa [Nat.mul_comm] using hs'
  exact Nat.lt_of_lt_of_le hh hvand

#print axioms binom_mono_top
#print axioms binom_step
#print axioms binom_mono_bottom
#print axioms vandermonde_lower
#print axioms binom_two_large
#print axioms dominant_order_two

end EvenPunctured71
