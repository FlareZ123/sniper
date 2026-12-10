import Std
open Lean.Grind Std
namespace WeightedCayley6
set_option linter.unusedVariables false
set_option linter.unusedSectionVars false
set_option maxHeartbeats 2000000

variable {R : Type u} [Field R] [LE R] [LT R] [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem div_le_cross (a b d : R) (hd : 0 < d) : a/d ≤ b ↔ a ≤ b*d := by
  rw [← Field.IsOrdered.mul_le_mul_iff_of_pos_right hd, Field.div_mul_cancel (Preorder.ne_of_gt hd)]

theorem le_div_cross (a b d : R) (hd : 0 < d) : a ≤ b/d ↔ a*d ≤ b := by
  rw [← Field.IsOrdered.mul_le_mul_iff_of_pos_right hd, Field.div_mul_cancel (Preorder.ne_of_gt hd)]

theorem div_nonneg' {a d : R} (ha : 0 ≤ a) (hd : 0 < d) : 0 ≤ a/d := by
  apply (le_div_cross 0 a d hd).2
  simpa [Semiring.zero_mul] using ha

def rad (L t : R) : R := 16*L*t/((4*L-t)*(4*L-t))
def cay (L t : R) : R := (4*L+t)/(4*L-t)

theorem den_pos (L t : R) (hL : 0<L) (ht : t≤L) : 0<4*L-t := by grind

theorem rad_times (L t : R) (hL : 0<L) (ht : t≤L) : rad L t*((4*L-t)*(4*L-t))=16*L*t := by
  exact Field.div_mul_cancel (Preorder.ne_of_gt (OrderedRing.mul_pos (den_pos L t hL ht) (den_pos L t hL ht)))

theorem cay_times (L t : R) (hL : 0<L) (ht : t≤L) : cay L t*(4*L-t)=4*L+t := by
  exact Field.div_mul_cancel (Preorder.ne_of_gt (den_pos L t hL ht))

theorem cay_nonneg (L t : R) (hL : 0<L) (ht : 0≤t) (htL : t≤L) : 0≤cay L t := by
  exact div_nonneg' (by grind) (den_pos L t hL htL)

theorem cay_rad (L t : R) (hL : 0<L) (ht : t≤L) : 1+rad L t=cay L t*cay L t := by
  have hd := den_pos L t hL ht
  have hds := OrderedRing.mul_pos hd hd
  have hc := cay_times L t hL ht
  have hr := rad_times L t hL ht
  have hc' : (cay L t*cay L t)*((4*L-t)*(4*L-t))=(4*L+t)*(4*L+t) := by grind
  have he : (1+rad L t)*((4*L-t)*(4*L-t))=(4*L+t)*(4*L+t) := by grind
  apply le_antisymm
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hds).1
    rw [he,hc']; exact le_refl _
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hds).1
    rw [he,hc']; exact le_refl _

theorem cay_parallel (L a b : R) (hL : 0<L) (ha : 0≤a) (hb : 0≤b) (hab : a+b≤L) : cay L a*cay L b≤cay L (a+b) := by
  have hda := den_pos L a hL (by grind)
  have hdb := den_pos L b hL (by grind)
  have hdc := den_pos L (a+b) hL hab
  have hden := OrderedRing.mul_pos (OrderedRing.mul_pos hda hdb) hdc
  have hca := cay_times L a hL (by grind)
  have hcb := cay_times L b hL (by grind)
  have hcc := cay_times L (a+b) hL hab
  have h1 : (cay L a*cay L b)*((4*L-a)*(4*L-b)*(4*L-(a+b))) = (4*L+a)*(4*L+b)*(4*L-(a+b)) := by grind
  have h2 : cay L (a+b)*((4*L-a)*(4*L-b)*(4*L-(a+b))) = (4*L+(a+b))*(4*L-a)*(4*L-b) := by grind
  have hn : 0≤2*a*b*(a+b) := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg (by grind) hb) (by grind)
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hden).1
  rw [h1,h2]
  grind

theorem rad_parallel (L a b : R) (hL : 0<L) (ha : 0≤a) (hb : 0≤b) (hab : a+b≤L) : rad L a+rad L b+rad L a*rad L b≤rad L (a+b) := by
  have h := cay_parallel L a b hL ha hb hab
  have hna := cay_nonneg L a hL ha (by grind)
  have hnb := cay_nonneg L b hL hb (by grind)
  have hnc := cay_nonneg L (a+b) hL (by grind) hab
  have hnab := OrderedRing.mul_nonneg hna hnb
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right h hnab
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left h hnc
  have h3 := cay_rad L a hL (by grind)
  have h4 := cay_rad L b hL (by grind)
  have h5 := cay_rad L (a+b) hL hab
  have he : (1+rad L a)*(1+rad L b)=(cay L a*cay L b)*(cay L a*cay L b) := by rw [h3,h4]; grind
  grind

