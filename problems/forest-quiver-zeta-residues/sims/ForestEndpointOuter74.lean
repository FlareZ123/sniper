import Std

/-! Arithmetic certificates for the rank-two endpoint-tie argument.
The rational-function expansion, p-adic convergence and the hull theorem
are separate mathematical inputs, not asserted to be formalized here. -/
namespace ForestEndpointOuter74

-- The strict margins used in the normalized expansion.
theorem low_degree_margins (a b A B c M S : Nat)
    (hc : 0 < c) (hS : S = a + b) (hA : A < b)
    (hB : b < B) (hM : M = A + B + c) :
    A < S ∧ A < M - b ∧ S < M + a - A ∧ A < M + a := by
  omega

-- Two or three inner cuts suffice to separate the other endpoint term.
theorem gap_from_three_right (a b A S T E : Nat)
    (hS : S = a+b) (hb : A < b) (hT : 3*b < T)
    (hE : T = S+E) (ha : a < A) : A < E := by
  omega

theorem gap_from_three_left (a b A S T E : Nat)
    (hS : S = a+b) (h3 : A + 2*a < S)
    (hT : 2*b < T) (hE : T = S+E) : A < E := by
  omega

-- Even when P=Q=2, the competing inner term misses all outer carries.
theorem gap_exceeds_twice_outer (a b A1 A2 S T E u : Nat)
    (hS : S = a+b) (h12 : A1 < A2) (hS2 : A1+A2 ≤ S)
    (hu : a+u < A1) (hT : 2*b < T) (hE : T=S+E) : 2*u < E := by
  omega

theorem final_carry_before_competitor (g L u E : Nat)
    (hL : 2 ≤ L) (hu : u=(L-1)*g) (hE : 2*u < E) : L*g < E := by
  have h : L ≤ 2*(L-1) := by omega
  have hp := Nat.mul_le_mul_right g h
  rw [Nat.mul_assoc] at hp
  omega

-- Doubling an aligned digit is exactly a one-step binary carry.
theorem binary_carry (k : Nat) : 2^k + 2^k = 2^(k+1) := by
  rw [Nat.pow_succ]
  omega

-- The first inner cut is the next carry, strictly above the last gap.
theorem short_endpoint (a g L u A1 : Nat)
    (hL : 0 < L) (hu : u = (L-1)*g) (hA1 : A1 = L*g)
    (hcut : a+u < A1) : a < g := by
  have h : L = (L-1)+1 := by omega
  calc
    a < A1-u := by omega
    _ = g := by
      rw [hA1, hu]
      conv => lhs; lhs; rw [h, Nat.add_mul, Nat.one_mul]
      omega

-- The first nonaligned denominator has precisely the endpoint residue.
theorem off_lattice (g a M S C f s : Nat)
    (hag : a < g) (hM : M = f*g) (hS : S = s*g)
    (hC : C+S = M+a) : C%g = a := by
  have h := congrArg (fun n : Nat => n % g) hC
  have hsg : (s*g)%g = 0 := by simp
  have hfg : (f*g)%g = 0 := by simp
  rw [hS, hM] at h
  have hl : (C+s*g)%g = C%g := by
    rw [Nat.add_mod, hsg, Nat.add_zero, Nat.mod_mod]
  have hr : (f*g+a)%g = a := by
    rw [Nat.add_mod, hfg, Nat.zero_add, Nat.mod_mod, Nat.mod_eq_of_lt hag]
  exact hl.symm.trans (h.trans hr)

-- F_L corrections are strictly later than this off-lattice denominator.
theorem first_off_lattice (M a b A S C : Nat)
    (hS : S = a+b) (hSA : A < S) (hMb : b < M)
    (hC : C = M-b) : C < M+a-A ∧ C < M+a := by
  omega

-- Scale the final mass budget by the positive radical degree.
theorem outer_count (L P g a A S b M f : Nat)
    (hL : 2 ≤ L) (hP : 2 ≤ P) (hg : 0 < g) (ha : a < g)
    (hA : L*g ≤ A) (hS : P*(L*g) ≤ S)
    (hb : a+b=S) (hM : M=f*g) (hmass : A+b < M) : L+P ≤ f := by
  have hL2 : 2*g ≤ L*g := Nat.mul_le_mul_right g hL
  have hP2 : P*(2*g) ≤ P*(L*g) := Nat.mul_le_mul_left P hL2
  have hP1 : (P+1) ≤ P*2 := by omega
  have hPg := Nat.mul_le_mul_right g hP1
  rw [Nat.mul_assoc] at hPg
  have hPg' : (P+1)*g = P*g+g := by rw [Nat.add_mul, Nat.one_mul]
  rw [hPg'] at hPg
  have hbg : P*g < b := by omega
  have hLP : (L+P)*g = L*g+P*g := Nat.add_mul ..
  have ht : (L+P)*g < f*g := by omega
  exact Nat.le_of_lt ((Nat.mul_lt_mul_right hg).mp ht)

-- If the opposite inner term is early enough, its length is bounded.
theorem opposite_count (g a b M f S T Q : Nat)
    (hg : 0 < g) (ha : a < g) (hs : 2*g ≤ S)
    (hb : a+b=S) (hM : M=f*g)
    (hT : Q*b < T) (hbound : T ≤ M+a) : Q ≤ f := by
  have hb' : g < b := by omega
  have hq : Q*g ≤ Q*b := Nat.mul_le_mul_left Q (Nat.le_of_lt hb')
  have hfg : (f+1)*g = f*g+g := by rw [Nat.add_mul, Nat.one_mul]
  have ht : Q*g < (f+1)*g := by omega
  have := (Nat.mul_lt_mul_right hg).mp ht
  omega

theorem hull_budget (L P Q f I : Nat)
    (hLP : L+P ≤ f) (hQ : Q ≤ f) (hI : I=L+P+Q) : I ≤ 4*f := by
  omega

#print axioms low_degree_margins
#print axioms gap_from_three_right
#print axioms gap_from_three_left
#print axioms gap_exceeds_twice_outer
#print axioms final_carry_before_competitor
#print axioms binary_carry
#print axioms short_endpoint
#print axioms off_lattice
#print axioms first_off_lattice
#print axioms outer_count
#print axioms opposite_count
#print axioms hull_budget

end ForestEndpointOuter74
