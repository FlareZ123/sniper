import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace ThresholdIntegral15

-- A = first zero-run size minus one. b,c are the next two run sizes.
def f (A b c x : Int) : Int := x*(x+1)*(x-A-c)-b*c*(x-A)

def e (s u v c : Int) : Int := s*(s+1)+v*(2*s+u+v+c+1)
def r (s u v c : Int) : Int := s+u+v+c
def q (s v : Int) : Int := s+v+1

-- The three quotient row sizes are A+1,b,c. This is the 3x3 determinant
-- by the six-term Leibniz expansion, before simplifying.
def det3 (a b c x : Int) : Int :=
  (x-a+1)*x*(x-c+1) - (x-a+1)*(-c)*(-b) - (-c)*x*(-a)

theorem quotient_determinant (A b c x : Int) : det3 (A+1) b c x = f A b c x := by
  unfold det3 f
  grind

theorem vieta_sum (s u v c : Int) : r s u v c+s-q s v = s+u+c-1 := by
  unfold r q; omega

theorem vieta_pair (s u v c : Int) :
  q s v*(r s u v c+s)-r s u v c*s-(s+u+c)=e s u v c := by
  unfold r q e; grind

theorem gap_identity (s u v c : Int) :
  s*r s u v c*q s v-(s+u)*e s u v c =
  c*s*(s+1)-u*v*(2*s+u+v+c+1) := by
  unfold r q e; grind

theorem gap_identity2 (s u v c : Int) :
  u*e s u v c-s*(s+1)*(u+c)=
  u*v*(2*s+u+v+c+1)-c*s*(s+1) := by
  unfold e; grind

theorem factor_sufficient (s u v b c : Int) (hu : 0 < u)
  (h1 : c*s*(s+1)=u*v*(2*s+u+v+c+1))
  (h2 : u*b*c=s*(s+1)*(u+c)) (x : Int) :
  f (s+u) b c x=(x-s)*(x-r s u v c)*(x+q s v) := by
  have h3 := gap_identity2 s u v c
  rw [h1] at h3
  have he : u*e s u v c = u*(b*c) := by grind
  have heq : e s u v c = b*c := Int.eq_of_mul_eq_mul_left (by omega) he
  have h4 := gap_identity s u v c
  rw [h1, heq] at h4
  have h5 : s*r s u v c*q s v = (s+u)*(b*c) := by omega
  have h6 := vieta_sum s u v c
  have h7 := vieta_pair s u v c
  rw [heq] at h7
  unfold f
  grind

-- Necessity from literal Vieta coefficients of the monic cubic.
theorem factor_necessary (s u v b c : Int)
  (hp : r s u v c*s-q s v*(r s u v c+s) = -(s+u+c+b*c))
  (hc : s*r s u v c*q s v=(s+u)*b*c) :
  c*s*(s+1)=u*v*(2*s+u+v+c+1) ∧ u*b*c=s*(s+1)*(u+c) := by
  have h7 := vieta_pair s u v c
  have heq : e s u v c=b*c := by omega
  have h4 := gap_identity s u v c
  rw [heq] at h4
  have h1 : c*s*(s+1)=u*v*(2*s+u+v+c+1) := by grind
  have h3 := gap_identity2 s u v c
  rw [h1,heq] at h3
  simp only [Int.sub_self] at h3
  exact ⟨h1, by simpa only [Int.mul_assoc] using (Int.sub_eq_zero.mp h3)⟩

-- The gap equation has positive denominator.
theorem denominator_positive (s u v c : Int) (hc : 0<c)
  (hu : 0<u) (hv : 0<v) (hs : 0<s)
  (h : c*s*(s+1)=u*v*(2*s+u+v+c+1)) : 0 < s*(s+1)-u*v := by
  have hpos : 0 < u*v*(2*s+u+v+1) := Int.mul_pos (Int.mul_pos hu hv) (by omega)
  have he : c*(s*(s+1)-u*v)=u*v*(2*s+u+v+1) := by grind
  exact Int.pos_of_mul_pos_right (he ▸ hpos) hc