-- A linear majorant suffices to obtain the 35/9 bound globally.
theorem rad_large_linear (M t : R) (hM : 2≤M) (ht : 0≤t) (htM : t≤M) : rad M t ≤ (16*t)/(9*M) := by
  have hM0 : 0<M := by grind
  have hd := den_pos M t hM0 htM
  have hd2 := OrderedRing.mul_pos hd hd
  have h9 : 0<9*M := by grind
  have hr := rad_times M t hM0 htM
  have h3 : 0≤3*M := by grind
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right (a:=3*M) (b:=4*M-t) (c:=3*M) (by grind) h3
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left (a:=3*M) (b:=4*M-t) (c:=4*M-t) (by grind) (Preorder.le_of_lt hd)
  have hsq : 9*M*M≤(4*M-t)*(4*M-t) := by grind
  have hprod := OrderedRing.mul_le_mul_of_nonneg_left hsq (c:=16*t) (by grind)
  apply (le_div_cross _ _ _ h9).2
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hd2).1
  grind

theorem rad_small_linear (M t : R) (hM : 0<M) (hM2 : M≤2) (ht : 0≤t) (htM : t≤M) : rad (1+M/2) t≤t := by
  let L : R := 1+M/2
  have hL : 0<L := by dsimp [L]; grind
  have htL : t≤L := by dsimp [L]; grind
  have hd := den_pos L t hL htL
  have hd2 := OrderedRing.mul_pos hd hd
  have hr := rad_times L t hL htL
  have hh : 0≤L-M/2-1 := by dsimp [L]; grind
  have h1 : 0≤L-t/2-1 := by grind
  have hp := OrderedRing.mul_nonneg (a:=16*L) (b:=L-t/2-1) (by grind) h1
  have ht2 := OrderedRing.mul_nonneg ht ht
  have he : 16*L≤(4*L-t)*(4*L-t) := by grind
  have hp' := OrderedRing.mul_le_mul_of_nonneg_left he ht
  change rad L t≤t
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hd2).1
  grind

-- Capacity cap in the large-M branch; avoid any maximization or calculus.
theorem large_cap (M lam d u e : R) (hM : 2≤M) (hlam : lam≤M) (hd : 0≤d) (hdl : d≤lam)
    (hu : 0≤u) (hud : u≤d) (hu2 : u≤2) (he : e≤rad M (lam-d)) :
    u+e≤lam ∧ u+e≤(34*M-32)/(9*M) := by
  have hden : 0<9*M := by grind
  have hlin := rad_large_linear M (lam-d) hM (by grind) (by grind)
  have hlin' := (le_div_cross _ _ _ hden).1 (le_trans he hlin)
  have hA := OrderedRing.mul_nonneg (a:=9*M-16) (b:=lam-d) (by grind) (by grind)
  have hB := OrderedRing.mul_nonneg (a:=9*M-16) (b:=d-u) (by grind) (by grind)
  have hC := OrderedRing.mul_nonneg (a:=9*M-16) (b:=2-u) (by grind) (by grind)
  have hD := OrderedRing.mul_nonneg (a:=16) (b:=M-lam) (by grind) (by grind)
  have hE := OrderedRing.mul_nonneg (a:=16) (b:=d-u) (by grind) (by grind)
  constructor
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hden).1
    grind
  · apply (le_div_cross _ _ _ hden).2
    grind

-- A dimensionless universal estimate used for the series step.
-- x=2/M, U=(34-16*x)/9, and U^3≤512/9.
theorem large_budget (x U : R) (hx : 0≤x) (hx1 : x≤1) (hU : 9*U=34-16*x) :
    U*(1+x/2)+U*U*U*x*x/64≤35/9 := by
  have hU0 : 0≤U := by grind
  have hUmax : U≤34/9 := by grind
  have hm1 := OrderedRing.mul_le_mul_of_nonneg_right hUmax hU0
  have hm2 := OrderedRing.mul_le_mul_of_nonneg_left hUmax (c:=(34/9:R)) (by grind)
  have hU2 : U*U≤(34/9)*(34/9) := by grind
  have hm3 := OrderedRing.mul_le_mul_of_nonneg_right hU2 hU0
  have hm4 := OrderedRing.mul_le_mul_of_nonneg_left hUmax (c:=(34/9:R)*(34/9)) (by grind)
  have hU3 : U*U*U≤512/9 := by grind
  have hx2 := OrderedRing.mul_nonneg hx hx
  have hm := OrderedRing.mul_le_mul_of_nonneg_right hU3 hx2
  have hterm : U*U*U*x*x/64≤(8/9)*x*x := by
    apply (div_le_cross _ _ _ (by grind)).2
    grind
  have hpoly : U*(1+x/2)+(8/9)*x*x=(34+x)/9 := by grind
  grind

-- k is the reciprocal slope: rad(L,t)*k(L,t)=t.
def k (L t : R) : R := ((4*L-t)*(4*L-t))/(16*L)

