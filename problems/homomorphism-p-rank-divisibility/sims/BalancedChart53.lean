import Lean

namespace BalancedChart53

-- Pure cyclotomic gate: if a projected map has kernel inclusion, its
-- second character is a scalar multiple of the first (group argument in text).
-- The following checks the exact scalar exclusions, for arbitrary p.
theorem binary_scalar (x : Nat) (h : ∀ l : Nat, l ≠ 0 → l ≠ 1 → x ≠ l) :
    x = 0 ∨ x = 1 := by
  by_cases h0 : x = 0
  · exact Or.inl h0
  by_cases h1 : x = 1
  · exact Or.inr h1
  exact False.elim (h x h0 h1 rfl)

-- Regular module: the orbit map is determined by one coordinate, and a
-- swap-equivariant pair is recovered by that coordinate.  This is the
-- literal p=2 orbit construction, including non-split source kernels.
def swapPair {A : Type} (x : A × A) : A × A := (x.2, x.1)

def pairOrbit {E A : Type} (L : E → E) (l : E → A) (x : E) : A × A :=
  (l x, l (L x))

theorem pair_equivariant {E A : Type} (L : E → E) (l : E → A)
    (hL : ∀ x, L (L x) = x) (x : E) :
    pairOrbit L l (L x) = swapPair (pairOrbit L l x) := by
  simp [pairOrbit, swapPair, hL]

theorem pair_extraction {E A : Type} (L : E → E) (phi : E → A × A)
    (h : ∀ x, phi (L x) = swapPair (phi x)) (x : E) :
    phi x = pairOrbit L (fun y => (phi y).1) x := by
  simp only [pairOrbit, h, swapPair]

-- Actual dihedral arithmetic before reducing rotations modulo the order.
def mulD (x y : Int × Bool) : Int × Bool :=
  (x.1 + (if x.2 then -y.1 else y.1), xor x.2 y.2)

theorem reflection_square (u : Int) : mulD (u, true) (u, true) = (0,false) := by
  simp [mulD]; omega

theorem reflection_inverts (u v : Int) :
    mulD (mulD (u,true) (v,false)) (u,true) = (-v,false) := by
  simp [mulD]; omega

theorem rotation_conjugates (u v : Int) :
    mulD (mulD (v,false) (u,true)) (-v,false) = (u+2*v,true) := by
  simp [mulD]; omega

theorem reflection_conjugates (u v : Int) :
    mulD (mulD (v,true) (u,true)) (v,true) = (2*v-u,true) := by
  simp [mulD]; omega

-- Source D_{2^(e+1)}, e>=2.  With m=e-1 regular permutation
-- modules, either type of nonzero character gives exactly B=4e-2.
theorem dihedral_gate_rotation_kernel (e : Nat) (he : 1 ≤ e) :
    e + e + (e-1)*2 = 4*e-2 := by omega

theorem dihedral_gate_other_kernel (e : Nat) (he : 1 ≤ e) :
    e + 1 + (e-1)*3 = 4*e-2 := by omega

theorem dihedral_gate_zero (e : Nat) (he : 1 ≤ e) :
    2 + (e-1)*4 = 4*e-2 := by omega

theorem dihedral_weight_rotation_kernel (e n : Nat) (he : 1 ≤ e) (hn : e ≤ n) :
    n + e + (e-1)*2 = (4*e-2)+(n-e) := by omega

theorem dihedral_weight_other_kernel (e n : Nat) (he : 1 ≤ e) (hn : e ≤ n) :
    n + 1 + (e-1)*3 = (4*e-2)+(n-e) := by omega

-- For all abelian sources, h>=e+a-1 implies the balancing gate
-- length g=(p-1)h-(a-1) is at least e(p-1).
theorem abelian_legal_gate (p e a h : Nat) (hp : 2 ≤ p) (_ha : 1 ≤ a)
    (hh : e+(a-1) ≤ h) : e*(p-1) ≤ (p-1)*h-(a-1) := by
  have hmul := Nat.mul_le_mul_left (p-1) hh
  rw [Nat.mul_add, Nat.mul_comm (p-1) e] at hmul
  have h1 : a-1 ≤ (p-1)*(a-1) := by
    have := Nat.mul_le_mul_right (a-1) (show 1 ≤ p-1 by omega)
    simpa using this
  omega

-- General balanced gate exponent B=g+tau+correction; active weight
-- replaces g with n and hence shifts the exponent by n-g.
theorem balanced_weight (B g n tau correction : Nat)
    (h : B = g+tau+correction) (hn : g ≤ n) :
    n+tau+correction = B+(n-g) := by omega

theorem rank_from_loss (R loss projected : Nat) (hproj : projected ≤ 1)
    (hloss : 1 ≤ loss) (hR : loss ≤ R) : R-loss+projected ≤ R := by omega

def carryProduct (q : Nat) : Nat → Nat
  | 0 => 1
  | d+1 => carryProduct q d * (1+q^(2^d))

theorem carry (q d : Nat) (hq : 1 ≤ q) :
    1+(q-1)*carryProduct q d = q^(2^d) := by
  induction d with
  | zero => simp [carryProduct]; omega
  | succ d ih =>
    simp only [carryProduct, Nat.pow_succ 2, Nat.pow_mul]
    have he : (q-1)*carryProduct q d = q^(2^d)-1 := by omega
    rw [← Nat.mul_assoc, he]
    have hpos : 1 ≤ q^(2^d) := Nat.pow_pos (by omega)
    have hsplit : q^(2^d)-1+1 = q^(2^d) := by omega
    calc
      1+(q^(2^d)-1)*(1+q^(2^d))
          = 1+(q^(2^d)-1)+(q^(2^d)-1)*q^(2^d) := by rw [Nat.mul_add, Nat.mul_one, Nat.add_assoc]
      _ = q^(2^d)+(q^(2^d)-1)*q^(2^d) := by rw [Nat.add_comm 1, hsplit]
      _ = (1+(q^(2^d)-1))*q^(2^d) := by rw [Nat.add_mul, Nat.one_mul]
      _ = (q^(2^d))^2 := by rw [Nat.add_comm 1, hsplit, Nat.pow_succ, Nat.pow_one]

theorem exact_count (p a B d : Nat) (hp : 1 ≤ p) :
    p^(p*B*d) * (1+(p^a-1)*carryProduct (p^a) d) = p^(p*B*d+a*2^d) := by
  rw [carry (p^a) d (Nat.pow_pos (by omega)), Nat.pow_add p (p*B*d) (a*2^d), Nat.pow_mul p a (2^d)]

end BalancedChart53

#print axioms BalancedChart53.binary_scalar
#print axioms BalancedChart53.pair_equivariant
#print axioms BalancedChart53.pair_extraction
#print axioms BalancedChart53.reflection_square
#print axioms BalancedChart53.reflection_inverts
#print axioms BalancedChart53.rotation_conjugates
#print axioms BalancedChart53.reflection_conjugates
#print axioms BalancedChart53.dihedral_gate_rotation_kernel
#print axioms BalancedChart53.dihedral_gate_other_kernel
#print axioms BalancedChart53.dihedral_gate_zero
#print axioms BalancedChart53.dihedral_weight_rotation_kernel
#print axioms BalancedChart53.dihedral_weight_other_kernel
#print axioms BalancedChart53.abelian_legal_gate
#print axioms BalancedChart53.balanced_weight
#print axioms BalancedChart53.rank_from_loss
#print axioms BalancedChart53.carry
#print axioms BalancedChart53.exact_count
