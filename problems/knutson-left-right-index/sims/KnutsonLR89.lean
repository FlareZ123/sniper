import Std

/-! Duro Q2.2 and Q2.3: exact six-element group-ring counterexample.
The ordinary module category of the function Hopf algebra C^S3 has this
integral convolution ring, by the explicit weight-space calculation in the
manuscript. All virtual coefficients here are arbitrary integers. -/
namespace KnutsonLR89

def perm (g : Fin 6) (i : Fin 3) : Fin 3 :=
  Fin.ofNat 3 (([[0,1,2], [0,2,1], [1,0,2], [1,2,0], [2,0,1], [2,1,0]].getD g.val []).getD i.val 0)

def mul (g h : Fin 6) : Fin 6 :=
  Fin.ofNat 6 (([[0,1,2,3,4,5], [1,0,4,5,2,3], [2,3,0,1,5,4], [3,2,5,4,0,1], [4,5,1,0,3,2], [5,4,3,2,1,0]].getD g.val []).getD h.val 0)

def inv (g : Fin 6) : Fin 6 := Fin.ofNat 6 ([0,1,2,4,3,5].getD g.val 0)

theorem permutation_data : (∀ g : Fin 6, ∀ i j : Fin 3, perm g i = perm g j → i=j) ∧
    (∀ g h : Fin 6, (∀ i : Fin 3, perm g i = perm h i) → g=h) ∧
    (∀ g h : Fin 6, ∀ i : Fin 3, perm (mul g h) i = perm g (perm h i)) := by decide

theorem group_laws : (∀ g h k : Fin 6, mul (mul g h) k = mul g (mul h k)) ∧
    (∀ g : Fin 6, mul 0 g = g ∧ mul g 0 = g ∧ mul (inv g) g = 0 ∧ mul g (inv g) = 0) := by decide

abbrev E := Fin 6 → Int

def convolution (a b : E) (k : Fin 6) : Int :=
  ((List.finRange 6).map fun i => ((List.finRange 6).map fun j => if mul i j = k then a i * b j else 0).sum).sum

def x : E := fun g => ([2,2,1,1,0,0] : List Int).getD g.val 0
def r (n : Int) : E := fun _ => n
def inverseRight : E := fun g => ([-1,1,1,0,0,0] : List Int).getD g.val 0
def inverseLeft3 : E := fun g => ([1,0,1,1,0,0] : List Int).getD g.val 0

theorem right_inverse : ∀ k : Fin 6, convolution inverseRight x k = r 1 k := by decide

theorem left_inverse_three : ∀ k : Fin 6, convolution x inverseLeft3 k = r 3 k := by decide

@[simp] theorem mul_0_0 : mul 0 0 = 0 := by decide
@[simp] theorem mul_0_1 : mul 0 1 = 1 := by decide
@[simp] theorem mul_0_2 : mul 0 2 = 2 := by decide
@[simp] theorem mul_0_3 : mul 0 3 = 3 := by decide
@[simp] theorem mul_0_4 : mul 0 4 = 4 := by decide
@[simp] theorem mul_0_5 : mul 0 5 = 5 := by decide
@[simp] theorem mul_1_0 : mul 1 0 = 1 := by decide
@[simp] theorem mul_1_1 : mul 1 1 = 0 := by decide
@[simp] theorem mul_1_2 : mul 1 2 = 4 := by decide
@[simp] theorem mul_1_3 : mul 1 3 = 5 := by decide
@[simp] theorem mul_1_4 : mul 1 4 = 2 := by decide
@[simp] theorem mul_1_5 : mul 1 5 = 3 := by decide
@[simp] theorem mul_2_0 : mul 2 0 = 2 := by decide
@[simp] theorem mul_2_1 : mul 2 1 = 3 := by decide
@[simp] theorem mul_2_2 : mul 2 2 = 0 := by decide
@[simp] theorem mul_2_3 : mul 2 3 = 1 := by decide
@[simp] theorem mul_2_4 : mul 2 4 = 5 := by decide
@[simp] theorem mul_2_5 : mul 2 5 = 4 := by decide
@[simp] theorem mul_3_0 : mul 3 0 = 3 := by decide
@[simp] theorem mul_3_1 : mul 3 1 = 2 := by decide
@[simp] theorem mul_3_2 : mul 3 2 = 5 := by decide
@[simp] theorem mul_3_3 : mul 3 3 = 4 := by decide
@[simp] theorem mul_3_4 : mul 3 4 = 0 := by decide
@[simp] theorem mul_3_5 : mul 3 5 = 1 := by decide
@[simp] theorem mul_4_0 : mul 4 0 = 4 := by decide
@[simp] theorem mul_4_1 : mul 4 1 = 5 := by decide
@[simp] theorem mul_4_2 : mul 4 2 = 1 := by decide
@[simp] theorem mul_4_3 : mul 4 3 = 0 := by decide
@[simp] theorem mul_4_4 : mul 4 4 = 3 := by decide
@[simp] theorem mul_4_5 : mul 4 5 = 2 := by decide
@[simp] theorem mul_5_0 : mul 5 0 = 5 := by decide
@[simp] theorem mul_5_1 : mul 5 1 = 4 := by decide
@[simp] theorem mul_5_2 : mul 5 2 = 3 := by decide
@[simp] theorem mul_5_3 : mul 5 3 = 2 := by decide
@[simp] theorem mul_5_4 : mul 5 4 = 1 := by decide
@[simp] theorem mul_5_5 : mul 5 5 = 0 := by decide
@[simp] theorem x_0 : x 0 = 2 := by decide
@[simp] theorem x_1 : x 1 = 2 := by decide
@[simp] theorem x_2 : x 2 = 1 := by decide
@[simp] theorem x_3 : x 3 = 1 := by decide
@[simp] theorem x_4 : x 4 = 0 := by decide
@[simp] theorem x_5 : x 5 = 0 := by decide

theorem left_row_pair (y : E) :
    convolution x y 4 + convolution x y 5 = 3*(y 2+y 3+y 4+y 5) := by
  simp [convolution, List.finRange]
  omega

theorem left_obstruction (y : E) (n : Int) (h : ∀ k, convolution x y k = r n k) : 3 ∣ n := by
  have h4 := h 4
  have h5 := h 5
  have hp := left_row_pair y
  unfold r at h4 h5
  omega

theorem exact_indices : (∃ y : E, ∀ k, convolution y x k = r 1 k) ∧
    (∃ y : E, ∀ k, convolution x y k = r 3 k) ∧
    (∀ (y : E) (n : Int), (∀ k, convolution x y k = r n k) → 3 ∣ n) := by
  exact ⟨⟨inverseRight,right_inverse⟩,⟨inverseLeft3,left_inverse_three⟩,left_obstruction⟩

#print axioms permutation_data
#print axioms group_laws
#print axioms right_inverse
#print axioms left_inverse_three
#print axioms left_row_pair
#print axioms left_obstruction
#print axioms exact_indices
end KnutsonLR89
