import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace FullereneFiniteShell113

/-- A Bezout basis for the primitive cross coefficients P,Q. -/
structure Basis where
  P : Int
  Q : Int
  r : Int
  s : Int
  det : P*r+Q*s=1

def ell (B : Basis) (a b : Int) : Int := B.P*a+B.Q*b
def eta (B : Basis) (a b : Int) : Int := -B.s*a+B.r*b
def first (B : Basis) (l t : Int) : Int := B.r*l-B.Q*t
def second (B : Basis) (l t : Int) : Int := B.s*l+B.P*t

/-- The change of integer variables has determinant one and an integral inverse. -/
theorem inverse_coordinates (B : Basis) (a b : Int) :
    first B (ell B a b) (eta B a b)=a ∧ second B (ell B a b) (eta B a b)=b := by
  have h := B.det
  simp only [first, second, ell, eta]
  constructor <;> grind

theorem forward_coordinates (B : Basis) (l t : Int) :
    ell B (first B l t) (second B l t)=l ∧ eta B (first B l t) (second B l t)=t := by
  have h := B.det
  simp only [first, second, ell, eta]
  constructor <;> grind

/-- g multiplies the primitive coefficients; its central shift has eta-step -g. -/
theorem central_shift (B : Basis) (a b g k : Int) :
    ell B (a+k*g*B.Q) (b-k*g*B.P)=ell B a b ∧
    eta B (a+k*g*B.Q) (b-k*g*B.P)=eta B a b-k*g := by
  have h := B.det
  simp only [ell, eta]
  constructor <;> grind

theorem level_solvable (B : Basis) (g target : Int) :
    (∃ a b : Int, g*ell B a b=target) ↔ g ∣ target := by
  constructor
  · rintro ⟨a,b,h⟩
    exact ⟨ell B a b,h.symm⟩
  · rintro ⟨l,rfl⟩
    refine ⟨first B l 0,second B l 0,?_⟩
    rw [(forward_coordinates B l 0).1]

/-- Every solution at level g*l has unique eta residue 0,...,g-1 modulo
    the central shift, without assuming primitive beta. -/
theorem level_strip (B : Basis) (g l a b : Int) (hg : 0<g)
    (hlevel : g*ell B a b=g*l) :
    ∃ t k : Int, 0≤t ∧ t<g ∧
      a=first B l t+k*g*B.Q ∧ b=second B l t-k*g*B.P := by
  have hl : ell B a b=l := by
    have h : g*(ell B a b-l)=0 := by grind
    rcases Int.mul_eq_zero.mp h with h | h <;> omega
  let e := eta B a b
  let t := e%g
  let k := -(e/g)
  have he : e=t-k*g := by
    have h := Int.emod_add_mul_ediv e g
    dsimp [t,k]
    grind
  refine ⟨t,k,Int.emod_nonneg _ (by omega),Int.emod_lt_of_pos _ hg,?_⟩
  have h := inverse_coordinates B a b
  rw [hl] at h
  change first B l e=a ∧ second B l e=b at h
  rw [he] at h
  simp only [first,second] at h ⊢
  constructor <;> grind

