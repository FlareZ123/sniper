import Lean

namespace RegularAffine99

abbrev Vec (n : Nat) := Fin n → Bool

def zeroV {n : Nat} : Vec n := fun _ => false
def onesV {n : Nat} : Vec n := fun _ => true
def basis {n : Nat} (i : Fin n) : Vec n := fun j => decide (i = j)
def add {n : Nat} (x y : Vec n) : Vec n := fun j => Bool.xor (x j) (y j)
def scale {n : Nat} (b : Bool) (x : Vec n) : Vec n := fun j => b && x j

infixl:65 " +v " => add

@[simp] theorem add_apply {n} (x y : Vec n) (i : Fin n) :
    (x +v y) i = Bool.xor (x i) (y i) := rfl
@[simp] theorem scale_apply {n} (b : Bool) (x : Vec n) (i : Fin n) :
    scale b x i = (b && x i) := rfl
@[simp] theorem zero_apply {n} (i : Fin n) : (zeroV : Vec n) i = false := rfl
@[simp] theorem ones_apply {n} (i : Fin n) : (onesV : Vec n) i = true := rfl
@[simp] theorem add_zero {n} (x : Vec n) : x +v zeroV = x := by
  funext i; simp [add]
@[simp] theorem zero_add {n} (x : Vec n) : zeroV +v x = x := by
  funext i; simp [add]
@[simp] theorem add_self {n} (x : Vec n) : x +v x = zeroV := by
  funext i; simp [add]
theorem add_comm {n} (x y : Vec n) : x +v y = y +v x := by
  funext i; simp [add, Bool.xor_comm]
theorem add_assoc {n} (x y z : Vec n) : (x +v y) +v z = x +v (y +v z) := by
  funext i; simp [add]
theorem cancel_right {n} (x y z : Vec n) (h : x +v y = z) : x = z +v y := by
  rw [← h, add_assoc, add_self, add_zero]

def toggleLinear {n} (A : Vec n → Vec n) (i j : Fin n) (x : Vec n) : Vec n :=
  (A x +v scale (x j) (basis i)) +v scale (x i) (basis j)

def newKernel {n} (u v : Vec n) (d : Bool) : Vec n :=
  (u +v v) +v scale (!d) onesV

/-- The actual new null vector of a single-pair toggle, assuming the original
    adjacency operator has nullspace {0,ones}, and the two inverse covectors.
    Parity is supplied as a linear functional; no rank/Arf theorem is axiomatized. -/
