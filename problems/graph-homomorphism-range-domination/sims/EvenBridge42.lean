import Std
namespace EvenBridge42

def fib : Nat → Int
  | 0 => 0
  | 1 => 1
  | n+2 => fib (n+1) + fib n

theorem fib_nonneg (n : Nat) : 0 ≤ fib n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => decide
    | succ n =>
      cases n with
      | zero => decide
      | succ k =>
        have h1 := ih (k+1) (by omega)
        have h0 := ih k (by omega)
        rw [fib]
        omega

theorem fib_add (m n : Nat) :
    fib (m+n+1) = fib (m+1)*fib (n+1) + fib m * fib n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    cases n with
    | zero => simp [fib]
    | succ n =>
      cases n with
      | zero => simp [fib]
      | succ k =>
        have h1 := ih (k+1) (by omega)
        have h0 := ih k (by omega)
        have harg : m + k.succ.succ + 1 = (m+k+1)+2 := by omega
        rw [harg, fib]
        rw [show m+k+1+1 = m+(k+1)+1 by omega, h1, h0]
        simp only [fib, Int.mul_add]
        omega

theorem fib_odd_recur (k : Nat) :
    fib (2*(k+2)+1) = 3*fib (2*(k+1)+1) - fib (2*k+1) := by
  have h0 : fib (2*k+3) = fib (2*k+2)+fib (2*k+1) := by
    rw [show 2*k+3=(2*k+1)+2 by omega, fib]
  have h1 : fib (2*k+4) = fib (2*k+3)+fib (2*k+2) := by
    rw [show 2*k+4=(2*k+2)+2 by omega, fib]
  have h2 : fib (2*k+5) = fib (2*k+4)+fib (2*k+3) := by
    rw [show 2*k+5=(2*k+3)+2 by omega, fib]
  rw [show 2*(k+2)+1=2*k+5 by omega, show 2*(k+1)+1=2*k+3 by omega]
  omega

def G (k : Nat) : Int := fib (2*k+1)

def D (i j k : Nat) : Int := G i*G j*G k-G (i+j+k-1)

-- Growth step for the odd Fibonacci difference, with exact integer operations.
theorem differenceGrowth (x y z : Int) (h : y ≥ x) (hy : 0 ≤ y) (hrec : z = 3*y-x) :
    z ≥ 2*y ∧ z-y ≥ y-x := by omega

-- The three disjoint families in the unit-kernel compensation.
theorem compensation (M0 M3 z0 z1 z2 z3 : Nat)
    (h2 : z1 ≤ z2) (h3 : z1 ≤ z3) :
    2*( (2*M0+M3)*z1 + M0*(z1+z3) + M3*(z0+z2)) ≥
      4*(2*M0+M3)*z1 := by
  have hA := Nat.mul_le_mul_left M0 (show z1+z1 ≤ z1+z3 by omega)
  have hB := Nat.mul_le_mul_left M3 (show z1 ≤ z0+z2 by omega)
  have hsum : (2*M0+M3)*z1 ≤ M0*(z1+z3)+M3*(z0+z2) := by
    calc
      (2*M0+M3)*z1 = M0*(z1+z1)+M3*z1 := by
        simp [Nat.two_mul, Nat.add_mul, Nat.mul_add]
      _ ≤ _ := Nat.add_le_add hA hB
  rw [Nat.mul_assoc]
  omega

-- The two defect bounds each consume at most half the same gain.
theorem twoDefects (gain a b : Nat) (ha : 2*a ≤ gain) (hb : 2*b ≤ gain) :
    a+b ≤ gain := by omega

theorem curvatureBound (base u x y : Int) (hu : 0 ≤ u) (hxy : y ≤ 2*x) :
    base + u*(y-2*x) ≤ base := by
  have h := Int.mul_nonneg hu (show 0 ≤ 2*x-y by omega)
  rw [Int.mul_sub] at h ⊢
  omega

theorem gradientEvenToOdd (l l' x : Int) (hl : l ≤ l') (hx : 0 ≤ x) : l-x ≤ l' := by omega

theorem gradientOddToEven (l l' x' : Int) (hl : l ≤ l') (hx : 0 ≤ x') : l ≤ l'+x' := by omega


-- H uses one unrestricted index and two positive indices.
def H (i j k : Nat) : Int := G i*G (j+1)*G (k+1)-G (i+j+k+1)