theorem level_strip_unique (B : Basis) (g l t t' k k' : Int) (hg : 0<g)
    (ht : 0≤t ∧ t<g) (ht' : 0≤t' ∧ t'<g)
    (ha : first B l t+k*g*B.Q=first B l t'+k'*g*B.Q)
    (hb : second B l t-k*g*B.P=second B l t'-k'*g*B.P) : t=t' ∧ k=k' := by
  have h := (central_shift B (first B l t) (second B l t) g k).2
  rw [(forward_coordinates B l t).2] at h
  have h' := (central_shift B (first B l t') (second B l t') g k').2
  rw [(forward_coordinates B l t').2,←ha,←hb] at h'
  have hsum : t-k*g=t'-k'*g := h.symm.trans h'
  have hm : (t-k*g)/g=(-k) ∧ (t-k*g)%g=t := by
    apply (Int.ediv_emod_unique hg).2
    exact ⟨by grind,ht.1,ht.2⟩
  have hm' : (t'-k'*g)/g=(-k') ∧ (t'-k'*g)%g=t' := by
    apply (Int.ediv_emod_unique hg).2
    exact ⟨by grind,ht'.1,ht'.2⟩
  rw [hsum] at hm
  omega

/-- Congruence modulo g*h cancels the gcd exactly. -/
theorem level_congruence (B : Basis) (g h a b l : Int) (hg : g≠0) :
    g*h ∣ (g*ell B a b-g*l) ↔ h ∣ (ell B a b-l) := by
  have he : g*ell B a b-g*l=g*(ell B a b-l) := by grind
  rw [he,Int.mul_dvd_mul_iff_left hg]

/-- There are exactly g canonical ell residues with any prescribed remainder
    modulo h inside a complete g*h strip. The integer i is their parameter. -/
theorem remainder_strip (g h l e : Int) (_hg : 0<g) (hh : 0<h) :
    (0≤e ∧ e<g*h ∧ e%h=l%h) ↔
    ∃ i : Int, 0≤i ∧ i<g ∧ e=l%h+h*i := by
  constructor
  · rintro ⟨he,heb,her⟩
    refine ⟨e/h,Int.ediv_nonneg he (by omega),Int.ediv_lt_of_lt_mul hh heb,?_⟩
    rw [←her,Int.emod_add_mul_ediv]
  · rintro ⟨i,hi,hib,rfl⟩
    have hr := Int.emod_nonneg l (by omega : h≠0)
    have hrl := Int.emod_lt_of_pos l hh
    have hih : 0≤h*i := Int.mul_nonneg (by omega) hi
    have hip : i+1≤g := by omega
    have hb := Int.mul_le_mul_of_nonneg_left hip (show 0≤h by omega)
    have he : l%h+h*i<g*h := by grind
    have hm : (l%h+h*i)/h=i ∧ (l%h+h*i)%h=l%h :=
      (Int.ediv_emod_unique hh).2 ⟨rfl,hr,hrl⟩
    exact ⟨by omega,he,hm.2⟩

theorem remainder_strip_unique (h l i j : Int) (hh : h≠0)
    (he : l%h+h*i=l%h+h*j) : i=j := by
  have hzero : h*(i-j)=0 := by grind
  rcases Int.mul_eq_zero.mp hzero with h | h <;> omega

/-- The unimodular coordinate map commutes with reduction modulo m. -/
theorem linear_mod (p q a b m : Int) :
    (p*(a%m)+q*(b%m))%m=(p*a+q*b)%m := by
  have ha : p*(a%m)%m=p*a%m := by
    rw [Int.mul_emod p (a%m),Int.emod_emod,←Int.mul_emod]
  have hb : q*(b%m)%m=q*b%m := by
    rw [Int.mul_emod q (b%m),Int.emod_emod,←Int.mul_emod]
  rw [Int.add_emod (p*(a%m)) (q*(b%m)),ha,hb,←Int.add_emod]

theorem ell_mod (B : Basis) (a b m : Int) :
    ell B (a%m) (b%m)%m=ell B a b%m := by
  exact linear_mod B.P B.Q a b m

theorem eta_mod (B : Basis) (a b m : Int) :
    eta B (a%m) (b%m)%m=eta B a b%m := by
  exact linear_mod (-B.s) B.r a b m

theorem first_mod (B : Basis) (l t m : Int) :
    first B (l%m) (t%m)%m=first B l t%m := by
  simpa [first,Int.sub_eq_add_neg,Int.neg_mul] using linear_mod B.r (-B.Q) l t m

theorem second_mod (B : Basis) (l t m : Int) :
    second B (l%m) (t%m)%m=second B l t%m := by
  exact linear_mod B.s B.P l t m

theorem residue_inverse (B : Basis) (a b m : Int) :
    first B (ell B a b%m) (eta B a b%m)%m=a%m ∧
    second B (ell B a b%m) (eta B a b%m)%m=b%m := by
  rw [first_mod,second_mod,(inverse_coordinates B a b).1,(inverse_coordinates B a b).2]
  exact ⟨rfl,rfl⟩

theorem residue_forward (B : Basis) (l t m : Int) :
    ell B (first B l t%m) (second B l t%m)%m=l%m ∧
    eta B (first B l t%m) (second B l t%m)%m=t%m := by
  rw [ell_mod,eta_mod,(forward_coordinates B l t).1,(forward_coordinates B l t).2]
  exact ⟨rfl,rfl⟩

/-- Actual modular fiber parametrization: canonical (a,b) residues satisfying
    the linear congruence correspond to the rectangle [0,g) x [0,g*h). -/
theorem modular_fiber (B : Basis) (g h l a b : Int) (hg : 0<g) (hh : 0<h)
    (ha : 0≤a ∧ a<g*h) (hb : 0≤b ∧ b<g*h) :
    (g*h ∣ (g*ell B a b-g*l)) ↔
    ∃ i t : Int, 0≤i ∧ i<g ∧ 0≤t ∧ t<g*h ∧
      a=first B (l%h+h*i) t%(g*h) ∧
      b=second B (l%h+h*i) t%(g*h) := by
  have hm : 0<g*h := Int.mul_pos hg hh
  have hdiv : h ∣ g*h := ⟨g,by grind⟩
  constructor
  · intro hc
    have hl := (level_congruence B g h a b l (by omega)).1 hc
    have he : ell B a b%h=l%h :=
      Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd hl)
    let e := ell B a b%(g*h)
    let t := eta B a b%(g*h)
    have hemod : e%h=l%h := by dsimp [e]; rw [Int.emod_emod_of_dvd _ hdiv,he]
    obtain ⟨i,hi,hig,hie⟩ := (remainder_strip g h l e hg hh).1
      ⟨Int.emod_nonneg _ (by omega),Int.emod_lt_of_pos _ hm,hemod⟩
    refine ⟨i,t,hi,hig,Int.emod_nonneg _ (by omega),Int.emod_lt_of_pos _ hm,?_⟩
    have H := residue_inverse B a b (g*h)
    rw [Int.emod_eq_of_lt ha.1 ha.2,Int.emod_eq_of_lt hb.1 hb.2] at H
    change first B e t%(g*h)=a ∧ second B e t%(g*h)=b at H
    rw [hie] at H
    exact ⟨H.1.symm,H.2.symm⟩
  · rintro ⟨i,t,hi,hig,ht,htm,ha',hb'⟩
    have he := (remainder_strip g h l (l%h+h*i) hg hh).2 ⟨i,hi,hig,rfl⟩
    have H := (residue_forward B (l%h+h*i) t (g*h)).1
    rw [←ha',←hb',Int.emod_eq_of_lt he.1 he.2.1] at H
    have hemod : ell B a b%h=l%h := by
      rw [←Int.emod_emod_of_dvd (ell B a b) hdiv,H,he.2.2]
    have hhdiv : h ∣ ell B a b-l := Int.dvd_of_emod_eq_zero
      (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp hemod)
    exact (level_congruence B g h a b l (by omega)).2 hhdiv

