import Std

/-! Equational exponent-three lemma and the abstract length-five
    commutator-word reduction. The bridge through the lower central
    associated graded Lie ring is supplied in the analytic proof. -/
namespace TernaryWitness64

class BareGroup (G : Type) extends Mul G, One G, Inv G where
  assoc : ∀ a b c : G, (a * b) * c = a * (b * c)
  oneMul : ∀ a : G, 1 * a = a
  mulOne : ∀ a : G, a * 1 = a
  invMul : ∀ a : G, a⁻¹ * a = 1
  mulInv : ∀ a : G, a * a⁻¹ = 1

section Group
variable {G : Type} [BareGroup G]
local notation "assoc" => BareGroup.assoc
local notation "oneMul" => BareGroup.oneMul
local notation "mulOne" => BareGroup.mulOne
local notation "invMul" => BareGroup.invMul
local notation "mulInv" => BareGroup.mulInv

theorem right_inverse_unique (a b : G) (h : a * b = 1) : b = a⁻¹ := by
  calc
    b = 1 * b := (oneMul b).symm
    _ = (a⁻¹ * a) * b := by rw [invMul]
    _ = a⁻¹ * (a * b) := assoc _ _ _
    _ = a⁻¹ := by rw [h, mulOne]

theorem inverse_involutive (a : G) : (a⁻¹)⁻¹ = a :=
  (right_inverse_unique a⁻¹ a (invMul a)).symm

theorem inverse_product (a b : G) : (a*b)⁻¹ = b⁻¹*a⁻¹ := by
  symm
  apply right_inverse_unique
  rw [assoc, ← assoc b, mulInv, oneMul, mulInv]

theorem square_inverse (cube : ∀ a : G, (a*a)*a = 1) (a : G) : a*a = a⁻¹ := by
  calc
    a*a = (a*a)*1 := (mulOne _).symm
    _ = (a*a)*(a*a⁻¹) := by rw [mulInv]
    _ = ((a*a)*a)*a⁻¹ := (assoc _ _ _).symm
    _ = a⁻¹ := by rw [cube, oneMul]

theorem sandwich_inverse (cube : ∀ a : G, (a*a)*a = 1) (a b : G) :
    (a*b)*a = (b⁻¹*a⁻¹)*b⁻¹ := by
  calc
    (a*b)*a = ((a*b)*a)*1 := (mulOne _).symm
    _ = ((a*b)*a)*(b*b⁻¹) := by rw [mulInv]
    _ = (((a*b)*a)*b)*b⁻¹ := (assoc _ _ _).symm
    _ = ((a*b)*(a*b))*b⁻¹ := by rw [assoc (a*b) a b]
    _ = (b⁻¹*a⁻¹)*b⁻¹ := by rw [square_inverse cube, inverse_product]

def conjugate (a b : G) : G := (b⁻¹*a)*b

def comm (a b : G) : G := a⁻¹ * conjugate a b

theorem exponent_three_commutes_conjugate
    (cube : ∀ a : G, (a*a)*a = 1) (a b : G) :
    a * conjugate a b = conjugate a b * a := by
  have hh : (b⁻¹*b⁻¹) = b := by
    rw [square_inverse cube, inverse_involutive]
  calc
    a * conjugate a b = ((a*b⁻¹)*a)*b := by
      unfold conjugate
      rw [← assoc, ← assoc]
    _ = b*a⁻¹*b⁻¹ := by
      rw [sandwich_inverse cube, inverse_involutive, assoc (b*a⁻¹) b b,
        square_inverse cube]
    _ = conjugate a b * a := by
      symm
      unfold conjugate
      calc
        ((b⁻¹*a)*b)*a = b⁻¹*((a*b)*a) := by rw [assoc b⁻¹ a b, assoc]
        _ = b⁻¹*((b⁻¹*a⁻¹)*b⁻¹) := by rw [sandwich_inverse cube]
        _ = ((b⁻¹*b⁻¹)*a⁻¹)*b⁻¹ := by rw [← assoc, ← assoc]
        _ = b*a⁻¹*b⁻¹ := by rw [hh]