theorem toggle_kernel_exact {n} (A : Vec n → Vec n) (p : Vec n → Bool)
    (i j : Fin n) (u v : Vec n) (d : Bool)
    (linear : ∀ x y, A (x +v y) = A x +v A y)
    (parityLinear : ∀ x y, p (x +v y) = Bool.xor (p x) (p y))
    (pZero : p zeroV = false)
    (pA : ∀ x, p (A x) = false)
    (pI : p (basis i) = true) (pJ : p (basis j) = true)
    (aZero : A zeroV = zeroV) (aOnes : A onesV = zeroV)
    (oldKernel : ∀ x, A x = zeroV → x = zeroV ∨ x = onesV)
    (Au : A u = basis i +v onesV) (Av : A v = basis j +v onesV)
    (ui : u i = false) (vj : v j = false)
    (uj : u j = d) (vi : v i = d) :
    let k := newKernel u v d
    k i = true ∧ k j = true ∧
      ∀ x, toggleLinear A i j x = zeroV ↔ x = zeroV ∨ x = k := by
  let w := u +v v
  let k := newKernel u v d
  have wi : w i = d := by simp [w, ui, vi]
  have wj : w j = d := by simp [w, uj, vj]
  have ki : k i = true := by cases d <;> simp [k, newKernel, ui, vi]
  have kj : k j = true := by cases d <;> simp [k, newKernel, uj, vj]
  have Aw : A w = basis i +v basis j := by
    rw [show w = u +v v from rfl, linear, Au, Av]
    funext a
    simp only [add_apply, ones_apply]
    cases (basis i a) <;> cases (basis j a) <;> decide
  have Ak : A k = basis i +v basis j := by
    rw [show k = w +v scale (!d) onesV from rfl, linear, Aw]
    cases d
    · have h : scale (!false) (onesV : Vec n) = onesV := by funext a; rfl
      rw [h, aOnes, add_zero]
    · have h : scale (!true) (onesV : Vec n) = zeroV := by funext a; rfl
      rw [h, aZero, add_zero]
  have scFalse (x : Vec n) : scale false x = zeroV := by funext a; rfl
  have scTrue (x : Vec n) : scale true x = x := by funext a; rfl
  refine ⟨ki, kj, ?_⟩
  intro x
  constructor
  · intro hx
    have hp := congrArg p hx
    rw [toggleLinear, parityLinear, parityLinear, pA, pZero] at hp
    have hi : p (scale (x i) (basis j)) = x i := by
      cases h : x i <;> simp [scFalse, scTrue, pZero, pJ]
    have hj : p (scale (x j) (basis i)) = x j := by
      cases h : x j <;> simp [scFalse, scTrue, pZero, pI]
    rw [hi, hj] at hp
    have same : x i = x j := by
      cases hii : x i <;> cases hjj : x j <;> simp [hii, hjj] at hp ⊢
    cases hii : x i
    · have hjj : x j = false := same.symm.trans hii
      have ax : A x = zeroV := by simpa [toggleLinear, hii, hjj, scFalse] using hx
      rcases oldKernel x ax with h | h
      · exact Or.inl h
      · have : x i = true := by rw [h]; rfl
        simp [hii] at this
    · have hjj : x j = true := same.symm.trans hii
      have ax : A x = basis i +v basis j := by
        have q : (A x +v basis i) +v basis j = zeroV := by
          simpa [toggleLinear, hii, hjj, scTrue] using hx
        rw [add_assoc] at q
        simpa using cancel_right (A x) (basis i +v basis j) zeroV q
      have az : A (x +v w) = zeroV := by rw [linear, ax, Aw, add_self]
      rcases oldKernel (x +v w) az with h | h
      · have xx : x = w := by simpa using cancel_right x w zeroV h
        have dd : d = true := by
          have q := congrArg (fun z : Vec n => z i) xx
          simpa [hii, wi] using q.symm
        right
        simp [newKernel, ← show w = u +v v from rfl, dd, scFalse, xx]
      · have xx : x = onesV +v w := cancel_right x w onesV h
        have dd : d = false := by
          have q := congrArg (fun z : Vec n => z i) xx
          simp [hii, wi] at q
          cases d <;> simp_all
        right
        simp [newKernel, ← show w = u +v v from rfl, dd, scTrue, xx, add_comm]
  · intro hx
    rcases hx with h | h
    · subst x
      simp [toggleLinear, aZero, scFalse]
    · subst x
      change toggleLinear A i j k = zeroV
      rw [toggleLinear, ki, kj, scTrue, scTrue, Ak, add_assoc]
      rw [add_self]

-- The radical's q_b value for b=1+|E(H)| mod 2 is c_i+c_j.
theorem radical_quadratic_identity (d ci cj : Bool) :
    Bool.xor (Bool.xor (Bool.xor (Bool.xor (!d) ci) cj) d) true =
      Bool.xor ci cj := by
  cases d <;> cases ci <;> cases cj <;> decide

-- In the d=0 case the shear expansion cancels the toggle monomial.
theorem shear_value_identity (qx xi xj cj : Bool) :
    Bool.xor (Bool.xor (Bool.xor qx (xi && cj)) (xi && xj)) (xi && xj) =
      Bool.xor qx (xi && cj) := by
  cases qx <;> cases xi <;> cases xj <;> cases cj <;> decide

-- In the d=1 quotient, the added plane has a singular first vector.
theorem quotient_arf_identity (a c : Bool) :
    Bool.xor (Bool.xor a (c && c)) c = Bool.xor a (false && c) := by
  cases a <;> cases c <;> decide

theorem true_twin_colors (ci cj : Bool)
    (h : Bool.xor (Bool.xor ci cj) true = true) : ci = cj := by
  cases ci <;> cases cj <;> simp_all

-- Weighted split-quotient obstruction, the exact single-bag arithmetic.
theorem weighted_split_bag (d c r t s : Nat)
    (h1 : c + r = d) (h2 : t + s = d) (hs : s ≤ c) (ht : t ≤ r) :
    t = r ∧ s = c := by omega

theorem unique_odd_star (d t leaf count : Nat)
    (h1 : t + leaf = d) (h2 : t + count * leaf = d) (hp : leaf > 0) :
    count = 1 := by
  have he : count * leaf = 1 * leaf := by omega
  exact Nat.eq_of_mul_eq_mul_right hp he

#print axioms toggle_kernel_exact
#print axioms radical_quadratic_identity
#print axioms shear_value_identity
#print axioms quotient_arf_identity
#print axioms true_twin_colors
#print axioms weighted_split_bag
#print axioms unique_odd_star

end RegularAffine99