theorem k_times (L t : R) (hL : 0<L) : k L t*(16*L)=(4*L-t)*(4*L-t) :=
  Field.div_mul_cancel (by grind)

theorem k_pos (L t : R) (hL : 0<L) (ht : t≤L) : 0<k L t := by
  have hd := den_pos L t hL ht
  have h := k_times L t hL
  have hds := OrderedRing.mul_pos hd hd
  have h16 : 0<16*L := by grind
  apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_right h16).1
  rw [h,Semiring.zero_mul]
  exact hds

theorem k_formula (L t : R) (hL : 0<L) : k L t=L-t/2+t*t/(16*L) := by
  have h := k_times L t hL
  have h16 : 0<16*L := by grind
  have he : (t*t/(16*L))*(16*L)=t*t := Field.div_mul_cancel (Preorder.ne_of_gt h16)
  apply le_antisymm
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right h16).1; grind
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right h16).1; grind

theorem rad_k (L t : R) (hL : 0<L) (ht : t≤L) : rad L t*k L t=t := by
  have h := k_times L t hL
  have hr := rad_times L t hL ht
  have h16 : 0<16*L := by grind
  have he : (rad L t*k L t)*(16*L)=t*(16*L) := by
    rw [Semiring.mul_assoc,h,hr]
    grind
  apply le_antisymm
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right h16).1; rw [he]; exact le_refl _
  · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right h16).1; rw [he]; exact le_refl _

theorem k_mono (L a b : R) (hL : 0<L) (hab : a≤b) (hb : b≤L) : k L b≤k L a := by
  have hda := den_pos L a hL (by grind)
  have hdb := den_pos L b hL hb
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right (a:=4*L-b) (b:=4*L-a) (c:=4*L-b) (by grind) (by grind)
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left (a:=4*L-b) (b:=4*L-a) (c:=4*L-a) (by grind) (by grind)
  have ha := k_times L a hL
  have hb' := k_times L b hL
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show 0<16*L by grind)).1
  grind

theorem small_series_budget (M lam x : R) (hM : 0<M) (hM2 : M≤2) (hlam : 0≤lam) (hlamM : lam≤M) (hx : x≤lam) :
    x+M+M*k (1+M/2) lam≤(25/8)*M := by
  let L : R := 1+M/2
  have hL : 0<L := by dsimp [L]; grind
  have hML : M≤L := by dsimp [L]; grind
  have hk := k_formula L lam hL
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hlamM hlam
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hlamM (c:=M) (by grind)
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left hML (c:=M) (by grind)
  have h4 := OrderedRing.mul_le_mul_of_nonneg_right hM2 (a:=M) (b:=2) (c:=L) (by grind)
  have hfrac : lam*lam/(16*L)≤1/8 := by
    apply (div_le_cross _ _ _ (by grind)).2
    grind
  have h5 := OrderedRing.mul_le_mul_of_nonneg_left hlamM (c:=1-M/2) (by grind)
  have h6 := OrderedRing.mul_le_mul_of_nonneg_left hfrac (c:=M) (by grind)
  have hLeq : L=1+M/2 := rfl
  have he : lam+M+M*k L lam=(1-M/2)*lam+M*(2+M/2)+M*(lam*lam/(16*L)) := by rw [hk]; grind
  have he2 : (1-M/2)*M+M*(2+M/2)+M*(1/8)=(25/8)*M := by grind
  calc
    x+M+M*k (1+M/2) lam ≤ lam+M+M*k L lam := by change x+M+M*k L lam≤_; grind
    _ = _ := he
    _ ≤ (1-M/2)*M+M*(2+M/2)+M*(1/8) := by grind
    _ = _ := he2

theorem large_budgetM (M U : R) (hM : 2≤M) (hU : U*(9*M)=34*M-32) :
    U*(M+1)+U*U*U/(16*M)≤(35/9)*M := by
  have hM0 : 0<M := by grind
  let x : R := 2/M
  have hxM : x*M=2 := Field.div_mul_cancel (Preorder.ne_of_gt hM0)
  have hx : 0≤x := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hM0).1
    rw [hxM,Semiring.zero_mul]; grind
  have hx1 : x≤1 := by
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hM0).1
    rw [hxM,Semiring.one_mul]; exact hM
  have hUx : 9*U=34-16*x := by
    apply le_antisymm
    · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hM0).1; grind
    · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hM0).1; grind
  have h := large_budget x U hx hx1 hUx
  have hm := OrderedRing.mul_le_mul_of_nonneg_right h (Preorder.le_of_lt hM0)
  have he1 : (U*(1+x/2))*M=U*(M+1) := by grind
  have he2 : (U*U*U/(16*M))*(16*M)=U*U*U := Field.div_mul_cancel (by grind)
  have hxx : (x*M)*(x*M)=4 := by rw [hxM]; grind
  have he4 : ((U*U*U*x*x/64)*M)*(16*M) = U*U*U := by
    have he5 : ((U*U*U*x*x/64)*M)*(16*M)=(U*U*U/4)*((x*M)*(x*M)) := by grind
    rw [he5,hxx]
    exact Field.div_mul_cancel (by grind)
  have he3 : (U*U*U*x*x/64)*M=U*U*U/(16*M) := by
    apply le_antisymm
    · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show 0<16*M by grind)).1; rw [he4,he2]; exact le_refl _
    · apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right (show 0<16*M by grind)).1; rw [he4,he2]; exact le_refl _
  grind

