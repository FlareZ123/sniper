import Std
set_option maxHeartbeats 0
namespace HalasiUnrestrictedFour40
open Lean.Grind

section Field
variable {F : Type} [Field F]

def proportional {I : Type} (x y : I → F) : Prop :=
  ∀ i j, x i * y j = x j * y i

theorem proportional_symm {I : Type} {x y : I → F} (h : proportional x y) :
    proportional y x := by
  intro i j
  have h' := h i j
  grind

theorem proportional_trans {I : Type} {x y z : I → F}
    (hy : ∃ k, y k ≠ 0) (hxy : proportional x y) (hyz : proportional y z) :
    proportional x z := by
  obtain ⟨k,hk⟩ := hy
  intro i j
  have h1 := hxy i k
  have h2 := hxy j k
  have h3 := hyz i k
  have h4 := hyz j k
  have h : y k * y k * (x i * z j - x j * z i) = 0 := by grind
  grind

theorem minor_sum_identity (a b c d e f g h : F) :
    (a*e+c*g)*(b*f+d*h)-(a*f+c*h)*(b*e+d*g) =
       (a*d-c*b)*(e*h-f*g) := by grind

theorem pair_direction {I J : Type} (u u' : I → F) (v v' : J → F)
    (hs : ∀ i k j l,
      (u i*v j+u' i*v' j)*(u k*v l+u' k*v' l) =
      (u i*v l+u' i*v' l)*(u k*v j+u' k*v' j)) :
    proportional u u' ∨ proportional v v' := by
  classical
  by_cases hu : proportional u u'
  · exact Or.inl hu
  · right
    simp only [proportional, not_forall] at hu
    obtain ⟨i,k,hik⟩ := hu
    intro j l
    have h := hs i k j l
    have hm := minor_sum_identity (u i) (u k) (u' i) (u' k) (v j) (v l) (v' j) (v' l)
    have hp : (u i*u' k-u' i*u k)*(v j*v' l-v l*v' j) = 0 := by grind
    grind

-- A nonzero matrix all of whose 2-by-2 minors vanish is an outer product.
theorem factor_from_minors {I J : Type} (M : I → J → F) (i0 : I) (j0 : J)
    (hp : M i0 j0 ≠ 0)
    (hm : ∀ i k j l, M i j * M k l = M i l * M k j) :
    ∃ (u : I → F) (v : J → F), (∃ i, u i ≠ 0) ∧ (∃ j, v j ≠ 0) ∧
      (∀ i j, M i j = u i * v j) := by
  refine ⟨fun i => M i j0, fun j => M i0 j / M i0 j0, ⟨i0,hp⟩, ?_, ?_⟩
  · refine ⟨j0, ?_⟩
    grind
  · intro i j
    have h := hm i i0 j j0
    grind

-- A nonzero rank-one family whose pairwise sums have rank at most one
-- has a common row direction or a common column direction.
theorem common_direction {A I J : Type} (u : A → I → F) (v : A → J → F)
    (a0 : A) (hu : ∀ a, ∃ i, u a i ≠ 0) (hv : ∀ a, ∃ j, v a j ≠ 0)
    (hs : ∀ a b i k j l,
      (u a i*v a j+u b i*v b j)*(u a k*v a l+u b k*v b l) =
      (u a i*v a l+u b i*v b l)*(u a k*v a j+u b k*v b j)) :
    (∀ a, proportional (u a0) (u a)) ∨
    (∀ a, proportional (v a0) (v a)) := by
  classical
  by_cases H : ∀ a, proportional (u a0) (u a)
  · exact Or.inl H
  · right
    simp only [not_forall] at H
    obtain ⟨a,ha⟩ := H
    have hva : proportional (v a0) (v a) :=
      (pair_direction (u a0) (u a) (v a0) (v a) (hs a0 a)).resolve_left ha
    intro b
    apply Classical.byContradiction
    intro hb
    have hub : proportional (u a0) (u b) :=
      (pair_direction (u a0) (u b) (v a0) (v b) (hs a0 b)).resolve_right hb
    have habu : ¬ proportional (u a) (u b) := by
      intro h
      exact ha (proportional_trans (hu b) hub (proportional_symm h))
    have habv := (pair_direction (u a) (u b) (v a) (v b) (hs a b)).resolve_left habu
    exact hb (proportional_trans (hv a) hva habv)

-- A rank-at-most-one alternating form is zero, in characteristic two also.
theorem alternating_rank_one_zero {I : Type} (f g : I → F)
    (hf : ∃ i, f i ≠ 0)
    (hdiag : ∀ i, f i*g i=0)
    (hskew : ∀ i j, f i*g j = -(f j*g i)) : ∀ j, g j=0 := by
  obtain ⟨i,hi⟩ := hf
  have hgi := hdiag i
  have hz : g i = 0 := by grind
  intro j
  have hj := hskew i j
  grind

-- The weight-four Jacobi identity in the common-functional case implies
-- symmetry of the remaining pairing, after the alternating form vanishes.
theorem common_functional_symmetry (f dxy dyx : F) (hf : f ≠ 0)
    (h : f*dxy-f*dyx=0) : dxy=dyx := by grind

-- In the one-dimensional target case, a rank-zero theta forces gamma
-- to factor through the nonzero lambda.
theorem rank_zero_factor (g g0 l : F) (h : g*1-g0*l=0) : g=g0*l := by grind