theorem modular_fiber_unique (B : Basis) (g h l i i' t t' : Int) (hg : 0<g) (hh : 0<h)
    (hi : 0≤i ∧ i<g) (hi' : 0≤i' ∧ i'<g)
    (ht : 0≤t ∧ t<g*h) (ht' : 0≤t' ∧ t'<g*h)
    (ha : first B (l%h+h*i) t%(g*h)=first B (l%h+h*i') t'%(g*h))
    (hb : second B (l%h+h*i) t%(g*h)=second B (l%h+h*i') t'%(g*h)) : i=i' ∧ t=t' := by
  have he := (remainder_strip g h l (l%h+h*i) hg hh).2 ⟨i,hi.1,hi.2,rfl⟩
  have he' := (remainder_strip g h l (l%h+h*i') hg hh).2 ⟨i',hi'.1,hi'.2,rfl⟩
  have H := residue_forward B (l%h+h*i) t (g*h)
  have H' := residue_forward B (l%h+h*i') t' (g*h)
  rw [Int.emod_eq_of_lt he.1 he.2.1,Int.emod_eq_of_lt ht.1 ht.2] at H
  rw [Int.emod_eq_of_lt he'.1 he'.2.1,Int.emod_eq_of_lt ht'.1 ht'.2,←ha,←hb] at H'
  exact ⟨remainder_strip_unique h l i i' (by omega) (H.1.symm.trans H'.1),H.2.symm.trans H'.2⟩

/-- Exact normalized exponent of a nonzero beta valuation layer:
    beta contributes p^(2(k-j))-p^(2(k-j-1)), z lifts contribute
    p^(16(k-j)), u solutions p^(k+j). -/
theorem valuation_layer_mass (p k j N : Nat) (hj : j<k) :
    (p^(2*(k-j))-p^(2*(k-j-1))) * (N*p^(16*(k-j))) * p^(k+j) =
      (p^2-1)*N*p^(19*k-17*j-2) := by
  have he : 2*(k-j)=2*(k-j-1)+2 := by omega
  have he' : 2*(k-j-1)+16*(k-j)+(k+j)=19*k-17*j-2 := by omega
  have hd : p^(2*(k-j))-p^(2*(k-j-1)) = p^(2*(k-j-1))*(p^2-1) := by
    have hp : p^(2*(k-j))=p^(2*(k-j-1))*p^2 := by rw [he,Nat.pow_add]
    rw [hp,Nat.mul_sub_left_distrib (p^(2*(k-j-1))) (p^2) 1,Nat.mul_one]
  rw [hd,←he']
  simp only [Nat.pow_add]
  ac_rfl

/-- Multiplication by the common denominator p^(19k) leaves p^(-17j-2)
    times the transverse count. No assumption on n or its divisibility. -/
theorem valuation_denominator (p k j : Nat) (hj : j<k) :
    p^(19*k-17*j-2)*p^(17*j+2)=p^(19*k) := by
  rw [←Nat.pow_add]
  congr 1
  omega

theorem zero_layer_denominator (p k : Nat) : p^(2*k)*p^(17*k)=p^(19*k) := by
  rw [←Nat.pow_add]
  congr 1
  omega

/-- Layer powers in the rank-16 and rank-20 normalized counts agree. -/
theorem transverse_density_power (p j : Nat) : p^(15*j)*p^(2*j)=p^(17*j) := by
  rw [←Nat.pow_add]
  congr 1
  omega

#print axioms inverse_coordinates
#print axioms forward_coordinates
#print axioms central_shift
#print axioms level_solvable
#print axioms level_strip
#print axioms level_strip_unique
#print axioms level_congruence
#print axioms remainder_strip
#print axioms remainder_strip_unique
#print axioms linear_mod
#print axioms residue_inverse
#print axioms residue_forward
#print axioms modular_fiber
#print axioms modular_fiber_unique
#print axioms valuation_layer_mass
#print axioms valuation_denominator
#print axioms zero_layer_denominator
#print axioms transverse_density_power

end FullereneFiniteShell113