theorem large_series_budget (M U lam x : R) (hM : 2≤M) (hU : U*(9*M)=34*M-32) (hU2 : 2≤U) (hUM : U≤M)
    (hlam : 0≤lam) (hlamM : lam≤M) (hxlam : x≤lam) (hxU : x≤U) :
    x+U+U*k M lam≤(35/9)*M := by
  let z : R := by classical exact if lam≤U then lam else U
  have hz0 : 0≤z := by dsimp [z]; split <;> grind
  have hzlam : z≤lam := by dsimp [z]; split <;> grind
  have hzU : z≤U := by dsimp [z]; split <;> grind
  have hxz : x≤z := by dsimp [z]; split <;> grind
  have hM0 : 0<M := by grind
  have hU0 : 0≤U := by grind
  have hkm := k_mono M z lam hM0 hzlam hlamM
  have hk := k_formula M z hM0
  have h1 := OrderedRing.mul_le_mul_of_nonneg_right hzU hz0
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hzU (c:=U) hU0
  have h3 : z*z≤U*U := by grind
  have h4 := OrderedRing.mul_le_mul_of_nonneg_left h3 (c:=U) hU0
  have hfrac : U*(z*z/(16*M))≤U*U*U/(16*M) := by
    have hden : 0<16*M := by grind
    have he := Field.div_mul_cancel (x:=z*z) (Preorder.ne_of_gt hden)
    have he' := Field.div_mul_cancel (x:=U*U*U) (Preorder.ne_of_gt hden)
    apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hden).1
    rw [Semiring.mul_assoc,he,he']
    simpa [Semiring.mul_assoc] using h4
  have hmul := OrderedRing.mul_le_mul_of_nonneg_left hkm hU0
  have hn := OrderedRing.mul_nonneg (a:=U/2-1) (b:=z) (by grind) hz0
  have hbudget := large_budgetM M U hM hU
  have he : z+U+U*k M z=U*(M+1)+z*(1-U/2)+U*(z*z/(16*M)) := by rw [hk]; grind
  calc
    x+U+U*k M lam ≤ z+U+U*k M z := by grind
    _ = _ := he
    _ ≤ U*(M+1)+U*U*U/(16*M) := by grind
    _ ≤ _ := hbudget

-- A single series step, abstracted from complex norms.  The child of
-- smaller capacity has magnitude x <= lambda, both magnitudes <= U.
theorem series_step (L M U Q lam x y den w : R) (hL : 0<L) (hML : M≤L) (hU : 0<U)
    (hlam : 0≤lam) (hlamM : lam≤M) (hx : 0≤x) (hy : 0≤y) (hxlam : x≤lam) (hyU : y≤U)
    (hbudget : x+U+U*k L lam≤Q) (hden : Q-x-y≤den) (hw : 0≤w) (hmul : w*den=x*y) :
    0<den ∧ w≤rad L lam := by
  have hk := k_pos L lam hL (by grind)
  have hUk := OrderedRing.mul_pos hU hk
  have hden' : U*k L lam≤den := by grind
  have hd0 : 0<den := by grind
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hden' hw
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left hyU hx
  have h3 := OrderedRing.mul_le_mul_of_nonneg_right hxlam (Preorder.le_of_lt hU)
  have h4 : (w*k L lam)*U≤lam*U := by grind
  have h5 := (Field.IsOrdered.mul_le_mul_iff_of_pos_right hU).1 h4
  have hr := rad_k L lam hL (by grind)
  refine ⟨hd0,?_⟩
  apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hk).1
  grind

noncomputable def scale (M : R) : R := by classical exact if M≤2 then 1+M/2 else M
noncomputable def bound (M : R) : R := by classical exact if M≤2 then M else (34*M-32)/(9*M)

theorem scale_spec (M : R) (hM : 0<M) : 0<scale M ∧ M≤scale M := by
  unfold scale; split <;> grind

theorem bound_spec (M : R) (hM : 0<M) : 0<bound M ∧ bound M≤M := by
  unfold bound
  by_cases hh : M≤2
  · simp [hh]; grind
  · simp [hh]
    have hd : 0<9*M := by grind
    have hb : ((34*M-32)/(9*M))*(9*M)=34*M-32 := Field.div_mul_cancel (Preorder.ne_of_gt hd)
    have hn := OrderedRing.mul_nonneg (a:=M-2) (b:=9*M-16) (by grind) (by grind)
    constructor
    · apply (Field.IsOrdered.mul_lt_mul_iff_of_pos_right hd).1
      rw [hb,Semiring.zero_mul]; grind
    · apply (div_le_cross _ _ _ hd).2; grind