theorem commutes_comm_left
    (cube : ∀ a : G, (a*a)*a = 1) (a b : G) : a * comm a b = comm a b * a := by
  unfold comm
  rw [← assoc a, mulInv, oneMul, assoc a⁻¹, ← exponent_three_commutes_conjugate cube,
    ← assoc, invMul, oneMul]

theorem comm_inverse_swap (a b : G) : (comm a b)⁻¹ = comm b a := by
  unfold comm conjugate
  rw [inverse_product, inverse_product, inverse_product, inverse_involutive,
    inverse_involutive, ← assoc, assoc b⁻¹ a⁻¹ b, assoc]

theorem inverse_commutes (a b : G) (h : a*b = b*a) : a*b⁻¹ = b⁻¹*a := by
  calc
    a*b⁻¹ = 1*(a*b⁻¹) := (oneMul _).symm
    _ = (b⁻¹*b)*(a*b⁻¹) := by rw [invMul]
    _ = b⁻¹*((b*a)*b⁻¹) := by rw [assoc, ← assoc b a b⁻¹]
    _ = b⁻¹*((a*b)*b⁻¹) := by rw [← h]
    _ = b⁻¹*a := by rw [assoc a b b⁻¹, mulInv, mulOne]

theorem exponent_three_right_engel
    (cube : ∀ a : G, (a*a)*a = 1) (a b : G) : comm (comm a b) b = 1 := by
  have h := inverse_commutes b (comm b a) (commutes_comm_left cube b a)
  rw [comm_inverse_swap] at h
  change (comm a b)⁻¹ * ((b⁻¹ * comm a b) * b) = 1
  rw [assoc b⁻¹, ← h, ← assoc b⁻¹ b, invMul, oneMul, invMul]

end Group

section Words
variable {V : Type}

/-- X,Y are the two right bracket operations on the derived layers.
    Engel square-zero and the Jacobi equality on C kill all words of
    length three after the initial commutator C=[X,Y]. -/
def op (X Y : V → V) : Bool → V → V
  | false => X
  | true => Y

theorem three_brackets_zero (X Y : V → V) (z c : V)
    (xz : X z = z) (yz : Y z = z)
    (xx : ∀ v, X (X v) = z) (yy : ∀ v, Y (Y v) = z)
    (xy : Y (X c) = X (Y c)) (a b d : Bool) :
    op X Y d (op X Y b (op X Y a c)) = z := by
  cases a <;> cases b <;> cases d <;>
    simp only [op, xx, yy, xz, yz]
  · rw [xy, xx]
  · rw [← xy, yy]

def word (X Y : V → V) (c : V) : List Bool → V
  | [] => c
  | a::w => word X Y (op X Y a c) w

theorem zero_word (X Y : V → V) (z : V) (xz : X z = z) (yz : Y z = z) :
    ∀ w, word X Y z w = z := by
  intro w
  induction w with
  | nil => rfl
  | cons a w ih =>
    cases a <;> simp only [word, op, xz, yz, ih]

theorem all_long_words_zero (X Y : V → V) (z c : V)
    (xz : X z = z) (yz : Y z = z)
    (xx : ∀ v, X (X v) = z) (yy : ∀ v, Y (Y v) = z)
    (xy : Y (X c) = X (Y c)) (a b d : Bool) (tail : List Bool) :
    word X Y c (a::b::d::tail) = z := by
  simp only [word]
  rw [three_brackets_zero X Y z c xz yz xx yy xy]
  exact zero_word X Y z xz yz tail

end Words
end TernaryWitness64

#print axioms TernaryWitness64.exponent_three_commutes_conjugate
#print axioms TernaryWitness64.exponent_three_right_engel
#print axioms TernaryWitness64.three_brackets_zero
#print axioms TernaryWitness64.all_long_words_zero