theorem Hbase (j k : Nat) : 0 ≤ H 0 j k ∧ H 0 j k ≤ H 1 j k := by
  have hJ : G (j+1) = fib (2*j+2)+fib (2*j+1) := by
    unfold G
    rw [show 2*(j+1)+1=(2*j+1)+2 by omega, fib]
  have hK : G (k+1) = fib (2*k+2)+fib (2*k+1) := by
    unfold G
    rw [show 2*(k+1)+1=(2*k+1)+2 by omega, fib]
  have h0 : G (j+k+1) = fib (2*j+2)*fib (2*k+2)+fib (2*j+1)*fib (2*k+1) := by
    unfold G
    rw [show 2*(j+k+1)+1=(2*j+1)+(2*k+1)+1 by omega, fib_add]
  have h1 : G (j+k+2) = G (j+1)*G (k+1)+fib (2*j+2)*fib (2*k+2) := by
    unfold G
    rw [show 2*(j+k+2)+1=(2*j+2)+(2*k+2)+1 by omega, fib_add]
    rw [show 2*(j+1)+1=2*j+2+1 by omega, show 2*(k+1)+1=2*k+2+1 by omega]
  have ha := Int.mul_nonneg (fib_nonneg (2*j+2)) (fib_nonneg (2*k+1))
  have hb := Int.mul_nonneg (fib_nonneg (2*j+1)) (fib_nonneg (2*k+2))
  have hc := Int.mul_nonneg (fib_nonneg (2*j+1)) (fib_nonneg (2*k+1))
  have hG0 : G 0=1 := by decide
  have hG1 : G 1=2 := by decide
  unfold H
  rw [hG0, hG1, show 0+j+k+1=j+k+1 by omega,
    show 1+j+k+1=j+k+2 by omega, h0, h1, hJ, hK]
  simp only [Int.one_mul, Int.mul_add, Int.add_mul, Int.mul_assoc]
  omega

theorem Hrec (i j k : Nat) : H (i+2) j k = 3*H (i+1) j k-H i j k := by
  have h0 : G (i+2)=3*G (i+1)-G i := fib_odd_recur i
  have h1 : G ((i+2)+j+k+1)=3*G ((i+1)+j+k+1)-G (i+j+k+1) := by
    rw [show (i+2)+j+k+1=(i+j+k+1)+2 by omega,
      show (i+1)+j+k+1=(i+j+k+1)+1 by omega]
    exact fib_odd_recur (i+j+k+1)
  unfold H
  rw [h0,h1]
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_assoc]
  omega

theorem Hmono (i j k : Nat) : 0 ≤ H (i+1) j k ∧ H i j k ≤ H (i+1) j k := by
  induction i with
  | zero =>
    change 0 ≤ H 1 j k ∧ H 0 j k ≤ H 1 j k
    have h := Hbase j k
    omega
  | succ i ih =>
    change 0 ≤ H (i+2) j k ∧ H (i+1) j k ≤ H (i+2) j k
    have hr := Hrec i j k
    omega

theorem Hbound (i j k : Nat) : (2:Int)^i * H 1 j k ≤ H (i+1) j k := by
  induction i with
  | zero => simp
  | succ i ih =>
    change (2:Int)^(i+1)*H 1 j k ≤ H (i+2) j k
    have hr := Hrec i j k
    have hm := Hmono i j k
    rw [Int.pow_succ, Int.mul_comm ((2:Int)^i) 2, Int.mul_assoc]
    omega

def E (i j k : Nat) : Int := H (i+1) j k

theorem Efirst (i j k : Nat) : (2:Int)^i*E 0 j k ≤ E i j k := Hbound i j k

theorem Eswap12 (i j k : Nat) : E i j k = E j i k := by
  unfold E H
  rw [show i+1+j+k+1=j+1+i+k+1 by omega]
  rw [Int.mul_comm (G (i+1)) (G (j+1))]

theorem Eswap23 (i j k : Nat) : E i j k = E i k j := by
  unfold E H
  rw [show i+1+j+k+1=i+1+k+j+1 by omega]
  rw [Int.mul_assoc, Int.mul_assoc, Int.mul_comm (G (j+1)) (G (k+1))]

theorem Ebound (i j k : Nat) : (3:Int)*2^(i+j+k) ≤ E i j k := by
  have hI := Efirst i j k
  have hJ := Efirst j 0 k
  rw [← Eswap12 0 j k] at hJ
  have hK := Efirst k 0 0
  rw [← Eswap12 0 k 0, ← Eswap23 0 0 k] at hK
  have hbase : E 0 0 0=3 := by decide
  rw [hbase] at hK
  have pI : 0 ≤ (2:Int)^i := Int.pow_nonneg (by decide)
  have pJ : 0 ≤ (2:Int)^j := Int.pow_nonneg (by decide)
  have h2 := Int.mul_le_mul_of_nonneg_left hK pJ
  have h3 := Int.mul_le_mul_of_nonneg_left (Int.le_trans h2 hJ) pI
  have h4 := Int.le_trans h3 hI
  simpa only [Int.pow_add, Int.mul_assoc, Int.mul_comm, Int.mul_left_comm] using h4

#print axioms Hbase
#print axioms Hrec
#print axioms Hmono
#print axioms Hbound
#print axioms Ebound
#print axioms fib_nonneg
#print axioms fib_add
#print axioms fib_odd_recur
#print axioms differenceGrowth
#print axioms compensation
#print axioms twoDefects
#print axioms curvatureBound
#print axioms gradientEvenToOdd
#print axioms gradientOddToEven
end EvenBridge42