theorem rad_nonneg (L t : R) (hL : 0<L) (ht : 0≤t) (htL : t≤L) : 0≤rad L t := by
  apply div_nonneg' (by exact OrderedRing.mul_nonneg (show 0≤16*L by grind) ht)
  exact OrderedRing.mul_pos (den_pos L t hL htL) (den_pos L t hL htL)

theorem rad_zero (L : R) : rad L 0=0 := by
  unfold rad
  rw [Semiring.mul_zero,Field.div_eq_mul_inv,Semiring.zero_mul]

theorem total_bound (M lam d u e : R) (hM : 0<M) (hlam : lam≤M) (hd : 0≤d) (hdl : d≤lam)
    (hu : 0≤u) (hud : u≤d) (hu2 : u≤2) (he : e≤rad (scale M) (lam-d)) : u+e≤lam ∧ u+e≤bound M := by
  unfold scale at he
  unfold bound
  by_cases hh : M≤2
  · simp [hh] at he ⊢
    have h := rad_small_linear M (lam-d) hM hh (by grind) (by grind)
    grind
  · simp [hh] at he ⊢
    exact large_cap M lam d u e (by grind) hlam hd hdl hu hud hu2 he

theorem budget (M lam x : R) (hM : 0<M) (hlam : 0≤lam) (hlamM : lam≤M) (hxlam : x≤lam) (hxU : x≤bound M) :
    x+bound M+bound M*k (scale M) lam≤(35/9)*M := by
  unfold scale bound at *
  by_cases hh : M≤2
  · simp [hh] at hxU ⊢
    have h := small_series_budget M lam x hM hh hlam hlamM hxlam
    grind
  · simp [hh] at hxU ⊢
    let U : R := (34*M-32)/(9*M)
    have hd : 0<9*M := by grind
    have hU : U*(9*M)=34*M-32 := Field.div_mul_cancel (Preorder.ne_of_gt hd)
    have hU2 : 2≤U := by
      apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hd).1; rw [hU]; grind
    have hUM : U≤M := by
      have hn := OrderedRing.mul_nonneg (a:=M-2) (b:=9*M-16) (by grind) (by grind)
      apply (Field.IsOrdered.mul_le_mul_iff_of_pos_right hd).1; rw [hU]; grind
    exact large_series_budget M U lam x (by grind) hU hU2 hUM hlam hlamM hxlam hxU

theorem series_den_positive (M Q lam x y den : R) (hM : 0<M) (hQ : (35/9)*M≤Q)
    (hlam : 0≤lam) (hlamM : lam≤M) (hxlam : x≤lam) (hxU : x≤bound M) (hyU : y≤bound M)
    (hden : Q-x-y≤den) : 0<den := by
  obtain ⟨hL,hML⟩ := scale_spec M hM
  obtain ⟨hU,hUM⟩ := bound_spec M hM
  have hb := budget M lam x hM hlam hlamM hxlam hxU
  have hk := k_pos (scale M) lam hL (by grind)
  have hp := OrderedRing.mul_pos hU hk
  grind

theorem series_scalar (M Q lam x y den w : R) (hM : 0<M) (hQ : (35/9)*M≤Q)
    (hlam : 0≤lam) (hlamM : lam≤M) (hx : 0≤x) (hy : 0≤y) (hxlam : x≤lam) (hxU : x≤bound M) (hyU : y≤bound M)
    (hden : Q-x-y≤den) (hw : 0≤w) (hmul : w*den=x*y) : 0<den ∧ w≤rad (scale M) lam := by
  obtain ⟨hL,hML⟩ := scale_spec M hM
  obtain ⟨hU,hUM⟩ := bound_spec M hM
  exact series_step (scale M) M (bound M) Q lam x y den w hL hML hU hlam hlamM hx hy hxlam hyU
    (le_trans (budget M lam x hM hlam hlamM hxlam hxU) hQ) hden hw hmul

#print axioms cay_rad
#print axioms cay_parallel
#print axioms rad_parallel
#print axioms rad_large_linear
#print axioms rad_small_linear
#print axioms large_cap
#print axioms large_budget
#print axioms small_series_budget
#print axioms large_budgetM
#print axioms large_series_budget
#print axioms series_step
#print axioms total_bound
#print axioms budget
#print axioms series_scalar
#print axioms series_den_positive

-- Reuses the fixed-colour network encoding and algebraic proof strategy of
-- Agent50's WeightedFour50.lean; the radius, budget and series estimate above
-- are new. No mathematical conclusion is assumed from the earlier proof.
structure NormData (C : Type v) (R : Type u) [Field C] [Field R] [LE R] where
  val : C → R
  nonneg : ∀ z, 0≤val z
  zero : val 0=0
  one : val 1=1
  neg : ∀ z, val (-z)=val z
  add : ∀ z w, val (z+w)≤val z+val w
  mul : ∀ z w, val (z*w)=val z*val w

