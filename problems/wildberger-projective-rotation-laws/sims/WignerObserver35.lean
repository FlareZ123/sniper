import Std
namespace WignerObserver35
variable {F : Type} [Lean.Grind.Field F]

def norm (D r s : F) : F := r*r+D*s*s
def dot (D r s R S : F) : F := r*R+D*s*S
def cross (r s R S : F) : F := r*S-s*R

theorem lagrange (D r s R S : F) :
    norm D r s * norm D R S = dot D r s R S ^ 2 + D*cross r s R S ^ 2 := by
  simp [norm,dot,cross]; grind

theorem complete_square (D A B k d : F) (h : A*B = d*d+D*(k*(1+d))^2) :
    ((1+D*k*k)*d+D*k*k)^2 = A*B*(1+D*k*k)-D*k*k := by grind

theorem complete_square_converse (D A B k d : F) (hk : 1+D*k*k ≠ 0)
    (h : ((1+D*k*k)*d+D*k*k)^2 = A*B*(1+D*k*k)-D*k*k) :
    A*B = d*d+D*(k*(1+d))^2 := by
  have h' : (1+D*k*k)*(A*B-(d*d+D*(k*(1+d))^2))=0 := by grind
  have hinv := Lean.Grind.Field.mul_inv_cancel hk
  grind

theorem reconstruction (D r s d c : F) (hA : norm D r s ≠ 0) :
    let A := norm D r s
    let R := A⁻¹*(d*r-D*c*s)
    let S := A⁻¹*(d*s+c*r)
    dot D r s R S = d ∧ cross r s R S = c ∧ A*norm D R S=d*d+D*c*c := by
  have hinv := Lean.Grind.Field.mul_inv_cancel hA
  have hdot : dot D r s ((norm D r s)⁻¹*(d*r-D*c*s)) ((norm D r s)⁻¹*(d*s+c*r))=d := by
    simp [dot,norm] at *; grind
  have hcross : cross r s ((norm D r s)⁻¹*(d*r-D*c*s)) ((norm D r s)⁻¹*(d*s+c*r))=c := by
    simp [cross,norm] at *; grind
  simp only [hdot,hcross,true_and]
  rw [lagrange,hdot,hcross]
  grind

theorem inverse_reconstruction (D r s R S : F) (hA : norm D r s ≠ 0) :
    let A := norm D r s
    let d := dot D r s R S
    let c := cross r s R S
    R = A⁻¹*(d*r-D*c*s) ∧ S = A⁻¹*(d*s+c*r) := by
  have hinv := Lean.Grind.Field.mul_inv_cancel hA
  simp [norm,dot,cross] at *
  constructor <;> grind

theorem discriminant_iff (D r s B k : F) (hA : norm D r s ≠ 0) (hk : 1+D*k*k ≠ 0) :
    (∃ R S : F, norm D R S=B ∧ cross r s R S=k*(1+dot D r s R S)) ↔
    ∃ l : F, l*l = norm D r s*B*(1+D*k*k)-D*k*k := by
  constructor
  · rintro ⟨R,S,hB,hc⟩
    refine ⟨(1+D*k*k)*dot D r s R S+D*k*k, ?_⟩
    have he := lagrange D r s R S
    rw [hB,hc] at he
    have H := complete_square D (norm D r s) B k (dot D r s R S) (by grind)
    grind
  · rintro ⟨l,hl⟩
    let A := norm D r s
    let d := (1+D*k*k)⁻¹*(l-D*k*k)
    let c := k*(1+d)
    let R := A⁻¹*(d*r-D*c*s)
    let S := A⁻¹*(d*s+c*r)
    have hi := Lean.Grind.Field.mul_inv_cancel hk
    have hd : (1+D*k*k)*d+D*k*k=l := by dsimp [d]; grind
    have he := complete_square_converse D A B k d hk (by rw [hd]; dsimp [A]; grind)
    have ⟨h1,h2,h3⟩ := reconstruction D r s d c hA
    change dot D r s R S=d at h1
    change cross r s R S=c at h2
    change A*norm D R S=d*d+D*c*c at h3
    have hAB : A*norm D R S = A*B := by rw [h3,he]; dsimp [c]; grind
    have hiA := Lean.Grind.Field.mul_inv_cancel hA
    refine ⟨R,S, ?_, ?_⟩
    · change norm D r s * norm D R S = norm D r s * B at hAB
      grind
    · rw [h1,h2]

