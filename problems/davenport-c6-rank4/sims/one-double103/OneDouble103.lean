import Std

/- Scalar core of the one-double-row obstruction, over F_5.
   The manuscript derives the hypotheses from G1--G4 by polarization
   and a basis choice. No native_decide, sorry, or external axioms. -/
namespace OneDouble103
abbrev F := Fin 5

-- The good cross-group entries determine both means and all differences.
theorem four_signs : ∀ m p q r : F,
    m+p+q+r = 1 → m+p-q-r = 1 →
    m-p+q-r = 1 → m-p-q+r = 1 →
    m=1 ∧ p=0 ∧ q=0 ∧ r=0 := by decide

theorem bad_two_signs : ∀ m r : F,
    2*(m+r)+2=2 → 2*(m-r)+2=2 → m=0 ∧ r=0 := by decide

theorem cross_mixed : ∀ n o : F,
    n+o=0 → n-o=0 → n=0 ∧ o=0 := by decide

-- If two scalar row vectors have zero determinant, and the first is
-- nonzero, the second is a scalar multiple of the first.
theorem proportional_of_det_zero : ∀ b d c e : F,
    (b≠0 ∨ d≠0) → b*e-c*d=0 →
    ∃ k : F, c=k*b ∧ e=k*d := by decide

theorem nonzero_row : ∀ b d x y : F,
    b*x+d*y=1 → b≠0 ∨ d≠0 := by decide

theorem proportional_dot_zero : ∀ b d k x y : F,
    b*x+d*y=0 → (k*b)*x+(k*d)*y=0 := by decide

theorem pairing_det (b d c e a0 a1 b0 b1 : F)
    (ha : b*a0+d*a1=0) (hb : b*b0+d*b1=1)
    (hc : c*a0+e*a1=1) (hd : c*b0+e*b1=0) :
    b*e-c*d≠0 := by
  intro h
  obtain ⟨k,hk,hl⟩ := proportional_of_det_zero b d c e (nonzero_row b d b0 b1 hb) h
  rw [hk,hl, proportional_dot_zero b d k a0 a1 ha] at hc
  contradiction

theorem common_relation : ∀ b d c e u v : F,
    b*e-c*d≠0 → u*b+v*d=0 → u*c+v*e=0 → u=0 ∧ v=0 := by decide

theorem rearrange_mean : ∀ x y b d : F,
    d-y*(x*b+y*d)=b → (1+x*y)*b+(y*y-1)*d=0 := by decide

theorem coeff_nonzero : ∀ x y : F,
    1+x*y=0 → x≠0 := by decide

theorem split_final : ∀ x r s a b : F,
    x≠0 → r*a=x → r*b=0 → s*b=x → s*a=0 → False := by decide

/-- Exact scalar consequence of the rank-three union assumptions.
The two rows of pairings come from contraction at the two means of C.
The final four equalities use the covectors contracted against v_1. -/
theorem rank_three_union_scalar
    (x y b d c e a0 a1 b0 b1 r s : F)
    (ha : b*a0+d*a1=0) (hb : b*b0+d*b1=1)
    (hc : c*a0+e*a1=1) (hd : c*b0+e*b1=0)
    (h0 : d-y*(x*b+y*d)=b) (h1 : e-y*(x*c+y*e)=c)
    (hr0 : r*a1=x) (hr1 : r*b1=0)
    (hs0 : s*b1=x) (hs1 : s*a1=0) : False := by
  have hn := pairing_det b d c e a0 a1 b0 b1 ha hb hc hd
  have ⟨hx,_⟩ := common_relation b d c e (1+x*y) (y*y-1) hn
    (rearrange_mean x y b d h0) (rearrange_mean x y c e h1)
  exact split_final x r s a1 b1 (coeff_nonzero x y hx) hr0 hr1 hs0 hs1

-- Rank-two obstruction, both half-differences nonzero: the mixed
-- identities imply t0*P(u1)=0 and t1*P(u0)=0 but P(u_j)=1.
theorem rank_two_both : ∀ t p : F, t≠0 → p=1 → t*p=0 → False := by decide

-- In the single-split case, Q(u0±t*u1)=1 determines Q on the plane.
theorem rank_two_Q : ∀ t x y : F, t≠0 →
    x+t*y=1 → x-t*y=1 → x=1 ∧ y=0 := by decide

-- On ker Q the basis (s0,s1,u1) is tested by H(a,-),H(b,-),
-- then the cross-group mixed contraction forces the last coefficient zero.
theorem rank_two_kernel_coords : ∀ r s t : F,
    r*0+s*1+t*0=0 → r*1+s*0+t*0=0 → t*1=0 →
    r=0 ∧ s=0 ∧ t=0 := by decide

-- The rank-three normalization: when cross mixed contractions vanish,
-- G1 gives T(u0,u0,u1)=T(u0,u1,u1)=1. Contracting T(u0,v1,u1)=0
-- yields x+y=0. This finite identity checks the two coefficients.
theorem normalization_sum : ∀ x y z : F,
    x*1+y*1+z*0=0 → x+y=0 := by decide

#print axioms four_signs
#print axioms bad_two_signs
#print axioms cross_mixed
#print axioms pairing_det
#print axioms common_relation
#print axioms rearrange_mean
#print axioms rank_three_union_scalar
#print axioms rank_two_both
#print axioms rank_two_Q
#print axioms rank_two_kernel_coords
#print axioms normalization_sum
end OneDouble103