inductive Net (C : Type v) where
  | edge (v : C)
  | par (a b : Net C)
  | ser (a b : Net C)

section Network
variable {C : Type v} [Field C]
variable (N : NormData C R)

noncomputable def cap : Net C → R
  | .edge v => N.val v
  | .par a b => cap a+cap b
  | .ser a b => by classical exact if cap a≤cap b then cap a else cap b

def direct : Net C → R
  | .edge v => N.val v
  | .par a b => direct a+direct b
  | .ser _ _ => 0

theorem cap_ser (a b : Net C) : cap N (.ser a b)= @ite R (cap N a≤cap N b) (Classical.propDecidable _) (cap N a) (cap N b) := by classical rfl

theorem cap_direct (H : Net C) : 0≤direct N H ∧ direct N H≤cap N H := by
  induction H with
  | edge v => simp [direct,cap,N.nonneg]
  | par a b ha hb => simp only [direct,cap]; grind
  | ser a b ha hb => rw [cap_ser]; simp [direct]; split <;> grind

inductive Valid (M : R) : Net C → Prop
  | edge (v : C) : N.val (1+v)≤1 → N.val v≤M → Valid M (.edge v)
  | par (a b : Net C) : Valid M a → Valid M b → cap N a+cap N b≤M → Valid M (.par a b)
  | ser (a b : Net C) : Valid M a → Valid M b → Valid M (.ser a b)

theorem valid_cap {M : R} {H : Net C} (h : Valid N M H) : cap N H≤M := by
  induction h with
  | edge v h₁ h₂ => exact h₂
  | par a b ha hb hc => exact hc
  | ser a b ha hb ia ib => rw [cap_ser]; split <;> assumption

-- A and B are fixed equal and fixed distinct terminal colour polynomials.
def ab (q : C) : Net C → C×C
  | .edge v => (1+v,1)
  | .par a b => ((ab q a).1*(ab q b).1,(ab q a).2*(ab q b).2)
  | .ser a b => ((ab q a).1*(ab q b).1+(q-1)*(ab q a).2*(ab q b).2,
                 (ab q a).1*(ab q b).2+(ab q a).2*(ab q b).1+(q-2)*(ab q a).2*(ab q b).2)

def eff (q : C) (H : Net C) : C := (ab q H).1/(ab q H).2-1
def zval (q : C) (H : Net C) : C := q*(ab q H).1+q*(q-1)*(ab q H).2

theorem eff_reconstruct (q : C) (H : Net C) (hB : (ab q H).2≠0) : (ab q H).1=(1+eff q H)*(ab q H).2 := by
  unfold eff
  have h := Field.div_mul_cancel (x:=(ab q H).1) hB
  grind

theorem eff_unique (q : C) (H : Net C) (hB : (ab q H).2≠0) (v : C) (h : (ab q H).1=(1+v)*(ab q H).2) : eff q H=v := by
  have he := eff_reconstruct q H hB
  have hi := Field.mul_inv_cancel hB
  grind

theorem edge_eff (q v : C) : (ab q (.edge v)).2≠0 ∧ eff q (.edge v)=v := by
  have h : (ab q (.edge v)).2≠0 := by simp [ab]; exact Ne.symm Field.zero_ne_one
  exact ⟨h,eff_unique q _ h v (by simp [ab,Semiring.mul_one])⟩

theorem mul_ne_zero' (a b : C) (ha : a≠0) (hb : b≠0) : a*b≠0 := by
  intro h; exact (Field.of_mul_eq_zero h).elim ha hb

theorem par_eff (q : C) (a b : Net C) (ha : (ab q a).2≠0) (hb : (ab q b).2≠0) :
    (ab q (.par a b)).2≠0 ∧ eff q (.par a b)=eff q a+eff q b+eff q a*eff q b := by
  have h : (ab q (.par a b)).2≠0 := mul_ne_zero' _ _ ha hb
  have hA := eff_reconstruct q a ha
  have hB := eff_reconstruct q b hb
  refine ⟨h,eff_unique q _ h _ ?_⟩
  simp only [ab]
  rw [hA,hB]
  grind