theorem norm_cost (D A k d c B : F) (h : A*B=d*d+D*c*c) (hc : c=k*(1+d)) :
    A*(1+D*k*k)*B-D*k*k=((1+D*k*k)*d+D*k*k)^2 := by grind

theorem density_free (z a : F) (ha : 2*a=1+z) :
    4*(a*a-z)=(1-z)^2 := by grind

-- The half-turn class [D] also has a representative with nonzero scalar:
-- choose x=D, t=(D-1)/2, y=(D+1)/2, so x^2+D*t^2=D*y^2.
theorem halfturn_class (D t y : F) (ht : 2*t=D-1) (hy : 2*y=D+1) :
    4*(D*D+D*t*t)=4*D*y*y := by grind

-- A nonzero rational conic parameter supplies a nontrivial rotation of trivial spinor class.
theorem unit_class (D q : F) :
    (1-D*q*q)^2+D*(2*q)^2=(1+D*q*q)^2 := by grind

open Lean.Grind Std
section Ordered
variable [LE F] [LT F] [LawfulOrderLT F] [IsLinearOrder F] [OrderedRing F]

private theorem sq_nonneg' (x : F) : 0 ≤ x*x := by
  have h := OrderedRing.sq_nonneg (a:=x)
  grind

private theorem pos_inv (x : F) (hx : 0 < x) : 0 < x⁻¹ := by
  have hn : x ≠ 0 := by grind
  have hi := Field.mul_inv_cancel hn
  have hp : (0:F) < x*x⁻¹ := by rw [hi]; exact OrderedRing.zero_lt_one
  have h := OrderedRing.mul_pos_iff.mp hp
  grind