-- Explicit Pfaffian identity for an alternating 4x4 matrix, valid in
-- every characteristic (the diagonal is zero even in characteristic 2).
theorem pfaffian4 (a b c d e f : F) :
    a*a*f*f+b*b*e*e+c*c*d*d-2*a*b*e*f+2*a*c*d*f-2*b*c*d*e =
      (a*f-b*e+c*d)*(a*f-b*e+c*d) := by grind

theorem lift_correction_surjective (f l t : F) (hf : f ≠ 0) (hl : l ≠ 0) :
    ∃ s : F, t+s*f*l*l=0 := by
  refine ⟨-t/(f*l*l), ?_⟩
  have hn : f*l*l ≠ 0 := by grind
  grind
end Field

-- Commutator manipulation checked in an arbitrary group using only the
-- group laws, in the exact metabelian situation of the last case.
class GroupLaws (G : Type) extends Mul G, Inv G, OfNat G 1 where
  assoc : ∀ a b c : G, (a*b)*c=a*(b*c)
  one_mul : ∀ a : G, 1*a=a
  mul_one : ∀ a : G, a*1=a
  inv_mul : ∀ a : G, a⁻¹*a=1
  mul_inv : ∀ a : G, a*a⁻¹=1
  inv_mul_rev : ∀ a b : G, (a*b)⁻¹=b⁻¹*a⁻¹
  inv_inv : ∀ a : G, a⁻¹⁻¹=a
  inv_one : (1 : G)⁻¹=1

section Group
variable {G : Type} [GroupLaws G]
attribute [local simp] GroupLaws.assoc GroupLaws.one_mul GroupLaws.mul_one
  GroupLaws.inv_mul GroupLaws.mul_inv GroupLaws.inv_mul_rev
  GroupLaws.inv_inv GroupLaws.inv_one

theorem mul_inv_cancel (a b : G) : a*(a⁻¹*b)=b := by
  rw [← GroupLaws.assoc, GroupLaws.mul_inv, GroupLaws.one_mul]
theorem inv_mul_cancel (a b : G) : a⁻¹*(a*b)=b := by
  rw [← GroupLaws.assoc, GroupLaws.inv_mul, GroupLaws.one_mul]
attribute [local simp] mul_inv_cancel inv_mul_cancel

def comm (x y : G) : G := x⁻¹*y⁻¹*x*y

theorem comm_mul_left (x w y : G) :
    comm (x*w) y = w⁻¹*(comm x y)*w*(comm w y) := by
  simp [comm]

theorem comm_mul_right (x y z : G) :
    comm x (y*z) = comm x z * (z⁻¹*comm x y*z) := by
  simp [comm]

theorem conjugate_if_commute (c w : G) (h : c*w=w*c) : w⁻¹*c*w=c := by
  rw [GroupLaws.assoc,h,inv_mul_cancel]

theorem comm_one_if_commute (c w : G) (h : c*w=w*c) : comm c w=1 := by
  simp only [comm,GroupLaws.assoc]
  rw [h,inv_mul_cancel,GroupLaws.inv_mul]

theorem comm_of_commuting_right (c w x : G) (h : c*w=w*c) :
    comm c (x*w)=w⁻¹*comm c x*w := by
  rw [comm_mul_right, comm_one_if_commute _ _ h, GroupLaws.one_mul]

theorem lift_adjustment (x y w : G)
    (hcw : comm x y*w=w*comm x y)
    (hdx : comm w y*x=x*comm w y)
    (hdw : comm w y*w=w*comm w y)
    (htw : comm (comm x y) x*w=w*comm (comm x y) x)
    (htd : comm (comm x y) y*comm w y=comm w y*comm (comm x y) y)
    (htdx : comm (comm x y) x*comm w y=comm w y*comm (comm x y) x) :
    comm (comm (x*w) y) (x*w)=comm (comm x y) x ∧
    comm (comm (x*w) y) y=comm (comm x y) y*comm (comm w y) y := by
  have hmid : comm (x*w) y = comm x y * comm w y := by
    rw [comm_mul_left,conjugate_if_commute _ _ hcw]
  constructor
  · rw [hmid,comm_mul_left]
    have hcd := comm_of_commuting_right (comm x y) w x hcw
    rw [hcd,conjugate_if_commute _ _ htw]
    have hd := comm_of_commuting_right (comm w y) w x hdw
    rw [comm_one_if_commute _ _ hdx] at hd
    simp at hd
    rw [hd,GroupLaws.mul_one]
    exact conjugate_if_commute _ _ htdx
  · rw [hmid,comm_mul_left,conjugate_if_commute _ _ htd]

end Group
#print axioms proportional_symm
#print axioms proportional_trans
#print axioms minor_sum_identity
#print axioms pair_direction
#print axioms factor_from_minors
#print axioms common_direction
#print axioms alternating_rank_one_zero
#print axioms common_functional_symmetry
#print axioms rank_zero_factor
#print axioms pfaffian4
#print axioms lift_correction_surjective
#print axioms mul_inv_cancel
#print axioms inv_mul_cancel
#print axioms comm_mul_left
#print axioms comm_mul_right
#print axioms conjugate_if_commute
#print axioms comm_one_if_commute
#print axioms comm_of_commuting_right
#print axioms lift_adjustment

end HalasiUnrestrictedFour40