theorem ser_eff (q : C) (a b : Net C) (ha : (ab q a).2≠0) (hb : (ab q b).2≠0) (hd : q+eff q a+eff q b≠0) :
    (ab q (.ser a b)).2≠0 ∧ eff q (.ser a b)*(q+eff q a+eff q b)=eff q a*eff q b := by
  have hA := eff_reconstruct q a ha
  have hB := eff_reconstruct q b hb
  have hbb : (ab q (.ser a b)).2=(ab q a).2*(ab q b).2*(q+eff q a+eff q b) := by
    simp only [ab]; rw [hA,hB]; grind
  have haa : (ab q (.ser a b)).1=(ab q a).2*(ab q b).2*(q+eff q a+eff q b+eff q a*eff q b) := by
    simp only [ab]; rw [hA,hB]; grind
  have hh : (ab q (.ser a b)).2≠0 := by rw [hbb]; exact mul_ne_zero' _ _ (mul_ne_zero' _ _ ha hb) hd
  have he := eff_reconstruct q (.ser a b) hh
  have hmul := Field.mul_inv_cancel (mul_ne_zero' _ _ ha hb)
  exact ⟨hh,by grind⟩

theorem norm_subone (u : C) (h : N.val (1+u)≤1) : N.val u≤2 := by
  have he : u=(1+u)+(-1) := by grind
  have h' := N.add (1+u) (-1)
  rw [←he,N.neg,N.one] at h'
  grind

theorem norm_nonzero (z : C) (h : 0<N.val z) : z≠0 := by
  intro hz; rw [hz,N.zero] at h; exact Preorder.lt_irrefl _ h

theorem norm_den_series (q x y : C) : N.val q-N.val x-N.val y≤N.val (q+x+y) := by
  have h := N.add ((q+x+y)+(-x)) (-y)
  have h' := N.add (q+x+y) (-x)
  have he : (q+x+y)+(-x)+(-y)=q := by grind
  rw [he,N.neg] at h
  rw [N.neg] at h'
  grind

theorem norm_den_root (q x : C) : N.val q-N.val x≤N.val (q+x) := by
  have h := N.add (q+x) (-x)
  have he : q+x+(-x)=q := by grind
  rw [he,N.neg] at h
  grind

def Good (M : R) (q : C) (H : Net C) : Prop :=
  (ab q H).2≠0 ∧ ∃ u e : C,
    eff q H=u+e ∧ N.val (1+u)≤1 ∧ N.val u≤direct N H ∧
    N.val e≤rad (scale M) (cap N H-direct N H)

theorem good_bound (M : R) (q : C) (H : Net C) (hM : 0<M) (hc : cap N H≤M) (h : Good N M q H) :
    N.val (eff q H)≤cap N H ∧ N.val (eff q H)≤bound M := by
  obtain ⟨hb,u,e,he,hu,hud,her⟩ := h
  obtain ⟨hd,hdt⟩ := cap_direct N H
  have htotal := total_bound M (cap N H) (direct N H) (N.val u) (N.val e) hM hc hd hdt (N.nonneg u) hud (norm_subone N u hu) her
  have hsum := N.add u e
  rw [he]
  exact ⟨le_trans hsum htotal.1,le_trans hsum htotal.2⟩

theorem good_edge (M : R) (q v : C) (h : N.val (1+v)≤1) : Good N M q (.edge v) := by
  obtain ⟨hb,hv⟩ := edge_eff q v
  refine ⟨hb,v,0,?_,h,?_,?_⟩
  · rw [hv,Semiring.add_zero]
  · exact le_refl _
  · simp [cap,direct,N.zero,AddCommGroup.sub_self,rad_zero,le_refl]

theorem good_par (M : R) (q : C) (a b : Net C) (hM : 0<M) (hc : cap N a+cap N b≤M)
    (ha : Good N M q a) (hb : Good N M q b) : Good N M q (.par a b) := by
  obtain ⟨haB,ua,ea,hae,hua,huad,hear⟩ := ha
  obtain ⟨hbB,ub,eb,hbe,hub,hubd,hebr⟩ := hb
  obtain ⟨hB,hv⟩ := par_eff q a b haB hbB
  let u := (1+ua)*(1+ub)-1
  let e := (1+ua)*eb+(1+ub)*ea+ea*eb
  refine ⟨hB,u,e,?_,?_,?_,?_⟩
  · dsimp [u,e]; rw [hv,hae,hbe]; grind
  · have he : 1+u=(1+ua)*(1+ub) := by dsimp [u]; grind
    rw [he,N.mul]
    have h1 := OrderedRing.mul_le_mul_of_nonneg_right hua (N.nonneg (1+ub))
    grind
  · have he : u=ua+(1+ua)*ub := by dsimp [u]; grind
    rw [he]
    have h1 := N.add ua ((1+ua)*ub)
    rw [N.mul] at h1
    have h2 := OrderedRing.mul_le_mul_of_nonneg_right hua (N.nonneg ub)
    change N.val (ua+(1+ua)*ub)≤direct N a+direct N b
    grind
  · obtain ⟨hda,hda'⟩ := cap_direct N a
    obtain ⟨hdb,hdb'⟩ := cap_direct N b
    obtain ⟨hL,hML⟩ := scale_spec M hM
    let xa := cap N a-direct N a
    let xb := cap N b-direct N b
    have hx : 0≤xa := by dsimp [xa]; grind
    have hy : 0≤xb := by dsimp [xb]; grind
    have hxy : xa+xb≤scale M := by dsimp [xa,xb]; grind
    have hrad := rad_parallel (scale M) xa xb hL hx hy hxy
    have h1 := N.add ((1+ua)*eb+(1+ub)*ea) (ea*eb)
    have h2 := N.add ((1+ua)*eb) ((1+ub)*ea)
    rw [N.mul] at h1
    rw [N.mul,N.mul] at h2
    have h3 := OrderedRing.mul_le_mul_of_nonneg_right hua (N.nonneg eb)
    have h4 := OrderedRing.mul_le_mul_of_nonneg_right hub (N.nonneg ea)
    have h5 := OrderedRing.mul_le_mul_of_nonneg_right hear (N.nonneg eb)
    have hnra : 0≤rad (scale M) xa := rad_nonneg _ _ hL hx (by grind)
    have h6 := OrderedRing.mul_le_mul_of_nonneg_left hebr hnra
    change N.val e≤rad (scale M) (cap N a+cap N b-(direct N a+direct N b))
    have hex : cap N a+cap N b-(direct N a+direct N b)=xa+xb := by dsimp [xa,xb]; grind
    rw [hex]
    dsimp [e]
    change N.val ea≤rad (scale M) xa at hear
    change N.val eb≤rad (scale M) xb at hebr
    grind

theorem good_ser (M : R) (q : C) (a b : Net C) (hM : 0<M) (hQ : (35/9)*M≤N.val q)
    (hca : cap N a≤M) (hcb : cap N b≤M) (ha : Good N M q a) (hb : Good N M q b) : Good N M q (.ser a b) := by
  have hba := good_bound N M q a hM hca ha
  have hbb := good_bound N M q b hM hcb hb
  let x := eff q a
  let y := eff q b
  let den := q+x+y
  have hden := norm_den_series N q x y
  have hden' : N.val q-N.val y-N.val x≤N.val den := by grind
  have hla : 0≤cap N a := le_trans (cap_direct N a).1 (cap_direct N a).2
  have hlb : 0≤cap N b := le_trans (cap_direct N b).1 (cap_direct N b).2
  have hdenpos := series_den_positive M (N.val q) (cap N a) (N.val x) (N.val y) (N.val den) hM hQ hla hca hba.1 hba.2 hbb.2 hden
  have hdennz := norm_nonzero N den hdenpos
  obtain ⟨hB,hv⟩ := ser_eff q a b ha.1 hb.1 hdennz
  refine ⟨hB,0,eff q (.ser a b),?_,?_,?_,?_⟩
  · rw [AddCommMonoid.zero_add]
  · simp [Semiring.add_zero,N.one,le_refl]
  · simp [direct,N.zero,le_refl]
  · have hnorm := congrArg N.val hv
    rw [N.mul,N.mul] at hnorm
    have hsub : cap N (.ser a b)-direct N (.ser a b)=cap N (.ser a b) := by simp [direct]; grind
    rw [hsub,cap_ser]
    split
    · exact (series_scalar M (N.val q) (cap N a) (N.val x) (N.val y) (N.val den) (N.val (eff q (.ser a b))) hM hQ hla hca (N.nonneg x) (N.nonneg y) hba.1 hba.2 hbb.2 hden (N.nonneg _) hnorm).2
    · have hnorm' : N.val (eff q (.ser a b))*N.val den=N.val y*N.val x := by dsimp [den,x,y]; grind
      exact (series_scalar M (N.val q) (cap N b) (N.val y) (N.val x) (N.val den) (N.val (eff q (.ser a b))) hM hQ hlb hcb (N.nonneg y) (N.nonneg x) hbb.1 hbb.2 hba.2 hden' (N.nonneg _) hnorm').2

theorem good_all (M : R) (q : C) (H : Net C) (hM : 0<M) (hQ : (35/9)*M≤N.val q) (h : Valid N M H) : Good N M q H := by
  induction h with
  | edge v h₁ h₂ => exact good_edge N M q v h₁
  | par a b ha hb hc ia ib => exact good_par N M q a b hM hc ia ib
  | ser a b ha hb ia ib => exact good_ser N M q a b hM hQ (valid_cap N ha) (valid_cap N hb) ia ib

theorem zero_free (M : R) (q : C) (H : Net C) (hM : 0<M) (hQ : (35/9)*M≤N.val q) (h : Valid N M H) : zval q H≠0 := by
  have hg := good_all N M q H hM hQ h
  have hB := hg.1
  have hb := (good_bound N M q H hM (valid_cap N h) hg).2
  have hU := bound_spec M hM
  have hden := norm_den_root N q (eff q H)
  have hq := norm_nonzero N q (by grind)
  have hd := norm_nonzero N (q+eff q H) (by grind)
  have he := eff_reconstruct q H hB
  have hz : zval q H=q*(ab q H).2*(q+eff q H) := by unfold zval; rw [he]; grind
  rw [hz]
  exact mul_ne_zero' _ _ (mul_ne_zero' _ _ hq hB) hd
end Network

#print axioms par_eff
#print axioms ser_eff
#print axioms good_all
#print axioms zero_free
end WeightedCayley6