private theorem Dsq_nonneg (D x : F) (hD : 0 < D) : 0 ≤ D*x*x := by
  have H := OrderedRing.mul_nonneg (show 0 ≤ D by grind) (sq_nonneg' x)
  grind

theorem physical_den (D r s R S : F) (hD : 0 < D)
    (hA : norm D r s < 1) (hB : norm D R S < 1) :
    0 < 1 + dot D r s R S := by
  have h0A : 0 ≤ norm D r s := by unfold norm; have := sq_nonneg' r; have := Dsq_nonneg D s hD; grind
  have h0B : 0 ≤ norm D R S := by unfold norm; have := sq_nonneg' R; have := Dsq_nonneg D S hD; grind
  have hp := OrderedRing.mul_le_mul_of_nonneg_left (show norm D R S ≤ 1 by grind) h0A
  have hAB : norm D r s * norm D R S < 1 := by grind
  have he := lagrange D r s R S
  have hc := Dsq_nonneg D (cross r s R S) hD
  have hd : (dot D r s R S)^2 < 1 := by grind
  by_cases hn : 0 < 1+dot D r s R S
  · exact hn
  · have hpos : 0 ≤ -(dot D r s R S) := by grind
    have hmul := OrderedRing.mul_le_mul_of_nonneg_left (show (1:F) ≤ -(dot D r s R S) by grind) hpos
    have heq : -(dot D r s R S) * -(dot D r s R S) = (dot D r s R S)^2 := by grind
    rw [heq] at hmul
    grind

theorem fixed_first_exact (D r s k : F) (hD : 0 < D) (hA : 0 < norm D r s) (_hA1 : norm D r s < 1) :
    (∃ R S : F, norm D R S < 1 ∧ cross r s R S=k*(1+dot D r s R S)) ↔
    D*k*k < norm D r s*(1+D*k*k) := by
  have hk0 := Dsq_nonneg D k hD
  have hk1 : 0 < 1+D*k*k := by grind
  have hk : 1+D*k*k ≠ 0 := by grind
  have hp : 0 < norm D r s*(1+D*k*k) := OrderedRing.mul_pos hA hk1
  constructor
  · rintro ⟨R,S,hB,hc⟩
    have he := lagrange D r s R S
    have H := norm_cost D (norm D r s) k (dot D r s R S) (cross r s R S) (norm D R S) (by grind) hc
    have hs := OrderedRing.sq_nonneg (a:=(1+D*k*k)*dot D r s R S+D*k*k)
    have hm := OrderedRing.mul_lt_mul_of_pos_left hB hp
    rw [Lean.Grind.Semiring.mul_one] at hm
    have hnon : 0 ≤ norm D r s * (1+D*k*k)*norm D R S-D*k*k := by rw [H]; exact hs
    have hle := OrderedAdd.sub_nonneg_iff.mp hnon
    exact Std.lt_of_le_of_lt hle hm
  · intro h
    let C := norm D r s*(1+D*k*k)
    let B := C⁻¹*(D*k*k)
    have hC : C ≠ 0 := by dsimp [C]; grind
    have hI := Field.mul_inv_cancel hC
    have hB : B < 1 := by
      have hm := OrderedRing.mul_lt_mul_of_pos_left h (pos_inv C hp)
      change C⁻¹*(D*k*k) < C⁻¹*C at hm
      dsimp [B]; grind
    have hb : ∃ l : F, l*l = norm D r s*B*(1+D*k*k)-D*k*k := by
      refine ⟨0, ?_⟩; dsimp [B,C] at *; grind
    obtain ⟨R,S,h1,h2⟩ := (discriminant_iff D r s B k (by grind) hk).mpr hb
    exact ⟨R,S,by rw [h1]; exact hB,h2⟩

theorem all_finite_anchors (D k : F) (hD : 0 < D) :
    ∃ r s R S : F, 0 < norm D r s ∧ norm D r s < 1 ∧ norm D R S < 1 ∧
      cross r s R S=k*(1+dot D r s R S) := by
  have hk0 := Dsq_nonneg D k hD
  have hp : 0 < 1+D*k*k := by grind
  have hn : 1+D*k*k ≠ 0 := by grind
  have hi := Field.mul_inv_cancel hn
  let z := (1+D*k*k)⁻¹*(D*k*k)
  have hz0 : 0 ≤ z := OrderedRing.mul_nonneg (by have := pos_inv (1+D*k*k) hp; grind) hk0
  have hz1 : z < 1 := by
    have hm := OrderedRing.mul_lt_mul_of_pos_left (show D*k*k < 1+D*k*k by grind) (pos_inv (1+D*k*k) hp)
    dsimp [z]; grind
  let a := (2:F)⁻¹*(1+z)
  have htwo : (2:F) ≠ 0 := by grind
  have hi2 := Field.mul_inv_cancel htwo
  have ha : 2*a=1+z := by dsimp [a]; grind
  have ha0 : 0 < a := by grind
  have ha1 : a < 1 := by grind
  have hs : 0 < (1-z)^2 := OrderedRing.sq_pos (by grind)
  have hd := density_free z a ha
  have hza : z < a*a := by grind
  have hn0 : 0 < norm D a 0 := by unfold norm; have := OrderedRing.mul_pos ha0 ha0; grind
  have hn1 : norm D a 0 < 1 := by
    have hm := OrderedRing.mul_lt_mul_of_pos_left ha1 ha0
    unfold norm; grind
  have hm := OrderedRing.mul_lt_mul_of_pos_right hza hp
  have hbound : D*k*k < norm D a 0*(1+D*k*k) := by
    dsimp [z] at hm; unfold norm; grind
  obtain ⟨R,S,hR,hW⟩ := (fixed_first_exact D a 0 k hD hn0 hn1).mpr hbound
  exact ⟨a,0,R,S,hn0,hn1,hR,hW⟩

#print axioms physical_den
#print axioms fixed_first_exact
#print axioms all_finite_anchors
end Ordered
#print axioms lagrange
#print axioms complete_square
#print axioms complete_square_converse
#print axioms reconstruction
#print axioms inverse_reconstruction
#print axioms discriminant_iff
#print axioms norm_cost
#print axioms density_free
#print axioms halfturn_class
#print axioms unit_class
end WignerObserver35