-- Every positive c has an infinite genuinely four-run family.
-- k=c*l, v=c*k, u=v-1, s=u*(2*k+1).
def kf (c l : Int) : Int := c*l
def vf (c l : Int) : Int := c*kf c l
def uf (c l : Int) : Int := vf c l-1
def sf (c l : Int) : Int := uf c l*(2*kf c l+1)
def bf (c l : Int) : Int :=
  (2*kf c l+1)*l*(c*(2*kf c l+1)-2)*(c*(kf c l+1)-1)

theorem family_gap (c l : Int) :
  c*sf c l*(sf c l+1)=uf c l*vf c l*(2*sf c l+uf c l+vf c l+c+1) := by
  unfold sf uf vf kf; grind

theorem family_b (c l : Int) :
  uf c l*bf c l*c=sf c l*(sf c l+1)*(uf c l+c) := by
  unfold sf uf vf bf kf; grind

theorem family_positive (c l : Int) (hc : 0<c) (hl : 2≤l) :
  0<sf c l ∧ 0<uf c l ∧ 0<vf c l ∧ 0<bf c l := by
  have hk : 2≤kf c l := by
    have h : 0 ≤ (c-1)*l := Int.mul_nonneg (by omega) (by omega)
    unfold kf; grind
  have hv : 2≤vf c l := by
    have h : 0 ≤ (c-1)*kf c l := Int.mul_nonneg (by omega) (by omega)
    unfold vf; grind
  have hu : 0<uf c l := by unfold uf; omega
  have hs : 0<sf c l := by unfold sf; exact Int.mul_pos hu (by omega)
  have hb1 : 0<c*(2*kf c l+1)-2 := by
    have h : 0≤(c-1)*(2*kf c l+1) := Int.mul_nonneg (by omega) (by omega)
    grind
  have hb2 : 0<c*(kf c l+1)-1 := by
    have h : 0≤(c-1)*(kf c l+1) := Int.mul_nonneg (by omega) (by omega)
    grind
  have hb : 0<bf c l := by
    unfold bf
    exact Int.mul_pos (Int.mul_pos (Int.mul_pos (by omega) (by omega)) hb1) hb2
  exact ⟨hs,hu,by omega,hb⟩

theorem family_factor (c l x : Int) (hc : 0<c) (hl : 2≤l) :
  f (sf c l+uf c l) (bf c l) c x =
    (x-sf c l)*(x-r (sf c l) (uf c l) (vf c l) c)*(x+q (sf c l) (vf c l)) :=
  factor_sufficient _ _ _ _ _ (family_positive c l hc hl).2.1 (family_gap c l) (family_b c l) x

-- Corrected example (a,b,c)=(7,5,12), quotient eigenvalues 20,3,-6.
theorem corrected_example (x : Int) : f 6 5 12 x=(x-20)*(x-3)*(x+6) := by unfold f; grind

-- Advertised example (7,5,6) has no root modulo 11.
theorem advertised_no_residue : ∀ i : Fin 11, f 6 5 6 (i.val : Int) % 11 ≠ 0 := by decide

theorem advertised_mod (x : Int) : f 6 5 6 x % 11 = f 6 5 6 (x % 11) % 11 := by
  unfold f
  simp only [Int.mul_emod, Int.sub_emod, Int.add_emod, Int.emod_emod]

theorem advertised_no_integer_root (x : Int) : f 6 5 6 x ≠ 0 := by
  intro h
  have hr : 0 ≤ x % 11 := Int.emod_nonneg _ (by decide)
  have hl : x % 11 < 11 := Int.emod_lt_of_pos _ (by decide)
  let i : Fin 11 := ⟨(x%11).toNat, by omega⟩
  have hi : (i.val : Int) = x % 11 := Int.toNat_of_nonneg hr
  have hh := advertised_no_residue i
  rw [hi, ← advertised_mod, h] at hh
  exact hh (by decide)

theorem family_unbounded (c l : Int) (hc : 0<c) (hl : 2≤l) :
  l < sf c l+uf c l+1 := by
  have hk : l≤kf c l := by
    have h : 0≤(c-1)*l := Int.mul_nonneg (by omega) (by omega)
    unfold kf; grind
  have hu : 0<uf c l := (family_positive c l hc hl).2.1
  have hs : 0≤(uf c l-1)*(2*kf c l+1) := Int.mul_nonneg (by omega) (by omega)
  have hs' : 2*kf c l+1 ≤ sf c l := by unfold sf; grind
  omega

