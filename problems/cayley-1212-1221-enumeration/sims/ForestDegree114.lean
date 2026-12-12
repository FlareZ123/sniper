import Std

namespace ForestDegree114

/-- Negative-binomial coefficients: B p d = [z^d](1-z)^(-p). -/
def B : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | p+1, d+1 => B p (d+1) + B (p+1) d
termination_by p d => (p,d)

@[simp] theorem B_zero_deg (p : Nat) : B p 0 = 1 := by cases p <;> simp [B]
@[simp] theorem B_zero_pos (d : Nat) : B 0 (d+1) = 0 := by simp [B]
@[simp] theorem B_pascal (p d : Nat) :
    B (p+1) (d+1) = B p (d+1) + B (p+1) d := by simp [B]

def conv (a b : Nat → Nat) : Nat → Nat
  | 0 => a 0 * b 0
  | n+1 => a 0 * b (n+1) + conv (fun i => a (i+1)) b n

theorem conv_zero (b : Nat → Nat) (n : Nat) : conv (fun _ => 0) b n = 0 := by
  induction n with
  | zero => simp [conv]
  | succ n ih => simp [conv,ih]

theorem conv_add (a a' b : Nat → Nat) (n : Nat) :
    conv (fun i => a i + a' i) b n = conv a b n + conv a' b n := by
  induction n generalizing a a' with
  | zero => simp [conv,Nat.add_mul]
  | succ n ih =>
    simp only [conv,Nat.add_mul,ih]
    omega

def shift (a : Nat → Nat) : Nat → Nat
  | 0 => 0
  | i+1 => a i

theorem conv_shift (a b : Nat → Nat) (n : Nat) :
    conv (shift a) b (n+1) = conv a b n := by simp [conv,shift]

theorem B_succ_fun (p : Nat) : B (p+1) = fun i => B p i + shift (B (p+1)) i := by
  funext i
  cases i <;> simp [shift]

theorem conv_Bzero (b : Nat → Nat) (n : Nat) : conv (B 0) b n = b n := by
  cases n with
  | zero => simp [conv]
  | succ n => simp [conv,conv_zero]

/-- Exact Vandermonde allocation for all nonnegative reservoir sizes. -/
theorem vandermonde (p q d : Nat) : conv (B p) (B q) d = B (p+q) d := by
  induction p generalizing d with
  | zero => simp [conv_Bzero]
  | succ p ih =>
    induction d with
    | zero => simp [conv]
    | succ d ihd =>
      have he := congrArg (fun a => conv a (B q) (d+1)) (B_succ_fun p)
      rw [he,conv_add,conv_shift,ih,ihd]
      have h : p+1+q = p+q+1 := by omega
      rw [h,B_pascal]

@[simp] theorem B_one (d : Nat) : B 1 d = 1 := by
  induction d with
  | zero => simp
  | succ d ih => simp [ih]

@[simp] theorem B_degree_one (p : Nat) : B p 1 = p := by
  induction p with
  | zero => simp
  | succ p ih => simp [ih]

/-- Symmetry of the positive reservoir-size/degree coordinates. -/
theorem B_symm (p d : Nat) : B (p+1) d = B (d+1) p := by
  induction p generalizing d with
  | zero => simp
  | succ p ih =>
    induction d with
    | zero => simp
    | succ d ihd =>
      rw [B_pascal (p+1) d,ih (d+1),ihd,B_pascal (d+1) p]
      omega

/-- The up operator, including p=0. -/
theorem up_binomial (p d : Nat) : p * B (p+1) d = (d+1) * B p (d+1) := by
  induction p generalizing d with
  | zero => simp
  | succ p ih =>
    induction d with
    | zero => simp
    | succ d ihd =>
      rw [B_pascal, Nat.mul_add, ihd, B_pascal p (d+1), Nat.mul_add]
      have h := ih (d+1)
      rw [← h]
      simp only [Nat.add_mul, Nat.one_mul]
      omega

/-- The split convolution after reindexing the two pieces by their lengths.
The summands are B_(l)(a) B_(m)(p+1-a), a=1,...,p. -/
def splitSum (l m : Nat) (p : Nat) : Nat :=
  conv (fun i => B (i+1) l) (fun j => B (j+1) m) p

theorem split_binomial (l m p : Nat) :
    splitSum l m p = B (p+1) (l+m+1) := by
  unfold splitSum
  have hl : (fun i => B (i+1) l) = B (l+1) := by
    funext i; exact B_symm i l
  have hm : (fun j => B (j+1) m) = B (m+1) := by
    funext j; exact B_symm j m
  rw [hl,hm,vandermonde]
  have he : l+1+(m+1) = l+m+1+1 := by omega
  rw [he,B_symm]

/-- Degree charge across one structural transition. -/
theorem degree_charge (old succ absorbed swallowed constrained : Nat)
    (h : old + absorbed = succ + swallowed + constrained) :
    old <= succ + swallowed + constrained := by omega

/-- Across a complete prefix, swallowed-root balance and endpoint charge
bound the cumulative degree by three times the number of lower labels. -/
theorem full_charge (n r swallowed constrained degree : Nat)
    (hr : r + swallowed = n) (hc : constrained <= 2*n)
    (hd : degree <= r + swallowed + constrained) : degree <= 3*n := by omega

#print axioms vandermonde
#print axioms B_symm
#print axioms up_binomial
#print axioms split_binomial
#print axioms degree_charge
#print axioms full_charge
end ForestDegree114