-- Degenerate first run a=1: one zero quotient eigenvalue, two remaining roots.
theorem single_first_block (b c x : Int) : f 0 b c x = x*(x*x-(c-1)*x-c*(b+1)) := by
  unfold f; grind

def orderedSplit (A b c : Int) : Prop := ∃ x y z : Int,
  x ≤ y ∧ y ≤ z ∧ x+y+z=A+c-1 ∧ x*y+x*z+y*z=-(A+c+b*c) ∧ x*y*z=-(A*b*c)

def gapCriterion (A b c : Int) : Prop := ∃ s u v : Int,
  0<s ∧ 0<u ∧ 0<v ∧ A=s+u ∧ c*s*(s+1)=u*v*(2*s+u+v+c+1) ∧ u*b*c=s*(s+1)*(u+c)

theorem factor_from_coeff (A b c x y z : Int)
  (hs : x+y+z=A+c-1) (hp : x*y+x*z+y*z=-(A+c+b*c)) (hc : x*y*z=-(A*b*c)) (w : Int) :
  f A b c w = (w-x)*(w-y)*(w-z) := by unfold f; grind

theorem gap_order (A b c x y z : Int) (hA : 0<A) (hb : 0<b) (hc : 0<c)
    (hxy : x≤y) (hyz : y≤z) (hs : x+y+z=A+c-1)
    (hp : x*y+x*z+y*z=-(A+c+b*c)) (hprod : x*y*z=-(A*b*c)) :
    x < -1 ∧ 0<y ∧ y<A ∧ A+c<z := by
  have hz : A+c<z := by
    apply Classical.byContradiction
    intro hn
    have h1 : 0 ≤ (A+c-x)*(A+c-y)*(A+c-z) := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
    have he := factor_from_coeff A b c x y z hs hp hprod (A+c)
    have he2 : f A b c (A+c) = -(b*c*c) := by unfold f; grind
    rw [he2] at he
    have hneg : 0 < b*c*c := Int.mul_pos (Int.mul_pos hb hc) hc
    omega
  have hnegprod : x*y*z<0 := by
    rw [hprod]
    have hpos : 0 < A*b*c := Int.mul_pos (Int.mul_pos hA hb) hc
    omega
  have hx : x<0 := by
    apply Classical.byContradiction
    intro hn
    have hnon : 0≤x*y*z := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
    omega
  have hy : 0<y := by
    apply Classical.byContradiction
    intro hn
    have hnon : 0≤x*y*z := Int.mul_nonneg (Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)) (by omega)
    omega
  have hya : y<A := by
    apply Classical.byContradiction
    intro hn
    have h1 : 0≤(A-x)*(A-y)*(A-z) := Int.mul_nonneg_of_nonpos_of_nonpos (Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)) (by omega)
    have he := factor_from_coeff A b c x y z hs hp hprod A
    have he2 : f A b c A = -(A*(A+1)*c) := by unfold f; grind
    rw [he2] at he
    have hpos : 0<A*(A+1)*c := Int.mul_pos (Int.mul_pos hA (by omega)) hc
    omega
  have hx1 : x < -1 := by
    apply Classical.byContradiction
    intro hn
    have hxv : x = -1 := by omega
    have he := factor_from_coeff A b c x y z hs hp hprod (-1)
    have hzero : (-1-x)*(-1-y)*(-1-z)=0 := by rw [hxv]; simp
    have he2 : f A b c (-1) = b*c*(A+1) := by unfold f; grind
    have he0 : f A b c (-1)=0 := by
      simpa only [hzero] using he
    have hpos : 0<b*c*(A+1) := Int.mul_pos (Int.mul_pos hb hc) (by omega)
    omega
  exact ⟨hx1,hy,hya,hz⟩

theorem full_classification (A b c : Int) (hA : 0<A) (hb : 0<b) (hc : 0<c) :
  orderedSplit A b c ↔ gapCriterion A b c := by
  constructor
  · rintro ⟨x,y,z,hxy,hyz,hs,hp,hprod⟩
    obtain ⟨hx,hy,hya,hz⟩ := gap_order A b c x y z hA hb hc hxy hyz hs hp hprod
    let u := A-y
    let v := z-A-c
    have hu : 0<u := by unfold u; omega
    have hv : 0<v := by unfold v; omega
    have hAu : A=y+u := by unfold u; omega
    have hr : r y u v c=z := by unfold r u v; omega
    have hq : q y v=-x := by unfold q v; omega
    have hp' : r y u v c*y-q y v*(r y u v c+y)=-(y+u+c+b*c) := by
      rw [hr,hq,← hAu]
      grind
    have hprod' : y*r y u v c*q y v=(y+u)*b*c := by
      rw [hr,hq,← hAu]
      grind
    obtain ⟨h1,h2⟩ := factor_necessary y u v b c hp' hprod'
    exact ⟨y,u,v,hy,hu,hv,hAu,h1,h2⟩
  · rintro ⟨s,u,v,hs,hu,hv,hAu,h1,h2⟩
    have h3 := gap_identity2 s u v c
    rw [h1] at h3
    have he : u*e s u v c=u*(b*c) := by grind
    have heq : e s u v c=b*c := Int.eq_of_mul_eq_mul_left (by omega) he
    have h4 := gap_identity s u v c
    rw [h1,heq] at h4
    have h5 : s*r s u v c*q s v=(s+u)*(b*c) := by omega
    have h6 := vieta_sum s u v c
    have h7 := vieta_pair s u v c
    rw [heq] at h7
    refine ⟨-q s v,s,r s u v c,?_,?_,?_,?_,?_⟩
    · unfold q; omega
    · unfold r; omega
    · omega
    · grind
    · grind

-- If A=0 the cubic has a zero root and two nonzero quadratic roots.
def degenerateCriterion (b c : Int) : Prop := ∃ q : Int, 2≤q ∧ c*(b+1)=q*(q+c-1)

theorem degenerate_classification (b c : Int) (hb : 0<b) (hc : 0<c) :
  orderedSplit 0 b c ↔ degenerateCriterion b c := by
  constructor
  · rintro ⟨x,y,z,hxy,hyz,hs,hp,hprod⟩
    have hp' : x*y+x*z+y*z = -c*(b+1) := by grind
    have hneg : -c*(b+1)<0 := Int.mul_neg_of_neg_of_pos (by omega) (by omega)
    have hz : 0<z := by
      apply Classical.byContradiction
      intro hn
      have h1 : 0≤x*y := Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
      have h2 : 0≤x*z := Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
      have h3 : 0≤y*z := Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
      omega
    have hx : x<0 := by
      apply Classical.byContradiction
      intro hn
      have h1 : 0≤x*y := Int.mul_nonneg (by omega) (by omega)
      have h2 : 0≤x*z := Int.mul_nonneg (by omega) (by omega)
      have h3 : 0≤y*z := Int.mul_nonneg (by omega) (by omega)
      omega
    have hzero : y=0 := by
      simp only [Int.zero_mul, Int.neg_zero] at hprod
      rcases Int.mul_eq_zero.mp hprod with h | h
      · rcases Int.mul_eq_zero.mp h with h | h
        · omega
        · exact h
      · omega
    have hq : 2≤ -x := by
      apply Classical.byContradiction
      intro hn
      have h1 : x= -1 := by omega
      have h2 : z=c := by omega
      rw [h1,hzero,h2] at hp'
      have hbc : 0 < c*b := Int.mul_pos hc hb
      grind
    refine ⟨-x,hq,?_⟩
    have h2 : z= -x+c-1 := by omega
    rw [hzero,h2] at hp'
    grind
  · rintro ⟨q,hq,he⟩
    refine ⟨-q,0,q+c-1,by omega,by omega,by omega,?_,?_⟩
    · grind
    · simp

#print axioms degenerate_classification

#print axioms factor_from_coeff
#print axioms gap_order
#print axioms full_classification
#print axioms quotient_determinant
#print axioms vieta_sum
#print axioms vieta_pair
#print axioms gap_identity
#print axioms gap_identity2
#print axioms factor_sufficient
#print axioms factor_necessary
#print axioms denominator_positive
#print axioms family_gap
#print axioms family_b
#print axioms family_positive
#print axioms family_factor
#print axioms corrected_example
#print axioms advertised_no_residue
#print axioms advertised_mod
#print axioms advertised_no_integer_root
#print axioms family_unbounded
#print axioms single_first_block

end ThresholdIntegral15
